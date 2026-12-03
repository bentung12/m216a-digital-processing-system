# 1. Load the exact .lib file used during synthesis (typical corner matching your SDF)
set_db init_lib_search_path {/w/apps4/Synopsys/TSMC/CAD_TSMC-16-ADFP-FFC_Muse/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/NLDM}
set_db library {N16ADFP_StdCellss0p72v125c.lib}

set VAR baseline

set script_dir [file dirname [file normalize [info script]]]
set out_dir    [file normalize "$script_dir/.."]
set rtl_dir    [file normalize "$script_dir/../../rtl/$VAR"]
set reps_dir    [file normalize "$out_dir/reports/$VAR"]
set nets_dir    [file normalize "$out_dir/netlists/$VAR"]

# 2. Read the synthesized gate-level netlist and elaborate
read_hdl -netlist $nets_dir/Project_Top.v
elaborate Project_Top

# 3. Apply the 600 ps clock constraint (or use: read_sdc outputs/Project_Top.sdc)
read_sdc $nets_dir/Project_Top.sdc

# 4. Read VCD switching activity for the DUT scope

redirect -tee $reps_dir/vcd.annotations {
	read_vcd -static -vcd_scope tb_power_workload/dut $nets_dir/workload.vcd
}

# 5. Generate total and per-block hierarchical power reports

report_power > $reps_dir/sim_power_summary.rpt
report_power -levels 1 > $reps_dir/sim_power_hier.rpt
