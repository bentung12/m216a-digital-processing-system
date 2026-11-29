// =============================================================================
// fu_adder.v - sequential wrapper around the Lab 1 64-bit adder
// Author : <owner: A>
//
// Copy the Lab 1 adder RTL from labs/lab1_adder/ into rtl/baseline/ (as its
// own file, added to rtl/baseline/files.f) and instantiate it below.
//
// Common FU protocol (SPEC):
//   - start is a 1-cycle pulse; a, b, cin are valid at the rising edge that
//     samples start, and the FU must capture them at that edge
//   - done is a 1-cycle pulse with sum/cout valid; the dispatcher samples
//     done and the result on a rising edge
//   - reset_n cancels an in-flight operation and clears done
//   - latency is implementation-dependent: record it in docs/interfaces.md
//
// Optimization ideas (rtl/opt): adder architecture (ripple, Brent-Kung,
// Kogge-Stone...), or a 2-cycle adder built from a 32-bit adder (latency may
// differ between baseline and opt).
// =============================================================================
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

    // TODO(A): input capture registers on start, instantiate the Lab 1 adder,
    //          output/done registers.
    //
    // Example instantiation (replace with the real Lab 1 module/port names):
    // lab1_adder64 u_core (
    //     .A    (a_q),
    //     .B    (b_q),
    //     .Cin  (cin_q),
    //     .Sum  (sum_comb),
    //     .Cout (cout_comb)
    // );

    // ---- placeholders so the template compiles; delete when implemented ----
    assign done = 1'b0;
    assign sum  = 64'd0;
    assign cout = 1'b0;

endmodule
