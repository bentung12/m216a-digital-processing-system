// =============================================================================
// tb_reg_file.v - unit test for reg_file
// Author : <owner: A>
// Reset-to-zero, write/read-back of every register, overwrite, random mix,
// reset clearing contents. Checked against ref_model.vh's reg_model.
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_reg_file;
    localparam real CLK_PERIOD  = 0.6;
    localparam      MAX_LATENCY = 20;

    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg         reset_n, start, write;
    reg  [3:0]  addr;
    reg  [15:0] wdata;
    wire        done;
    wire [15:0] rdata;

    reg_file dut (.clk(clk), .reset_n(reset_n), .start(start), .write(write),
                  .addr(addr), .wdata(wdata), .done(done), .rdata(rdata));

    `include "ref_model.vh"

    integer n_checks = 0, n_errors = 0, seed = 216;

    // stop early instead of printing thousands of identical failures
    always @(posedge clk) if (n_errors >= 50) begin
        $display("tb_reg_file: stopping after 50 errors  FAIL");
        $finish;
    end

    task access(input twrite, input [3:0] taddr, input [15:0] tdata);
        integer lat;
        reg [64:0] expected;
        begin
            expected = ref_response(`UNIT_REG, 3'd0, {48'd0, tdata}, 64'd0, taddr, 1'b0, twrite);
            @(negedge clk) begin write = twrite; addr = taddr; wdata = tdata; start = 1'b1; end
            @(posedge clk);
            #(CLK_PERIOD/4) start = 1'b0;
            lat = 0;
            @(posedge clk); lat = lat + 1;
            while (!done && lat < MAX_LATENCY) begin @(posedge clk); lat = lat + 1; end
            n_checks = n_checks + 1;
            if (!done) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR no done within %0d cycles", $time, MAX_LATENCY);
            end else if (!twrite && rdata !== expected[15:0]) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR read r%0d: got %h expected %h", $time, taddr, rdata, expected[15:0]);
            end
        end
    endtask

    task do_reset;
        begin
            reset_n = 1'b0;
            reset_reg_model;
            repeat (3) @(posedge clk);
            @(negedge clk) reset_n = 1'b1;
        end
    endtask

    integer i;
    initial begin
        start = 1'b0; write = 1'b0; addr = 4'd0; wdata = 16'd0;
        do_reset;

        for (i = 0; i < 16; i = i + 1) access(1'b0, i, 16'd0);          // reset value
        for (i = 0; i < 16; i = i + 1) access(1'b1, i, 16'h1000 * i + i);
        repeat (30) @(posedge clk);                                     // idle (SLEEP-like)
        for (i = 0; i < 16; i = i + 1) access(1'b0, i, 16'd0);          // retained
        access(1'b1, 4'd7, 16'hFFFF); access(1'b0, 4'd7, 16'd0);        // overwrite
        for (i = 0; i < 500; i = i + 1) access($random(seed), $random(seed), $random(seed));
        do_reset;                                                       // reset clears
        for (i = 0; i < 16; i = i + 1) access(1'b0, i, 16'd0);

        $display("tb_reg_file: checks=%0d errors=%0d  %s",
                 n_checks, n_errors, (n_errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
