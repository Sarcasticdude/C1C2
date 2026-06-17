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

## Documented Vivado warning suppressions (hw020_clean / zero-warning policy).
## Sourced as TCL since set_msg_config is not supported inside XDC files.
## See PARALLEL/findings/warning_audit_hw020.md.
source $PROJ_DIR/src/soc/warning_waivers.tcl

## =============================================================================
## Constraint touch-ups — applied BEFORE opt_design.
## =============================================================================

## ---- (1) sys_clk_i IOSTANDARD fix ----
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33."

## ---- (2) core_clk generated-clock from the soft /4 BUFG ----
## Vivado does NOT auto-infer a generated clock through a fabric divider; the
## constraint must be added explicitly. The BUFG cell is named u_core_clk_bufg
## inside soc_top_synth_wrapper. Period = ui_clk × 4 ≈ 49.23 ns (20.3125 MHz).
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
    -divide_by 4 \
    [get_pins $BUFG_INST/O]
puts "INFO: core_clk = ui_clk / 4 (≈20.31 MHz) created from $BUFG_INST."

## ---- (3) CDC pointer/data-path constraints for axi_cdc ----
## cdc_fifo_gray async hops (PULP recipe: bound to min(T_src,T_dst); see
## project_cdc_unconstrained_root_cause_2026_06_12). 2026-06-12 FIX: the prior
## filters {wptr_synced_q_reg, rptr_synced_q_reg, async_data_q_reg,
## i_cdc_fifo_gray_dst} matched 0 dst cells (build log "wptr_dst=0") so the
## constraints were SILENTLY SKIPPED -> unconstrained CDC -> silicon fetch hang
## (banner blocker). REAL post-synth names: pointers under i_src/ & i_dst/,
## sync FFs at i_dst|i_src/gen_sync[*].i_sync/reg_q_reg[0], data at
## i_src/gen_word[*].data_q_reg; dst clock = clk_pll_i (mig ui_clk).
set min_period_ns 12.3
set wptr_src [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*/i_src/wptr_q_reg*"]
set wptr_dst [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*/i_dst/gen_sync*i_sync/reg_q_reg\[0\]"]
set rptr_src [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*/i_dst/rptr_q_reg*"]
set rptr_dst [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*/i_src/gen_sync*i_sync/reg_q_reg\[0\]"]
## async_data split by AXI channel (Agent D H1, 2026-06-16). In cdc_fifo_gray the
## payload `data_q` lives in i_src and is captured (via the dst spill_register) in
## the DESTINATION clock domain of THAT FIFO. axi_cdc.sv wires the five FIFOs as:
##   AW/W/AR : src_clk=core_clk, dst_clk=mig_clk  -> data crosses core_clk->mig_clk
##             (data_q in core_clk; capture in clk_pll_i)  => constrain -to clk_pll_i
##   B /R    : src_clk=mig_clk,  dst_clk=core_clk -> data crosses mig_clk->core_clk
##             (data_q in mig_clk; capture in core_clk)    => constrain -to core_clk
## The OLD single `-to clk_pll_i` for ALL data_q left the B/R (mig->core) data
## crossing effectively UNCONSTRAINED (its real capture flop is in core_clk, so a
## clk_pll_i target matched no timing path) — the systematic load-data high-word
## corruption. Splitting by FIFO instance keeps the AW/W/AR data_q (core_clk i_src)
## OUT of any "-to core_clk" set, so it does NOT recreate the removed 8x
## core_clk->core_clk over-constraint (that bug came from B/R+AW/W/AR being lumped).
set data_src_awwar [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_aw/i_src/gen_word*data_q_reg* || NAME =~ *i_cdc_fifo_gray_w/i_src/gen_word*data_q_reg* || NAME =~ *i_cdc_fifo_gray_ar/i_src/gen_word*data_q_reg*"]
set data_src_br    [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_b/i_src/gen_word*data_q_reg* || NAME =~ *i_cdc_fifo_gray_r/i_src/gen_word*data_q_reg*"]
set data_dst       [get_clocks -quiet clk_pll_i]
set data_dst_core  [get_clocks -quiet core_clk]
puts "INFO: CDC cells: wptr_src=[llength $wptr_src] wptr_dst=[llength $wptr_dst] rptr_src=[llength $rptr_src] rptr_dst=[llength $rptr_dst] data_src_awwar=[llength $data_src_awwar] data_src_br=[llength $data_src_br]"
if {[llength $wptr_src] > 0 && [llength $wptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $wptr_src -to $wptr_dst
    set_false_path -hold              -from $wptr_src -to $wptr_dst
    puts "INFO: wptr CDC constraint APPLIED."
} else { puts "ERROR: wptr CDC NOT applied (check cell names)." }
if {[llength $rptr_src] > 0 && [llength $rptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $rptr_src -to $rptr_dst
    set_false_path -hold              -from $rptr_src -to $rptr_dst
    puts "INFO: rptr CDC constraint APPLIED."
} else { puts "ERROR: rptr CDC NOT applied (check cell names)." }
if {[llength $data_src_awwar] > 0 && [llength $data_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $data_src_awwar -to $data_dst
    set_false_path -hold              -from $data_src_awwar -to $data_dst
    puts "INFO: async_data AW/W/AR CDC constraint APPLIED ([llength $data_src_awwar] src cells -> clk_pll_i)."
} else { puts "ERROR: async_data AW/W/AR CDC NOT applied (check cell names)." }
if {[llength $data_src_br] > 0 && [llength $data_dst_core] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $data_src_br -to $data_dst_core
    set_false_path -hold              -from $data_src_br -to $data_dst_core
    puts "INFO: async_data B/R CDC constraint APPLIED ([llength $data_src_br] src cells -> core_clk)."
} else { puts "ERROR: async_data B/R CDC NOT applied (check cell names)." }
## NOTE 2026-06-15/-16: the read-direction (mig->core) data crossing is now
## constrained PRECISELY via $data_src_br -> core_clk. This does NOT recreate the
## removed 8x over-constraint: that bug used the unsplit $data_src (which included
## the AW/W/AR write FIFOs' core_clk i_src data_q) with "-to core_clk", clamping
## genuine core_clk->core_clk paths to 12.3 ns against a ~98 ns period. $data_src_br
## matches ONLY the B/R FIFOs whose i_src data_q is in mig_clk, so "-to core_clk" is
## a real mig_clk->core_clk async hop, not an intra-core path.

## ---- (3b) CDC: init_calib_complete (ui_clk) -> y2_core_rst_sync[0] (core_clk) ----
## 2026-06-08 silicon-root-cause fix: this CDC was missing constraints, so
## Vivado timed it as a synchronous ui_clk->core_clk path. Tight setup/hold
## was unmet on silicon, leaving the sync chain stuck at 0 -> core_reset_n=0
## -> core permanently in reset (verified by DEEP-C ILA capturing
## y2_core_rst_sync[3]=0 across 1024 samples while all upstream conditions
## (mmcm_locked=1, init_calib_complete=1, ui_clk_sync_rst=0) were green).
set rst_sync_src [get_pins -quiet -hier -filter "NAME =~ *u_mig_7series_0/*init_calib_complete*"]
set rst_sync_dst [get_pins -quiet -hier -filter "NAME =~ y2_core_rst_sync_reg[0]/D"]
if {[llength $rst_sync_src] == 0} {
    set rst_sync_src [get_nets  -quiet -hier -filter "NAME =~ *init_calib_complete*"]
}
if {[llength $rst_sync_src] > 0 && [llength $rst_sync_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $rst_sync_src -to $rst_sync_dst
    set_false_path -hold              -from $rst_sync_src -to $rst_sync_dst
    puts "INFO: y2_core_rst_sync CDC constraint set (init_calib_complete -> sync[0])."
} else {
    puts "WARN: y2_core_rst_sync CDC src/dst not found — skipped (verify post-impl)."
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
            puts "INFO: no BSCANE2 clock objects found (Pmod-DTM branch active); relying on datapath max_delay below."
        }
        ## Quasi-static addr/data crossing (BSCAN TCK domain -> core_clk), bounded
        ## to one core_clk period (~49.23 ns = ui_clk x4, slow-clock N=4).
        set bscan_src [get_cells -quiet -hier -filter {NAME =~ *debug_top_inst*tap_u*dtmcs_r_reg*}]
        if {[llength $bscan_src]} {
            set_max_delay -datapath_only -from $bscan_src -to [get_clocks core_clk] 49.23
            set_false_path -hold          -from $bscan_src -to [get_clocks core_clk]
            puts "INFO: BSCAN dtmcs_r -> core_clk bounded to 49.23 ns (datapath-only)."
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
