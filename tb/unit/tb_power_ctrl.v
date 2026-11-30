`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project
// tb_power_ctrl : self-checking unit testbench for power_ctrl
//   Works with BOTH versions (same ports):
//     rtl/baseline/power_ctrl.v   (one FSM + one counter per FU)
//     rtl/optimized/power_ctrl.v  (per-FU state, one shared counter)
//
//   Spec rules checked
//     R1  after reset every FU is SLEEP (waking = active = 0)
//     R2  wake_req sampled at edge n -> WAKING for exactly 10 complete cycles
//         (edges n+1 .. n+9 still WAKING), ACTIVE after edge n+10
//     R3  fu_wake_done[u] = 1 only in the 10th (last) WAKING cycle
//     R4  ACTIVE is held until sleep_req (no automatic sleep)
//     R5  sleep_req -> SLEEP at the next edge, from ACTIVE or from WAKING;
//         a new wake afterwards again takes the full 10 cycles
//     R6  wake_req to an ACTIVE FU is ignored (stays ACTIVE, no re-wake)
//     R7  reset_n low in the middle of WAKING -> SLEEP immediately (async)
//     R8  FUs are independent: waking / sleeping one FU does not change
//         the others; two FUs woken on the same edge both take 10 cycles
//   Not exercised (never produced by the dispatcher, and not supported by the
//   optimized shared counter): a 2nd FU woken while another FU is WAKING.
//
//   Inputs are driven and outputs checked on the falling edge, so every check
//   sees the state after the preceding rising edge.
//   Run:  vlog ../../rtl/baseline/power_ctrl.v tb_power_ctrl.v
//         vsim -novopt -onfinish stop work.tb_power_ctrl ; run -all
//   PASS line:  "TB_POWER_CTRL PASSED"
// ============================================================================
module tb_power_ctrl;
    localparam WAKE = 10;
    localparam TCLK = 0.6;            // 600 ps, as in the spec

    reg        clk = 1'b0;
    reg        reset_n = 1'b0;
    reg  [2:0] wake_req = 3'b000;
    reg  [2:0] sleep_req = 3'b000;
    wire [2:0] fu_active, fu_waking, fu_wake_done;

    integer errors = 0;
    integer checks = 0;

    always #(TCLK/2) clk = ~clk;

    power_ctrl #(.WAKE_CYCLES(WAKE)) dut (
        .clk(clk), .reset_n(reset_n),
        .wake_req(wake_req), .sleep_req(sleep_req),
        .fu_active(fu_active), .fu_waking(fu_waking),
        .fu_wake_done(fu_wake_done)
    );

    // ---------------------------------------------------------------- helpers
    task expect;   // compare all three status vectors
        input [2:0]   act, wak, wdn;
        input [8*40:1] tag;
        begin
            checks = checks + 1;
            if (fu_active !== act || fu_waking !== wak || fu_wake_done !== wdn) begin
                errors = errors + 1;
                $display("ERROR @%0t %0s: active=%b(exp %b) waking=%b(exp %b) wake_done=%b(exp %b)",
                         $time, tag, fu_active, act, fu_waking, wak, fu_wake_done, wdn);
            end
        end
    endtask

    task cycle;    // advance to the next falling edge
        begin @(negedge clk); end
    endtask

    // pulse wake_req for one cycle (sampled at the next rising edge = edge n)
    // and return at the falling edge right after edge n
    task pulse_wake;
        input [2:0] m;
        begin
            wake_req = m; cycle; wake_req = 3'b000;
        end
    endtask

    task pulse_sleep;
        input [2:0] m;
        begin
            sleep_req = m; cycle; sleep_req = 3'b000;
        end
    endtask

    // full 10-cycle wake check for mask m; 'others' = FUs that must stay ACTIVE
    task check_wake;
        input [2:0] m;
        input [2:0] others;
        input [8*40:1] tag;
        integer k;
        begin
            pulse_wake(m);                       // now just after edge n
            for (k = 0; k < WAKE; k = k + 1) begin
                // after edge n+k (k = 0..9): still WAKING, done only at k = 9
                expect(others, m, (k == WAKE-1) ? m : 3'b000, tag);
                cycle;
            end
            expect(others | m, 3'b000, 3'b000, tag); // after edge n+10: ACTIVE
        end
    endtask

    integer k;

    // ------------------------------------------------------------------ tests
    initial begin
        // R1: reset
        repeat (3) cycle;
        expect(3'b000, 3'b000, 3'b000, "R1 in reset");
        reset_n = 1'b1;
        repeat (2) cycle;
        expect(3'b000, 3'b000, 3'b000, "R1 after reset");

        // R2/R3/R4/R5: each FU alone
        for (k = 0; k < 3; k = k + 1) begin
            check_wake(3'b001 << k, 3'b000, "R2/R3 single wake");
            repeat (5) begin cycle; expect(3'b001 << k, 3'b000, 3'b000, "R4 hold ACTIVE"); end
            pulse_sleep(3'b001 << k);
            expect(3'b000, 3'b000, 3'b000, "R5 sleep from ACTIVE");
            cycle;
        end

        // R5: sleep in the middle of WAKING, then a full new wake
        pulse_wake(3'b010);
        repeat (4) cycle;
        expect(3'b000, 3'b010, 3'b000, "R5 mid-wake");
        pulse_sleep(3'b010);
        expect(3'b000, 3'b000, 3'b000, "R5 sleep from WAKING");
        cycle;
        check_wake(3'b010, 3'b000, "R5 re-wake full 10 cycles");

        // R6: wake_req to an ACTIVE FU is ignored
        pulse_wake(3'b010);
        expect(3'b010, 3'b000, 3'b000, "R6 wake while ACTIVE");
        repeat (WAKE + 2) begin cycle; expect(3'b010, 3'b000, 3'b000, "R6 still ACTIVE"); end

        // R8: FU1 ACTIVE, wake FU0 -> FU1 unaffected; sleep FU1 -> FU0 unaffected
        check_wake(3'b001, 3'b010, "R8 wake FU0 while FU1 ACTIVE");
        pulse_sleep(3'b010);
        expect(3'b001, 3'b000, 3'b000, "R8 sleep FU1 only");
        pulse_sleep(3'b001);
        expect(3'b000, 3'b000, 3'b000, "R8 sleep FU0");
        cycle;

        // R8: two FUs woken on the same edge
        check_wake(3'b101, 3'b000, "R8 simultaneous wake FU0+FU2");
        pulse_sleep(3'b101);
        expect(3'b000, 3'b000, 3'b000, "R8 sleep both");
        cycle;

        // R7: asynchronous reset in the middle of WAKING
        pulse_wake(3'b100);
        repeat (3) cycle;
        #(TCLK/4) reset_n = 1'b0;               // between clock edges
        #(TCLK/8);
        expect(3'b000, 3'b000, 3'b000, "R7 async reset");
        cycle; reset_n = 1'b1; cycle;
        expect(3'b000, 3'b000, 3'b000, "R7 after reset");
        check_wake(3'b100, 3'b000, "R7 wake after reset");

        // summary
        $display("TB_POWER_CTRL: checks = %0d, errors = %0d", checks, errors);
        if (errors == 0) $display("TB_POWER_CTRL PASSED");
        else             $display("TB_POWER_CTRL FAILED");
        $finish;
    end

    // safety timeout
    initial begin
        #(TCLK * 2000);
        $display("TB_POWER_CTRL TIMEOUT"); $finish;
    end
endmodule
