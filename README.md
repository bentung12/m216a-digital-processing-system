# ECE M216A Final Project – Group 9

RTL design, verification and optimization of `Project_Top`: 64-bit adder, 8-bit ALU and 16×16 register file behind a shared request interface, with a depth-3 request FIFO, dispatcher and power controller. Due **Sat Dec 5, 10 pm**.

## Layout

```
labs/lab1_adder/      original Lab 1 adder (reference copy, don't edit)
labs/lab2_alu/        original Lab 2 ALU (reference copy, don't edit)
rtl/baseline/         baseline RTL
rtl/opt/              optimized RTL
tb/                   system testbench, power workload testbench
tb/unit/              unit testbenches
syn/scripts/          Genus synthesis script
syn/reports/          timing/area/power reports for baseline/ and opt/
syn/netlists/         synthesized netlists
sim/logs/             simulation logs (submitted)
```


## Fixed instance names in `Project_Top`

`u_fifo`, `u_disp`, `u_pwr`, `u_alu`, `u_adder`, `u_reg`. The system testbench and per-block synthesis reports depend on them, so keep them identical in both designs.
