# signoff_retarget.tcl <routed.dcp> <out_dir> <mult> <div> <num> <den>: set the core MMCM to
# CLKFBOUT_MULT_F=<mult>, CLKOUT0_DIVIDE_F=<div> (200 MHz in: core = 200*mult/div MHz) and sign off.
# <num>/<den> = core/200 MHz as integers, for the generated-clock constraint (e.g. 145 MHz: 29 40).
# signoff150.tcl is this with 6.0 8.0 3 4.
set src [lindex $argv 0]; set out [lindex $argv 1]
set mult [lindex $argv 2]; set div [lindex $argv 3]; set num [lindex $argv 4]; set den [lindex $argv 5]
set want [expr {1000.0 / (200.0 * $num / $den)}]
if {abs(200.0 * $mult / $div - 200.0 * $num / $den) > 0.001} { puts "SIGNOFF ERROR: mult/div and num/den disagree"; exit 3 }
set_param general.maxThreads 8
open_checkpoint $src
set m [get_cells -hier -filter {NAME =~ *u_core_clk_mmcm && REF_NAME =~ MMCM*}]
puts "MMCM before: MULT=[get_property CLKFBOUT_MULT_F $m] DIV=[get_property CLKOUT0_DIVIDE_F $m]"
set_property CLKFBOUT_MULT_F  $mult $m
set_property CLKOUT0_DIVIDE_F $div $m
puts "MMCM after:  MULT=[get_property CLKFBOUT_MULT_F $m] DIV=[get_property CLKOUT0_DIVIDE_F $m] (VCO [expr {200.0*$mult}] MHz, core [format %.3f [expr {200.0*$mult/$div}]] MHz)"
create_generated_clock -name core_clk -source [get_pins u_core_clk_mmcm/CLKIN1] -multiply_by $num -divide_by $den [get_pins u_core_clk_mmcm/CLKOUT0]
set_clock_uncertainty -hold 0.30 [get_clocks core_clk]
set per [get_property PERIOD [get_clocks core_clk]]
puts "SIGNOFF core_clk period = $per (expect [format %.3f $want])"
if {abs($per - $want) > 0.001} { puts "SIGNOFF ERROR: wrong period"; exit 3 }
report_timing_summary -file $out/timing_summary_routed_y2.rpt
report_clock_interaction -file $out/clock_interaction_routed_y2.rpt
report_timing -max_paths 1 -file $out/timing_worst_setup_routed_y2.rpt
set wns [get_property SLACK [get_timing_paths -setup -max_paths 1]]
set whs_g [get_property SLACK [get_timing_paths -hold -max_paths 1]]
set_clock_uncertainty -hold 0 [get_clocks core_clk]
set whs_t [get_property SLACK [get_timing_paths -hold -max_paths 1]]
report_timing -hold -max_paths 5 -file $out/timing_hold_true.rpt
set_clock_uncertainty -hold 0.30 [get_clocks core_clk]
check_timing -override_defaults loops -file $out/loops.rpt
report_route_status -file $out/route_status.rpt
set unrouted [llength [get_nets -quiet -hier -filter {ROUTE_STATUS == UNROUTED || ROUTE_STATUS == CONFLICTS}]]
report_drc -file $out/drc_routed_y2.rpt
puts "SIGNOFF WNS=$wns WHS(guard 0.30)=$whs_g WHS(true)=$whs_t unrouted/conflict nets=$unrouted"
write_checkpoint -force $out/soc_top_synth_wrapper_routed_y2.dcp
write_bitstream -force $out/soc_top_synth_wrapper_y2.bit
puts SIGNOFF_DONE
