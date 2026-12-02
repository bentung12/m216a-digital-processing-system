// ======================================================================
// tb_Project_Top.v
// Owner: Person 3
// Self-checking system testbench for Project_Top (runs baseline and opt).
//
// Must cover:
//   - All ALU ops incl. unused opcodes + boundary values
//   - Adder carry propagation, carry-in, carry-out
//   - REG reads, writes, overwrites, retention during SLEEP
//   - Back-to-back requests, simultaneous FIFO enqueue/dequeue
//   - FIFO empty / partially full / full, ordering, pointer wraparound
//   - Request backpressure
//   - Wake-up latency of exactly 10 cycles
//   - Consecutive requests to same / different FUs
//   - Reset during wake-up and execution, with pending requests
//   - Randomized request sequences (fixed seed)
//   - Auto-detect wrong, missing, duplicated, out-of-order responses; deadlock timeout
// ======================================================================

`timescale 1ps/1ps


module Project_Top_tb;
    parameter integer MAX_RESPONSE_CYCLES = 256;
    parameter integer FIFO_POINTER_SLOTS = 3;
    // ALU by default. Select ADD (1) or REG (2) if it has a visible
    // execution interval and the implementation's ALU completes at start.
    parameter [1:0] EXEC_RESET_UNIT = 2'b00;

    localparam [1:0] ALU = 2'b00, ADD = 2'b01, REGFILE = 2'b10;
    localparam integer FIFO_DEPTH = 3;
    localparam integer WAKE_CYCLES = 10;
    localparam integer RANDOM_REQUESTS = 300;
    localparam integer SCOREBOARD_SIZE = 512;
    localparam integer QUIET_CYCLES = 40;

    reg        clk;
    reg        reset_n;
    reg        req_valid;
    reg [1:0]  req_unit;
    reg [2:0]  req_opcode;
    reg [63:0] req_a, req_b;
    reg [3:0]  req_addr;
    reg        req_cin, req_write;
    wire        req_ready, resp_valid;
    wire [1:0]  resp_unit;
    wire [64:0] resp_data;

    Project_Top dut (
        .clk(clk), .reset_n(reset_n),
        .req_valid(req_valid), .req_ready(req_ready),
        .req_unit(req_unit), .req_opcode(req_opcode),
        .req_a(req_a), .req_b(req_b), .req_addr(req_addr),
        .req_cin(req_cin), .req_write(req_write),
        .resp_valid(resp_valid), .resp_unit(resp_unit), .resp_data(resp_data)
    );

    // Update these aliases if an implementation uses different hierarchy.
    wire fifo_empty = dut.fifo_empty;
    wire fifo_full = dut.fifo_full;
    wire fifo_pop = dut.fifo_pop;
    wire [2:0] fu_waking = dut.fu_waking;
    wire [2:0] fu_active = dut.fu_active;
    wire [2:0] fu_start = dut.fu_start;
    wire [2:0] fu_done = dut.fu_done;
    wire enqueue = req_valid && req_ready;

    reg [15:0] model_reg [0:15];
    reg [1:0]  expected_unit [0:SCOREBOARD_SIZE-1];
    reg [64:0] expected_data [0:SCOREBOARD_SIZE-1];
    integer accepted_cycle [0:SCOREBOARD_SIZE-1];
    integer accepted, dequeued, wakes, verified_wakes, started, completed;
    integer cycle, occupancy, waking_length, stall_length;
    integer model_index;
    reg [2:0] waking_unit;
    reg accepted_last_cycle;

    // Coverage persists across the directed resets.
    reg [3:0] occupancy_seen;
    reg [7:0] opcode_seen;
    reg saw_stall, saw_full_exchange, saw_back_to_back;
    reg saw_same_unit, saw_different_unit;
    integer total_completed, total_canceled, total_wake_checks;

    reg [31:0] seed, random_state;
    reg [31:0] choice, random_high, random_low;
    reg [63:0] random_a, random_b;
    integer random_index, burst_index, completed_before_random;
    integer random_adds, random_alus, random_writes, random_reads;
    reg verbose;

    initial clk = 1'b0;
    always #300 clk = ~clk;

    task fail;
        input [8*160-1:0] message;
        begin
            $display("FAIL at %0t ps (seed=%0d): %0s", $time, seed, message);
            $finish;
        end
    endtask

    // Lab 2 inputs are unsigned. The ALU result is exactly 16 bits.
    function [15:0] alu_model;
        input [2:0] opcode;
        input [7:0] a, b;
        reg [15:0] a16, b16;
        begin
            a16 = {8'b0, a};
            b16 = {8'b0, b};
            case (opcode)
                3'b000: alu_model = a16 + b16;
                3'b001: alu_model = a16 - b16;
                3'b010: alu_model = a16 * b16;
                3'b011: alu_model = a16 & b16;
                3'b100: alu_model = a16 ^ b16;
                3'b110: alu_model = (a16 - b16) << 2;
                default: alu_model = 16'b0;
            endcase
        end
    endfunction

    // xorshift32 supplies a reproducible sequence across runs.
    //generate varied test inputs for the 300 request random test
    function [31:0] next_random;
        input [31:0] current;
        reg [31:0] value;
        begin
            value = current ^ (current << 13);
            value = value ^ (value >> 17);
            next_random = value ^ (value << 5);
        end
    endfunction

    // converts a 2-bit functional-unit ID into a 3-bit mask with one bit set
    // 3'b001  -> ALU
    // 3'b010  -> ADDER 
    // 3'b100  -> REG FILE
    function [2:0] unit_mask;
        input [1:0] unit_id;
        begin
            unit_mask = 3'b001 << unit_id;
        end
    endfunction

    // Driver tasks enter and return on a falling edge. Leaving valid high
    // permits a following call to present the next request without a bubble.
    task send_request;
        input [1:0] unit_id;
        input [2:0] opcode;
        input [63:0] a, b;
        input [3:0] addr;
        input cin, write_en;
        begin
            req_unit = unit_id;
            req_opcode = opcode;
            req_a = a;
            req_b = b;
            req_addr = addr;
            req_cin = cin;
            req_write = write_en;
            req_valid = 1'b1;

            @(posedge clk);
            while (req_ready !== 1'b1)
                @(posedge clk);
            @(negedge clk);
        end
    endtask

    task send_add;
        input [63:0] a, b;
        input cin;
        begin
            send_request(ADD, 3'd0, a, b, 4'd0, cin, 1'b0);
        end
    endtask

    task send_alu;
        input [2:0] opcode;
        input [7:0] a, b;
        begin
            send_request(ALU, opcode, {56'b0, a}, {56'b0, b}, 4'd0, 1'b0, 1'b0);
        end
    endtask

    task write_reg;
        input [3:0] addr;
        input [15:0] data;
        begin
            send_request(REGFILE, 3'd0, {48'b0, data}, 64'd0, addr, 1'b0, 1'b1);
        end
    endtask

    task read_reg;
        input [3:0] addr;
        begin
            send_request(REGFILE, 3'd0, 64'd0, 64'd0, addr, 1'b0, 1'b0);
        end
    endtask

    // Sample signals at the rising edge, before the DUT updates registers.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            accepted = 0;
            dequeued = 0;
            wakes = 0;
            verified_wakes = 0;
            started = 0;
            completed = 0;
            cycle = 0;
            waking_length = 0;
            stall_length = 0;
            waking_unit = 3'b000;
            accepted_last_cycle = 1'b0;
            for (model_index = 0; model_index < 16; model_index = model_index + 1)
                model_reg[model_index] = 16'd0;
        end else begin
            cycle = cycle + 1;
            occupancy = accepted - dequeued;
            if (occupancy < 0 || occupancy > FIFO_DEPTH)
                fail("FIFO occupancy outside 0..3");
            occupancy_seen[occupancy] = 1'b1;

            if (fifo_empty !== (occupancy == 0) ||
                fifo_full !== (occupancy == FIFO_DEPTH))
                fail("FIFO empty/full flags disagree with push/pop history");
            if (((fifo_pop !== 1'b0) && (fifo_pop !== 1'b1)) ||
                ((req_ready !== 1'b0) && (req_ready !== 1'b1)))
                fail("fifo_pop or req_ready is unknown");

            if (occupancy == FIFO_DEPTH) begin
                if (req_ready !== fifo_pop)
                    fail("full FIFO must accept exactly when it also pops");
                if (req_valid && fifo_pop)
                    saw_full_exchange = 1'b1;
            end

            if (req_valid && !req_ready) begin
                saw_stall = 1'b1;
                stall_length = stall_length + 1;
                if (stall_length >= MAX_RESPONSE_CYCLES)
                    fail("timeout waiting for req_ready");
            end else begin
                stall_length = 0;
            end

            if (fifo_pop) begin
                if (occupancy == 0)
                    fail("pop from an empty FIFO");
                dequeued = dequeued + 1;
            end

            if (enqueue) begin
                if (accepted >= SCOREBOARD_SIZE)
                    fail("testbench scoreboard capacity exceeded");
                if (accepted_last_cycle)
                    saw_back_to_back = 1'b1;
                if (accepted > 0) begin
                    if (req_unit == expected_unit[accepted-1])
                        saw_same_unit = 1'b1;
                    else
                        saw_different_unit = 1'b1;
                end
                expected_unit[accepted] = req_unit;
                accepted_cycle[accepted] = cycle;
                case (req_unit)
                    ADD: expected_data[accepted] =
                         {1'b0, req_a} + {1'b0, req_b} + {64'b0, req_cin};
                    ALU: begin
                        opcode_seen[req_opcode] = 1'b1;
                        expected_data[accepted] =
                            {49'b0, alu_model(req_opcode, req_a[7:0], req_b[7:0])};
                    end
                    REGFILE: begin
                        if (req_write) begin
                            model_reg[req_addr] = req_a[15:0];
                            expected_data[accepted] = 65'd0;
                        end else begin
                            expected_data[accepted] = {49'b0, model_reg[req_addr]};
                        end
                    end
                    default: fail("invalid testbench request unit");
                endcase
                if (verbose)
                    $display("REQ  %0d unit=%b op=%b a=%h b=%h addr=%h cin=%b wr=%b expected=%h",
                             accepted + 1, req_unit, req_opcode, req_a, req_b,
                             req_addr, req_cin, req_write, expected_data[accepted]);
                accepted = accepted + 1;
            end
            accepted_last_cycle = enqueue;

            // The ten pre-update samples span edges n+1 through n+10
            // when WAKING was entered by the update at edge n.
            if ((^fu_waking) === 1'bx || (^fu_active) === 1'bx ||
                (^fu_start) === 1'bx)
                fail("unknown functional-unit control signal");

            if (fu_waking != 3'b000) begin
                if (waking_length == 0) begin
                    if (wakes >= dequeued)
                        fail("wake-up without a dispatched request");
                    if (fu_waking !== unit_mask(expected_unit[wakes]))
                        fail("wrong unit entered WAKING");
                    waking_unit = fu_waking;
                    wakes = wakes + 1;
                end else if (fu_waking !== waking_unit) begin
                    fail("waking unit changed before wake-up finished");
                end
                waking_length = waking_length + 1;
                if (waking_length > WAKE_CYCLES)
                    fail("WAKING exceeded ten cycles");
            end else if (waking_length != 0) begin
                if (waking_length != WAKE_CYCLES)
                    fail("WAKING ended before ten cycles");
                waking_length = 0;
                verified_wakes = verified_wakes + 1;
                total_wake_checks = total_wake_checks + 1;
            end

            // A response at this edge must belong to an earlier start.
            if (resp_valid === 1'b1) begin
                if (completed >= started)
                    fail("unexpected, premature, or duplicate response");
                if ((resp_unit !== expected_unit[completed]) ||
                    (resp_data !== expected_data[completed])) begin
                    $display("Response %0d: unit=%b data=%h, expected unit=%b data=%h",
                             completed + 1, resp_unit, resp_data,
                             expected_unit[completed], expected_data[completed]);
                    fail("wrong or out-of-order response");
                end
                completed = completed + 1;
                total_completed = total_completed + 1;
                if (verbose)
                    $display("RESP %0d unit=%b data=%h", completed, resp_unit, resp_data);
            end else if (resp_valid !== 1'b0) begin
                fail("resp_valid is unknown");
            end

            if (fu_start != 3'b000) begin
                if (started >= wakes || started != completed)
                    fail("start without a wake-up or before the previous response");
                if (fu_start !== unit_mask(expected_unit[started]))
                    fail("wrong functional unit started");
                if (fu_waking != 3'b000) begin
                    if (fu_waking !== fu_start || waking_length != WAKE_CYCLES)
                        fail("operation started before ten wake-up cycles elapsed");
                end else if (fu_active !== fu_start) begin
                    fail("operation started without the selected unit active");
                end
                started = started + 1;
            end

            if (completed < accepted &&
                cycle - accepted_cycle[completed] >= MAX_RESPONSE_CYCLES) begin
                $display("Timed-out request %0d: unit=%b expected response=%h",
                         completed + 1, expected_unit[completed], expected_data[completed]);
                fail("missing response or deadlock");
            end
        end
    end

`ifdef CHECK_FIFO_POINTERS
    // Supply these macros for each RTL implementation. The monitor compares
    // slot addresses, so exclude a phase bit if the pointer contains one.
    wire [31:0] write_ptr = `FIFO_WRITE_PTR;
    wire [31:0] read_ptr = `FIFO_READ_PTR;
    integer write_wraps, read_wraps;
    reg [31:0] write_before, read_before, write_next, read_next;

    always @(posedge clk) begin
        if (reset_n) begin
            write_before = write_ptr;
            read_before = read_ptr;
            if ((^write_before) === 1'bx || (^read_before) === 1'bx ||
                write_before >= FIFO_POINTER_SLOTS || read_before >= FIFO_POINTER_SLOTS)
                fail("FIFO pointer address unknown or outside physical slot range");

            write_next = write_before;
            if (enqueue)
                write_next = (write_before == FIFO_POINTER_SLOTS-1) ? 0 : write_before + 1;
            read_next = read_before;
            if (fifo_pop)
                read_next = (read_before == FIFO_POINTER_SLOTS-1) ? 0 : read_before + 1;

            #1;
            if (write_ptr !== write_next || read_ptr !== read_next)
                fail("FIFO pointer did not hold, advance, or wrap as expected");
            if (write_before == FIFO_POINTER_SLOTS-1 && write_next == 0)
                write_wraps = write_wraps + 1;
            if (read_before == FIFO_POINTER_SLOTS-1 && read_next == 0)
                read_wraps = read_wraps + 1;
        end
    end
