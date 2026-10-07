# AXKU5 freeze capture, ARM ONLY (board already running the AXKU5_ILA bitstream): arm the core ILA, wait for
# the freeze trigger, dump the last ~8k handshake events before it to CSV.
#   vivado -mode batch -source ila_freeze_run.tcl -tclargs <bit> <ltx> <out_dir> [wait_min=70]
# Storage qualification: only cycles with ila_store=1 (a D$ accept/ack, dummy_ack, uc_ack,
# FSM-state / lsu-busy / lsu-stall change) are stored. Trigger: ila_freeze=1 (no D$ handshake
# for 2^23 core cycles = 0.83 s). Trigger position near the end -> buffer = history before it.
lassign $argv bit ltx out wait_min
if {$wait_min eq ""} { set wait_min 70 }
file mkdir $out
open_hw
connect_hw_server -url localhost:3121
open_hw_target [get_hw_targets *210512180081*]
set dev [lindex [get_hw_devices xcku5p*] 0]
current_hw_device $dev
set_property PROBES.FILE $ltx $dev
set_property FULL_PROBES.FILE $ltx $dev
refresh_hw_device $dev
puts "ILARUN attached (no reprogram) [clock format [clock seconds] -format %H:%M:%S] DONE=[get_property REGISTER.IR.BIT5_DONE $dev]"

set ila [lindex [get_hw_ilas -of_objects $dev] 0]
puts "ILARUN ila=$ila probes=[llength [get_hw_probes -of_objects $ila]]"
foreach p [get_hw_probes -of_objects $ila] { puts "ILARUN probe [get_property NAME $p] width=[get_property WIDTH $p]" }
set st [get_property STATUS.CORE_STATUS $ila]
puts "ILARUN status=$st trig_pos=[get_property STATUS.TRIGGER_POSITION $ila] window=[get_property STATUS.WINDOW_COUNT $ila]"
if {[catch {set d [upload_hw_ila_data $ila]} e]} { puts "ILARUN upload failed: $e"; exit 2 }
write_hw_ila_data -force -csv_file [file join $out freeze.csv] $d
write_hw_ila_data -force [file join $out freeze.ila] $d
puts "ILARUN wrote [file join $out freeze.csv]"
