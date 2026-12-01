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

    // Send one request.
    // Hold valid and request fields until acceptance.
    task send_request;
        input [1:0]  unit;
        input [2:0]  opcode;
        input [63:0] a;
        input [63:0] b;
        input [3:0]  addr;
        input        cin;
        input        wr;

        begin
            @(negedge clk);
            req_valid  = 1;
            req_unit   = unit;
            req_opcode = opcode;
            req_a      = a;
            req_b      = b;
            req_addr   = addr;
            req_cin    = cin;
            req_write  = wr;

            // Acceptance occurs on a rising edge.
            @(posedge clk);
            while (req_ready !== 1'b1)
                @(posedge clk);

            @(negedge clk);
            req_valid = 0;
        end
    endtask

    // Wait for a response and compare with expected values.
    task check_response;
        input [1:0]  expected_unit;
        input [64:0] expected_data;

        integer cycles;

        begin
            cycles = 0;

            // Sample after sequential outputs have updated.
            @(negedge clk);
            while ((resp_valid !== 1'b1) && (cycles < 100)) begin
                cycles = cycles + 1;
                @(negedge clk);
            end

            if (resp_valid !== 1'b1) begin
                $display("FAIL: response timeout");
                errors = errors + 1;
            end
            else if ((resp_unit !== expected_unit) ||
                     (resp_data !== expected_data)) begin
                $display(
                    "FAIL: unit=%b data=%h; expected unit=%b data=%h",
                    resp_unit, resp_data,
                    expected_unit, expected_data
                );
                errors = errors + 1;
            end
            else begin
                $display("PASS: unit=%b data=%h",
                         resp_unit, resp_data);
            end
        end
    endtask

    initial begin
        errors     = 0;
        reset_n    = 0;
        req_valid  = 0;
        req_unit   = 0;
        req_opcode = 0;
        req_a      = 0;
        req_b      = 0;
        req_addr   = 0;
        req_cin    = 0;
        req_write  = 0;

        repeat (3) @(negedge clk);

        if ((req_ready !== 1'b0) ||
            (resp_valid !== 1'b0)) begin
            $display("FAIL: ready/valid must be zero during reset");
            errors = errors + 1;
        end

        reset_n = 1;



//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// ALU Test

	// ALU Boundary Cases   A = B = 255, 255 * 255 = 16'hFE01
	send_request(2'b00, 3'b010, 3'd255, 3'd255, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'hFF01});

	// ALU Boundary Cases   A = B = 255, 255 + 255 = 16'h01FE
	send_request(2'b00, 3'b000, 3'd255, 3'd255, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'h01FE});

	// ALU Boundary Cases   A = 0, B = 255, 0 - 255 = 16'hFF01
	send_request(2'b00, 3'b001, 3'd000, 3'd255, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'hFF01});

	// ALU Boundary Cases   A = 0, B = 255, 4 x (0 - 255) = 16'hFC04
	send_request(2'b00, 3'b110, 3'd000, 3'd255, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'hFC04});

	// ALU Boundary Cases   A = 255, B = 0, 4 x (255 - 0) = 16'h03FC
	send_request(2'b00, 3'b110, 3'd255, 3'd000, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'h03FC});

	// ALU Unsed Opcodes    A = 123, B = 123, opcode = 101, output = 0
	send_request(2'b00, 3'b101, 3'd123, 3'd123, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'h0000});

	// ALU Unsed Opcodes    A = 100, B = 100, opcode = 111, output = 0
	send_request(2'b00, 3'b111, 3'd100, 3'd100, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'h0000});

	// ALU Bitwise AND    A = 8'b10101010, B = 8'b11001100, output = 8'b10001000
	send_request(2'b00, 3'b011, 64'hAA, 64'hCC, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'h0088});

	// ALU Bitwise XOR    A = 8'b10101010, B = 8'b11001100, output = 8'b01100110
	send_request(2'b00, 3'b100, 64'hAA, 64'hCC, 4'b0, 1'b0, 1'b0)
	check_response(2'b00, {49'b0, 16'h0066});

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Adder Test

	// Adder Carry Propagation 00000000_FFFFFFFF + 1 = 00000001_00000000
	send_request(2'b01, 3'b000, 64'h00000000FFFFFFFF, 64'h0000000000000001, 4'b0, 1'b0, 1'b0)
	check_response(2'b01, {1'b0, 64'h0000000100000000});

	// Adder Carry-in contribution    10 + 20 + Cin(1) = 31
	send_request(2'b01, 3'b000, 64'd10, 64'd20, 4'b0, 1'b1, 1'b0);
	check_response(2'b01, {1'b0, 64'd31});

	// Adder Carry-out from A + B,  FFFFFFFFFFFFFFFF + 1:  Cout = 1, Sum = 0
	send_request(2'b01, 3'b000, 64'hFFFFFFFFFFFFFFFF, 64'd1, 4'b0, 1'b0, 1'b0);
	check_response(2'b01, {1'b1, 64'h0000000000000000});

	// Adder Carry-in propagating through all 64 bits, FFFFFFFFFFFFFFFF + 0 + Cin(1): Cout = 1, Sum = 0
	send_request(2'b01, 3'b000, 64'hFFFFFFFFFFFFFFFF, 64'd0, 4'b0, 1'b1, 1'b0);
	check_response(2'b01, {1'b1, 64'h0000000000000000});

	// Adder Carry-out with a nonzero sum, Maximum + maximum + 1:   Cout = 1, Sum = FFFFFFFFFFFFFFFF
	send_request(2'b01, 3'b000, 64'hFFFFFFFFFFFFFFFF, 64'hFFFFFFFFFFFFFFFF, 4'b0, 1'b1, 1'b0);
	check_response(2'b01, {1'b1, 64'hFFFFFFFFFFFFFFFF});

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// REG test

	// 1. Write 16'h1234 to register 5.
	// req_unit = 10 selects REG; req_write = 1.
	send_request(2'b10, 3'b000, 64'h1234, 64'd0, 4'd5, 1'b0, 1'b1);
	check_response(2'b10, 65'd0);

	// 2. Read register 5.
	// req_write = 0 selects a read.
	send_request(2'b10, 3'b000, 64'd0, 64'd0, 4'd5, 1'b0, 1'b0);
	check_response(2'b10, {49'b0, 16'h1234});

	// 3. Overwrite register 5 with 16'hABCD.
	send_request(2'b10, 3'b000, 64'hABCD, 64'd0, 4'd5, 1'b0, 1'b1);
	check_response(2'b10, 65'd0);

	// Verify the old value was replaced.
	send_request(2'b10, 3'b000, 64'd0, 64'd0, 4'd5, 1'b0, 1'b0);
	check_response(2'b10, {49'b0, 16'hABCD});

	// 4. Leave the system idle for 20 clock cycles.
	// A correctly implemented controller returns REG to SLEEP.
	repeat (20) @(negedge clk);

	// Read again after the sleep interval.
	// The dispatcher automatically wakes REG before executing.
	send_request(2'b10, 3'b000, 64'd0, 64'd0, 4'd5, 1'b0, 1'b0);
	check_response(2'b10, {49'b0, 16'hABCD});       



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