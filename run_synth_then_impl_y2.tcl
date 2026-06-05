## ====================================================================
## run_synth_then_impl_y2.tcl — Y2 (dual-clock) full flow in one Vivado
## invocation. Sources run_synthesis_y2.tcl (which sets +define+Y2_DUAL_CLOCK
## and skips the 50 MHz period override) then runs opt → place → phys_opt
## → route → post-route phys_opt with the core_clk + CDC constraints.
## ====================================================================

set start_time [clock seconds]

## Step 1: synth via the Y2 script
source [file normalize [file join [file dirname [info script]] run_synthesis_y2.tcl]]

## Step 2: implementation tail
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set TOP       soc_top_synth_wrapper

## sys_clk_i IOSTANDARD fix
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33"

## core_clk generated-clock from the soft /3 BUFG
set BUFG_CELL "u_core_clk_bufg"
set core_bufg_cells [get_cells -hier -filter "REF_NAME == BUFG && NAME =~ *${BUFG_CELL}*"]
if {[llength $core_bufg_cells] == 0} {
    puts "ERROR: Y2 core-clk BUFG not found (expected name *${BUFG_CELL}*)."
    exit 2
}
set BUFG_INST [lindex $core_bufg_cells 0]
puts "INFO: Y2 core-clk BUFG instance: $BUFG_INST"
create_generated_clock -name core_clk \
    -source [get_pins $BUFG_INST/I] \
    -divide_by 3 \
    [get_pins $BUFG_INST/O]
puts "INFO: core_clk = ui_clk / 3 (≈27 MHz) created from $BUFG_INST."

