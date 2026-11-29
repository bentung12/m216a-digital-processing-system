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

endmodule
