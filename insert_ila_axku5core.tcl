## insert_ila_axku5core.tcl -- AXKU5 freeze capture (::ILA_TARGET axku5core, needs AXKU5_ILA).
## Sourced by run_synth_then_impl_y2.tcl BEFORE opt_design. One ILA on core_clk probing every
## MARK_DEBUG net named data_path_inst/ila_*, grouped into one probe per signal.
## Storage qualification is enabled (capture on ila_store); trigger on ila_freeze.
## dbg_hub runs on the 200 MHz DDR4 ui_clk (core_clk is too slow for the default JTAG rate).
set _nets [get_nets -hier -filter {MARK_DEBUG == 1 && (NAME =~ *data_path_inst/ila_* || NAME =~ *lsu_inst/ila_*)}]
if {[llength $_nets] < 20} { error "axku5core ILA: only [llength $_nets] ila_* nets found -- AXKU5_ILA not compiled in?" }
set _groups [dict create]
foreach n $_nets {
    set base [regsub {\[[0-9]+\]$} $n {}]
    set idx 0
    regexp {\[([0-9]+)\]$} $n -> idx
    dict lappend _groups $base [list $idx $n]
}
create_debug_core u_ila_core ila
set _c [get_debug_cores u_ila_core]
set_property C_DATA_DEPTH          8192  $_c
set_property C_TRIGIN_EN           false $_c
set_property C_TRIGOUT_EN          false $_c
set_property C_ADV_TRIGGER         false $_c
set_property C_EN_STRG_QUAL        true  $_c
set_property ALL_PROBE_SAME_MU     true  $_c
set_property ALL_PROBE_SAME_MU_CNT 2     $_c
set_property C_INPUT_PIPE_STAGES   1     $_c
set _clk [get_nets -quiet core_clk]
if {[llength $_clk] != 1} { error "axku5core ILA: core_clk net not found" }
connect_debug_port u_ila_core/clk $_clk
set _k 0
foreach base [lsort [dict keys $_groups]] {
    set members [lsort -integer -index 0 [dict get $_groups $base]]
    set bits {}
    foreach m $members { lappend bits [lindex $m 1] }
    if {$_k > 0} { create_debug_port u_ila_core probe }
    set_property PORT_WIDTH [llength $bits] [get_debug_ports u_ila_core/probe$_k]
    connect_debug_port u_ila_core/probe$_k [get_nets $bits]
    puts "INFO: axku5core ILA probe$_k = [file tail $base] ([llength $bits] bits)"
    incr _k
}
if {[catch {
    set_property C_CLK_INPUT_FREQ_HZ 200000000 [get_debug_cores dbg_hub]
    set_property C_ENABLE_CLK_DIVIDER false    [get_debug_cores dbg_hub]
    connect_debug_port dbg_hub/clk [get_nets ui_clk_w]
} _e]} { puts "WARN: dbg_hub clock setup: $_e" } else { puts "INFO: dbg_hub clocked by ui_clk_w (200 MHz)" }
puts "INFO: axku5core ILA inserted: $_k probes, [llength $_nets] bits, depth 8192"
# Inserted before opt_design (run_synth_then_impl_y2.tcl); opt_design implements the cores.
