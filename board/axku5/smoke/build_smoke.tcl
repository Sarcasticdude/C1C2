# vivado -mode batch -source build_smoke.tcl   (run from this directory)
set part xcku5p-ffvb676-2-i
set out  out
file mkdir $out

read_verilog -sv axku5_smoke.sv
read_xdc axku5_smoke.xdc
synth_design -top axku5_smoke -part $part
puts "CFGBVS_PINS: [get_package_pins -quiet -filter {PIN_FUNC =~ *CFGBVS*}]"
opt_design
place_design
route_design

report_timing_summary -file $out/timing.rpt
report_drc            -file $out/drc.rpt
report_io             -file $out/io.rpt
report_utilization    -file $out/util.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -setup]]
set whs [get_property SLACK [get_timing_paths -max_paths 1 -hold]]
puts "SMOKE_WNS=$wns SMOKE_WHS=$whs"
write_bitstream -force $out/axku5_smoke.bit
puts "SMOKE_BIT_DONE"
