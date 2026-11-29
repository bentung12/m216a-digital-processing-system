// =============================================================================
// tb_power_workload.v - fixed workload for power measurement (baseline AND opt)
// Author : <owner: D>
//
// Spec-recommended reproducible workload:
//   - 300 requests, 100 per FU, issued in the order ALU, ADD, REG, ALU, ...
//   - ALU opcodes cycle 0..7; REG alternates write, read; fixed seed operands
//   - requester holds valid/fields stable under backpressure (same driver
//     policy as the system TB); run until all responses complete
//   - activity is recorded only AFTER reset (reset excluded from the
//     measurement interval); all wake-up and execution cycles included
//
// Output: sim/power_<DESIGN>.vcd for vcd2saif (or swap in your lab's SAIF
// flow, e.g. VCS $set_toggle_region/$toggle_start/$toggle_stop/$toggle_report).
// The printed elapsed cycles and completed requests go straight into the
// report: energy/request = P_avg x (cycles x 600 ps) / completed.
//
// Run with +define+DESIGN_OPT for the optimized design's output filename.
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_power_workload;

    localparam real CLK_PERIOD = 0.6;
    localparam      N_PER_FU   = 100;
    localparam      SEED = 216;            // documented fixed seed
    integer         seed = SEED;

    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg         reset_n;
    reg         req_valid;
    reg  [1:0]  req_unit;
    reg  [2:0]  req_opcode;
    reg  [63:0] req_a, req_b;
    reg  [3:0]  req_addr;
    reg         req_cin, req_write;
    wire        req_ready, resp_valid;
    wire [64:0] resp_data;
    wire [1:0]  resp_unit;

    Project_Top dut (
        .clk(clk), .reset_n(reset_n),
        .req_valid(req_valid), .req_ready(req_ready),
        .req_unit(req_unit), .req_opcode(req_opcode),
        .req_a(req_a), .req_b(req_b), .req_addr(req_addr),
        .req_cin(req_cin), .req_write(req_write),
        .resp_valid(resp_valid), .resp_data(resp_data), .resp_unit(resp_unit)
    );

    integer n_sent = 0, n_done = 0, cycles = 0;
    reg     measuring = 1'b0;

    always @(posedge clk) begin
        if (measuring) cycles = cycles + 1;
        if (reset_n && resp_valid) n_done = n_done + 1;
    end

    task send_req(input [1:0] unit, input [2:0] op, input [63:0] a, input [63:0] b,
                  input [3:0] addr, input cin, input write);
        begin
            @(negedge clk);
            req_valid = 1'b1;
            req_unit  = unit;  req_opcode = op;
            req_a     = a;     req_b      = b;
            req_addr  = addr;  req_cin    = cin;  req_write = write;
            @(posedge clk);
            while (!(reset_n && req_ready)) @(posedge clk);
            #(CLK_PERIOD/4) req_valid = 1'b0;
            n_sent = n_sent + 1;
        end
    endtask

    integer i, timeout;
    initial begin
        req_valid = 1'b0; req_unit = 2'b00; req_opcode = 3'd0;
        req_a = 64'd0; req_b = 64'd0; req_addr = 4'd0; req_cin = 1'b0; req_write = 1'b0;
        reset_n = 1'b0;
        repeat (5) @(posedge clk);
        @(negedge clk) reset_n = 1'b1;
        @(negedge clk);

        // ---- start of measurement interval ----
        `ifdef DESIGN_OPT
            $dumpfile("sim/power_opt.vcd");
        `else
            $dumpfile("sim/power_baseline.vcd");
        `endif
        $dumpvars(0, dut);
        measuring = 1'b1;

        for (i = 0; i < N_PER_FU; i = i + 1) begin
            send_req(`UNIT_ALU, i % 8, {56'd0, $random(seed)}, {56'd0, $random(seed)},
                     4'd0, 1'b0, 1'b0);
            send_req(`UNIT_ADD, 3'd0, {$random(seed), $random(seed)},
                     {$random(seed), $random(seed)}, 4'd0, $random(seed), 1'b0);
            send_req(`UNIT_REG, 3'd0, {48'd0, $random(seed)}, 64'd0,
                     $random(seed), 1'b0, (i % 2) == 0);        // write, read, ...
        end

        timeout = 0;
        while (n_done < n_sent && timeout < 1000) begin
            @(posedge clk);
            timeout = timeout + 1;
        end
        @(posedge clk);
        measuring = 1'b0;
        $dumpoff;
        // ---- end of measurement interval ----

        $display("==================================================");
        $display(" requests sent=%0d  completed=%0d  elapsed cycles=%0d",
                 n_sent, n_done, cycles);
        $display(" measurement duration = %0d x 600 ps = %0.3f ns",
                 cycles, cycles * CLK_PERIOD);
        if (n_done != n_sent) $display(" WARNING: not all requests completed");
        $display("==================================================");
        $finish;
    end

endmodule
