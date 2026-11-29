# ECE M216A Final Project – Group N

RTL design, verification and optimization of `Project_Top`: 64-bit adder, 8-bit ALU and 16×16 register file behind a shared request interface, with a depth-3 request FIFO, dispatcher and power controller. Due **Sat Dec 5, 10 pm**.

## Layout

```
labs/lab1_adder/      original Lab 1 adder (reference copy, don't edit)
labs/lab2_alu/        original Lab 2 ALU (reference copy, don't edit)
rtl/baseline/         baseline RTL
rtl/opt/              optimized RTL (copied from baseline at the freeze)
tb/                   system testbench, power workload testbench
tb/unit/              unit testbenches
syn/scripts/          Genus synthesis script
syn/reports/          timing/area/power reports for baseline/ and opt/
syn/netlists/         synthesized netlists
sim/logs/             simulation logs (submitted)
```

## Who does what

| Person | Role | Files | Report slides |
|---|---|---|---|
| 1 | Datapath + FIFO | `rtl/*/fu_adder.v`, `fu_alu.v`, `reg_file.v`, `req_fifo.v`; `tb/unit/tb_fu_adder.v`, `tb_fu_alu.v`, `tb_reg_file.v`, `tb_req_fifo.v` | 5, 6 (FU parts) |
| 2 | Control | `rtl/*/power_ctrl.v`, `dispatcher.v`, `Project_Top.v`; `tb/unit/tb_power_ctrl.v` | 3 |
| 3 | Verification | `tb/tb_Project_Top.v`; regression runs and logs for both designs | 2, 4 |
| 4 | Synthesis/power | `syn/scripts/genus_synthesis.tcl`; `tb/tb_power_workload.v`; area/timing/power tables | 1, 6, 7 |

Optimization (Wed–Thu): Person 1 on adder/ALU architecture and low-VDD per FU; Person 2 on clock gating and holding idle FU inputs; Person 3 reruns the full regression on every change; Person 4 on incremental synthesis, gate sizing and logging each change's effect.

## Schedule

| Date | Milestone |
|---|---|
| Sat–Sun 11/28–29 | Blocks, unit testbenches, system testbench skeleton |
| Mon 11/30 | First full-system simulation |
| **Tue 12/1** | **Baseline frozen** (`git tag baseline-v1`) |
| Wed–Thu 12/2–3 | Optimize + regress |
| **Fri 12/4** | **Optimized design frozen** |
| Sat 12/5 | Slides, submit by 10 pm |

## Git rules

- Work on your own branch (e.g. `ben/fifo`); merge into `main` at least daily.
- `main` must always compile and pass the unit testbenches.
- Pull before you start working. Open a quick PR if you change a module's ports.
- Optimization experiments go on `opt/*` branches; only winners get merged into `rtl/opt/`.

## Fixed instance names in `Project_Top`

`u_fifo`, `u_disp`, `u_pwr`, `u_alu`, `u_adder`, `u_reg`. The system testbench and per-block synthesis reports depend on them, so keep them identical in both designs.
