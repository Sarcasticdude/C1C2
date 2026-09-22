## =============================================================================
## wrap_xv6_act.tcl — Concordia-2 Y2 bitstream for the xv6 boot (2026-09-15).
## Base: /home/ali/yocto_new/c2-fixes-sim/wrap_tlbfix.tcl (last built bitstream, 2026-09-11,
##       routed WNS +0.833 ns): same functional define stack, clocks (CORE_CLK_MMCM /8) and
##       implementation directives.
## Changes vs base:
##   - all DEBUG-INSTRUMENT defines removed (STWATCH*, PCWITNESS, CT_* flight recorder,
##     HIWORDPROBE, ROBSTALL_CLASS, ...) so the netlist matches the Verilator-verified design
##     (src/filelist.f) and nothing writes the DRAM ring at 0x84000000.
##   - L2WR_GIVEUP / CDC_RDATA_SYNC_FIX set explicitly (PRODUCTION-REQUIRED, auto-on anyway).
##   - + the 30 ACT/xv6 fixes of 2026-09-14/15 (docs/ACT_TEST_STATUS.md): verified in sim by
##     ACT 243/243 and xv6 booting to `init: starting sh`.
##   - SIM_INT_GEN (simulation-only MEIP/SEIP register) is NOT set.
## Every `set` line must stay ABOVE the `source` line.
## =============================================================================
set ::IDX_FIX             1
set ::SPANFIX            1
set ::STDATFWFIX         1
set ::STFWD_HIWORD_FIX   1
set ::STFWD_STALL        1
set ::LDALIGN_HIWORD_FIX 1
set ::LDALIGN_LATCH      1
set ::BRAMCOLFIX         1
set ::LDRET_ACKLATCH     1
set ::DCACHE_B2B_STALL   1
set ::L2RD_SETTLE_STALL  1
set ::L2RD_SETTLE_STALL2 1
set ::ICACHE_B2B_STALL   1
set ::HPTWFIX            1
set ::HPTW_FSMEDGE_FIX   1
set ::SFENCE_DRAIN_FIX   1
set ::HPTW_STORE_ORDER_FIX 1
set ::HPTW_STALE_ACK_FIX 1
set ::L2_OUTPORT_WDOG    1
set ::ICWAIT_REDIRECT_FIX 1
set ::MMIO_HPTW_WDOG    1
set ::SBEAT_RDWDOG      1
set ::UC_RSKID          1
set ::UC_BSKID          1
set ::HPTW_NATIVE_ACK    1
set ::HPTW_NATIVE_INTACK 1
set ::WB_SEL_WIDTH_FIX   1
set ::L2LOOKUP_ESCAPE 0
set ::HPTW_UC_SETTLE 1
set ::UC_FLUSH_AXI_SAFE 1
set ::UC_SPEC_GUARD 0
set ::UC_AXSIZE_REAL 0
set ::INT_BOUNDARY_GATE 1
set ::INST_AF_ENABLE 1
set ::FENCEI_ICACHE_INVAL 1
set ::SYS_TW_TVM_TRAP 1
set ::PMP_DATA_FAULT_ENFORCE 1
set ::AMO_RMW_STALE_FIX 1
set ::RDBLK_WPEND_TO 1
set ::FENCEI_DCACHE_DRAIN 1
set ::UC_FLUSH_COMMITSTORE_FIX 1
set ::CORE_CLK_MMCM 1
set ::CORE_CLK_MMCM_FBBUF_OFF 1
set ::HOLD_CLEAN_GATE 1
set ::HOLD_UNCERTAINTY 0.30
set ::SBEAT_LINECLR 1
set ::L2_GIVEUP_FAULT 1
set ::L2_OUTPORT_WDOG_RETRIES 63
set ::L2_POISON_NOINSTALL 1
set ::L2ACK_WDOG 1
set ::GIVEUP_FAULT_ALLPATHS 1
set ::L2RD_SETTLE_ROWHOLD 1
set ::L2RD_SWAP_DEFER 1
set ::STFWD_LD_SETTLE 1
set ::DCACHE_WB2B_STALL 1
set ::SBEAT_WRITE 1
set ::ICLDRET_ACKLATCH 1
set ::CVW_ICACHE 1
set ::OPT_DIRECTIVE       NoBramPowerOpt
set ::PLACE_DIRECTIVE     ExtraTimingOpt
set ::PHYSOPT_DIRECTIVE   AggressiveExplore
set ::ROUTE_DIRECTIVE     Explore
set ::EXTRA_PLACE_PHYSOPT 1
set ::EPC_INT_NEXT 1
set ::ROB_STALE_EXC_FIX 1
set ::FENCEI_L1_DRAIN 1
set ::IFAULT_DELIVER_FIX 1
set ::SATP_WRITE_REFETCH 1
set ::DPRECHECK_FIX 1
set ::DFAULT_DEFER_EPC 1
set ::L2WR_GIVEUP 1
set ::CDC_RDATA_SYNC_FIX 1

