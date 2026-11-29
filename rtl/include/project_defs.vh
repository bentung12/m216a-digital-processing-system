// =============================================================================
// project_defs.vh - shared constants for ECE M216A final project
// Included by RTL (both baseline and opt) and by every testbench.
// Values marked SPEC come from the project description and must not change.
// =============================================================================
`ifndef PROJECT_DEFS_VH
`define PROJECT_DEFS_VH

// ---- System parameters (SPEC) ----------------------------------------------
`define FIFO_DEPTH    3
`define WAKE_CYCLES   10

// ---- req_unit / resp_unit encoding (SPEC) ----------------------------------
`define UNIT_ALU      2'b00
`define UNIT_ADD      2'b01
`define UNIT_REG      2'b10
// 2'b11 is reserved and will never be generated

// ---- One-hot FU index for wake_req/sleep_req/fu_active/fu_start (SPEC) -----
`define FU_ALU        0
`define FU_ADD        1
`define FU_REG        2

// ---- FIFO payload packing (spec-suggested) ---------------------------------
// {req_unit, req_opcode, req_a, req_b, req_addr, req_cin, req_write}
// 2 + 3 + 64 + 64 + 4 + 1 + 1 = 139 bits
`define REQ_W         139
`define REQ_UNIT      138:137
`define REQ_OPCODE    136:134
`define REQ_A         133:70
`define REQ_B         69:6
`define REQ_ADDR      5:2
`define REQ_CIN       1
`define REQ_WRITE     0

// ---- ALU opcodes: MUST match the Lab 2 encoding exactly --------------------
// TODO(A): replace each 3'bxxx with the Lab 2 opcode and copy the full Lab 2
//          opcode table into docs/interfaces.md. Do NOT invent new codes.
//          While these are x, the testbenches print an error and every ALU
//          check fails, so this cannot be forgotten silently.
`define ALU_OP_ADD    3'bxxx   // A + B          (unsigned)
`define ALU_OP_SUB    3'bxxx   // A - B          (signed 2's complement)
`define ALU_OP_MUL    3'bxxx   // A * B          (unsigned)
`define ALU_OP_AND    3'bxxx   // A & B          (unsigned)
`define ALU_OP_XOR    3'bxxx   // A ^ B          (unsigned)
`define ALU_OP_SUB4   3'bxxx   // 4 * (A - B)    (signed 2's complement)
// The two remaining codes are unused and must produce 16'h0000.

`endif
