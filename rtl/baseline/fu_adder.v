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

endmodule
