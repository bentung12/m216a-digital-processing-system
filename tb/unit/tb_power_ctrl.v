// =============================================================================
// tb_power_ctrl.v - unit test for power_ctrl
// Author : <owner: B>
// For each FU: wake_req pulse -> WAKING for exactly WAKE_CYCLES cycles ->
// ACTIVE -> sleep_req -> SLEEP. Also back-to-back wakes of the same FU and
// reset in the middle of WAKING / ACTIVE.
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_power_ctrl;
    localparam real CLK_PERIOD = 0.6;

    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg        reset_n;
    reg  [2:0] wake_req, sleep_req;
    wire [2:0] fu_active, fu_waking;

    power_ctrl #(.WAKE_CYCLES(`WAKE_CYCLES)) dut (
        .clk(clk), .reset_n(reset_n), .wake_req(wake_req), .sleep_req(sleep_req),
        .fu_active(fu_active), .fu_waking(fu_waking));

    integer n_errors = 0, n_checks = 0;

    // stop early instead of printing thousands of identical failures
    always @(posedge clk) if (n_errors >= 50) begin
        $display("tb_power_ctrl: stopping after 50 errors  FAIL");
        $finish;
    end

    task expect_state(input [2:0] act, input [2:0] wak, input [255:0] where);
        begin
            n_checks = n_checks + 1;
            if (fu_active !== act || fu_waking !== wak) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR %0s: active=%b waking=%b, expected active=%b waking=%b",
                         $time, where, fu_active, fu_waking, act, wak);
            end
        end
    endtask

    // Full wake/sleep cycle for FU k. Counts WAKING cycles as seen at posedges.
    task wake_sleep(input integer k);
        integer n;
        begin
            @(negedge clk) wake_req = 3'b001 << k;
            @(negedge clk) wake_req = 3'b000;
            n = 0;
            while (fu_waking[k] && n < 100) begin @(negedge clk); n = n + 1; end
            // Spec: wake starts at edge n, WAKING through edge n+10. With a
            // registered fu_waking that is 10 negedges seen high here.
            if (n != `WAKE_CYCLES) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR FU%0d waking observed for %0d cycles after wake_req", $time, k, n);
            end
            expect_state(3'b001 << k, 3'b000, "after wake-up");
            repeat (3) @(negedge clk);
            expect_state(3'b001 << k, 3'b000, "holding ACTIVE");
            sleep_req = 3'b001 << k;
            @(negedge clk) sleep_req = 3'b000;
            @(negedge clk);
            expect_state(3'b000, 3'b000, "after sleep");
        end
    endtask

    task do_reset;
        begin
            reset_n = 1'b0;
            repeat (2) @(posedge clk);
            @(negedge clk) reset_n = 1'b1;
        end
    endtask

    integer k;
    initial begin
        wake_req = 3'b000; sleep_req = 3'b000;
        do_reset;
        expect_state(3'b000, 3'b000, "after reset (all SLEEP)");

        for (k = 0; k < 3; k = k + 1) wake_sleep(k);
        wake_sleep(1); wake_sleep(1);                     // same FU back to back

        // reset during WAKING
        @(negedge clk) wake_req = 3'b100;
        @(negedge clk) wake_req = 3'b000;
        repeat (4) @(negedge clk);
        do_reset;
        expect_state(3'b000, 3'b000, "reset during WAKING");

        // reset during ACTIVE
        @(negedge clk) wake_req = 3'b001;
        @(negedge clk) wake_req = 3'b000;
        repeat (`WAKE_CYCLES + 3) @(negedge clk);
        do_reset;
        expect_state(3'b000, 3'b000, "reset during ACTIVE");

        wake_sleep(0);                                     // works again after reset

        $display("tb_power_ctrl: checks=%0d errors=%0d  %s",
                 n_checks, n_errors, (n_errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
