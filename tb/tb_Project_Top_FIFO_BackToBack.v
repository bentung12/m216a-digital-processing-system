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
    integer cycle_count;
    integer accepted_count;
    integer response_count;
    integer last_accept_cycle;
    integer back_to_back_count;
    integer wait_cycles;

    reg [64:0] expected_data [0:2];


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

    // Clock period = 600 ps.
    initial clk = 0;
    always #300 clk = ~clk;

  task send_add_no_gap;
        input [63:0] a;
        input [63:0] b;

        begin
            req_valid  = 1'b1;
            req_unit   = 2'b01;
            req_opcode = 3'b000;
            req_a      = a;
            req_b      = b;
            req_addr   = 4'd0;
            req_cin    = 1'b0;
            req_write  = 1'b0;

            // Keep inputs unchanged until accepted.
            @(posedge clk);
            while (req_ready !== 1'b1)
                @(posedge clk);

            // Next request may be applied at this falling edge.
            @(negedge clk);
        end
    endtask

    // Track request acceptance at rising edges.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            cycle_count        = 0;
            accepted_count     = 0;
            last_accept_cycle  = -1;
            back_to_back_count = 0;
        end
        else begin
            cycle_count = cycle_count + 1;

            if (req_valid && req_ready) begin
                accepted_count = accepted_count + 1;

                $display(
                    "Accepted request %0d at cycle %0d: A=%0d B=%0d",
                    accepted_count, cycle_count, req_a, req_b
                );

                if ((last_accept_cycle >= 0) &&
                    (cycle_count == last_accept_cycle + 1))
                    back_to_back_count =
                        back_to_back_count + 1;

                last_accept_cycle = cycle_count;
            end
        end
    end

    // Check every response after registered outputs settle.
    always @(negedge clk or negedge reset_n) begin
        if (!reset_n) begin
            response_count = 0;
            errors         = 0;
        end
        else if (resp_valid === 1'b1) begin

            if ((response_count >= 3) ||
                (response_count >= accepted_count)) begin

                $display("FAIL: unexpected or duplicate response");
                errors = errors + 1;
            end
            else if ((resp_unit !== 2'b01) ||
                     (resp_data !== expected_data[response_count])) begin

                $display(
                    "FAIL response %0d: unit=%b data=%h expected=%h",
                    response_count + 1,
                    resp_unit,
                    resp_data,
                    expected_data[response_count]
                );

                errors = errors + 1;
            end
            else begin
                $display(
                    "PASS response %0d: result=%0d",
                    response_count + 1, resp_data
                );
            end

            response_count = response_count + 1;
        end
    end

    initial begin
        reset_n    = 1'b0;
        req_valid  = 1'b0;
        req_unit   = 0;
        req_opcode = 0;
        req_a      = 0;
        req_b      = 0;
        req_addr   = 0;
        req_cin    = 0;
        req_write  = 0;

        // Expected responses, in request order.
        expected_data[0] = 65'd30;
        expected_data[1] = 65'd70;
        expected_data[2] = 65'd110;

        // Hold reset, then release away from a rising edge.
        repeat (3) @(negedge clk);
        #1;
        reset_n = 1'b1;

        @(negedge clk);

        // Three consecutive requests.
        // Response monitoring runs independently.
        send_add_no_gap(64'd10, 64'd20);
        send_add_no_gap(64'd30, 64'd40);
        send_add_no_gap(64'd50, 64'd60);

        req_valid = 1'b0;

        // Check acceptance counters after monitor updates.
        #1;

        if (accepted_count != 3) begin
            $display("FAIL: expected 3 accepted requests, got %0d",
                     accepted_count);
            errors = errors + 1;
        end

        if (back_to_back_count != 2) begin
            $display(
                "FAIL: expected 2 back-to-back pairs, got %0d",
                back_to_back_count
            );
            errors = errors + 1;
        end
        else begin
            $display("PASS: all 3 requests accepted consecutively");
        end

        // Wait for all responses with a bounded timeout.
        wait_cycles = 0;

        while ((response_count < 3) && (wait_cycles < 300)) begin
            @(negedge clk);
            #1;
            wait_cycles = wait_cycles + 1;
        end

        if (response_count < 3) begin
            $display("FAIL: timeout; received only %0d responses",
                     response_count);
            errors = errors + 1;
        end

        // Continue monitoring briefly for duplicate responses.
        repeat (20) @(negedge clk);
        #1;

        if (response_count != 3) begin
            $display("FAIL: expected exactly 3 responses, got %0d",
                     response_count);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL EXAMPLE TESTS PASSED");
        else
            $display("FAILED: %0d errors", errors);

        $finish;
    end

    // Global timeout also catches a stalled request handshake.
    initial begin
        #1000000;
        $display("FAIL: global simulation timeout");
        $finish;
    end

endmodule