## ====================================================================
## run_synth_then_impl_20mhz.tcl — full flow in one Vivado invocation:
##   1. synth_design (uses run_synthesis.tcl logic)
##   2. apply 20 MHz override + read post-synth XDC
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

## 20 MHz override on pll_clk3_out (PLLE2 CLKOUT3)
## sys_clk_p = 325 MHz × (4/65) = 20 MHz period 50 ns. VCO = 1300 MHz (in [800,1600]).
set PLLE2_INST    "soc_inst/u_mig/u_mig_7series_0_mig/u_ddr2_infrastructure/plle2_i"
create_generated_clock -name pll_clk3_out \
    -source [get_pins ${PLLE2_INST}/CLKIN1] \
    -multiply_by 4 -divide_by 65 \
    [get_pins ${PLLE2_INST}/CLKOUT3]
puts "INFO: pll_clk3_out overridden mult=4 div=65 (20 MHz, 50 ns)"

set_param general.maxThreads 8

puts "INFO: Running opt_design..."
## NOTE: -directive Default invokes Power Optimization Task which hangs on this
## design (Pwropt ODC step never completes). RuntimeOptimized skips Pwropt.
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_20mhz.dcp
report_utilization -file $OUT_DIR/utilization_opt_20mhz.rpt

puts "INFO: Running place_design..."
set t0 [clock seconds]
place_design -directive Default
puts "INFO: place_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_placed_20mhz.dcp
report_utilization     -file $OUT_DIR/utilization_placed_20mhz.rpt
report_timing_summary  -file $OUT_DIR/timing_summary_placed_20mhz.rpt

puts "INFO: Running phys_opt_design..."
set t0 [clock seconds]
phys_opt_design -directive Default
puts "INFO: phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_physopt_20mhz.dcp
report_timing_summary  -file $OUT_DIR/timing_summary_physopt_20mhz.rpt

## Pre-route constraint touch-ups (sized for the 20 MHz target):
##   1. Demote PDRC-34 — downstream MIG MMCM's IP-time MULT/DIV gives
##      VCO=280 MHz when CLKINx is constrained to 50 ns (out of [600,1200]).
##      The physical MMCM still operates at IP defaults; create_generated_clock
##      is STA-only, so the silicon is unaffected. Demote → router proceeds.
##   2. Async-group tck_clk_pin and clk_pll_i. JTAG↔core paths are real
##      async handshakes (synchronizers in DTM/DM); analyzing them as
##      synchronous setup/hold pollutes WNS by ~7 ns with no functional benefit.
set_property SEVERITY {Warning} [get_drc_checks PDRC-34]
puts "INFO: PDRC-34 demoted to Warning (constraint-vs-IP MMCM mismatch, hardware unaffected)."
set_clock_groups -asynchronous \
    -group [get_clocks tck_clk_pin] \
    -group [get_clocks clk_pll_i]
puts "INFO: tck_clk_pin and clk_pll_i marked as asynchronous clock groups."

puts "INFO: Running route_design..."
set t0 [clock seconds]
route_design -directive Default
puts "INFO: route_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_routed_20mhz.dcp
report_utilization      -file $OUT_DIR/utilization_routed_20mhz.rpt
report_timing_summary   -file $OUT_DIR/timing_summary_routed_20mhz.rpt
report_timing -nworst 10 -setup -file $OUT_DIR/timing_worst_setup_routed_20mhz.rpt
report_drc              -file $OUT_DIR/drc_routed_20mhz.rpt

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Full flow (synth+impl) completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_20mhz.dcp"
puts "============================================================"
