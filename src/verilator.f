# Filelist for Verilator simulation (rv64imac design)
# Updated to match VCS filelist.f with Verilator-compatible options

# Include paths
+incdir+soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/include
+incdir+soc/core
+incdir+soc/core/shared
+incdir+soc/uncore/uart
+incdir+soc/uncore/ptc
+incdir+soc/uncore/i2c/rtl

# Defines
+define+VIVADO_SIM
# SIM_DEBUG disabled: tb_mig_top SIM_DEBUG block has bitwise ops on unpacked
# rob_entries[] arrays that Verilator codegens as VlUnpacked &/~.
+define+USE_MIG_DDR2
+define+BEHAVIORAL_DDR
# IDX_FIX (2026-06-15): silicon I-cache fetch-corruption fix — glitch-free
# registered BRAM read index in l2_cache_core_32_vipt.v. Gated behind +define+IDX_FIX
# so the macro-off path is byte-identical. Remove this line to build the baseline.
# IADU_FIX (2026-06-15): mutually-exclusive UPSTREAM variant — breaks the
# combinational icache-index<->increment_pc_by_2 loop in rv64imac_top.sv so
# current_pc (the BRAM read index) stops oscillating mid-fetch. Verified 70/70
# PASS @ ITER=10 + span_sv39 gp=1 in isolation (IDX_FIX commented, IADU_FIX on).
# Enable exactly ONE of the two. Default left on IDX_FIX (the parallel baseline);
# switch to +define+IADU_FIX (and comment IDX_FIX) to build the upstream variant.
+define+IDX_FIX
# +define+IADU_FIX
# SPANFIX (2026-06-16): defensive stale-address-ACK guard in rv64imac_top.sv.
# Drops/stalls any icache ACK whose in-flight fetch address (outstanding_addr_q)
# does not word-match ([31:2]) the live fetch PC, so the IADU can never assemble
# a spanning 32-bit instruction's upper half from a foreign (stale) cache line —
# the silicon fdt_check_header slliw@0x80bbea82 corruption. INERT in event-driven
# sim (the PC is frozen during an outstanding miss so the compare always holds;
# verified 0 stale-ACKs under MIG-LITE), so the macro-off path is byte-identical.
# Complements IDX_FIX (index glitch) at the data-pairing boundary. Enable for
# silicon bitstreams. Comment out for a baseline build.
+define+SPANFIX

# STDATFWFIX (2026-06-16): silicon-physical store-data high-word drop. A *w
# (e.g. addiw) sign-extended ALU result EXE->ID forwarded into a BACK-TO-BACK
# store loses its high 32 bits on silicon (stores 0x0000_0000_82853af7 instead
# of 0xffff_ffff_82853af7); a 4-nop GAP or a full `li` is correct. RTL is clean
# (X3 directed repro stdatfw_x3.S passes in Verilator) -> the high word's slow
# forwarded sign-extension fanout does not settle in the back-to-back cycle on
# silicon. Fix = dont_touch'd placement-stable identity buffer on the full
# 64-bit forwarded store data (data_path.sv, mem_wdata_frw_mem) so [63:32] route
# with [31:0]. Pure identity -> value-EXACT for all operand classes -> INERT in
# zero-delay sim (macro-off path byte-identical). Enable for silicon bitstreams.
+define+STDATFWFIX

# STFWD_HIWORD_FIX (2026-06-16): PRODUCER-SIDE companion to STDATFWFIX, targeting
# the actual capture point of the high-word drop. The corrupt [63:32] is captured
# into reg_rdata2_exe (id_exe pipe reg) via the COMBINATIONAL EXE->ID forward of
# result_exe (data_path.sv:1081). At the producer (alu.sv:47) the *w high word is
# one 32-FANOUT replication of alu_result_w[31]; on a back-to-back forward that
# single high-fanout net skews/hold-violates vs the direct-ALU low word [31:0].
# Fix = build [63:32] from 4 independently-buffered, dont_touch'd, max_fanout=8
# copies of the sign bit so the high word co-routes/co-arrives with the low word.
# Value-EXACT (each net == alu_result_w[31]) -> INERT in zero-delay sim; macro-off
# path is byte-identical. Enable for silicon bitstreams.
+define+STFWD_HIWORD_FIX

