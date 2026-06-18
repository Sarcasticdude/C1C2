## =============================================================================
## run_synthesis_y2.tcl — Y2 (dual-clock) synthesis for Concordia-2 SoC.
## Sets +define+Y2_DUAL_CLOCK so the core runs on a /3 fabric divider of MIG
## ui_clk (~27 MHz) and an axi_cdc bridges to the MIG slave-AXI port (~81 MHz).
## See Y2_PLAN.md and CLAUDE.md Common Issues #30, #32-#37.
## =============================================================================
## Usage:  vivado -mode batch -source run_synthesis_y2.tcl
##         (run from the repo root directory)
## =============================================================================

set start_time [clock seconds]
set PROJ_DIR  [file normalize [file dirname [info script]]]
set SRC_DIR   $PROJ_DIR/src
set SOC_DIR   $SRC_DIR/soc
set MIG_DIR   $SOC_DIR/mig_7series_0/mig_7series_0/user_design
if {[info exists ::OUT_DIR]} { set OUT_DIR $::OUT_DIR } else { set OUT_DIR $SRC_DIR/vivado_synth_output_a7100t }
file mkdir $OUT_DIR

## ---- Apply documented warning suppressions FIRST (zero-warning policy) ----
## Must be sourced before read_verilog / synth_design so set_msg_config catches
## the earliest emitted messages. See PARALLEL/findings/warning_audit_hw020.md.
source $SOC_DIR/warning_waivers.tcl

## ---- FPGA Part (Nexys A7-100T, upgraded from 50T) ----
set PART xc7a100tcsg324-1

## ---- Top module ----
set TOP soc_top_synth_wrapper

puts "============================================================"
puts " Concordia-2 SoC Vivado Synthesis"
puts " Part:  $PART"
puts " Top:   $TOP"
puts " OutDir: $OUT_DIR"
puts "============================================================"

## =============================================================================
## STEP 1: Read Design Sources
## =============================================================================

# -- SystemVerilog include directories --
set INCDIRS [list \
    $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/include \
    $SOC_DIR/core/shared \
    $SOC_DIR/core/rv64gc \
    $SRC_DIR \
]

# -- Verilog defines for synthesis --
# Y2_DUAL_CLOCK activates the soft /3 core_clk divider in soc_top_synth_wrapper,
# the axi_cdc bridge inside axi_intercon, the mod-3 CLINT prescaler, and the
# forward-declared mig_clk_for_xbar wires in soc_top.
# -- Onboard JTAG (BSCAN) vs external FT232R-on-Pmod soft-DTM selection --
# ONBOARD_JTAG=1 routes JTAG through the Nexys onboard FT2232H via the existing
# BSCANE2 bridge (bscan_tap.sv) on the Xilinx config TAP, dropping the soft DTM
# and its Pmod pins. ONBOARD_JTAG=0 keeps the external FT232R-on-Pmod soft DTM.
# The impl scripts (run_impl_y2.tcl / run_synth_then_impl_y2.tcl) auto-detect
# which path was built from the presence of the tck_clk_pin clock — no second
# toggle needed there. See BSCAN_ONBOARD_JTAG_PLAN.md.
set ONBOARD_JTAG 1
# LED_DEBUG=1 builds the throwaway sticky-LED DMI-request probe (BSCAN_LED_DEBUG):
# LED[5:0] follow the request downstream so we can read on real silicon where it
# dies. Set back to 0 (and it's stripped) once the request path is fixed.
# NOTE: that probe was BLIND (core_clk domain, held in reset). Superseded by the
# free-running LIVENESS_STATUS probe below — leave LED_DEBUG 0 when diagnosing.
set LED_DEBUG 0

# LIVENESS_STATUS=1 builds the Phase 0 free-running-domain liveness probe
# (ONBOARD_JTAG_BRINGUP_PLAN.md §2) in soc_top_synth_wrapper.sv. Readout:
#   LED0 raw-100MHz hb, LED1 mmcm_locked, LED2 init_calib_complete,
#   LED3 ui_clk hb, LED4 core_clk hb, LED5 core_reset_n, LED6 ui_clk_sync_rst.
# It overrides BSCAN_LED_DEBUG (ifdef priority in the wrapper). THROWAWAY — set
# back to 0 and rebuild for any production bitstream (plan §7).
# Diagnostic done — MIG bring-up confirmed on HW (sys_rst polarity fix). Turn the
# liveness probe OFF so this is a real bring-up bitstream (normal GPIO LEDs).
set LIVENESS_STATUS 0

# HALTREQ_FORCE=1: spec-compliant forced halt — haltreq halts the hart even if it
# is wedged (e.g. fetch stuck on uninitialized DRAM at the reset vector), via a
# core-clk-cycle watchdog in core_dbg_fsm.sv (frequency-portable, 20–100 MHz).
# Dormant unless a debugger asserts haltreq, so normal execution is unaffected.
# See ONBOARD_JTAG_BRINGUP_PLAN.md / BSCAN_ONBOARD_JTAG_FINDINGS.md "Option (A)".
set HALTREQ_FORCE 1

# DBG_AXI_MEM=1: route halted-debug Access-Memory to DRAM via the uncached AXI
# master (bug #3 fix) + enable cache flush-on-resume so debug-loaded images are
# fetched/executed. Required for boot_load.gdb to load + RUN images over JTAG.
set DBG_AXI_MEM 1

# SBEAT_FILL=1: icache line fill via 4 single-beat reads instead of one 4-beat
# burst. bug#4 fix — the real-MIG 4-beat burst read returns CORRUPT data on HW
# (HW-confirmed: force-icache-miss still gave garbage; single-beat debug reads
# are good). Single-beat refills are slower but correct.
set SBEAT_FILL 1

