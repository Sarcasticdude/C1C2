## =============================================================================
## retime_50mhz.tcl — open the post-synth checkpoint, retarget the MIG-derived
## core clock (clk_pll_i / ui_clk) to 50 MHz, and re-emit timing reports.
## Usage: vivado -mode batch -source retime_50mhz.tcl
## =============================================================================

set PROJ_DIR [file normalize [file dirname [info script]]]
set OUT_DIR  $PROJ_DIR/src/vivado_synth_output_a7100t
set DCP      $OUT_DIR/soc_top_synth_wrapper_synth.dcp

if {![file exists $DCP]} {
    puts "ERROR: checkpoint not found: $DCP"
    exit 1
}

open_checkpoint $DCP

set CORE_PERIOD_NS 20.000

# clk_pll_i is auto-derived from pll_clk3_out (PLLE2 CLKOUT3, divide=16 → 81.25 MHz).
# Auto-derived clocks have read-only PERIOD; override the MASTER (pll_clk3_out)
# by recreating it at the same PLL CLKOUT3 pin with new divider ratios.
# sys_clk_p = 325 MHz × (2/13) = 50 MHz period 20 ns.
set PLLE2_INST   "soc_inst/u_mig/u_mig_7series_0_mig/u_ddr2_infrastructure/plle2_i"
set PLLE2_CLKIN1 "${PLLE2_INST}/CLKIN1"
set PLLE2_CLKOUT3 "${PLLE2_INST}/CLKOUT3"

# verify pins exist
if {[llength [get_pins -quiet $PLLE2_CLKIN1]]  == 0} { puts "ERROR: pin not found: $PLLE2_CLKIN1";  exit 2 }
if {[llength [get_pins -quiet $PLLE2_CLKOUT3]] == 0} { puts "ERROR: pin not found: $PLLE2_CLKOUT3"; exit 2 }

set old_pll [get_clocks -quiet pll_clk3_out]
if {[llength $old_pll] > 0} {
    puts "INFO: existing pll_clk3_out period = [get_property PERIOD $old_pll]"
}

# Override pll_clk3_out: master = sys_clk_p, multiply 2 divide 13 → period 20 ns
create_generated_clock -name pll_clk3_out \
    -source [get_pins $PLLE2_CLKIN1] \
    -multiply_by 2 -divide_by 13 \
    [get_pins $PLLE2_CLKOUT3]

puts "INFO: pll_clk3_out overridden to mult=2 div=13 from sys_clk_p (target 50 MHz, 20 ns)"

# Re-emit reports tagged with _50mhz
report_clocks            -file $OUT_DIR/clocks_50mhz.rpt
report_timing_summary    -file $OUT_DIR/timing_summary_synth_50mhz.rpt
report_timing -nworst 5 -setup -file $OUT_DIR/timing_worst_setup_50mhz.rpt
report_utilization       -file $OUT_DIR/utilization_synth_50mhz.rpt

puts "============================================================"
puts " Retimed reports written under $OUT_DIR/*_50mhz.rpt"
puts "============================================================"