# STFWD_STALL (2026-06-19): FUNCTIONAL fix for the silicon *w->sd store-data
# high-word drop — the Linux login blocker. A `*w` op (sext.w/addiw/addw/sllw)
# whose sign-extended result is forwarded BACK-TO-BACK into a `sd` loses its high
# 32 bits on silicon (stores 0x0000_0000_XXXXXXXX instead of 0xffff_ffff_XXXXXXXX);
# a 4-nop GAP or a full `li` is correct. The placement-only STDATFWFIX /
# STFWD_HIWORD_FIX above are INSUFFICIENT (drop persists on silicon) because they
# only re-route the same single-cycle combinational forward, they do not give the
# high word a settled cycle. STFWD_STALL detects "store in ID takes rs2 via the
# EXE-result forward (forward_rd2_id==001) AND producer in EXE is a *w op
# (is_word_exe)" and stalls the store ONE cycle (OR into rob_stall_id), so the
# store reads rs2 from a SETTLED source next cycle — mirrors the 4-nop gap. Unlike
# the placement fixes this CHANGES CYCLE TIMING, so it is verifiable in zero-delay
# sim (macro-OFF path is byte-identical: rob_stall_id reverts to the original
# expression). One-cycle self-clearing bubble; no deadlock; AMO/normal stores
# untouched. data_path.sv. Enable for silicon bitstreams.
+define+STFWD_STALL

# BRAMCOLFIX (2026-06-16): silicon-physical dual-port BRAM cross-port collision.
# The L2 data BRAMs (l2_cache_data_ram.sv / l2_cache_data_ram_32.v) have a
# read-only PORT0 (addr0_i = data_addr_x_r) and a write PORT1 (addr1_i =
# data_addr_m_r). During a line REFILL the cache core drives both addresses
# equal while PORT1 writes the refill beat -> a 7-series TDP BRAM same-address
# cross-port read-during-write returns UNDEFINED data, which feeds
# evict_data_w -> the DRAM writeback and corrupts evicted lines (trailing record
# bytes duplicated in DRAM). Fix = byte-merge the PORT1 write data into the
# PORT0 read on a same-address collision (Xilinx-native WRITE_FIRST bypass), so
# PORT0 is DETERMINISTIC with ZERO added latency. The PORT0 read during the
# refill collision is a functional don't-care; macro-off path is byte-identical
# -> INERT in zero-delay sim. Enable for silicon bitstreams.
+define+BRAMCOLFIX

# LDRET_ACKLATCH (2026-06-16): silicon-physical normal-load return high-word
# drop. On a cached load that hits L2 in a single cycle, the EXTERNAL
# inport_data_rd_o (l2_cache_core_vipt.sv) is a pure combinational mux off the
# SYNC-read data BRAM (data0..3_data_out_m_w) -> 4:1 way-mux -> 4:1 word-mux,
# and the core/ROB samples it on the SAME ack-cycle posedge (Common Issue #6:
# "inport_data_rd_o combinational, NOT stable post-ack; latch on ack cycle").
# On back-to-back single-cycle L2 hits the deep BRAM-read+way+word mux cone is
# still settling at the capture edge on silicon (the NEXT request's addr is
# already on addr0_i) and the load's high word loses sign-extension
# (0xffffffff82853af7 -> 0x0000000082853af7). The AMO path already latches on
# the ack cycle (lsu.sv:134-141); the normal-load path never did. Fix = register
# the FULLY-SELECTED doubleword into data_rd_q and present inport_data_rd_o +
# inport_ack_o from registered stages (+1 cycle), KEEPING the cache-internal
# combinational inport_ack_r for the request-buffer/error_q clears so internal
# throughput stays 1/cycle. The dummy_ack FSM, LSU completion, and HPTW own-ack
# all consume the external ack and shift +1 together -> the registered data and
# the delayed ack stay aligned; the core samples a STATIC flop, not a live mux
# cone. INERT in zero-delay sim (registered value == combinational value one
# cycle later); macro-off path is byte-identical. Enable for silicon bitstreams.
+define+LDRET_ACKLATCH

