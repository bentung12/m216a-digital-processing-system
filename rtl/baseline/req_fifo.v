// =============================================================================
// req_fifo.v - synchronous request FIFO
// Author : <owner: B>
//
// Spec requirements:
//   - DEPTH = 3 waiting requests (the in-service request is NOT counted)
//   - FIFO order; oldest entry visible on data_out whenever !empty
//   - pop removes the oldest entry on the rising edge
//   - push allowed when !full, OR when a valid pop happens on the same edge
//     (a full FIFO must accept a new request if one is dequeued that edge)
//   - correct simultaneous push + pop
//   - full / empty indicators; reset_n (async, active low) clears everything
//   - never pop an empty FIFO
//
// Notes:
//   - DEPTH = 3 is not a power of 2: pointers must wrap 2 -> 0 explicitly
//     (or use an occupancy counter / shift-register organization).
//   - Optimization ideas (rtl/opt only): clock-gate / enable the storage
//     registers so they only toggle on push.
// =============================================================================
module req_fifo #(
    parameter DEPTH = 3,
    parameter WIDTH = 139
) (
    input  wire             clk,
    input  wire             reset_n,
    input  wire             push,
    input  wire             pop,
    input  wire [WIDTH-1:0] data_in,
    output wire [WIDTH-1:0] data_out,
    output wire             full,
    output wire             empty
);

    // TODO(B): storage, read/write pointers (or count), full/empty logic.

    // ---- placeholders so the template compiles; delete when implemented ----
    assign data_out = {WIDTH{1'b0}};
    assign full     = 1'b0;
    assign empty    = 1'b1;

    // ---- simulation-only sanity check ----
    // synopsys translate_off
    always @(posedge clk)
        if (reset_n && pop && empty)
            $display("%0t ERROR [req_fifo] pop while empty", $time);
    // synopsys translate_on

endmodule