## ---- 2026-09-14/15 ACT + xv6 fixes ----
set ::FENCEI_ICACHE_POSTDRAIN 1
set ::COUNTEREN_TM 1
set ::CSR_NONEXIST_READ_TRAP 1
set ::ZERO_INST_ILLEGAL 1
set ::DPRECHECK_AF_LATCH 1
set ::ATOMIC_MISALIGN_AF 1
set ::ATOMIC_ACCESS_TYPE 1
set ::AMO_TRAP_KILL 1
set ::IMMU_MMODE_LIVE_PC 1
set ::PMP_BARE_DATA_CHECK 1
set ::STORE_FAULT_CANCEL 1
set ::TVM_SATP_READ_TRAP 1
set ::IFAULT_HOLD_REDIRECT_CLR 1
set ::PMPADDR_WARL_54 1
set ::PMP_LOCK_RULES 1
set ::PTW_AF_ACCESS_TYPE 1
set ::SENVCFG_CSR 1
set ::UC_WADDR_8B_FIX 1
set ::CLINT_WB64 1
set ::XRET_INT_POSTSTATE 1
set ::WFI_U_ILLEGAL 1
set ::WFI_WAIT 1
set ::XRET_PRIV_ILLEGAL 1
set ::MSTATUS_WARL 1
set ::MENVCFG_FIOM 1
set ::SRET_MPRV_CLR 1
set ::MEDELEG_18_19 1
set ::ZICNTR_M 1
set ::SRET_PRIV_FETCH 1
set ::XRET_STALL_HOLD 1
set ::AXI_WAIT_NO_FORCE 1