# DCACHE_B2B_STALL (2026-06-16): the LOGICAL fix for the silicon load-return
# high-word-zero. Module-level repro (run_memsys_matrix.sh) PROVED the mechanism
# is a READ-ADDRESS-TRANSITION on the data-RAM read port: addr0_i (sourced from
# the X-stage request, data_addr_x_r in l2_cache_core_vipt.sv) transitions to a
# new BRAM row on the cycle that row's registered read output is consumed, and in
# a marginal post-route cone the far (high) word is still settling -> captured
# wrong (got=0x00000000_82851ad8 exp=0xffffffff_82851ad8). Unlike LDRET (a
# same-ack-edge re-time that zero-delay sim cannot validate), this stall removes
# the trigger ENTIRELY and IS module-verifiable: it de-asserts inport_accept_o
# for exactly ONE cycle whenever an incoming read maps to a different data-RAM
# row than the read port pointed at last cycle, so the new row gets a full
# settled cycle before it is accepted/consumed (addr0_i does not transition on
# the consume edge). Matrix result: the sil SIL_ADDRTRANS (H2) and H1+H2 rows
# flip CORRUPT 476 -> PASS with this on; clean/H1 stay PASS; 918/918 checks, no
# deadlock. Throughput cost: one bubble only on a row-crossing back-to-back read
# (intra-line dword sweeps and idle-spaced reads to the same row are unaffected).
# Macro-off: byte-identical (the accept branch + hazard tracker are `ifdef-gated).
+define+DCACHE_B2B_STALL

# L2RD_SETTLE_STALL (2026-06-18): the ROBUST generalisation of DCACHE_B2B_STALL for
# the silicon L2 data-RAM high-word-zero. Grounded from out_*/build.log: each
# l2_cache_data_ram (2K x 64) maps to 4 RAMB36E1 tiles (16b each), and Synth
# [Synth 8-4480] could NOT merge the registered read into the BRAM output register,
# so a 64-bit read doubleword is stitched from 4 hard-macro tiles whose CLK-to-OUT
# can skew; on an addr0_i transition the far (high) tiles can still be settling at
# the consume edge -> high word zeroed (silmodel H2 sil_at). core_clk is ui_clk/8
# (~98 ns, huge setup slack) so this is a settling/skew effect, NOT setup-limited;
# only PREVENTING the read-row transition on the consume edge cures it (a downstream
# re-time like LDRET cannot, since the corruption is on the BRAM output the flop
# samples). Unlike DCACHE_B2B_STALL (STATE_LOOKUP + LOOKUP-only validity + a
# SelHPTW/NextSet-derived PREDICTED row), this tracks the ACTUAL read-port row
# (data_addr_x_r[..:3] == addr0_i) on EVERY cycle in EVERY state and stalls one
# bubble on ANY presented LOOKUP read whose real row transitions -> no predictor
# mismatch, no LOOKUP-only blind spot, so the "uncovered allocator pattern" cannot
# slip through. Strict one-shot (settle1_stalled_q) -> at most one bubble per
# transition, no deadlock. Composes with DCACHE_B2B_STALL (both `ifdef-gated accept
# branches; bubble stays a one-shot). Macro-off: byte-identical. Enable for silicon
# bitstreams (intended standalone D-cache read-settle setting).
+define+L2RD_SETTLE_STALL