set DEFINES [list \
    USE_MIG_DDR2=1 \
    Y2_DUAL_CLOCK=1 \
]
if {$ONBOARD_JTAG} {
    lappend DEFINES USE_FPGA_JTAG=1
    # BSCAN_UPDATE_FIX: latch the USER3 DMI request on the canonical negedge-TCK
    # update edge + toggle CDC (see bscan_tap.sv). Without it the DMI path is
    # dead on real BSCANE2 silicon (posedge-TCK update never fires).
    lappend DEFINES BSCAN_UPDATE_FIX=1
    if {$LED_DEBUG} { lappend DEFINES BSCAN_LED_DEBUG=1 }
}
if {$LIVENESS_STATUS} { lappend DEFINES LIVENESS_STATUS=1 }
if {$HALTREQ_FORCE}   { lappend DEFINES HALTREQ_FORCE=1 }
if {$DBG_AXI_MEM}     { lappend DEFINES DBG_AXI_MEM=1 }
if {$SBEAT_FILL}      { lappend DEFINES SBEAT_FILL=1 }
# ILA_ICACHE: mark_debug the icache AXI read nets for the bug-#4 ILA. Set by
# run_ila_icache_build.tcl via ::ILA_BUILD. OFF for normal/production builds.
# NOTE: only when ILA_TARGET is "icache" (default) or unset; the dbg_sb ILA
# does not require this define, and the commit-stage ILA uses ILA_COMMIT.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD \
    && (![info exists ::ILA_TARGET] || $::ILA_TARGET eq "icache")} {
    lappend DEFINES ILA_ICACHE=1
}
# ILA_COMMIT: mark_debug commit-stage signals (regfile WE/wdata, ROB complete,
# ld_q[3] addr, core_halted) for the slow-clock-N4 commit ILA. Set when
# ILA_TARGET=commit on top of ILA_BUILD=1. Per SLOW_CLOCK_N4_ANALYSIS §6.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD \
    && [info exists ::ILA_TARGET] && $::ILA_TARGET eq "commit"} {
    lappend DEFINES ILA_COMMIT=1
}
# ILA_UNCSTORE: mark_debug the core's uncached-MMIO master (uncached_axi_*),
# the AXI->wb bridge output bus (wb_m2s_io_*), the wb->UART1 bus (wb_m2s_uart1_*)
# and the LSU uncached-store FSM regs (uc_state_q / uc_*valid_q / uc_ack_q /
# uc_done_q) for the silicon-only UNCACHED-STORE-WEDGE ILA. Set when
# ILA_TARGET=uncstore on top of ILA_BUILD=1. TEMPORARY (TEMPORARY_FPGA_CHANGES).
if {[info exists ::ILA_BUILD] && $::ILA_BUILD \
    && [info exists ::ILA_TARGET] && $::ILA_TARGET eq "uncstore"} {
    lappend DEFINES ILA_UNCSTORE=1
}
# ILA_UARTINT: mark_debug the UART16550 INTERNAL nets (decoded reg we_o,
# wb_adr_int, wb_dat8_i, scratch/dl/lcr/ier/fcr/mcr/lsr, tf_push, TX-FIFO
# push/count/data_in/top/bottom, stx_pad_o) + the UART's own incoming wb ports
# (wb_we_i/wb_stb_i/wb_cyc_i/wb_adr_i/wb_dat_i) — to see whether a CORE uncached
# store's byte actually commits INSIDE the UART (vs a committing DM store). Set
# when ILA_TARGET=uartint on top of ILA_BUILD=1. Does NOT mark wb_m2s_uart1_*
# (that forces keep_hierarchy on wb_intercon -> Opt 31-37). TEMPORARY
# (TEMPORARY_FPGA_CHANGES.md).
if {[info exists ::ILA_BUILD] && $::ILA_BUILD \
    && [info exists ::ILA_TARGET] && $::ILA_TARGET eq "uartint"} {
    lappend DEFINES ILA_UARTINT=1
}
# DCACHE_2WAY: cut dcache 4->2 ways (frees ~6 BRAM tiles) so the icache ILA fits.
# DIAGNOSTIC ONLY (with the ILA build); production stays 4-way. dcache is not
# exercised by the icache sled test, so 2-way is safe for the diagnostic.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD} { lappend DEFINES DCACHE_2WAY=1 }
# ICACHE_CAP: shadow-register capture of the icache burst fetch (FFs, no BRAM),
# read via the debug bridge at 0x9000_00xx. Diagnostic for bug #4. Set by
# run_cap_build.tcl via ::CAP_BUILD. OFF for production.
if {[info exists ::CAP_BUILD] && $::CAP_BUILD} { lappend DEFINES ICACHE_CAP=1 }
# IDX_FIX / IADU_FIX: 2026-06-15 silicon fetch-corruption parallel fix variants.
# IDX_FIX  = stabilize the I-cache live combinational BRAM read index (l2_cache_core_32_vipt.v).
# IADU_FIX = stabilize current_pc oscillation feeding the I-cache index (data_path.sv).
# Both ifdef-gated so one read-only src tree builds all variants. Set via ::IDX_FIX / ::IADU_FIX.
if {[info exists ::IDX_FIX]  && $::IDX_FIX}  { lappend DEFINES IDX_FIX=1 }
if {[info exists ::IADU_FIX] && $::IADU_FIX} { lappend DEFINES IADU_FIX=1 }
if {[info exists ::SPANFIX]  && $::SPANFIX}  { lappend DEFINES SPANFIX=1 }
if {[info exists ::HPTWFIX]  && $::HPTWFIX}  { lappend DEFINES HPTWFIX=1 }
if {[info exists ::STDATFWFIX] && $::STDATFWFIX} { lappend DEFINES STDATFWFIX=1 }
if {[info exists ::STFWD_HIWORD_FIX] && $::STFWD_HIWORD_FIX} { lappend DEFINES STFWD_HIWORD_FIX=1 }
# STFWD_STALL: 2026-06-19 FUNCTIONAL fix for the silicon *w->sd store-data high-word
# drop (the Linux login blocker). Stalls a store one cycle when its rs2 store-data is
# forwarded back-to-back from a *w (word-op) producer in EXE, so the high word is read
# from a settled source (mirrors the working 4-nop-gap). Supersedes the placement-only
# STDATFWFIX / STFWD_HIWORD_FIX (which do NOT settle the high word). data_path.sv.
if {[info exists ::STFWD_STALL] && $::STFWD_STALL} { lappend DEFINES STFWD_STALL=1 }
# BRAMCOLFIX: 2026-06-16 silicon dual-port BRAM cross-port collision fix in the
# L2 data BRAMs (l2_cache_data_ram.sv / l2_cache_data_ram_32.v). PORT0 read
# (data_addr_x_r) collides with PORT1 write (data_addr_m_r) during a line REFILL;
# a 7-series TDP BRAM same-address cross-port read-during-write is UNDEFINED ->
# evicted-line writeback corruption. Byte-merges the PORT1 write data into the
# PORT0 read on a same-address collision (WRITE_FIRST bypass), zero added latency,
# ifdef-gated (macro-off = byte-identical baseline). Set via ::BRAMCOLFIX.
if {[info exists ::BRAMCOLFIX] && $::BRAMCOLFIX} { lappend DEFINES BRAMCOLFIX=1 }
# LDRET_ACKLATCH: 2026-06-16 silicon normal-load return high-word drop fix in
# l2_cache_core_vipt.sv. The external inport_data_rd_o is a combinational
# sync-RAM-read -> 4:1 way -> 4:1 word mux cone the core samples on the SAME
# ack-cycle posedge; on silicon the deep cone is still settling at the capture
# edge on back-to-back single-cycle L2 hits and the load's high word loses its
# sign-extension. Registers the fully-selected doubleword into data_rd_q and
# presents inport_data_rd_o + inport_ack_o from the registered stages (+1 cycle),
# keeping the internal combinational inport_ack_r for the request-buffer/error_q
# clears (internal throughput stays 1/cycle). ifdef-gated (macro-off = byte-
# identical baseline). Set via ::LDRET_ACKLATCH.
if {[info exists ::LDRET_ACKLATCH] && $::LDRET_ACKLATCH} { lappend DEFINES LDRET_ACKLATCH=1 }
# HPTW_STALE_ACK_FIX: 2026-06-17 source-side fix for the LDRET stale-external-ack
# pulse. The +1 ack-delay (LDRET_ACKLATCH) fires for STORES too, so a store-hit
# latches a stale Read-First port-0 doubleword + a +1 ack pulse that can masquerade
# as a same-cycle SelHPTW PTE read's ack (HPTW_DELAY=0 window) -> walker may latch a
# stale PTE on silicon (clock-to-Q skew). Fix arms the +1 delay for READ hits only and
# presents store acks same-cycle. Sim-proven: stale-acks-seen 16->0, 70/70 + memsys +
# cache TB pass; macro-off byte-identical. Set via ::HPTW_STALE_ACK_FIX.
if {[info exists ::HPTW_STALE_ACK_FIX] && $::HPTW_STALE_ACK_FIX} { lappend DEFINES HPTW_STALE_ACK_FIX=1 }
# L2_OUTPORT_WDOG: 2026-06-18 lost-AXI-beat recovery in the L2 outport (read re-issue /
# write safe-complete, bounded retries, visible fault on give-up) + the matching
# axi_mig_id_adapter AR_WAIT_R inflight-release. The create_linear silicon wedge is a
# PHYSICAL beat-loss on L2<->CDC<->MIG made fatal by the no-recovery single-outstanding
# outport (exhaustive 51-scenario cache FSM verify proved no functional gap). Macro-off
# byte-identical (verilator -E -P identical to HEAD). tb_l2_hang +DROP_R/+DROP_B HANG->PASS.
# Set via ::L2_OUTPORT_WDOG (optional ::L2_OUTPORT_WDOG_TIMEOUT, default 4096 in RTL).
if {[info exists ::L2_OUTPORT_WDOG] && $::L2_OUTPORT_WDOG} { lappend DEFINES L2_OUTPORT_WDOG=1 }
# ICWAIT_REDIRECT_FIX: 2026-06-18 fetch-FSM deadlock fix. IC_WAIT_ACK aborts to IC_IDLE on a
# redirect (sfence.vma/fence.i/branch) when the superseded fetch's ack never lands on silicon
# = the create_linear boot hang (core ILA core_wedge.csv: IC_WAIT_ACK + redirect_pending + no ack).
# Macro-off byte-identical. Set via ::ICWAIT_REDIRECT_FIX.
if {[info exists ::ICWAIT_REDIRECT_FIX] && $::ICWAIT_REDIRECT_FIX} { lappend DEFINES ICWAIT_REDIRECT_FIX=1 }
# DCACHE_B2B_STALL: 2026-06-16 the LOGICAL fix for the silicon load-return
# high-word-zero in l2_cache_core_vipt.sv. Module-level repro proved the cause is
# a READ-ADDRESS-TRANSITION on the data-RAM read port: addr0_i (data_addr_x_r,
# sourced from the X-stage request) transitions to a new BRAM row on the cycle
# that row's registered read output is consumed, so in a marginal post-route cone
# the far (high) word is still settling -> captured wrong. This re-instates the
# commented-out back-to-back read stall as a single-bubble: de-asserts
# inport_accept_o for ONE cycle whenever an incoming read maps to a different
# data-RAM row than the read port pointed at last cycle, giving the new row a full
# settled cycle before consume (addr0_i no longer transitions on the consume
# edge). Unlike LDRET (a timing-margin re-time), this removes the trigger and is
# module-verifiable (run_memsys_matrix.sh: SIL_ADDRTRANS CORRUPT->PASS). ifdef-
# gated (macro-off = byte-identical baseline). Set via ::DCACHE_B2B_STALL.
if {[info exists ::DCACHE_B2B_STALL] && $::DCACHE_B2B_STALL} { lappend DEFINES DCACHE_B2B_STALL=1 }
# L2RD_SETTLE_STALL: 2026-06-18 the ROBUST generalisation of DCACHE_B2B_STALL for the
# silicon L2 data-RAM high-word-zero. Grounded from out_*/build.log: each
# l2_cache_data_ram (2K x 64) maps to 4 RAMB36E1 tiles (16b each), Synth 8-4480 could
# NOT merge the registered read into the BRAM output register -> a 64-bit read
# doubleword is stitched from 4 hard-macro tiles whose CLK-to-OUT can skew; on an
# addr0_i transition the far (high) tiles can still be settling at the consume edge ->
# high word zeroed (silmodel H2 sil_at). core_clk=ui_clk/8 (~98 ns, huge setup slack)
# so this is settling/skew, not setup-limited; only preventing the read-row transition
# on the consume edge cures it. Unlike DCACHE_B2B_STALL (STATE_LOOKUP, LOOKUP-only
# validity, predicted row), this tracks the ACTUAL read-port row (data_addr_x_r[..:3]
# = addr0_i) every cycle in every state and stalls one bubble on ANY presented LOOKUP
# read whose real row transitions -> no predictor mismatch, no LOOKUP-only blind spot.
# Strict one-shot (settle1_stalled_q), no deadlock. Composes with DCACHE_B2B_STALL.
# ifdef-gated (macro-off = byte-identical baseline). Set via ::L2RD_SETTLE_STALL.
if {[info exists ::L2RD_SETTLE_STALL] && $::L2RD_SETTLE_STALL} { lappend DEFINES L2RD_SETTLE_STALL=1 }
# ICACHE_B2B_STALL: 2026-06-16 the LOGICAL fix for the silicon FETCH-corruption
# high-PARCEL drop (word-spanning 32-bit instruction's upper half captured wrong;
# silicon high parcel 0x715d from a foreign line) in l2_cache_core_32_vipt.v. The
# exact I-cache mirror of DCACHE_B2B_STALL. Module-level repro (run_memsys_matrix_i.sh)
# proved the READ-ADDRESS-TRANSITION mechanism on the 32-bit I-cache data-RAM read
# port: data_addr_x_r[..:3] (addr0_i, from the X-stage fetch request) transitions to a
# new BRAM row on the cycle that row's registered read output is consumed, so the far
# (high) parcel [31:16] is captured while still settling. De-asserts inport_accept_o
# for ONE cycle when an incoming fetch maps to a different data-RAM row than the read
# port pointed at last cycle. ONLY guard that flips sil SIL_ADDRTRANS CORRUPT->PASS
# (IDX_FIX/BRAMCOLFIX do not); composes with IDX_FIX (arm held one cycle during the
# bubble). ifdef-gated (macro-off = byte-identical baseline). Set via ::ICACHE_B2B_STALL.
if {[info exists ::ICACHE_B2B_STALL] && $::ICACHE_B2B_STALL} { lappend DEFINES ICACHE_B2B_STALL=1 }
# HPTW_ACKWIDE_FIX: 2026-06-17 silicon create_linear_mapping_page_table HPTW re-walk
# HANG (the "memory-access-slowness" blocker). hptw_own_ack = dcache_ack_o &
# hptw_rd_accepted_q is a ONE-CYCLE combinational AND of two INDEPENDENT flops (cache
# LDRET_ACKLATCH ack short net; data_path arm flop set by a DEEP accept cone). On
# silicon the registered ack net beats the deep arm cone by a cycle, the AND never
# coincides, and the HPTW is pinned in L*_RD FOREVER (the __set_fixmap wedge).
# Replaces the DISCARDED TLB_REWALK_FIX (a sticky own_ack latch), which was DISPROVEN
# ON SILICON: differing from baseline by ONLY +TLB_REWALK_FIX deterministically traps
# in early boot (scause=6, stval=0x8000000000081205, banner-only) on BOTH chips,
# because its set-priority latch carries hptw_own_ack=1 one cycle INTO the L*_ADR
# state, asserting ~DCacheBusStallM on the design's longest cone (LSU->HPTW->TLB->PMP
# ->ROB). HPTW_ACKWIDE_FIX (data_path.sv ~2696) captures the ack in ack_seen_q
# force-cleared the cycle hptw_rd drops, and advances on hptw_own_ack = own_rd_ack |
# (ack_seen_q & rd_gated & sel_hptw) — BOTH terms RD-gated, so hptw_own_ack can ONLY
# assert INSIDE an L*_RD state (NEVER into ADR/LEAF) for ALL walk depths (4KB, 2MB
# megapage, any L2 leaf). Faithful repro: src/tb/tb_hptw_megapage_skew.sv +
# src/run_hptw_megapage_skew.sh (NOFIX +SILACK = HANG; ACKWIDE +SILACK = PASS, correct
# megapage leaf). Also PASSES the 4KB scrutiny + flush matrix. ifdef-gated (macro-off =
# byte-identical baseline). Set via ::HPTW_ACKWIDE_FIX. DO NOT also set ::TLB_REWALK_FIX.
if {[info exists ::HPTW_ACKWIDE_FIX] && $::HPTW_ACKWIDE_FIX} { lappend DEFINES HPTW_ACKWIDE_FIX=1 }
# HPTW_HELDLVL_FIX: 2026-06-17 SUPERSEDES HPTW_ACKWIDE_FIX and TLB_REWALK_FIX. Both
# ack-capture fixes were DISPROVEN by a faithful real-L2 cold-miss walk repro
# (src/tb/tb_hptw_walk_cache.sv + src/run_hptw_walk_cache.sh): on a COLD walk through
# the real l2_cache_core_vipt both capture the WRONG (L0-pointer) PTE 0x...40801 as
# the LEAF even in zero-delay sim, while bare-AND is correct; under the arm-cone-late
# skew (+SILSKEW) bare-AND also corrupts (the original blocker) and ONLY this fix is
# correct in BOTH columns. Root cause: the ack-capture fixes gate hptw_own_ack to fire
# only inside L*_RD, which suppresses the bare-AND's incidental ADR-cycle arm-flop
# clear, so the stale entry-ack fires one cycle early and PRegEn captures the prior-
# level (stale) ReadDataM -> wrong-level PTE -> scause=6 early trap. THE FIX
# (data_path.sv ~2761): present a TRUE HELD DCacheBusStallM level via rd_outstanding_q
# (re-armed fresh each level), so hptw_own_ack drops only when the cache returns THIS
# level's valid+stable PTE — Wally's held-level contract, unmodified bare-AND HPTW.
# ifdef-gated (macro-off byte-identical). Set ::HPTW_HELDLVL_FIX. DO NOT also set
# ::HPTW_ACKWIDE_FIX or ::TLB_REWALK_FIX (superseded; both re-add the early-boot trap).
if {[info exists ::HPTW_HELDLVL_FIX] && $::HPTW_HELDLVL_FIX} { lappend DEFINES HPTW_HELDLVL_FIX=1 }
# HPTW_FSMEDGE_FIX: 2026-06-17 SUPERSEDES HPTW_HELDLVL_FIX (and ACKWIDE/REWALK). It is
# the ONLY fix that passes ALL FOUR silicon datapoints under the FAITHFUL single-pulse
# +SILACK skew (real +1 LDRET ack at RD cyc>=2 + accept-cone-late): bare-AND HANG,
# HPTW_HELDLVL_FIX HANG, TLB_REWALK_FIX PASS-but-cold-trap, HPTW_FSMEDGE_FIX PASS-and-no-
# cold-trap. Ground-truth (HPTW_ACK_GROUNDTRUTH_FIX_2026_06_17.md): the real +1 ack is
# NEVER on the first L*_RD cycle (verified, real l2_cache_core_vipt warm-hit + cold-miss);
# the ONLY thing on RD cyc1 is the STALE prior-level entry-ack. THE FIX (data_path.sv
# HPTW_FSMEDGE_FIX block): catch this level's ack with a sticky latch (robust to the
# single-cycle pulse + accept-cone skew that hang bare-AND/HELDLVL) but MASK the latch's
# SET on the FIRST L*_RD cycle (the clean ADR->RD FSM edge), rejecting the stale entry-ack
# that makes TLB_REWALK_FIX/ACKWIDE trap in cold boot. NO dependence on the skewed accept
# flop for the catch; cleared on leaving RD (no ADR carry). ifdef-gated, macro-off byte-
# identical. Set ::HPTW_FSMEDGE_FIX. DO NOT also set ::HPTW_HELDLVL_FIX / ::HPTW_ACKWIDE_FIX
# / ::TLB_REWALK_FIX.
if {[info exists ::HPTW_FSMEDGE_FIX] && $::HPTW_FSMEDGE_FIX} { lappend DEFINES HPTW_FSMEDGE_FIX=1 }
# SFENCE_DRAIN_FIX: 2026-06-17 silicon create_linear_mapping_page_table / __set_fixmap
# HANG (store->implicit-walk PTE-visibility race). sfence.vma does NOT drain the LSU
# store queue (no `sfence` handling in lsu/*.sv; sfencevmaM only drives TLBFlush +
# re-fetch) and the HPTW PTE-read (sel_hptw->dcache) BYPASSES store-to-load forwarding,
# so on silicon the just-written PTE drains to L2 over many cycles (slow mig_clk CDC)
# while the post-sfence fixmap walk reads it STALE -> wrong translation -> hang. RISC-V
# spec: sfence.vma must order prior page-table stores before subsequent implicit
# translations. FIX = stall sfence.vma in MEM until store_unit.empty_o (data_path.sv
# atomic_unit_stall |= sfencevmaM & ~lsu_store_drained; lsu.sv exposes store_drained_o)
# before TLBFlush+re-fetch. Store path drains independently (AMO_DRAIN precedent) -> no
# deadlock; empty-queue sfence does not stall. ifdef-gated (macro-off byte-identical).
# Set via ::SFENCE_DRAIN_FIX. Orthogonal to / compatible with HPTW_FSMEDGE_FIX.
if {[info exists ::SFENCE_DRAIN_FIX] && $::SFENCE_DRAIN_FIX} { lappend DEFINES SFENCE_DRAIN_FIX=1 }
# HPTWPROBE: FF-based shadow capture of the DTLB-fill / HPTW-re-lookup / dcache
# memory-system path, read via the debug bridge at 0x87D0_00xx. Diagnostic for the
# silicon-only sv39 DTLB-fill/re-lookup LIVELOCK (no BRAM; counters + state words).
# Gated; OFF for production. Set via ::HPTWPROBE (see src/out_hptwprobe/wrap.tcl).
if {[info exists ::HPTWPROBE] && $::HPTWPROBE} { lappend DEFINES HPTWPROBE=1 }
# STWCAP: FF-based shadow capture of the D-cache data-RAM write port + the
# D-cache->MIG AXI W-channel, read via the debug bridge at 0x87C0_00xx.
# Diagnostic for the silicon store-corruption (last-2-bytes-duplicated). No BRAM;
# last-2 write/beat latches + free-running counters. Gated; OFF for production.
# Set via ::STWCAP (see src/out_stwcap/wrap.tcl).
if {[info exists ::STWCAP] && $::STWCAP} { lappend DEFINES STWCAP=1 }
# RFLPROBE: 2026-06-18 — expose the L2 outport REFILL/READ path (l2_cache_outport
# read FSM + the L2<->MIG AR/R handshake) as dbg_rf_* output ports threaded
# data_path -> rv64imac_top -> soc_top (bound via .*), so an ILA can see the stuck
# refill AR address, whether AR was accepted, whether any R beats returned, and
# which read-FSM state is wedged at the create_linear silicon hang. Pure
# observation (combinational taps of existing FSM regs/AXI wires; no BRAM, no
# functional change). Gated; OFF for production. Set via ::RFLPROBE
# (see src/out_refill/wrap.tcl).
if {[info exists ::RFLPROBE] && $::RFLPROBE} { lappend DEFINES RFLPROBE=1 }
# COREPROBE: 2026-06-18 — expose the CORE pipeline / fetch / trap state (current_pc_if,
# inst_valid_if2/id/exe/mem/wb, rob_stall/lsu_stall/atomic_unit_stall/flush_div, commit
# exception/mret/sret/exception_inflight, rob_head/next_rob_id/rob_n) as dbg_c_* output
# ports threaded data_path -> rv64imac_top -> soc_top (bound via .*), so an ILA can read
# off WHERE the core PC is wedged and WHY at the create_linear silicon hang (the L2 D-
# outport is IDLE — core wedge, no data-mem transaction). Pure observation (combinational
# taps of existing pipeline regs; no BRAM, no functional change). Gated; OFF for
# production. Set via ::COREPROBE (see src/out_core/wrap.tcl).
if {[info exists ::COREPROBE] && $::COREPROBE} { lappend DEFINES COREPROBE=1 }
# ICACHE_NOHIT: force the icache to always miss (every fetch refills from DRAM).
# bug#4 bring-up test/workaround. DECOUPLED from CAP_BUILD 2026-06-12: it makes
# the core wedge on back-to-back fetches before reaching the store, so the store
# shadow-capture can't see the store. Now gated on ::NOHIT only.
if {[info exists ::NOHIT] && $::NOHIT} { lappend DEFINES ICACHE_NOHIT=1 }

