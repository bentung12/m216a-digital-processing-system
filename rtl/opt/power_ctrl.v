`timescale 1ns/1ps
// ============================================================================
// ECE M216A Fall 2026 - Final Project (OPTIMIZED)
// power_ctrl : independent logical power state per FU, shared wake counter
//   bit 0 = ALU, bit 1 = ADD, bit 2 = REG
//   Each FU keeps its own state (waking[u], active[u]) -> SLEEP = both 0.
//   Because only ONE request can be in service, at most one FU can be waking
//   at a time, so a single 4-bit counter is shared (baseline: three).
//   The counter only advances while some FU is waking (clock-gated otherwise).
//
//   Timing: wake_req sampled at edge n  -> WAKING after edge n
//           cnt = 0..9 during the 10 WAKING cycles, ACTIVE after edge n+10
//   fu_wake_done[u] = 1 during the 10th (last) WAKING cycle, i.e. a start
//   issued from it is sampled exactly at edge n+10 (allowed by the spec).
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
    output wire [2:0] fu_wake_done
);
    reg [2:0] waking_r, active_r;
    reg [3:0] cnt;

    wire last = (cnt == WAKE_CYCLES-1);
    wire any_waking = |waking_r;
    wire [2:0] wake_ok = wake_req & ~waking_r & ~active_r;   // only from SLEEP

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            waking_r <= 3'b000;
            active_r <= 3'b000;
        end else begin
            active_r <= (active_r & ~sleep_req) |
                        (waking_r & ~sleep_req & {3{last}});
            waking_r <= (waking_r & ~sleep_req & {3{~last}}) | wake_ok;
        end
    end

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)              cnt <= 4'd0;
        else if (|wake_ok)         cnt <= 4'd0;
        else if (any_waking)       cnt <= last ? 4'd0 : cnt + 4'd1;
    end

    assign fu_waking    = waking_r;
    assign fu_active    = active_r;
    assign fu_wake_done = waking_r & {3{last}};
endmodule
