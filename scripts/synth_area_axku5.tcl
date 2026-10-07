## =============================================================================
## synth_area_axku5.tcl -- synthesis only, AXKU5 flag set, hierarchical area report.
## APB migration plan (docs/APB_PERIPHERAL_MIGRATION_PLAN.md) Phase 0 / §8.5 / Appendix A.
##
##   vivado -mode batch -source scripts/synth_area_axku5.tcl -tclargs <out_dir> [VAR=VAL ...]
##
## Takes every `set ::FLAG` line of wrap_axku5.tcl (the board-tested define stack), drops its
## OUT_DIR and implementation `source`, applies the VAR=VAL overrides (e.g. APB_PERIPH=1),
## runs run_synthesis_y2.tcl, then writes util_hier.rpt and timing_synth.rpt.
## =============================================================================
set ROOT [file normalize [file join [file dirname [info script]] ..]]
set out  [file normalize [lindex $argv 0]]

set fh [open $ROOT/wrap_axku5.tcl r]
foreach line [split [read $fh] "\n"] {
    if {[regexp {^\s*set\s+::[A-Za-z_0-9]+\s} $line] && ![regexp {::OUT_DIR} $line]} {
        eval $line
    }
}
close $fh
foreach kv [lrange $argv 1 end] {
    lassign [split $kv =] k v
    set ::$k $v
    puts "INFO: override ::$k = $v"
}
set ::OUT_DIR $out
file mkdir $::OUT_DIR

source $ROOT/run_synthesis_y2.tcl

report_utilization -hierarchical -hierarchical_depth 6 -file $::OUT_DIR/util_hier.rpt
report_timing_summary -max_paths 10 -file $::OUT_DIR/timing_synth.rpt
puts "INFO: area reports in $::OUT_DIR"
