////////////////////////////////////////////////////////////////
//
// Module: Lab2_ALU.v
// Author: Benjamin Tung 
//
// Description:
//      ALU for Lab2
//
// Parameters:
//      (List parameters and their descriptions here)
//
// Inputs:
//      clk_p_i: clock
//      reset_n_i: active low async reset
//      data_a_i: 8-bit unsigned integer
//      data_b_i: 8-bit unsigned integer
//      inst_i: instruction
//
// Outputs:
//      data_o: arithmetic output 
//
////////////////////////////////////////////////////////////////

module Lab2_ALU ( 
    clk_p_i,
    reset_n_i,
    data_a_i,
    data_b_i,
    inst_i,
    data_o
    );

////////////////////////////////////////////////////////////////
//  Inputs & Outputs
input           clk_p_i;
input           reset_n_i;
input   [7:0]   data_a_i;
input   [7:0]   data_b_i;
input   [2:0]   inst_i;

output  [15:0]  data_o;
	
////////////////////////////////////////////////////////////////
//  reg & wire declarations
//  Complete all missing bit widths and logic expressions.
wire    [15:0]   out_inst_0; // Instructions for different types of arithmetic
wire    [15:0]   out_inst_1;
wire    [15:0]   out_inst_2;
wire    [15:0]   out_inst_3;
wire    [15:0]   out_inst_4;
wire    [15:0]   out_inst_6;

reg     [15:0]   ALU_out_inst; //ALU output
wire    [15:0]   ALU_d2_w;

reg     [15:0]   ALU_d2_r; // ALU register output

reg	[7:0]	Data_A_o_r; //Register outputs for Data and Instruction
reg	[7:0]	Data_B_o_r;
reg	[2:0]	Inst_o_r;

////////////////////////////////////////////////////////////////
//  Combinational Logic
assign ALU_d2_w = ALU_out_inst;
assign data_o = ALU_d2_r;

assign out_inst_0 = Data_A_o_r + Data_B_o_r;
assign out_inst_1 = Data_A_o_r - Data_B_o_r;
assign out_inst_2 = Data_A_o_r * Data_B_o_r;
assign out_inst_3 = Data_A_o_r & Data_B_o_r;
assign out_inst_4 = Data_A_o_r ^ Data_B_o_r;
assign out_inst_6 = out_inst_1 << 2;

// The output MUX
// Implement combinational logic without inferring latches
always @* begin
    case(Inst_o_r)
        3'b000:	    ALU_out_inst = out_inst_0; // A+B
        3'b001:	    ALU_out_inst = out_inst_1; // A-B
        3'b010:	    ALU_out_inst = out_inst_2; // A*B
        3'b011:	    ALU_out_inst = out_inst_3; // A&B
        3'b100:	    ALU_out_inst = out_inst_4; // A^B
        3'b101:	    ALU_out_inst = 16'b0;
        3'b110:	    ALU_out_inst = out_inst_6; // 4*(A-B)
        3'b111:	    ALU_out_inst = 16'b0;
        default:    ALU_out_inst = 16'b0;
    endcase
end

////////////////////////////////////////////////////////////////
//  Registers
always @(posedge clk_p_i or negedge reset_n_i) begin
    if (reset_n_i == 1'b0) begin
        ALU_d2_r    <= {(16){1'b0}};
        Data_A_o_r  <= {(16){1'b0}};
        Data_B_o_r  <= {(16){1'b0}};
        Inst_o_r    <= 3'b111;
    end
    else begin
        ALU_d2_r    <= ALU_d2_w;
        Data_A_o_r  <= data_a_i;
        Data_B_o_r  <= data_b_i;
        Inst_o_r    <= inst_i; 
    end
end

endmodule
