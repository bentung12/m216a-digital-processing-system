// =============================================================================
// reg_file.v - 16 x 16-bit register file (REG)
// Author : <owner: A>
//
// Spec requirements:
//   - 16 registers x 16 bits, 4-bit address
//   - one read OR write per accepted request (write = 1 -> write, 0 -> read)
//   - synchronous write, registered read output
//   - all registers reset to 0 (reset_n, async, active low)
//   - contents retained during SLEEP and WAKING (only reset clears them)
//   - done is a 1-cycle pulse; for writes it means the write has completed
//   - write responses return zero (handled by the dispatcher)
//
// Common FU protocol (SPEC): write/addr/wdata valid at the edge that samples
// start; reset_n cancels the operation and clears done. Record the latency
// in docs/interfaces.md.
//
// Optimization ideas (rtl/opt): per-register write enables so only the
// addressed register's flops are clocked (clock gating).
// =============================================================================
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

    // TODO(A): reg [15:0] regs [0:15]; write on start & write; registered
    //          read on start & !write; done register.

    // ---- placeholders so the template compiles; delete when implemented ----
    assign done  = 1'b0;
    assign rdata = 16'd0;

endmodule
