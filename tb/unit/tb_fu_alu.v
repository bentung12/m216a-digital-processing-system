// ======================================================================
// tb_fu_alu.v
// Owner: Person 1
// Self-checking unit testbench for fu_alu.
//
// Covers:
//   - Spec boundary cases (hard-coded expected values)
//   - Exhaustive a, b, opcode sweep (256 x 256 x 8), incl. unused opcodes -> 0
//   - Operands/opcode captured on the start edge (inputs scrambled after)
//   - done is a one-cycle pulse; no spurious or duplicated done
//   - start->done latency (checked against EXP_LAT and reported)
//   - Reset during an in-flight operation cancels it
//
// Run (ModelSim):  vlog rtl/baseline/fu_alu.v tb/unit/tb_fu_alu.v
//                  vsim -c tb_fu_alu -do "run -all; quit"
// Run (Icarus):    iverilog -o sim_alu rtl/baseline/fu_alu.v tb/unit/tb_fu_alu.v
//                  vvp sim_alu
// ======================================================================
`timescale 1ns/1ps

module tb_fu_alu;

    parameter CLK_PERIOD = 10;
    parameter EXP_LAT    = 2;     // expected start->done latency (cycles)
    parameter TIMEOUT    = 20;    // per-operation timeout (cycles)
    parameter MAX_PRINT  = 20;    // cap on printed error messages

    // DUT signals
    reg         clk;
    reg         reset_n;
    reg         start;
    reg  [7:0]  a, b;
    reg  [2:0]  opcode;
    wire        done;
    wire [15:0] result;

    fu_alu dut (
        .clk     (clk),
        .reset_n (reset_n),
        .start   (start),
        .a       (a),
        .b       (b),
        .opcode  (opcode),
        .done    (done),
        .result  (result)
    );

    // Clock
    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    // Bookkeeping
    integer errors;
    integer ops_issued;
    integer ops_checked;
    integer done_count;
    integer lat;
    integer lat_seen;
    integer i, j, k;

    // Count every done pulse to catch spurious/duplicated completions
    always @(posedge clk)
        if (reset_n && done) done_count = done_count + 1;

    // ------------------------------------------------------------------
    // Reference model (Lab 2 encoding)
    // ------------------------------------------------------------------
    function [15:0] alu_ref;
        input [7:0] fa, fb;
        input [2:0] fop;
        reg   [15:0] diff;
        begin
            diff = {8'b0, fa} - {8'b0, fb};
            case (fop)
                3'b000:  alu_ref = {8'b0, fa} + {8'b0, fb};
                3'b001:  alu_ref = diff;
                3'b010:  alu_ref = fa * fb;
                3'b011:  alu_ref = {8'b0, fa & fb};
                3'b100:  alu_ref = {8'b0, fa ^ fb};
                3'b110:  alu_ref = diff << 2;
                default: alu_ref = 16'b0;       // 101, 111 unused
            endcase
        end
    endfunction

    // ------------------------------------------------------------------
    // Issue one operation and check it against `expected`.
    // Drive on negedge, pulse start for one cycle, scramble inputs after
    // the start edge, wait for done, check result and pulse width.
    // ------------------------------------------------------------------
    task run_op;
        input [7:0]  ta, tb;
        input [2:0]  top;
        input [15:0] expected;
        begin
            @(negedge clk);
            a = ta; b = tb; opcode = top; start = 1'b1;
            ops_issued = ops_issued + 1;

            @(negedge clk);              // start edge has passed
            start = 1'b0;
            a = $random; b = $random; opcode = $random;   // must be ignored

            lat = 1;
            while (!done && lat < TIMEOUT) begin
                @(negedge clk);
                lat = lat + 1;
            end

            if (!done) begin
                errors = errors + 1;
                if (errors <= MAX_PRINT)
                    $display("ERROR %0t: TIMEOUT a=%0d b=%0d op=%b (no done after %0d cycles)",
                             $time, ta, tb, top, TIMEOUT);
            end
            else begin
                ops_checked = ops_checked + 1;
                if (lat_seen < 0) lat_seen = lat;
                if (lat != EXP_LAT) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: latency %0d, expected %0d (a=%0d b=%0d op=%b)",
                                 $time, lat, EXP_LAT, ta, tb, top);
                end
                if (result !== expected) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: a=%0d b=%0d op=%b result=%h expected=%h",
                                 $time, ta, tb, top, result, expected);
                end
                // done must be a single-cycle pulse
                @(negedge clk);
                if (done !== 1'b0) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: done held high for more than one cycle", $time);
                end
            end
        end
    endtask

    task do_reset;
        begin
            @(negedge clk);
            reset_n = 1'b0;
            repeat (3) @(negedge clk);
            reset_n = 1'b1;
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
        reset_n     = 1'b0;
        start       = 1'b0;
        a = 8'd0; b = 8'd0; opcode = 3'd0;

        // --- Reset state ---
        repeat (3) @(negedge clk);
        if (done !== 1'b0 || result !== 16'h0000) begin
            errors = errors + 1;
            $display("ERROR: during reset done=%b result=%h (expected 0, 0000)", done, result);
        end
        reset_n = 1'b1;

        // --- Spec boundary cases (hard-coded expectations) ---
        $display("[%0t] Boundary cases", $time);
        run_op(8'd255, 8'd255, 3'b010, 16'hFE01);  // multiply
        run_op(8'd255, 8'd255, 3'b000, 16'h01FE);  // add
        run_op(8'd0,   8'd255, 3'b001, 16'hFF01);  // subtract
        run_op(8'd0,   8'd255, 3'b110, 16'hFC04);  // 4*(A-B)
        run_op(8'd255, 8'd0,   3'b110, 16'h03FC);  // 4*(A-B)
        run_op(8'd255, 8'd255, 3'b101, 16'h0000);  // unused
        run_op(8'd255, 8'd255, 3'b111, 16'h0000);  // unused
        run_op(8'd0,   8'd0,   3'b001, 16'h0000);  // 0 - 0
        run_op(8'd255, 8'd255, 3'b011, 16'h00FF);  // AND
        run_op(8'd255, 8'd255, 3'b100, 16'h0000);  // XOR

        // --- Exhaustive sweep ---
        $display("[%0t] Exhaustive sweep 256 x 256 x 8", $time);
        for (k = 0; k < 8; k = k + 1)
            for (i = 0; i < 256; i = i + 1)
                for (j = 0; j < 256; j = j + 1)
                    run_op(i[7:0], j[7:0], k[2:0], alu_ref(i[7:0], j[7:0], k[2:0]));

        // --- Reset during an in-flight operation ---
        $display("[%0t] Reset during execution", $time);
        @(negedge clk);
        a = 8'd200; b = 8'd100; opcode = 3'b010; start = 1'b1;
        @(negedge clk);
        start = 1'b0;
        reset_n = 1'b0;                          // cancel mid-operation
        @(negedge clk);
        if (done !== 1'b0 || result !== 16'h0000) begin
            errors = errors + 1;
            $display("ERROR: reset did not clear done/result (done=%b result=%h)", done, result);
        end
        reset_n = 1'b1;
        repeat (TIMEOUT) begin
            @(negedge clk);
            if (done) begin
                errors = errors + 1;
                $display("ERROR %0t: canceled operation produced done", $time);
            end
        end
        // DUT still works after reset
        run_op(8'd12, 8'd34, 3'b000, 16'd46);

        // --- Idle: no spurious done ---
        repeat (20) @(negedge clk);

        // --- Summary ---
        if (done_count != ops_checked) begin
            errors = errors + 1;
            $display("ERROR: %0d done pulses seen for %0d completed operations",
                     done_count, ops_checked);
        end

        $display("--------------------------------------------------");
        $display("tb_fu_alu: %0d ops issued, %0d checked, start->done latency = %0d cycles",
                 ops_issued, ops_checked, lat_seen);
        if (errors == 0) $display("tb_fu_alu: PASS");
        else             $display("tb_fu_alu: FAIL (%0d errors)", errors);
        $display("--------------------------------------------------");
        $finish;
    end

endmodule
