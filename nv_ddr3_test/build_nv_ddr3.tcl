## build_nv_ddr3.tcl — build the Nexys Video DDR3 bring-up test.
## Run from anywhere:  vivado -mode batch -source nv_ddr3_test/build_nv_ddr3.tcl
## Needs the MIG from regen_mig_nv.tcl at src/soc/mig_nv/.

set HERE [file normalize [file dirname [info script]]]
set ROOT [file normalize [file join $HERE ..]]
set UD   [file join $ROOT src soc mig_nv mig_7series_0 mig_7series_0 user_design]
set OUT  [file join $HERE out]
file mkdir $OUT

if {![file isdirectory $UD]} { error "MIG not found at $UD — run regen_mig_nv.tcl first" }

proc rglob {dir pat} {
    set r [glob -nocomplain -types f -directory $dir $pat]
    foreach d [glob -nocomplain -types d -directory $dir *] { lappend r {*}[rglob $d $pat] }
    return $r
}

# MIG RTL, minus the simulation-only top (it redefines mig_7series_0_mig).
set mig_files {}
foreach f [rglob [file join $UD rtl] *.v] {
    if {![string match *_mig_sim.v $f]} { lappend mig_files $f }
}
puts "### MIG RTL files: [llength $mig_files]"

read_verilog $mig_files
read_verilog [file join $HERE nv_ddr3_top.v]
read_xdc     [file join $UD constraints mig_7series_0.xdc]
read_xdc     [file join $HERE nv_ddr3.xdc]

synth_design -top nv_ddr3_top -part xc7a200tsbg484-1
opt_design
place_design
route_design

report_timing_summary -file [file join $OUT timing.rpt]
report_io             -file [file join $OUT io.rpt]
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
set whs [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -hold]]
puts "### WNS = $wns ns   WHS = $whs ns"

write_bitstream -force [file join $OUT nv_ddr3.bit]
puts "### bitstream: [file join $OUT nv_ddr3.bit]"
