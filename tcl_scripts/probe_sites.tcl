## Probe valid PHASER_*/PHY_CONTROL/PHASER_REF sites on the device.
set DCP /mnt/storage/hammad/Concordia-2_fpga_test/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_synth.dcp
open_checkpoint $DCP

puts ""
puts "=== Valid PHASER_OUT_PHY sites ==="
foreach s [get_sites -filter {SITE_TYPE == PHASER_OUT_PHY}] { puts "  [get_property NAME $s]" }
puts ""
puts "=== Valid PHASER_IN_PHY sites ==="
foreach s [get_sites -filter {SITE_TYPE == PHASER_IN_PHY}] { puts "  [get_property NAME $s]" }
puts ""
puts "=== Valid PHY_CONTROL sites ==="
foreach s [get_sites -filter {SITE_TYPE == PHY_CONTROL}] { puts "  [get_property NAME $s]" }
puts ""
puts "=== Valid PHASER_REF sites ==="
foreach s [get_sites -filter {SITE_TYPE == PHASER_REF}] { puts "  [get_property NAME $s]" }

puts ""
puts "=== ddr2_dq IO banks ==="
foreach p [get_ports {ddr2_dq[*] ddr2_dqs_p[*] ddr2_dqs_n[*] ddr2_addr[*] ddr2_ck_p[*] ddr2_ck_n[*]}] {
    set pkg [get_property PACKAGE_PIN $p]
    set bank [get_property -quiet IOBANK $p]
    puts "  $p  pin=$pkg bank=$bank"
}
