# Optimization log

The spec asks for the effect of **each** optimization on area, delay and power. Add a row every time something is merged into `rtl/opt/` (and for experiments that didn't help, they're worth a line on slide 5 too).

Same library, PVT corner, clock period, boundary conditions and power workload as the baseline for every row.

| # | Date | Change (branch) | Block(s) | ΔArea (µm²) | Worst delay (ps) | ΔPower (µW) | Regression passed? | Kept? |
|---|---|---|---|---|---|---|---|---|
| 0 | | Baseline (`baseline-v1`) | all | — | | — | | — |
| 1 | | | | | | | | |

## Low-VDD choices (if used)

| FU | VDD | Delay slowdown s (from lecture curve) | Equivalent logic budget (580 ps / s) | Synthesis period |
|---|---|---|---|---|
| | | | | |

Curve used and assumptions: TODO

Power normalization: dynamic power reported at a tighter synthesis period is rescaled to 600 ps, then scaled by (V / 0.8 V)² for the reduced supply. Leakage is treated separately. Label these as *modeled* estimates, distinct from nominal-library synthesis results.

## Power measurement record (both designs)

| Design | Completed requests | Elapsed cycles | Duration (ns) | Avg total power (µW) | Energy / request (pJ) | SAIF annotation coverage |
|---|---|---|---|---|---|---|
| Baseline | | | | | | |
| Optimized | | | | | | |

Energy per request = average total power × measurement duration / completed requests.
