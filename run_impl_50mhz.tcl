## =============================================================================
## run_impl_50mhz.tcl — opt + place + route on existing synth checkpoint with
## the core clock retargeted to 50 MHz (20 ns) BEFORE timing-driven place/route.
## Usage:  vivado -mode batch -source run_impl_50mhz.tcl
## =============================================================================

set start_time [clock seconds]
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set SYNTH_DCP $OUT_DIR/soc_top_synth_wrapper_synth.dcp

if {![file exists $SYNTH_DCP]} {
    puts "ERROR: synth checkpoint not found: $SYNTH_DCP"
    exit 1
}

puts "============================================================"
puts " Concordia-2 SoC Vivado Implementation @ 50 MHz target"
puts " Synth DCP: $SYNTH_DCP"
puts " OutDir:    $OUT_DIR"
puts "============================================================"

open_checkpoint $SYNTH_DCP

## Synth DCP from May-7 19:01 was produced AFTER the MIG-100T regen, so the
## XDC LOCs are valid 100T sites and bound at synth time — no stale-LOC clear,
## no XDC re-read needed. We just need the 50 MHz override + impl steps.

## ---------- 50 MHz override ----------
## clk_pll_i is auto-derived from pll_clk3_out (PLLE2 CLKOUT3, divide=16 → 81.25 MHz).
## Override the master via create_generated_clock with mult=2 div=13 from sys_clk_p
## (325 MHz × 2/13 = 50 MHz). Auto-derived clk_pll_i inherits 20 ns.
set PLLE2_INST    "soc_inst/u_mig/u_mig_7series_0_mig/u_ddr2_infrastructure/plle2_i"
set PLLE2_CLKIN1  "${PLLE2_INST}/CLKIN1"
set PLLE2_CLKOUT3 "${PLLE2_INST}/CLKOUT3"

if {[llength [get_pins -quiet $PLLE2_CLKIN1]]  == 0} { puts "ERROR: pin not found: $PLLE2_CLKIN1";  exit 2 }
if {[llength [get_pins -quiet $PLLE2_CLKOUT3]] == 0} { puts "ERROR: pin not found: $PLLE2_CLKOUT3"; exit 2 }

create_generated_clock -name pll_clk3_out \
    -source [get_pins $PLLE2_CLKIN1] \
    -multiply_by 2 -divide_by 13 \
    [get_pins $PLLE2_CLKOUT3]

puts "INFO: pll_clk3_out overridden mult=2 div=13 (50 MHz, 20 ns) BEFORE opt/place/route"

set_param general.maxThreads 8

## ---------- opt_design ----------
## NOTE: -directive Default invokes Power Optimization Task, which hangs on
## this design (Pwropt ODC step never completes). Use RuntimeOptimized which
## skips Pwropt; logical opt itself takes ~22s.
puts "INFO: Running opt_design..."
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/soc_top_synth_wrapper_opt_50mhz.dcp
report_utilization -file $OUT_DIR/utilization_opt_50mhz.rpt

## ---------- place_design (timing-driven against 50 MHz) ----------
puts "INFO: Running place_design..."
set t0 [clock seconds]
place_design -directive Default
puts "INFO: place_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/soc_top_synth_wrapper_placed_50mhz.dcp
report_utilization     -file $OUT_DIR/utilization_placed_50mhz.rpt
report_timing_summary  -file $OUT_DIR/timing_summary_placed_50mhz.rpt

## ---------- phys_opt_design (additional timing closure) ----------
puts "INFO: Running phys_opt_design..."
set t0 [clock seconds]
phys_opt_design -directive Default
puts "INFO: phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/soc_top_synth_wrapper_physopt_50mhz.dcp
report_timing_summary  -file $OUT_DIR/timing_summary_physopt_50mhz.rpt

## ---------- route_design ----------
puts "INFO: Running route_design..."
set t0 [clock seconds]
route_design -directive Default
puts "INFO: route_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/soc_top_synth_wrapper_routed_50mhz.dcp
report_utilization      -file $OUT_DIR/utilization_routed_50mhz.rpt
report_timing_summary   -file $OUT_DIR/timing_summary_routed_50mhz.rpt
report_timing -nworst 10 -setup -file $OUT_DIR/timing_worst_setup_routed_50mhz.rpt
report_drc              -file $OUT_DIR/drc_routed_50mhz.rpt

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Implementation completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/soc_top_synth_wrapper_routed_50mhz.dcp"
puts " Reports under:     $OUT_DIR/*_50mhz.rpt"
puts "============================================================"
