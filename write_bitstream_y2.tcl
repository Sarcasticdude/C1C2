## =============================================================================
## write_bitstream_y2.tcl — open the Y2 routed checkpoint and write a bitstream.
##
## Standalone step after run_impl_y2.tcl / run_synth_then_impl_y2.tcl has
## already produced soc_top_synth_wrapper_routed_y2.dcp. No re-route happens
## here — write_bitstream is fast (~1-2 min) on a routed dcp.
##
## Usage:  vivado -mode batch -source write_bitstream_y2.tcl
## Output: $OUT_DIR/soc_top_synth_wrapper_y2.bit (+ .bin sidecar).
## =============================================================================

set start_time [clock seconds]
set PROJ_DIR    [file normalize [file dirname [info script]]]
set OUT_DIR     $PROJ_DIR/src/vivado_synth_output_a7100t
set ROUTED_DCP  $OUT_DIR/soc_top_synth_wrapper_routed_y2.dcp
set TOP         soc_top_synth_wrapper
set BITFILE     $OUT_DIR/${TOP}_y2.bit

if {![file exists $ROUTED_DCP]} {
    puts "ERROR: routed checkpoint not found: $ROUTED_DCP"
    puts "       Run run_impl_y2.tcl (or run_synth_then_impl_y2.tcl) first."
    exit 1
}

puts "============================================================"
puts " Concordia-2 Y2 bitstream generation"
puts " Routed DCP: $ROUTED_DCP"
puts " Bitfile:    $BITFILE"
puts "============================================================"

open_checkpoint $ROUTED_DCP

## Defensive: CFGBVS / CONFIG_VOLTAGE must be on the design for write_bitstream
## to skip the CFGBVS-1 DRC. run_impl_y2.tcl already sets these, but if the
## routed dcp was produced by an older flow they may be missing — set them
## again here. set_property is idempotent.
set_property CFGBVS VCCO       [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

## bin sidecar useful for programming via xc3sprog/openocd; .bit is the
## standard format Vivado / Digilent Adept consume.
set_property BITSTREAM.GENERAL.COMPRESS         TRUE [current_design]
set_property BITSTREAM.CONFIG.UNUSEDPIN         PULLDOWN [current_design]

puts "INFO: Running write_bitstream..."
set t0 [clock seconds]
write_bitstream -force $BITFILE
puts "INFO: write_bitstream done in [expr {[clock seconds]-$t0}]s"

## Final timing recap for the log so it's clear what was shipped.
report_timing_summary -file $OUT_DIR/timing_summary_bitstream_y2.rpt

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Y2 bitstream written in ${elapsed}s"
puts " Bitfile: $BITFILE"
puts "         [file size $BITFILE] bytes"
puts "============================================================"
exit 0
