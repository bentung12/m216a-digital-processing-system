// =============================================================================
// ref_model.vh - golden reference functions shared by every testbench
// Author : <owner: C>
//
// `include this INSIDE a testbench module (after `include "project_defs.vh"
// at file scope). One definition of "correct" for the whole group: if a unit
// TB and the system TB disagree with the RTL, fix it here once.
// =============================================================================

// TB copy of the register file contents (cleared by reset_reg_model)
reg [15:0] reg_model [0:15];

task reset_reg_model;
    integer k;
    begin
        for (k = 0; k < 16; k = k + 1) reg_model[k] = 16'd0;
    end
endtask

// ---- ALU: 16-bit result, Lab 2 encoding from project_defs.vh -------------
function [15:0] ref_alu;
    input [7:0] a, b;
    input [2:0] op;
    reg   [15:0] diff;
    begin
        diff = {8'd0, a} - {8'd0, b};          // 16-bit 2's complement
        if      (op === `ALU_OP_ADD)  ref_alu = {8'd0, a} + {8'd0, b};
        else if (op === `ALU_OP_SUB)  ref_alu = diff;
        else if (op === `ALU_OP_MUL)  ref_alu = a * b;
        else if (op === `ALU_OP_AND)  ref_alu = {8'd0, a & b};
        else if (op === `ALU_OP_XOR)  ref_alu = {8'd0, a ^ b};
        else if (op === `ALU_OP_SUB4) ref_alu = diff << 2;
        else                          ref_alu = 16'd0;   // unused opcodes
    end
endfunction

// ---- 64-bit adder: {cout, sum} ------------------------------------------
function [64:0] ref_add;
    input [63:0] a, b;
    input        cin;
    begin
        ref_add = {1'b0, a} + {1'b0, b} + {64'd0, cin};
    end
endfunction

// ---- Expected 65-bit response for a request ------------------------------
// Call this in acceptance order: it also applies REG writes to reg_model,
// so a later read of the same address expects the new value.
function [64:0] ref_response;
    input [1:0]  unit;
    input [2:0]  opcode;
    input [63:0] a, b;
    input [3:0]  addr;
    input        cin, write;
    begin
        case (unit)
            `UNIT_ALU: ref_response = {49'd0, ref_alu(a[7:0], b[7:0], opcode)};
            `UNIT_ADD: ref_response = ref_add(a, b, cin);
            `UNIT_REG: begin
                if (write) begin
                    reg_model[addr] = a[15:0];
                    ref_response    = 65'd0;
                end else begin
                    ref_response    = {49'd0, reg_model[addr]};
                end
            end
            default:   ref_response = 65'd0;  // 2'b11 never generated
        endcase
    end
endfunction

// ---- Guard against unfilled opcodes --------------------------------------
task check_alu_opcodes_defined;
    begin
        if (^{`ALU_OP_ADD, `ALU_OP_SUB, `ALU_OP_MUL,
              `ALU_OP_AND, `ALU_OP_XOR, `ALU_OP_SUB4} === 1'bx)
            $display("ERROR: ALU opcodes in rtl/include/project_defs.vh are still 3'bxxx - fill in the Lab 2 encoding");
    end
endtask
