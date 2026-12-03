`timescale 1ns/1ps
// ======================================================================
// fu_adder.v  (baseline)
// 64-bit adder with carry-in/carry-out, wrapped with the common
// start/done FU protocol.
//
// The add is written behaviorally ({cout,sum} = a + b + cin) so Genus
// infers a single datapath adder (cin folded in as the carry-in) and
// selects/sizes the architecture to meet the clock constraint.
//
// Pipeline / timing:
//   edge 0 (start=1): a, b, cin captured into input registers
//   edge 1          : {cout, sum} captured into output registers
//                     done asserted for one cycle after edge 1
//   start->done latency = 2 cycles
//   Critical path: input regs -> 64-bit adder -> output regs
//   (dispatcher operand muxing is kept off the adder path).
//
// Input and output registers only load when an operation is in flight,
// so the adder does not toggle while idle (SLEEP/WAKING).
// ======================================================================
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

    ////////////////////////////////////////////////////////////////
    //  reg & wire declarations
    reg     [63:0]   a_r;          // input operand registers
    reg     [63:0]   b_r;
    reg              cin_r;

    wire    [64:0]   add_w;        // {cout, sum} from the adder
    reg     [64:0]   add_r;        // registered {cout, sum}

    reg              stage1_vld_r; // operands captured, add computes this cycle
    reg              done_r;       // one-cycle completion pulse

    ////////////////////////////////////////////////////////////////
    //  Combinational Logic
    assign add_w = a_r + b_r + cin_r;   // 65-bit context keeps the carry-out

    assign sum  = add_r[63:0];
    assign cout = add_r[64];
    assign done = done_r;

    ////////////////////////////////////////////////////////////////
    //  Registers
    // Stage 1: capture operands on the start edge
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            a_r   <= 64'b0;
            b_r   <= 64'b0;
            cin_r <= 1'b0;
        end
        else if (start) begin
            a_r   <= a;
            b_r   <= b;
            cin_r <= cin;
        end
    end

    // Stage 2: register the result
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            add_r <= 65'b0;
        else if (stage1_vld_r)
            add_r <= add_w;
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
