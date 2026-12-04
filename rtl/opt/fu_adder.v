`timescale 1ns/1ps
// ======================================================================
// fu_adder.v  (optimized)
// 64-bit adder with carry-in/carry-out, wrapped with the common
// start/done FU protocol.
//
// Changes from the baseline:
//   - No input operand registers (baseline: a_r, b_r, cin_r = 129 flops).
//     The optimized dispatcher loads the operands into its current-request
//     register when it pops the request and holds them unchanged until the
//     next pop, which is after this operation's response. The operands are
//     therefore stable at the start edge and the adder needs no copy.
//   - start->done latency 1 cycle (baseline: 2). The result register
//     captures a + b + cin directly on the start edge, so the FU still
//     captures what it needs at the start edge, as the protocol requires.
//   Flops: 66 (65 result + done) instead of 196.
//
// Pipeline / timing:
//   edge 0 (start=1): {cout, sum} <= a + b + cin; done asserted after edge 0
//   start->done latency = 1 cycle
//   Critical path: dispatcher current-request flops -> operand isolation
//   AND (low 16 bits) -> 64-bit adder -> result register.
//
// The result register only loads on start, so it holds the result until
// the next operation (the optimized dispatcher reads it directly during
// the response cycle). Reset clears the result and done.
// ======================================================================
module fu_adder (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        start,
    input  wire [63:0] a,
    input  wire [63:0] b,
    input  wire        cin,
    output wire        done,
    output wire [63:0] sum,
    output wire        cout
);

    ////////////////////////////////////////////////////////////////
    //  reg & wire declarations
    wire    [64:0]   add_w;        // {cout, sum} from the adder
    reg     [64:0]   add_r;        // registered {cout, sum}
    reg              done_r;       // one-cycle completion pulse

    ////////////////////////////////////////////////////////////////
    //  Combinational Logic
    assign add_w = a + b + cin;    // 65-bit context keeps the carry-out

    assign sum  = add_r[63:0];
    assign cout = add_r[64];
    assign done = done_r;

    ////////////////////////////////////////////////////////////////
    //  Registers
    // Result: captured on the start edge
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            add_r <= 65'b0;
        else if (start)
            add_r <= add_w;
    end

    // Done pulse: high for exactly one cycle after the start edge
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            done_r <= 1'b0;
        else
            done_r <= start;
    end

endmodule
