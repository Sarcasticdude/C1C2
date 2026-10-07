# Program the AXKU5 over JTAG (volatile; QSPI flash is not touched).
#   vivado -mode batch -source program_axku5.tcl -tclargs <bitstream> [probes.ltx]
# Cable: FT232H "Digilent USB Device" serial 210512180081. Single device (xcku5p).
# With a .ltx (DDR4 builds with Debug_Signal), it also prints the DDR4 calibration report.
set bit [lindex $argv 0]
set ltx [lindex $argv 1]
if {$bit eq "" || ![file exists $bit]} { puts "PROGRAM_FAIL: no bitstream '$bit'"; exit 1 }

open_hw
connect_hw_server -url localhost:3121
set tgt [get_hw_targets -quiet *210512180081*]
if {$tgt eq ""} { puts "PROGRAM_FAIL: cable 210512180081 not found"; exit 1 }
open_hw_target $tgt
set dev [lindex [get_hw_devices xcku5p*] 0]
if {$dev eq ""} { puts "PROGRAM_FAIL: no xcku5p on chain (board powered?)"; exit 1 }
current_hw_device $dev
set_property PROGRAM.FILE $bit $dev
set_property PROBES.FILE $ltx $dev
set_property FULL_PROBES.FILE $ltx $dev
program_hw_devices $dev
refresh_hw_device -update_hw_probes [expr {$ltx ne ""}] $dev
set done [get_property REGISTER.IR.BIT5_DONE $dev]
puts "PROGRAM_DONE_BIT=$done IDCODE=[get_property IDCODE_HEX $dev]"
if {$ltx ne ""} {
  after 3000
  foreach m [get_hw_migs -quiet] {
    refresh_hw_mig $m
    foreach k [list_property $m] { if {[string match -nocase "*STATUS*" $k] || [string match -nocase "*CAL*" $k]} { puts "MIG $k = [get_property $k $m]" } }
    catch {report_hw_mig $m} e
  }
  if {[get_hw_migs -quiet] eq ""} { puts "MIG none found via debug hub" }
}
close_hw_target $tgt
disconnect_hw_server
if {$done != 1} { puts "PROGRAM_FAIL: DONE low"; exit 1 }
puts "PROGRAM_OK"
