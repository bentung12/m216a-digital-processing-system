`timescale 1ns/1ps
// ======================================================================
// req_fifo.v  (optimized)
// Synchronous request FIFO, DEPTH entries of WIDTH bits.
//
// Behavior (identical to the baseline):
//   - data_out shows the oldest entry whenever the FIFO is nonempty
//     (show-ahead); its value is don't-care when empty.
//   - pop removes the head on the rising edge. A pop while empty is
//     ignored.
//   - push stores data_in on the rising edge when not full, or when full
//     and a valid pop happens on the same edge. A push while full with no
//     pop is ignored.
//   - No empty-FIFO bypass: a pushed entry appears on data_out only after
//     the edge that stores it.
//   - Reset (async, active low) empties the FIFO.
//
// Change from the baseline:
//   - The storage array has no reset (DEPTH x WIDTH flops become plain,
//     smaller non-reset flops). Reset still clears the pointers and the
//     occupancy count, which is what cancels all pending requests. An entry
//     is only ever read (data_out while nonempty) after it has been written,
//     so the storage contents after reset are never used.
//
// Implementation: circular buffer with read/write pointers and an
// occupancy counter. full/empty decode directly from the counter.
// Storage only loads on an accepted push (no idle switching).
// ======================================================================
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

    localparam AW = (DEPTH <= 2) ? 1 : $clog2(DEPTH);   // pointer width
    localparam CW = $clog2(DEPTH + 1);                  // counter width

    reg [WIDTH-1:0] mem [0:DEPTH-1];
    reg [AW-1:0]    wr_ptr;
    reg [AW-1:0]    rd_ptr;
    reg [CW-1:0]    count;

    // Accepted operations
    wire do_pop  = pop  & ~empty;
    wire do_push = push & (~full | do_pop);

    assign empty    = (count == {CW{1'b0}});
    assign full     = (count == DEPTH);
    assign data_out = mem[rd_ptr];

    // Pointer increment with wraparound at DEPTH-1
    function [AW-1:0] ptr_inc;
        input [AW-1:0] p;
        begin
            ptr_inc = (p == DEPTH - 1) ? {AW{1'b0}} : p + 1'b1;
        end
    endfunction

    // Storage: no reset (contents are never read before being written)
    always @(posedge clk) begin
        if (do_push)
            mem[wr_ptr] <= data_in;
    end

    // Pointers and occupancy
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            wr_ptr <= {AW{1'b0}};
            rd_ptr <= {AW{1'b0}};
            count  <= {CW{1'b0}};
        end
        else begin
            if (do_push) wr_ptr <= ptr_inc(wr_ptr);
            if (do_pop)  rd_ptr <= ptr_inc(rd_ptr);
            case ({do_push, do_pop})
                2'b10:   count <= count + 1'b1;
                2'b01:   count <= count - 1'b1;
                default: count <= count;        // none, or push+pop
            endcase
        end
    end

endmodule