# ICACHE_B2B_STALL (2026-06-16): the LOGICAL fix for the silicon FETCH-corruption
# high-PARCEL drop (word-spanning 32-bit instruction's upper half captured wrong:
# silicon high parcel 0x715d from a foreign line). The exact I-cache mirror of
# DCACHE_B2B_STALL, in l2_cache_core_32_vipt.v. Module-level repro
# (run_memsys_matrix_i.sh + tb/l2_cache_data_ram_32_silmodel.sv) PROVED the same
# READ-ADDRESS-TRANSITION mechanism on the 32-bit I-cache data-RAM read port:
# data_addr_x_r[..:3] (addr0_i, sourced from the X-stage fetch request) transitions
# to a new BRAM row on the cycle that row's registered read output is consumed; in
# a marginal post-route cone the far (high) PARCEL [31:16] — the half-word the IADU
# pairs into o_inst={i_inst[15:0],prev_inst[31:16]} — is still settling -> captured
# wrong (module repro got=0x0000_3378 exp=0xAAAA_3378; merged span_got=0x3378_0000
# vs span_exp=0x3378_AAAA). De-asserts inport_accept_o for exactly ONE cycle when an
# incoming fetch maps to a different data-RAM row than the read port pointed at last
# cycle, so the new row settles before consume (addr0_i does not transition on the
# consume edge). DISCRIMINATION (run_memsys_matrix_i.sh): only this guard flips the
# sil SIL_ADDRTRANS (H2) + H1+H2 rows CORRUPT(499/266)->PASS — IDX_FIX, BRAMCOLFIX,
# and IDX+COL all leave them CORRUPT (IDX_FIX stabilizes a transient live index but
# the registered index still transitions on the consume edge). Composes with IDX_FIX
# (the arm is held one extra cycle during the bubble, see the lookup_armed_q gate).
# 1456/1456 checks, no deadlock. Macro-off: byte-identical (accept branch + tracker
# + arm-compose are `ifdef-gated). Enable for silicon bitstreams.
+define+ICACHE_B2B_STALL

# HPTWFIX (2026-06-16): silicon HPTW post-flush/post-fault RE-WALK deadlock on the
# A/D hardware-update (UPDATE_PTE) write-back. ENVCFG_ADUE=1 (Linux sets
# menvcfg.ADUE), so a virtual STORE (or a store after a faulting load, the
# __set_fixmap / _save_context pattern) to a writable page whose leaf PTE has D=0
# makes the HPTW reach LEAF -> HPTWUpdateDA=1 -> WalkerState=UPDATE_PTE, which
# issues a PTE WRITE-BACK (HPTWRW[0]=1 -> dcache_wr_gated=8'hFF) to set the Dirty
# bit. The HPTW's own-ack tracker hptw_rd_accepted_q (data_path.sv ~2603) was
# armed ONLY on the HPTW's READ (dcache_rd_gated & dcache_cpu_accept_o); it never
# armed on the UPDATE_PTE WRITE -> hptw_own_ack stayed 0 -> hptw_bus_stall_input
# (DCacheBusStallM into the walker) stuck HIGH -> the FSM's UPDATE_PTE state loops
# on `if (DCacheBusStallM) UPDATE_PTE` (hptw.sv:329) FOREVER -> the store never
# retires (silicon: ~1 store / 200 s). The LDRET_ACKLATCH +1 ack-shift on the PTE-
# read path makes this worse but is not the root; the root is the missing WRITE
# arm. Fix = arm hptw_rd_accepted_q on the HPTW's own READ *or* WRITE acceptance
# ((dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o). Module-repro:
# hade_a_bit_update_test / hade_store_after_fault_test livelock to the sim_timeout
# (gp=0) macro-off, gp=1 PASS with this on; the megapage TLB-flush re-walk
# (hptw_megapage_tlbflush_test, no ADUE) passes either way. INERT for any walk that
# does not enter UPDATE_PTE (ADUE=0, or A=1 & D=1 leaves) -> macro-off path is
# byte-identical. Enable for silicon bitstreams.
+define+HPTWFIX

