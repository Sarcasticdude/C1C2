# Build the AXKU5 DDR4 example bitstream (stage 2). Run after create_ddr4_ip.tcl.
#   cd board/axku5/ddr4 && vivado -mode batch -source build_ddr4_ex.tcl
open_project example/ddr4_0_ex/ddr4_0_ex.xpr

# The generated example_top.sv needs five bring-up taps (ui_clk, TG status) for the UART
# status line in axku5_ddr4_ex_top.sv. Apply example_top_taps.patch once.
set _et [file normalize example/ddr4_0_ex/imports/example_top.sv]
set _fh [open $_et]; set _txt [read $_fh]; close $_fh
if {[string first "c0_ui_clk_o" $_txt] < 0} {
    exec patch $_et [file normalize example_top_taps.patch]
    puts "INFO: applied example_top_taps.patch"
}

# The generated example_design.xdc carries placeholder pins for another board.
set gen_xdc [get_files -quiet */imports/example_design.xdc]
if {$gen_xdc ne ""} { remove_files $gen_xdc }
if {[get_files -quiet */axku5_ddr4_ex_top.sv] eq ""} { add_files -norecurse [file normalize axku5_ddr4_ex_top.sv] }
if {[get_files -quiet */axku5_ddr4_ex.xdc] eq ""}    { add_files -fileset constrs_1 -norecurse [file normalize axku5_ddr4_ex.xdc] }
set_property top axku5_ddr4_ex_top [current_fileset]
update_compile_order -fileset sources_1

reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1
puts "DDR4EX_SYNTH=[get_property STATUS [get_runs synth_1]]"
puts "DDR4EX_IMPL=[get_property STATUS [get_runs impl_1]]"

open_run impl_1
file mkdir out
report_timing_summary -file out/timing.rpt
report_drc            -file out/drc.rpt
puts "DDR4EX_WNS=[get_property SLACK [get_timing_paths -max_paths 1 -setup]] DDR4EX_WHS=[get_property SLACK [get_timing_paths -max_paths 1 -hold]]"
set rundir [get_property DIRECTORY [get_runs impl_1]]
foreach f [glob -nocomplain $rundir/*.bit $rundir/*.ltx] { file copy -force $f out/; puts "DDR4EX_OUT [file tail $f]" }