## ---------- Packages (must be read first) ----------
read_verilog -sv $SOC_DIR/core/cvw.sv
read_verilog -sv $SOC_DIR/debug/debug_pkg.sv
read_verilog -sv $SOC_DIR/core/lib.sv
read_verilog -sv $SOC_DIR/uncore/plic/plic_pkg.sv

## ---------- AXI Interconnect (PULP) ----------
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_pkg.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/cf_math_pkg.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_intf.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/delta_counter.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/counter_axi.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/lzc_axi.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/addr_decode.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/rr_arb_tree.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/spill_register.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/fifo_v3.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_demux.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_mux.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_err_slv.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_xbar.sv
# Y2 CDC bridge dependencies
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/sync.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/binary_to_gray.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/gray_to_binary.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/cdc_fifo_gray.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_cdc.sv
read_verilog -sv $SOC_DIR/AxiInterconnect/axi_intercon.sv

## ---------- Generic library modules (MMU support) ----------
read_verilog -sv $SOC_DIR/core/generic/adder.sv
read_verilog -sv $SOC_DIR/core/generic/aplusbeq0.sv
read_verilog -sv $SOC_DIR/core/generic/arrs.sv
read_verilog -sv $SOC_DIR/core/generic/binencoder.sv
read_verilog -sv $SOC_DIR/core/generic/counter.sv
read_verilog -sv $SOC_DIR/core/generic/csa.sv
read_verilog -sv $SOC_DIR/core/generic/decoder.sv
read_verilog -sv $SOC_DIR/core/generic/lzc.sv
read_verilog -sv $SOC_DIR/core/generic/mux.sv
read_verilog -sv $SOC_DIR/core/generic/neg.sv
read_verilog -sv $SOC_DIR/core/generic/onehotdecoder.sv
read_verilog -sv $SOC_DIR/core/generic/or_rows.sv
read_verilog -sv $SOC_DIR/core/generic/priorityonehot.sv
read_verilog -sv $SOC_DIR/core/generic/prioritythermometer.sv