`endif

    // Call at a falling edge, or just after the execution start edge settles.
    // Leave valid high during reset to exercise req_ready gating.
    task apply_reset;
        begin
            total_canceled = total_canceled + accepted - completed;
            req_valid = 1'b0;
            #50;
            reset_n = 1'b0;
            req_valid = 1'b1;
            #1;
            if (req_ready !== 1'b0 || resp_valid !== 1'b0 ||
                fifo_empty !== 1'b1 || fifo_full !== 1'b0 ||
                fu_waking !== 3'b000 || fu_active !== 3'b000 ||
                fu_done !== 3'b000)
                fail("asynchronous reset did not clear interface, FIFO, and FU state");
            repeat (3) begin
                @(negedge clk);
                if (req_ready !== 1'b0 || resp_valid !== 1'b0)
                    fail("interface handshake or response during reset");
            end
            req_valid = 1'b0;
            reset_n = 1'b1;
        end
    endtask

    task drain;
        begin
            req_valid = 1'b0;
            while (completed != accepted || waking_length != 0)
                @(negedge clk);
            if (fifo_empty !== 1'b1 || dequeued != accepted ||
                wakes != accepted || verified_wakes != accepted || started != accepted)
                fail("after drain, accepted, popped, waking, start, and response counts differ");
        end
    endtask

    task wait_quiet;
        begin
            repeat (QUIET_CYCLES) @(negedge clk);
            drain;
        end
    endtask

    task queue_for_reset;
        input [1:0] first_unit;
        begin
            case (first_unit)
                ADD: send_add(64'd900, 64'd1, 1'b0);
                ALU: send_alu(3'b010, 8'd13, 8'd17);
                REGFILE: read_reg(4'd5);
                default: fail("invalid EXEC_RESET_UNIT");
            endcase
            send_add(64'd900, 64'd2, 1'b0);
            send_add(64'd900, 64'd3, 1'b0);
            req_valid = 1'b0;
        end
    endtask

    initial begin
        reset_n = 1'b1;
        req_valid = 1'b0;
        req_unit = ADD;
        req_opcode = 3'd0;
        req_a = 64'd0;
        req_b = 64'd0;
        req_addr = 4'd0;
        req_cin = 1'b0;
        req_write = 1'b0;
        accepted = 0;
        completed = 0;
        total_completed = 0;
        total_canceled = 0;
        total_wake_checks = 0;
        occupancy_seen = 4'b0;
        opcode_seen = 8'b0;
        saw_stall = 1'b0;
        saw_full_exchange = 1'b0;
        saw_back_to_back = 1'b0;
        saw_same_unit = 1'b0;
        saw_different_unit = 1'b0;
        random_adds = 0;
        random_alus = 0;
        random_writes = 0;
        random_reads = 0;
`ifdef CHECK_FIFO_POINTERS
        write_wraps = 0;
        read_wraps = 0;
