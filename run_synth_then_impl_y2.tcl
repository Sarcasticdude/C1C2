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
if {[info exists ::OUT_DIR]} { set OUT_DIR $::OUT_DIR } else { set OUT_DIR $PROJ_DIR/src/vivado_synth_output_a7100t }
set TOP       soc_top_synth_wrapper

## sys_clk_i IOSTANDARD fix
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33"

## core_clk generated-clock from the soft /4 BUFG (slow-clock N=4, 2026-06-07)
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
    -divide_by 8 \
    [get_pins $BUFG_INST/O]
puts "INFO: core_clk = ui_clk / 8 (≈10.16 MHz) created from $BUFG_INST (retargeted /4->/8 2026-06-13 for timing margin on the ROB-PC-CE path)."

## CDC pointer constraints. cdc_fifo_gray uses gray-coded pointers + 2-stage
## synchronizers in the destination domain. Constrain the async hops:
##   - wptr_q (src clk) → wptr_synced* (dst clk):  set_max_delay 12.3 ns
##   - rptr_q (dst clk) → rptr_synced* (src clk):  set_max_delay 12.3 ns
##   - async_data array (no clock) → dst data registers
## All bound by min(T_src, T_dst) — mig_clk period is the floor at ~12.3 ns.
## 2026-06-12 FIX (project_cdc_unconstrained_root_cause_2026_06_12): prior filters
## {wptr_synced_q_reg,rptr_synced_q_reg,async_data_q_reg,i_cdc_fifo_gray_dst}
## matched 0 dst cells -> constraints SILENTLY SKIPPED -> unconstrained CDC ->
## silicon fetch-hang banner blocker. REAL names: i_src/i_dst subhier, sync FFs
## at gen_sync[*].i_sync/reg_q_reg[0], data at i_src/gen_word[*].data_q_reg;
## data dst = the mig clock clk_pll_i (data is captured outside i_dst).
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
} else { puts "ERROR: wptr CDC NOT applied." }
if {[llength $rptr_src] > 0 && [llength $rptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $rptr_src -to $rptr_dst
    set_false_path -hold              -from $rptr_src -to $rptr_dst
    puts "INFO: rptr CDC constraint APPLIED."
} else { puts "ERROR: rptr CDC NOT applied." }
## async_data AW/W/AR: src FIFO data_q (core_clk) -> mig-domain capture (clk_pll_i).
if {[llength $data_src_awwar] > 0 && [llength $data_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $data_src_awwar -to $data_dst
    set_false_path -hold              -from $data_src_awwar -to $data_dst
    puts "INFO: async_data AW/W/AR CDC constraint APPLIED ([llength $data_src_awwar] src cells -> clk_pll_i)."
} else { puts "ERROR: async_data AW/W/AR CDC NOT applied (check cell names)." }
## async_data B/R: src FIFO data_q (mig_clk) -> core-domain capture (core_clk). This
## is the read-data crossing whose UNCONSTRAINED state was the systematic load-data
## high-word corruption. Bound to min period so it settles before the gray-pointer-
## gated read.
if {[llength $data_src_br] > 0 && [llength $data_dst_core] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $data_src_br -to $data_dst_core
    set_false_path -hold              -from $data_src_br -to $data_dst_core
    puts "INFO: async_data B/R CDC constraint APPLIED ([llength $data_src_br] src cells -> core_clk)."
} else { puts "ERROR: async_data B/R CDC NOT applied (check cell names)." }
## NOTE 2026-06-15/-16: the read-direction (mig->core) crossing is now constrained
## PRECISELY via $data_src_br -> core_clk and does NOT recreate the removed 8x
## over-constraint. The removed bug used the UNSPLIT $data_src (which matched BOTH
## the AW/W/AR write FIFOs' core_clk i_src data_q AND the B/R FIFOs) with "-to
## core_clk", clamping genuine core_clk->core_clk paths to 12.3 ns against a ~98 ns
## period. $data_src_br matches ONLY the B/R FIFOs whose i_src data_q is in mig_clk,
## so "-to core_clk" is a real mig_clk->core_clk async hop, not an intra-core path.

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
            puts "INFO: no BSCANE2 clock objects found (Pmod-DTM branch active); relying on datapath max_delay below."
        }
        set bscan_src [get_cells -quiet -hier -filter {NAME =~ *debug_top_inst*tap_u*dtmcs_r_reg*}]
        if {[llength $bscan_src]} {
            set_max_delay -datapath_only -from $bscan_src -to [get_clocks core_clk] 49.23
            set_false_path -hold          -from $bscan_src -to [get_clocks core_clk]
            puts "INFO: BSCAN dtmcs_r -> core_clk bounded to 49.23 ns (datapath-only, slow-clock N=4)."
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

if {[info exists ::ILA_BUILD] && $::ILA_BUILD} {
    catch { set_property SEVERITY {Warning} [get_drc_checks MDRV-1] }
    puts "INFO: MDRV-1 demoted to Warning for ILA build (benign soc_inst/<const0> multi-driver: mark_debug on wb_uart1 nets disabled the wb-decoder const-fold; opt_design resolves it to 0)."
}
puts "INFO: Running opt_design..."
set t0 [clock seconds]
opt_design -directive RuntimeOptimized
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_y2.dcp
report_utilization -file $OUT_DIR/utilization_opt_y2.rpt

# ILA insertion after opt, before place. Set ::ILA_BUILD to 1 to enable.
# Default mode: dbg_sb_* ILA for Issue 18 (2026-06-06, temporary).
# Set ::ILA_TARGET to "icache" to use the original bug-#4 icache ILA.
# Set ::ILA_TARGET to "commit" to use the slow-clock-N4 commit-stage ILA
#   (regfile WE / wdata / ROB complete[*] / ld_q_reg[3] addr / core_halted).
if {[info exists ::ILA_BUILD] && $::ILA_BUILD} {
    set ila_tcl insert_ila_dbg_sb.tcl
    if {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "icache"} {
        set ila_tcl insert_ila_icache.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "commit"} {
        set ila_tcl insert_ila_commit.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "combined"} {
        set ila_tcl insert_ila_combined.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "hw029"} {
        set ila_tcl insert_ila_hw029.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "hw032"} {
        set ila_tcl insert_ila_hw032_amo.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "hw033"} {
        set ila_tcl insert_ila_hw033.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "mmiopath"} {
        set ila_tcl insert_ila_mmiopath.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "migpath"} {
        set ila_tcl insert_ila_migpath.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "coredbg"} {
        set ila_tcl insert_ila_coredbg.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "wander"} {
        set ila_tcl insert_ila_wander.tcl
    }
    puts "INFO: sourcing $ila_tcl"
    source [file normalize [file join [file dirname [info script]] $ila_tcl]]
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

puts "INFO: Writing bitstream..."
set t0 [clock seconds]
write_bitstream -force $OUT_DIR/${TOP}_y2.bit
puts "INFO: write_bitstream done in [expr {[clock seconds]-$t0}]s -> $OUT_DIR/${TOP}_y2.bit"

# 2026-06-08 fix: ALWAYS write_debug_probes after write_bitstream when an ILA
# was inserted. Past builds skipped this, leaving stale/stub LTX in canonical.
# Wrapped in catch so non-ILA builds don't error.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD} {
    if {[catch {write_debug_probes -force $OUT_DIR/${TOP}_y2.ltx} _err]} {
        puts "WARN: write_debug_probes failed: $_err"
    } else {
        puts "INFO: write_debug_probes -> $OUT_DIR/${TOP}_y2.ltx ([file size $OUT_DIR/${TOP}_y2.ltx] bytes)"
    }
}

set elapsed [expr {[clock seconds] - $start_time}]
puts "============================================================"
puts " Y2 full flow (synth+impl+bit) completed in ${elapsed}s"
puts " Routed checkpoint: $OUT_DIR/${TOP}_routed_y2.dcp"
puts " Bitstream:         $OUT_DIR/${TOP}_y2.bit"
puts "============================================================"
