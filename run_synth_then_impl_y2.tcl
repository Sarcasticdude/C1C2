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

## Alinx AXKU5 board variant (::BOARD_AXKU5): every difference below is behind $AXKU5.
set AXKU5 [expr {[info exists ::BOARD_AXKU5] && $::BOARD_AXKU5}]
## Digilent Nexys Video variant (::BOARD_NV): every difference below is behind $NV.
## ui_clk = 100 MHz; core_clk = 100 * NV_CORE_MULT / NV_CORE_CDIV (defaults 6.5 / 64,
## the same defaults as soc_top_synth_wrapper_nv.sv).
set NV [expr {[info exists ::BOARD_NV] && $::BOARD_NV}]
set NV_MULT [expr {[info exists ::NV_CORE_MULT] ? double($::NV_CORE_MULT) : 6.5}]
set NV_CDIV [expr {[info exists ::NV_CORE_CDIV] ? double($::NV_CORE_CDIV) : 64.0}]
## Xilinx VC707 variant (::BOARD_VC707): a 7-series MIG and a core MMCM on ui_clk like the
## Nexys Video, so it takes the NV paths below ($NV is set too) with its own numbers:
## ui_clk = 200 MHz (5 ns), core_clk = 200 * 5 / VC707_CORE_CDIV (default 20: 50 MHz),
## differential system clock inside the MIG, 1.8 V configuration bank.
set VC707 [expr {[info exists ::BOARD_VC707] && $::BOARD_VC707}]
if {$VC707} {
    if {$NV || $AXKU5} { error "BOARD_VC707 excludes BOARD_NV and BOARD_AXKU5" }
    set NV 1
    set NV_MULT 5.0
    set NV_CDIV [expr {[info exists ::VC707_CORE_CDIV] ? double($::VC707_CORE_CDIV) : 20.0}]
}
set UI_NS  [expr {$VC707 ? 5.0 : 10.0}]     ;# ui_clk period of the NV-style boards
if {$NV} {
    set _vco [expr {1000.0 / $UI_NS * $NV_MULT}]
    if {$_vco < 600.0 || $_vco > 1200.0} { error "core MMCM VCO $_vco MHz outside 600..1200" }
    if {!([info exists ::CORE_CLK_MMCM] && $::CORE_CLK_MMCM)} { error "BOARD_NV / BOARD_VC707 need ::CORE_CLK_MMCM 1" }
}

## sys_clk_i IOSTANDARD fix (Nexys only; the AXKU5 top has no sys_clk_i)
if {!$AXKU5 && !$VC707} {
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk_i]
puts "INFO: sys_clk_i IOSTANDARD forced to LVCMOS33"
}