## ---------- Flop modules ----------
read_verilog -sv $SOC_DIR/core/generic/flop/flop.sv
read_verilog -sv $SOC_DIR/core/generic/flop/flopen.sv
read_verilog -sv $SOC_DIR/core/generic/flop/flopenl.sv
read_verilog -sv $SOC_DIR/core/generic/flop/flopenr.sv
read_verilog -sv $SOC_DIR/core/generic/flop/flopenrc.sv
read_verilog -sv $SOC_DIR/core/generic/flop/flopr.sv
read_verilog -sv $SOC_DIR/core/generic/flop/synchronizer.sv

## ---------- TLB files ----------
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlb.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlbcam.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlbcamline.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlbcontrol.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlblru.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlbmixer.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlbram.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/tlbramline.sv
read_verilog -sv $SOC_DIR/core/mmu/tlb/vm64check.sv

## ---------- MMU files ----------
read_verilog -sv $SOC_DIR/core/mmu/adrdec.sv
read_verilog -sv $SOC_DIR/core/mmu/adrdecs.sv
read_verilog -sv $SOC_DIR/core/mmu/hptw.sv
read_verilog -sv $SOC_DIR/core/mmu/mmu.sv
read_verilog -sv $SOC_DIR/core/mmu/pmachecker.sv
read_verilog -sv $SOC_DIR/core/mmu/pmpadrdec.sv
read_verilog -sv $SOC_DIR/core/mmu/pmpchecker.sv