# HPTW_ACKWIDE_FIX (2026-06-17): silicon create_linear_mapping_page_table HPTW
# re-walk HANG (the "memory-access-slowness" blocker). SAME root cause as the
# DISCARDED TLB_REWALK_FIX: the HPTW leaves an L*_RD state only when
# hptw_own_ack = dcache_ack_o & hptw_rd_accepted_q pulses (hptw.sv:306/312/318/324
# gate on ~DCacheBusStallM), a ONE-CYCLE combinational AND of two INDEPENDENT flops
# (dcache_ack_o = cache LDRET_ACKLATCH ack_dly_q short net; hptw_rd_accepted_q =
# data_path arm flop set by a DEEP accept cone). On SILICON the registered ack net
# beats the deep arm cone by a cycle, the AND never coincides, and the walker is
# pinned in L*_RD forever.
# TLB_REWALK_FIX (a sticky own_ack latch) was DISPROVEN ON SILICON: a bitstream
# differing from baseline by ONLY +TLB_REWALK_FIX deterministically traps in early
# boot (scause=6, stval=0x8000000000081205, banner-only) on BOTH chips, because its
# set-priority latch carries hptw_own_ack=1 ONE CYCLE into the next L*_ADR state and
# that carry drives ~DCacheBusStallM on the design's longest cone (LSU->HPTW->TLB->
# PMP->ROB). HPTW_ACKWIDE_FIX is the megapage-safe replacement (data_path.sv): it
# captures the ack edge in ack_seen_q force-cleared the cycle hptw_rd drops, and
# advances on hptw_own_ack = own_rd_ack | (ack_seen_q & rd_gated & sel_hptw) — BOTH
# terms gated by the walker's RD indication, so hptw_own_ack can ONLY assert INSIDE
# an L*_RD state (NEVER into ADR/LEAF) for ALL walk depths (4KB L0, 2MB megapage L1,
# any L2 leaf). Faithful megapage repro: tb/tb_hptw_megapage_skew.sv +
# run_hptw_megapage_skew.sh (NOFIX +SILACK = HANG; ACKWIDE +SILACK = PASS, correct
# megapage leaf, PageType=01, 2 own-acks, L0_RD never entered). Also PASSES the 4KB
# scrutiny (tb_hptw_rewscrut.sv, incl FOREIGN_ACK/EARLY_ACK adversarial) and the
# flush matrix (tb_hptw_flush_rewalk.sv +SILACK). INERT in zero-delay sim (own_rd_ack
# fires the same cycle the live AND would; ack_seen_q clears entering ADR) ->
# macro-off path byte-identical. Enable for silicon. DO NOT also enable
# TLB_REWALK_FIX (discarded; would re-add the early-boot trap).
#
# HPTW_HELDLVL_FIX (2026-06-17): SUPERSEDES both HPTW_ACKWIDE_FIX and TLB_REWALK_FIX.
# Both of those were DISPROVEN by a FAITHFUL real-L2 cold-miss walk repro
# (tb/tb_hptw_walk_cache.sv + run_hptw_walk_cache.sh): on a COLD walk through the
# real l2_cache_core_vipt, BOTH ack-capture fixes capture the WRONG (L0-pointer) PTE
# 0x...40801 as the LEAF (BADPTE) even in zero-delay sim, while the bare-AND captures
# the correct leaf. Under the silicon arm-cone-late skew (+SILSKEW) the bare-AND ALSO
# corrupts to 0x40801 (the original create_linear blocker); ONLY HPTW_HELDLVL_FIX is
# correct in BOTH columns. ROOT CAUSE: the bare-AND happens to fire hptw_own_ack
# DURING L*_ADR (the prior level's late data-ack + still-set arm flop), which clears
# the arm flop so the stale entry-ack at the next L*_RD is rejected; the ack-capture
# fixes gate hptw_own_ack to fire ONLY inside RD, suppressing that ADR-cycle clear,
# so the stale entry-ack fires one cycle early and PRegEn captures the STALE prior-
# level ReadDataM -> wrong-level PTE -> bad TLB -> scause=6 store-addr-misalign trap.
# THE FIX (data_path.sv, Wally's contract, no HPTW change): present a TRUE HELD
# DCacheBusStallM level via rd_outstanding_q (re-armed FRESH each level: cleared
# whenever !hptw_rd_active, set the cycle after our read is accepted), so
# hptw_own_ack = dcache_ack_o & rd_outstanding_q & hptw_rd_active drops ONLY when the
# cache returns THIS level's valid+stable PTE data. Macro-off byte-identical.
# ENABLE THIS; leave HPTW_ACKWIDE_FIX and TLB_REWALK_FIX OFF (superseded).
#+define+HPTW_ACKWIDE_FIX
# HPTW_FSMEDGE_FIX (2026-06-17): SUPERSEDES HPTW_HELDLVL_FIX. Catches THIS level's
# ack with an FSM-edge-masked sticky latch (rejects the RD-cyc1 stale entry-ack via
# the ADR->RD edge, catches the real +1 ack at RD cyc>=2), with NO dependence on the
# skewed accept-derived flop — so it survives the silicon accept-cone skew that
# hangs both bare-AND and HPTW_HELDLVL_FIX, while still rejecting the stale entry-ack
# that makes TLB_REWALK_FIX/HPTW_ACKWIDE_FIX trap in cold boot. See data_path.sv
# HPTW_FSMEDGE_FIX block + HPTW_ACK_GROUNDTRUTH_FIX_2026_06_17.md. Macro-off
# byte-identical. ENABLE THIS; leave the other three HPTW fixes OFF.
#+define+HPTW_HELDLVL_FIX
+define+HPTW_FSMEDGE_FIX

