# Lab 2 ALU (original, unmodified)

Drop the Lab 2 8-bit ALU files here exactly as submitted for Lab 2, as a reference copy.

To use it in the project:
1. Copy the ALU RTL into `rtl/baseline/` (keep its own file name).
2. Add that file to `rtl/baseline/files.f`.
3. Instantiate it inside `rtl/baseline/fu_alu.v`, which adds the start/done handshake.
4. Copy the Lab 2 opcode encoding into `rtl/include/project_defs.vh` (`ALU_OP_*`) and the opcode table into `docs/interfaces.md`. The spec requires the exact Lab 2 encoding, including unused codes.

Don't edit the files in this folder. Make changes to the copy in `rtl/`.
