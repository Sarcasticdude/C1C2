## Walk through impl steps on synth DCP, applying patched XDC, then check LOCs.
set DCP /mnt/storage/hammad/Concordia-2_fpga_test/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_synth.dcp
set MIG_XDC /mnt/storage/hammad/Concordia-2_fpga_test/src/soc/mig_7series_0/mig_7series_0/user_design/constraints/mig_7series_0.xdc
set PIN_XDC /mnt/storage/hammad/Concordia-2_fpga_test/src/soc/pin-assignment.xdc

open_checkpoint $DCP
read_xdc $MIG_XDC
read_xdc $PIN_XDC

puts ""
puts "=== LOCs immediately after read_xdc (pre-opt) ==="
foreach c [get_cells -hier -filter "REF_NAME == PHASER_OUT_PHY"] {
    puts "  PHASER_OUT_PHY: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHASER_IN_PHY"] {
    puts "  PHASER_IN_PHY: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHASER_REF"] {
    puts "  PHASER_REF: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHY_CONTROL"] {
    puts "  PHY_CONTROL: [get_property NAME $c]    LOC=[get_property LOC $c]"
}

puts ""
puts "=== After opt_design ==="
opt_design -directive Default

foreach c [get_cells -hier -filter "REF_NAME == PHASER_OUT_PHY"] {
    puts "  PHASER_OUT_PHY: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHASER_IN_PHY"] {
    puts "  PHASER_IN_PHY: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHASER_REF"] {
    puts "  PHASER_REF: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
foreach c [get_cells -hier -filter "REF_NAME == PHY_CONTROL"] {
    puts "  PHY_CONTROL: [get_property NAME $c]    LOC=[get_property LOC $c]"
}
