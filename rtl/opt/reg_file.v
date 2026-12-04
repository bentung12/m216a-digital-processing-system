`timescale 1ns/1ps
// ======================================================================
// reg_file.v  (optimized)
// 16 x 16-bit register file, one read OR write per start pulse.
//
// Protocol (common FU protocol, identical to the baseline):
//   - start is a 1-cycle pulse; write/addr/wdata are sampled on that edge.
//   - Write: mem[addr] <= wdata on the start edge.
//   - Read : rdata <= mem[addr] on the start edge (registered output).
//   - done is asserted for exactly one cycle, the cycle after start
//     (start->done latency = 1 cycle).
//   - Write responses return rdata = 0 (spec: "write responses return zero").
//   - Reset clears all registers, rdata, and done.
//   - Contents are retained while idle (SLEEP/WAKING): nothing changes
//     unless start is asserted, which also keeps switching activity low.
//
// Change from the baseline:
//   - The write enable is decoded explicitly per row (row_we). Each row is
//     a separate 16-bit enable group, so synthesis sees 16 clean
//     clock-gating candidates and only the addressed row loads on a write.
//     Behavior is identical to the baseline.
// ======================================================================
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

    reg [15:0] mem [0:15];   // 16 registers of 16 bits each
    reg [15:0] rdata_r;      // registered read output
    reg        done_r;       // one-cycle completion pulse

    integer i;

    // One-hot per-row write enable
    wire [15:0] row_we = {16{start & write}} & (16'b1 << addr);

    assign rdata = rdata_r;
    assign done  = done_r;

    // Storage array: per-row synchronous write, async reset to zero
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            for (i = 0; i < 16; i = i + 1)
                mem[i] <= 16'b0;
        end
        else begin
            for (i = 0; i < 16; i = i + 1)
                if (row_we[i])
                    mem[i] <= wdata;
        end
    end

    // Registered read data: only updates on start (holds otherwise)
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            rdata_r <= 16'b0;
        else if (start)
            rdata_r <= write ? 16'b0 : mem[addr];
    end

    // Done pulse: high for exactly one cycle after start
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            done_r <= 1'b0;
        else
            done_r <= start;
    end

endmodule
