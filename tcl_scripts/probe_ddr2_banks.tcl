set DCP /mnt/storage/hammad/Concordia-2_fpga_test/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_synth.dcp
open_checkpoint $DCP

puts "=== DDR2 ports and their banks ==="
foreach pat {ddr2_dq[*] ddr2_dqs_p[*] ddr2_dqs_n[*] ddr2_addr[*] ddr2_ba[*] ddr2_ras_n ddr2_cas_n ddr2_we_n ddr2_ck_p[*] ddr2_ck_n[*] ddr2_cke[*] ddr2_cs_n[*] ddr2_dm[*] ddr2_odt[*]} {
    foreach p [get_ports -quiet $pat] {
        set pkg  [get_property PACKAGE_PIN $p]
        set bank [get_property -quiet IOBANK $p]
        puts [format "  %-15s pin=%-4s bank=%s" $p $pkg $bank]
    }
}

puts ""
puts "=== Bank → PHASER coord mapping (find a phaser in each bank) ==="
foreach bank [list 14 15 16 34 35] {
    set sites_in_bank [get_sites -of_objects [get_iobanks -quiet $bank] -filter {SITE_TYPE == PHASER_OUT_PHY} -quiet]
    puts "  Bank $bank PHASER_OUT_PHY sites: $sites_in_bank"
}
