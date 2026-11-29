module Project_Top (
    input  wire        clk, reset_n,
    input  wire        req_valid,
    output wire        req_ready,
    input  wire [1:0]  req_unit,
    input  wire [2:0]  req_opcode,
    input  wire [63:0] req_a, req_b,
    input  wire [3:0]  req_addr,
    input  wire        req_cin, req_write,
    output wire        resp_valid,
    output wire [64:0] resp_data,
    output wire [1:0]  resp_unit
);

endmodule
