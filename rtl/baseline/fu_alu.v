// =============================================================================
// fu_alu.v - wrapper around the Lab 2 8-bit ALU
// Author : <owner: A>
//
// Copy the Lab 2 ALU RTL from labs/lab2_alu/ into rtl/baseline/ (as its own
// file, added to rtl/baseline/files.f) and instantiate it below, adding the
// start/done handshake if Lab 2 didn't have one.
//
// ALU requirements (SPEC):
//   - two unsigned 8-bit operands, 3-bit opcode, REGISTERED 16-bit result
//   - ops: add, subtract, multiply, AND, XOR, 4*(A-B)
//   - opcode encoding identical to Lab 2 (see rtl/include/project_defs.vh)
//   - unused opcodes produce 16'h0000
//   - add/mul/AND/XOR results are unsigned; sub and 4*(A-B) are signed
//     2's complement in 16 bits
//   - boundary checks: 255*255 = FE01, 255+255 = 01FE, 0-255 = FF01,
//                      4*(0-255) = FC04, 4*(255-0) = 03FC
//
// Common FU protocol (SPEC): start is a 1-cycle pulse with a/b/opcode valid
// at that edge; done is a 1-cycle pulse with result valid; reset_n cancels
// the operation and clears done. Record the latency in docs/interfaces.md.
// =============================================================================
`include "project_defs.vh"

module fu_alu (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        start,
    input  wire [7:0]  a,
    input  wire [7:0]  b,
    input  wire [2:0]  opcode,
    output wire        done,
    output wire [15:0] result
);

    // TODO(A): instantiate the Lab 2 ALU (replace names below) and add the
    //          start/done handshake.
    //
    // lab2_alu u_core (
    //     .clk    (clk),
    //     .rst_n  (reset_n),
    //     .A      (a),
    //     .B      (b),
    //     .op     (opcode),
    //     .out    (result_q)
    // );

    // ---- placeholders so the template compiles; delete when implemented ----
    assign done   = 1'b0;
    assign result = 16'd0;

endmodule