## DCWCNT (2026-09-16): count the D-cache write port on BOTH sides (LSU accepted/acked
## vs the cache's own data-RAM store-hit/fill writes). Read via CSR 0xdcc/0xdcd/0xdce.
## STQ_ORPHDBG (2026-09-17): ORPHAN-QUALIFIED gate attribution. STQ_DUP_ADDR did NOT fix
## the defect (290 -> 290 on silicon, twice), and CSR 0xdca (WHY) cannot name the gate --
## it latches the last refusal of ANY kind and reads 0x4 even in ZERO-orphan runs. These
## counters increment ONLY on the orphan event, plus a FALSE-DUPLICATE counter that tests
## the mechanism directly on the unfixed design.
# ROBPOPDBG (2026-09-17): g6 (!st_in_rob) is the MEASURED gate -- G6N=0x5ce == errors=0x5ce,
# every other gate zero, 0 false duplicates in 1.2M CAM hits. The store's ROB ENTRY vanished
# while the store was still at MEM. These counters say HOW, without assuming a cause:
#   rob.sv    -- every commit path a store head can take + the UN-GUARDED complete_wb hazard
#                (rob.sv:649 has no {in-range,valid,!complete} check; lsu/mul/div all do)
#   store_unit-- g6 refusal context: how stale the rob_id was, flush/trap proximity
# DCWCNT stays ON so og14.bin (the 1486-error baseline image) runs unchanged on this bitstream.
#set ::ROBPOPDBG 1  ;# DROPPED: G6total non-discriminating (flat 123k-202k across 0-1481 errors)
# STVALDBG: stage-2 blocked count + WHICH stage-1 qualifier killed st_valid_i before do_enq
# was ever evaluated. In simulation all stage-1 kills read ZERO across 1.12M store requests;
# if silicon also reads zero, the g6 attribution is sound. CSR 0xdf9-0xdfc.
# STQ8: store-queue depth 8 (independent of ROB depth). Tests whether the period-4 alignment
# nulls are set by STORE_QUEUE_DEPTH. In sim, depth 8 cut g6 refusals 56,790 -> 47,423.
# STALEDBG (2026-09-18): the full store-accounting chain + stale-entry probes.
#   CSR 0xdb0 {ROB stores dispatched, committed}   <- the reference count; unlike `presented`
#              it cannot alias on a recycled rob_id
#   0xdb1-3   orphan MEM-residency buckets + ORPHAN-qualified snapshot (the old G6firstSnap
#              triggered on the first REFUSAL: ~123k of those vs ~1.5k orphans)
#   0xdb4-5   divergence paths: enq-via-AMO, DOUBLE enqueue, comp_q entries killed by flush
#   0xdfd-f   stale comp_q entries, commit-CAM ADDRESS mismatch, raw rob_id match with and
#              without the liveness term, commit-CAM hits, released-while-refused
# Implies STQ_ACCT (reads acct_vd_q/acct_gone) -- enforced in run_synthesis_y2.tcl.
# STQ_ROBUST (2026-09-18): the ROB<->comp_q handshake redesign.
#  1. ROB-slot generation CAPTURED AT DISPATCH and carried id->exe->mem (lib.sv), making
#     (rob_id,gen) a unique instance identity. STQ_GEN_TAG instead QUERIES it at MEM
#     (lsu.sv:228 -> rob.sv:397) -- re-reading the very slot whose reallocation it must
#     detect, so a stale store matches the NEW occupant. That is why that tag never worked.
#  2. EXACT liveness: st_in_rob becomes "does this slot still hold THIS instance?",
#     replacing a modular-distance guess that cannot tell a ghost from a wrongly-popped
#     live store -- the ambiguity that loses the store.
#  3. HONEST backpressure: st_ready_o releases MEM only on capture, legitimate discard, or
#     PROVABLE death. Previously it reported only comp_full, so 13 of the 14 conditions
#     between MEM and the queue dropped the store while telling MEM "accepted".
#  4. complete_wb gains the {in-range, valid, !complete} guard that lsu/mul/div all carry
#     (measured unguarded: 819k out-of-range, 822k invalid, 1.23M already-complete of 2.5M).
# Verified in sim before building: ACT 243/245 (the 2 are the documented pre-existing hangs)
# and forkstress PASSED with every counter byte-identical to the pre-change baseline.
# v2 (2026-09-18, COMPLETED): the first STQ_ROBUST fixed how liveness is MEASURED but never
# touched the COMMIT CAM -- the one place a stale comp_q entry does its damage. That CAM
# matched on rob_id alone, so a leftover entry still satisfied the commit of a recycled id,
# the ROB still popped on someone else's entry, and the real store still died at MEM.
# v2 adds `rgen` (the CARRIED generation) to the comp_q entry and gates BOTH CAMs on it, so a
# stale entry carries an older instance's tag and can no longer satisfy a commit.
# Premise measured on out_chain: stale-entry cycles 174 (0 errors) -> 1,053,952 (1481 errors).
# Verified in sim before building: ACT 243/245 (the 2 are the documented pre-existing hangs)
# and forkstress PASSED with every counter byte-identical to baseline, incl. commit-CAM hits
# unchanged at 10176 -- so no legitimate commit is being rejected by the new gate.
set ::STQ_ROBUST 1
# STQ_COMPVALID_FIX: closes the SENTINEL hole, which STQ_ROBUST makes MORE likely.
# st_rob_id_o reports {ROB_BITS{1'b1}} = 31 when the commit CAM misses -- but 31 is a VALID
# head value, and st_comp_has_entry_o was merely !comp_empty, carrying no "which store". So
# head==31 + non-empty queue + CAM miss => the ROB commits anyway: the premature pop this
# whole fix exists to prevent. STQ_ROBUST rejects stale entries, so CAM misses become COMMON
# and the hole widens. Qualifying with commit_slot_found makes a miss mean "I do not have it".
# Measured harmless on silicon (its own counter read aliasLIVE=0, so it never blocked a
# legitimate commit) -- which is why it was useless ALONE, but is exactly right here.
set ::STQ_COMPVALID_FIX 1
# THE FIX under test + its evidence counter (CSR 0xdf9).
#set ::STQ_COMPVALID_FIX 1
# DCWCNT REMOVED (2026-09-17): proven dead. ACC==ACK exactly, RAMST==ACC, BADRAM=0,
# NOWAY=0, ZMASK=0, MULTI=0, SBB=0 -> the cache never sees the lost store. Frees the
# 15 CSRs 0xdcc-0xdda and their per-lane/per-way victim+fill counters for ROBPOPDBG.

set ::STDBG 1
set ::L2DBG 1
set ::OUT_DIR /home/ali/yocto_ACT/Concordia-2/src/out_fix3
file mkdir $::OUT_DIR

source /home/ali/yocto_ACT/Concordia-2/run_synth_then_impl_y2.tcl
