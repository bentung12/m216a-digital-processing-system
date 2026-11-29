// ======================================================================
// tb_power_workload.v
// Owner: Person 4
// Fixed workload for power measurement (same for baseline and opt).
//
// Must cover:
//   - 300 requests, 100 per FU; ALU opcodes cycle 0-7; REG alternates write/read
//   - Fixed, documented random seed for operands/addresses
//   - Hold valid + fields stable under backpressure; run until all responses complete
//   - Dump activity only after reset (exclude reset from the measurement)
//   - Print completed requests and elapsed cycles
// ======================================================================
