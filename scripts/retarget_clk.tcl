# retarget_clk.tcl <routed.dcp> <out_dir> <MULT_F> <DIV_F>
# Re-sign-off a routed checkpoint at core = 200 MHz * MULT_F / DIV_F by changing ONLY the dedicated
# core MMCM (u_core_clk_mmcm: CLKOUT0 is its only output): CLKFBOUT_MULT_F and CLKOUT0_DIVIDE_F, both
# in 0.125 steps; VCO = 200*MULT_F must stay in 800-1600 MHz. Placement and routing are kept.
# Examples: 6.5/8.5 = 152.94 MHz, 6.0/8.0 = 150.000 MHz, 6.5/9 = 144.44 MHz.
set src [lindex $argv 0]; set out [lindex $argv 1]; set mult [lindex $argv 2]; set div [lindex $argv 3]
set m8 [expr {int(round(8.0*$mult))}]; set d8 [expr {int(round(8.0*$div))}]
if {abs($m8/8.0-$mult) > 1e-9 || abs($d8/8.0-$div) > 1e-9} { error "MULT/DIV must be 0.125 steps" }
set vco [expr {200.0*$mult}]
if {$vco < 800.0 || $vco > 1600.0} { error "VCO $vco MHz outside 800-1600" }
set f [expr {200.0*$mult/$div}]
open_checkpoint $src
set m [get_cells -hier -filter {NAME =~ *u_core_clk_mmcm && REF_NAME =~ MMCM*}]
puts "MMCM before: MULT=[get_property CLKFBOUT_MULT_F $m] DIV=[get_property CLKOUT0_DIVIDE_F $m]"
set_property CLKFBOUT_MULT_F  [format %.3f $mult] $m
set_property CLKOUT0_DIVIDE_F [format %.3f $div]  $m
puts "MMCM after:  MULT=[get_property CLKFBOUT_MULT_F $m] DIV=[get_property CLKOUT0_DIVIDE_F $m] VCO=$vco MHz core=[format %.4f $f] MHz"
create_generated_clock -name core_clk -source [get_pins u_core_clk_mmcm/CLKIN1] -multiply_by $m8 -divide_by $d8 [get_pins u_core_clk_mmcm/CLKOUT0]
set_clock_uncertainty -hold 0.30 [get_clocks core_clk]
puts "core_clk period = [get_property PERIOD [get_clocks core_clk]] (expect [format %.3f [expr {1000.0/$f}]])"
report_timing_summary -file $out/timing_summary_routed_y2.rpt
report_clock_interaction -file $out/clock_interaction_routed_y2.rpt
report_timing -max_paths 1 -file $out/timing_worst_setup_routed_y2.rpt
check_timing -override_defaults loops -file $out/loops.rpt
report_drc -file $out/drc_routed_y2.rpt
write_checkpoint -force $out/soc_top_synth_wrapper_routed_y2.dcp
write_bitstream -force $out/soc_top_synth_wrapper_y2.bit
puts RETARGET_DONE
