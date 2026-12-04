`timescale 1ps/1ps

module tb_power_workload;

    // DUT input drivers (reg)
    reg        tb_clk;
    reg        tb_reset_n;
    reg        tb_req_valid;
    reg [1:0]  tb_req_unit;
    reg [2:0]  tb_req_opcode;
    reg [63:0] tb_req_a;
    reg [63:0] tb_req_b;
    reg [3:0]  tb_req_addr;
    reg        tb_req_cin;
    reg        tb_req_write;

    // DUT output monitors (wire)
    wire        tb_req_ready;
    wire        tb_resp_valid;
    wire [64:0] tb_resp_data;
    wire [1:0]  tb_resp_unit;

    // Counters
    integer resp_count;
    integer elapsed_cycles;
    reg     measuring;

    // Instantiation
    Project_Top dut (
        .clk        (tb_clk),
        .reset_n    (tb_reset_n),
        .req_valid  (tb_req_valid),
        .req_ready  (tb_req_ready),
        .req_unit   (tb_req_unit),
        .req_opcode (tb_req_opcode),
        .req_a      (tb_req_a),
        .req_b      (tb_req_b),
        .req_addr   (tb_req_addr),
        .req_cin    (tb_req_cin),
        .req_write  (tb_req_write),
        .resp_valid (tb_resp_valid),
        .resp_data  (tb_resp_data),
        .resp_unit  (tb_resp_unit)
    );

    // 600 ps clock period
    always #300 tb_clk = ~tb_clk;

    // Synchronous response and cycle counter (glitch-safe for gate-level sim)
    always @(posedge tb_clk or negedge tb_reset_n) begin
        if (!tb_reset_n) begin
            resp_count     <= 0;
            elapsed_cycles <= 0;
        end else if (measuring) begin
            elapsed_cycles <= elapsed_cycles + 1;
            if (tb_resp_valid) begin
                resp_count <= resp_count + 1;
            end
        end
    end

    task send_request(
        input [1:0]  unit,
        input [2:0]  opcode,
        input [63:0] a, b,
        input [3:0]  addr,
        input        cin, write
    );
        begin
            @(negedge tb_clk);
            tb_req_valid  <= 1'b1;
            tb_req_unit   <= unit;
            tb_req_opcode <= opcode;
            tb_req_a      <= a;
            tb_req_b      <= b;
            tb_req_addr   <= addr;
            tb_req_cin    <= cin;
            tb_req_write  <= write;

            //wait one cycle after writing new values so req_ready has a chance to drop
            //moving to negedge fixes the race condition
            @(negedge tb_clk);
	    //negedge is too early, doesn't leave enough time to propagate
	    #299;

            // Hold valid and all fields stable until accepted
            while (!tb_req_ready) begin
                @(negedge tb_clk);
		#299;
            end
        end
    endtask

    task run_workload;
        integer i;
        reg [31:0] seed;
        reg [1:0]  unit;
        reg [2:0]  alu_op;
        reg        reg_wr;
        begin
            seed   = 32'h1234_5678; // Fixed deterministic seed
            alu_op = 3'd0;
            reg_wr = 1'b1;

            for (i = 0; i < 300; i = i + 1) begin
                unit = i % 3; // 00=ALU, 01=ADD, 10=REG (100 requests each)

                send_request(
                    unit,
                    alu_op,
                    {$random(seed), $random(seed)}, // 64-bit req_a
                    {$random(seed), $random(seed)}, // 64-bit req_b
                    $random(seed) & 4'hF,           // 4-bit req_addr
                    $random(seed) & 1'b1,           // 1-bit req_cin
                    reg_wr                          // 1-bit req_write
                );

                if (unit == 2'b00) alu_op = alu_op + 3'd1; // Cycles 0..7
                if (unit == 2'b10) reg_wr = ~reg_wr;       // Alternates write/read
            end

            @(negedge tb_clk);
            tb_req_valid <= 1'b0;

            // Wait until all 300 responses complete
            wait (resp_count == 300);
            @(posedge tb_clk);
        end
    endtask

    //set up SDF so modelsim can detect it
    initial begin 
	$sdf_annotate("../syn/netlists/baseline/Project_Top.sdf", dut, , , "MAXIMUM");
    end
	

    initial begin
        // 0. Initialize inputs cleanly
        tb_clk        = 1'b0;
        tb_reset_n    = 1'b0;
        tb_req_valid  = 1'b0;
        tb_req_unit   = 2'b00;
        tb_req_opcode = 3'b000;
        tb_req_a      = 64'd0;
        tb_req_b      = 64'd0;
        tb_req_addr   = 4'd0;
        tb_req_cin    = 1'b0;
        tb_req_write  = 1'b0;
        measuring     = 1'b0;

        // 1. Apply and release reset (excluded from measurement window)
        #2000;
        @(negedge tb_clk);
        tb_reset_n = 1'b1;
        @(posedge tb_clk);

        // 2. Start VCD dump and cycle/response measurement
        $dumpfile("../syn/netlists/baseline/workload.vcd");
        $dumpvars(0, tb_power_workload.dut);
        measuring = 1'b1;

        // 3. Run deterministic 300-request workload
        run_workload();

        // 4. Stop recording and print workload metrics
        measuring = 1'b0;
        $dumpoff;
        $display("========================================");
        $display("Completed Requests : %0d", resp_count);
        $display("Elapsed Cycles     : %0d", elapsed_cycles);
        $display("Measurement Time   : %0d ps", elapsed_cycles * 600);
        $display("========================================");
        $finish;
    end

endmodule