## ---------- Core files ----------
read_verilog -sv $SOC_DIR/core/alignment_units.sv
read_verilog -sv $SOC_DIR/core/alu_control.sv
read_verilog -sv $SOC_DIR/core/mul_unit.sv
read_verilog -sv $SOC_DIR/core/mul_full_result.sv
read_verilog -sv $SOC_DIR/core/div_unit.sv
read_verilog -sv $SOC_DIR/core/branch_controller.sv
read_verilog -sv $SOC_DIR/core/csr_file.sv
read_verilog -sv $SOC_DIR/core/imm_gen.sv
read_verilog -sv $SOC_DIR/core/decode_control.sv
read_verilog -sv $SOC_DIR/core/reg_file.sv
read_verilog -sv $SOC_DIR/core/rom.sv
read_verilog -sv $SOC_DIR/core/forwarding_unit.sv
read_verilog -sv $SOC_DIR/core/hazard_controller.sv
read_verilog -sv $SOC_DIR/core/pipeline_controller.sv
read_verilog -sv $SOC_DIR/core/decompressor.sv
read_verilog -sv $SOC_DIR/core/iadu.sv
read_verilog -sv $SOC_DIR/core/exception_encoder.sv
read_verilog -sv $SOC_DIR/core/alu.sv
read_verilog -sv $SOC_DIR/core/data_path.sv
read_verilog -sv $SOC_DIR/core/control_unit.sv
read_verilog -sv $SOC_DIR/core/core_dbg_fsm.sv
read_verilog -sv $SOC_DIR/core/rv64imac_top.sv

