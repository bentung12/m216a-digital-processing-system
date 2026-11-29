module reg_file (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        start,
    input  wire        write,
    input  wire [3:0]  addr,
    input  wire [15:0] wdata,
    output wire        done,
    output wire [15:0] rdata
);

endmodule
