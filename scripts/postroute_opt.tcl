# postroute_opt.tcl <routed.dcp> <out_dir>
# Extra post-route optimisation on a routed checkpoint. It cycles through post-route phys_opt directives
# and keeps going while setup WNS improves. Every improving step is saved as <out_dir>/po_routed.dcp.
# Measured 2026-10-14 on m150_r8e: -0.332 -> -0.286 (AggressiveExplore) -> -0.238
# (AlternateFlowWithRetiming). The standard flow runs only one post-route phys_opt pass.
# Route directives valid in 2018.2: Explore, NoTimingRelaxation, MoreGlobalIterations, HigherDelayCost,
# AdvancedSkewModeling, AlternateCLBRouting. "AggressiveExplore" is a phys_opt directive only.
set src [lindex $argv 0]; set out [lindex $argv 1]
set_param general.maxThreads 8
open_checkpoint $src
proc wns {} { return [get_property SLACK [get_timing_paths -setup -max_paths 1]] }
proc whs {} { return [get_property SLACK [get_timing_paths -hold  -max_paths 1]] }
set best [wns]
puts "PO start WNS=$best WHS=[whs]"
write_checkpoint -force $out/po_routed.dcp
set dirs {AggressiveExplore AlternateFlowWithRetiming AggressiveFanoutOpt AlternateReplication Explore}
for {set round 1} {$round <= 3} {incr round} {
  set improved 0
  foreach d $dirs {
    if {[catch {phys_opt_design -directive $d} err]} { puts "PO phys_opt $d failed: $err"; continue }
    set w [wns]
    puts "PO round $round phys_opt $d WNS=$w"
    if {$w > $best + 0.001} { set best $w; set improved 1; write_checkpoint -force $out/po_routed.dcp }
  }
  # re-route what phys_opt left, then one more pass
  if {[catch {route_design -directive NoTimingRelaxation -tns_cleanup} err]} { puts "PO route failed: $err" } else {
    set w [wns]; puts "PO round $round route NoTimingRelaxation WNS=$w"
    if {$w > $best + 0.001} { set best $w; set improved 1; write_checkpoint -force $out/po_routed.dcp }
  }
  if {!$improved} break
}
open_checkpoint $out/po_routed.dcp
report_route_status -file $out/route_status.rpt
report_timing_summary -file $out/timing_summary_po.rpt
puts "PO best WNS=[wns] WHS=[whs] unrouted=[llength [get_nets -quiet -filter {ROUTE_STATUS == UNROUTED || ROUTE_STATUS == CONFLICTS}]]"
puts PO_DONE
