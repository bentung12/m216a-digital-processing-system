// =============================================================================
// tb_fu_adder.v - unit test for fu_adder
// Author : <owner: A>
// Carry-chain corner cases + random operands, checked against ref_model.vh.
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_fu_adder;
    localparam real CLK_PERIOD  = 0.6;
    localparam      MAX_LATENCY = 20;

    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg         reset_n, start, cin;
    reg  [63:0] a, b;
    wire        done, cout;
    wire [63:0] sum;

    fu_adder dut (.clk(clk), .reset_n(reset_n), .start(start),
                  .a(a), .b(b), .cin(cin), .done(done), .sum(sum), .cout(cout));

    `include "ref_model.vh"

    integer n_checks = 0, n_errors = 0, latency = -1, seed = 216;

    // stop early instead of printing thousands of identical failures
    always @(posedge clk) if (n_errors >= 50) begin
        $display("tb_fu_adder: stopping after 50 errors  FAIL");
        $finish;
    end

    task run_check(input [63:0] ta, input [63:0] tb, input tcin);
        integer lat;
        reg [64:0] expected;
        begin
            expected = ref_add(ta, tb, tcin);
            @(negedge clk) begin a = ta; b = tb; cin = tcin; start = 1'b1; end
            @(posedge clk);
            #(CLK_PERIOD/4) start = 1'b0;
            lat = 0;
            @(posedge clk); lat = lat + 1;
            while (!done && lat < MAX_LATENCY) begin @(posedge clk); lat = lat + 1; end
            n_checks = n_checks + 1;
            if (!done) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR no done within %0d cycles", $time, MAX_LATENCY);
            end else begin
                if (latency < 0) latency = lat;
                if ({cout, sum} !== expected) begin
                    n_errors = n_errors + 1;
                    $display("%0t ERROR %h + %h + %b: got %h expected %h",
                             $time, ta, tb, tcin, {cout, sum}, expected);
                end
            end
        end
    endtask

    integer i;
    initial begin
        start = 1'b0; a = 64'd0; b = 64'd0; cin = 1'b0;
        reset_n = 1'b0;
        repeat (3) @(posedge clk);
        @(negedge clk) reset_n = 1'b1;

        run_check(64'hFFFF_FFFF_FFFF_FFFF, 64'd0, 1'b1);   // full-length carry chain
        run_check(64'hFFFF_FFFF_FFFF_FFFF, 64'd1, 1'b0);
        run_check(64'hFFFF_FFFF_FFFF_FFFF, 64'hFFFF_FFFF_FFFF_FFFF, 1'b1);
        run_check(64'd0, 64'd0, 1'b0);
        run_check(64'd0, 64'd0, 1'b1);
        run_check(64'h8000_0000_0000_0000, 64'h8000_0000_0000_0000, 1'b0);
        run_check(64'h5555_5555_5555_5555, 64'hAAAA_AAAA_AAAA_AAAA, 1'b1);
        for (i = 0; i < 64; i = i + 1)                      // carry out of each bit
            run_check(64'd1 << i, 64'd1 << i, 1'b0);
        for (i = 0; i < 5000; i = i + 1)
            run_check({$random(seed), $random(seed)}, {$random(seed), $random(seed)}, $random(seed));

        $display("tb_fu_adder: checks=%0d errors=%0d latency(start->done)=%0d cycles  %s",
                 n_checks, n_errors, latency, (n_errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
