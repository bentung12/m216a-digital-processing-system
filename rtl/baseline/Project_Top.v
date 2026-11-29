// =============================================================================
// Project_Top.v - top level (MANDATORY name and port list, do not change)
// Author : <owner: B>
//
// Wires the request FIFO, dispatcher, power controller and the three FUs
// together using the spec's recommended internal interfaces.
//
// Fixed instance names (the system TB and per-block synthesis reports rely
// on these, so keep them identical in rtl/baseline and rtl/opt):
//   u_fifo, u_disp, u_pwr, u_alu, u_adder, u_reg
// =============================================================================
`include "project_defs.vh"

module Project_Top (
    input  wire        clk, reset_n,
    input  wire        req_valid,
    output wire        req_ready,
    input  wire [1:0]  req_unit,
    input  wire [2:0]  req_opcode,
    input  wire [63:0] req_a, req_b,
    input  wire [3:0]  req_addr,
    input  wire        req_cin, req_write,
    output wire        resp_valid,
    output wire [64:0] resp_data,
    output wire [1:0]  resp_unit
);

    // ------------------------------------------------------------------
    // Request FIFO
    // ------------------------------------------------------------------
    wire                fifo_full, fifo_empty, fifo_pop;
    wire [`REQ_W-1:0]   fifo_head;
    wire                fifo_push = req_valid & req_ready;

    // Spec: req_ready = reset_n & (!full | pop); pop only when nonempty.
    // No empty-FIFO bypass: every accepted request is stored first.
    assign req_ready = reset_n & (~fifo_full | fifo_pop);

    req_fifo #(.DEPTH(`FIFO_DEPTH), .WIDTH(`REQ_W)) u_fifo (
        .clk      (clk),
        .reset_n  (reset_n),
        .push     (fifo_push),
        .pop      (fifo_pop),
        .data_in  ({req_unit, req_opcode, req_a, req_b, req_addr, req_cin, req_write}),
        .data_out (fifo_head),
        .full     (fifo_full),
        .empty    (fifo_empty)
    );

    // ------------------------------------------------------------------
    // Power controller
    // ------------------------------------------------------------------
    wire [2:0] wake_req, sleep_req, fu_active, fu_waking;

    power_ctrl #(.WAKE_CYCLES(`WAKE_CYCLES)) u_pwr (
        .clk       (clk),
        .reset_n   (reset_n),
        .wake_req  (wake_req),
        .sleep_req (sleep_req),
        .fu_active (fu_active),
        .fu_waking (fu_waking)
    );

    // ------------------------------------------------------------------
    // Dispatcher <-> FU signals
    // ------------------------------------------------------------------
    wire [2:0]  fu_start, fu_done;

    wire [7:0]  alu_a, alu_b;
    wire [2:0]  alu_opcode;
    wire [15:0] alu_result;

    wire [63:0] add_a, add_b, add_sum;
    wire        add_cin, add_cout;

    wire        reg_write;
    wire [3:0]  reg_addr;
    wire [15:0] reg_wdata, reg_rdata;

    dispatcher u_disp (
        .clk        (clk),
        .reset_n    (reset_n),
        // FIFO
        .fifo_empty (fifo_empty),
        .fifo_head  (fifo_head),
        .fifo_pop   (fifo_pop),
        // power
        .wake_req   (wake_req),
        .sleep_req  (sleep_req),
        .fu_active  (fu_active),
        // FU control
        .fu_start   (fu_start),
        .fu_done    (fu_done),
        // ALU
        .alu_a      (alu_a),
        .alu_b      (alu_b),
        .alu_opcode (alu_opcode),
        .alu_result (alu_result),
        // adder
        .add_a      (add_a),
        .add_b      (add_b),
        .add_cin    (add_cin),
        .add_sum    (add_sum),
        .add_cout   (add_cout),
        // register file
        .reg_write  (reg_write),
        .reg_addr   (reg_addr),
        .reg_wdata  (reg_wdata),
        .reg_rdata  (reg_rdata),
        // response
        .resp_valid (resp_valid),
        .resp_data  (resp_data),
        .resp_unit  (resp_unit)
    );

    // ------------------------------------------------------------------
    // Functional units
    // ------------------------------------------------------------------
    fu_alu u_alu (
        .clk     (clk),
        .reset_n (reset_n),
        .start   (fu_start[`FU_ALU]),
        .a       (alu_a),
        .b       (alu_b),
        .opcode  (alu_opcode),
        .done    (fu_done[`FU_ALU]),
        .result  (alu_result)
    );

    fu_adder u_adder (
        .clk     (clk),
        .reset_n (reset_n),
        .start   (fu_start[`FU_ADD]),
        .a       (add_a),
        .b       (add_b),
        .cin     (add_cin),
        .done    (fu_done[`FU_ADD]),
        .sum     (add_sum),
        .cout    (add_cout)
    );

    reg_file u_reg (
        .clk     (clk),
        .reset_n (reset_n),
        .start   (fu_start[`FU_REG]),
        .write   (reg_write),
        .addr    (reg_addr),
        .wdata   (reg_wdata),
        .done    (fu_done[`FU_REG]),
        .rdata   (reg_rdata)
    );

endmodule
