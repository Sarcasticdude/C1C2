# Batch-mode bitstream load for the Nexys A7-100T ONLY (FT2232H 210292BFA3E3).
# Pins the hw_target to *210292BFA3E3* so the board1(440)/200T never touched.
# Run: vivado -mode batch -source program_fpga_100t.tcl -tclargs /abs/path/to.bit
set bit_file [lindex $argv 0]
if {$bit_file eq "" || ![file exists $bit_file]} {
    puts "ERROR: bit file not provided or missing: '$bit_file'"
    exit 2
}
puts "INFO: programming (100T-pinned) $bit_file"

open_hw
connect_hw_server

set tgts [get_hw_targets *210292BFA3E3*]
if {[llength $tgts] == 0} {
    puts "ERROR: no hw_target matching *210292BFA3E3* (100T not found). Targets: [get_hw_targets]"
    disconnect_hw_server
    exit 3
}
set tgt [lindex $tgts 0]
puts "INFO: selected 100T hw_target = $tgt"
current_hw_target $tgt
open_hw_target $tgt

set dev [lindex [get_hw_devices] 0]
current_hw_device $dev
refresh_hw_device -update_hw_probes false $dev

set_property PROGRAM.FILE $bit_file $dev
program_hw_devices $dev
refresh_hw_device $dev
catch {puts "INFO: DONE property = [get_property REGISTER.IR.BIT05_DONE $dev]"}

close_hw_target
disconnect_hw_server
puts "INFO: bitstream load complete"
