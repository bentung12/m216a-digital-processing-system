// =============================================================================
// dispatcher.v - request arbiter / dispatcher
// Author : <owner: B>
//
// Spec requirements:
//   - Service requests strictly in acceptance order; only one in service
//     (including its wake-up and execution)
//   - When idle and FIFO nonempty: pop the oldest request (fifo_pop), hold it,
//     issue wake_req for its FU, wait for fu_active, pulse fu_start for one
//     cycle with operands valid at that edge, wait for fu_done, then:
//       * pulse resp_valid for exactly one cycle with resp_data / resp_unit
//       * issue sleep_req for that FU
//   - Every request needs a new wake-up, even back-to-back to the same FU
//   - No new start until the previous operation completes
//   - No start while the FU is SLEEP or WAKING
//   - reset_n cancels the in-service request and clears resp_valid
//
// Response formatting (SPEC):
//   ADD       : resp_data = {cout, sum[63:0]}
//   ALU       : resp_data = {49'b0, result[15:0]}
//   REG read  : resp_data = {49'b0, rdata[15:0]}
//   REG write : resp_data = 65'b0
//
// Operand routing (SPEC): ALU uses req_a[7:0]/req_b[7:0];
//                         REG write data is req_a[15:0].
//
// Illustrative FSM: IDLE -> WAKE -> EXECUTE -> RESPOND -> IDLE (not mandatory)
// Optimization idea (rtl/opt): only drive the selected FU's operands and hold
// the others constant so sleeping FUs don't toggle.
// =============================================================================
`include "project_defs.vh"

module dispatcher (
    input  wire              clk,
    input  wire              reset_n,

    // request FIFO
    input  wire              fifo_empty,
    input  wire [`REQ_W-1:0] fifo_head,
    output reg               fifo_pop,

    // power controller
    output reg  [2:0]        wake_req,
    output reg  [2:0]        sleep_req,
    input  wire [2:0]        fu_active,

    // FU handshake (bit 0 = ALU, 1 = ADD, 2 = REG)
    output reg  [2:0]        fu_start,
    input  wire [2:0]        fu_done,

    // ALU
    output reg  [7:0]        alu_a,
    output reg  [7:0]        alu_b,
    output reg  [2:0]        alu_opcode,
    input  wire [15:0]       alu_result,

    // adder
    output reg  [63:0]       add_a,
    output reg  [63:0]       add_b,
    output reg               add_cin,
    input  wire [63:0]       add_sum,
    input  wire              add_cout,

    // register file
    output reg               reg_write,
    output reg  [3:0]        reg_addr,
    output reg  [15:0]       reg_wdata,
    input  wire [15:0]       reg_rdata,

    // external response
    output reg               resp_valid,
    output reg  [64:0]       resp_data,
    output reg  [1:0]        resp_unit
);

    localparam S_IDLE    = 2'd0,
               S_WAKE    = 2'd1,
               S_EXECUTE = 2'd2,
               S_RESPOND = 2'd3;

    reg [1:0]        state;
    reg [`REQ_W-1:0] cur_req;   // request currently in service

    // TODO(B): FSM, request capture on pop, wake/start/done sequencing,
    //          operand routing, response generation, sleep on completion.
    //          Decide (and document in docs/interfaces.md) whether fifo_pop is
    //          combinational or registered: req_ready depends on it.

    // Output logic skeleton: defaults first, then per-state overrides.
    // (Outputs are declared reg; registered outputs are also fine - move
    //  them into the sequential block if you register them.)
    always @(*) begin
        fifo_pop   = 1'b0;
        wake_req   = 3'b000;
        sleep_req  = 3'b000;
        fu_start   = 3'b000;
        alu_a      = 8'd0;   alu_b   = 8'd0;   alu_opcode = 3'd0;
        add_a      = 64'd0;  add_b   = 64'd0;  add_cin    = 1'b0;
        reg_write  = 1'b0;   reg_addr = 4'd0;  reg_wdata  = 16'd0;
        resp_valid = 1'b0;   resp_data = 65'd0; resp_unit = 2'b00;
        case (state)
            S_IDLE:    ; // TODO(B)
            S_WAKE:    ; // TODO(B)
            S_EXECUTE: ; // TODO(B)
            S_RESPOND: ; // TODO(B)
            default:   ;
        endcase
    end

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state   <= S_IDLE;
            cur_req <= {`REQ_W{1'b0}};
        end else begin
            // TODO(B)
        end
    end

endmodule
