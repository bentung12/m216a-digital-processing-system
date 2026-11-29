# =============================================================================
# constraints.tcl - timing constraints (sourced by dc.tcl)
# Author : <owner: D>
#
# SPEC: clock period 600 ps, clock uncertainty 20 ps -> 580 ps logic budget.
# Check the library's time unit (usually ns) before trusting these numbers.
#
# Boundary conditions (input drive, output load, I/O delays, exceptions) must
# follow the course lab conventions and be IDENTICAL for baseline and opt.
# State the actual values in the report.
# =============================================================================
set CLK_PERIOD 0.600    ;# ns
set CLK_UNC    0.020    ;# ns, keep 20 ps at every VDD

# Low-VDD exploration (spec): if a reduced VDD slows logic by factor s
# (from the lecture delay-vs-VDD curve), the equivalent 0.8 V target is
#   logic budget = 580 ps / s,  synthesis period = 580 ps / s + 20 ps
# e.g. s = 1.25 -> 464 ps budget -> 484 ps period.
proc equiv_period {slowdown} {
    return [expr {0.580 / $slowdown + 0.020}]
}
# TODO(D/A): to apply a reduced VDD to one FU only, that FU needs its own
#            tighter constraint (e.g. compile it separately at
#            [equiv_period s] and keep it dont_touch at the top level).
#            Document the curve, the chosen VDD and s per FU.

create_clock -name clk -period $CLK_PERIOD [get_ports clk]
set_clock_uncertainty $CLK_UNC [get_clocks clk]

set IN_PORTS [remove_from_collection [all_inputs] [get_ports {clk}]]

# TODO(D): replace every <...> with the values from the course labs.
# set_driving_cell -lib_cell <cell> [all_inputs]
# set_load         <load>           [all_outputs]
# set_input_delay  <delay> -clock clk $IN_PORTS
# set_output_delay <delay> -clock clk [all_outputs]

# reset_n is asynchronous. TODO(D): handle it the way the labs did (e.g.
# set_ideal_network / set_false_path from reset_n) and justify it in the
# report - the spec forbids unjustified false paths.