## ---------- LSU ----------
read_verilog -sv $SOC_DIR/core/lsu/amo_unit.sv
read_verilog -sv $SOC_DIR/core/lsu/load_bsel_decoder.sv
read_verilog -sv $SOC_DIR/core/lsu/load_unit.sv
read_verilog -sv $SOC_DIR/core/lsu/store_unit.sv
read_verilog -sv $SOC_DIR/core/lsu/lsu_controller.sv
read_verilog -sv $SOC_DIR/core/lsu/lsu.sv

## ---------- ROB ----------
read_verilog -sv $SOC_DIR/core/rob/rob.sv
read_verilog -sv $SOC_DIR/core/rob/rst.sv

## ---------- Crypto extensions (bitmanip required by alu.sv; AES disabled) ----------
read_verilog -sv $SOC_DIR/core/crypto/crypto_bitmanip_lib.sv
# read_verilog -sv $SOC_DIR/core/crypto/aes_unit.sv
# read_verilog -sv $SOC_DIR/core/crypto/crypto_unit.sv

## ---------- PQC extensions (disabled) ----------
# read_verilog     $SOC_DIR/core/pqc/adder_16x16.v
# read_verilog     $SOC_DIR/core/pqc/sub_32x32.v
# read_verilog     $SOC_DIR/core/pqc/multiplier_16x16.v
# read_verilog -sv $SOC_DIR/core/pqc/montgomery.sv
# read_verilog -sv $SOC_DIR/core/pqc/pqc_top.sv

## ---------- L2 Cache / Memory ----------
read_verilog -sv $SOC_DIR/core/data_mem.sv
read_verilog -sv $SOC_DIR/core/data_mem_cache.sv
read_verilog -sv $SOC_DIR/core/inst_mem.sv
read_verilog -sv $SOC_DIR/core/l2_cache.sv
read_verilog -sv $SOC_DIR/core/axi_mem_slave.sv
read_verilog -sv $SOC_DIR/core/axi_mig_id_adapter.sv
read_verilog -sv $SOC_DIR/core/l2_cache_axi.sv
read_verilog -sv $SOC_DIR/core/l2_cache_core_vipt.sv
read_verilog -sv $SOC_DIR/core/l2_cache_core.sv
read_verilog -sv $SOC_DIR/core/l2_cache_data_ram.sv
read_verilog -sv $SOC_DIR/core/l2_cache_outport.sv
read_verilog -sv $SOC_DIR/core/l2_cache_tag_ram.sv
read_verilog     $SOC_DIR/core/l2_cache_32.v
read_verilog -sv $SOC_DIR/core/l2_cache_axi_32.sv
read_verilog     $SOC_DIR/core/l2_cache_core_32_vipt.v
read_verilog     $SOC_DIR/core/l2_cache_core_32.v
read_verilog     $SOC_DIR/core/l2_cache_data_ram_32.v
read_verilog     $SOC_DIR/core/l2_cache_outport_32.v
read_verilog     $SOC_DIR/core/l2_cache_tag_ram_32.v

## ---------- SRAM wrapper ----------
read_verilog -sv $SOC_DIR/core/sram_32k_wrapper.sv

## ---------- Wishbone interconnect ----------
read_verilog     $SOC_DIR/WishboneInterconnect/wb_intercon_1.2.2-r1/wb_mux.v
read_verilog -sv $SOC_DIR/WishboneInterconnect/wb_intercon.sv
read_verilog -sv $SOC_DIR/WishboneInterconnect/wishbone_controller.sv

