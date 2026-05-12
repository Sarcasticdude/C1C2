## ====================================================================
## run_synth_then_impl_50mhz.tcl — full flow in one Vivado invocation:
##   1. synth_design (uses run_synthesis.tcl logic)
##   2. apply 50 MHz override + read post-synth XDC
##   3. opt → place → phys_opt → route
##   4. dump utilization + timing reports
## ====================================================================
set start_time [clock seconds]

## Step 1: synthesize via the existing script (loads sources, runs synth_design)
source [file normalize [file join [file dirname [info script]] run_synthesis.tcl]]

## Step 2: implementation tail
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set TOP       soc_top_synth_wrapper

## XDC was already read by run_synthesis.tcl. Don't re-read (would duplicate
## create_clock for tck_clk_pin). With the new 100T MIG XDC the LOC sites are
## all valid, so synth_design bound them correctly — no need to clear/rebind.

## sys_clk_i IOSTANDARD fix — board preset uses LVCMOS25 but bank 35 VCCO is
## 3.3V on Nexys A7-100T (Digilent master XDC).
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33"

## 50 MHz override on pll_clk3_out (PLLE2 CLKOUT3) — sys_clk_i is 100 MHz
## (stock board preset), so 100×1/2 = 50 MHz.
set PLLE2_INST    "soc_inst/u_mig/u_mig_7series_0_mig/u_ddr2_infrastructure/plle2_i"
create_generated_clock -name pll_clk3_out \
    -source [get_pins ${PLLE2_INST}/CLKIN1] \
    -multiply_by 1 -divide_by 2 \
    [get_pins ${PLLE2_INST}/CLKOUT3]
puts "INFO: pll_clk3_out overridden mult=1 div=2 (50 MHz, 20 ns)"

## JTAG↔core async clock groups — DTM/DM has real RTL synchronizers.
set_clock_groups -asynchronous \
    -group [get_clocks tck_clk_pin] \
    -group [get_clocks clk_pll_i]
puts "INFO: tck_clk_pin and clk_pll_i marked as asynchronous clock groups"

set_param general.maxThreads 8

puts "INFO: Running opt_design..."
## NOTE: -directive Default invokes Power Optimization Task which hangs on this
## design (Pwropt ODC step never completes). RuntimeOptimized skips Pwropt.
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_50mhz.dcp
report_utilization -file $OUT_DIR/utilization_opt_50mhz.rpt

## Apply pblock floorplan before place_design to constrain LSU/MMU/HPTW/ROB
## into a tighter region — reduces inter-module routing on the critical path.
puts "INFO: Applying pblock pb_mmu_lsu before place_design..."
create_pblock pb_mmu_lsu
add_cells_to_pblock pb_mmu_lsu [get_cells -quiet -hier -filter {NAME =~ *lsu_inst*}]
add_cells_to_pblock pb_mmu_lsu [get_cells -quiet -hier -filter {NAME =~ *hptw}]
add_cells_to_pblock pb_mmu_lsu [get_cells -quiet -hier -filter {NAME =~ *dmmu*}]
add_cells_to_pblock pb_mmu_lsu [get_cells -quiet -hier -filter {NAME =~ *immu*}]
add_cells_to_pblock pb_mmu_lsu [get_cells -quiet -hier -filter {NAME =~ *rob_inst*}]
resize_pblock pb_mmu_lsu -add {SLICE_X40Y75:SLICE_X90Y180}
puts "INFO: Cells in pblock: [llength [get_cells -quiet -of [get_pblocks pb_mmu_lsu]]]"

puts "INFO: Running place_design..."
set t0 [clock seconds]
place_design -directive Default
puts "INFO: place_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_placed_50mhz.dcp
report_utilization     -file $OUT_DIR/utilization_placed_50mhz.rpt
report_timing_summary  -file $OUT_DIR/timing_summary_placed_50mhz.rpt

puts "INFO: Running phys_opt_design..."
set t0 [clock seconds]
phys_opt_design -directive Default
puts "INFO: phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_physopt_50mhz.dcp
report_timing_summary  -file $OUT_DIR/timing_summary_physopt_50mhz.rpt

puts "INFO: Running route_design..."
set t0 [clock seconds]
route_design -directive Default
puts "INFO: route_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_routed_50mhz.dcp
report_utilization      -file $OUT_DIR/utilization_routed_50mhz.rpt
report_timing_summary   -file $OUT_DIR/timing_summary_routed_50mhz.rpt
report_timing -nworst 10 -setup -file $OUT_DIR/timing_worst_setup_routed_50mhz.rpt
report_drc              -file $OUT_DIR/drc_routed_50mhz.rpt

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Full flow (synth+impl) completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_50mhz.dcp"
puts "============================================================"
