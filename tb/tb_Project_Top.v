// =============================================================================
// tb_Project_Top.v - self-checking system testbench (runs baseline AND opt)
// Author : <owner: C>
//
// Infrastructure included here:
//   - driver tasks that hold req_valid + fields stable under backpressure
//   - scoreboard: expected responses computed at acceptance (ref_model.vh),
//     checked in order -> catches wrong, duplicated, out-of-order responses
//   - missing-response check at end + deadlock timeout
//   - 10-cycle wake-up checker (probes dut.u_pwr.fu_waking)
//   - protocol checks: no start while FU not ACTIVE, one FU awake at a time,
//     req_ready/resp_valid low during reset
//   - coverage counters printed at the end (useful for report slide 4)
//
// Required test list (spec "Functional Verification"); TODO = still to write:
//   [x] all ALU ops incl. unused opcodes + boundary values     test_alu
//   [x] adder carry propagation, carry-in, carry-out           test_adder
//   [x] REG read / write / overwrite / retention during SLEEP  test_reg
//   [x] back-to-back requests, FIFO full, backpressure,        test_back_to_back
//       simultaneous enqueue/dequeue, pointer wraparound
//   [x] consecutive requests to same / different FUs           test_back_to_back
//   [ ] reset during wake-up and during execution, with        test_reset_mid (TODO)
//       pending requests
//   [x] randomized request sequences (fixed seed)              test_random
// =============================================================================
`timescale 1ns/1ps
`include "project_defs.vh"

