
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
#set_db library [list $LIB_SLOW $LIB_FAST]
set_db library $LIB_SLOW

#------------------------------------------------------------------------------
# 2. Read RTL and Elaborate
#------------------------------------------------------------------------------

set VAR opt

set script_dir [file dirname [file normalize [info script]]]
set out_dir    [file normalize "$script_dir/.."]
set rtl_dir    [file normalize "$script_dir/../../rtl/$VAR"]

set_db init_hdl_search_path [list $rtl_dir]
set_db lp_insert_clock_gating true

# TODO: Set your design name.
set DESIGN_NAME Project_Top

# TODO: Set your verilog file.
read_hdl -language v2001 {dispatcher.v fu_adder.v fu_alu.v power_ctrl.v Project_Top.v reg_file.v req_fifo.v}

elaborate $DESIGN_NAME

current_design $DESIGN_NAME

check_design -unresolved

#------------------------------------------------------------------------------
# 3. Timing Constraints - 
#------------------------------------------------------------------------------

create_clock -name clk -period 0.6 [get_ports clk] 
set_clock_uncertainty 0.02 [get_clocks clk] 

set_input_delay 0.05 -clock clk [remove_from_collection [all_inputs] [get_ports clk]]
set_input_delay -min 0.03 -clock clk [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay 0.05 -clock clk [all_outputs]
set_output_delay -min 0.03 -clock clk [all_outputs]

# Per-module path budget multipliers (fraction of nominal clock period)
array set path_percentage {
    fu_alu      0.55
    fu_adder    0.45
    power_ctrl  1
    dispatcher  1
    reg_file    0.2
    req_fifo    1
}

# Modules that have output registers but NO input registers
set no_in_reg_mods {fu_adder}

# Sort from loosest (largest) to tightest (smallest) multiplier
set sorted_mods [list]
foreach {mod pct} [array get path_percentage] {
    lappend sorted_mods [list $pct $mod]
}
set sorted_mods [lsort -real -decreasing -index 0 $sorted_mods]

set clk_obj [lindex [get_db clocks] 0]
set clk_period [get_db $clk_obj .period]
puts "DB Clock Period(ps): $clk_period"

# Collect all clock nets in the design so clock pins can be filtered out automatically
set clk_nets [get_db [get_db clocks .sources] .net]

foreach entry $sorted_mods {
    set pct [lindex $entry 0]
    set mod [lindex $entry 1]

    # Preserve hierarchy and prevent logic from being pushed across boundaries
    set_db -quiet [get_db modules ${mod}*] .ungroup_ok false
    set_db -quiet [get_db modules ${mod}*] .boundary_opto false

    # Match both unparameterized ($mod) and parameterized (${mod}_*) module names
    set insts [get_db hinsts -if ".module.name == $mod || .module.name == ${mod}_*"]

    if {[llength $insts] > 0} {
        set max_dly [expr {($clk_period * $pct) / 1000.0}]

        foreach inst $insts {
            set seq_insts [get_db $inst .insts -if {.is_sequential == true}]
            set out_hpins [get_db $inst .hpins -if {.direction == out}]

            # Filter out input hpins connected to any clock net
            set in_hpins [list]
            foreach hp [get_db $inst .hpins -if {.direction == in}] {
                set hp_net [get_db $hp .net]
                if {[lsearch -exact $clk_nets $hp_net] == -1} {
                    lappend in_hpins $hp
                }
            }

            if {[lsearch -exact $no_in_reg_mods $mod] != -1 && [llength $seq_insts] > 0} {
                # 1. Input-unregistered module (e.g., fu_adder): constrain data input pins -> internal output regs
                set_max_delay $max_dly -through $in_hpins -to $seq_insts
                puts [format "INFO: %-15s (%s) | Factor: %4.2f | In-to-Reg max_delay: %s" \
                    $mod [get_db $inst .base_name] $pct $max_dly]

            } elseif {[llength $seq_insts] > 0} {
                # 2. Standard sequential module: constrain internal reg -> internal reg
                set_max_delay $max_dly -from $seq_insts -to $seq_insts
                puts [format "INFO: %-15s (%s) | Factor: %4.2f | Reg-to-Reg max_delay: %s" \
                    $mod [get_db $inst .base_name] $pct $max_dly]

            } else {
                # 3. Purely combinational module: constrain data input pins -> output pins
                set_max_delay $max_dly -from $in_hpins -to $out_hpins
                puts [format "INFO: %-15s (%s) | Factor: %4.2f | Comb In-to-Out max_delay: %s" \
                    $mod [get_db $inst .base_name] $pct $max_dly]
            }
        }
    } else {
        puts "WARNING: No instances found for module $mod (check module name)."
    }
}
#------------------------------------------------------------------------------
# 4. Synthesis Settings
#------------------------------------------------------------------------------

#Clock gating defines
# Minimum number of flip-flops sharing an enable required to insert an ICG cell (default is 3)
set_db [get_db designs *] .lp_clock_gating_min_flops 3

# Share a single ICG cell across separate register banks that use the exact same enable signal
set_db [get_db designs *] .lp_clock_gating_extract_common_enable true

#Drive and load cells
set unit_inv [lindex [get_db lib_cells *INVD1*] 0]
set inv_name [get_db $unit_inv .base_name]
set inv_in   [get_db $unit_inv .lib_pins -if {.direction == in}]
set inv_out  [get_db $unit_inv .lib_pins -if {.direction == out}]

set unit_cap [get_db $inv_in .capacitance]
set load_16x [expr {16.0 * $unit_cap}]
set_load $load_16x [all_outputs]
set drive_inputs [remove_from_collection [all_inputs] [get_ports clk]]
set_driving_cell -lib_cell $inv_name -pin [get_db $inv_out .base_name] $drive_inputs

# High effort synthesis
set_db syn_generic_effort high
set_db syn_map_effort high
set_db syn_opt_effort high

# dont Flatten hierarchy
set_db auto_ungroup none

#required so I can use flipflops that reset ot active high, which are needed by the alu
set_db lbr_seq_in_out_phase_opto true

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

file mkdir $out_dir/reports/$VAR
file mkdir $out_dir/netlists/$VAR

set reps_dir    [file normalize "$out_dir/reports/$VAR"]
set nets_dir    [file normalize "$out_dir/netlists/$VAR"]

#report_timing -max -max_paths 10 > $reps_dir/project.setuptiming
#report_timing -min -max_paths 10 > $reps_dir/project.holdtiming
report_timing -max_paths 1000 -nworst 2 > $reps_dir/project.timing_late

set target_modules {dispatcher fu_adder fu_alu power_ctrl reg_file req_fifo}
set target_modules {dispatcher fu_adder fu_alu power_ctrl reg_file req_fifo}

# Modules that have output registers but NO input registers
set no_in_reg_mods {fu_adder}

# Collect all clock nets in the design so clock pins can be filtered out
set clk_nets [get_db [get_db clocks .sources] .net]

foreach mod $target_modules {
    # Find all hierarchical instances of this module
    set insts [get_db hinsts -if ".module.name == $mod || .module.name == ${mod}_*"]

    if {[llength $insts] > 0} {
        foreach inst $insts {
            set inst_name [get_db $inst .base_name]
            set seq_insts [get_db $inst .insts -if {.is_sequential == true}]
            set out_hpins [get_db $inst .hpins -if {.direction == out}]

            # Filter out input hpins connected to any clock net (or named clk*/clock*)
            set in_hpins [list]
            foreach hp [get_db $inst .hpins -if {.direction == in}] {
                set hp_net [get_db $hp .net]
                if {[lsearch -exact $clk_nets $hp_net] == -1 && ![regexp -nocase {^(clk|clock)} [get_db $hp .base_name]]} {
                    lappend in_hpins $hp
                }
            }

            set rep_file "$reps_dir/${mod}_${inst_name}.timing"

            if {[lsearch -exact $no_in_reg_mods $mod] != -1 && [llength $seq_insts] > 0} {
                # 1. Input-unregistered module (e.g., fu_adder): report data input pins -> internal output regs
                report_timing -through $in_hpins -to $seq_insts -hpins -max_paths 5 > $rep_file
                puts "INFO: Reported In-to-Reg paths for $mod ($inst_name) -> $rep_file"

            } elseif {[llength $seq_insts] > 0} {
                # 2. Standard sequential module: report internal reg -> internal reg
                report_timing -from $seq_insts -to $seq_insts -hpins -max_paths 5 > $rep_file
                puts "INFO: Reported Reg-to-Reg paths for $mod ($inst_name) -> $rep_file"

            } elseif {[llength $in_hpins] > 0 && [llength $out_hpins] > 0} {
                # 3. Purely combinational module: report data input pins -> output pins
                report_timing -from $in_hpins -to $out_hpins -hpins -max_paths 5 > $rep_file
                puts "INFO: Reported Comb In-to-Out paths for $mod ($inst_name) -> $rep_file"

            } else {
                puts "WARNING: No valid internal paths found for $mod ($inst_name)."
            }
        }
    } else {
        puts "WARNING: No instances found for module $mod (check if ungrouped/flattened)."
    }
}

report_area > $reps_dir/project.area
#No point reporting power if it will be more confusing than useful
#report_power > $reps_dir/project.power
report_gates > $reps_dir/project.resources

check_design -unresolved > $reps_dir/project.check_design
check_timing_intent > $reps_dir/project.constrained

#------------------------------------------------------------------------------
# 7. Output Files
#------------------------------------------------------------------------------

write_hdl > $nets_dir/${DESIGN_NAME}.v

write_sdf > $nets_dir/${DESIGN_NAME}.sdf

write_sdc > $nets_dir/${DESIGN_NAME}.sdc

#------------------------------------------------------------------------------
# 8. Finish
#------------------------------------------------------------------------------

puts "============================================================"
puts "GENUS SYNTHESIS COMPLETED"
puts "Design: $DESIGN_NAME"
puts "============================================================"
