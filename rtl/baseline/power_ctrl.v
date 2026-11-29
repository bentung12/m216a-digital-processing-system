// =============================================================================
// power_ctrl.v - logical power-state controller (SLEEP / WAKING / ACTIVE)
// Author : <owner: B>
//
// Spec requirements:
//   - One independent state per FU; bit 0 = ALU, bit 1 = ADD, bit 2 = REG
//   - All FUs in SLEEP after reset
//   - wake_req / sleep_req are one-cycle, one-hot commands from the dispatcher
//   - WAKING lasts exactly WAKE_CYCLES = 10 complete clock cycles:
//       wake-up starts at rising edge n -> WAKING through edge n+10;
//       execution may begin at edge n+10 or later
//   - fu_active / fu_waking are both 0 in SLEEP
//   - Only the selected FU may be waking or active
//   - sleep_req (on completion) returns the FU to SLEEP
//   - No physical power gating; this only models the states
//
// The system TB probes u_pwr.fu_waking to check the 10-cycle wake time,
// so keep these port names in both designs.
// =============================================================================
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

    localparam S_SLEEP  = 2'd0,
               S_WAKING = 2'd1,
               S_ACTIVE = 2'd2;

    // TODO(B): per-FU state (or one shared state + selected-FU index, since
    //          only one FU can be awake at a time) and a wake-up counter that
    //          counts WAKE_CYCLES cycles.

    // ---- placeholders so the template compiles; delete when implemented ----
    assign fu_active = 3'b000;
    assign fu_waking = 3'b000;

endmodule
