# =============================================================================
# dc.tcl - Design Compiler flow for Project_Top (baseline and opt)
# Author : <owner: D>
#
# Run from the repo root:
#   make syn DESIGN=baseline        (or DESIGN=opt)
#   dc_shell -f syn/scripts/dc.tcl -x "set DESIGN baseline"
#
# Spec reminders:
#   - identical library, PVT corner, input drive, output load, I/O delays and
#     timing exceptions for both designs (only documented low-VDD targets differ)
#   - check every constrained path, incl. paths crossing block boundaries;
#     no unjustified false/multicycle paths
#   - keep hierarchy so area/power can be reported per block
#   - power from simulation activity (SAIF), normalized to the 600 ps period
# =============================================================================
if {![info exists DESIGN]} { set DESIGN baseline }
set RPT     syn/reports/$DESIGN
set NETLIST syn/netlists/Project_Top_$DESIGN.v
file mkdir $RPT

# -----------------------------------------------------------------------------
# Library setup
# TODO(D): copy these EXACTLY from the course lab scripts (library .db, PVT
#          corner, search paths). Must be the same for baseline and opt.
# -----------------------------------------------------------------------------
# set search_path    [list . <lib_dir>]
# set target_library [list <std_cell_lib>.db]
# set link_library   [concat * $target_library]
set search_path [concat $search_path rtl/include]

# -----------------------------------------------------------------------------
# Read RTL from the same file list the simulations use
# -----------------------------------------------------------------------------
proc read_filelist {f} {
    set files {}
    set fh [open $f r]
    while {[gets $fh line] >= 0} {
        set line [string trim $line]
        if {$line eq "" || [string match "//*" $line] || [string match "+*" $line]} { continue }
        lappend files $line
    }
    close $fh
    return $files
}

set RTL_FILES [read_filelist rtl/$DESIGN/files.f]
analyze -format verilog $RTL_FILES
elaborate Project_Top
current_design Project_Top
link
uniquify

# -----------------------------------------------------------------------------
# Constraints
# -----------------------------------------------------------------------------
source syn/scripts/constraints.tcl

# Keep the block boundaries for per-block reporting
set BLOCKS [get_cells {u_fifo u_disp u_pwr u_alu u_adder u_reg}]
set_ungroup $BLOCKS false

# -----------------------------------------------------------------------------
# Compile
# TODO(D): use the compile command from the labs for the baseline.
#          For opt, add incremental compile / sizing steps and record each
#          step's effect in docs/opt_log.md.
# -----------------------------------------------------------------------------
compile_ultra -no_autoungroup
# if {$DESIGN eq "opt"} {
#     compile_ultra -incremental -no_autoungroup
# }

# -----------------------------------------------------------------------------
# Reports (timing/area)
# -----------------------------------------------------------------------------
check_design                         > $RPT/check_design.rpt
report_constraint -all_violators     > $RPT/violators.rpt
report_timing -max_paths 10 -nets    > $RPT/timing.rpt
report_area -hierarchy               > $RPT/area.rpt
report_qor                           > $RPT/qor.rpt
# per-block worst delay for the report table
foreach blk {u_fifo u_disp u_pwr u_alu u_adder u_reg} {
    report_timing -through [get_pins $blk/*] -max_paths 1 > $RPT/timing_$blk.rpt
}

# -----------------------------------------------------------------------------
# Power from simulation activity
#   make power DESIGN=$DESIGN  ->  sim/power_$DESIGN.saif
# TODO(D): if the lab uses a different instance path / SAIF flow, update here.
# -----------------------------------------------------------------------------
if {[file exists sim/power_$DESIGN.saif]} {
    read_saif -input sim/power_$DESIGN.saif -instance_name tb_power_workload/dut
    report_saif -hier -missing       > $RPT/saif_coverage.rpt
    report_power -hierarchy          > $RPT/power.rpt
    report_power                     > $RPT/power_total.rpt
} else {
    echo "WARNING: sim/power_$DESIGN.saif not found - run 'make power DESIGN=$DESIGN' first"
}
# NOTE: report_power uses the clock period in constraints.tcl. If a tighter
# equivalent period was used for low-VDD exploration, rescale dynamic power to
# the real 600 ps period (P_600 = P_syn x T_syn / 600 ps) and apply V^2 scaling
# separately; keep leakage separate. Record the math in docs/opt_log.md.

# -----------------------------------------------------------------------------
# Netlist
# -----------------------------------------------------------------------------
change_names -rules verilog -hierarchy
write -format verilog -hierarchy -output $NETLIST

exit
