# Read the DDR4 calibration report over JTAG WITHOUT reprogramming.
#   vivado -mode batch -source read_mig.tcl -tclargs <probes.ltx>
set ltx [lindex $argv 0]
open_hw
connect_hw_server -url localhost:3121
open_hw_target [get_hw_targets *210512180081*]
set dev [lindex [get_hw_devices xcku5p*] 0]
current_hw_device $dev
set_property PROBES.FILE $ltx $dev
set_property FULL_PROBES.FILE $ltx $dev
refresh_hw_device $dev
foreach m [get_hw_migs] {
  refresh_hw_mig $m
  foreach k [list_property $m] { if {[string match -nocase "*STATUS*" $k] || [string match -nocase "*CAL*" $k]} { puts "MIG $k = [get_property $k $m]" } }
  report_hw_mig $m
}
