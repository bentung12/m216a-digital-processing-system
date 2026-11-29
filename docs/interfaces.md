# Internal interfaces (frozen)

Agree on this file before writing RTL. Any change: tell the group and open a PR so C sees it.

## Instance names in `Project_Top` (do not rename)

| Instance | Module | Owner | Report row |
|---|---|---|---|
| `u_adder` | `fu_adder` (+ Lab 1 adder inside) | A | 64-bit Adder |
| `u_alu` | `fu_alu` (+ Lab 2 ALU inside) | A | 8-bit ALU |
| `u_reg` | `reg_file` | A | REG 16x16 |
| `u_fifo` | `req_fifo` | B | FIFO |
| `u_disp` | `dispatcher` | B | Dispatcher |
| `u_pwr` | `power_ctrl` | B | Power Controller |
| (top-level glue) | `Project_Top` | B | Other Logic |

The system testbench also probes these `Project_Top` wires: `fifo_push`, `fifo_pop`, `fifo_full`, `fu_start`, `fu_active`, `fu_waking`. Keep their names in both designs.

## Common FU protocol (spec)

- `start` is a 1-cycle pulse. Operands/controls are valid at the rising edge that samples `start`, and the FU captures them at that edge.
- `done` is a 1-cycle pulse with the result valid. The dispatcher samples `done` and the result on a rising edge.
- No new `start` until the previous operation is done. No `start` while the FU is SLEEP or WAKING.
- `reset_n` (async, active low) cancels in-flight operations and clears `done`.

## FU latency (fill in; report it for both designs)

Latency = rising edges from the edge that samples `start` to the edge where `done` is sampled high.

| FU | Baseline latency | Opt latency | Notes |
|---|---|---|---|
| Adder | TODO | TODO | |
| ALU | TODO | TODO | |
| REG | TODO | TODO | |

## ALU opcode table (copy from Lab 2; required in verification docs)

Also fill these into `rtl/include/project_defs.vh`.

| Opcode | Operation | Result interpretation |
|---|---|---|
| TODO | A + B | unsigned |
| TODO | A − B | signed 2's complement |
| TODO | A × B | unsigned |
| TODO | A AND B | unsigned |
| TODO | A XOR B | unsigned |
| TODO | 4 × (A − B) | signed 2's complement |
| TODO | unused | 16'h0000 |
| TODO | unused | 16'h0000 |

## FIFO payload (139 bits)

`{req_unit[1:0], req_opcode[2:0], req_a[63:0], req_b[63:0], req_addr[3:0], req_cin, req_write}`. Bit fields are defined in `project_defs.vh` (`REQ_UNIT`, `REQ_A`, ...).

## Dispatcher / power controller timing decisions (B fills in)

- `fifo_pop`: combinational or registered? (`req_ready = reset_n & (!full | pop)` depends on it)
- Cycle on which `wake_req` is issued relative to the pop
- How `fu_active` is sampled before `start` (spec allows starting at edge n+10 or later)
- Cycle on which `resp_valid` is pulsed relative to `done`
- End-to-end latency of one isolated request (accept → `resp_valid`), per FU: TODO