module tb_Project_Top;

    localparam real CLK_PERIOD     = 0.6;   // 600 ps
    localparam      TIMEOUT_CYCLES = 200;   // no response for this long = deadlock
    localparam      QMAX           = 4096;  // scoreboard depth

    localparam      SEED = 216;            // documented fixed seed
    integer         seed = SEED;

    // ------------------------------------------------------------------
    // Clock, DUT signals
    // ------------------------------------------------------------------
    reg clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;

    reg         reset_n;
    reg         req_valid;
    reg  [1:0]  req_unit;
    reg  [2:0]  req_opcode;
    reg  [63:0] req_a, req_b;
    reg  [3:0]  req_addr;
    reg         req_cin, req_write;
    wire        req_ready;
    wire        resp_valid;
    wire [64:0] resp_data;
    wire [1:0]  resp_unit;

    Project_Top dut (
        .clk(clk), .reset_n(reset_n),
        .req_valid(req_valid), .req_ready(req_ready),
        .req_unit(req_unit), .req_opcode(req_opcode),
        .req_a(req_a), .req_b(req_b), .req_addr(req_addr),
        .req_cin(req_cin), .req_write(req_write),
        .resp_valid(resp_valid), .resp_data(resp_data), .resp_unit(resp_unit)
    );

    `include "ref_model.vh"

    // ------------------------------------------------------------------
    // Scoreboard
    // ------------------------------------------------------------------
    reg [64:0] exp_data [0:QMAX-1];
    reg [1:0]  exp_unit [0:QMAX-1];
    integer    q_head = 0, q_tail = 0;     // outstanding = q_tail - q_head
    integer    n_accepted = 0, n_completed = 0, n_errors = 0;
    integer    idle_cycles = 0;

    // coverage counters
    integer    cov_backpressure = 0;      // cycles with valid && !ready
    integer    cov_push_pop     = 0;      // simultaneous enqueue + dequeue
    integer    cov_full_push    = 0;      // push accepted while FIFO full
    integer    cov_max_outst    = 0;      // max outstanding requests seen

    // Acceptance: compute expected response in acceptance order
    always @(posedge clk) begin
        if (reset_n && req_valid && req_ready) begin
            exp_data[q_tail % QMAX] = ref_response(req_unit, req_opcode, req_a, req_b,
                                                   req_addr, req_cin, req_write);
            exp_unit[q_tail % QMAX] = req_unit;
            q_tail     = q_tail + 1;
            n_accepted = n_accepted + 1;
        end
    end

    // Response checking: in order, exactly one per accepted request
    always @(posedge clk) begin
        if (reset_n && resp_valid) begin
            if (q_head == q_tail) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR unexpected/duplicate response unit=%b data=%h",
                         $time, resp_unit, resp_data);
            end else begin
                if (resp_unit !== exp_unit[q_head % QMAX] ||
                    resp_data !== exp_data[q_head % QMAX]) begin
                    n_errors = n_errors + 1;
                    $display("%0t ERROR req #%0d: got unit=%b data=%h, expected unit=%b data=%h",
                             $time, q_head, resp_unit, resp_data,
                             exp_unit[q_head % QMAX], exp_data[q_head % QMAX]);
                end
                q_head      = q_head + 1;
                n_completed = n_completed + 1;
            end
        end
    end

    // Deadlock timeout + coverage
    always @(posedge clk) begin
        if (!reset_n || q_head == q_tail || resp_valid)
            idle_cycles = 0;
        else begin
            idle_cycles = idle_cycles + 1;
            if (idle_cycles == TIMEOUT_CYCLES) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR deadlock: no response for %0d cycles, %0d outstanding",
                         $time, TIMEOUT_CYCLES, q_tail - q_head);
            end
        end
        if (reset_n) begin
            if (req_valid && !req_ready)            cov_backpressure = cov_backpressure + 1;
            if (dut.fifo_push && dut.fifo_pop)      cov_push_pop     = cov_push_pop + 1;
            if (dut.fifo_push && dut.fifo_full)     cov_full_push    = cov_full_push + 1;
            if (q_tail - q_head > cov_max_outst)    cov_max_outst    = q_tail - q_head;
        end
    end

    // ------------------------------------------------------------------
    // Protocol checks (probe Project_Top internals: keep names stable)
    // ------------------------------------------------------------------
    integer wake_cnt [0:2];
    integer wk;
    wire [2:0] awake = dut.fu_active | dut.fu_waking;

    always @(posedge clk) begin
        for (wk = 0; wk < 3; wk = wk + 1) begin
            if (!reset_n)
                wake_cnt[wk] = 0;
            else if (dut.fu_waking[wk])
                wake_cnt[wk] = wake_cnt[wk] + 1;
            else if (wake_cnt[wk] != 0) begin
                if (wake_cnt[wk] != `WAKE_CYCLES) begin
                    n_errors = n_errors + 1;
                    $display("%0t ERROR FU%0d was WAKING for %0d cycles (expected %0d)",
                             $time, wk, wake_cnt[wk], `WAKE_CYCLES);
                end
                wake_cnt[wk] = 0;
            end
        end
        if (reset_n) begin
            if (|(dut.fu_start & ~dut.fu_active)) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR start issued to FU not ACTIVE (start=%b active=%b)",
                         $time, dut.fu_start, dut.fu_active);
            end
            if ((awake & (awake - 3'd1)) != 3'd0) begin
                n_errors = n_errors + 1;
                $display("%0t ERROR more than one FU awake (%b)", $time, awake);
            end
        end else if (req_ready || resp_valid) begin
            n_errors = n_errors + 1;
            $display("%0t ERROR req_ready/resp_valid high during reset", $time);
        end
    end

    // ------------------------------------------------------------------
    // Driver tasks
    // ------------------------------------------------------------------
    // Drive at negedge, hold until accepted (valid && ready at a posedge),
    // then drop valid before the next negedge so back-to-back calls work.
    task send_req(input [1:0] unit, input [2:0] op, input [63:0] a, input [63:0] b,
                  input [3:0] addr, input cin, input write);
        begin
            @(negedge clk);
            req_valid  = 1'b1;
            req_unit   = unit;  req_opcode = op;
            req_a      = a;     req_b      = b;
            req_addr   = addr;  req_cin    = cin;  req_write = write;
            @(posedge clk);
            while (!(reset_n && req_ready)) @(posedge clk);
            #(CLK_PERIOD/4) req_valid = 1'b0;
        end
    endtask

    task alu_op(input [2:0] op, input [7:0] a, input [7:0] b);
        send_req(`UNIT_ALU, op, {56'd0, a}, {56'd0, b}, 4'd0, 1'b0, 1'b0);
    endtask

    task add_op(input [63:0] a, input [63:0] b, input cin);
        send_req(`UNIT_ADD, 3'd0, a, b, 4'd0, cin, 1'b0);
    endtask

    task reg_wr(input [3:0] addr, input [15:0] data);
        send_req(`UNIT_REG, 3'd0, {48'd0, data}, 64'd0, addr, 1'b0, 1'b1);
    endtask

    task reg_rd(input [3:0] addr);
        send_req(`UNIT_REG, 3'd0, 64'd0, 64'd0, addr, 1'b0, 1'b0);
    endtask

    task wait_all_done;
        begin
            while (q_head != q_tail && idle_cycles < TIMEOUT_CYCLES) @(posedge clk);
            repeat (2) @(posedge clk);
        end
    endtask

    // Asynchronous reset; cancels everything outstanding in the scoreboard too
    task apply_reset(input integer cycles);
        begin
            req_valid = 1'b0;
            reset_n   = 1'b0;
            q_head    = q_tail;
            reset_reg_model;
            repeat (cycles) @(posedge clk);
            @(negedge clk) reset_n = 1'b1;
        end
    endtask

    // ------------------------------------------------------------------
    // Tests
    // ------------------------------------------------------------------
    task test_alu;
        integer op;
        begin
            $display("--- test_alu");
            for (op = 0; op < 8; op = op + 1) begin   // includes unused codes
                alu_op(op, 8'd255, 8'd255);
                alu_op(op, 8'd0,   8'd255);
                alu_op(op, 8'd255, 8'd0);
                alu_op(op, 8'd0,   8'd0);
                alu_op(op, 8'd128, 8'd127);
                alu_op(op, $random(seed), $random(seed));
            end
            wait_all_done;
        end
    endtask

    task test_adder;
        integer i;
        begin
            $display("--- test_adder");
            add_op(64'hFFFF_FFFF_FFFF_FFFF, 64'd0, 1'b1);   // carry through all 64 bits
            add_op(64'hFFFF_FFFF_FFFF_FFFF, 64'd1, 1'b0);
            add_op(64'hFFFF_FFFF_FFFF_FFFF, 64'hFFFF_FFFF_FFFF_FFFF, 1'b1);
            add_op(64'd0, 64'd0, 1'b0);
            add_op(64'd0, 64'd0, 1'b1);
            add_op(64'h8000_0000_0000_0000, 64'h8000_0000_0000_0000, 1'b0);
            add_op(64'h5555_5555_5555_5555, 64'hAAAA_AAAA_AAAA_AAAA, 1'b1);
            for (i = 0; i < 10; i = i + 1)
                add_op({$random(seed), $random(seed)}, {$random(seed), $random(seed)}, $random(seed));
            wait_all_done;
        end
    endtask

    task test_reg;
        integer i;
        begin
            $display("--- test_reg");
            for (i = 0; i < 16; i = i + 1) reg_rd(i);            // reset value = 0
            for (i = 0; i < 16; i = i + 1) reg_wr(i, 16'hA5A0 + i);
            for (i = 0; i < 16; i = i + 1) reg_rd(i);            // retained across SLEEP
            reg_wr(4'd3, 16'hFFFF);                              // overwrite
            reg_rd(4'd3);
            reg_wr(4'd3, 16'h0000);
            reg_rd(4'd3);
            wait_all_done;
        end
    endtask

    task test_back_to_back;
        integer i;
        begin
            $display("--- test_back_to_back (FIFO full, backpressure, wraparound)");
            for (i = 0; i < 9; i = i + 1)                        // same FU repeatedly
                add_op(i, i, 1'b0);
            for (i = 0; i < 9; i = i + 1) begin                  // rotate FUs
                alu_op(i % 8, i, 8'd3);
                add_op(64'hFFFF_FFFF_FFFF_FFF0 + i, 64'd16, 1'b0);
                reg_rd(i % 16);
            end
            wait_all_done;
        end
    endtask

    task test_reset_mid;
        begin
            $display("--- test_reset_mid (TODO)");
            // TODO(C): queue several requests, then assert reset (a) while an
            // FU is WAKING and (b) while it's executing. Use fork/join so the
            // reset happens while the driver is busy, e.g.:
            //   fork
            //     begin add_op(1,2,0); add_op(3,4,0); add_op(5,6,0); end
            //     begin wait (dut.fu_waking != 0); repeat (3) @(posedge clk);
            //           apply_reset(3); end
            //   join
            // Watch for the driver re-sending after reset. Afterwards check that
            // REG contents are zero again and new requests work normally.
        end
    endtask

    task test_random(input integer n);
        integer i, u;
        begin
            $display("--- test_random (%0d requests, seed %0d)", n, SEED);
            for (i = 0; i < n; i = i + 1) begin
                u = {$random(seed)} % 3;
                case (u)
                    0: alu_op($random(seed), $random(seed), $random(seed));
                    1: add_op({$random(seed), $random(seed)}, {$random(seed), $random(seed)}, $random(seed));
                    2: if ($random(seed) & 1) reg_wr($random(seed), $random(seed));
                       else                  reg_rd($random(seed));
                endcase
                if (({$random(seed)} % 4) == 0)                  // random idle gaps
                    repeat ({$random(seed)} % 20) @(posedge clk);
            end
            wait_all_done;
        end
    endtask

    // ------------------------------------------------------------------
    // Main
    // ------------------------------------------------------------------
    initial begin
        `ifdef DUMP
            $dumpfile("sim/tb_Project_Top.vcd");
            $dumpvars(0, tb_Project_Top);
        `endif
        check_alu_opcodes_defined;
        req_valid = 1'b0; req_unit = 2'b00; req_opcode = 3'd0;
        req_a = 64'd0; req_b = 64'd0; req_addr = 4'd0; req_cin = 1'b0; req_write = 1'b0;
        reset_n = 1'b1;
        apply_reset(5);

        test_alu;
        test_adder;
        test_reg;
        test_back_to_back;
        test_reset_mid;
        test_random(500);

        // missing responses
        if (q_head != q_tail) begin
            n_errors = n_errors + 1;
            $display("ERROR %0d accepted requests never got a response", q_tail - q_head);
        end

        $display("==================================================");
        $display(" accepted=%0d completed=%0d errors=%0d", n_accepted, n_completed, n_errors);
        $display(" coverage: backpressure cycles=%0d  push+pop same edge=%0d  push while full=%0d  max outstanding=%0d",
                 cov_backpressure, cov_push_pop, cov_full_push, cov_max_outst);
        if (n_errors == 0 && n_accepted > 0) $display(" RESULT: PASS");
        else                                 $display(" RESULT: FAIL");
        $display("==================================================");
        $finish;
    end

    // global watchdog in case the driver itself hangs
    initial begin
        #(CLK_PERIOD * 500000);
        $display("FATAL: global simulation timeout");
        $finish;
    end

endmodule
