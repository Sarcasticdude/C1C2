## probe_clocks.tcl — list all clock objects + their properties from the dcp
set PROJ_DIR [file normalize [file dirname [info script]]]
set DCP $PROJ_DIR/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_synth.dcp
open_checkpoint $DCP

set ck [lindex [get_clocks -quiet *] 0]
puts "Properties on object [get_property NAME $ck]:"
foreach p [list_property $ck] {
    set v [get_property -quiet $p $ck]
    puts "  $p = $v"
}
puts ""
puts "All clocks (NAME / PERIOD / IS_GENERATED):"
foreach c [get_clocks -quiet *] {
    puts "  [get_property NAME $c]  period=[get_property PERIOD $c]  is_gen=[get_property IS_GENERATED $c]"
}

# Try to find the source pin via different property names
puts ""
puts "Probing clk_pll_i source via various properties:"
set ck [get_clocks clk_pll_i]
foreach p [list SOURCE SOURCE_PIN SOURCE_PINS SOURCES MASTER_CLOCK] {
    set v [get_property -quiet $p $ck]
    puts "  $p = $v"
}