## ---------- AXI-to-Wishbone bridge (ZipCPU) ----------
read_verilog     $SOC_DIR/axi2wb_bridge/skidbuffer.v
read_verilog     $SOC_DIR/axi2wb_bridge/sfifo.v
read_verilog     $SOC_DIR/axi2wb_bridge/axi_addr.v
read_verilog     $SOC_DIR/axi2wb_bridge/aximrd2wbsp.v
read_verilog     $SOC_DIR/axi2wb_bridge/aximwr2wbsp.v
read_verilog     $SOC_DIR/axi2wb_bridge/wbarbiter.v
read_verilog     $SOC_DIR/axi2wb_bridge/axim2wbsp.v

## ---------- Peripherals ----------
read_verilog     $SOC_DIR/uncore/gpio/gpio_defines.v
read_verilog -sv $SOC_DIR/uncore/gpio/bidirec.sv
read_verilog -sv $SOC_DIR/uncore/gpio/gpio_top.sv
read_verilog     $SOC_DIR/uncore/spi/fifo4.v
read_verilog -sv $SOC_DIR/uncore/spi/simple_spi.sv
read_verilog     $SOC_DIR/uncore/uart/uart_defines.v
read_verilog     $SOC_DIR/uncore/uart/raminfr.v
read_verilog     $SOC_DIR/uncore/uart/uart_receiver.v
read_verilog     $SOC_DIR/uncore/uart/uart_regs.v
read_verilog     $SOC_DIR/uncore/uart/uart_rfifo.v
read_verilog     $SOC_DIR/uncore/uart/uart_sync_flops.v
read_verilog     $SOC_DIR/uncore/uart/uart_tfifo.v
read_verilog     $SOC_DIR/uncore/uart/uart_top.v
read_verilog     $SOC_DIR/uncore/uart/uart_transmitter.v
read_verilog     $SOC_DIR/uncore/uart/uart_wb.v
read_verilog -sv $SOC_DIR/uncore/clint/clint_wb.sv
read_verilog -sv $SOC_DIR/uncore/clint/clint_top.sv
read_verilog     $SOC_DIR/uncore/ptc/ptc_defines.v
read_verilog     $SOC_DIR/uncore/ptc/ptc_top.v
read_verilog     $SOC_DIR/uncore/i2c/rtl/i2c_master_defines.v
read_verilog     $SOC_DIR/uncore/i2c/rtl/i2c_master_bit_ctrl.v
read_verilog     $SOC_DIR/uncore/i2c/rtl/i2c_master_byte_ctrl.v
read_verilog     $SOC_DIR/uncore/i2c/rtl/i2c_master_top.v
read_verilog -sv $SOC_DIR/uncore/plic/plic_gateway.sv
read_verilog -sv $SOC_DIR/uncore/plic/plic_core.sv
read_verilog -sv $SOC_DIR/uncore/plic/plic_top.sv

## ---------- Debug Unit ----------
read_verilog -sv $SOC_DIR/debug/dtm.sv
read_verilog -sv $SOC_DIR/debug/dm.sv
read_verilog -sv $SOC_DIR/debug/debug_top.sv
if {$ONBOARD_JTAG} {
    # BSCANE2 bridge to the Xilinx config TAP (selected by USE_FPGA_JTAG)
    read_verilog -sv $SOC_DIR/debug/bscan_tap.sv
    read_verilog -sv $SOC_DIR/debug/sticky_flag.sv
}

## ---------- IO Mux ----------
read_verilog -sv $SOC_DIR/io_mux.sv

## ---------- SoC Top ----------
read_verilog -sv $SOC_DIR/soc_top.sv

## =============================================================================
## MIG 7-Series DDR2 Controller RTL (synthesis version, NOT sim)
## =============================================================================

# -- clocking --
read_verilog $MIG_DIR/rtl/clocking/mig_7series_v4_1_clk_ibuf.v
read_verilog $MIG_DIR/rtl/clocking/mig_7series_v4_1_infrastructure.v
read_verilog $MIG_DIR/rtl/clocking/mig_7series_v4_1_iodelay_ctrl.v
read_verilog $MIG_DIR/rtl/clocking/mig_7series_v4_1_tempmon.v

# -- controller --
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_arb_mux.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_arb_row_col.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_arb_select.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_bank_cntrl.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_bank_common.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_bank_compare.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_bank_mach.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_bank_queue.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_bank_state.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_col_mach.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_mc.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_rank_cntrl.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_rank_common.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_rank_mach.v
read_verilog $MIG_DIR/rtl/controller/mig_7series_v4_1_round_robin_arb.v

# -- ecc --
read_verilog $MIG_DIR/rtl/ecc/mig_7series_v4_1_ecc_buf.v
read_verilog $MIG_DIR/rtl/ecc/mig_7series_v4_1_ecc_dec_fix.v
read_verilog $MIG_DIR/rtl/ecc/mig_7series_v4_1_ecc_gen.v
read_verilog $MIG_DIR/rtl/ecc/mig_7series_v4_1_ecc_merge_enc.v
read_verilog $MIG_DIR/rtl/ecc/mig_7series_v4_1_fi_xor.v

# -- ip_top --
read_verilog $MIG_DIR/rtl/ip_top/mig_7series_v4_1_memc_ui_top_axi.v
read_verilog $MIG_DIR/rtl/ip_top/mig_7series_v4_1_mem_intfc.v

# -- phy --
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_byte_group_io.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_byte_lane.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_calib_top.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_if_post_fifo.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_mc_phy.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_mc_phy_wrapper.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_of_pre_fifo.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_4lanes.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ck_addr_cmd_delay.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_dqs_found_cal.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_dqs_found_cal_hr.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_init.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_cntlr.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_data.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_edge.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_lim.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_mux.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_po_cntlr.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_samp.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_oclkdelay_cal.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_prbs_rdlvl.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_rdlvl.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_tempmon.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_top.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_wrcal.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_wrlvl.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_phy_wrlvl_off_delay.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_ddr_prbs_gen.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_poc_cc.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_poc_edge_store.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_poc_meta.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_poc_pd.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_poc_tap_base.v
read_verilog $MIG_DIR/rtl/phy/mig_7series_v4_1_poc_top.v

# -- ui --
read_verilog $MIG_DIR/rtl/ui/mig_7series_v4_1_ui_cmd.v
read_verilog $MIG_DIR/rtl/ui/mig_7series_v4_1_ui_rd_data.v
read_verilog $MIG_DIR/rtl/ui/mig_7series_v4_1_ui_top.v
read_verilog $MIG_DIR/rtl/ui/mig_7series_v4_1_ui_wr_data.v

