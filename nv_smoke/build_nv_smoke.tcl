## build_nv_smoke.tcl — build and (optionally) program the Nexys Video smoke test.
##   vivado -mode batch -source build_nv_smoke.tcl                 # build only
##   vivado -mode batch -source build_nv_smoke.tcl -tclargs prog   # build + program over JTAG

set HERE [file normalize [file dirname [info script]]]
set OUT  [file join $HERE out]
file mkdir $OUT

read_verilog [file join $HERE nv_smoke_top.v]
read_xdc     [file join $HERE nv_smoke.xdc]

synth_design -top nv_smoke_top -part xc7a200tsbg484-1
opt_design
place_design
route_design

report_timing_summary -file [file join $OUT timing.rpt]
report_io             -file [file join $OUT io.rpt]
write_bitstream -force [file join $OUT nv_smoke.bit]
puts "### bitstream: [file join $OUT nv_smoke.bit]"

if {[lindex $argv 0] eq "prog"} {
    if {[info commands open_hw_manager] ne ""} { open_hw_manager } else { open_hw }
    connect_hw_server
    open_hw_target
    set dev [lindex [get_hw_devices xc7a200t*] 0]
    if {$dev eq ""} { error "no xc7a200t on the JTAG chain — check the PROG cable and power" }
    current_hw_device $dev
    set_property PROGRAM.FILE [file join $OUT nv_smoke.bit] $dev
    program_hw_devices $dev
    puts "### programmed $dev"
}
