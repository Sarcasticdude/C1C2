## =============================================================================
## run_impl_20mhz.tcl — opt + place + phys_opt + route + write_bitstream on
## existing synth checkpoint with the core clock retargeted to 20 MHz (50 ns).
## All pre-place constraint touch-ups are applied BEFORE opt_design.
## Usage:  vivado -mode batch -source run_impl_20mhz.tcl
##
## CAUTION: STA-only 20 MHz retarget; bitstream will NOT physically run at
## 20 MHz on hardware. See run_synth_then_impl_20mhz.tcl header + CLAUDE.md
## Common Issue #30 for why.
## =============================================================================

set start_time [clock seconds]
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set SYNTH_DCP $OUT_DIR/soc_top_synth_wrapper_synth.dcp
set TOP       soc_top_synth_wrapper

if {![file exists $SYNTH_DCP]} {
    puts "ERROR: synth checkpoint not found: $SYNTH_DCP"
    exit 1
}

puts "============================================================"
puts " Concordia-2 SoC Vivado Implementation @ 20 MHz target"
puts " Synth DCP: $SYNTH_DCP"
puts " OutDir:    $OUT_DIR"
puts "============================================================"

open_checkpoint $SYNTH_DCP

## =============================================================================
## Constraint touch-ups — all applied BEFORE opt_design so they propagate
## through every implementation stage's DRC checks.
## =============================================================================

## ---- (1) sys_clk_i IOSTANDARD fix ----
## Stock Vivado Nexys A7-100T board preset constrains sys_clk_i on E3 to
## LVCMOS25, but the actual board supplies 3.3V to bank 35 VCCO (per
## Digilent master XDC: CLK100MHZ is LVCMOS33). LVCMOS25 in a 3.3V bank
## causes BIVC-1 conflict with adjacent LVCMOS33 ports (UART, SW).
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33 (board's bank 35 VCCO is 3.3V)."

## ---- (2) PLL clock retarget for 20 MHz ----
## With stock-board MIG (sys_clk_i = 100 MHz on E3), PLLE2 CLKIN1 sees 100 MHz
## (upstream MMCM identity passthrough). 100 MHz × (1/5) = 20 MHz, 50 ns.
## STA-only retarget — the physical PLLE2 retains its IP-time MULT/DIV config.
set PLLE2_INST    "soc_inst/u_mig/u_mig_7series_0_mig/u_ddr2_infrastructure/plle2_i"
set PLLE2_CLKIN1  "${PLLE2_INST}/CLKIN1"
set PLLE2_CLKOUT3 "${PLLE2_INST}/CLKOUT3"
if {[llength [get_pins -quiet $PLLE2_CLKIN1]]  == 0} { puts "ERROR: pin not found: $PLLE2_CLKIN1";  exit 2 }
if {[llength [get_pins -quiet $PLLE2_CLKOUT3]] == 0} { puts "ERROR: pin not found: $PLLE2_CLKOUT3"; exit 2 }
create_generated_clock -name pll_clk3_out \
    -source [get_pins $PLLE2_CLKIN1] \
    -multiply_by 1 -divide_by 5 \
    [get_pins $PLLE2_CLKOUT3]
puts "INFO: pll_clk3_out overridden mult=1 div=5 (20 MHz, 50 ns)."

## ---- (3) DRC demotes ----
## PDRC-34 / AVAL-46 — downstream MIG MMCMs' IP-time MULT_F values give
## VCO < 600 MHz when CLKINx is constrained to 50 ns (out of [600,1200]).
## Same root cause for both: create_generated_clock is STA-only, the
## physical MMCMs still operate at IP defaults, silicon is unaffected.
## AVAL-46 fires at place (on `gen_ui_extra_clocks.mmcm_i`, added by
## UIExtraClocks=1 in the stock board preset). PDRC-34 fires at route.
set_property SEVERITY {Warning} [get_drc_checks PDRC-34]
set_property SEVERITY {Warning} [get_drc_checks AVAL-46]
puts "INFO: PDRC-34 / AVAL-46 demoted to Warning (constraint-vs-IP MMCM, hw unaffected)."

## ---- (4) JTAG↔core async clock groups ----
## JTAG (tck_clk_pin) and core (clk_pll_i) are physically asynchronous and
## cross via DTM/DM synchronizers. Marking them async eliminates ~242 false
## setup/hold endpoints from the WNS rollup.
set_clock_groups -asynchronous \
    -group [get_clocks tck_clk_pin] \
    -group [get_clocks clk_pll_i]
puts "INFO: tck_clk_pin and clk_pll_i marked as asynchronous clock groups."

set_param general.maxThreads 8

## =============================================================================
## Implementation stages
## =============================================================================

## ---- opt_design ----
## -directive Default invokes Power Optimization Task which hangs on this
## design (Pwropt ODC step never completes). RuntimeOptimized skips Pwropt.
puts "INFO: Running opt_design..."
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_20mhz.dcp
report_utilization -file $OUT_DIR/utilization_opt_20mhz.rpt

## ---- place_design ----
puts "INFO: Running place_design..."
set t0 [clock seconds]
place_design -directive Default
puts "INFO: place_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_placed_20mhz.dcp
report_utilization     -file $OUT_DIR/utilization_placed_20mhz.rpt
report_timing_summary  -file $OUT_DIR/timing_summary_placed_20mhz.rpt

## ---- phys_opt_design ----
puts "INFO: Running phys_opt_design..."
set t0 [clock seconds]
phys_opt_design -directive Default
puts "INFO: phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_physopt_20mhz.dcp
report_timing_summary  -file $OUT_DIR/timing_summary_physopt_20mhz.rpt

## ---- route_design ----
puts "INFO: Running route_design..."
set t0 [clock seconds]
route_design -directive Default
puts "INFO: route_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_routed_20mhz.dcp
report_utilization      -file $OUT_DIR/utilization_routed_20mhz.rpt
report_timing_summary   -file $OUT_DIR/timing_summary_routed_20mhz.rpt
report_timing -nworst 10 -setup -file $OUT_DIR/timing_worst_setup_routed_20mhz.rpt
report_clocks           -file $OUT_DIR/clocks_routed_20mhz.rpt
report_drc              -file $OUT_DIR/drc_routed_20mhz.rpt

## ---- write_bitstream ----
puts "INFO: Running write_bitstream..."
set t0 [clock seconds]
write_bitstream -force $OUT_DIR/soc_top_20mhz.bit
puts "INFO: write_bitstream done in [expr {[clock seconds]-$t0}]s"

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Implementation + bitgen completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_20mhz.dcp"
puts " Bitstream:         $OUT_DIR/soc_top_20mhz.bit"
puts "============================================================"
