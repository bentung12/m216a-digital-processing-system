module dispatcher (
    input  wire         clk,
    input  wire         reset_n,

    // request FIFO
    input  wire         fifo_empty,
    input  wire [138:0] fifo_head,
    output wire         fifo_pop,

    // power controller
    output wire [2:0]   wake_req,
    output wire [2:0]   sleep_req,
    input  wire [2:0]   fu_active,

    // FU handshake (bit 0 = ALU, bit 1 = ADD, bit 2 = REG)
    output wire [2:0]   fu_start,
    input  wire [2:0]   fu_done,

    // ALU
    output wire [7:0]   alu_a,
    output wire [7:0]   alu_b,
    output wire [2:0]   alu_opcode,
    input  wire [15:0]  alu_result,

    // adder
    output wire [63:0]  add_a,
    output wire [63:0]  add_b,
    output wire         add_cin,
    input  wire [63:0]  add_sum,
    input  wire         add_cout,

    // register file
    output wire         reg_write,
    output wire [3:0]   reg_addr,
    output wire [15:0]  reg_wdata,
    input  wire [15:0]  reg_rdata,

    // external response
    output wire         resp_valid,
    output wire [64:0]  resp_data,
    output wire [1:0]   resp_unit
);

endmodule
