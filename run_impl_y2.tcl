## =============================================================================
## run_impl_y2.tcl — Y2 (dual-clock) implementation flow.
## Opens the Y2 synth checkpoint, asserts the core_clk generated-clock from
## the /3 BUFG divider, declares CDC pointer paths as async, and runs
## opt → place → phys_opt → route → post-route phys_opt.
##
## Y2 topology:
##   - mig_clk = ui_clk (~81 MHz, MIG natural rate). No PLLE2 override.
##   - core_clk = mig_clk / 3 (~27 MHz) via Johnson divider + BUFG in
##     soc_top_synth_wrapper.sv (u_core_clk_bufg/O).
##   - axi_cdc inside axi_intercon.sv bridges xbar's RAM-slave port (core_clk)
##     to the o_ram_* output (mig_clk → axi_mig_id_adapter → MIG).
## =============================================================================

set start_time [clock seconds]
set PROJ_DIR  [file normalize [file dirname [info script]]]
set OUT_DIR   $PROJ_DIR/src/vivado_synth_output_a7100t
set SYNTH_DCP $OUT_DIR/soc_top_synth_wrapper_synth.dcp
set TOP       soc_top_synth_wrapper

if {![file exists $SYNTH_DCP]} {
    puts "ERROR: synth checkpoint not found: $SYNTH_DCP"
    exit 1
}

puts "============================================================"
puts " Concordia-2 SoC Vivado Y2 Implementation"
puts " Synth DCP: $SYNTH_DCP"
puts " OutDir:    $OUT_DIR"
puts "============================================================"

open_checkpoint $SYNTH_DCP

## =============================================================================
## Constraint touch-ups — applied BEFORE opt_design.
## =============================================================================

## ---- (1) sys_clk_i IOSTANDARD fix ----
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33."

## ---- (2) core_clk generated-clock from the soft /3 BUFG ----
## Vivado does NOT auto-infer a generated clock through a fabric divider; the
## constraint must be added explicitly. The BUFG cell is named u_core_clk_bufg
## inside soc_top_synth_wrapper. Period = ui_clk × 3 ≈ 36.92 ns (27 MHz).
set BUFG_CELL "u_core_clk_bufg"
set core_bufg_cells [get_cells -hier -filter "REF_NAME == BUFG && NAME =~ *${BUFG_CELL}*"]
if {[llength $core_bufg_cells] == 0} {
    puts "ERROR: Y2 core-clk BUFG not found (expected name *${BUFG_CELL}*)."
    puts "       Did soc_top_synth_wrapper compile with +define+Y2_DUAL_CLOCK?"
    exit 2
}
set BUFG_INST [lindex $core_bufg_cells 0]
puts "INFO: Y2 core-clk BUFG instance: $BUFG_INST"
create_generated_clock -name core_clk \
    -source [get_pins $BUFG_INST/I] \
    -divide_by 3 \
    [get_pins $BUFG_INST/O]
puts "INFO: core_clk = ui_clk / 3 (≈27 MHz) created from $BUFG_INST."

## ---- (3) CDC pointer-path constraints for axi_cdc ----
## cdc_fifo_gray async hops: wptr crosses src→dst, rptr crosses dst→src,
## async_data is read by the dst-side mux. Bound by min(T_src, T_dst).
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
set async_data [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/async_data_q_reg*"]
set dst_hier_cells [get_cells -quiet -hier -filter "NAME =~ */i_cdc_fifo_gray_*/i_cdc_fifo_gray_dst/*"]
if {[llength $async_data] > 0 && [llength $dst_hier_cells] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $async_data -to $dst_hier_cells
    set_false_path -hold              -from $async_data -to $dst_hier_cells
    puts "INFO: async_data CDC constraint set ([llength $async_data] src cells → [llength $dst_hier_cells] dst cells)."
}

## ---- (4) JTAG ↔ core/mig async clock groups ----
## Auto-detect Pmod soft-DTM (tck_clk_pin exists) vs onboard BSCAN build.
if {[llength [get_clocks -quiet tck_clk_pin]]} {
    set_clock_groups -asynchronous \
        -group [get_clocks tck_clk_pin] \
        -group [get_clocks {clk_pll_i core_clk}]
    puts "INFO: tck_clk_pin async to {clk_pll_i, core_clk}."
} else {
    ## Onboard BSCAN build (USE_FPGA_JTAG): JTAG enters via the dedicated config
    ## TAP / BSCANE2. bscan_tap.sv already synchronizes the DMI enable into
    ## core_clk and holds addr/data stable across the crossing; these exceptions
    ## stop Vivado timing the gated BSCAN clock against core_clk synchronously.
    ## Wrapped in catch{} so a post-synth name mismatch can never abort the flow
    ## — review report_clock_interaction / report_cdc after the run.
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
        ## Quasi-static addr/data crossing (BSCAN TCK domain -> core_clk), bounded
        ## to one core_clk period (~36.92 ns = ui_clk x3).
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

## ---- (5) JTAG PLCK-12 demotion ----
## TCK clock-dedicated-route override in pin-assignment.xdc is intentional
## (see comment block there + CLAUDE.md Issue #28). Demote the cosmetic
## PLCK-12 DRC to ADVISORY (lowest valid Vivado 2018.2 severity — INFO is
## NOT accepted; valid set is ERROR/CRITICAL_WARNING/WARNING/ADVISORY).
set_property SEVERITY {Advisory} [get_drc_checks PLCK-12]
puts "INFO: PLCK-12 demoted to ADVISORY (JTAG TCK fabric-routed by design)."

## ---- (6) Bank-0 configuration voltage ----
## CFGBVS must be VCCO or GND; CONFIG_VOLTAGE must match the actual board
## VCCO. Nexys A7-100T runs bank 0 at 3.3V from the on-board 3.3V supply
## (Digilent reference manual + master XDC). Without these properties,
## DRC CFGBVS-1 fires at route end.
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
puts "INFO: CFGBVS = VCCO, CONFIG_VOLTAGE = 3.3 V (Nexys A7-100T bank 0)."

set_param general.maxThreads 8

## =============================================================================
## Implementation stages
## =============================================================================

puts "INFO: Running opt_design..."
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_y2.dcp
report_utilization -file $OUT_DIR/utilization_opt_y2.rpt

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
report_clocks           -file $OUT_DIR/clocks_routed_y2.rpt
report_drc              -file $OUT_DIR/drc_routed_y2.rpt
report_clock_interaction -file $OUT_DIR/clock_interaction_routed_y2.rpt

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Y2 implementation completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_y2.dcp"
puts " Reports under:     $OUT_DIR/*_y2.rpt"
puts "============================================================"