# SFENCE_DRAIN_FIX (2026-06-17): silicon Linux create_linear_mapping_page_table /
# __set_fixmap HANG (store->walk visibility race). sfence.vma does NOT drain the LSU
# store queue (no `sfence` handling in lsu/*.sv; sfencevmaM only drives TLBFlush +
# re-fetch in data_path.sv) and the HPTW PTE-read (sel_hptw->dcache path) bypasses
# store-to-load forwarding (st_fwd is core-load only). On silicon the just-written
# PTE (a cached store) drains to L2 over many cycles (slow mig_clk CDC) while the
# post-sfence fixmap access TLB-misses and the walk reads the STALE PTE from L2 ->
# wrong translation -> hang (delay-sensitive: ecall round-trips between fixmap ops
# let it progress; removing them hangs). RISC-V SPEC VIOLATION: sfence.vma must order
# prior page-table stores before subsequent implicit translations. FIX (data_path.sv
# + lsu.sv): expose store_unit.empty_o as lsu_store_drained and stall the sfence in
# MEM (atomic_unit_stall |= sfencevmaM & ~lsu_store_drained) until the store queue is
# fully drained, THEN flush+re-fetch. Store path drains independently of the stall
# (AMO_DRAIN precedent) -> no deadlock; an sfence with an empty queue does NOT stall.
# INERT in zero-delay sim (queue drains in ~1 cyc) -> macro-off path byte-identical.
# Enable for silicon bitstreams.
+define+SFENCE_DRAIN_FIX

# L2_OUTPORT_WDOG (2026-06-18): recovery watchdog in l2_cache_outport.sv +
# axi_mig_id_adapter.sv. The L2 outport (and the id_adapter AR FSM) are strictly
# single-outstanding with NO timeout: a single lost/anomalous AXI beat on the
# L2<->CDC<->MIG path (a rare silicon CDC/timing event, NOT an RTL-functional
# defect — see L2_CACHE_HANG_2026_06_18.md / L2_OUTPORT_WDOG_2026_06_18.md)
# wedges the cache PERMANENTLY (the create_linear_mapping silicon boot hang:
# storewalk_B.csv DCacheBusStallM stuck, dcache_ack=0, STATE_REFILL/EVICT_WAIT).
# The watchdog converts that silent permanent wedge into a bounded, provably-
# correct recovery: a lost R re-issues the AR (re-fetches the whole line; data is
# authoritative), a lost B safely completes the write (W already in DDR). Bounded
# retries; on give-up the read force-completes WITH an error so the core faults
# VISIBLY instead of hanging. Off the fast path (counters run only while a txn is
# outstanding). Macro-off = byte-identical (verified by preprocessor diff vs HEAD).
# Default timeout 4096 core cycles (>> worst-case MIG latency; observed legit
# refill/evict maxstall in sim = 129). Enable for silicon bitstreams.
+define+SBEAT_FILL +define+HPTW_STALE_ACK_FIX +define+L2_OUTPORT_WDOG

# ICWAIT_REDIRECT_FIX (2026-06-18): fetch FSM IC_WAIT_ACK redirect-deadlock fix
# (rv64imac_top.sv). When a redirect (sfence.vma/fence.i/branch/trap) supersedes
# an in-flight fetch, the superseded request's icache_ack never arrives on
# silicon, so IC_WAIT_ACK (whose only other exit was icache_ack) hangs forever —
# the create_linear silicon boot hang, confirmed by core ILA (core_wedge.csv:
# ic_state_q=IC_WAIT_ACK, redirect_pending_q=1, ack=0).
# The fix is a BOUNDED NO-ACK WATCHDOG (counter ic_wait_cnt_q, trips at 1024 cyc):
# abort IC_WAIT_ACK to IC_IDLE only when `redirect_active && ic_wait_timeout`, so
# the FSM re-fetches the redirected PC. A naive instantaneous `else if
# (redirect_active)` abort was REJECTED — it desyncs the icache req/ack handshake
# on normal late-acking fetches (riscv-dv 0/70, 1-instr stall). The watchdog
# never trips in normal operation (real fetch acks << 1024 cyc) → riscv-dv 70/70
# PASS, byte-identical macro-off. icache_ack keeps priority (a real ack is never
# dropped). Enable for silicon bitstreams.
+define+ICWAIT_REDIRECT_FIX