## CDC pointer constraints. cdc_fifo_gray uses gray-coded pointers + 2-stage
## synchronizers in the destination domain. Constrain the async hops:
##   - wptr_q (src clk) → wptr_synced* (dst clk):  set_max_delay 12.3 ns
##   - rptr_q (dst clk) → rptr_synced* (src clk):  set_max_delay 12.3 ns
##   - async_data array (no clock) → dst data registers
## All bound by min(T_src, T_dst) — mig_clk period is the floor at ~12.3 ns.
set min_period_ns 12.3
set wptr_src [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/wptr_q_reg*"]
set rptr_src [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/rptr_q_reg*"]
set wptr_dst [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/wptr_synced_q_reg*"]
set rptr_dst [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/rptr_synced_q_reg*"]
puts "INFO: CDC cells: wptr_src=[llength $wptr_src] rptr_src=[llength $rptr_src] wptr_dst=[llength $wptr_dst] rptr_dst=[llength $rptr_dst]"
if {[llength $wptr_src] > 0 && [llength $wptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $wptr_src -to $wptr_dst
    set_false_path -hold              -from $wptr_src -to $wptr_dst
    puts "INFO: wptr CDC constraint set."
}
if {[llength $rptr_src] > 0 && [llength $rptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $rptr_src -to $rptr_dst
    set_false_path -hold              -from $rptr_src -to $rptr_dst
    puts "INFO: rptr CDC constraint set."
}
## async_data: each entry stays in the src domain; the dst-side mux reads it
## bound by the gray pointer synchronizer. Constrain async_data → any cell
## inside the cdc_fifo_gray_dst hierarchy.
set async_data [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/async_data_q_reg*"]
set dst_hier_cells [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/i_cdc_fifo_gray_dst/*"]
if {[llength $async_data] > 0 && [llength $dst_hier_cells] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $async_data -to $dst_hier_cells
    set_false_path -hold              -from $async_data -to $dst_hier_cells
    puts "INFO: async_data CDC constraint set ([llength $async_data] src cells → [llength $dst_hier_cells] dst cells)."
}

## JTAG ↔ core/mig async clock groups
## Auto-detect Pmod soft-DTM (tck_clk_pin exists) vs onboard BSCAN build.
if {[llength [get_clocks -quiet tck_clk_pin]]} {
    set_clock_groups -asynchronous \
        -group [get_clocks tck_clk_pin] \
        -group [get_clocks {clk_pll_i core_clk}]
    puts "INFO: tck_clk_pin async to {clk_pll_i, core_clk}."
} else {
    ## Onboard BSCAN build (USE_FPGA_JTAG) — see run_impl_y2.tcl for rationale.
    if {[catch {
        set bscan_clks [get_clocks -quiet -of_objects \
            [get_pins -quiet -hier -filter {NAME =~ *BSCANE2*/TCK || NAME =~ *BSCANE2*/DRCK}]]
        if {[llength $bscan_clks]} {
            set_clock_groups -asynchronous \
                -group $bscan_clks \
                -group [get_clocks {clk_pll_i core_clk}]
            puts "INFO: BSCAN clocks async to {clk_pll_i, core_clk}: [get_property NAME $bscan_clks]"
        } else {
            puts "WARNING: no BSCANE2 clock objects found; relying on datapath max_delay below."
        }
        set bscan_src [get_cells -quiet -hier -filter {NAME =~ *debug_top_inst*tap_u*dtmcs_r_reg*}]
        if {[llength $bscan_src]} {
            set_max_delay -datapath_only -from $bscan_src -to [get_clocks core_clk] 36.92
            set_false_path -hold          -from $bscan_src -to [get_clocks core_clk]
            puts "INFO: BSCAN dtmcs_r -> core_clk bounded to 36.92 ns (datapath-only)."
        } else {
            puts "WARNING: BSCAN dtmcs_r cells not found by glob; adjust hierarchy filter."
        }
    } emsg]} {
        puts "WARNING: BSCAN CDC setup issue: $emsg"
        puts "WARNING: review timing (report_clock_interaction) — JTAG paths may be unconstrained."
    }
}

## JTAG PLCK-12 demotion — TCK fabric-routed by design (see pin-assignment.xdc
## comment block + CLAUDE.md Issue #28). Vivado 2018.2 valid severities:
## ERROR / CRITICAL_WARNING / WARNING / ADVISORY (INFO is NOT accepted).
set_property SEVERITY {Advisory} [get_drc_checks PLCK-12]
puts "INFO: PLCK-12 demoted to ADVISORY (JTAG TCK fabric-routed by design)."

## Bank-0 configuration voltage. Nexys A7-100T runs bank 0 at 3.3V from the
## on-board supply (Digilent reference manual + master XDC). Without these,
## DRC CFGBVS-1 fires at route end.
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
puts "INFO: CFGBVS = VCCO, CONFIG_VOLTAGE = 3.3 V (Nexys A7-100T bank 0)."

set_param general.maxThreads 8

puts "INFO: Running opt_design..."
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_y2.dcp
report_utilization -file $OUT_DIR/utilization_opt_y2.rpt

# Bug-#4 ILA: insert icache-fetch ILA after opt, before place (gated ::ILA_BUILD).
if {[info exists ::ILA_BUILD] && $::ILA_BUILD} {
    source [file normalize [file join [file dirname [info script]] insert_ila_icache.tcl]]
    write_checkpoint -force $OUT_DIR/${TOP}_opt_ila_y2.dcp
}

puts "INFO: Running place_design..."
set t0 [clock seconds]
place_design -directive Default
puts "INFO: place_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_placed_y2.dcp
report_utilization     -file $OUT_DIR/utilization_placed_y2.rpt
report_timing_summary  -file $OUT_DIR/timing_summary_placed_y2.rpt

puts "INFO: Running phys_opt_design AggressiveExplore (post-place)..."
set t0 [clock seconds]
phys_opt_design -directive AggressiveExplore
puts "INFO: phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_physopt_y2.dcp
report_timing_summary  -file $OUT_DIR/timing_summary_physopt_y2.rpt

puts "INFO: Running route_design..."
set t0 [clock seconds]
route_design -directive Default
puts "INFO: route_design done in [expr {[clock seconds]-$t0}]s"

puts "INFO: Running post-route phys_opt_design AggressiveExplore..."
set t0 [clock seconds]
phys_opt_design -directive AggressiveExplore
puts "INFO: post-route phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_routed_y2.dcp
report_utilization      -file $OUT_DIR/utilization_routed_y2.rpt
report_timing_summary   -file $OUT_DIR/timing_summary_routed_y2.rpt
report_timing -nworst 10 -setup -file $OUT_DIR/timing_worst_setup_routed_y2.rpt
report_drc              -file $OUT_DIR/drc_routed_y2.rpt
report_clock_interaction -file $OUT_DIR/clock_interaction_routed_y2.rpt

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Y2 full flow (synth+impl) completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_y2.dcp"
puts "============================================================"
