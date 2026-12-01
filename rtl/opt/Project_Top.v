`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project (OPTIMIZED)
// Project_Top : identical external interface / protocol to the baseline.
//   Compressed 131-bit FIFO payload (baseline: 139 bits):
//     unit(2) | X = req_a(64) | Y(64) | Z(1)
//     Y[3:0]  = REG ? req_addr   : req_b[3:0]     (req_unit[1] = 1 -> REG)
//     Y[10:8] = ADD ? req_b[10:8]: req_opcode     (req_unit[0] = 1 -> ADD)
//     Z       = ADD ? req_cin    : req_write
//   Unused fields of the selected operation are ignored (spec), so the
//   overlay is lossless.  Saves 8 b x (3 FIFO entries + 1 cur) = 32 flops.
//   req_ready = reset_n & (!full | pop)
// ============================================================================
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
    // ---------------- Other logic (top-level glue) ----------------
    wire         fifo_full, fifo_empty, fifo_pop;
    wire [130:0] fifo_head;
    wire         fifo_push = req_valid & req_ready;

    wire [63:0] y;
    assign y[63:11] = req_b[63:11];
    assign y[10:8]  = req_unit[0] ? req_b[10:8] : req_opcode;
    assign y[7:4]   = req_b[7:4];
    assign y[3:0]   = req_unit[1] ? req_addr    : req_b[3:0];
    wire   z        = req_unit[0] ? req_cin     : req_write;

    wire [130:0] fifo_din = {req_unit, req_a, y, z};

    assign req_ready = reset_n & (~fifo_full | fifo_pop);

    wire [2:0]  wake_req, sleep_req, fu_active, fu_waking, fu_wake_done;
    wire [2:0]  fu_start, fu_done;
    wire [63:0] add_a, add_b, add_sum;
    wire        add_cin, add_cout;
    wire [7:0]  alu_a, alu_b;
    wire [2:0]  alu_op;
    wire        reg_write;
    wire [3:0]  reg_addr;
    wire [15:0] reg_wdata, alu_result, reg_rdata;

    // ---------------- Request FIFO ----------------
    req_fifo #(.WIDTH(131), .DEPTH(3)) u_fifo (
        .clk(clk), .reset_n(reset_n),
        .push(fifo_push), .pop(fifo_pop),
        .data_in(fifo_din), .data_out(fifo_head),
        .full(fifo_full), .empty(fifo_empty)
    );

    // ---------------- Dispatcher ----------------
    dispatcher u_disp (
        .clk(clk), .reset_n(reset_n),
        .fifo_empty(fifo_empty), .fifo_head(fifo_head), .fifo_pop(fifo_pop),
        .wake_req(wake_req), .sleep_req(sleep_req),
        .fu_active(fu_active), .fu_wake_done(fu_wake_done),
        .fu_start(fu_start),
        .add_a(add_a), .add_b(add_b), .add_cin(add_cin),
        .alu_a(alu_a), .alu_b(alu_b), .alu_op(alu_op),
        .reg_write(reg_write), .reg_addr(reg_addr), .reg_wdata(reg_wdata),
        .fu_done(fu_done),
        .add_result({add_cout, add_sum}), .alu_result(alu_result),
        .reg_result(reg_rdata),
        .resp_valid(resp_valid), .resp_data(resp_data), .resp_unit(resp_unit)
    );

    // ---------------- Power controller ----------------
    power_ctrl #(.WAKE_CYCLES(10)) u_pwr (
        .clk(clk), .reset_n(reset_n),
        .wake_req(wake_req), .sleep_req(sleep_req),
        .fu_active(fu_active), .fu_waking(fu_waking),
        .fu_wake_done(fu_wake_done)
    );

    // ---------------- Functional units ----------------
    fu_alu u_alu (
        .clk(clk), .reset_n(reset_n), .start(fu_start[0]),
        .a(alu_a), .b(alu_b), .opcode(alu_op),
        .result(alu_result), .done(fu_done[0])
    );

    fu_adder u_adder (
        .clk(clk), .reset_n(reset_n), .start(fu_start[1]),
        .a(add_a), .b(add_b), .cin(add_cin),
        .sum(add_sum), .cout(add_cout), .done(fu_done[1])
    );

    reg_file u_reg (
        .clk(clk), .reset_n(reset_n), .start(fu_start[2]),
        .write(reg_write), .addr(reg_addr), .wdata(reg_wdata),
        .rdata(reg_rdata), .done(fu_done[2])
    );
endmodule
