`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project (BASELINE)
// Project_Top : FIFO + dispatcher + power controller + ADD / ALU / REG
//   Mandatory external interface (identical in baseline and optimized).
//   req_ready = reset_n & (!full | pop)   (pop valid only when FIFO nonempty)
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
    wire [138:0] fifo_head;
    wire         fifo_push = req_valid & req_ready;
    wire [138:0] fifo_din  = {req_unit, req_opcode, req_a, req_b,
                              req_addr, req_cin, req_write};

    assign req_ready = reset_n & (~fifo_full | fifo_pop);

    wire [2:0]  wake_req, sleep_req, fu_active, fu_waking, fu_wake_done;
    wire [2:0]  fu_start, fu_done;
    wire [63:0] op_a, op_b;
    wire [2:0]  op_opcode;
    wire [3:0]  op_addr;
    wire        op_cin, op_write;
    wire [63:0] add_sum;
    wire        add_cout;
    wire [15:0] alu_result, reg_rdata;

    // ---------------- Request FIFO ----------------
    req_fifo #(.WIDTH(139), .DEPTH(3)) u_fifo (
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
        .op_a(op_a), .op_b(op_b), .op_opcode(op_opcode), .op_addr(op_addr),
        .op_cin(op_cin), .op_write(op_write),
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
        .a(op_a[7:0]), .b(op_b[7:0]), .opcode(op_opcode),
        .result(alu_result), .done(fu_done[0])
    );

    fu_adder u_adder (
        .clk(clk), .reset_n(reset_n), .start(fu_start[1]),
        .a(op_a), .b(op_b), .cin(op_cin),
        .sum(add_sum), .cout(add_cout), .done(fu_done[1])
    );

    reg_file u_reg (
        .clk(clk), .reset_n(reset_n), .start(fu_start[2]),
        .write(op_write), .addr(op_addr), .wdata(op_a[15:0]),
        .rdata(reg_rdata), .done(fu_done[2])
    );
endmodule
