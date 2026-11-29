// =============================================================================
// tb_req_fifo.v - unit test for req_fifo
// Author : <owner: B>
// Directed fill/drain, push+pop on the same edge (including while full),
// pointer wraparound, reset with data inside, then a long random run.
// Only legal traffic is driven: pop only when !empty, push only when
// !full or popping on the same edge (exactly what Project_Top allows).
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_req_fifo;
    localparam real CLK_PERIOD = 0.6;
    localparam      DEPTH = `FIFO_DEPTH;
    localparam      WIDTH = `REQ_W;

    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg              reset_n, push, pop;
    reg  [WIDTH-1:0] data_in;
    wire [WIDTH-1:0] data_out;
    wire             full, empty;

    req_fifo #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dut (
        .clk(clk), .reset_n(reset_n), .push(push), .pop(pop),
        .data_in(data_in), .data_out(data_out), .full(full), .empty(empty));

    // reference queue
    reg [WIDTH-1:0] model [0:DEPTH-1];
    integer count = 0, n_errors = 0, n_cycles = 0, seed = 216, k;

    // stop early instead of printing thousands of identical failures
    always @(posedge clk) if (n_errors >= 50) begin
        $display("tb_req_fifo: stopping after 50 errors  FAIL");
        $finish;
    end
    integer cov_full = 0, cov_push_pop = 0, cov_full_push_pop = 0;

    // Check flags/head at negedge (outputs settled), update model at posedge
    always @(negedge clk) if (reset_n) begin
        if (empty !== (count == 0) || full !== (count == DEPTH)) begin
            n_errors = n_errors + 1;
            $display("%0t ERROR flags: count=%0d empty=%b full=%b", $time, count, empty, full);
        end
        if (count > 0 && data_out !== model[0]) begin
            n_errors = n_errors + 1;
            $display("%0t ERROR head: got %h expected %h", $time, data_out, model[0]);
        end
    end

    always @(posedge clk) if (reset_n) begin
        n_cycles = n_cycles + 1;
        if (count == DEPTH)                    cov_full          = cov_full + 1;
        if (push && pop)                       cov_push_pop      = cov_push_pop + 1;
        if (push && pop && count == DEPTH)     cov_full_push_pop = cov_full_push_pop + 1;
        if (pop) begin
            for (k = 0; k < DEPTH - 1; k = k + 1) model[k] = model[k + 1];
            count = count - 1;
        end
        if (push) begin
            model[count] = data_in;
            count = count + 1;
        end
    end

    function [WIDTH-1:0] rand_word;
        input integer dummy;
        begin
            rand_word = {$random(seed), $random(seed), $random(seed), $random(seed), $random(seed)};
        end
    endfunction

    // One cycle of traffic, made legal
    task cycle(input want_push, input want_pop);
        begin
            @(negedge clk);
            pop     = want_pop && (count > 0);
            push    = want_push && (count < DEPTH || pop);
            data_in = rand_word(0);
        end
    endtask

    integer i;
    initial begin
        push = 1'b0; pop = 1'b0; data_in = {WIDTH{1'b0}};
        reset_n = 1'b0; count = 0;
        repeat (3) @(posedge clk);
        @(negedge clk) reset_n = 1'b1;

        for (i = 0; i < DEPTH + 1; i = i + 1) cycle(1, 0);    // fill (last push blocked)
        for (i = 0; i < 4; i = i + 1)        cycle(1, 1);     // full + push + pop, wraps
        for (i = 0; i < DEPTH + 1; i = i + 1) cycle(0, 1);    // drain
        cycle(1, 1);                                           // push+pop when empty: push only
        cycle(1, 0); cycle(1, 0);
        @(negedge clk) begin push = 0; pop = 0; reset_n = 1'b0; count = 0; end   // reset with data
        repeat (2) @(posedge clk);
        @(negedge clk) reset_n = 1'b1;
        for (i = 0; i < 5000; i = i + 1) cycle($random(seed), $random(seed));
        @(negedge clk) begin push = 0; pop = 0; end
        repeat (2) @(posedge clk);

        $display("tb_req_fifo: cycles=%0d errors=%0d  coverage: full=%0d push+pop=%0d full+push+pop=%0d  %s",
                 n_cycles, n_errors, cov_full, cov_push_pop, cov_full_push_pop,
                 (n_errors == 0) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
