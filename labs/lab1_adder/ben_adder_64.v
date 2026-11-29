//============================================================================
// adder_64 : 64-bit Kogge-Stone adder built directly from TSMC16 ADFP cells
//
// Why cells instead of RTL operators:
//   The tcl fixes the constraint at 1.0 ns, so Genus only needs to beat 1 ns.
//   From plain gate-level RTL it is free to re-derive the logic, and it found
//   majority/XOR3 (full-adder) patterns and rebuilt most of the adder as an
//   FA1D1 ripple chain (959 ps).  Pre-mapped library cells are not
//   re-synthesized by syn_generic/syn_map, so the prefix tree survives.
//
// Structure:
//   * cin folded into bit 0's generate, so the tree outputs are the carries
//     (no extra "G | P&cin" level after the tree, no 64-load cin net).
//   * transmit t = a|b in the tree (exact for carries), p = a^b only for sum.
//   * inverting logic only: ND2/NR2 front end, then alternating
//     OAI21/NR2 (inputs inverted) and AOI21/ND2 (inputs true) per stage.
//     Each stage is a single inverting gate, so no hidden output inverters.
//   * critical path: ND2 -> 6 x AOI21/OAI21 -> XNR2
//
// Polarity per tree level k (G[k], T[k]):
//   k = 0,2,4,6 : stored INVERTED (gN, tN)
//   k = 1,3,5   : stored TRUE
//============================================================================
module adder_64_ai (
    input  wire [63:0] a,
    input  wire [63:0] b,
    input  wire        cin,
    output wire [63:0] sum,
    output wire        cout
);

    wire [63:0] G [0:6];
    wire [63:0] T [0:6];
    wire [63:0] p;

    genvar s, i;

    // ---------------- bit level (level 0, inverted) ----------------
    generate
        for (i = 0; i < 64; i = i + 1) begin : BITCELL
            XOR2D1BWP16P90LVT u_p (.A1(a[i]), .A2(b[i]), .Z(p[i]));
            if (i == 0) begin : B0
                // g0 = maj(a0,b0,cin)  ->  G[0][0] = ~g0
                // (bit 0 goes through one fewer tree gate, so the extra
                //  level here is not on the critical path)
                wire g0_raw, t0_raw;
                AN2D1BWP16P90LVT   u_g  (.A1(a[0]), .A2(b[0]), .Z(g0_raw));
                OR2D1BWP16P90LVT   u_t  (.A1(a[0]), .A2(b[0]), .Z(t0_raw));
                AOI21D1BWP16P90LVT u_gc (.A1(t0_raw), .A2(cin), .B(g0_raw), .ZN(G[0][0]));
                assign T[0][0] = 1'b0;               // never used
            end else begin : BN
                ND2D1BWP16P90LVT u_g (.A1(a[i]), .A2(b[i]), .ZN(G[0][i]));   // ~g
                NR2D1BWP16P90LVT u_t (.A1(a[i]), .A2(b[i]), .ZN(T[0][i]));   // ~t
            end
        end
    endgenerate

    // ---------------- prefix tree: spans 1,2,4,8,16,32 ----------------
    generate
        for (s = 0; s < 6; s = s + 1) begin : STAGE
            for (i = 0; i < 64; i = i + 1) begin : COL
                if (i >= (1 << s)) begin : CMB
                    if ((s % 2) == 0) begin : INV_IN
                        // inputs inverted -> outputs true
                        // G = g_i | t_i & g_j = ~( gN_i & (tN_i | gN_j) )
                        OAI21D1BWP16P90LVT u_G (.A1(T[s][i]), .A2(G[s][i-(1<<s)]),
                                                .B(G[s][i]), .ZN(G[s+1][i]));
                        if (i >= (2 << s)) begin : BLK
                            NR2D1BWP16P90LVT u_T (.A1(T[s][i]), .A2(T[s][i-(1<<s)]),
                                                  .ZN(T[s+1][i]));
                        end else begin : GRY
                            assign T[s+1][i] = 1'b0;   // span reaches bit 0: unused
                        end
                    end else begin : TRUE_IN
                        // inputs true -> outputs inverted
                        // GN = ~( g_i | t_i & g_j )
                        AOI21D1BWP16P90LVT u_G (.A1(T[s][i]), .A2(G[s][i-(1<<s)]),
                                                .B(G[s][i]), .ZN(G[s+1][i]));
                        if (i >= (2 << s)) begin : BLK
                            ND2D1BWP16P90LVT u_T (.A1(T[s][i]), .A2(T[s][i-(1<<s)]),
                                                  .ZN(T[s+1][i]));
                        end else begin : GRY
                            assign T[s+1][i] = 1'b0;   // unused
                        end
                    end
                end else begin : PASS
                    // finished carry: flip polarity to match the next stage
                    // (off the critical path)
                    INVD1BWP16P90LVT u_inv (.I(G[s][i]), .ZN(G[s+1][i]));
                    assign T[s+1][i] = 1'b0;           // unused
                end
            end
        end
    endgenerate

    // ---------------- sum / carry out ----------------
    // G[6][i] = ~carry_out(bit i)  (level 6 is inverted)
    XOR2D1BWP16P90LVT u_s0 (.A1(p[0]), .A2(cin), .Z(sum[0]));
    generate
        for (i = 1; i < 64; i = i + 1) begin : SUM
            // sum_i = p_i ^ c_i = XNOR(p_i, ~c_i)
            XNR2D1BWP16P90LVT u_s (.A1(p[i]), .A2(G[6][i-1]), .ZN(sum[i]));
        end
    endgenerate
    INVD1BWP16P90LVT u_cout (.I(G[6][63]), .ZN(cout));

endmodule
