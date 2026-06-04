## =============================================================================
## run_impl_y2_sweep.tcl — one implementation strategy of the parallel sweep.
## Opens the shared Y2 synth checkpoint, applies the SAME Y2 + BSCAN constraints
## as run_impl_y2.tcl, then runs opt/place/phys_opt/route/post-phys_opt with
## directives passed in via -tclargs. Each strategy writes to its own dir and
## drops a DONE file with WNS/WHS so the driver can pick the first to close.
##
##   vivado -mode batch -source run_impl_y2_sweep.tcl -tclargs \
##       <strat> <opt_dir> <place_dir> <physopt_dir|none> <route_dir> <postphysopt_dir|none>
## =============================================================================

set STRAT     [lindex $argv 0]
set OPT_DIR   [lindex $argv 1]
set PLACE_DIR [lindex $argv 2]
set PHYS_DIR  [lindex $argv 3]
set ROUTE_DIR [lindex $argv 4]
set POST_DIR  [lindex $argv 5]

set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set SYNTH_DCP $OUT_DIR/soc_top_synth_wrapper_synth.dcp
set TOP       soc_top_synth_wrapper
set SDIR      $OUT_DIR/sweep/$STRAT
file mkdir $SDIR

if {![file exists $SYNTH_DCP]} { puts "ERROR: synth dcp missing: $SYNTH_DCP"; exit 1 }

puts "============================================================"
puts " SWEEP strategy '$STRAT': opt=$OPT_DIR place=$PLACE_DIR phys=$PHYS_DIR route=$ROUTE_DIR post=$POST_DIR"
puts "============================================================"

open_checkpoint $SYNTH_DCP
set_param general.maxThreads 8

## ---- Constraints (identical to run_impl_y2.tcl sections 1-6) ----
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]

set BUFG_CELL "u_core_clk_bufg"
set core_bufg_cells [get_cells -hier -filter "REF_NAME == BUFG && NAME =~ *${BUFG_CELL}*"]
if {[llength $core_bufg_cells] == 0} { puts "ERROR: core_clk BUFG not found"; exit 2 }
set BUFG_INST [lindex $core_bufg_cells 0]
create_generated_clock -name core_clk -source [get_pins $BUFG_INST/I] -divide_by 3 [get_pins $BUFG_INST/O]

set min_period_ns 12.3
set wptr_src [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/wptr_q_reg*"]
set rptr_src [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/rptr_q_reg*"]
set wptr_dst [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/wptr_synced_q_reg*"]
set rptr_dst [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/rptr_synced_q_reg*"]
if {[llength $wptr_src] > 0 && [llength $wptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $wptr_src -to $wptr_dst
    set_false_path -hold              -from $wptr_src -to $wptr_dst
}
if {[llength $rptr_src] > 0 && [llength $rptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $rptr_src -to $rptr_dst
    set_false_path -hold              -from $rptr_src -to $rptr_dst
}
set async_data [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/async_data_q_reg*"]
set dst_hier_cells [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/i_cdc_fifo_gray_dst/*"]
if {[llength $async_data] > 0 && [llength $dst_hier_cells] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $async_data -to $dst_hier_cells
    set_false_path -hold              -from $async_data -to $dst_hier_cells
}

## JTAG ↔ core/mig async clock groups — Pmod (tck_clk_pin) vs onboard BSCAN.
if {[llength [get_clocks -quiet tck_clk_pin]]} {
    set_clock_groups -asynchronous -group [get_clocks tck_clk_pin] \
        -group [get_clocks {clk_pll_i core_clk}]
} else {
    if {[catch {
        # Vivado does NOT auto-create a clock on the BSCANE2 TCK; the fixed
        # bscan_tap latches dtmcs_r on its NEGEDGE, so we must define it. ~15 MHz.
        set i 0
        foreach p [get_pins -quiet -hier -filter {REF_NAME==BSCANE2 && (REF_PIN_NAME==TCK || REF_PIN_NAME==UPDATE)}] {
            create_clock -name bscan_clk_$i -period 66.667 $p
            incr i
        }
        set bscan_clks [get_clocks -quiet bscan_clk_*]
        if {[llength $bscan_clks]} {
            set_clock_groups -asynchronous -group $bscan_clks \
                -group [get_clocks -include_generated_clocks {core_clk clk_pll_i}]
            puts "INFO: created $i BSCAN TCK clock(s), async to {core_clk, clk_pll_i}."
        } else {
            puts "WARNING: no BSCANE2 TCK pins found; JTAG paths unconstrained."
        }
        # Toggle CDC (req/ack toggles + dtmcs_r data) crossing into core_clk.
        set bscan_src [get_cells -quiet -hier -filter \
            {NAME =~ *tap_u*dtmcs_r_reg* || NAME =~ *tap_u*req_tgl* || NAME =~ *tap_u*ack_tgl*}]
        if {[llength $bscan_src]} {
            set_max_delay -datapath_only -from $bscan_src -to [get_clocks core_clk] 36.92
            set_false_path -hold          -from $bscan_src -to [get_clocks core_clk]
        }
    } emsg]} { puts "WARNING: BSCAN CDC setup: $emsg" }
}

set_property SEVERITY {Advisory} [get_drc_checks PLCK-12]
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]

## ---- Implementation with per-strategy directives ----
proc stamp {msg t0} { puts "INFO: $msg in [expr {[clock seconds]-$t0}]s" }

set t0 [clock seconds]; opt_design   -directive $OPT_DIR;   stamp "opt_design"   $t0
set t0 [clock seconds]; place_design -directive $PLACE_DIR; stamp "place_design" $t0
if {$PHYS_DIR ne "none"} { set t0 [clock seconds]; phys_opt_design -directive $PHYS_DIR; stamp "phys_opt(post-place)" $t0 }
set t0 [clock seconds]; route_design -directive $ROUTE_DIR; stamp "route_design" $t0
if {$POST_DIR ne "none"} { set t0 [clock seconds]; phys_opt_design -directive $POST_DIR; stamp "phys_opt(post-route)" $t0 }

## ---- Timing + reports ----
set wns [get_property SLACK [lindex [get_timing_paths -delay_type max -nworst 1 -max_paths 1] 0]]
set whs [get_property SLACK [lindex [get_timing_paths -delay_type min -nworst 1 -max_paths 1] 0]]
puts "RESULT: strat=$STRAT WNS=$wns WHS=$whs"
report_timing_summary -file $SDIR/timing_summary.rpt
report_drc            -file $SDIR/drc.rpt
write_checkpoint -force $SDIR/${TOP}_routed.dcp

## ---- Bitstream (write regardless; driver picks the first timing-clean one) ----
set bitok 0
if {[catch { write_bitstream -force $SDIR/${TOP}.bit } be]} {
    puts "WARNING: write_bitstream failed for $STRAT: $be"
} else { set bitok 1 }

## ---- DONE sentinel: WNS WHS BITOK ----
set fh [open $SDIR/DONE w]
puts $fh "$wns $whs $bitok"
close $fh
puts "INFO: strategy '$STRAT' finished: WNS=$wns WHS=$whs bit=$bitok"
