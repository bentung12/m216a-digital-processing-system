`timescale 1ps/1ps

module Project_Top_tb;

    reg clk;
    reg reset_n;

    reg         req_valid;
    wire        req_ready;
    reg  [1:0]  req_unit;
    reg  [2:0]  req_opcode;
    reg  [63:0] req_a, req_b;
    reg  [3:0]  req_addr;
    reg         req_cin, req_write;

    wire        resp_valid;
    wire [64:0] resp_data;
    wire [1:0]  resp_unit;

    integer errors;
    integer accepted_count;
    integer response_count_List4;
    integer simultaneous_count;
    integer stalled_cycles;
    integer wait_cycles;

    reg [64:0] expected_data [0:4];

    Project_Top dut (
        .clk        (clk),
        .reset_n    (reset_n),
        .req_valid  (req_valid),
        .req_ready  (req_ready),
        .req_unit   (req_unit),
        .req_opcode (req_opcode),
        .req_a      (req_a),
        .req_b      (req_b),
        .req_addr   (req_addr),
        .req_cin    (req_cin),
        .req_write  (req_write),
        .resp_valid (resp_valid),
        .resp_data  (resp_data),
        .resp_unit  (resp_unit)
    );

    // IMPORTANT: replace these paths with your actual signals.
    // fifo_pop must indicate a valid dequeue on this clock edge.
    wire fifo_full;
    wire fifo_pop;

    assign fifo_full = dut.fifo_full; //generate by fifo
    assign fifo_pop  = dut.fifo_pop； // generate by dispatcher

    // 600 ps clock period.
    initial clk = 0;
    always #300 clk = ~clk;

    // Send one request through the TOP-LEVEL interface.
    // Call at a falling edge.
    // Leaves req_valid high so the next call has no idle gap.
    task send_add;
        input [63:0] a;
        input [63:0] b;

        begin
            req_valid  = 1;
            req_unit   = 2'b01;
            req_opcode = 0;
            req_a      = a;
            req_b      = b;
            req_addr   = 0;
            req_cin    = 0;
            req_write  = 0;

            // Hold all fields stable until accepted.
            @(posedge clk);
            while (req_ready !== 1'b1)
                @(posedge clk);

            @(negedge clk);
        end
    endtask

    // Observe transfers at the edge where they occur.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            accepted_count     = 0;
            simultaneous_count = 0;
            stalled_cycles     = 0;
        end
        else begin
            if (req_valid && req_ready) begin
                accepted_count = accepted_count + 1;
                $display("Accepted request %0d at time %0t",
                         accepted_count, $time);
            end

            if (req_valid && !req_ready)
                stalled_cycles = stalled_cycles + 1;

            // A full FIFO with a valid pop MUST allow acceptance.
            if ((fifo_full === 1'b1) &&
                (fifo_pop  === 1'b1) &&
                (req_valid === 1'b1)) begin

                if (req_ready !== 1'b1) begin
                    $display(
                        "FAIL: full FIFO popped but request not accepted"
                    );
                    $finish;
                end
                else begin
                    simultaneous_count = simultaneous_count + 1;
                    $display(
                        "PASS: simultaneous enqueue/dequeue while FULL"
                    );
                end
            end
        end
    end

    // Continuously check responses in request order.
    always @(negedge clk or negedge reset_n) begin
        if (!reset_n) begin
            response_count_List4 = 0;
            errors         = 0;
        end
        else if (resp_valid === 1'b1) begin

            if ((response_count_List4 >= 5) ||
                (response_count_List4 >= accepted_count)) begin
                $display("FAIL: unexpected or duplicate response");
                errors = errors + 1;
            end
            else if ((resp_unit !== 2'b01) ||
                     (resp_data !== expected_data[response_count_List4])) begin
                $display(
                    "FAIL response %0d: unit=%b data=%h expected=%h",
                    response_count_List4 + 1,
                    resp_unit,
                    resp_data,
                    expected_data[response_count_List4]
                );
                errors = errors + 1;
            end
            else begin
                $display("PASS response %0d: result=%0d",
                         response_count_List4 + 1, resp_data);
            end

            response_count_List4 = response_count_List4 + 1;
        end
    end

    initial begin
        reset_n    = 0;
        req_valid  = 0;
        req_unit   = 0;
        req_opcode = 0;
        req_a      = 0;
        req_b      = 0;
        req_addr   = 0;
        req_cin    = 0;
        req_write  = 0;

        expected_data[0] = 65'd11;
        expected_data[1] = 65'd22;
        expected_data[2] = 65'd33;
        expected_data[3] = 65'd44;
        expected_data[4] = 65'd55;

        repeat (3) @(negedge clk);
        #1;
        reset_n = 1;

        @(negedge clk);

        // First request enters service.
        // Next three fill the FIFO during its wake-up.
        // Fifth must wait, then enter when a dequeue occurs.
        send_add(64'd10, 64'd1);
        send_add(64'd20, 64'd2);
        send_add(64'd30, 64'd3);
        send_add(64'd40, 64'd4);
        send_add(64'd50, 64'd5);

        req_valid = 0;

        // Wait for all five responses.
        wait_cycles = 0;

        while ((response_count_List4 < 5) && (wait_cycles < 1000)) begin
            @(negedge clk);
            #1;
            wait_cycles = wait_cycles + 1;
        end

        if (response_count_List4 < 5) begin
            $display("FAIL: timeout waiting for all responses");
            errors = errors + 1;
        end

        // Keep monitoring briefly for extra responses.
        repeat (20) @(negedge clk);
        #1;

        if (accepted_count != 5) begin
            $display("FAIL: expected 5 accepted requests, got %0d",
                     accepted_count);
            errors = errors + 1;
        end

        if (response_count_List4 != 5) begin
            $display("FAIL: expected 5 responses, got %0d",
                     response_count_List4);
            errors = errors + 1;
        end

        if (stalled_cycles == 0) begin
            $display("FAIL: backpressure was not exercised");
            errors = errors + 1;
        end

        if (simultaneous_count == 0) begin
            $display(
                "FAIL: no simultaneous enqueue/dequeue while full"
            );
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL PROJECT_TOP FIFO INTEGRATION TESTS PASSED");
        else
            $display("TEST FAILED: %0d errors", errors);

        $finish;
    end

    // Also catches a request that never gets accepted.
    initial begin
        #2000000;
        $display("FAIL: global timeout");
        $finish;
    end

endmodule