# Packages and libs (must be compiled first)
soc/core/lib.sv
soc/debug/debug_pkg.sv
soc/core/cvw.sv

# Generic modules for MMU
soc/core/generic/adder.sv
soc/core/generic/aplusbeq0.sv
soc/core/generic/arrs.sv
soc/core/generic/binencoder.sv
soc/core/generic/counter.sv
soc/core/generic/csa.sv
soc/core/generic/decoder.sv
soc/core/generic/lzc.sv
soc/core/generic/mux.sv
soc/core/generic/neg.sv
soc/core/generic/onehotdecoder.sv
soc/core/generic/or_rows.sv
soc/core/generic/priorityonehot.sv
soc/core/generic/prioritythermometer.sv

# Flop modules for MMU
soc/core/generic/flop/flop.sv
soc/core/generic/flop/flopen.sv
soc/core/generic/flop/flopenl.sv
soc/core/generic/flop/flopenr.sv
soc/core/generic/flop/flopenrc.sv
soc/core/generic/flop/flopr.sv
soc/core/generic/flop/synchronizer.sv

# TLB files
soc/core/mmu/tlb/tlb.sv
soc/core/mmu/tlb/tlbcam.sv
soc/core/mmu/tlb/tlbcamline.sv
soc/core/mmu/tlb/tlbcontrol.sv
soc/core/mmu/tlb/tlblru.sv
soc/core/mmu/tlb/tlbmixer.sv
soc/core/mmu/tlb/tlbram.sv
soc/core/mmu/tlb/tlbramline.sv
soc/core/mmu/tlb/vm64check.sv

# MMU files
soc/core/mmu/adrdec.sv
soc/core/mmu/adrdecs.sv
soc/core/mmu/hptw.sv
soc/core/mmu/mmu.sv
soc/core/mmu/pmachecker.sv
soc/core/mmu/pmpadrdec.sv
soc/core/mmu/pmpchecker.sv

# Core files
soc/core/alignment_units.sv
soc/core/alu_control.sv
soc/core/mul_unit.sv
soc/core/mul_full_result.sv
soc/core/div_unit.sv
soc/core/branch_controller.sv
soc/core/csr_file.sv
soc/core/imm_gen.sv
soc/core/decode_control.sv
soc/core/reg_file.sv
soc/core/rom.sv
soc/core/forwarding_unit.sv
soc/core/hazard_controller.sv
soc/core/pipeline_controller.sv
soc/core/decompressor.sv
soc/core/iadu.sv

# LSU files
soc/core/lsu/amo_unit.sv
soc/core/lsu/load_bsel_decoder.sv
soc/core/lsu/load_unit.sv
soc/core/lsu/store_unit.sv
soc/core/lsu/lsu_controller.sv
soc/core/lsu/lsu.sv

soc/core/exception_encoder.sv
# keep crypto_bitmanip_lib.sv: alu.sv unconditionally instantiates clmul/xperm/zip
soc/core/crypto/crypto_bitmanip_lib.sv
# soc/core/crypto/aes_unit.sv             # disabled — matches 100T FPGA build
# soc/core/crypto/crypto_unit.sv          # disabled — matches 100T FPGA build
# soc/core/pqc/adder_16x16.v             # disabled — matches 100T FPGA build
# soc/core/pqc/sub_32x32.v              # disabled — matches 100T FPGA build
# soc/core/pqc/multiplier_16x16.v       # disabled — matches 100T FPGA build
# soc/core/pqc/montgomery.sv            # disabled — matches 100T FPGA build
# soc/core/pqc/pqc_top.sv               # disabled — matches 100T FPGA build
soc/core/alu.sv
soc/core/rob/rob.sv
soc/core/rob/rst.sv
soc/core/data_path.sv
soc/core/control_unit.sv
soc/core/core_dbg_fsm.sv
soc/core/rv64imac_top.sv

