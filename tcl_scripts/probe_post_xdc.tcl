## Open synth dcp, read_xdc, then verify if LOCs bound to 4lanes_1 cells.
set DCP /mnt/storage/hammad/Concordia-2_fpga_test/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_synth.dcp
set MIG_XDC /mnt/storage/hammad/Concordia-2_fpga_test/src/soc/mig_7series_0/mig_7series_0/user_design/constraints/mig_7series_0.xdc
open_checkpoint $DCP
read_xdc $MIG_XDC

puts ""
puts "=== Post-read_xdc, check 4lanes_1 cell LOCs ==="
foreach c [get_cells -hier -filter "REF_NAME == PHASER_IN_PHY"] {
    puts "  PHASER_IN_PHY: [get_property NAME $c]   LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHASER_OUT_PHY"] {
    puts "  PHASER_OUT_PHY: [get_property NAME $c]   LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHASER_REF"] {
    puts "  PHASER_REF: [get_property NAME $c]   LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHY_CONTROL"] {
    puts "  PHY_CONTROL: [get_property NAME $c]   LOC=[get_property LOC $c]"
}

puts ""
puts "=== Specifically test 4lanes_1 patterns ==="
set p1 [get_cells -hier -filter {NAME =~ */ddr_phy_4lanes_1.u_ddr_phy_4lanes/ddr_byte_lane_D.ddr_byte_lane_D/phaser_out}]
puts "  pattern 4lanes_1 phaser_out  matches=[llength $p1]"
foreach c $p1 { puts "    $c" }

set p2 [get_cells -hier -filter {NAME =~ */ddr_phy_4lanes_1.u_ddr_phy_4lanes/phaser_ref_i}]
puts "  pattern 4lanes_1 phaser_ref  matches=[llength $p2]"
foreach c $p2 { puts "    $c" }

set p3 [get_cells -hier -filter {NAME =~ */ddr_phy_4lanes_1.u_ddr_phy_4lanes/phy_control_i}]
puts "  pattern 4lanes_1 phy_control matches=[llength $p3]"
foreach c $p3 { puts "    $c" }
