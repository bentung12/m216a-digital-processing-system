`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project (BASELINE)
// power_ctrl : independent logical power state per FU
//   bit 0 = ALU, bit 1 = ADD, bit 2 = REG
//   SLEEP --wake_req--> WAKING --(WAKE_CYCLES complete cycles)--> ACTIVE
//   any state --sleep_req--> SLEEP
//   Baseline: one FSM + one 4-bit counter per FU (fully independent).
//
//   Timing: wake_req sampled at edge n  -> WAKING after edge n
//           counter 0..9 at edges n+1..n+9, ACTIVE after edge n+10
//           (WAKING lasts exactly 10 complete clock cycles)
// ============================================================================
module power_ctrl #(
    parameter WAKE_CYCLES = 10
) (
    input  wire       clk,
    input  wire       reset_n,
    input  wire [2:0] wake_req,
    input  wire [2:0] sleep_req,
    output wire [2:0] fu_active,
    output wire [2:0] fu_waking,
    output wire [2:0] fu_wake_done   // last WAKING cycle (unused in baseline)
);
    localparam SLEEP  = 2'b00;
    localparam WAKING = 2'b01;
    localparam ACTIVE = 2'b10;

    genvar u;
    generate
        for (u = 0; u < 3; u = u + 1) begin : fu
            reg [1:0] state;
            reg [3:0] cnt;
            always @(posedge clk or negedge reset_n) begin
                if (!reset_n) begin
                    state <= SLEEP;
                    cnt   <= 4'd0;
                end else if (sleep_req[u]) begin
                    state <= SLEEP;
                    cnt   <= 4'd0;
                end else begin
                    case (state)
                        SLEEP:  if (wake_req[u]) begin
                                    state <= WAKING;
                                    cnt   <= 4'd0;
                                end
                        WAKING: if (cnt == WAKE_CYCLES-1) begin
                                    state <= ACTIVE;
                                    cnt   <= 4'd0;
                                end else begin
                                    cnt   <= cnt + 4'd1;
                                end
                        ACTIVE: state <= ACTIVE;
                        default: state <= SLEEP;
                    endcase
                end
            end
            assign fu_waking[u]    = (state == WAKING);
            assign fu_active[u]    = (state == ACTIVE);
            assign fu_wake_done[u] = (state == WAKING) && (cnt == WAKE_CYCLES-1);
        end
    endgenerate
endmodule
