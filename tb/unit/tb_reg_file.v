// ======================================================================
// tb_reg_file.v
// Owner: Person 1
// Self-checking unit testbench for reg_file.
//
// Covers:
//   - Reset to zero (all 16 registers read back 0)
//   - Write / read back all 16 registers
//   - Overwrite and read back; neighbouring registers untouched
//   - Write responses return rdata = 0
//   - Retention across a long idle period (models SLEEP/WAKING: no start)
//   - Inputs captured on the start edge (inputs scrambled after)
//   - Randomized read/write sequence against a reference model
//   - done is a one-cycle pulse; no spurious or duplicated done
//   - start->done latency (checked against EXP_LAT and reported)
//   - Reset during an in-flight write cancels it and clears contents
//
// Run (ModelSim):  vlog rtl/baseline/reg_file.v tb/unit/tb_reg_file.v
//                  vsim -c tb_reg_file -do "run -all; quit"
// Run (Icarus):    iverilog -o sim_reg rtl/baseline/reg_file.v tb/unit/tb_reg_file.v
//                  vvp sim_reg
// ======================================================================
`timescale 1ns/1ps

module tb_reg_file;

    parameter CLK_PERIOD = 10;
    parameter EXP_LAT    = 1;      // expected start->done latency (cycles)
    parameter TIMEOUT    = 20;
    parameter N_RANDOM   = 5000;
    parameter SEED       = 216;
    parameter IDLE_CYCLES = 200;   // idle period for retention check
    parameter MAX_PRINT  = 20;

    // DUT signals
    reg         clk;
    reg         reset_n;
    reg         start;
    reg         write;
    reg  [3:0]  addr;
    reg  [15:0] wdata;
    wire        done;
    wire [15:0] rdata;

    reg_file dut (
        .clk     (clk),
        .reset_n (reset_n),
        .start   (start),
        .write   (write),
        .addr    (addr),
        .wdata   (wdata),
        .done    (done),
        .rdata   (rdata)
    );

    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    // Reference model
    reg [15:0] model [0:15];

    // Bookkeeping
    integer errors;
    integer ops_issued;
    integer ops_checked;
    integer done_count;
    integer lat;
    integer lat_seen;
    integer seed;
    integer i, n;

    reg        rw;
    reg [3:0]  raddr;
    reg [15:0] rwd;

    always @(posedge clk)
        if (reset_n && done) done_count = done_count + 1;

    // ------------------------------------------------------------------
    // One register-file operation. Expected rdata comes from the model:
    // reads return model[addr], writes return 0 and update the model.
    // ------------------------------------------------------------------
    task run_op;
        input        tw;
        input [3:0]  ta;
        input [15:0] td;
        reg   [15:0] expected;
        begin
            if (tw) begin
                expected  = 16'h0000;
                model[ta] = td;
            end
            else begin
                expected = model[ta];
            end

            @(negedge clk);
            write = tw; addr = ta; wdata = td; start = 1'b1;
            ops_issued = ops_issued + 1;

            @(negedge clk);                    // start edge has passed
            start = 1'b0;
            write = ~tw; addr = ~ta; wdata = ~td;   // must be ignored

            lat = 0;
            while (!done && lat < TIMEOUT) begin
                @(negedge clk);
                lat = lat + 1;
            end

            if (!done) begin
                errors = errors + 1;
                if (errors <= MAX_PRINT)
                    $display("ERROR %0t: TIMEOUT %s addr=%0d", $time, tw ? "WRITE" : "READ", ta);
            end
            else begin
                ops_checked = ops_checked + 1;
                if (lat_seen < 0) lat_seen = lat;
                if (lat != EXP_LAT) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: latency %0d, expected %0d", $time, lat, EXP_LAT);
                end
                if (rdata !== expected) begin
                    errors = errors + 1;
                    if (errors <= MAX_PRINT)
                        $display("ERROR %0t: %s addr=%0d rdata=%h expected=%h",
                                 $time, tw ? "WRITE" : "READ", ta, rdata, expected);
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

    task read_all;
        integer r;
        begin
            for (r = 0; r < 16; r = r + 1)
                run_op(1'b0, r[3:0], 16'h0000);
        end
    endtask

    task clear_model;
        integer r;
        begin
            for (r = 0; r < 16; r = r + 1)
                model[r] = 16'h0000;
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
        write       = 1'b0;
        addr        = 4'd0;
        wdata       = 16'd0;
        clear_model;

        repeat (3) @(negedge clk);
        if (done !== 1'b0 || rdata !== 16'h0000) begin
            errors = errors + 1;
            $display("ERROR: during reset done=%b rdata=%h (expected 0)", done, rdata);
        end
        reset_n = 1'b1;

        // --- Reset contents are zero ---
        $display("[%0t] Reset contents", $time);
        read_all;

        // --- Write all, read all ---
        $display("[%0t] Write / read all 16 registers", $time);
        for (i = 0; i < 16; i = i + 1)
            run_op(1'b1, i[3:0], 16'hA500 | i);     // distinct per register
        read_all;

        // --- Corner data patterns ---
        run_op(1'b1, 4'd0,  16'hFFFF);
        run_op(1'b1, 4'd15, 16'h8001);
        run_op(1'b0, 4'd0,  16'h0);
        run_op(1'b0, 4'd15, 16'h0);

        // --- Overwrite, check neighbours untouched ---
        $display("[%0t] Overwrites", $time);
        for (i = 0; i < 16; i = i + 1)
            run_op(1'b1, i[3:0], ~(16'h1111 * (i % 16)));
        run_op(1'b1, 4'd7, 16'h1234);
        run_op(1'b1, 4'd7, 16'h5678);                // back-to-back overwrite
        read_all;

        // --- Retention across a long idle period (SLEEP/WAKING) ---
        $display("[%0t] Retention over %0d idle cycles", $time, IDLE_CYCLES);
        @(negedge clk);
        write = 1'b1; addr = 4'd3; wdata = 16'hDEAD;  // start stays low: must not write
        repeat (IDLE_CYCLES) begin
            @(negedge clk);
            if (done) begin
                errors = errors + 1;
                $display("ERROR %0t: done asserted while idle", $time);
            end
        end
        read_all;

        // --- Randomized sequence ---
        $display("[%0t] %0d randomized operations (seed=%0d)", $time, N_RANDOM, SEED);
        for (n = 0; n < N_RANDOM; n = n + 1) begin
            rw    = $random(seed);
            raddr = $random(seed);
            rwd   = $random(seed);
            run_op(rw, raddr, rwd);
        end
        read_all;

        // --- Reset during an in-flight write ---
        $display("[%0t] Reset during execution", $time);
        @(negedge clk);
        write = 1'b1; addr = 4'd9; wdata = 16'hBEEF; start = 1'b1;
        @(posedge clk);
        #1 reset_n = 1'b0;                 // assert reset right after the start edge
        start = 1'b0;
        @(negedge clk);
        if (done !== 1'b0 || rdata !== 16'h0000) begin
            errors = errors + 1;
            $display("ERROR: reset did not clear done/rdata");
        end
        @(negedge clk);
        reset_n = 1'b1;
        repeat (TIMEOUT) begin
            @(negedge clk);
            if (done) begin
                errors = errors + 1;
                $display("ERROR %0t: canceled operation produced done", $time);
            end
        end
        clear_model;
        read_all;                           // everything back to zero

        repeat (20) @(negedge clk);

        // --- Summary ---
        if (done_count != ops_checked) begin
            errors = errors + 1;
            $display("ERROR: %0d done pulses seen for %0d completed operations",
                     done_count, ops_checked);
        end

        $display("--------------------------------------------------");
        $display("tb_reg_file: %0d ops issued, %0d checked, start->done latency = %0d cycles",
                 ops_issued, ops_checked, lat_seen);
        if (errors == 0) $display("tb_reg_file: PASS");
        else             $display("tb_reg_file: FAIL (%0d errors)", errors);
        $display("--------------------------------------------------");
        $finish;
    end

endmodule
