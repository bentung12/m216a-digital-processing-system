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