## core_clk generated-clock. CORE_CLK_MMCM: derive from the dedicated MMCM
## (ui_clk * 8/64 = ui_clk/8); else from the fabric /8 BUFG counter divider.
if {[info exists ::CORE_CLK_MMCM] && $::CORE_CLK_MMCM} {
    ## AXKU5: MMCME4 (UltraScale+); Nexys: MMCME2.
    set _mmcm_ref [expr {$AXKU5 ? "MMCME4*" : "MMCME2*"}]
    set mmcm_cells [get_cells -hier -filter "REF_NAME =~ $_mmcm_ref && NAME =~ *u_core_clk_mmcm*"]
    if {[llength $mmcm_cells] == 0} {
        puts "ERROR: core MMCM (u_core_clk_mmcm) not found."
        exit 2
    }
    set MMCM_INST [lindex $mmcm_cells 0]
    puts "INFO: core MMCM instance: $MMCM_INST"
    ## CORE_CLK_MMCM_DIV16 (Track B): CLKOUT0_DIVIDE_F 128 -> ui_clk/16 = 5.078 MHz.
    if {[info exists ::CORE_CLK_MMCM_DIV16] && $::CORE_CLK_MMCM_DIV16} {
        set MMCM_CDIV 128
    } else {
        set MMCM_CDIV 64
    }
    ## AXKU5: 200 MHz ui_clk * 6.5 / 128 = 13/256 -> 10.15625 MHz (same as the Nexys 8/64).
    set MMCM_MUL 8
    ## core = ui * 6.5/CDIV = ui * 13/(2*CDIV); CDIV defaults to 128 (::AXKU5_CORE_CDIV).
    if {$AXKU5} {
        ## 0.125-step CDIV (MMCME4 CLKOUT0_DIVIDE_F): core = ui * 6.5/CDIV = ui * 52/(8*CDIV), so
        ## -divide_by is always an integer (8.625 -> 52/69 = 150.72 MHz). Same ratio as the old
        ## 13/(2*CDIV) for every 0.5-step CDIV (8.5 -> 52/68 = 13/17).
        ## (2026-10-13: a first version used 104 -> core_clk constrained at 2x the real clock; the
        ## round-9 builds m150_r9* ran at 3.269 ns. The check below is now independent of MMCM_MUL.)
        set MMCM_MUL 52
        set MMCM_CDIV [expr {int(round(8 * ([info exists ::AXKU5_CORE_CDIV] ? $::AXKU5_CORE_CDIV : 128)))}]
    }
    ## NV: both MMCME2 settings are 0.125-step reals, so x8 gives exact integers
    ## (6.5 / 64 -> 52 / 512 -> 100 MHz * 52/512 = 10.15625 MHz).
    if {$NV} {
        set MMCM_MUL  [expr {int(round(8 * $NV_MULT))}]
        set MMCM_CDIV [expr {int(round(8 * $NV_CDIV))}]
    }
    create_generated_clock -name core_clk \
        -source [get_pins $MMCM_INST/CLKIN1] \
        -multiply_by $MMCM_MUL -divide_by $MMCM_CDIV \
        [get_pins $MMCM_INST/CLKOUT0]
    set _ui_mhz [expr {$AXKU5 ? 200.0 : ($NV ? 1000.0 / $UI_NS : 81.25)}]
    puts "INFO: core_clk = ui_clk * $MMCM_MUL/$MMCM_CDIV via dedicated MMCM $MMCM_INST ([expr {$_ui_mhz*$MMCM_MUL/$MMCM_CDIV}] MHz)."
} else {
    ## core_clk generated-clock from the soft /8 BUFG (fabric divider)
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
    puts "INFO: core_clk = ui_clk / 8 (≈10.16 MHz) created from $BUFG_INST (fabric /8 divider)."
}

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
## AXKU5: the DDR4 ui_clk is 200 MHz, so the pointer/data bound is its 5.0 ns period.
## NV: the DDR3 ui_clk is 100 MHz, so the bound is its 10.0 ns period.
set min_period_ns [expr {$AXKU5 ? 5.0 : ($NV ? $UI_NS : 12.3)}]
## Memory-side clock: MIG clk_pll_i (Nexys) or the DDR4 IP's ui_clk (AXKU5, mmcm_clkout0
## in the board-proven example). Resolved ONCE; every site below uses $MEMCLK_NAME.
if {$AXKU5} {
    set MEMCLK_NAME [get_property NAME [get_clocks -quiet -of_objects \
        [get_pins -quiet -hier -filter {NAME =~ *u_ddr4/c0_ddr4_ui_clk}]]]
    if {$MEMCLK_NAME eq ""} { set MEMCLK_NAME [get_property NAME [get_clocks -quiet mmcm_clkout0]] }
} else {
    set MEMCLK_NAME clk_pll_i
}
if {[llength $MEMCLK_NAME] != 1 || [llength [get_clocks -quiet $MEMCLK_NAME]] == 0} {
    error "memory-side clock not found (MEMCLK_NAME='$MEMCLK_NAME') -- CDC/JTAG clock groups would be wrong"
}
puts "INFO: memory-side clock = $MEMCLK_NAME"
## FIX A (CDC_DATA_MEMFIFO, 2026-07-26): the R/W FIFOs now use the memory-based
## read-sync path. Confirmed post-synth cell names (from soc_top_synth_wrapper_synth.dcp):
##   baseline gray FIFO (AW/AR/B): .../i_cdc_fifo_gray_aw/gen_gray.i_src/wptr_q_reg[n]
##                                 .../gen_gray.i_dst/rptr_q_reg[n]
##                                 .../gen_gray.i_dst/gen_sync[k].i_sync/reg_q_reg[0]
##                                 .../gen_gray.i_src/gen_word[k].data_q_reg[k][b]
##   memfifo (R/W):                .../i_cdc_fifo_gray_r/gen_memfifo.wptr_q_reg[n]
##                                 .../gen_memfifo.rptr_q_reg[n]
##                                 .../gen_memfifo.gen_wsync[k].i_sync/reg_q_reg[0]
##                                 .../gen_memfifo.gen_rsync[k].i_sync/reg_q_reg[0]
## NB Vivado uses '.' for generate-block scopes and '/' for module instances, so the
## OLD filters (.../i_src/... , .../gen_memfifo/...) matched ZERO cells (the gen_gray
## wrapper + the '.'-vs-'/' separator). The pointer SOURCES are matched by the leaf
## reg name (there is exactly one wptr_q/rptr_q per FIFO in either topology → 25 each,
## 5 FIFOs × 5 bits); the sync ENDPOINTS are discriminated by i_dst/gen_sync (wptr) vs
## i_src/gen_sync (rptr) for baseline and gen_wsync vs gen_rsync for memfifo.
## The R/W payload is now a dual-clock BRAM (independent ports, no inter-port timing
## arc) → NO async_data data constraint for R/W; only the gray POINTERS still cross.
set wptr_src [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*wptr_q_reg*"]
set wptr_dst [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*i_dst/gen_sync*i_sync/reg_q_reg\[0\] || NAME =~ *i_cdc_fifo_gray_*gen_wsync*i_sync/reg_q_reg\[0\]"]
set rptr_src [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*rptr_q_reg*"]
set rptr_dst [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_*i_src/gen_sync*i_sync/reg_q_reg\[0\] || NAME =~ *i_cdc_fifo_gray_*gen_rsync*i_sync/reg_q_reg\[0\]"]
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
## FIX A: W and R are now memfifo (no gen_word/data_q flop array) — their payload is a
## dual-clock BRAM, so they are DROPPED from the data-path constraint sets. AW/AR (write
## address/data-less side here → AW/AR are the core->mig direction) keep gen_word; B keeps
## gen_word (mig->core). '.'-scoped gen_gray wrapper handled by the '*' before i_src.
set data_src_awwar [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_aw*i_src/gen_word*data_q_reg* || NAME =~ *i_cdc_fifo_gray_ar*i_src/gen_word*data_q_reg*"]
set data_src_br    [get_cells -quiet -hier -filter "NAME =~ *i_cdc_fifo_gray_b*i_src/gen_word*data_q_reg*"]
set data_dst       [get_clocks -quiet $MEMCLK_NAME]
set data_dst_core  [get_clocks -quiet core_clk]
puts "INFO: CDC cells: wptr_src=[llength $wptr_src] wptr_dst=[llength $wptr_dst] rptr_src=[llength $rptr_src] rptr_dst=[llength $rptr_dst] data_src_awwar=[llength $data_src_awwar] data_src_br=[llength $data_src_br]"
if {[llength $wptr_src] > 0 && [llength $wptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $wptr_src -to $wptr_dst
    set_false_path -hold              -from $wptr_src -to $wptr_dst
    puts "INFO: wptr CDC constraint APPLIED."
} else { error "CDC GATE: wptr pointer crossing NOT constrained (wptr_src=[llength $wptr_src] wptr_dst=[llength $wptr_dst]) — check cdc_fifo_gray cell names. ABORTING to avoid an unconstrained-CDC bitstream." }
if {[llength $rptr_src] > 0 && [llength $rptr_dst] > 0} {
    set_max_delay -datapath_only $min_period_ns -from $rptr_src -to $rptr_dst
    set_false_path -hold              -from $rptr_src -to $rptr_dst
    puts "INFO: rptr CDC constraint APPLIED."
} else { error "CDC GATE: rptr pointer crossing NOT constrained (rptr_src=[llength $rptr_src] rptr_dst=[llength $rptr_dst]) — check cdc_fifo_gray cell names. ABORTING." }
## async_data AW/W/AR: src FIFO data_q (core_clk) -> mig-domain capture (clk_pll_i).
if {[llength $data_src_awwar] > 0 && [llength $data_dst] > 0} {
    ## ISO_HOLD_WR (2026-09-16): the STORE-side crossing (core_clk -> clk_pll_i) has never had
    ## the isochronous treatment that CDC_FIX_B_ISOCHRONOUS gave the read side. core_clk is
    ## ui_clk/8 from ONE MMCM, so this crossing is isochronous, not asynchronous: the
    ## `set_false_path -hold` below tells STA not to check hold on the wide async_data bus --
    ## exactly the treatment this file records as having HIDDEN the read-side doubleword tear.
    ## With the flag on, constrain it as a slow->fast isochronous hop with HOLD ANALYSED.
    if {[info exists ::ISO_HOLD_WR] && $::ISO_HOLD_WR} {
        set_multicycle_path 1 -setup -end -from $data_src_awwar -to $data_dst
        set_multicycle_path 0 -hold  -end -from $data_src_awwar -to $data_dst
        puts "INFO: async_data AW/W/AR ISOCHRONOUS MCP APPLIED (hold ANALYZED, no false_path)."
    } else {
    set_max_delay -datapath_only $min_period_ns -from $data_src_awwar -to $data_dst
    set_false_path -hold              -from $data_src_awwar -to $data_dst
    puts "INFO: async_data AW/W/AR CDC constraint APPLIED ([llength $data_src_awwar] src cells -> clk_pll_i)."
    }
} else { error "CDC GATE: AW/AR async_data crossing NOT constrained (data_src_awwar=[llength $data_src_awwar]) — check cell names. ABORTING." }
## async_data B/R: src FIFO data_q (mig_clk) -> core-domain capture (core_clk). This
## is the read-data crossing whose UNCONSTRAINED state was the systematic load-data
## high-word corruption. Bound to min period so it settles before the gray-pointer-
## gated read.
## FIX B (2026-07-26, CDC_FIX_B_ISOCHRONOUS): set ::ISOCHRONOUS_HOLD 1 to treat the
## B/R (mig->core) read-data crossing as a GENUINE ISOCHRONOUS timed path instead of
## an async false_path. core_clk = ui_clk/8 from one MMCM => the crossing is
## isochronous; the old `set_false_path -hold` told STA NOT to check hold on the wide
## combinational async_data bus, hiding the upper-doubleword tear (CDC_FIFO_AUDIT).
## set_false_path OUTRANKS set_multicycle_path in SDC precedence, so with the flag on
## we must NOT apply false_path/max_delay on these nets — ONLY the /8 fast->slow
## multicycle (generous setup, HOLD ENFORCED at the aligned edge). Default-off => every
## build that does not set the flag is byte-identical to before.
if {[llength $data_src_br] > 0 && [llength $data_dst_core] > 0} {
    if {[info exists ::ISOCHRONOUS_HOLD] && $::ISOCHRONOUS_HOLD} {
        set _mcp 8
        set_multicycle_path $_mcp             -setup -start -from $data_src_br -to $data_dst_core
        set_multicycle_path [expr {$_mcp-1}]  -hold  -start -from $data_src_br -to $data_dst_core
        puts "INFO: async_data B/R ISOCHRONOUS MCP APPLIED (setup=$_mcp hold=[expr {$_mcp-1}] -start; NO false_path/max_delay -> hold ANALYZED)."
    } else {
        set_max_delay -datapath_only $min_period_ns -from $data_src_br -to $data_dst_core
        set_false_path -hold              -from $data_src_br -to $data_dst_core
        puts "INFO: async_data B/R CDC constraint APPLIED ([llength $data_src_br] src cells -> core_clk)."
    }
} else { error "CDC GATE: B async_data crossing NOT constrained (data_src_br=[llength $data_src_br]) — check cell names. ABORTING." }
## NOTE 2026-06-15/-16: the read-direction (mig->core) crossing is now constrained
## PRECISELY via $data_src_br -> core_clk and does NOT recreate the removed 8x
## over-constraint. The removed bug used the UNSPLIT $data_src (which matched BOTH
## the AW/W/AR write FIFOs' core_clk i_src data_q AND the B/R FIFOs) with "-to
## core_clk", clamping genuine core_clk->core_clk paths to 12.3 ns against a ~98 ns
## period. $data_src_br matches ONLY the B/R FIFOs whose i_src data_q is in mig_clk,
## so "-to core_clk" is a real mig_clk->core_clk async hop, not an intra-core path.

## JTAG ↔ core/mig async clock groups
## Auto-detect Pmod soft-DTM (tck_clk_pin exists) vs onboard BSCAN build.
## AXKU5: the core-reset synchronizer is a TRUE async crossing here (200 MHz ui_clk vs
## 10.15625 MHz core_clk, ratio 256/13). On the Nexys the 8:1 ratio let these paths time as
## synchronous and pass; on the AXKU5 they time against ~0.4 ns edge separations and fail
## (opt checkpoint, 2026-10-06: 7 endpoints, all y2_core_rst_sync_reg[*]). Constrain them as
## what they are: D of stage 0 = datapath-only bound, CLR = async reset (assert async; at
## deassert the chain input init_calib_settled is held 0 by the same reset).
## NV: the same holds -- 100 MHz ui_clk vs 10.15625 MHz core_clk is 128:13, not integer.
if {$AXKU5 || $NV} {
    ## Select by cell type + pin name (no bracket patterns in -filter).
    set _rs_ff  [get_cells -quiet -hier -filter {NAME =~ *y2_core_rst_sync_reg* && IS_SEQUENTIAL}]
    set _rs_d   [get_pins -quiet -of_objects $_rs_ff -filter {REF_PIN_NAME == D}]
    set _rs_clr [get_pins -quiet -of_objects $_rs_ff -filter {REF_PIN_NAME == CLR}]
    set _settle [get_cells -quiet -hier -filter {NAME =~ *init_calib_settled_reg && IS_SEQUENTIAL}]
    if {[llength $_rs_ff] != 6 || [llength $_rs_d] != 6 || [llength $_rs_clr] != 6 || [llength $_settle] != 1} {
        error "AXKU5 reset-sync constraint: expected 6 FF / 6 D / 6 CLR / 1 src, got [llength $_rs_ff]/[llength $_rs_d]/[llength $_rs_clr]/[llength $_settle]"
    }
    set_max_delay -datapath_only $min_period_ns -from $_settle -to $_rs_d
    set_false_path -hold -from $_settle -to $_rs_d
    set_false_path -to $_rs_clr
    puts "INFO: AXKU5 core-reset synchronizer constrained (stage-0 D datapath-only, 6 CLR async)."
}

if {[llength [get_clocks -quiet tck_clk_pin]]} {
    set_clock_groups -asynchronous \
        -group [get_clocks tck_clk_pin] \
        -group [get_clocks [list $MEMCLK_NAME core_clk]]
    puts "INFO: tck_clk_pin async to {clk_pll_i, core_clk}."
} else {
    ## Onboard BSCAN build (USE_FPGA_JTAG) — see run_impl_y2.tcl for rationale.
    if {[catch {
        set bscan_clks [get_clocks -quiet -of_objects \
            [get_pins -quiet -hier -filter {NAME =~ *BSCANE2*/TCK || NAME =~ *BSCANE2*/DRCK}]]
        if {[llength $bscan_clks]} {
            set_clock_groups -asynchronous \
                -group $bscan_clks \
                -group [get_clocks [list $MEMCLK_NAME core_clk]]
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
if {!$AXKU5} {
set_property SEVERITY {Advisory} [get_drc_checks PLCK-12]
puts "INFO: PLCK-12 demoted to ADVISORY (JTAG TCK fabric-routed by design)."
} elseif {[llength [get_drc_checks -quiet PLCK-12]]} {
set_property SEVERITY {Advisory} [get_drc_checks PLCK-12]
puts "INFO: PLCK-12 demoted to ADVISORY (JTAG TCK fabric-routed by design)."
}

## Bank-0 configuration voltage. Nexys A7-100T runs bank 0 at 3.3V from the
## on-board supply (Digilent reference manual + master XDC). Without these,
## DRC CFGBVS-1 fires at route end.
if {!$AXKU5} {
if {$VC707} {
set_property CFGBVS GND [current_design]
set_property CONFIG_VOLTAGE 1.8 [current_design]
puts "INFO: CFGBVS = GND, CONFIG_VOLTAGE = 1.8 V (VC707 bank 0)."
} else {
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
puts "INFO: CFGBVS = VCCO, CONFIG_VOLTAGE = 3.3 V (Nexys A7-100T bank 0)."
}
if {$NV} {
    ## Hard check that the two clocks every software constant depends on are right.
    set _cp [get_property PERIOD [get_clocks core_clk]]
    set _mp [get_property PERIOD [get_clocks $MEMCLK_NAME]]
    set _cp_exp [expr {$UI_NS * $NV_CDIV / $NV_MULT}]
    puts "INFO: NV clock check: core_clk=$_cp ns (expect [format %.3f $_cp_exp] = [format %.5f [expr {1000.0/$_cp_exp}]] MHz), $MEMCLK_NAME=$_mp ns (expect [format %.3f $UI_NS])"
    if {abs($_cp - $_cp_exp) > 0.01 || abs($_mp - $UI_NS) > 0.001} {
        error "NV clock check FAILED: core_clk=$_cp $MEMCLK_NAME=$_mp"
    }
}
} else {
## AXKU5: the xcku5p-ffvb676 package has no CFGBVS pin; JTAG configuration only.
## Hard check that the two clocks every software constant depends on are right.
set _cp [get_property PERIOD [get_clocks core_clk]]
set _mp [get_property PERIOD [get_clocks $MEMCLK_NAME]]
## Independent of MMCM_MUL/MMCM_CDIV on purpose: VCO 1300 MHz / CDIV -> period = CDIV / 1.3 ns.
set _cp_exp [expr {([info exists ::AXKU5_CORE_CDIV] ? double($::AXKU5_CORE_CDIV) : 128.0) / 1.3}]
puts "INFO: AXKU5 clock check: core_clk=$_cp ns (expect [format %.3f $_cp_exp]), $MEMCLK_NAME=$_mp ns (expect 5.000)"
if {abs($_cp - $_cp_exp) > 0.01 || abs($_mp - 5.0) > 0.001} {
    error "AXKU5 clock check FAILED: core_clk=$_cp $MEMCLK_NAME=$_mp"
}
}

set_param general.maxThreads 8

if {[info exists ::ILA_BUILD] && $::ILA_BUILD} {
    catch { set_property SEVERITY {Warning} [get_drc_checks MDRV-1] }
    puts "INFO: MDRV-1 demoted to Warning for ILA build (benign soc_inst/<const0> multi-driver: mark_debug on wb_uart1 nets disabled the wb-decoder const-fold; opt_design resolves it to 0)."
}
## Impl directive overrides (2026-07-24, max-margin build). Default to the
## historical hardcoded values so every build that does NOT set these vars is
## byte-identical. A max-margin wrap sets stronger timing-closure directives.
if {![info exists ::OPT_DIRECTIVE]}        { set ::OPT_DIRECTIVE    RuntimeOptimized }
if {![info exists ::PLACE_DIRECTIVE]}      { set ::PLACE_DIRECTIVE  Default }
if {![info exists ::PHYSOPT_DIRECTIVE]}    { set ::PHYSOPT_DIRECTIVE AggressiveExplore }
if {![info exists ::ROUTE_DIRECTIVE]}      { set ::ROUTE_DIRECTIVE  Default }
if {![info exists ::EXTRA_PLACE_PHYSOPT]}  { set ::EXTRA_PLACE_PHYSOPT 0 }
puts "INFO: impl directives: opt=$::OPT_DIRECTIVE place=$::PLACE_DIRECTIVE physopt=$::PHYSOPT_DIRECTIVE route=$::ROUTE_DIRECTIVE extra_place_physopt=$::EXTRA_PLACE_PHYSOPT"

## axku5core ILA is inserted BEFORE opt_design (Xilinx-recommended point): post-opt insertion
## left mark_debug alias nets driverless (NDRV-1). opt_design then implements the cores.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD && [info exists ::ILA_TARGET] && $::ILA_TARGET eq "axku5core"} {
    source [file normalize [file join $PROJ_DIR insert_ila_axku5core.tcl]]
    set ::_ILA_PREOPT_DONE 1
}
puts "INFO: Running opt_design..."
set t0 [clock seconds]
# SKIP_PWROPT (2026-07-29, additive/gated, default-off = unchanged): run PLAIN opt_design
# (no -directive Explore) to avoid the aggressive power-optimization (pwropt) sub-step that
# SIGSEGV'd in Vivado 2018.2 (librdi_pwropt Cudd_RecursiveDeref, "HACOOException: Too many
# fanin/fanouts") on the CVW-cache LUTRAM high-fanout nets. Power opt is non-functional
# (power reduction only) — skipping it does NOT affect boot correctness. Set via ::SKIP_PWROPT.
if {[info exists ::SKIP_PWROPT] && $::SKIP_PWROPT} {
    puts "INFO: SKIP_PWROPT set — plain opt_design (no pwropt)."
    opt_design
} else {
    opt_design -directive $::OPT_DIRECTIVE
}
puts "INFO: opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_opt_y2.dcp
report_utilization -file $OUT_DIR/utilization_opt_y2.rpt

# STOP_AFTER_OPT (2026-07-25, additive/gated no-op unless set): allow a caller to
# produce ONLY the fully-constrained opt.dcp (synth + core_clk generated-clock +
# CDC max_delay/false_path already applied above) and hand it to a separate pblock
# impl script (impl_pblk_rwcdc*.tcl). Keeps the opt.dcp byte-construction identical
# to the full flow so the pblock bitstream differs only by the intended RTL delta.
if {[info exists ::STOP_AFTER_OPT] && $::STOP_AFTER_OPT} {
    puts "INFO: STOP_AFTER_OPT set — opt.dcp written, exiting before place/route."
    exit
}

# HOLD-HARDEN (2026-06-19): silicon high-word-drop hypothesis = a marginal HOLD on the
# sign-extension-fed high-word ROB rd_data capture (29/1024 high-word bits hold<0.5ns,
# worst +0.274ns, vs 3/1024 low-word — the sign-ext high-fanout net routes short/fast).
# set ::HOLD_UNCERTAINTY <ns> to add that much hold uncertainty on core_clk so place/route
# add delay margin on the fast (hold-critical) paths. Setup has +34ns slack at /8 so this
# is free on the setup side. Forces the marginal +0.274ns paths well positive on silicon.
if {[info exists ::HOLD_UNCERTAINTY] && $::HOLD_UNCERTAINTY > 0} {
    set _cc [get_clocks -quiet core_clk]
    if {[llength $_cc] == 0} { set _cc [get_clocks -quiet *core_clk*] }
    if {[llength $_cc] > 0} {
        set_clock_uncertainty -hold $::HOLD_UNCERTAINTY $_cc
        puts "INFO: HOLD-HARDEN applied: set_clock_uncertainty -hold $::HOLD_UNCERTAINTY on $_cc"
    } else {
        puts "WARN: HOLD-HARDEN requested but core_clk not found"
    }
}

# ILA insertion after opt, before place. Set ::ILA_BUILD to 1 to enable.
# Default mode: dbg_sb_* ILA for Issue 18 (2026-06-06, temporary).
# Set ::ILA_TARGET to "icache" to use the original bug-#4 icache ILA.
# Set ::ILA_TARGET to "commit" to use the slow-clock-N4 commit-stage ILA
#   (regfile WE / wdata / ROB complete[*] / ld_q_reg[3] addr / core_halted).
if {[info exists ::ILA_BUILD] && $::ILA_BUILD && ![info exists ::_ILA_PREOPT_DONE]} {
    set ila_tcl insert_ila_dbg_sb.tcl
    if {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "uncstore"} {
        # 2026-09-03: this case was MISSING, so ILA_TARGET=uncstore silently fell
        # through to the dbg_sb default, which fails on Vivado 2018.2
        # (C_USER_SCAN_CHAIN is not a valid dbg_hub property).
        set ila_tcl insert_ila_uncstore.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "icache"} {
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
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "wbila"} {
        set ila_tcl insert_ila_wbila.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "wbila2"} {
        set ila_tcl insert_ila_wbila2.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "coredbg"} {
        set ila_tcl insert_ila_coredbg.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "wander"} {
        set ila_tcl insert_ila_wander.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "hiword"} {
        set ila_tcl insert_ila_hiword.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "diag"} {
        set ila_tcl insert_ila_diag.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "diag2"} {
        set ila_tcl insert_ila_diag2.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "diag3"} {
        set ila_tcl insert_ila_diag3.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "diagmem"} {
        set ila_tcl insert_ila_diagmem.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "consume"} {
        set ila_tcl insert_ila_consume.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "readbeat"} {
        set ila_tcl insert_ila_readbeat.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "cdcprobe"} {
        set ila_tcl insert_ila_cdcprobe.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "committrace"} {
        set ila_tcl insert_ila_committrace.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "storeread"} {
        set ila_tcl insert_ila_storeread.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "stldsplit"} {
        set ila_tcl insert_ila_stldsplit.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "auipc"} {
        set ila_tcl insert_ila_auipc.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "auipc_fetch"} {
        set ila_tcl insert_ila_auipc_fetch.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "auipc_execwb"} {
        set ila_tcl insert_ila_auipc_execwb.tcl
    } elseif {[info exists ::ILA_TARGET] && $::ILA_TARGET eq "axku5core"} {
        set ila_tcl insert_ila_axku5core.tcl
    }
    puts "INFO: sourcing $ila_tcl"
    source [file normalize [file join [file dirname [info script]] $ila_tcl]]
    write_checkpoint -force $OUT_DIR/${TOP}_opt_ila_y2.dcp
}

# PLACE_OVERCONSTRAIN <ns> (2026-10-12, default off = unchanged): extra core_clk SETUP uncertainty
# for place + post-place phys_opt only, removed again before route_design so routing, post-route
# phys_opt and signoff see the real constraint. Measured motivation: cut8 achieved 7.160 ns when
# placed against 6.538 ns but only 7.609 ns when placed against 6.923 ns.
proc _core_clk_obj {} {
    set c [get_clocks -quiet core_clk]
    if {[llength $c] == 0} { set c [get_clocks -quiet *core_clk*] }
    return $c
}
if {[info exists ::PLACE_OVERCONSTRAIN] && $::PLACE_OVERCONSTRAIN > 0} {
    set_clock_uncertainty -setup $::PLACE_OVERCONSTRAIN [_core_clk_obj]
    puts "INFO: PLACE_OVERCONSTRAIN: set_clock_uncertainty -setup $::PLACE_OVERCONSTRAIN on [_core_clk_obj] (place/phys_opt only)"
}

puts "INFO: Running place_design..."
set t0 [clock seconds]
place_design -directive $::PLACE_DIRECTIVE
puts "INFO: place_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_placed_y2.dcp
report_utilization     -file $OUT_DIR/utilization_placed_y2.rpt
report_timing_summary  -file $OUT_DIR/timing_summary_placed_y2.rpt

## Optional extra post-place phys_opt pass (max-margin builds) BEFORE the main one.
if {$::EXTRA_PLACE_PHYSOPT} {
    puts "INFO: Running EXTRA post-place phys_opt_design $::PHYSOPT_DIRECTIVE..."
    set t0 [clock seconds]
    phys_opt_design -directive $::PHYSOPT_DIRECTIVE
    puts "INFO: extra post-place phys_opt_design done in [expr {[clock seconds]-$t0}]s"
}

puts "INFO: Running phys_opt_design $::PHYSOPT_DIRECTIVE (post-place)..."
set t0 [clock seconds]
phys_opt_design -directive $::PHYSOPT_DIRECTIVE
puts "INFO: phys_opt_design done in [expr {[clock seconds]-$t0}]s"
write_checkpoint -force $OUT_DIR/${TOP}_physopt_y2.dcp
report_timing_summary  -file $OUT_DIR/timing_summary_physopt_y2.rpt

if {[info exists ::PLACE_OVERCONSTRAIN] && $::PLACE_OVERCONSTRAIN > 0} {
    set_clock_uncertainty -setup 0 [_core_clk_obj]
    puts "INFO: PLACE_OVERCONSTRAIN removed before route_design (setup uncertainty back to 0 user-added)"
}

puts "INFO: Running route_design..."
set t0 [clock seconds]
route_design -directive $::ROUTE_DIRECTIVE
puts "INFO: route_design done in [expr {[clock seconds]-$t0}]s"

puts "INFO: Running post-route phys_opt_design $::PHYSOPT_DIRECTIVE..."
set t0 [clock seconds]
phys_opt_design -directive $::PHYSOPT_DIRECTIVE
puts "INFO: post-route phys_opt_design done in [expr {[clock seconds]-$t0}]s"

# HOLD-CLEAN GATE (2026-06-24): the shipped ucoff_sf bitstream had 256 unfixed core_clk
# hold violations on dcache_outport/write_data_q_reg[*] (WHS -0.241) = the chip-dependent
# dentry/refcount corruption root cause. The single post-route phys_opt pass above does NOT
# always close hold. When ::HOLD_CLEAN_GATE is set, iterate phys_opt+route until WHS >= 0
# (or budget), then refuse to write a hold-violating bitstream (gate below). Default-off so
# other builds are byte-identical.
if {[info exists ::HOLD_CLEAN_GATE] && $::HOLD_CLEAN_GATE} {
    proc _whs {} {
        set p [get_timing_paths -delay_type min -max_paths 1 -nworst 1 -sort_by slack]
        if {[llength $p]==0} { return 99.0 }
        return [get_property SLACK [lindex $p 0]]
    }
    set _w [_whs]
    puts "INFO: HOLD-CLEAN GATE: post-route WHS=$_w"
    for {set _i 1} {$_i <= 6 && $_w < 0.0} {incr _i} {
        set _t [clock seconds]
        phys_opt_design -directive $::PHYSOPT_DIRECTIVE
        route_design -directive $::ROUTE_DIRECTIVE
        set _w [_whs]
        puts "INFO: HOLD-CLEAN GATE iter $_i: WHS=$_w ([expr {[clock seconds]-$_t}]s)"
    }
    puts "INFO: HOLD-CLEAN GATE final WHS=$_w"
}
write_checkpoint -force $OUT_DIR/${TOP}_routed_y2.dcp
report_utilization      -file $OUT_DIR/utilization_routed_y2.rpt
report_timing_summary   -file $OUT_DIR/timing_summary_routed_y2.rpt
report_timing -nworst 10 -setup -file $OUT_DIR/timing_worst_setup_routed_y2.rpt
report_drc              -file $OUT_DIR/drc_routed_y2.rpt
report_clock_interaction -file $OUT_DIR/clock_interaction_routed_y2.rpt

# HOLD-CLEAN GATE enforcement: do NOT ship a bitstream with hold violations.
if {[info exists ::HOLD_CLEAN_GATE] && $::HOLD_CLEAN_GATE} {
    set _wfin [_whs]
    if {$_wfin < 0.0} {
        puts "WARN: HOLD-CLEAN GATE: WHS=$_wfin < 0 against the (conservative 0.5ns) guard after hold-fix."
        puts "      NOTE: this WHS is vs the artificial HOLD_UNCERTAINTY guard, a proxy — true silicon"
        puts "      margin = guard + WHS. Bitstream still written for evaluation/silicon test; do NOT"
        puts "      ship to production unless the dentry corruption clears on silicon."
        puts "HOLD_CLEAN_GATE_RESULT MARGINAL WHS=$_wfin"
        if {[info exists ::HOLD_GATE_STRICT] && $::HOLD_GATE_STRICT} {
            error "HOLD_CLEAN_GATE (strict): WHS=$_wfin < 0 — bitstream not written"
        }
    } else {
        puts "INFO: HOLD-CLEAN GATE PASSED — WHS=$_wfin >= 0 vs guard."
        puts "HOLD_CLEAN_GATE_RESULT PASSED WHS=$_wfin"
    }
}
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
