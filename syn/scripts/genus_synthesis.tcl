
################################################################################
# CADENCE GENUS: Logic Synthesis Tool
################################################################################

#------------------------------------------------------------------------------
# 1. Technology Libraries
#------------------------------------------------------------------------------

set LIB_PATH /w/apps4/Synopsys/TSMC/CAD_TSMC-16-ADFP-FFC_Muse/Executable_Package/Collaterals/IP/stdcell/N16ADFP_StdCell/NLDM

set LIB_SLOW $LIB_PATH/N16ADFP_StdCellss0p72v125c.lib
set LIB_FAST $LIB_PATH/N16ADFP_StdCellff0p88vm40c.lib

# Genus requires Liberty (.lib) or supported compiled library formats.
# Use the Liberty files corresponding to your DC .db libraries.

set_db init_lib_search_path $LIB_PATH
set_db library [list $LIB_SLOW $LIB_FAST]

#------------------------------------------------------------------------------
# 2. Read RTL and Elaborate
#------------------------------------------------------------------------------

set script_dir [file dirname [file normalize [info script]]]
set rtl_dir    [file normalize "$script_dir/../../rtl/baseline"]

set_db init_hdl_search_path [list $rtl_dir]

# TODO: Set your design name.
set DESIGN_NAME Project_Top

# TODO: Set your verilog file.
read_hdl -language v2001 {dispatcher.v fu_adder.v fu_alu.v power_ctrl.v Project_Top.v reg_file.v req_fifo.v}

elaborate $DESIGN_NAME

current_design $DESIGN_NAME

check_design -unresolved

#------------------------------------------------------------------------------
# 3. Timing Constraints - Combinational Adder
#------------------------------------------------------------------------------

# Target maximum combinational delay (ns)
set TMAX 0.58

# Constrain all input-to-output paths
set_max_delay $TMAX -from [all_inputs] -to [all_outputs]

set_max_area 0

#------------------------------------------------------------------------------
# 4. Synthesis Settings
#------------------------------------------------------------------------------


# High effort synthesis
set_db syn_generic_effort high
set_db syn_map_effort high
set_db syn_opt_effort high

# Flatten hierarchy
set_db auto_ungroup both


# Area optimization
# No explicit maximum area: optimize subject to timing constraints.

set_db dp_analytical_opt extreme
set_db design_power_effort high
set_db opt_leakage_to_dynamic_ratio 0.0

#------------------------------------------------------------------------------
# 5. Logic Synthesis
#------------------------------------------------------------------------------

syn_generic

syn_map

syn_opt

syn_opt -incremental

#------------------------------------------------------------------------------
# 6. Reports
#------------------------------------------------------------------------------

report_timing -max -max_paths 10 > $script_dir/reports/project.setuptiming
report_timing -min -max_paths 10 > $script_dir/reports/project.holdtiming
report_timing -max_paths 20 -nworst 2 > $script_dir/reports/project.timing

report_area > $script_dir/reports/project.area
report_power > $script_dir/reports/project.power
report_gates > $script_dir/reports/project.resources

check_design -unresolved > reports/project.check_design

#------------------------------------------------------------------------------
# 7. Output Files
#------------------------------------------------------------------------------

file mkdir outputs

write_hdl > outputs/${DESIGN_NAME}.vg

write_sdf > outputs/${DESIGN_NAME}.sdf

write_sdc > outputs/${DESIGN_NAME}.sdc

#------------------------------------------------------------------------------
# 8. Finish
#------------------------------------------------------------------------------

puts "============================================================"
puts "GENUS SYNTHESIS COMPLETED"
puts "Design: $DESIGN_NAME"
puts "Max Logic Delay: $TMAX ns"
puts "============================================================"
