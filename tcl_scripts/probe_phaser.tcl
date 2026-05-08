## Probe phaser cell paths in the synth dcp
open_checkpoint /mnt/storage/hammad/Concordia-2_fpga_test/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_synth.dcp

puts "=== phaser_in cells ==="
foreach c [get_cells -hier -filter {REF_NAME == PHASER_IN_PHY}] {
    puts "  [get_property NAME $c]   LOC=[get_property LOC $c]"
}
puts ""
puts "=== phaser_out cells ==="
foreach c [get_cells -hier -filter {REF_NAME == PHASER_OUT_PHY}] {
    puts "  [get_property NAME $c]   LOC=[get_property LOC $c]"
}
puts ""
puts "=== phaser_ref cells ==="
foreach c [get_cells -hier -filter {REF_NAME == PHASER_REF}] {
    puts "  [get_property NAME $c]   LOC=[get_property LOC $c]"
}
puts ""
puts "=== phy_control cells ==="
foreach c [get_cells -hier -filter {REF_NAME == PHY_CONTROL}] {
    puts "  [get_property NAME $c]   LOC=[get_property LOC $c]"
}
puts ""
puts "=== Test pattern match: */ddr_phy_4lanes_0.u_ddr_phy_4lanes/* ==="
puts "  matches: [llength [get_cells -hier -filter {NAME =~ */ddr_phy_4lanes_0.u_ddr_phy_4lanes/*}]]"
puts "=== Test pattern match: */ddr_phy_4lanes_*/* ==="
puts "  matches: [llength [get_cells -hier -filter {NAME =~ */ddr_phy_4lanes_*/*}]]"
