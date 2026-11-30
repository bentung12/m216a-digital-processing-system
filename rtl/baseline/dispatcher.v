`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project (BASELINE)
// dispatcher : in-order, one-request-at-a-time arbiter / sequencer
//
//   FIFO payload (139 b) = {unit[138:137], opcode[136:134], a[133:70],
//                           b[69:6], addr[5:2], cin[1], write[0]}
//   FSM : IDLE -> WAKE -> EXEC -> (response registered) -> IDLE
//     IDLE : if FIFO not empty -> pop head into cur_r, pulse wake_req (edge n)
//     WAKE : wait for registered fu_active (set at edge n+10),
//            then pulse fu_start (sampled at edge n+11)
//     EXEC : wait for fu_done; on that edge register the response,
//            pulse sleep_req, go back to IDLE
//   Unit one-hot index : bit0 = ALU (00), bit1 = ADD (01), bit2 = REG (10)
// ============================================================================
module dispatcher (
    input  wire         clk,
    input  wire         reset_n,
    // FIFO side
    input  wire         fifo_empty,
    input  wire [138:0] fifo_head,
    output wire         fifo_pop,
    // power controller side
    output wire [2:0]   wake_req,
    output wire [2:0]   sleep_req,
    input  wire [2:0]   fu_active,
    input  wire [2:0]   fu_wake_done,      // unused in baseline
    // functional units
    output wire [2:0]   fu_start,
    output wire [63:0]  op_a,
    output wire [63:0]  op_b,
    output wire [2:0]   op_opcode,
    output wire [3:0]   op_addr,
    output wire         op_cin,
    output wire         op_write,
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

    reg [1:0]   state;
    reg [138:0] cur_r;
    reg         resp_valid_r;
    reg [64:0]  resp_data_r;
    reg [1:0]   resp_unit_r;

    wire [1:0] head_unit = fifo_head[138:137];
    wire [1:0] cur_unit  = cur_r[138:137];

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

    assign fifo_pop  = (state == S_IDLE) & ~fifo_empty;
    assign wake_req  = fifo_pop ? onehot(head_unit) : 3'b000;

    wire   cur_active = |(fu_active & cur_sel);
    wire   cur_done   = |(fu_done   & cur_sel);

    assign fu_start  = (state == S_WAKE && cur_active) ? cur_sel : 3'b000;
    assign sleep_req = (state == S_EXEC && cur_done)   ? cur_sel : 3'b000;

    // operand routing
    assign op_opcode = cur_r[136:134];
    assign op_a      = cur_r[133:70];
    assign op_b      = cur_r[69:6];
    assign op_addr   = cur_r[5:2];
    assign op_cin    = cur_r[1];
    assign op_write  = cur_r[0];

    // result selection
    reg [64:0] sel_result;
    always @(*) begin
        case (cur_unit)
            2'b00:   sel_result = {49'd0, alu_result};
            2'b01:   sel_result = add_result;
            2'b10:   sel_result = {49'd0, reg_result};
            default: sel_result = 65'd0;
        endcase
    end

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state        <= S_IDLE;
            cur_r        <= 139'd0;
            resp_valid_r <= 1'b0;
            resp_data_r  <= 65'd0;
            resp_unit_r  <= 2'b00;
        end else begin
            resp_valid_r <= 1'b0;
            case (state)
                S_IDLE: if (fifo_pop) begin
                            cur_r <= fifo_head;
                            state <= S_WAKE;
                        end
                S_WAKE: if (cur_active) state <= S_EXEC;
                S_EXEC: if (cur_done) begin
                            resp_valid_r <= 1'b1;
                            resp_data_r  <= sel_result;
                            resp_unit_r  <= cur_unit;
                            state        <= S_IDLE;
                        end
                default: state <= S_IDLE;
            endcase
        end
    end

    assign resp_valid = resp_valid_r;
    assign resp_data  = resp_data_r;
    assign resp_unit  = resp_unit_r;
endmodule
