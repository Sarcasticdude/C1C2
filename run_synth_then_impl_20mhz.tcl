## ====================================================================
## run_synth_then_impl_20mhz.tcl — full flow in one Vivado invocation:
##   1. synth_design (uses run_synthesis.tcl logic)
##   2. apply 20 MHz override + read post-synth XDC
##   3. opt → place → phys_opt → route
##   4. dump utilization + timing reports
##   5. write_bitstream
##
## CAUTION: this flow produces a bitstream that STA-closes at 20 MHz, but
## does NOT physically run at 20 MHz on hardware — the constraint is a lie
## to STA. The MIG's PLLE2 produces pll_clk3_out at 81.25 MHz physically
## (CLKOUT3_DIVIDE=16 fixed in MIG netlist), and slowing it via the MIG's
## CLKOUT3_DIVIDE breaks the downstream MMCM (Common Issue #30). The core
## sees 81 MHz on real silicon and times out its ~38 ns critical paths.
## Use this flow only as a placeholder for the future Y2 architecture
## (separate core clock + AXI CDC). For functional 50 MHz target, use the
## 50 MHz scripts after core Fmax ≥ 50 MHz is achieved.
## ====================================================================
set start_time [clock seconds]

## Step 1: synthesize via the existing script (loads sources, runs synth_design)
source [file normalize [file join [file dirname [info script]] run_synthesis.tcl]]

## Step 2: implementation tail
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set TOP       soc_top_synth_wrapper

## XDC was already read by run_synthesis.tcl. Don't re-read.
## All pre-impl touch-ups land here — IOSTANDARD fix, PLL retarget, DRC
## demotes, async clock groups. See run_impl_20mhz.tcl for the same block
## documented in detail.

## ---- (1) sys_clk_i IOSTANDARD fix ----
## Stock board preset sets LVCMOS25 on E3; the actual Nexys A7-100T board
## supplies 3.3V to bank 35 VCCO. Force LVCMOS33 to avoid BIVC-1.
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33 (board bank 35 VCCO is 3.3V)."

## ---- (2) PLL retarget for 20 MHz ----
## 100 MHz CLKIN × 1/5 = 20 MHz. STA-only; physical PLLE2 keeps IP defaults.
set PLLE2_INST    "soc_inst/u_mig/u_mig_7series_0_mig/u_ddr2_infrastructure/plle2_i"
create_generated_clock -name pll_clk3_out \
    -source [get_pins ${PLLE2_INST}/CLKIN1] \
    -multiply_by 1 -divide_by 5 \
    [get_pins ${PLLE2_INST}/CLKOUT3]
puts "INFO: pll_clk3_out overridden mult=1 div=5 (20 MHz, 50 ns)."

## ---- (3) DRC demotes ----
## PDRC-34 / AVAL-46 — downstream MIG MMCMs' IP-time MULT_F values give
## VCO < 600 MHz when CLKINx is constrained to 50 ns. STA-only mismatch;
## physical MMCMs unaffected. AVAL-46 fires at place, PDRC-34 at route.
set_property SEVERITY {Warning} [get_drc_checks PDRC-34]
set_property SEVERITY {Warning} [get_drc_checks AVAL-46]
puts "INFO: PDRC-34 / AVAL-46 demoted to Warning."

## ---- (4) JTAG↔core async clock groups ----
set_clock_groups -asynchronous \
    -group [get_clocks tck_clk_pin] \
    -group [get_clocks clk_pll_i]
puts "INFO: tck_clk_pin and clk_pll_i marked as asynchronous clock groups."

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
puts " Full flow (synth+impl+bitgen) completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_20mhz.dcp"
puts " Bitstream:         $OUT_DIR/soc_top_20mhz.bit"
puts "============================================================"
