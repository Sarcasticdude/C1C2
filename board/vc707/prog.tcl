# Program the VC707 over its on-board JTAG:  vivado -mode batch -source prog.tcl -tclargs <bitstream>
# (the hw_server Vivado starts is stopped again by prog.sh, so OpenOCD can use the adapter)
set bit [lindex $argv 0]
open_hw
connect_hw_server
open_hw_target [lindex [get_hw_targets] 0]
set d [lindex [get_hw_devices xc7vx485t_0] 0]
current_hw_device $d
set_property PROGRAM.FILE $bit $d
program_hw_devices $d
refresh_hw_device $d
puts "PROGRAMMED $bit DONE=[get_property REGISTER.CONFIG_STATUS.BIT14_DONE_PIN $d]"
close_hw_target
disconnect_hw_server
