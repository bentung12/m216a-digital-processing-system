# =============================================================================
# Makefile - run everything from the repo root
#
#   make sim    DESIGN=baseline|opt     system testbench   -> sim/logs/sim_<DESIGN>.log
#   make unit   UNIT=req_fifo           one unit testbench -> sim/logs/unit_<UNIT>.log
#   make units                          all unit testbenches (baseline RTL)
#   make power  DESIGN=baseline|opt     300-request workload -> sim/power_<DESIGN>.vcd/.saif
#   make syn    DESIGN=baseline|opt     Design Compiler      -> syn/reports/<DESIGN>/
#   make clean
#
# SIM=vcs (default, course servers) or SIM=iverilog (quick local checks).
# TODO(D): match the VCS / dc_shell invocation to the course lab scripts
#          (module loads, license setup, extra flags).
# =============================================================================
DESIGN ?= baseline
UNIT   ?= req_fifo
SIM    ?= vcs

FILES  = rtl/$(DESIGN)/files.f
UNITS  = fu_alu fu_adder reg_file req_fifo power_ctrl

ifeq ($(DESIGN),opt)
DEFS_VCS = +define+DESIGN_OPT
DEFS_IV  = -DDESIGN_OPT
endif

ifeq ($(SIM),vcs)
COMPILE = vcs -full64 +v2k -timescale=1ns/1ps +incdir+rtl/include +incdir+tb $(DEFS_VCS) -l sim/compile.log
OUT     = -o
RUN     =
else
COMPILE = iverilog -g2005 -I rtl/include -I tb $(DEFS_IV)
OUT     = -o
RUN     = vvp -n
endif

.PHONY: sim unit units power syn clean

sim:
	mkdir -p sim/logs
	$(COMPILE) -f $(FILES) tb/tb_Project_Top.v $(OUT) sim/simv_sys_$(DESIGN)
	$(RUN) ./sim/simv_sys_$(DESIGN) | tee sim/logs/sim_$(DESIGN).log

unit:
	mkdir -p sim/logs
	$(COMPILE) -f rtl/baseline/files.f tb/unit/tb_$(UNIT).v $(OUT) sim/simv_unit_$(UNIT)
	$(RUN) ./sim/simv_unit_$(UNIT) | tee sim/logs/unit_$(UNIT).log

units:
	@for u in $(UNITS); do $(MAKE) --no-print-directory unit UNIT=$$u SIM=$(SIM) || exit 1; done

power:
	mkdir -p sim/logs
	$(COMPILE) -f $(FILES) tb/tb_power_workload.v $(OUT) sim/simv_power_$(DESIGN)
	$(RUN) ./sim/simv_power_$(DESIGN) | tee sim/logs/power_$(DESIGN).log
	vcd2saif -input sim/power_$(DESIGN).vcd -output sim/power_$(DESIGN).saif

syn:
	mkdir -p syn/reports/$(DESIGN) syn/netlists
	dc_shell -f syn/scripts/dc.tcl -x "set DESIGN $(DESIGN)" | tee syn/reports/$(DESIGN)/dc.log

clean:
	rm -rf sim/simv_* sim/*.daidir sim/*.vcd sim/*.saif csrc ucli.key sim/compile.log
	rm -rf WORK work alib-* command.log default.svf filenames.log