# -- axi --
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_ctrl_addr_decode.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_ctrl_read.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_ctrl_reg.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_ctrl_reg_bank.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_ctrl_top.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_ctrl_write.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_ar_channel.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_aw_channel.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_b_channel.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_cmd_arbiter.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_cmd_fsm.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_cmd_translator.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_fifo.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_incr_cmd.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_r_channel.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_simple_fifo.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_w_channel.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_wrap_cmd.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_axi_mc_wr_cmd_fsm.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_a_upsizer.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_axi_register_slice.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_axi_upsizer.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_axic_register_slice.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_carry_and.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_carry_latch_and.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_carry_latch_or.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_carry_or.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_command_fifo.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_comparator.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_comparator_sel.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_comparator_sel_static.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_r_upsizer.v
read_verilog $MIG_DIR/rtl/axi/mig_7series_v4_1_ddr_w_upsizer.v

# -- MIG top wrappers (SYNTHESIS version — NOT sim) --
read_verilog $MIG_DIR/rtl/mig_7series_0.v
read_verilog $MIG_DIR/rtl/mig_7series_0_mig.v

## ---------- Synthesis Wrapper (top-level) ----------
read_verilog -sv $SRC_DIR/soc_top_synth_wrapper.sv

## =============================================================================
## STEP 2: Read Constraints
## =============================================================================

# MIG DDR2 pin/timing constraints
read_xdc $MIG_DIR/constraints/mig_7series_0.xdc

# SoC-level pin constraints (UART, JTAG, GPIO, reset).
# Onboard-JTAG build drops the Pmod JTAG pin block (those ports no longer exist
# under USE_FPGA_JTAG); BSCANE2 needs no pin constraints.
if {$ONBOARD_JTAG} {
    read_xdc $SOC_DIR/pin-assignment-bscan.xdc
} else {
    read_xdc $SOC_DIR/pin-assignment.xdc
}

# (warning_waivers.tcl already sourced at top of script — zero-warning policy)

# 2026-06-08 ILA MARK_DEBUG attrs (hw021_clean_ila). Only read if env var
# CONCORDIA_ILA_BUILD=1 — production builds skip this.
# 2026-06-17: ::ILA_MARK_DEBUG_XDC overrides the default file (full absolute path)
# so a wrap.tcl can point at a purpose-built superset (e.g. storewalk_mark_debug.xdc)
# without editing this script. Falls back to $SOC_DIR/ila_mark_debug.xdc.
if {[info exists ::env(CONCORDIA_ILA_BUILD)] && $::env(CONCORDIA_ILA_BUILD) == "1"} {
    set _ila_xdc $SOC_DIR/ila_mark_debug.xdc
    if {[info exists ::ILA_MARK_DEBUG_XDC]} { set _ila_xdc $::ILA_MARK_DEBUG_XDC }
    if {[file exists $_ila_xdc]} {
        read_xdc $_ila_xdc
        puts "INFO: ILA mark_debug XDC loaded: $_ila_xdc (CONCORDIA_ILA_BUILD=1)"
    } else {
        puts "WARN: CONCORDIA_ILA_BUILD=1 but mark_debug XDC not found: $_ila_xdc"
    }
}

## =============================================================================
## STEP 3: Set include directories and defines
## =============================================================================

set_property include_dirs $INCDIRS [current_fileset]

foreach def $DEFINES {
    set_property verilog_define $DEFINES [current_fileset]
}

## =============================================================================
## STEP 4: Synthesize
## =============================================================================

set_property part $PART [current_project]
set_property top $TOP [current_fileset]

set_param general.maxThreads 8

puts "INFO: Starting synthesis..."
## -directive default + -retiming: lets Vivado balance pipeline-register
## placement across the LSU→HPTW→TLB→ROB and ICache-tag→IF/ID combinational
## chains identified as critical at 50 MHz. Trades a few % LUTs for better
## logic-depth distribution. With PMP_ENTRIES dropped 64→16, total LUT count
## should still fit comfortably within 80% of XC7A100T.
synth_design -top $TOP -part $PART \
    -include_dirs $INCDIRS \
    -verilog_define [join $DEFINES " -verilog_define "] \
    -flatten_hierarchy rebuilt \
    -directive default \
    -retiming

puts "INFO: Synthesis complete."

## =============================================================================
## STEP 4b: Y2 — DO NOT force ui_clk period.
## =============================================================================
## Under Y2_DUAL_CLOCK, ui_clk runs at its natural MIG rate (~81.25 MHz) and
## core_clk = ui_clk / 3 (~27.08 MHz) via a soft fabric divider + BUFG in
## soc_top_synth_wrapper.sv. The core_clk generated-clock constraint is added
## by run_impl_y2.tcl after place_design has the BUFG cell in hand. We do NOT
## override pll_clk3_out here — see CLAUDE.md Common Issue #30.
puts "INFO: Y2 — leaving ui_clk at natural MIG-PLLE2 rate (no period override)."

## =============================================================================
## STEP 5: Write outputs
## =============================================================================

# Write synthesized checkpoint
write_checkpoint -force $OUT_DIR/${TOP}_synth.dcp

# Write utilization report
report_utilization -file $OUT_DIR/utilization_synth.rpt

# Write timing summary
report_timing_summary -file $OUT_DIR/timing_summary_synth.rpt

# Write DRC report
report_drc -file $OUT_DIR/drc_synth.rpt

set end_time [clock seconds]
set elapsed [expr {$end_time - $start_time}]
puts "============================================================"
puts " Synthesis completed in ${elapsed}s"
puts " Checkpoint: $OUT_DIR/${TOP}_synth.dcp"
puts " Reports:    $OUT_DIR/"
puts "============================================================"

## =============================================================================
## STEP 6: Implementation (disabled — synth-only run to check LUT count)
## =============================================================================
# puts "INFO: Running opt_design..."
# opt_design
# write_checkpoint -force $OUT_DIR/${TOP}_opt.dcp
# report_utilization -file $OUT_DIR/utilization_opt.rpt
#
# puts "INFO: Running place_design..."
# place_design
# write_checkpoint -force $OUT_DIR/${TOP}_placed.dcp
# report_utilization -file $OUT_DIR/utilization_placed.rpt
#
# puts "INFO: Running route_design..."
# route_design
# write_checkpoint -force $OUT_DIR/${TOP}_routed.dcp
#
# report_utilization     -file $OUT_DIR/utilization_routed.rpt
# report_timing_summary  -file $OUT_DIR/timing_summary_routed.rpt
# report_drc             -file $OUT_DIR/drc_routed.rpt
