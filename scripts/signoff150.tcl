# signoff150.tcl <routed.dcp> <out_dir>: retarget the core MMCM to 150.000 MHz (6.0/8.0) and sign off
set src [lindex $argv 0]; set out [lindex $argv 1]
set_param general.maxThreads 8
open_checkpoint $src
set m [get_cells -hier -filter {NAME =~ *u_core_clk_mmcm && REF_NAME =~ MMCM*}]
puts "MMCM before: MULT=[get_property CLKFBOUT_MULT_F $m] DIV=[get_property CLKOUT0_DIVIDE_F $m]"
set_property CLKFBOUT_MULT_F  6.000 $m
set_property CLKOUT0_DIVIDE_F 8.000 $m
puts "MMCM after:  MULT=[get_property CLKFBOUT_MULT_F $m] DIV=[get_property CLKOUT0_DIVIDE_F $m] (VCO 1200 MHz, core 150.000 MHz)"
create_generated_clock -name core_clk -source [get_pins u_core_clk_mmcm/CLKIN1] -multiply_by 48 -divide_by 64 [get_pins u_core_clk_mmcm/CLKOUT0]
set_clock_uncertainty -hold 0.30 [get_clocks core_clk]
set per [get_property PERIOD [get_clocks core_clk]]
puts "SIGNOFF core_clk period = $per (expect 6.667)"
if {abs($per - 6.6667) > 0.001} { puts "SIGNOFF ERROR: wrong period"; exit 3 }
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
