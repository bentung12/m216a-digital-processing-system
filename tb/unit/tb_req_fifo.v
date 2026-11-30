// ======================================================================
// tb_req_fifo.v
// Owner: Person 1
// Self-checking unit testbench for req_fifo.
//
// Every cycle the DUT's full, empty and data_out (head, when nonempty)
// are compared against a reference queue model, so any lost, duplicated
// or reordered entry is detected on the cycle it reaches the head.
//
// Covers:
//   - Empty after reset, empty -> partially full -> full
//   - Push blocked when full (ignored, no overwrite)
//   - Push + pop on the same edge: while full, partially full, and
//     while empty (pop ignored, push accepted, no bypass)
//   - Pop while empty ignored
//   - Pointer wraparound (many passes around the buffer)
//   - Reset with data inside
//   - Long randomized push/pop sequence
//   - Coverage counters for each case; the test fails if any case was
//     never exercised
//
// Run (ModelSim):  vlog rtl/baseline/req_fifo.v tb/unit/tb_req_fifo.v
//                  vsim -c tb_req_fifo -do "run -all; quit"
// Run (Icarus):    iverilog -o sim_fifo rtl/baseline/req_fifo.v tb/unit/tb_req_fifo.v
//                  vvp sim_fifo
// ======================================================================
`timescale 1ns/1ps

module tb_req_fifo;

    parameter CLK_PERIOD = 10;
    parameter DEPTH      = 3;
    parameter WIDTH      = 139;
    parameter N_RANDOM   = 20000;
    parameter SEED       = 216;
    parameter MAX_PRINT  = 20;

    // DUT signals
    reg              clk;
    reg              reset_n;
    reg              push;
    reg              pop;
    reg  [WIDTH-1:0] data_in;
    wire [WIDTH-1:0] data_out;
    wire             full;
    wire             empty;

    req_fifo #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dut (
        .clk      (clk),
        .reset_n  (reset_n),
        .push     (push),
        .pop      (pop),
        .data_in  (data_in),
        .data_out (data_out),
        .full     (full),
        .empty    (empty)
    );

    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    // ------------------------------------------------------------------
    // Reference model: q[0] is the head
    // ------------------------------------------------------------------
    reg [WIDTH-1:0] q [0:DEPTH-1];
    integer         q_count;

    // Bookkeeping
    integer errors;
    integer seed;
    integer n, m;
    integer total_pushed, total_popped;

    // Coverage
    integer cov_full;            // cycles observed full
    integer cov_partial;         // cycles observed partially full
    integer cov_push_full_blk;   // push while full, no pop (blocked)
    integer cov_pushpop_full;    // push + pop while full
    integer cov_pushpop_part;    // push + pop while partially full
    integer cov_pushpop_empty;   // push + pop while empty
    integer cov_pop_empty;       // pop while empty (ignored)
    integer cov_wrap;            // accepted pushes beyond DEPTH (pointer wrapped)
    integer cov_reset_nonempty;  // reset applied with data inside

    reg              r_push, r_pop;
    reg [WIDTH-1:0]  r_data;

    // 139-bit random payload
    function [WIDTH-1:0] rand_payload;
        input dummy;
        begin
            rand_payload = {$random(seed), $random(seed), $random(seed),
                            $random(seed), $random(seed)};
        end
    endfunction

    // Compare DUT outputs to the model (called at negedge, before driving)
    task check_outputs;
        begin
            if (empty !== (q_count == 0)) begin
                errors = errors + 1;
                if (errors <= MAX_PRINT)
                    $display("ERROR %0t: empty=%b, model count=%0d", $time, empty, q_count);
            end
            if (full !== (q_count == DEPTH)) begin
                errors = errors + 1;
                if (errors <= MAX_PRINT)
                    $display("ERROR %0t: full=%b, model count=%0d", $time, full, q_count);
            end
            if (q_count > 0 && data_out !== q[0]) begin
                errors = errors + 1;
                if (errors <= MAX_PRINT)
                    $display("ERROR %0t: head mismatch\n   got      %h\n   expected %h",
                             $time, data_out, q[0]);
            end
        end
    endtask

    // ------------------------------------------------------------------
    // One clock cycle: check, drive, clock edge, update model.
    // Called at a negedge; returns at the next negedge.
    // The model applies the same acceptance rules the DUT must:
    //   pop accepted  if pop  & nonempty
    //   push accepted if push & (not full | pop accepted)
    // ------------------------------------------------------------------
    task cycle;
        input             tpush;
        input             tpop;
        input [WIDTH-1:0] tdata;
        reg               do_pop, do_push;
        integer           s;
        begin
            check_outputs;

            // coverage
            if (q_count == DEPTH) cov_full = cov_full + 1;
            if (q_count > 0 && q_count < DEPTH) cov_partial = cov_partial + 1;
            if (tpush && !tpop && q_count == DEPTH) cov_push_full_blk = cov_push_full_blk + 1;
            if (tpush && tpop && q_count == DEPTH) cov_pushpop_full = cov_pushpop_full + 1;
            if (tpush && tpop && q_count > 0 && q_count < DEPTH) cov_pushpop_part = cov_pushpop_part + 1;
            if (tpush && tpop && q_count == 0) cov_pushpop_empty = cov_pushpop_empty + 1;
            if (tpop && q_count == 0) cov_pop_empty = cov_pop_empty + 1;

            push = tpush; pop = tpop; data_in = tdata;

            do_pop  = tpop && (q_count > 0);
            do_push = tpush && ((q_count < DEPTH) || do_pop);

            @(posedge clk);

            if (do_pop) begin
                for (s = 0; s < DEPTH - 1; s = s + 1)
                    q[s] = q[s+1];
                q_count = q_count - 1;
                total_popped = total_popped + 1;
            end
            if (do_push) begin
                q[q_count] = tdata;
                q_count = q_count + 1;
                total_pushed = total_pushed + 1;
                if (total_pushed > DEPTH) cov_wrap = cov_wrap + 1;
            end

            @(negedge clk);
            push = 1'b0; pop = 1'b0;
        end
    endtask

    task idle;
        input integer cycles;
        integer c;
        begin
            for (c = 0; c < cycles; c = c + 1)
                cycle(1'b0, 1'b0, {WIDTH{1'b0}});
        end
    endtask

    // Asynchronous reset in the middle of a cycle
    task apply_reset;
        begin
            if (q_count > 0) cov_reset_nonempty = cov_reset_nonempty + 1;
            #(CLK_PERIOD/4);
            reset_n = 1'b0;
            #1;
            if (empty !== 1'b1 || full !== 1'b0) begin
                errors = errors + 1;
                $display("ERROR %0t: async reset did not empty the FIFO (empty=%b full=%b)",
                         $time, empty, full);
            end
            q_count = 0;
            @(negedge clk);
            @(negedge clk);
            reset_n = 1'b1;
        end
    endtask

    task check_cov;
        input [8*24-1:0] name;
        input integer    val;
        begin
            $display("  %0s : %0d", name, val);
            if (val == 0) begin
                errors = errors + 1;
                $display("ERROR: coverage hole: %0s never exercised", name);
            end
        end
    endtask

    // ------------------------------------------------------------------
    // Test sequence
    // ------------------------------------------------------------------
    initial begin
        errors = 0;
        seed   = SEED;
        q_count = 0;
        total_pushed = 0; total_popped = 0;
        cov_full = 0; cov_partial = 0; cov_push_full_blk = 0;
        cov_pushpop_full = 0; cov_pushpop_part = 0; cov_pushpop_empty = 0;
        cov_pop_empty = 0; cov_wrap = 0; cov_reset_nonempty = 0;

        reset_n = 1'b0;
        push = 1'b0; pop = 1'b0; data_in = {WIDTH{1'b0}};
        repeat (3) @(negedge clk);
        reset_n = 1'b1;

        // --- Empty after reset; pop on empty is ignored ---
        $display("[%0t] Empty after reset, pop on empty", $time);
        idle(2);
        cycle(1'b0, 1'b1, {WIDTH{1'b0}});

        // --- Fill to full, then push blocked while full ---
        $display("[%0t] Fill to full, blocked push", $time);
        for (n = 0; n < DEPTH; n = n + 1)
            cycle(1'b1, 1'b0, rand_payload(0));
        cycle(1'b1, 1'b0, rand_payload(0));        // must be ignored
        cycle(1'b1, 1'b0, rand_payload(0));        // must be ignored
        idle(2);

        // --- Push + pop while full (stays full) ---
        $display("[%0t] Simultaneous push/pop while full", $time);
        for (n = 0; n < 2 * DEPTH; n = n + 1)
            cycle(1'b1, 1'b1, rand_payload(0));

        // --- Drain to empty, checking order ---
        $display("[%0t] Drain", $time);
        for (n = 0; n < DEPTH; n = n + 1)
            cycle(1'b0, 1'b1, {WIDTH{1'b0}});
        cycle(1'b0, 1'b1, {WIDTH{1'b0}});          // pop on empty again

        // --- Push + pop while empty: pop ignored, push stored, no bypass ---
        $display("[%0t] Simultaneous push/pop while empty", $time);
        cycle(1'b1, 1'b1, rand_payload(0));
        // --- Push + pop while partially full ---
        $display("[%0t] Simultaneous push/pop while partially full", $time);
        for (n = 0; n < 2 * DEPTH; n = n + 1)
            cycle(1'b1, 1'b1, rand_payload(0));
        cycle(1'b1, 1'b0, rand_payload(0));        // count = 2
        for (n = 0; n < 2 * DEPTH; n = n + 1)
            cycle(1'b1, 1'b1, rand_payload(0));

        // --- Wraparound: many single push/pop passes around the buffer ---
        $display("[%0t] Pointer wraparound", $time);
        for (n = 0; n < 4 * DEPTH; n = n + 1) begin
            cycle(1'b1, 1'b0, rand_payload(0));
            cycle(1'b0, 1'b1, {WIDTH{1'b0}});
        end

        // --- Reset with data inside ---
        $display("[%0t] Reset with data inside", $time);
        cycle(1'b1, 1'b0, rand_payload(0));
        cycle(1'b1, 1'b0, rand_payload(0));
        apply_reset;
        idle(2);
        // FIFO usable after reset, no stale entries
        for (n = 0; n < DEPTH; n = n + 1)
            cycle(1'b1, 1'b0, rand_payload(0));
        for (n = 0; n < DEPTH; n = n + 1)
            cycle(1'b0, 1'b1, {WIDTH{1'b0}});

        // --- Randomized ---
        $display("[%0t] %0d randomized cycles (seed=%0d)", $time, N_RANDOM, SEED);
        for (n = 0; n < N_RANDOM; n = n + 1) begin
            m      = $random(seed);
            r_push = m[0] | m[1];          // ~75% push
            r_pop  = m[2] | (m[3] & m[4]); // ~62% pop
            r_data = rand_payload(0);
            cycle(r_push, r_pop, r_data);
            if (n == N_RANDOM / 2)
                apply_reset;               // occasional reset mid-stream
        end

        // Drain whatever is left
        while (q_count > 0)
            cycle(1'b0, 1'b1, {WIDTH{1'b0}});
        idle(2);

        // --- Summary ---
        $display("--------------------------------------------------");
        $display("tb_req_fifo: %0d pushed, %0d popped", total_pushed, total_popped);
        $display("Coverage:");
        check_cov("full cycles",            cov_full);
        check_cov("partial cycles",         cov_partial);
        check_cov("push blocked (full)",    cov_push_full_blk);
        check_cov("push+pop full",          cov_pushpop_full);
        check_cov("push+pop partial",       cov_pushpop_part);
        check_cov("push+pop empty",         cov_pushpop_empty);
        check_cov("pop on empty",           cov_pop_empty);
        check_cov("pointer wraparound",     cov_wrap);
        check_cov("reset while nonempty",   cov_reset_nonempty);
        if (errors == 0) $display("tb_req_fifo: PASS");
        else             $display("tb_req_fifo: FAIL (%0d errors)", errors);
        $display("--------------------------------------------------");
        $finish;
    end

endmodule