`endif
        verbose = $test$plusargs("verbose");
        if (!$value$plusargs("seed=%d", seed))
            seed = 216;
        if (seed == 0)
            fail("seed must be nonzero");
        random_state = seed;
        $display("TEST: Project_Top full verification, seed=%0d", seed);
        apply_reset;

        $display("TEST: ALU opcode table and assignment boundary values");
        send_alu(3'b010, 8'd255, 8'd255); // FE01
        send_alu(3'b000, 8'd255, 8'd255); // 01FE
        send_alu(3'b001, 8'd0,   8'd255); // FF01
        send_alu(3'b110, 8'd0,   8'd255); // FC04
        send_alu(3'b110, 8'd255, 8'd0);   // 03FC
        send_alu(3'b011, 8'hA5,  8'h3C);
        send_alu(3'b100, 8'hA5,  8'h3C);
        send_alu(3'b101, 8'hFF,  8'hBE);
        send_alu(3'b111, 8'hBE,  8'hFF);
        drain;
        $display("PASS: all eight ALU opcodes and five boundary cases");

        $display("TEST: ADD propagation, carry-in, and carry-out");
        send_add(64'h0000_ffff_ffff_ffff, 64'd1, 1'b0);
        send_add(64'd16, 64'd32, 1'b1);
        send_add(64'hffff_ffff_ffff_ffff, 64'd0, 1'b1);
        send_add(64'hffff_ffff_ffff_ffff, 64'd2, 1'b0);
        drain;
        $display("PASS: 65-bit ADD results");

        $display("TEST: REG reads, writes, overwrites, and retention during SLEEP");
        read_reg(4'd5);
        write_reg(4'd5, 16'h1234);
        read_reg(4'd5);
        write_reg(4'd9, 16'h5a6c);
        write_reg(4'd5, 16'hbeef);
        drain;
        repeat (8) begin
            @(negedge clk);
            if (fu_active[2] !== 1'b0 || fu_waking[2] !== 1'b0)
                fail("REG did not remain in SLEEP before the retention read");
        end
        read_reg(4'd5);
        read_reg(4'd9);
        drain;
        $display("PASS: REG state, overwrite, and retention");

        $display("TEST: sustained mixed traffic, FIFO ordering, and backpressure");
        for (burst_index = 0; burst_index < 12; burst_index = burst_index + 1) begin
            send_add(64'd1000 + {32'b0, burst_index}, 64'd33, 1'b0);
            send_alu(3'b000, 8'd50 + burst_index[7:0], 8'd75);
        end
        drain;
        if (occupancy_seen !== 4'b1111 || !saw_stall || !saw_full_exchange ||
            !saw_back_to_back || !saw_same_unit || !saw_different_unit)
            fail("missing FIFO occupancy, stall, full exchange, or request adjacency coverage");
        $display("PASS: occupancy 0..3, back-to-back, full enqueue+dequeue, backpressure, FIFO order, same/different FUs");
`ifdef CHECK_FIFO_POINTERS
        if (write_wraps == 0 || read_wraps == 0)
            fail("FIFO write or read pointer did not wrap");
        $display("PASS: physical pointer wraps, write=%0d read=%0d", write_wraps, read_wraps);
