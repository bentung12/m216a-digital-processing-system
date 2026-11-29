module power_ctrl #(
    parameter WAKE_CYCLES = 10
) (
    input  wire       clk,
    input  wire       reset_n,
    input  wire [2:0] wake_req,
    input  wire [2:0] sleep_req,
    output wire [2:0] fu_active,
    output wire [2:0] fu_waking
);

endmodule
