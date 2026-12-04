// ======================================================================
// tb_fu_adder.v
// Owner: Person 1
// Self-checking unit testbench for fu_adder.
//
// Covers:
//   - Hard-coded corner cases: zero, all-ones, full carry chain
//     propagation, carry-in only, carry-out generation
//   - Carry generated at every bit position k and propagated to bit 63
//   - Randomized operands with fixed seed
//   - Operands captured on the start edge (inputs scrambled after)
//   - done is a one-cycle pulse; no spurious or duplicated done
//   - start->done latency (checked against EXP_LAT and reported)
//   - Reset during an in-flight operation cancels it
//
// The same testbench checks both adders; only the expected latency differs
// (baseline = 2 cycles, the default; optimized = 1 cycle).
//
// Run baseline (ModelSim):
//     vlog rtl/baseline/fu_adder.v tb/unit/tb_fu_adder.v
//     vsim -c tb_fu_adder -do "run -all; quit"
// Run optimized (ModelSim):
//     vlog rtl/opt/fu_adder.v tb/unit/tb_fu_adder.v
//     vsim -c -gEXP_LAT=1 tb_fu_adder -do "run -all; quit"
// Run (Icarus):    iverilog [-P tb_fu_adder.EXP_LAT=1] -o sim_add \
//                      rtl/<baseline|opt>/fu_adder.v tb/unit/tb_fu_adder.v
//                  vvp sim_add
// ======================================================================
`timescale 1ns/1ps

module tb_fu_adder;

    parameter CLK_PERIOD = 10;
    parameter EXP_LAT    = 2;      // expected start->done latency (cycles)
    parameter TIMEOUT    = 20;     // per-operation timeout (cycles)
    parameter N_RANDOM   = 20000;  // randomized operations
    parameter SEED       = 216;    // fixed seed for reproducibility
    parameter MAX_PRINT  = 20;

    // DUT signals
    reg         clk;
    reg         reset_n;
    reg         start;
    reg  [63:0] a, b;
    reg         cin;
    wire        done;
    wire [63:0] sum;
    wire        cout;

    fu_adder dut (
        .clk     (clk),
        .reset_n (reset_n),
        .start   (start),
        .a       (a),
        .b       (b),
        .cin     (cin),
        .done    (done),
        .sum     (sum),
        .cout    (cout)
    );

    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    // Bookkeeping
    integer errors;
    integer ops_issued;
    integer ops_checked;
    integer done_count;
    integer lat;
    integer lat_seen;
    integer seed;
    integer k, n;

    reg [63:0] ra, rb;
    reg        rc;

    always @(posedge clk)
        if (reset_n && done) done_count = done_count + 1;

    // 64-bit random value from two 32-bit $random calls
    function [63:0] rand64;
        input dummy;
        begin
            rand64 = {$random(seed), $random(seed)};
        end
    endfunction

    // ------------------------------------------------------------------
    // Issue one add; expected value computed as a 65-bit reference.
    // ------------------------------------------------------------------
    task run_op;
        input [63:0] ta, tb;
        input        tc;
        reg   [64:0] expected;
        begin
            expected = {1'b0, ta} + {1'b0, tb} + {64'b0, tc};

            @(negedge clk);
            a = ta; b = tb; cin = tc; start = 1'b1;
            ops_issued = ops_issued + 1;

            @(negedge clk);              // start edge has passed
            start = 1'b0;
            a = ~ta; b = ~tb; cin = ~tc; // must be ignored

            lat = 1;
            while (!done && lat < TIMEOUT) begin
                @(negedge clk);
                lat = lat + 1;
            end

            if (!done) begin
                errors = errors + 1;
                if (errors <= MAX_PRINT)
                    $display("ERROR %0t: TIMEOUT a=%h b=%h cin=%b", $time, ta, tb, tc);
            end
            else begin
                ops_checked = ops_checked + 1;
                if (lat_seen < 0) lat_seen = lat;
                if (lat != EXP_LAT) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: latency %0d, expected %0d", $time, lat, EXP_LAT);
                end
                if ({cout, sum} !== expected) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: a=%h b=%h cin=%b -> cout=%b sum=%h, expected cout=%b sum=%h",
                                 $time, ta, tb, tc, cout, sum, expected[64], expected[63:0]);
                end
                @(negedge clk);
                if (done !== 1'b0) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: done held high for more than one cycle", $time);
                end
            end
        end
    endtask

    // ------------------------------------------------------------------
    // Test sequence
    // ------------------------------------------------------------------
    initial begin
        errors      = 0;
        ops_issued  = 0;
        ops_checked = 0;
        done_count  = 0;
        lat_seen    = -1;
        seed        = SEED;
        reset_n     = 1'b0;
        start       = 1'b0;
        a = 64'd0; b = 64'd0; cin = 1'b0;

        repeat (3) @(negedge clk);
        if (done !== 1'b0 || {cout, sum} !== 65'd0) begin
            errors = errors + 1;
            $display("ERROR: during reset done=%b cout=%b sum=%h (expected 0)", done, cout, sum);
        end
        reset_n = 1'b1;

        // --- Hard-coded corner cases ---
        $display("[%0t] Corner cases", $time);
        run_op(64'h0, 64'h0, 1'b0);                                   // 0
        run_op(64'h0, 64'h0, 1'b1);                                   // cin only -> 1
        run_op(64'hFFFF_FFFF_FFFF_FFFF, 64'h0, 1'b1);                 // full chain via cin -> cout=1, sum=0
        run_op(64'hFFFF_FFFF_FFFF_FFFF, 64'h1, 1'b0);                 // full chain via b -> cout=1, sum=0
        run_op(64'hFFFF_FFFF_FFFF_FFFF, 64'hFFFF_FFFF_FFFF_FFFF, 1'b0); // cout=1, sum=..FE
        run_op(64'hFFFF_FFFF_FFFF_FFFF, 64'hFFFF_FFFF_FFFF_FFFF, 1'b1); // cout=1, sum=..FF
        run_op(64'h8000_0000_0000_0000, 64'h8000_0000_0000_0000, 1'b0); // MSB carry-out only
        run_op(64'hAAAA_AAAA_AAAA_AAAA, 64'h5555_5555_5555_5555, 1'b0); // all propagate, no carry
        run_op(64'hAAAA_AAAA_AAAA_AAAA, 64'h5555_5555_5555_5555, 1'b1); // all propagate + cin -> ripple to cout
        run_op(64'h7FFF_FFFF_FFFF_FFFF, 64'h1, 1'b0);                 // carry into MSB, no cout

        // --- Carry generated at bit k, propagated to the top ---
        $display("[%0t] Carry generate/propagate at every bit", $time);
        for (k = 0; k < 64; k = k + 1) begin
            // a has ones from bit k upward, b has a single one at bit k:
            // carry generated at k ripples through every higher bit to cout
            run_op(~((64'd1 << k) - 64'd1), 64'd1 << k, 1'b0);
            // carry-in rippling through k ones
            run_op((64'd1 << k) - 64'd1, 64'd0, 1'b1);
        end

        // --- Randomized ---
        $display("[%0t] %0d randomized operations (seed=%0d)", $time, N_RANDOM, SEED);
        for (n = 0; n < N_RANDOM; n = n + 1) begin
            ra = rand64(0);
            rb = rand64(0);
            rc = $random(seed);
            run_op(ra, rb, rc);
        end

        // --- Reset during an in-flight operation ---
        $display("[%0t] Reset during execution", $time);
        @(negedge clk);
        a = 64'hFFFF_FFFF_FFFF_FFFF; b = 64'h1; cin = 1'b1; start = 1'b1;
        @(negedge clk);
        start = 1'b0;
        reset_n = 1'b0;
        @(negedge clk);
        if (done !== 1'b0 || {cout, sum} !== 65'd0) begin
            errors = errors + 1;
            $display("ERROR: reset did not clear done/result");
        end
        reset_n = 1'b1;
        repeat (TIMEOUT) begin
            @(negedge clk);
            if (done) begin
                errors = errors + 1;
                $display("ERROR %0t: canceled operation produced done", $time);
            end
        end
        run_op(64'd123456789, 64'd987654321, 1'b1);

        repeat (20) @(negedge clk);

        // --- Summary ---
        if (done_count != ops_checked) begin
            errors = errors + 1;
            $display("ERROR: %0d done pulses seen for %0d completed operations",
                     done_count, ops_checked);
        end

        $display("--------------------------------------------------");
        $display("tb_fu_adder: %0d ops issued, %0d checked, start->done latency = %0d cycles",
                 ops_issued, ops_checked, lat_seen);
        if (errors == 0) $display("tb_fu_adder: PASS");
        else             $display("tb_fu_adder: FAIL (%0d errors)", errors);
        $display("--------------------------------------------------");
        $finish;
    end

endmodule