`else
        $display("COVERAGE INCOMPLETE: define CHECK_FIFO_POINTERS and both pointer paths to verify physical wraparound");
`endif

        $display("TEST: reset during ADD wake-up with pending requests");
        queue_for_reset(ADD);
        while (fu_waking[1] !== 1'b1)
            @(negedge clk);
        if (fifo_empty !== 1'b0 || (accepted - dequeued) < 1)
            fail("reset during wake-up requires a pending FIFO request");
        apply_reset;
        wait_quiet;
        read_reg(4'd5); // Must return zero after the pre-reset write.
        send_add(64'd301, 64'd13, 1'b0);
        drain;
        $display("PASS: reset canceled waking and pending requests; recovery and REG reset passed");

        $display("TEST: reset during execution with pending requests, unit=%b", EXEC_RESET_UNIT);
        queue_for_reset(EXEC_RESET_UNIT);
        @(posedge clk);
        while (fu_start !== unit_mask(EXEC_RESET_UNIT))
            @(posedge clk);
        #1;
        if (fifo_empty !== 1'b0 || (accepted - dequeued) < 1)
            fail("reset during execution requires a pending FIFO request");
        if ((fu_done & unit_mask(EXEC_RESET_UNIT)) !== 3'b000 || resp_valid !== 1'b0)
            fail("selected FU finished at the start edge; change EXEC_RESET_UNIT");
        apply_reset;
        wait_quiet;
        send_alu(3'b100, 8'h9d, 8'h87);
        drain;
        $display("PASS: reset canceled executing and pending requests; recovery passed");

        $display("TEST: %0d seeded random requests", RANDOM_REQUESTS);
        completed_before_random = total_completed;
        for (random_index = 0; random_index < RANDOM_REQUESTS;
             random_index = random_index + 1) begin
            random_state = next_random(random_state);
            choice = random_state;
            // Most requests are issued immediately. Some have 1-4 idle cycles.
            if (choice[1:0] == 2'b00) begin
                req_valid = 1'b0;
                repeat (1 + {30'b0, choice[3:2]}) @(negedge clk);
            end

            random_state = next_random(random_state);
            random_high = random_state;
            random_state = next_random(random_state);
            random_low = random_state;
            random_a = {random_high, random_low};
            random_state = next_random(random_state);
            random_high = random_state;
            random_state = next_random(random_state);
            random_low = random_state;
            random_b = {random_high, random_low};

            case (choice[5:4])
                2'd0: begin
                    send_add(random_a, random_b, choice[13]);
                    random_adds = random_adds + 1;
                end
                2'd1: begin
                    send_alu(choice[8:6], random_a[7:0], random_b[7:0]);
                    random_alus = random_alus + 1;
                end
                2'd2: begin
                    write_reg(choice[12:9], random_a[15:0]);
                    random_writes = random_writes + 1;
                end
                2'd3: begin
                    read_reg(choice[12:9]);
                    random_reads = random_reads + 1;
                end
            endcase
        end
        drain;
        wait_quiet;

        if (total_completed - completed_before_random != RANDOM_REQUESTS ||
            random_adds == 0 || random_alus == 0 || random_writes == 0 || random_reads == 0)
            fail("random workload did not complete or missed a request type");
        if (opcode_seen !== 8'hff)
            fail("missing ALU opcode coverage");

        $display("PASS: random ADD=%0d ALU=%0d REG writes=%0d REG reads=%0d",
                 random_adds, random_alus, random_writes, random_reads);
        $display("PASS: %0d completed, %0d reset-canceled, %0d ten-cycle wake checks",
                 total_completed, total_canceled, total_wake_checks);
`ifdef CHECK_FIFO_POINTERS
        $display("ALL PROJECT_TOP VERIFICATION TESTS PASSED");
`else
        $display("ENABLED TESTS PASSED; PHYSICAL POINTER COVERAGE INCOMPLETE");
`endif
        $finish;
    end

    initial begin
        repeat (50000) @(posedge clk);
        fail("global timeout waiting for the test sequence to finish");
    end
endmodule
