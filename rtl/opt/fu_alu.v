`timescale 1ns/1ps
// ======================================================================
// fu_alu.v  (baseline)
// 8-bit ALU from Lab 2, wrapped with the common start/done FU protocol.
//
// Opcode encoding (identical to Lab 2):
//   000: A + B          (unsigned)
//   001: A - B          (signed 2's complement)
//   010: A * B          (unsigned)
//   011: A & B
//   100: A ^ B
//   101: 0              (unused)
//   110: 4 * (A - B)    (signed 2's complement)
//   111: 0              (unused)
//
// Pipeline / timing:
//   edge 0 (start=1): a, b, opcode captured into input registers
//   edge 1          : 16-bit result captured into output register
//                     done asserted for one cycle after edge 1
//   start->done latency = 2 cycles
//
// Input and output registers only load when an operation is in flight,
// so the ALU does not toggle while idle (SLEEP/WAKING).
// ======================================================================
module fu_alu (
    input  wire        clk,
    input  wire        reset_n,
    input  wire        start,
    input  wire [7:0]  a,
    input  wire [7:0]  b,
    input  wire [2:0]  opcode,
    output wire        done,
    output wire [15:0] result
);

    ////////////////////////////////////////////////////////////////
    //  reg & wire declarations
    wire    [15:0]   out_inst_0; // Results of the individual operations
    wire    [15:0]   out_inst_1;
    wire    [15:0]   out_inst_2;
    wire    [15:0]   out_inst_3;
    wire    [15:0]   out_inst_4;
    wire    [15:0]   out_inst_6;

    reg     [15:0]   ALU_out_inst; // ALU mux output
    reg     [15:0]   ALU_d2_r;     // ALU output register

    reg     [7:0]    Data_A_o_r;   // Input registers for data and instruction
    reg     [7:0]    Data_B_o_r;
    reg     [2:0]    Inst_o_r;

    reg              stage1_vld_r; // operands captured, result computes this cycle
    reg              done_r;       // one-cycle completion pulse

    ////////////////////////////////////////////////////////////////
    //  Combinational Logic
    assign result = ALU_d2_r;
    assign done   = done_r;

    // 8-bit operands are zero-extended to 16 bits by the assignment
    // context, so subtraction yields a 16-bit 2's-complement result.
    assign out_inst_0 = Data_A_o_r + Data_B_o_r;
    assign out_inst_1 = Data_A_o_r - Data_B_o_r;
    assign out_inst_2 = Data_A_o_r * Data_B_o_r;
    assign out_inst_3 = Data_A_o_r & Data_B_o_r;
    assign out_inst_4 = Data_A_o_r ^ Data_B_o_r;
    assign out_inst_6 = out_inst_1 << 2;

    // The output MUX (fully specified, no latches)
    always @* begin
        case (Inst_o_r)
            3'b000:  ALU_out_inst = out_inst_0; // A+B
            3'b001:  ALU_out_inst = out_inst_1; // A-B
            3'b010:  ALU_out_inst = out_inst_2; // A*B
            3'b011:  ALU_out_inst = out_inst_3; // A&B
            3'b100:  ALU_out_inst = out_inst_4; // A^B
            3'b110:  ALU_out_inst = out_inst_6; // 4*(A-B)
            default: ALU_out_inst = 16'b0;      // 101, 111 unused -> 0
        endcase
    end

    ////////////////////////////////////////////////////////////////
    //  Registers
    // Stage 1: capture operands on the start edge
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            Data_A_o_r <= 8'b0;
            Data_B_o_r <= 8'b0;
            Inst_o_r   <= 3'b111;
        end
        else if (start) begin
            Data_A_o_r <= a;
            Data_B_o_r <= b;
            Inst_o_r   <= opcode;
        end
    end

    // Stage 2: register the result
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            ALU_d2_r <= 16'b0;
        else if (stage1_vld_r)
            ALU_d2_r <= ALU_out_inst;
    end

    // Control: valid pipeline and done pulse
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            stage1_vld_r <= 1'b0;
            done_r       <= 1'b0;
        end
        else begin
            stage1_vld_r <= start;
            done_r       <= stage1_vld_r;
        end
    end

endmodule
