// ======================================================================
// tb_req_fifo.v
// Owner: Person 1
// Unit testbench for req_fifo.
//
// Must cover:
//   - Empty -> full, push blocked when full
//   - Push + pop on the same edge, incl. while full
//   - Pointer wraparound, reset with data inside
// ======================================================================
