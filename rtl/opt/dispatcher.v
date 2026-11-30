`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project (OPTIMIZED)
// dispatcher : in-order, one-request-at-a-time arbiter / sequencer
//
//   Compressed FIFO payload (131 b, built in Project_Top):
//     [130:129] unit
//     [128:65]  X = req_a            (ADD a | ALU a[7:0] | REG wdata[15:0])
//     [64:1]    Y = req_b with        Y[3:0]  = addr    for REG
//                                     Y[10:8] = opcode  for ALU
//     [0]       Z = cin (ADD) / write (REG)
//
//   Current-request register split in two clock-enable groups:
//     cur_lo (unit, X[15:0], Y[10:0], Z)  : loaded on every pop
//     cur_hi (X[63:16], Y[63:11])         : loaded only for ADD requests
//   -> ALU/REG requests never toggle the 101 upper operand flops.
//
//   Operand isolation: every FU sees zeros on its low operand bits unless the
//   current request targets it (AND gates driven by the decoded unit flop).
//
//   FSM : IDLE -> WAKE -> EXEC -> IDLE
//     IDLE : FIFO not empty -> pop into cur, pulse wake_req   (edge n)
//     WAKE : fu_wake_done (last WAKING cycle) -> pulse fu_start, sampled at
//            edge n+10 (earliest instant permitted by the spec)
//     EXEC : fu_done -> sleep_req, resp_valid_r <= 1, back to IDLE
//   Response: resp_valid is registered; resp_unit / resp_data are driven
//   from cur and the FU result registers, which are stable during the
//   resp_valid cycle (the next pop is at least one edge later), so the
//   67-bit response register of the baseline is removed.
// ============================================================================
module dispatcher (
    input  wire         clk,
    input  wire         reset_n,
    // FIFO side
    input  wire         fifo_empty,
    input  wire [130:0] fifo_head,
    output wire         fifo_pop,
    // power controller side
    output wire [2:0]   wake_req,
    output wire [2:0]   sleep_req,
    input  wire [2:0]   fu_active,
    input  wire [2:0]   fu_wake_done,
    // functional units
    output wire [2:0]   fu_start,
    output wire [63:0]  add_a,
    output wire [63:0]  add_b,
    output wire         add_cin,
    output wire [7:0]   alu_a,
    output wire [7:0]   alu_b,
    output wire [2:0]   alu_op,
    output wire         reg_write,
    output wire [3:0]   reg_addr,
    output wire [15:0]  reg_wdata,
    input  wire [2:0]   fu_done,
    input  wire [64:0]  add_result,
    input  wire [15:0]  alu_result,
    input  wire [15:0]  reg_result,
    // external response
    output wire         resp_valid,
    output wire [64:0]  resp_data,
    output wire [1:0]   resp_unit
);
    localparam S_IDLE = 2'd0, S_WAKE = 2'd1, S_EXEC = 2'd2;

    reg  [1:0]  state;
    reg  [1:0]  cur_unit;
    reg  [15:0] cur_x_lo;
    reg  [10:0] cur_y_lo;
    reg         cur_z;
    reg  [47:0] cur_x_hi;
    reg  [52:0] cur_y_hi;
    reg         resp_valid_r;

    wire [1:0] head_unit = fifo_head[130:129];

    function [2:0] onehot;
        input [1:0] u;
        case (u)
            2'b00:   onehot = 3'b001;   // ALU
            2'b01:   onehot = 3'b010;   // ADD
            2'b10:   onehot = 3'b100;   // REG
            default: onehot = 3'b000;   // reserved
        endcase
    endfunction

    wire [2:0] cur_sel = onehot(cur_unit);
    wire is_alu = cur_sel[0];
    wire is_add = cur_sel[1];
    wire is_reg = cur_sel[2];

    assign fifo_pop = (state == S_IDLE) & ~fifo_empty;
    assign wake_req = fifo_pop ? onehot(head_unit) : 3'b000;

    wire go       = |((fu_wake_done | fu_active) & cur_sel);
    wire cur_done = |(fu_done & cur_sel);

    assign fu_start  = (state == S_WAKE && go)       ? cur_sel : 3'b000;
    assign sleep_req = (state == S_EXEC && cur_done) ? cur_sel : 3'b000;

    // ---------------- operand routing with isolation ----------------
    assign add_a    = {cur_x_hi, cur_x_lo & {16{is_add}}};
    assign add_b    = {cur_y_hi, cur_y_lo & {11{is_add}}};
    assign add_cin  = cur_z & is_add;

    assign alu_a    = cur_x_lo[7:0] & {8{is_alu}};
    assign alu_b    = cur_y_lo[7:0] & {8{is_alu}};
    assign alu_op   = cur_y_lo[10:8];

    assign reg_write = cur_z;
    assign reg_addr  = cur_y_lo[3:0]  & {4{is_reg}};
    assign reg_wdata = cur_x_lo[15:0] & {16{is_reg}};

    // ---------------- response (AND-OR select, no register) ----------------
    wire rd_sel = is_reg & ~cur_z;               // REG read (writes return 0)
    assign resp_data = (add_result & {65{is_add}}) |
                       {49'd0, (alu_result & {16{is_alu}}) |
                               (reg_result & {16{rd_sel}})};
    assign resp_unit  = cur_unit;
    assign resp_valid = resp_valid_r;

    // ---------------- control state ----------------
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state        <= S_IDLE;
            resp_valid_r <= 1'b0;
        end else begin
            resp_valid_r <= (state == S_EXEC) & cur_done;
            case (state)
                S_IDLE:  if (fifo_pop) state <= S_WAKE;
                S_WAKE:  if (go)       state <= S_EXEC;
                S_EXEC:  if (cur_done) state <= S_IDLE;
                default: state <= S_IDLE;
            endcase
        end
    end

    // ---------------- current request (two enable groups) ----------------
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            cur_unit <= 2'b00;
            cur_x_lo <= 16'd0;
            cur_y_lo <= 11'd0;
            cur_z    <= 1'b0;
        end else if (fifo_pop) begin
            cur_unit <= head_unit;
            cur_x_lo <= fifo_head[80:65];
            cur_y_lo <= fifo_head[11:1];
            cur_z    <= fifo_head[0];
        end
    end

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            cur_x_hi <= 48'd0;
            cur_y_hi <= 53'd0;
        end else if (fifo_pop && head_unit == 2'b01) begin
            cur_x_hi <= fifo_head[128:81];
            cur_y_hi <= fifo_head[64:12];
        end
    end
endmodule
