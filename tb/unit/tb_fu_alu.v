// =============================================================================
// tb_fu_alu.v - unit test for fu_alu (exhaustive: every a, b, opcode)
// Author : <owner: A>
// 256 x 256 x 8 = 524,288 operations checked against ref_model.vh.
// Compile with +define+QUICK to run only boundary values + 2000 random ops.
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_fu_alu;
    localparam real CLK_PERIOD  = 0.6;
    localparam      MAX_LATENCY = 20;

    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg        reset_n, start;
    reg  [7:0] a, b;
    reg  [2:0] opcode;
    wire       done;
    wire [15:0] result;

    fu_alu dut (.clk(clk), .reset_n(reset_n), .start(start),
                .a(a), .b(b), .opcode(opcode), .done(done), .result(result));

    `include "ref_model.vh"

    integer n_checks = 0, n_errors = 0, latency = -1, seed = 216;

    // stop early instead of printing thousands of identical failures
    always @(posedge clk) if (n_errors >= 50) begin
        $display("tb_fu_alu: stopping after 50 errors  FAIL");
        $finish;
    end

    // Pulse start with the current a/b/opcode, wait for done, check result
    task run_check;
        integer lat;
        reg [15:0] expected;
        begin
            expected = ref_alu(a, b, opcode);
            @(negedge clk) start = 1'b1;
            @(posedge clk);                      // start sampled here
            #(CLK_PERIOD/4) start = 1'b0;
            lat = 0;
            @(posedge clk); lat = lat + 1;
            while (!done && lat < MAX_LATENCY) begin @(posedge clk); lat = lat + 1; end
            n_checks = n_checks + 1;
            if (!done) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR no done within %0d cycles (op=%0d a=%0d b=%0d)", $time, MAX_LATENCY, opcode, a, b);
            end else begin
                if (latency < 0) latency = lat;
                if (result !== expected) begin
                    n_errors = n_errors + 1;
                    if (n_errors <= 20)
                        $display("%0t ERROR op=%0d a=%0d b=%0d: got %h expected %h", $time, opcode, a, b, result, expected);
                end
            end
        end
    endtask

    integer ia, ib, iop;
    initial begin
        check_alu_opcodes_defined;
        start = 1'b0; a = 8'd0; b = 8'd0; opcode = 3'd0;
        reset_n = 1'b0;
        repeat (3) @(posedge clk);
        @(negedge clk) reset_n = 1'b1;

    `ifdef QUICK
        for (iop = 0; iop < 8; iop = iop + 1) begin
            opcode = iop;
            a = 255; b = 255; run_check;
            a = 0;   b = 255; run_check;
            a = 255; b = 0;   run_check;
            a = 0;   b = 0;   run_check;
        end
        for (ia = 0; ia < 2000; ia = ia + 1) begin
            a = $random(seed); b = $random(seed); opcode = $random(seed); run_check;
        end
    `else
        for (iop = 0; iop < 8; iop = iop + 1)
            for (ia = 0; ia < 256; ia = ia + 1)
                for (ib = 0; ib < 256; ib = ib + 1) begin
                    opcode = iop; a = ia; b = ib; run_check;
                end
    `endif

        $display("tb_fu_alu: checks=%0d errors=%0d latency(start->done)=%0d cycles  %s",
                 n_checks, n_errors, latency, (n_errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
