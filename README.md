# ECE M216A Final Project – Group N

RTL design, verification and optimization of `Project_Top`: 64-bit adder, 8-bit ALU and 16×16 register file behind a shared request interface, depth-3 request FIFO, dispatcher and power controller. Due **Sat Dec 5, 10 pm**.

## Layout

```
labs/lab1_adder/      original Lab 1 adder (reference copy, don't edit)
labs/lab2_alu/        original Lab 2 ALU (reference copy, don't edit)
rtl/include/          project_defs.vh: shared constants, FIFO packing, ALU opcodes
rtl/baseline/         baseline RTL + files.f
rtl/opt/              optimized RTL (copied from baseline at the freeze)
tb/                   system testbench, power workload testbench, ref_model.vh
tb/unit/              unit testbenches for each block
syn/scripts/          dc.tcl, constraints.tcl
syn/reports/          .rpt files for baseline/ and opt/
syn/netlists/         synthesized netlists
sim/logs/             simulation logs (submitted)
docs/                 interfaces.md (frozen interfaces), opt_log.md (results)
```

## Owners

| | Role | Files |
|---|---|---|
| A | Datapath | `fu_adder.v`, `fu_alu.v`, `reg_file.v`, `tb/unit/tb_fu_*.v`, `tb/unit/tb_reg_file.v` |
| B | Control | `req_fifo.v`, `power_ctrl.v`, `dispatcher.v`, `Project_Top.v`, `tb/unit/tb_req_fifo.v`, `tb/unit/tb_power_ctrl.v` |
| C | Verification | `tb/tb_Project_Top.v`, `tb/ref_model.vh` |
| D | Synthesis/power | `syn/scripts/*`, `tb/tb_power_workload.v`, `Makefile`, `docs/opt_log.md` |

## Running

From the repo root (`SIM=iverilog` for quick local checks; default is VCS):

```bash
make units                    # all unit testbenches
make unit UNIT=req_fifo       # one unit testbench
make sim   DESIGN=baseline    # system testbench -> sim/logs/sim_baseline.log
make power DESIGN=baseline    # 300-request workload -> sim/power_baseline.saif
make syn   DESIGN=baseline    # Design Compiler -> syn/reports/baseline/
```

The templates compile as-is and the testbenches report FAIL until the RTL is filled in.

## Git rules

- Work on your own branch (e.g. `ben/dispatcher`); merge into `main` at least daily.
- `main` must always compile and pass the unit TBs and a smoke run of the system TB.
- Pull before you start working. Open a quick PR if you change an interface (`docs/interfaces.md`).
- Optimization experiments go on `opt/*` branches; only winners get merged into `rtl/opt/`.
- At the baseline freeze: `git tag baseline-v1 && git push --tags` (see `rtl/opt/README.md`).

## Fixed instance names in `Project_Top`

`u_fifo`, `u_disp`, `u_pwr`, `u_alu`, `u_adder`, `u_reg`. The system TB and per-block synthesis reports depend on them.