# Wishbone interconnect files
soc/WishboneInterconnect/wb_intercon_1.2.2-r1/wb_mux.v
soc/WishboneInterconnect/wb_intercon.sv
soc/WishboneInterconnect/wishbone_controller.sv

# PULP AXI Crossbar files
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_pkg.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/cf_math_pkg.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/delta_counter.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/counter_axi.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/lzc_axi.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/addr_decode.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/rr_arb_tree.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/spill_register.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/fifo_v3.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_demux.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_mux.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_err_slv.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_xbar.sv
# Y2 CDC bridge dependencies (compiled always; active under +define+Y2_DUAL_CLOCK).
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/sync.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/binary_to_gray.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/gray_to_binary.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/cdc_fifo_gray.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_cdc.sv
soc/AxiInterconnect/axi_intercon.sv

# Peripheral files
soc/uncore/gpio/gpio_defines.v
soc/uncore/gpio/bidirec.sv
soc/uncore/gpio/gpio_top.sv
soc/uncore/spi/fifo4.v
soc/uncore/spi/simple_spi.sv
soc/uncore/uart/uart_defines.v
soc/uncore/uart/raminfr.v
soc/uncore/uart/uart_receiver.v
soc/uncore/uart/uart_regs.v
soc/uncore/uart/uart_rfifo.v
soc/uncore/uart/uart_sync_flops.v
soc/uncore/uart/uart_tfifo.v
soc/uncore/uart/uart_top.v
soc/uncore/uart/uart_transmitter.v
soc/uncore/uart/uart_wb.v
soc/uncore/clint/clint_wb.sv
soc/uncore/clint/clint_top.sv
soc/uncore/ptc/ptc_defines.v
soc/uncore/ptc/ptc_top.v
soc/uncore/i2c/rtl/i2c_master_defines.v
soc/uncore/i2c/rtl/i2c_master_bit_ctrl.v
soc/uncore/i2c/rtl/i2c_master_byte_ctrl.v
soc/uncore/i2c/rtl/i2c_master_top.v
soc/uncore/plic/plic_pkg.sv
soc/uncore/plic/plic_gateway.sv
soc/uncore/plic/plic_core.sv
soc/uncore/plic/plic_top.sv

# Debug Unit
soc/debug/dtm.sv
soc/debug/dm.sv
soc/debug/debug_top.sv

# SRAM wrapper (verilog model for simulation)
soc/core/sram_32k_wrapper.sv

# Memory models
soc/core/data_mem.sv
soc/core/data_mem_cache.sv
soc/core/inst_mem.sv
soc/core/l2_cache.sv
soc/core/axi_mem_slave.sv
soc/core/axi_mig_id_adapter.sv
soc/core/l2_cache_axi.sv
soc/core/l2_cache_core_vipt.sv
soc/core/l2_cache_core.sv
soc/core/l2_cache_data_ram.sv
soc/core/l2_cache_outport.sv
soc/core/l2_cache_tag_ram.sv
soc/core/l2_cache_32.v
soc/core/l2_cache_axi_32.sv
soc/core/l2_cache_core_32_vipt.v
soc/core/l2_cache_core_32.v
soc/core/l2_cache_data_ram_32.v
soc/core/l2_cache_outport_32.v
soc/core/l2_cache_tag_ram_32.v

# AXI -> Wishbone bridge (used by soc_top for peripheral decoder)
soc/axi2wb_bridge/skidbuffer.v
soc/axi2wb_bridge/sfifo.v
soc/axi2wb_bridge/axi_addr.v
soc/axi2wb_bridge/aximrd2wbsp.v
soc/axi2wb_bridge/aximwr2wbsp.v
soc/axi2wb_bridge/wbarbiter.v
soc/axi2wb_bridge/axim2wbsp.v

# SoC top
soc/io_mux.sv
soc/soc_top.sv

# Testbench files
tb/core_logger.sv
tb/axi_behavioral_mem.sv
tb/tb_mig_top.sv
