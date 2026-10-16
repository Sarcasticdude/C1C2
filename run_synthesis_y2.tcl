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
## ---- Alinx AXKU5 board variant (::BOARD_AXKU5, set by wrap_axku5.tcl) ----
## Kintex UltraScale+ xcku5p + DDR4 IP instead of the 7-series MIG. Every AXKU5
## difference in this script is behind $AXKU5; with it 0 the Nexys flow is unchanged.
set AXKU5 [expr {[info exists ::BOARD_AXKU5] && $::BOARD_AXKU5}]
if {$AXKU5} { set PART xcku5p-ffvb676-2-i }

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
    $SOC_DIR/dma/deps/opentitan \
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
    HPTW_NATIVE_ACK=1 \
    HPTW_NATIVE_INTACK=1 \
]
# DDR4_AXKU5: soc_top swaps the MIG for the DDR4 IP; the AXKU5 wrapper requires it.
if {$AXKU5} { lappend DEFINES DDR4_AXKU5=1 }
# AXKU5_CORE_CDIV: core MMCM divide (default 128 in RTL = 10.15625 MHz). fmax probing only.
if {$AXKU5 && [info exists ::AXKU5_CORE_CDIV]} { lappend DEFINES AXKU5_CORE_CDIV=$::AXKU5_CORE_CDIV }
# AXKU5_ILA: data_path freeze-capture taps for insert_ila_axku5core.tcl (debug builds only).
if {[info exists ::AXKU5_ILA] && $::AXKU5_ILA} { lappend DEFINES AXKU5_ILA=1 }
# LSU_QL_TRAPSAFE (2026-10-06): lsu_ql ghost-transaction fix (no start in a trap/flush cycle;
# a killed in-flight store keeps its last live strobe/data; killed completions are dropped).
# Root cause of the AXKU5 ssh-keygen freeze. Board-independent core fix.
if {[info exists ::LSU_QL_TRAPSAFE] && $::LSU_QL_TRAPSAFE} { lappend DEFINES LSU_QL_TRAPSAFE=1 }
# LSULQ (2026-10-07): select lsu/lsulq.sv = lsu_ql + load request queue (cacheable loads with
# satp=Bare leave MEM at once; data_path drops the per-access hold for them). On in wrap_axku5.tcl.
if {[info exists ::LSULQ] && $::LSULQ} { lappend DEFINES LSULQ=1 }
# LSULQ_SV39 (2026-10-07): stage 2 of lsulq -- also queue loads under Sv39 (PA latched by the MEM
# pre-check, background requests bypass the D-MMU). Needs LSULQ. On in wrap_axku5.tcl.
if {[info exists ::LSULQ_SV39] && $::LSULQ_SV39} { lappend DEFINES LSULQ_SV39=1 }
# LSUDQ (2026-10-08): select lsu/lsudq.sv = lsulq + stores in the same queue (address, strobe,
# data); a store retires from the ROB head only after its D$ ack. Needs LSULQ. On in wrap_axku5.tcl.
if {[info exists ::LSUDQ] && $::LSUDQ} { lappend DEFINES LSUDQ=1 }
# LSUDQ_FWD (2026-10-08): lsudq store->load and store->AMO-read forwarding. Needs LSUDQ. Off by
# default; set in wrap_axku5_lsudq_fwd.tcl and wrap_axku5_lsudq_amoq.tcl.
if {[info exists ::LSUDQ_FWD] && $::LSUDQ_FWD} { lappend DEFINES LSUDQ_FWD=1 }
# LSUDQ_AMOQ (2026-10-08): AMO/LR/SC queued in the lsudq store queue, executed at the ROB head,
# forwarding their new value to younger loads. Needs LSUDQ_FWD. Off by default; set in
# wrap_axku5_lsudq_amoq.tcl.
if {[info exists ::LSUDQ_AMOQ] && $::LSUDQ_AMOQ} { lappend DEFINES LSUDQ_AMOQ=1 }
# LSUDQ_CQ (2026-10-09): committed store queue -- a store retires as soon as it is the ROB head
# and is written to the D$ afterwards, in order. Needs LSUDQ; not with LSUDQ_AMOQ. Off by
# default; set in wrap_axku5_lsudq_cq.tcl.
if {[info exists ::LSUDQ_CQ] && $::LSUDQ_CQ} { lappend DEFINES LSUDQ_CQ=1 }
# AXI_BURST_DFILL / AXI_BURST_DWB / AXI_BURST_IFILL (2026-10-09): one INCR4 AXI burst per 32-byte
# line instead of 4 single-beat transactions -- D$ refill / D$ writeback (+ axi_mig_id_adapter AW
# hold-off) / I$ refill of DRAM lines. The single-beat workaround dates from the DDR2 MIG (bug#4,
# never root-caused; the later CDC R-data fixes are the likelier cause). Off by default; set in
# wrap_axku5_lsudq_cq_burst.tcl. Silicon validates them: the behavioral DDR model is lossless.
if {[info exists ::AXI_BURST_DFILL] && $::AXI_BURST_DFILL} { lappend DEFINES AXI_BURST_DFILL=1 }
if {[info exists ::AXI_BURST_DWB]   && $::AXI_BURST_DWB}   { lappend DEFINES AXI_BURST_DWB=1 }
if {[info exists ::AXI_BURST_IFILL] && $::AXI_BURST_IFILL} { lappend DEFINES AXI_BURST_IFILL=1 }
# fmax cuts (2026-10-07, plan: fix the fmax50 top-10 critical paths). Default off.
# ICACHE_PADR_Q: I$ adapter drives PAdr from addr_q in C_IDLE -- breaks all 5 combinational loops.
if {[info exists ::ICACHE_PADR_Q] && $::ICACHE_PADR_Q} { lappend DEFINES ICACHE_PADR_Q=1 }
# HPTW_WALKPC_Q: walker PCSpillF = iptw_vaddr_stable (removes PC -> walker -> dmmu_vaddr).
if {[info exists ::HPTW_WALKPC_Q] && $::HPTW_WALKPC_Q} { lappend DEFINES HPTW_WALKPC_Q=1 }
# TRAP_DMMU_CUT: precise_block_w / int_committed_busy from registered terms (dmmu out of `trap`).
if {[info exists ::TRAP_DMMU_CUT] && $::TRAP_DMMU_CUT} { lappend DEFINES TRAP_DMMU_CUT=1 }
# fmax cuts, round 2 (2026-10-08): next chain after cut3 (dsettle -> D-TLB -> D$ -> trap -> front end -> ROB).
## perf/fetch-pipeline merge (2026-10-13): these cut the old IF1/IF2 front end, which ifu_v2b replaced.
foreach _f {IF2_HOLD_ONLY SPAN_VA_CMP PC_CORR_BIT1} {
    if {[info exists ::$_f] && [set ::$_f]} { error "$_f cuts the pre-ifu_v2b fetch path and no longer exists; drop it from the wrap" }
}
## Branch predictor phases (docs/BRANCH_PREDICTOR_PLAN.md); each implies the previous one.
foreach _f {BP_PLUMB BP_JAL BP_BHT BP_RAS BP_BTB} {
    if {[info exists ::$_f] && [set ::$_f]} { lappend DEFINES ${_f}=1 }
}
foreach _f {INTB_SFENCE_Q DCACHE_PADR_Q DMMU_VA_REG RST_BYP_EXE DFAULT_Q CSR_ILL_NOSTALL PRECHK_HOLD_Q DSTALL_NO_DTLB ROB_ALLOC_FREE HPTW_OWN_Q WDATA_SRC_LIVE RST_BYP_NOCLR IRQ_PEND_3WAY ROB_CLR_CTRL PRECHK_1CLEAN ROM_SD_DIV512 ROB_XRET_UNBLK DMMU_TP_SPLIT DTLB_VA_CORE SELHPTW_Q DBG_CSR_ILL_PIPE BARE_PMP_EXE IAFW_Q LSU_BUSY_Q BARE_ADDR_ADD DC_WORDSEL_SPLIT LSU_ADDR_Q ITLB_16 DTLB_16 PMP_PA32 PMU_EV_Q ITLB_VA_NOPRIV DBG_QUIET_Q LSUDQ_HEAD_Q LSULQ_PA_SERVE LSUDQ_WDATA_Q BP_PREDECODE_Q WANDER_ILA_OFF DC_SETTLED_FSM ITLB_Q TRAP_VEC_SPLIT CLS_EV_Q GIVEUP_STICKY_ONLY DC_RD_HITWAY IRQ_DEST_FIX TRAP_PC_PRE DC_IDLE_CAPTURE LSUDQ_BUSY_Q DPORT_STALL_NOACK DIV_PIPE} {
    if {[info exists ::$_f] && [set ::$_f]} { lappend DEFINES ${_f}=1 }
}
# 2026-06-22 ★ HPTW_NATIVE_INTACK: THE silicon boot fix. Derives the HPTW own-ack from
# the cache's DATA-COUPLED internal ack (inport_ack_r) instead of the skewable external
# net -> immune to the cold-walk ack-vs-data skew that mis-captured the L2 pointer as the
# megapage leaf (spurious store-page-fault in new_slab). PROVEN correct at ack-skew 0-5
# on the real hptw+l2_cache (SILICON_STOREFAULT_REPRO_2026_06_22.md). Refines HPTW_NATIVE_ACK.
# BISECT 2026-06-22: HPTW_NATIVE_ACK OFF → old HPTW (HPTW_FSMEDGE elsif) which handled
# new_slab megapages (ucp5 passed). Tests if new_slab regression = HPTW_NATIVE_ACK, and
# whether L2_RDSEL_TXNALIGN alone clears the ZZPLIC D wrong-PA without it.
# BISECT 2026-06-22: 8 define-gated audit fixes (INST_AF_ENABLE SYS_TW_TVM_TRAP
# INT_BOUNDARY_GATE UC_FLUSH_AXI_SAFE UC_SPEC_GUARD UC_AXSIZE_REAL
# PMP_DATA_FAULT_ENFORCE RVC_RESERVED_TRAP) TEMPORARILY DISABLED to isolate the
# trace_event_init silent hang (suspect PMP-P1 combinational pmpchecker wedge).
# Re-add after the regressor is found. HPTW_NATIVE_ACK + L2_RDSEL_TXNALIGN kept (boot-critical).
# 2026-06-21 CVW/CVA6 round-3 audit fixes (MASTER_FIX_CHECKLIST_2026_06_21 ADDENDA 4-7):
# PMP_DATA_FAULT_ENFORCE (PMP-P1, AUDIT_PMP_VS_UPSTREAM.md): run the DATA-side MMU's
#   pmpchecker COMBINATIONALLY (un-registered PA/access) so a PMP-only data violation
#   raises Load/StoreAmoAccessFaultM the SAME cycle as the access (cvw mmu.sv:124,159-160),
#   instead of being delayed 1 cycle by PmpInputReg and tagging the wrong instruction.
#   The I-side MMU keeps the registered critical-path cut. Macro-off = registered design.
# RVC_RESERVED_TRAP (RVC-H1 + RVC-M1..M5, AUDIT_RVC_VS_UPSTREAM.md): make reserved RVC
#   encodings trap as illegal (ins_32=0) instead of silently mis-expanding — C.OR/C.AND
#   with bit12=1 (reserved funct6=100111), C.ADDI4SPN/C.ADDI16SP/C.LUI nzimm==0,
#   C.LWSP/C.LDSP rd==0, C.JR x0 (was jump-to-0). cvw decompress.sv guards. Macro-off
#   = byte-identical original expansion. (RVC-note iadu.sv mxl_misa fix is direct, ungated.)
# 2026-06-21 CVW/CVA6 round-2 audit fixes (MASTER_FIX_CHECKLIST_2026_06_21 ADDENDUM/2):
# INT_BOUNDARY_GATE (INT1/INT2/INT4, AUDIT_INTERRUPTS_VS_UPSTREAM.md): take interrupts
#   only at an instruction-commit boundary (rob_head_commit) with committed bus ops
#   drained; source mepc/sepc from the committing PC; vectored offset uses the real
#   is_interrupt flag. Mirrors cvw trap.sv:69-70 (InterruptM = |ValidInts & InstrValidM
#   & ~Committed). BOOT-CRITICAL (Linux takes PLIC/S-timer interrupts constantly).
# UC_FLUSH_AXI_SAFE (MP1, AUDIT_MEMPATHS_VS_UPSTREAM.md): UC FSM holds AxVALID until
#   the handshake completes on flush, then discards the result (AXI4 §A3.2.1; cva6
#   load_unit.sv:156 ldbuf_flushed) — no orphaned R/B beats.
# UC_SPEC_GUARD (MP2): connect pmachecker.Idempotent + stall a speculative non-
#   idempotent (IO/MMIO/PLIC-claim) uncached read until the op is oldest (cva6
#   load_unit.sv:265-266).
# UC_AXSIZE_REAL (MP4): drive the uncached AxSIZE from fun3[1:0] instead of hard-tied
#   3 so the WB bridge derives a precise read SEL (axi_intercon.vh:187; bridge
#   aximrd2wbsp.v:260,301). The adrdecs.sv:83-92 size-3 workaround can be removed once
#   this is proven on silicon (left in place for now).
# INST_AF_ENABLE (AUDIT CORE-B2): restore bare-mode instruction access-fault.
# FENCEI_ICACHE_INVAL (AUDIT FLUSH F-1): fence.i invalidates the I-cache.
# SYS_TW_TVM_TRAP (AUDIT CORE-B5): WFI-under-TW / SFENCE.VMA-under-TVM illegal traps.
# All three are gated (structural additions) but enabled for the production bitstream.
# HPTW_NATIVE_ACK (2026-06-21): TIER-0 silicon boot fix. Replaces the six
# hand-rolled hptw_own_ack reconstructions in data_path.sv with the CVA6/Wally
# native per-request data-valid (pte_rvalid_q). Spec: FIX_HPTW_NATIVE_ACK_DESIGN.md.
# The `elsif chain makes it mutually exclusive with the six old HPTW fixes; do NOT
# also set ::HPTW_FSMEDGE_FIX / ::HPTW_FIRSTACK_FIX / ::HPTW_HELDLVL_FIX /
# ::HPTW_ACKWIDE_FIX / ::TLB_REWALK_FIX. Keep LDRET_ACKLATCH, HPTW_STALE_ACK_FIX,
# HPTWFIX, HPTW_STORE_ORDER_FIX, L2_RDSEL_TXNALIGN (all orthogonal).
# Force-enable the load-return/PTE-read alignment + ordering fixes the native ack
# contract depends on (AUDIT_CACHE_VS_UPSTREAM.md #2/#3):
if {![info exists ::L2_RDSEL_TXNALIGN]} { set ::L2_RDSEL_TXNALIGN 1 }
if {![info exists ::LDRET_ACKLATCH]}    { set ::LDRET_ACKLATCH 1 }
if {![info exists ::HPTW_STALE_ACK_FIX]} { set ::HPTW_STALE_ACK_FIX 1 }
if {![info exists ::HPTWFIX]}           { set ::HPTWFIX 1 }
if {![info exists ::HPTW_STORE_ORDER_FIX]} { set ::HPTW_STORE_ORDER_FIX 1 }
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
# ILA_AUIPC: die-PC ILA for the auipc-drop root-cause triage (2026-07-29, insurance build).
# mark_debug the I$ read-return boundary (cvw_icache_wrap fetch word/AXI beat + l2_cache_outport
# read_active_q/read_beat_q/read_data_q) AND the EXECUTE/WRITEBACK path (data_path result_exe,
# reg_rdata1_exe, commit_reg/rd/data, inst_if/inst_id). Set when ILA_TARGET=auipc on top of
# ILA_BUILD=1. Pure observation, ifdef-gated => production/fix-only builds are byte-identical.
# TEMPORARY (TEMPORARY_FPGA_CHANGES.md). Does NOT force DCACHE_2WAY (CVW freed the BRAM), so the
# D$ stays 4-way CVW identical to the fix-only build being booted in parallel.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD \
    && [info exists ::ILA_TARGET] && [string match "auipc*" $::ILA_TARGET]} {
    lappend DEFINES ILA_AUIPC=1
}
# DCACHE_2WAY: cut dcache 4->2 ways (frees ~6 BRAM tiles) so the (old l2_cache) icache ILA fits.
# DIAGNOSTIC ONLY (with the ILA build); production stays 4-way. dcache is not
# exercised by the icache sled test, so 2-way is safe for the diagnostic.
# EXCLUDE ILA_TARGET=auipc: the CVW cache already freed the BRAM, and the auipc insurance
# build MUST keep the D$ byte-identical (4-way CVW) to the fix-only build it backstops.
if {(([info exists ::ILA_BUILD] && $::ILA_BUILD) && !([info exists ::ILA_TARGET] && [string match "auipc*" $::ILA_TARGET])) || ([info exists ::DCACHE_2WAY] && $::DCACHE_2WAY)} { lappend DEFINES DCACHE_2WAY=1 }
# WBPROBE2: core-side L2 WRITE/writeback path mark_debug taps (wbdbg_*) for the
# out_wbila2 ILA. Pure-observation, gated so production stays byte-identical.
# Enabled when ILA_TARGET=wbila2 on top of ILA_BUILD=1, or via explicit ::WBPROBE2.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD \
        && [info exists ::ILA_TARGET] && $::ILA_TARGET eq "wbila2"} {
    lappend DEFINES WBPROBE2=1
}
if {[info exists ::WBPROBE2] && $::WBPROBE2} { lappend DEFINES WBPROBE2=1 }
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
    if {[info exists ::IMM_SEXT_FF] && $::IMM_SEXT_FF} {lappend DEFINES IMM_SEXT_FF=1}
    if {[info exists ::STFWD_AUIPC_SETTLE] && $::STFWD_AUIPC_SETTLE} {lappend DEFINES STFWD_AUIPC_SETTLE=1}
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
# STFWD_LD_SETTLE: 2026-06-20 FUNCTIONAL fix for the silicon store-to-LOAD-forward
# high-word drop (the ___slab_alloc boot blocker). A back-to-back sd;ld (same addr)
# forwards the store's 64-bit value; the wide per-byte forward cone (store_unit
# fwd_data_o) does not settle in the single MEM cycle and the high word drops when
# captured into ld_q.data at enqueue -> corrupt pointer -> load-page-fault storm.
# Stalls a forwarding load one cycle (deassert ld_ready_o -> lsu_stall holds it ->
# cone settles -> enqueue settled). One-shot, no deadlock, sim byte-identical.
# load_unit.sv. 70/70 PASS @ ITER=10. Set via ::STFWD_LD_SETTLE.
if {[info exists ::STFWD_LD_SETTLE] && $::STFWD_LD_SETTLE} { lappend DEFINES STFWD_LD_SETTLE=1 }
# LDALIGN_HIWORD_FIX: 2026-06-19 silicon load-ALIGNER sign-extension high-word drop
# (current Linux login blocker; on-silicon ILA confirmed a sign-ext -0xFDD loaded as
# 0x00000000_fffff023). lb/lh/lw sign-extension in alignment_units.sv builds [63:32]
# from a bare 1->N sign-bit replicate downstream of LDRET into the ROB capture edge —
# the one uncovered fresh replicate on the load path. Buffered dont_touch/max_fanout=8
# copies (mirrors STFWD_HIWORD_FIX). Value-EXACT -> INERT in sim; macro-off byte-identical.
if {[info exists ::LDALIGN_HIWORD_FIX] && $::LDALIGN_HIWORD_FIX} { lappend DEFINES LDALIGN_HIWORD_FIX=1 }
# LDALIGN_LATCH: 2026-06-19 the REAL fix for the silicon load-ALIGNER sign-extension
# high-word drop (LDALIGN_HIWORD_FIX placement-only was INSUFFICIENT on silicon, same
# as STFWD_HIWORD_FIX -> STFWD_STALL). Registers the load/AMO/store-fwd ROB completion
# bundle {lsu_rob_complete_o,lsu_rob_id_o,lsu_rob_data_o} one cycle in lsu.sv so the ROB
# samples a SETTLED flop, not the live aligner replicate cone. STORE-commit + dummy_ack
# timing unchanged (lsu_st_rob_id_o/lsu_comm_rob_id_o stay combinational). +1 latency
# only, value-exact, back-to-back-safe (same proof as LDRET data_rd_q); macro-off
# byte-identical. Set via ::LDALIGN_LATCH. Enable for silicon bitstreams.
if {[info exists ::LDALIGN_LATCH] && $::LDALIGN_LATCH} { lappend DEFINES LDALIGN_LATCH=1 }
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
# L2_GIVEUP_FAULT: 2026-06-27 Fix #1+#1b+#1c — route the previously-DROPPED cache refill
# give-up / AXI bus-error (dcache+icache inport_error_o were unconnected) into a clean
# load/store/instruction ACCESS-FAULT instead of silently consuming the zeroed/stale
# read_data_q (the dentry whole-pointer-zero). #1c adds the icache-outport refill
# give-up watchdog (l2_cache_outport_32.v) the icache lacked — without it #1b is inert
# on a withheld icache beat and the core hangs forever in IC_WAIT_ACK (faithful-sim
# VERDICT-C). Macro-off byte-identical; riscv-dv 70/70 PASS with it ON (out_giveup*).
# Decisive silicon experiment: fault-instead-of-corrupt/hang. Set via ::L2_GIVEUP_FAULT.
if {[info exists ::L2_GIVEUP_FAULT] && $::L2_GIVEUP_FAULT} { lappend DEFINES L2_GIVEUP_FAULT=1 }
# GIVEUP_DETECT (2026-08-01): observation-only sticky give-up detector -> RO CSR 0xFC0 (bit0=D,bit1=I). No control-flow. Macro-off byte-identical.
if {[info exists ::GIVEUP_DETECT] && $::GIVEUP_DETECT} { lappend DEFINES GIVEUP_DETECT=1 }
# AMO_RMW_STALE_FIX: 2026-06-23 prod15 Candidate #1 — the store/AMO-RMW-result side of
# the Read-First L2 port-0 stale-doubleword family that the read-only fixes (LDRET_ACKLATCH,
# HPTW_STALE_ACK_FIX, LDALIGN_LATCH) do not cover. Settles the AMO load-return doubleword
# one extra cycle before the RMW computes on it (lsu.sv ~:155). Macro-off byte-identical to
# prod14. Set via ::AMO_RMW_STALE_FIX (run_login_prod15/wrap_prod15.tcl).
if {[info exists ::AMO_RMW_STALE_FIX] && $::AMO_RMW_STALE_FIX} { lappend DEFINES AMO_RMW_STALE_FIX=1 }
# L2_OUTPORT_WDOG: 2026-06-18 lost-AXI-beat recovery in the L2 outport (read re-issue /
# write safe-complete, bounded retries, visible fault on give-up) + the matching
# axi_mig_id_adapter AR_WAIT_R inflight-release. The create_linear silicon wedge is a
# PHYSICAL beat-loss on L2<->CDC<->MIG made fatal by the no-recovery single-outstanding
# outport (exhaustive 51-scenario cache FSM verify proved no functional gap). Macro-off
# byte-identical (verilator -E -P identical to HEAD). tb_l2_hang +DROP_R/+DROP_B HANG->PASS.
# Set via ::L2_OUTPORT_WDOG (optional ::L2_OUTPORT_WDOG_TIMEOUT, default 4096 in RTL).
if {[info exists ::L2_OUTPORT_WDOG] && $::L2_OUTPORT_WDOG} { lappend DEFINES L2_OUTPORT_WDOG=1 }
# RDBLK_WPEND_TO: 2026-06-23 the L2 refill dirty-evict stall fix (the silicon
# "memory-access-slowness" — L2_REFILL_STALL_AUDIT_2026_06_23.md candidate #1).
# (1) decouples the NEXT write-burst START + FIFO advance from the prior write's
# B (l2_cache_outport.sv: write_outstanding_q counter, wr_start_ok_w, early FIFO
# pop) so a refill pushed behind a writeback whose (LATE) B is still in flight no
# longer stalls for the full B latency; (2) bounds the same-line read_block_w with
# a timeout (the data is already in DDR once write_pending_q is set); (3) shortens
# the axi_mig_id_adapter AR_WAIT_R timeout to TIMEOUT/2 (strictly < the outport
# read WDOG) so a retried AR is not eaten by the duplicate-discard filter. NO
# stale-read hazard: the W commit precedes write_pending_q (the scoreboard stays
# mism=0). REQUIRES L2_OUTPORT_WDOG (shares wr_wdog_to_w). Macro-off = byte-
# identical (verilator -E -P: 0 fix tokens leak, original exprs intact).
# tb_l2_hang +SLSTREAM/+SLSAME: bounded stall, all DROP_*/recovery still PASS.
# Optional ::RDBLK_WPEND_TO_TIMEOUT (default 64), ::WR_OUTSTANDING_MAX (default 2).
if {[info exists ::RDBLK_WPEND_TO] && $::RDBLK_WPEND_TO} {
    lappend DEFINES RDBLK_WPEND_TO=1
    if {[info exists ::RDBLK_WPEND_TO_TIMEOUT]} { lappend DEFINES RDBLK_WPEND_TO_TIMEOUT=$::RDBLK_WPEND_TO_TIMEOUT }
    if {[info exists ::WR_OUTSTANDING_MAX]}     { lappend DEFINES WR_OUTSTANDING_MAX=$::WR_OUTSTANDING_MAX }
}
# SBEAT_RDWDOG: 2026-06-21 wire the L2_OUTPORT_WDOG read-side retry/give-up into
# the SINGLE-BEAT fill FSM (the +SBEAT_FILL path the silicon bitstream actually
# synthesizes). The watchdog above lived ONLY in the 4-beat-burst branch, so with
# SBEAT_FILL on it was DEAD: a lost single-beat R return wedged read_active_q high
# forever -> STATE_REFILL -> dcache_ack never asserts -> silent permanent core
# freeze (the create_linear / trace_init silicon boot hang). SBEAT_RDWDOG makes a
# lost SBEAT R re-fetch the missing beat (bounded retries), then force a visible
# bus-error completion on give-up. REQUIRES L2_OUTPORT_WDOG (it consumes its
# counter/retry/give-up regs); macro-off = byte-identical (verilator -E -P diff vs
# HEAD on the SBEAT path). tb_l2_hang +define+SBEAT_FILL +DROP_R: HANG->PASS.
# Auto-enabled whenever L2_OUTPORT_WDOG is on so every silicon bitstream gets the
# read-side recovery on the path it actually uses; force-off with ::SBEAT_RDWDOG 0.
if {([info exists ::L2_OUTPORT_WDOG] && $::L2_OUTPORT_WDOG) || \
    ([info exists ::SBEAT_RDWDOG] && $::SBEAT_RDWDOG)} {
    if {!([info exists ::SBEAT_RDWDOG] && $::SBEAT_RDWDOG == 0)} {
        lappend DEFINES SBEAT_RDWDOG=1
    }
}
# SBEAT_LINECLR: 2026-07-17 clear read_data_q at each SBEAT fill start so a read
# watchdog GIVE-UP can never commit a 64-bit slot inherited from a PRIOR fill (the
# foreign/stale kernel-pointer corruption reproduced in sim: a withheld beat ->
# give-up -> committed line kept fill N-1's slot = FAULT2 s2=0x03ffffff signature).
# Additive/ifdef-guarded in l2_cache_outport.sv, byte-identical when off; fires only
# at the beat-0 AR accept (read_active_q low) so it never races a per-beat capture.
# riscv-dv 70/70 + custom+VM 15/15 GREEN with it on. Set via ::SBEAT_LINECLR.
if {[info exists ::SBEAT_LINECLR] && $::SBEAT_LINECLR} { lappend DEFINES SBEAT_LINECLR=1 }
# SBEAT_WRITE: 2026-07-18 write-side analog of SBEAT_FILL. The real Xilinx-MIG DDR2
# connection CORRUPTS a 4-beat INCR WRITE burst on the L2 D-cache writeback path
# (HW-confirmed, same failure mode that forced the read path to single-beat under
# SBEAT_FILL). This converts the one 4-beat writeback (l2_cache_outport.sv) into 4
# strictly-sequential single-beat (awlen=0) AXI writes: AW(base+i*8)+W(line[i])+B
# per doubleword, single-outstanding, FIFO popped only after the 4th B. Reuses the
# existing write regs + composes with L2_OUTPORT_WDOG (write_pending_q feeds wr_wdog
# so a lost B is recovered, not wedged); RDBLK_WPEND_TO's early-pop counter path is
# bypassed. Macro-off = byte-identical to HEAD. NOT on by default; enable per-build
# via ::SBEAT_WRITE (mirrors the SBEAT_FILL gate). Behavioral-DDR Verilator confirms
# functional correctness only (lossless model cannot show the physical burst fix).
if {[info exists ::SBEAT_WRITE] && $::SBEAT_WRITE} { lappend DEFINES SBEAT_WRITE=1 }
# L2_BRAM_OUTREG: 2026-07-28 BRAM output-register (DOA_REG) on the L2 data-RAM tiles.
# Registers each tile read INSIDE the hard macro so the 64-bit read launches from
# per-tile flops (no cross-tile combinational CLK-to-OUT skew at the capture edge =
# the confirmed silicon high-word-drop mechanism). +1 read latency threaded via the
# outreg one-shot read-hit bubble in l2_cache_core_vipt.sv. STA gate = the registered
# read path (tile-outreg -> way-mux -> data_rd_q) closes with margin across all 4 tiles.
if {[info exists ::L2_BRAM_OUTREG] && $::L2_BRAM_OUTREG} { lappend DEFINES L2_BRAM_OUTREG=1 }
# L2_SDP_DEPTHSPLIT: 2026-07-28 depth-split Simple-Dual-Port L2/icache data RAM.
# Re-architects l2_cache_data_ram (2Kx64) from 4x RAMB36 x18 WIDTH-split (a 64-bit
# access assembled across 4 tiles on read/write/refill = the persistent whole-DW
# cross-tile corruption) into 4 banks of 512x64, each a single RAMB36 SDP x72 tile.
# A 64-bit read AND byte-write both touch ONE tile -> intra-doubleword cross-tile
# assembly removed at the source on every path. 1-cycle read latency (no FSM change,
# unlike L2_BRAM_OUTREG). Covers BOTH dcache and icache (shared module).
if {[info exists ::L2_SDP_DEPTHSPLIT] && $::L2_SDP_DEPTHSPLIT} { lappend DEFINES L2_SDP_DEPTHSPLIT=1 }
# L2WR_GIVEUP: 2026-07-21 WHOLE-writeback liveness give-up in l2_cache_outport.sv.
# The existing wr_wdog (L2_OUTPORT_WDOG) only advances while write_pending_q is set
# (waiting for B); the "waiting for AW-accept" and "waiting for W-accept" windows
# are UNCOVERED. A stalled/lost AW or W handshake across the Y2 axi_cdc / real MIG
# wedges the writeback there with NO give-up -> write_done_q never fires -> the
# writeback never pops the outport FIFO head -> the trailing refill READ never
# launches -> the L2 core FSM wedges in STATE_REFILL -> the demanding cached STORE
# never gets its inport_ack -> the in-order pipeline FREEZES on a trap-save `sd`
# (the NET-registration login blocker). wr_giveup_w force-completes a writeback that
# makes NO AW/W/B handshake progress for L2WR_GIVEUP_TIMEOUT (default 8192) cycles;
# it resets on ANY handshake so a normal writeback NEVER trips it. REPRODUCED (hang)
# and FIXED (recover) in tb/tb_l2_hang.sv (+WSTALL / +AWSTALL +IDADAPT). Macro-off =
# byte-identical. Set via ::L2WR_GIVEUP (optional ::L2WR_GIVEUP_TIMEOUT). Auto-on
# whenever SBEAT_WRITE is enabled (the silicon writeback path), force-off with
# ::L2WR_GIVEUP 0.
if {([info exists ::SBEAT_WRITE] && $::SBEAT_WRITE) || \
    ([info exists ::L2WR_GIVEUP] && $::L2WR_GIVEUP)} {
    if {!([info exists ::L2WR_GIVEUP] && $::L2WR_GIVEUP == 0)} {
        lappend DEFINES L2WR_GIVEUP=1
        if {[info exists ::L2WR_GIVEUP_TIMEOUT]} { lappend DEFINES L2WR_GIVEUP_TIMEOUT=$::L2WR_GIVEUP_TIMEOUT }
    }
}
# L2_OUTPORT_WDOG_RETRIES: raise the read-side retry budget (RTL default 3) so a
# recoverable late beat is re-fetched CORRECT before the give-up fires (the transient
# case returns good data), reserving the fault for a genuinely-lost beat. Read as a
# `define in l2_cache_outport.sv (`ifndef ... default 3), so passing it as a define
# wires cleanly (no localparam edit). Inert in behavioral sim (wdog never fires).
if {[info exists ::L2_OUTPORT_WDOG_RETRIES]} { lappend DEFINES L2_OUTPORT_WDOG_RETRIES=$::L2_OUTPORT_WDOG_RETRIES }
# L2_POISON_NOINSTALL: 2026-07-18 structural close of the silent-cached-poison hole.
# On a read-refill GIVE-UP (errored refill) the STATE_REFILL tag write forces VALID=0
# (invalidates instead of installing poison, covering BOTH direct-refill and dirty-evict
# paths), data-RAM refill writes are gated off, and a give-up-completion latch
# (giveup_pend_q) force-acks the demanding op ONCE (error_q high -> clean L2_GIVEUP_FAULT
# access-fault) so the FSM does not re-refill forever. A subsequent access re-misses and
# re-refills cleanly instead of HITTING cached 0x0 (the silicon sysctl_err cause=0xd NULL).
# Additive/ifdef-guarded in l2_cache_core_vipt.sv, byte-identical when off. Directed core
# TB (tb_l2_poison_noinstall): OFF=POISON_PRESENT, ON=POISON_CLOSED + no wedge. riscv-dv
# 70/70 + custom+VM 23/23 GREEN with it on. Set via ::L2_POISON_NOINSTALL.
if {[info exists ::L2_POISON_NOINSTALL] && $::L2_POISON_NOINSTALL} { lappend DEFINES L2_POISON_NOINSTALL=1 }
# L2ACK_WDOG: L2-core inport-ack watchdog (data_path.sv). Wedge backstop — converts any
# residual refill/ack stall (cached load or HPTW PTE read that never acks) into a clean
# load/store access-fault at L2ACK_WDOG_TIMEOUT_BIT (65536 cyc). Verified by tb_l2ack_wdog
# (ALL CHECKS PASS ON, silent-freeze REPRO OFF). Macro-off byte-identical. Set via ::L2ACK_WDOG.
if {[info exists ::L2ACK_WDOG] && $::L2ACK_WDOG} { lappend DEFINES L2ACK_WDOG=1 }
# GIVEUP_FAULT_ALLPATHS: 2026-07-18 make EVERY L2 read give-up (demand load/store,
# squashed/speculative, OR HPTW PTE-read) surface as a clean load/store access-fault
# at the NEXT valid MEM instruction (scause 5/7, stval = give-up phys addr). The
# baseline L2_GIVEUP_FAULT (~data_path.sv:2801) is gated ~sel_hptw and needs the
# demanding op in MEM at the ack cycle, so HPTW + squashed give-ups stayed SILENT (the
# poisonfix "hangs at RCU, no oops" symptom). Sticky path-agnostic latch + inject.
# Silicon decision bitstream: clean oops => give-up CONFIRMED+localized; silent hang
# => NO give-up => torn-but-arriving beat. Macro-off byte-identical. Set via ::GIVEUP_FAULT_ALLPATHS.
if {[info exists ::GIVEUP_FAULT_ALLPATHS] && $::GIVEUP_FAULT_ALLPATHS} { lappend DEFINES GIVEUP_FAULT_ALLPATHS=1 }
# ICWAIT_REDIRECT_FIX: 2026-06-18 fetch-FSM deadlock fix. IC_WAIT_ACK aborts to IC_IDLE on a
# redirect (sfence.vma/fence.i/branch) when the superseded fetch's ack never lands on silicon
# = the create_linear boot hang (core ILA core_wedge.csv: IC_WAIT_ACK + redirect_pending + no ack).
# Macro-off byte-identical. Set via ::ICWAIT_REDIRECT_FIX.
if {[info exists ::ICWAIT_REDIRECT_FIX] && $::ICWAIT_REDIRECT_FIX} { lappend DEFINES ICWAIT_REDIRECT_FIX=1 }
# CORE_CLK_MMCM: 2026-06-19 replace the fabric /8 counter+BUFG core_clk generator
# with a dedicated MMCME2_BASE (ui_clk*8/64 = ui_clk/8 = 10.156 MHz, SAME freq) for
# a clean 50%-duty / deterministic-phase / jitter-filtered core_clk. Targets the
# silicon-only stale cached store after functional+STA audits came back clean — the
# fabric-divided clock's quality is the only non-ideal clock element left. Synth-wrapper
# only (not in Verilator). Pairs with the MMCM-aware create_generated_clock in
# run_synth_then_impl_y2.tcl. Set via ::CORE_CLK_MMCM.
if {[info exists ::CORE_CLK_MMCM] && $::CORE_CLK_MMCM} { lappend DEFINES CORE_CLK_MMCM=1 }
# DCACHE_BYPASS_ALL: 2026-07-28 DEBUG-ONLY cache-bypass (Board-2 front). Forces the D-side
# PMA cacheable attribute (is_dcacheable) to 0 in data_path.sv so every core load/store/AMO
# to DRAM is routed through the uncached AXI master (sb->xbar->o_ram->axi_cdc->MIG), bypassing
# the L1/L2 dcache 4-tile data-RAM read-out where the physical pointer-load tear lives. I-cache
# stays ON; mmu misalignment/atomic fault logic unchanged (uses is_dcacheable_pma). ifdef-gated
# byte-identical when off. Set via ::DCACHE_BYPASS_ALL. Revert per TEMPORARY_FPGA_CHANGES.md.
if {[info exists ::DCACHE_BYPASS_ALL] && $::DCACHE_BYPASS_ALL} { lappend DEFINES DCACHE_BYPASS_ALL=1 }
# LSU_TXN_BUSY_FIX (2026-09-22): lsu_txn_busy_o's assign was trapped inside the SUPERSEDED
# `ifdef ROB_GEN_TAG, leaving it UNDRIVEN in the shipped build. data_path uses it as
# dmmu_serve_mem = ... & ~lsu_txn_busy, so the DPRECHECK_FIX guard against lending the DMMU
# while the LSU has a transaction in flight is currently INERT -> an access can be issued
# with a FOREIGN PA (see DPRECHECK_FIX part 3's own comment). Set via ::LSU_TXN_BUSY_FIX.
if {[info exists ::LSU_TXN_BUSY_FIX] && $::LSU_TXN_BUSY_FIX} { lappend DEFINES LSU_TXN_BUSY_FIX=1 }
# LSU_QUEUELESS (2026-09-23): select lsu_ql.sv (queueless, MEM-blocking LSU) instead of
# lsu.sv. See docs/LSU_QUEUE_REMOVAL_PLAN.md. Verified in sim: ACT 243/243 pass, xv6 boots
# to [10] scheduler. Both modules are read_verilog'd; data_path.sv:3270 picks one.
if {[info exists ::LSU_QUEUELESS] && $::LSU_QUEUELESS} { lappend DEFINES LSU_QUEUELESS=1 }
# CT_B_SET1_ONLY (2026-09-22): restrict the CT_MULTISRC B (refill-line) source to cache
# set 1 (PAdr[11:5]==1) -- the set holding every corrupt line -- so the flight recorder
# captures the failing fills at 1/128th the DRAM traffic.
if {[info exists ::CT_B_SET1_ONLY] && $::CT_B_SET1_ONLY} { lappend DEFINES CT_B_SET1_ONLY=1 }
# CT_B_ONLY (2026-09-22): record ONLY the B (D-cache refill) source. The recorder arbiter
# gives the commit stream absolute priority and serves extras lowest-index-first, so with
# everything enabled B got zero records and drops hit 3.1e9.
if {[info exists ::CT_B_ONLY] && $::CT_B_ONLY} { lappend DEFINES CT_B_ONLY=1 }
# HPTW_UC_RDATA_FIX (2026-09-22): qualify the HPTW/DMMU read-data mux with ~sel_hptw so a
# one-cycle uc_ack_q pulse can never hand the page-table walker an uncached load's data.
if {[info exists ::HPTW_UC_RDATA_FIX] && $::HPTW_UC_RDATA_FIX} { lappend DEFINES HPTW_UC_RDATA_FIX=1 }
# CVW_ICACHE: 2026-07-28 select the CVW read-only I-cache (cvw_icache_wrap) instead of the
# original l2_cache_32 I$ (rv64imac_top.sv:1018 ifdef). Complete-CVW config (D$+I$ both CVW).
# a538 MUXINTERVAL=32 cross-line-fetch fix; gate-green 70/70 + VM 9/9 on Verilator + VCS.
# Set via ::CVW_ICACHE. The cvw_icache_wrap + deps are read_verilog'd in the CVW D$ block above.
if {[info exists ::CVW_ICACHE] && $::CVW_ICACHE} { lappend DEFINES CVW_ICACHE=1 }
# CVW_DATA_DOREG: 2026-07-30 anti-tear — force the BRAM internal output register
# (DOA_REG, 2-stage registered read) on the CVW cache DATA RAMs so all 4 RAMB36E1
# tiles latch on ONE internal edge, curing the cross-tile clk-to-out read-out skew
# (the residual silicon tear). The prior single-flop read could NOT be merged
# ([Synth 8-4480]) -> fabric flop over the comb multi-tile net -> skew. +1 read
# latency absorbed by cvw_core_adapter's C_WAIT state (tag stays latency-1, cachefsm
# untouched). Set via ::CVW_DATA_DOREG. Verify [Synth 8-4480] DISAPPEARS for both
# CacheDataMem instances in the synth log, else the merge failed and the skew survives.
if {[info exists ::CVW_DATA_DOREG] && $::CVW_DATA_DOREG} { lappend DEFINES CVW_DATA_DOREG=1 }
## perf/fetch-pipeline: the I$ runs in PIPE mode (ifu_v2b drives NextSet/PAdr directly), which needs the
## latency-1 data read; DOREG would pair tags and data of different lookups. The RTL check is simulation-only.
if {[info exists ::CVW_DATA_DOREG] && $::CVW_DATA_DOREG} {
    error "CVW_DATA_DOREG is incompatible with the ifu_v2b I\$ (cvw_icache_wrap PIPE=1)" }
# CVW_COMB_READ (2026-09-17): restore UPSTREAM CVW's exact cache-RAM read structure --
# register the ADDRESS and read out combinationally (`flopen adrreg; assign dout =
# RAM[addrd]`) instead of our registered-DATA read (`dout <= RAM[addr]`). This is the
# ONLY material divergence from upstream in the whole cache, and it is why the D$ data
# RAM infers as a DUAL-PORT (SDP) RAMB36E1 whose read and write ports carry the SAME
# address on the SAME clock -- i.e. a same-address read/write collision on EVERY store.
# A/B test for the silicon lost-store defect. Note the combinational BRAM output feeds
# the hit path, so this build may not close timing.
if {[info exists ::CVW_COMB_READ] && $::CVW_COMB_READ} { lappend DEFINES CVW_COMB_READ=1 }
# CVW_RW_EXCL (2026-09-17): gate the cache-RAM read with ~we so the read and write are
# MUTUALLY EXCLUSIVE. ram1p1rwbe is named "1 PORT" but its read and write live in
# separate always blocks with no mutual exclusion, so Vivado gives each its own port and
# infers a DUAL-PORT RAMB36E1 (RAM_MODE=SDP -- verified on the routed checkpoint). Both
# ports then carry the SAME address on the SAME clock, making every store a same-address
# read/write collision: benign in zero-delay simulation, real on silicon. This lets the
# tool infer the single-port RAM the module always intended.
if {[info exists ::CVW_RW_EXCL] && $::CVW_RW_EXCL} { lappend DEFINES CVW_RW_EXCL=1 }
if {[info exists ::CVW_WBLINE_LATCH] && $::CVW_WBLINE_LATCH} { lappend DEFINES CVW_WBLINE_LATCH=1 }
# CORE_CLK_MMCM_DIV16: 2026-06-26 Track B slow-clock discriminator — ui_clk/16 = 5.078 MHz
# (MMCM CLKOUT0_DIVIDE_F 64->128). ifdef-gated byte-identical to /8 when off. Set via ::CORE_CLK_MMCM_DIV16.
if {[info exists ::CORE_CLK_MMCM_DIV16] && $::CORE_CLK_MMCM_DIV16} { lappend DEFINES CORE_CLK_MMCM_DIV16=1 }
# CORE_CLK_MMCM_FBBUF_OFF: 2026-07-26 revert the C1 matched-feedback-BUFG deskew back to the
# byte-identical bare feedback loop (soc_top_synth_wrapper.sv ifdef). Used by FIX A (memory-based
# read-sync FIFO) — the read is now dst-clk-synchronous so inter-clock skew is irrelevant, and C1
# mildly worsened global hold. Set via ::CORE_CLK_MMCM_FBBUF_OFF.
if {[info exists ::CORE_CLK_MMCM_FBBUF_OFF] && $::CORE_CLK_MMCM_FBBUF_OFF} { lappend DEFINES CORE_CLK_MMCM_FBBUF_OFF=1 }
# CDC_DATA_MEMFIFO_OFF: 2026-07-26 opt-out of FIX A (memory-based read-sync FIFO on R/W). Default
# is MEMFIFO ON (define ABSENT) — the definitive structural read-tear fix. Set ::CDC_DATA_MEMFIFO_OFF
# only to restore the byte-identical async_data gray-FIFO baseline.
if {[info exists ::CDC_DATA_MEMFIFO_OFF] && $::CDC_DATA_MEMFIFO_OFF} { lappend DEFINES CDC_DATA_MEMFIFO_OFF=1 }
# MIGMARGIN_250MHZ: 2026-07-24 DDR2 read-capture margin build. Pairs with the MIG
# regenerated at TimePeriod=4000 ps (mem 250 MHz, ui_clk 62.5 MHz). Retunes the
# core MMCM (CLKIN 16 ns, MULT_F 10, CLKOUT0_DIVIDE_F 80) so VCO=625 MHz stays in
# the MMCME2 lock window while core_clk stays ui_clk/8 (=7.8125 MHz). ifdef-gated
# byte-identical when off. Set via ::MIGMARGIN_250MHZ. TEMPORARY (see TEMPORARY_FPGA_CHANGES.md).
if {[info exists ::MIGMARGIN_250MHZ] && $::MIGMARGIN_250MHZ} { lappend DEFINES MIGMARGIN_250MHZ=1 }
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
# L2RD_SETTLE_STALL2: 2026-06-19 hardened SUPERSET of L2RD_SETTLE_STALL. Same
# one-cycle settle bubble on every STATE_LOOKUP read whose data-RAM row transitions,
# PLUS a bubble on (A) the first LOOKUP read exiting any non-LOOKUP state (post
# refill/evict/flush, where settle1 relied on deterministic FSM sequencing) and (B)
# the SelHPTW selection edge (VA<->PA index switch). Closes the two read-row-
# transition corners settle1 covers only implicitly, with NO FSM/eviction change
# (eviction read proven settled: tb_l2_evict_hiword ev_atrans=0). Strict one-shot,
# no deadlock, ifdef-gated (macro-off = byte-identical). Set via ::L2RD_SETTLE_STALL2
# INSTEAD OF ::L2RD_SETTLE_STALL for maximum silicon read-row coverage.
if {[info exists ::L2RD_SETTLE_STALL2] && $::L2RD_SETTLE_STALL2} { lappend DEFINES L2RD_SETTLE_STALL2=1 }
# L2_RDSEL_TXNALIGN: 2026-06-20 CVA6 cross-check F-1 defence-in-depth. Derives the
# read 64-bit word-select from data_addr_x_r[2:1] (the row presented to the BRAM)
# registered one cycle, so the word and the fetched row are provably the SAME
# transaction by construction, independent of accept/stall/ack skew. In the
# integrated VA==PA config this is bit-identical to the M-stage inport_addr_m_q[4:3]
# select (verified skew=0 over 8320 dense back-to-back consume edges,
# tb_l2_f1_txnskew) -> NO behavioural change on this silicon; it only removes the
# latent landmine if the two inport index ports are ever un-tied. ifdef-gated
# (macro-off = byte-identical baseline). Set via ::L2_RDSEL_TXNALIGN.
if {[info exists ::L2_RDSEL_TXNALIGN] && $::L2_RDSEL_TXNALIGN} { lappend DEFINES L2_RDSEL_TXNALIGN=1 }
# L2RD_SETTLE_ROWHOLD: 2026-07-18 pin the L2 BRAM read-port row (data_addr_x_r) to
# the settle-target row across a settle/B2B bubble, so a MOVING upstream request
# cannot slide addr0_i off the row being settled (the residual silicon read-return
# upper-byte tear; the settle stalls above deassert accept but do NOT pin the read
# index, which is combinational off live inport_addr_i). Captures the row on the
# hazard leading edge; overrides data_addr_x_r only while a settle bubble is active
# (STATE_LOOKUP). Reproduced (tb_l2_move_hiword + silmodel): non-holding driver
# defeats the settle -> ack_on_atrans 0->4001; with this fix ack_on_atrans->0.
# ifdef-gated, byte-identical on the holding path (all sims / DV 70/70). Set via ::L2RD_SETTLE_ROWHOLD.
if {[info exists ::L2RD_SETTLE_ROWHOLD] && $::L2RD_SETTLE_ROWHOLD} { lappend DEFINES L2RD_SETTLE_ROWHOLD=1 }
# L2RD_SWAP_DEFER: 2026-07-18 close the L2RD_SETTLE_ROWHOLD divergence. ROWHOLD pins
# the leading-edge settle-target row; if the upstream RE-DIRECTS the demanded load
# mid-settle (an HPTW walk step / LSU re-prioritisation) the ACCEPTED load differs
# from the pinned row -> ROWHOLD returns the STALE row (wrong-row / whole-word-zero
# load, scause=0xd = the residual silicon corruption). SWAP_DEFER defers accept and
# re-settles on the NEW demanded row so data is only committed after a clean settle of
# the actually-demanded address. DEFERS (never HOLDS) so the request is free to change
# -> HPTW walk not blocked (unlike L2REQ_HOLD_ON_STALL, which regressed vm_adv_giga_span).
# Bounded escape (no deadlock), ifdef-gated, byte-identical on the holding path (all
# sims / DV 70/70 / plan_e / VM incl vm_adv_giga_span). Positive control (tb_l2_move_hiword
# +REDIR): OFF=CORRUPT 1000 wrong-row loads, ON=PASS 0, ack_on_atrans stays 0. Set via
# ::L2RD_SWAP_DEFER (requires ::L2RD_SETTLE_ROWHOLD).
if {[info exists ::L2RD_SWAP_DEFER] && $::L2RD_SWAP_DEFER} { lappend DEFINES L2RD_SWAP_DEFER=1 }
# --- 2026-07-27 L2RD_CAPHOLD: proof-backed read-out capture-hold (c7 ILA verdict) ---
if {[info exists ::L2RD_CAPHOLD] && $::L2RD_CAPHOLD} { lappend DEFINES L2RD_CAPHOLD=1 }
# --- 2026-07-28 L2RD_DUALREAD_CHECK: runtime double-read+compare+retry read-return tear fix (#3) ---
if {[info exists ::L2RD_DUALREAD_CHECK] && $::L2RD_DUALREAD_CHECK} { lappend DEFINES L2RD_DUALREAD_CHECK=1 }
# --- 2026-07-21 CRITICAL: these were set in wraps but NEVER mapped -> silently uncompiled ---
if {[info exists ::L2RD_WORDSEL_STALL] && $::L2RD_WORDSEL_STALL} { lappend DEFINES L2RD_WORDSEL_STALL=1 }
if {[info exists ::L2RD_WAYSEL_STALL] && $::L2RD_WAYSEL_STALL} { lappend DEFINES L2RD_WAYSEL_STALL=1 }
if {[info exists ::L2RD_UNIFIED_SETTLE] && $::L2RD_UNIFIED_SETTLE} { lappend DEFINES L2RD_UNIFIED_SETTLE=1 }
# L2RD_UPPER_DBLSETTLE (2026-07-22): the most aggressive read-return settle lever — hold
# EVERY L2 read hit in the M-stage for N (= the define VALUE, build default 1) extra fully-
# settled cycles with row+word+way+SelHPTW pinned, so the physically-far upper-16b RAMB tiles
# get a TRUE +N-cycle read latency to settle before data_rd_q latches (a genuine multi-cycle
# hold, NOT another one-cycle stall). Requires LDRET_ACKLATCH. Set ::L2RD_UPPER_DBLSETTLE to the
# hold count (1 = second settle stage; 2 = +2 sweep). MUST carry the VALUE (=N) so the RTL
# localparam DBLSETTLE_HOLD resolves; passing =1 by default. Macro-off = byte-identical.
if {[info exists ::L2RD_UPPER_DBLSETTLE] && $::L2RD_UPPER_DBLSETTLE > 0} { lappend DEFINES L2RD_UPPER_DBLSETTLE=$::L2RD_UPPER_DBLSETTLE }
# L2WR_UNIFIED_SETTLE (2026-07-21): WRITE-side (store-commit) settle via a REGISTERED-WRITE
# pipeline (NOT an M-stage hold). The store accepts/acks/advances at BASELINE timing (no
# deadlock); its data+tag write COMMIT is registered one cycle (wrp_* flops) and the BRAM/tag
# write-enable fires the next cycle from those settled flop outputs, so the write-select cone
# (way / doubleword / row) is a pure registered value at the capture edge (no wrong-way /
# wrong-doubleword / drop) with no accept/ack change and no write-port collision. A read to an
# in-flight-written row is RAW-held one settle window. MUST be mapped here or the `ifdef
# silently never compiles.
if {[info exists ::L2WR_UNIFIED_SETTLE] && $::L2WR_UNIFIED_SETTLE} { lappend DEFINES L2WR_UNIFIED_SETTLE=1 }
# L2WR_SWAP_DEFER (2026-07-21): WRITE store-commit SETTLE-DEFER, the write-side analog of
# L2RD_SWAP_DEFER. Extends L2WR_UNIFIED_SETTLE with one settle PRE-STAGE (wrpre_*) so the store's
# BRAM write-select cone (row/way/doubleword/data/tag) is PRESENTED onto the write-address port a
# full cycle BEFORE the WE strobes (the WE still fires only on wrp_valid_q). Closes the residual
# write-select-cone-still-slewing-at-the-capture-edge hazard (wrburst_uncov -> 0) that the
# one-cycle-setup registered write leaves. NO accept/ack/M-stage hold (no deadlock, no collision):
# handshake is baseline; wrpre/wrp are strict 1-cycle pulses that always advance so every store
# commits. Requires ::L2WR_UNIFIED_SETTLE. MUST be mapped here or the `ifdef silently never compiles.
if {[info exists ::L2WR_SWAP_DEFER] && $::L2WR_SWAP_DEFER} { lappend DEFINES L2WR_SWAP_DEFER=1 }
# STLD_SAMELINE_STALL (2026-07-25): LSU same-cache-line store->load ORDERING
# interlock (lsu.sv + lsu_controller.sv). PROOF-motivated by the Spike-vs-silicon
# commit trace showing a 64-bit `ld` in the ret_from_exception register-restore
# burst returning a whole-doubleword 0x0 from a just-written stack line under IRQ
# concurrency (store->load-on-fresh-line race). After any store ack to the L2 the
# store's cache line + a settle countdown are latched; a load-queue HEAD to that
# same line has its memory issue held (sel_ld_trans_o gated) until the store's
# write (+ any store-triggered write-allocate refill) has settled coherently into
# the BRAM. Bounded countdown -> cannot deadlock; store draining unaffected. INERT
# in zero-delay sim (value-identical, +latency only) -> riscv-dv 70/70 unchanged;
# macro-off byte-identical. The define VALUE is the settle depth in cycles (default
# 4). Set via ::STLD_SAMELINE_STALL (value = cycles, e.g. 4).
if {[info exists ::STLD_SAMELINE_STALL] && $::STLD_SAMELINE_STALL > 0} { lappend DEFINES STLD_SAMELINE_STALL=$::STLD_SAMELINE_STALL }
if {[info exists ::DUP_SERIALIZE_FIX] && $::DUP_SERIALIZE_FIX} { lappend DEFINES DUP_SERIALIZE_FIX=1 }
if {[info exists ::L2SWAPDEFER_MISS_ON_ESCAPE] && $::L2SWAPDEFER_MISS_ON_ESCAPE} { lappend DEFINES L2SWAPDEFER_MISS_ON_ESCAPE=1 }
# ICLDRET_ACKLATCH: 2026-07-20 icache read-return ack-latch (dcache LDRET_ACKLATCH analog). Set via ::ICLDRET_ACKLATCH.
if {[info exists ::ICLDRET_ACKLATCH] && $::ICLDRET_ACKLATCH} { lappend DEFINES ICLDRET_ACKLATCH=1 }
# ADP_R_INFLIGHT_GATE: 2026-07-21 close the SBEAT read-beat MIS-ATTRIBUTION window in
# axi_mig_id_adapter.sv — a stale/duplicate MIG R beat (from a timed-out prior AR, when
# the adapter releases inflight at half the outport WDOG and the outport re-issues at the
# full WDOG) is DRAINED at the adapter instead of being mis-forwarded into the next 64-bit
# read slot (silent torn/mis-attributed 256-bit line). Provably non-deadlocking:
# m_rready = s_rready | ~inflight is monotonically MORE ready than baseline (no new stall);
# gating s_rvalid only drops a stray beat the outport re-fetches via its own SBEAT_RDWDOG.
# riscv-dv 70/70 (verilator_wayselfix stack + this define). Byte-identical when off.
# Set via ::ADP_R_INFLIGHT_GATE.
if {[info exists ::ADP_R_INFLIGHT_GATE] && $::ADP_R_INFLIGHT_GATE} { lappend DEFINES ADP_R_INFLIGHT_GATE=1 }
# L2REQ_HOLD_ON_STALL: 2026-07-18 upstream half — hold the L2 request address
# (dcache_addr_muxed -> inport_addr_i, which drives BOTH inport_addr/paddr) stable
# in data_path.sv whenever the L2 has not accepted it, so a physical glitch on the
# request bus cannot move the read row during a multi-cycle stall. LOOP-SAFE (gated
# on the REGISTERED accept, never the live combinational accept). Byte-identical in
# sim (address already held across a stall). Set via ::L2REQ_HOLD_ON_STALL.
if {[info exists ::L2REQ_HOLD_ON_STALL] && $::L2REQ_HOLD_ON_STALL} { lappend DEFINES L2REQ_HOLD_ON_STALL=1 }
if {[info exists ::HPTW_UC_SETTLE] && $::HPTW_UC_SETTLE} { lappend DEFINES HPTW_UC_SETTLE=1 }
if {[info exists ::UC_SPEC_GUARD] && $::UC_SPEC_GUARD} { lappend DEFINES UC_SPEC_GUARD=1 }
if {[info exists ::UC_FLUSH_AXI_SAFE] && $::UC_FLUSH_AXI_SAFE} { lappend DEFINES UC_FLUSH_AXI_SAFE=1 }
# G8 (2026-06-24): fence.i drains write-back D-cache to DDR before I-cache refill
# (SMC/execve store->ifetch coherence). Sim-verified execve FAIL->PASS + DV 70/70.
if {[info exists ::FENCEI_DCACHE_DRAIN] && $::FENCEI_DCACHE_DRAIN} { lappend DEFINES FENCEI_DCACHE_DRAIN=1 }
# G13 (2026-06-24): don't suppress a committed-store UC write's ack on a younger fence
# flush (UC_FLUSH_AXI_SAFE re-fire livelock). Sim-verified perif_probe FAIL->PASS, PLIC intact, DV 70/70.
if {[info exists ::UC_FLUSH_COMMITSTORE_FIX] && $::UC_FLUSH_COMMITSTORE_FIX} { lappend DEFINES UC_FLUSH_COMMITSTORE_FIX=1 }
# DENTRY-RACE (2026-06-24): L2 read-return data_rd_q skips the latch + delays ack one
# cycle on a same-row colliding store-hit-write, to capture fully-settled data (not the
# half-settled WRITE_FIRST merge). Hypothesis for the intra-cycle refcount corruption.
# *** STATUS (CAMPAIGN_FINDINGS_2026_06_24.md): FAILED ON SILICON. *** It was shipped
# hypothesis-based without a faithful-sim repro first (the documented mistake); silicon
# refcap/refcap_sv39 then showed amo/lw/store/kref ALL CLEAN -> the dentry corruption is
# a kernel-context INTERACTION, not this L2-latch path. KEEP THIS OFF (do not set the
# ::var) until a faithful-sim repro confirms the actual trigger.
if {[info exists ::LDRET_COLSETTLE_FIX] && $::LDRET_COLSETTLE_FIX} { lappend DEFINES LDRET_COLSETTLE_FIX=1 }
# CVA6/CVW audit-fix batch RE-ENABLE (2026-06-22, INT_BOUNDARY_REENABLE_2026_06_22.md):
# the 6 remaining define-gated audit fixes from the 2026-06-22 bisect, now restored
# (the bisect's near-NULL regression was a dropped LDALIGN define, since fixed;
# UC_FLUSH_AXI_SAFE proven load-bearing for the PLIC wedge; INT_BOUNDARY_GATE proven
# to cure the timer-interrupt sepc=0 return-to-0 blocker). Each macro-off path is
# byte-identical and the FULL set (these + UC_FLUSH_AXI_SAFE + UC_SPEC_GUARD) passes
# riscv-dv 70/70 @ ITER=10. RVC_RESERVED_TRAP is INTENTIONALLY left OUT (known latent
# C.OR/C.AND mis-decode when on). Set each via the matching ::VAR in the wrap tcl.
if {[info exists ::INT_BOUNDARY_GATE] && $::INT_BOUNDARY_GATE} { lappend DEFINES INT_BOUNDARY_GATE=1 }
if {[info exists ::INST_AF_ENABLE] && $::INST_AF_ENABLE} { lappend DEFINES INST_AF_ENABLE=1 }
if {[info exists ::FENCEI_ICACHE_INVAL] && $::FENCEI_ICACHE_INVAL} { lappend DEFINES FENCEI_ICACHE_INVAL=1 }
if {[info exists ::SYS_TW_TVM_TRAP] && $::SYS_TW_TVM_TRAP} { lappend DEFINES SYS_TW_TVM_TRAP=1 }
if {[info exists ::UC_AXSIZE_REAL] && $::UC_AXSIZE_REAL} { lappend DEFINES UC_AXSIZE_REAL=1 }
if {[info exists ::PMP_DATA_FAULT_ENFORCE] && $::PMP_DATA_FAULT_ENFORCE} { lappend DEFINES PMP_DATA_FAULT_ENFORCE=1 }
# IMMU_PMP_TLBMISS_Q (2026-09-24): ROOT CAUSE of the Linux instruction-access-fault.
# mmu.sv:260 gates InstrAccessFaultF with the CURRENT-cycle ~TLBMiss, but the I-side
# PMP verdict is computed from PhysicalAddress_q / EffectivePrivilegeModeW_q, registered
# one cycle by PmpInputReg. During an ITLB miss the PA is invalid, PMP flags a fault on
# that garbage PA and ~TLBMiss correctly suppresses it; ONE CYCLE LATER the TLB hits,
# TLBMiss=0, and the STALE verdict is delivered against a fetch whose translation is
# perfectly valid -> spurious mcause=1 on a VA whose PTE is correct (Linux dies this way
# at handle_exception+0x0). Fix: gate each term with the TLBMiss coherent with the address
# it was computed from -- PMA with the live TLBMiss, the I-side PMP with TLBMiss_q. Costs
# the csr_file PMP CARRY4 cascade back in the fetch path). Reproduced + fixed in Verilator:
# mret_pmp LO/HI (TOR PMP + Sv39) FAULT without it, PASS with it. Macro-off byte-identical.
if {[info exists ::IMMU_PMP_TLBMISS_Q] && $::IMMU_PMP_TLBMISS_Q} { lappend DEFINES IMMU_PMP_TLBMISS_Q=1 }
# NO_FWD / NO_FWD_EXE (2026-09-24, BISECTION -- docs/NO_FWD_BISECTION_PLAN.md): disable the
# operand-bypass network and route every in-flight dependency through the ROB (3'b100),
# relying on the pre-existing rob_read_stall. Purpose: determine whether the ld.so l_addr
# corruption (CONFIRMED: l_addr = aligned_base + 0x60C, the addi immediate) lives in the
# forwarding network. Verilator: ACT 243/0/2 with NO_FWD, identical to reference.
if {[info exists ::NO_FWD] && $::NO_FWD} { lappend DEFINES NO_FWD=1 }
# xtvec at MEM but current_priv_mode only rises at COMMIT, so the handler's FIRST fetch is
# access-checked with the stale (lower) privilege -> scause=1 at handle_exception+0x0 with
# epc==badaddr==xtvec, SPP=1, ra in userspace. That is the out_dfafix silicon signature (5/5).
#   The sibling window SRET_PRIV_FETCH (44 wraps) is still live; see docs/FETCH_MMU_REWORK_PLAN.md.
#                           masks only the handler's OWN stale-privilege access fault, scoped by
#                           the latched trap target and bounded by commit_exception. PASSES both.
# Enable all three together; v2/v3 are refinements layered on v1's plumbing.
if {[info exists ::NO_FWD_EXE] && $::NO_FWD_EXE} { lappend DEFINES NO_FWD_EXE=1 }
# but re-inserts the PMP CARRY4 back-edge into the fetch path. Prefer TLBMISS_Q.
# DCACHE_WB2B_STALL: 2026-06-19 the WRITE-PORT mirror of DCACHE_B2B_STALL / L2RD_
# SETTLE_STALL for the silicon cached-store WRITE drop under a back-to-back store
# burst (kernel get_page 32-store prologue loses one store -> stale data -> Linux
# fault). The store-hit data-RAM byte write-enable dataN_write_m_r is combinational
# from the REGISTERED M-stage store bytes + tagN_hit_m_w (registered tag read); all
# inputs are registered so zero-delay sim is bulletproof (tb_store_burst drops 0),
# but the BRAM PORT1 write captures on the SAME edge the M-stage reloads to the next
# store -> on silicon the WE/write-addr cone slews mid-capture and the store drops.
# FIX = insert exactly ONE bubble (de-assert inport_accept_o) on a store-hit commit
# in STATE_LOOKUP so the following request cannot perturb the WE cone at the write
# edge; the store still commits + acks this cycle (ack/buffer-clear independent of
# accept). Strict one-shot (wb2b_stalled_q), no deadlock; pure-store-burst throughput
# 1/2 cyc. ifdef-gated (macro-off = byte-identical baseline). Set via ::DCACHE_WB2B_STALL.
if {[info exists ::DCACHE_WB2B_STALL] && $::DCACHE_WB2B_STALL} { lappend DEFINES DCACHE_WB2B_STALL=1 }
# L2LOOKUP_ESCAPE: 2026-06-21 STATE_LOOKUP permanent-stall watchdog — the robust
# escape for the on-silicon Linux-boot D-cache freeze proved by the ILA capture
# freeze_immediate.csv (1024 IDENTICAL samples = static permanent wedge):
# DCacheBusStallM=1, dcache_ack=0, SelHPTW=0 (normal cached access), state_q=3
# (STATE_LOOKUP, never advances), read_active=0/arvalid=0/rvalid=0 (REFILL never
# launched -> MIG/CDC not involved). With the M-stage empty (a hit would ack, a
# miss would change state), the core presents a NEW request that is NEVER accepted:
# inport_accept_r stuck 0 in STATE_LOOKUP, held by a read-row SETTLE one-shot
# (b2b/settle1/settle2) whose accept-gated self-clear sticks when the read row keeps
# moving while accept is held (the silicon held-request-violation the ILA proves;
# sim-invisible because zero-delay sim re-presents the same address so each one-shot
# clears in one cycle). FIX = a saturating no-progress counter (in STATE_LOOKUP with
# a pending core request and accept low) that trips at 65536 (>> any legal 1-3 cycle
# settle bubble, so it NEVER fires in normal operation) and force-asserts
# inport_accept_r so the held request advances and DCacheBusStallM clears. Also
# hardens the b2b/settle1/settle2/wb2b one-shots to strict 1-cycle pulses so a moving
# row under held accept cannot pin them. Macro-off = byte-identical (verilator -E -P
# diff vs pre-edit working tree = 0 lines). Auto-enabled whenever the read-row settle
# fixes are on (it is their deadlock backstop) so every silicon bitstream gets the
# escape; force-off with ::L2LOOKUP_ESCAPE 0. Set via ::L2LOOKUP_ESCAPE.
if {([info exists ::L2LOOKUP_ESCAPE] && $::L2LOOKUP_ESCAPE) || \
    ([info exists ::DCACHE_B2B_STALL] && $::DCACHE_B2B_STALL) || \
    ([info exists ::L2RD_SETTLE_STALL] && $::L2RD_SETTLE_STALL) || \
    ([info exists ::L2RD_SETTLE_STALL2] && $::L2RD_SETTLE_STALL2)} {
    if {!([info exists ::L2LOOKUP_ESCAPE] && $::L2LOOKUP_ESCAPE == 0)} {
        lappend DEFINES L2LOOKUP_ESCAPE=1
    }
}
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
# HPTW_STORE_ORDER_FIX: 2026-06-20 silicon create_linear_mapping store->HPTW-walk
# STALE-PTE race that SFENCE_DRAIN_FIX (LSU-queue-empty only) does not fully close. A
# PTE store and the subsequent HPTW walk-read hit the same L2 data-RAM row close
# together; the silicon TDP BRAM is READ-FIRST so the walk externally ACKs the
# PRE-store value (tb_storewalk_latency stale-acks-seen=16 macro-off, 0 macro-on).
# TWO layers, both ifdef-gated behind this define (supersedes SFENCE_DRAIN_FIX via
# `elsif in data_path.sv/lsu.sv): Layer 1 = sfence.vma drain now waits for a TRUE
# L2-COMMIT barrier (lsu_store_drained AND l2_store_settled = cache in STATE_LOOKUP
# with no M-stage write pending), not just LSU-queue-empty; Layer 2 = generalise the
# BRAMCOLFIX cross-port WRITE_FIRST bypass (l2_cache_data_ram.sv col0_q <=
# (addr0_i==addr1_i)&&|wr1_i) to ANY same-row store-vs-read collision so the walk
# read delivers fresh data with zero added latency. Keep LDRET_ACKLATCH/
# HPTW_STALE_ACK_FIX/HPTW_FSMEDGE_FIX (orthogonal). Macro-off byte-identical.
# Set via ::HPTW_STORE_ORDER_FIX.
if {[info exists ::HPTW_STORE_ORDER_FIX] && $::HPTW_STORE_ORDER_FIX} { lappend DEFINES HPTW_STORE_ORDER_FIX=1 }
# WB_SEL_WIDTH_FIX: 2026-06-21 latent WB byte-strobe width truncation (audit B1,
# AUDIT_AXI_BRIDGE_VS_UPSTREAM.md). wb_mux.v:127 `{num_slaves{wbm_sel_i}}`
# replicates the 8-bit master sel (full 64-bit AXI WSTRB) into the num_slaves*4
# (=44-bit) wbs_sel_o port -> per-slave nibbles truncated/scrambled; compounded by
# wb_intercon.sv declaring wb_dmem_sel_o[7:0] which makes the sel concat 48 bits
# against the 44-bit port (4-bit misalignment). The SoC bridge already rotates the
# active 32-bit word's strobes into wbm_sel_i[3:0] via addr[2] (bridge_wb_sel_swizzled
# / dbg_wb_sel_swiz in soc_top.sv), so each 32-bit WB slave needs wbm_sel_i[3:0].
# Fix routes [3:0] to every slave + narrows wb_dmem_sel_o (dead window) to [3:0].
# Masked today (dmem WB window dead, Linux does full-word stores so the active
# nibble survives) but corrupts ANY sub-word (byte/half) MMIO store. Full-word
# stores (sel = all-ones in active 4) unaffected. ifdef-gated, macro-off byte-
# identical (Verilator lint: 2 WIDTHTRUNC warnings eliminated, 0 new). Default-on so
# every bitstream carries the verified fix. Set via ::WB_SEL_WIDTH_FIX.
if {![info exists ::WB_SEL_WIDTH_FIX]} { set ::WB_SEL_WIDTH_FIX 1 }
if {[info exists ::WB_SEL_WIDTH_FIX] && $::WB_SEL_WIDTH_FIX} { lappend DEFINES WB_SEL_WIDTH_FIX=1 }
# MMIO_HPTW_WDOG: 2026-06-20 silent-freeze->bus-fault-trap watchdog. The kernel
# init_IRQ first S-mode PLIC access (ioremap'd) does an HPTW page-table walk then
# an uncached MMIO transaction; EITHER can hang forever on silicon with NO timeout
# -> silent core wedge (DM reads time out, abstractcs busy). Two watchdogs in
# data_path.sv (both ifdef-gated): (1) UC-FSM watchdog times out the uncached
# load/store FSM's WAIT states (65536 cyc) -> force-complete + raise load/store
# access-fault (scause 5/7) with stval = stuck MMIO PA (uc_addr_q, e.g. PLIC
# 0x21xxxxxx); (2) HPTW-walk watchdog times out sel_hptw asserted (65536 cyc) ->
# raise load/store access-fault with stval = walk VA + release HPTW stall so the
# committing trap's FlushW terminates the walker cleanly. So whichever phase hangs,
# the core TRAPS instead of freezing and the kernel oops prints PC + scause + stval
# over the SBI/UART console (no DM, no ILA). Same bounded-watchdog pattern as
# L2_OUTPORT_WDOG / ICWAIT_REDIRECT_FIX: the bound is far above any real latency so
# it NEVER fires in normal operation (riscv-dv 70/70 unaffected) and macro-off is
# byte-identical. Set via ::MMIO_HPTW_WDOG (diagnostic bitstream).
if {[info exists ::MMIO_HPTW_WDOG] && $::MMIO_HPTW_WDOG} { lappend DEFINES MMIO_HPTW_WDOG=1 }
# NOPROG_WDOG: 2026-06-21 general "no-forward-progress" watchdog. MMIO_HPTW_WDOG
# only catches a freeze on the uncached-MMIO FSM (uc_state_q) or an HPTW walk
# (sel_hptw); it MISSES a cached d-cache/L2/MIG-refill stall, a generic lsu_stall,
# or an icache_stall — which is the REAL silicon freeze (kernel hard-freezes after
# "ftrace: allocated 149 pages", JTAG abstractcs=0x1004 busy = LSU/bus stuck).
# This catch-all watches RETIRE directly: a saturating counter resets on every
# forward_progress (commit_reg|commit_store|trap|commit_trap_mret|commit_trap_sret)
# and increments otherwise; on timeout (65536 cyc, far above any legit stall) it
# masks ALL THREE freeze terms (atomic_unit_stall|lsu_stall|icache_stall) so the
# stalled op reaches WB, and injects a load/store access-fault (scause 5/7,
# stval=stuck data VA) — or an instruction access-fault (scause 1, stval=fetch PC)
# for a fetch freeze. The committing trap's FlushW terminates the stalled FSM. So
# ANY silent core wedge becomes a clean bus-fault TRAP and the kernel oopses over
# UART with PC+scause+stval. Same bounded-watchdog pattern as MMIO_HPTW_WDOG: the
# bound NEVER fires in normal operation (riscv-dv 70/70 unaffected) and macro-off
# is byte-identical. data_path.sv NOPROG_WDOG blocks + rv64imac_top.sv icache_stall
# mask + tb/tb_noprog_wdog.sv. Set via ::NOPROG_WDOG (diagnostic bitstream).
if {[info exists ::NOPROG_WDOG] && $::NOPROG_WDOG} { lappend DEFINES NOPROG_WDOG=1 }
# L2ACK_WDOG: 2026-06-21 TARGETED L2-core inport-ack watchdog. The instrumentation-
# confirmed silicon Linux-boot freeze is on the first access to a fresh page: an
# HPTW PTE read or a cached read where the L2 cache core (l2_cache_core_vipt.sv
# state_q) NEVER returns its inport ack -> DCacheBusStallM (= hptw_bus_stall_input)
# stuck HIGH forever -> core frozen (commit_reg quiet, no retire, no fault). The
# refill is not even launched (read_active stays 0) OR the L2 asserts its ack but
# the pulse is missed on silicon (Common Issue #6: inport_data_rd_o/ack
# combinational, NOT stable post-ack). MMIO_HPTW_WDOG (uc_state/sel_hptw) misses the
# cached-load case; NOPROG_WDOG (broad pipeline re-gate) BRICKED early boot. This
# watchdog is LOCAL to the L2-core ack path: a saturating counter (65536 cyc, far
# above any legit MIG/L2 latency) counts cycles where an L2 inport request is
# OUTSTANDING (core cached: dummy_ack FSM parked in WAIT_ACK; or HPTW: sel_hptw &
# hptw_rd_accepted_q) with NO dcache_ack_o. On trip it (1) masks ONLY the L2-core
# stalls (hptw_stall | hptw_pipeline_stall) out of atomic_unit_stall via
# l2ack_wdog_release — NOT uncached_stall/lsu_stall/broad stalls, so it cannot brick
# boot like NOPROG; (2) injects a load/store access-fault (scause 5/7) on the
# stalled MEM op with stval = the stuck L2 inport addr (l2ack_wdog_addr_q: a PTE
# phys addr 0x80xxxxxx for an HPTW read, or the data phys addr for a cached op). The
# committing trap's FlushW resets the FSM/walker cleanly -> the kernel oopses over
# UART with sepc(wedged PC) + scause(load vs store) + stval(which addr wedged) — the
# user's preferred readout (UART, not DM/ILA). Same bounded-watchdog pattern as
# MMIO_HPTW_WDOG / L2_OUTPORT_WDOG: NEVER fires in normal operation (riscv-dv 70/70
# unaffected) and macro-off is byte-identical. data_path.sv L2ACK_WDOG blocks +
# tb/tb_l2ack_wdog.sv. Set via ::L2ACK_WDOG (diagnostic bitstream).
if {[info exists ::L2ACK_WDOG] && $::L2ACK_WDOG} { lappend DEFINES L2ACK_WDOG=1 }
# UC_RSKID: 2026-06-21 ROOT-CAUSE fix for the silicon S-mode PLIC first-read FREEZE.
# Two on-silicon ILA captures PROVED the Linux kernel wedges on the first S-mode PLIC
# read (readl of the enable reg ~PA 0x21002080, uncached 0x21xxxxxx) with the L2 cache
# IDLE — the access goes through the uncached-MMIO FSM (data_path.sv UC FSM). The path
# is FUNCTIONALLY correct end-to-end (PMA/UC-FSM/xbar default-master Issue#16/axi2wb/
# wb_intercon/PLIC combinational ack — Verilator reads of 0x21002000 PASS), so it is a
# SILICON-ONLY R-RETURN TIMING failure: the UC FSM asserts uncached_axi_rready_o ONLY
# in UC_R_WAIT, but the xbar uses LatencyMode CUT_ALL_AX (axi_intercon.sv:210) which
# registers AX but NOT the R channel — so a single-cycle / skewed RVALID on the read
# return (0-cycle AR->R latency, or a 1-cycle RREADY-low gap at the UC_AR_WAIT->
# UC_R_WAIT transition) is MISSED and the FSM wedges in UC_R_WAIT forever (uncached_stall
# stuck high -> core frozen). The UART "works" because its traffic is WRITES (B carries
# no data); the PLIC's first op is a READ whose R must round-trip. Fix (read path only,
# write path untouched): a 1-deep skid latch on the uncached R channel + assert RREADY
# across UC_AR_WAIT AND UC_R_WAIT whenever the skid is empty, so a 0-cycle/single-cycle/
# skewed RVALID is ALWAYS captured and never lost; the FSM consumes the latched beat
# (uc_rdata_q + uc_ack_q + UC_IDLE) regardless of which WAIT state it was in when R
# arrived. AXI-compliant + minimal. REPRO (tb/tb_uc_rskid.sv + run_uc_rskid.sh, UC FSM
# copied VERBATIM, driven through a CUT_ALL_AX single-cycle-RVALID R model): macro-OFF
# -> FSM WEDGED in UC_R_WAIT (the silicon hang); macro-ON -> R captured, uc_ack pulses,
# stall clears, correct read data. Same bounded discipline as the watchdogs above:
# NEVER changes behaviour on real traffic (riscv-dv 70/70 unaffected) and macro-off is
# byte-identical (everything `ifdef-gated). Set via ::UC_RSKID (silicon bitstream).
if {[info exists ::UC_RSKID] && $::UC_RSKID} { lappend DEFINES UC_RSKID=1 }
# UC_BSKID: 2026-06-23 WRITE-path twin of UC_RSKID — ROOT-CAUSE fix for the silicon
# uncached-MMIO-STORE wedge (the prod16 boot blocker: core uncached store to a
# peripheral — scrtest2 `sw -> UART SCR @0x2000001c`, OpenSBI's first UART write —
# never completes; the UC FSM wedges, uncached_stall stuck, core frozen / no banner).
# Same CUT_ALL_AX root mechanism as UC_RSKID but on the B channel: the xbar
# (axi_intercon.sv:210, CUT_ALL_AX = DemuxAw|DemuxAr|MuxAw|MuxAr) registers ONLY AW/AR,
# NOT B. So the write-response BVALID can arrive 0-cycle relative to W accept — while
# the UC FSM is still in UC_AW_WAIT (the 06-13 handoff's flagged store-unique dual-
# channel handshake), where the FSM consumes awready/wready but NOT bvalid. An un-held
# / skewed single-cycle BVALID on that boundary is MISSED, the FSM advances to
# UC_B_WAIT and waits forever for a B that already passed -> wedge. MMIO_HPTW_WDOG then
# trips at 65536 cyc (store-access-fault, scause 7); OpenSBI retries the same store,
# re-wedges -> the apparent "memory-access-slowness" / silent freeze. Fix (write path
# only, read path untouched): a 1-deep skid latch on the B channel + assert BREADY
# across UC_AW_WAIT AND UC_B_WAIT whenever the skid is empty, so a 0-cycle/skewed BVALID
# is ALWAYS captured; the FSM consumes the latched beat (uc_ack_q + UC_IDLE) in whichever
# WAIT state it was in. AXI-compliant + minimal. REPRO (tb/tb_uc_bskid.sv +
# run_uc_bskid.sh, UC store FSM copied VERBATIM, driven through a CUT_ALL_AX single-
# cycle-BVALID model): macro-OFF -> FSM WEDGED in UC_B_WAIT (the silicon store hang);
# macro-ON -> B captured, uc_ack pulses, stall clears. Macro-off is byte-identical
# (everything `ifdef-gated; verilator -E -P diff = 0 deletions). riscv-dv 70/70
# unaffected (B always lands the same; NEVER changes behaviour on real traffic). Set
# via ::UC_BSKID (silicon bitstream).
if {[info exists ::UC_BSKID] && $::UC_BSKID} { lappend DEFINES UC_BSKID=1 }
# The PC redirect to mepc on `mret` fires at the MEM stage (trap_mret_mem) but
# current_priv_mode updates at COMMIT (commit_trap_mret), >=1 cycle later, so the
# first mepc fetch is translated by the I-MMU while PrivilegeModeW still reads M(3).
# priv==M forces tlbcontrol.Translate=0 -> the raw high kernel VA goes untranslated
# to the PMA checker -> InstrAccessFault -> re-trap livelock at the FIRST mret that
# returns to a translated high VA (the SBI ecall return). PROVEN deterministic on the
# RTL in a Verilator kernel boot (2026-06-20, mretdbg probes). Fix = feed the I-MMU
# the restored (post-mret) privilege (mstatus.MPP, latched at redirect) during the
# redirect->commit settle window. data_path.sv I-MMU PrivilegeModeW. ifdef-gated
# HPTWPROBE: FF-based shadow capture of the DTLB-fill / HPTW-re-lookup / dcache
# memory-system path, read via the debug bridge at 0x87D0_00xx. Diagnostic for the
# silicon-only sv39 DTLB-fill/re-lookup LIVELOCK (no BRAM; counters + state words).
# Gated; OFF for production. Set via ::HPTWPROBE (see src/out_hptwprobe/wrap.tcl).
if {[info exists ::HPTWPROBE] && $::HPTWPROBE} { lappend DEFINES HPTWPROBE=1 }
# D-cache->MIG AXI W-channel, read via the debug bridge at 0x87C0_00xx.
# Diagnostic for the silicon store-corruption (last-2-bytes-duplicated). No BRAM;
# last-2 write/beat latches + free-running counters. Gated; OFF for production.
# DCWCNT (2026-09-16): count the D-cache write port on BOTH sides -- LSU-side accepted/
# acked store requests, and the cache's own data-RAM writes split into store-hit
# (SetDirty) vs line-fill (SetValid). Read via CSR 0xdcc/0xdcd/0xdce. Localizes the
# which supplies the dbg_dw_* taps the cache-side half counts -- set both here so the
# combination can never be half-enabled. Diagnostic only; OFF for production.
if {[info exists ::CT_VALUEPATH] && $::CT_VALUEPATH} { lappend DEFINES CT_VALUEPATH=1 }
if {[info exists ::CT_COMMITONLY] && $::CT_COMMITONLY} { lappend DEFINES CT_COMMITONLY=1 }
if {[info exists ::EPC_INT_NEXT] && $::EPC_INT_NEXT} { lappend DEFINES EPC_INT_NEXT=1 }
if {[info exists ::ROB_STALE_EXC_FIX] && $::ROB_STALE_EXC_FIX} { lappend DEFINES ROB_STALE_EXC_FIX=1 }
if {[info exists ::FENCEI_DRAIN_WDOG_WIDE] && $::FENCEI_DRAIN_WDOG_WIDE} { lappend DEFINES FENCEI_DRAIN_WDOG_WIDE=1 }
if {[info exists ::FENCEI_L1_DRAIN] && $::FENCEI_L1_DRAIN} { lappend DEFINES FENCEI_L1_DRAIN=1 }
# ---- 2026-09-14/15 ACT + xv6 fixes (verified in Verilator: ACT 243/243, xv6 boots to sh). ----
# See docs/ACT_TEST_STATUS.md 'RTL fixes'. SIM_INT_GEN is simulation-only and deliberately has no hook.
if {[info exists ::FENCEI_ICACHE_POSTDRAIN] && $::FENCEI_ICACHE_POSTDRAIN} { lappend DEFINES FENCEI_ICACHE_POSTDRAIN=1 }
if {[info exists ::COUNTEREN_TM] && $::COUNTEREN_TM} { lappend DEFINES COUNTEREN_TM=1 }
if {[info exists ::CSR_NONEXIST_READ_TRAP] && $::CSR_NONEXIST_READ_TRAP} { lappend DEFINES CSR_NONEXIST_READ_TRAP=1 }
if {[info exists ::ZERO_INST_ILLEGAL] && $::ZERO_INST_ILLEGAL} { lappend DEFINES ZERO_INST_ILLEGAL=1 }
if {[info exists ::DPRECHECK_AF_LATCH] && $::DPRECHECK_AF_LATCH} { lappend DEFINES DPRECHECK_AF_LATCH=1 }
if {[info exists ::ATOMIC_MISALIGN_AF] && $::ATOMIC_MISALIGN_AF} { lappend DEFINES ATOMIC_MISALIGN_AF=1 }
if {[info exists ::ATOMIC_ACCESS_TYPE] && $::ATOMIC_ACCESS_TYPE} { lappend DEFINES ATOMIC_ACCESS_TYPE=1 }
if {[info exists ::AMO_TRAP_KILL] && $::AMO_TRAP_KILL} { lappend DEFINES AMO_TRAP_KILL=1 }
if {[info exists ::IMMU_MMODE_LIVE_PC] && $::IMMU_MMODE_LIVE_PC} { lappend DEFINES IMMU_MMODE_LIVE_PC=1 }
if {[info exists ::PMP_BARE_DATA_CHECK] && $::PMP_BARE_DATA_CHECK} { lappend DEFINES PMP_BARE_DATA_CHECK=1 }
if {[info exists ::STORE_FAULT_CANCEL] && $::STORE_FAULT_CANCEL} { lappend DEFINES STORE_FAULT_CANCEL=1 }
if {[info exists ::TVM_SATP_READ_TRAP] && $::TVM_SATP_READ_TRAP} { lappend DEFINES TVM_SATP_READ_TRAP=1 }
if {[info exists ::IFAULT_HOLD_REDIRECT_CLR] && $::IFAULT_HOLD_REDIRECT_CLR} { lappend DEFINES IFAULT_HOLD_REDIRECT_CLR=1 }
if {[info exists ::PMPADDR_WARL_54] && $::PMPADDR_WARL_54} { lappend DEFINES PMPADDR_WARL_54=1 }
if {[info exists ::PMP_LOCK_RULES] && $::PMP_LOCK_RULES} { lappend DEFINES PMP_LOCK_RULES=1 }
if {[info exists ::PTW_AF_ACCESS_TYPE] && $::PTW_AF_ACCESS_TYPE} { lappend DEFINES PTW_AF_ACCESS_TYPE=1 }
if {[info exists ::SENVCFG_CSR] && $::SENVCFG_CSR} { lappend DEFINES SENVCFG_CSR=1 }
if {[info exists ::UC_WADDR_8B_FIX] && $::UC_WADDR_8B_FIX} { lappend DEFINES UC_WADDR_8B_FIX=1 }
if {[info exists ::CLINT_WB64] && $::CLINT_WB64} { lappend DEFINES CLINT_WB64=1 }
if {[info exists ::XRET_INT_POSTSTATE] && $::XRET_INT_POSTSTATE} { lappend DEFINES XRET_INT_POSTSTATE=1 }
if {[info exists ::WFI_U_ILLEGAL] && $::WFI_U_ILLEGAL} { lappend DEFINES WFI_U_ILLEGAL=1 }
if {[info exists ::WFI_WAIT] && $::WFI_WAIT} { lappend DEFINES WFI_WAIT=1 }
if {[info exists ::XRET_PRIV_ILLEGAL] && $::XRET_PRIV_ILLEGAL} { lappend DEFINES XRET_PRIV_ILLEGAL=1 }
if {[info exists ::MSTATUS_WARL] && $::MSTATUS_WARL} { lappend DEFINES MSTATUS_WARL=1 }
if {[info exists ::MENVCFG_FIOM] && $::MENVCFG_FIOM} { lappend DEFINES MENVCFG_FIOM=1 }
if {[info exists ::SRET_MPRV_CLR] && $::SRET_MPRV_CLR} { lappend DEFINES SRET_MPRV_CLR=1 }
if {[info exists ::MEDELEG_18_19] && $::MEDELEG_18_19} { lappend DEFINES MEDELEG_18_19=1 }
if {[info exists ::ZICNTR_M] && $::ZICNTR_M} { lappend DEFINES ZICNTR_M=1 }
if {[info exists ::SRET_PRIV_FETCH] && $::SRET_PRIV_FETCH} { lappend DEFINES SRET_PRIV_FETCH=1 }
if {[info exists ::XRET_STALL_HOLD] && $::XRET_STALL_HOLD} { lappend DEFINES XRET_STALL_HOLD=1 }
if {[info exists ::AXI_WAIT_NO_FORCE] && $::AXI_WAIT_NO_FORCE} { lappend DEFINES AXI_WAIT_NO_FORCE=1 }
if {[info exists ::IFAULT_DELIVER_FIX] && $::IFAULT_DELIVER_FIX} { lappend DEFINES IFAULT_DELIVER_FIX=1 }
if {[info exists ::SATP_WRITE_REFETCH] && $::SATP_WRITE_REFETCH} { lappend DEFINES SATP_WRITE_REFETCH=1 }
if {[info exists ::DFAULT_ROB_DELIVER] && $::DFAULT_ROB_DELIVER} { lappend DEFINES DFAULT_ROB_DELIVER=1 }
if {[info exists ::DPRECHECK_FIX] && $::DPRECHECK_FIX} { lappend DEFINES DPRECHECK_FIX=1 }
if {[info exists ::DFAULT_DEFER_EPC] && $::DFAULT_DEFER_EPC} { lappend DEFINES DFAULT_DEFER_EPC=1 }
# DFAULT_ATTRIB_FIX (2026-09-22): stamp a DEFERRED store page fault on the FAULTING STORE's
# own ROB entry instead of on rob_head. Blaming the head flushed OLDER in-flight loads whose
# writebacks were then lost (epc jumps past them, so they never re-execute) -> page copies
# came out displaced by one unrolled block. Sim A/B: stale lsu completions 12 -> 0.
if {[info exists ::DFAULT_ATTRIB_FIX] && $::DFAULT_ATTRIB_FIX} { lappend DEFINES DFAULT_ATTRIB_FIX=1 }
## ---- 2026-09-26 C2FIX8: four VERIFIED flags that had NO pass-through here ----
## Each is present in src/filelist_ver.f (the Verilator-verified config) but had no
## `lappend` line, so setting it in a wrap tcl was SILENTLY DROPPED from the netlist.
## Verified together by: ACT 310/312, riscv-tests 109/114, riscv-dv 13/13 MATCH,
## xv6 -> `init: starting sh` @6.3M commits, CoreMark 3/3 reference CRCs, Dhrystone 18/18.
## RVC_RESERVED_TRAP: reserved RVC encodings trap illegal instead of mis-expanding
##   (without it 0x0000 expands to `addi s0,sp,0`). The 2026-06-22 comment above claiming a
##   "known latent C.OR/C.AND mis-decode" is STALE: the guard only suppresses funct6=100111
##   with [6:5]=10/11, which the RVC spec reserves; C.SUBW/C.ADDW are separate arms and
##   untouched. Confirmed by xv6/CoreMark/Dhrystone, all RVC-compiled, all passing with it on.
## ROB_NO_RETIRE_EXC: do not retire an excepting entry (CVA6 commit_stage.sv:170-190).
##   Root cause of the Linux ld.so register loss - the entry POPPED with its result dropped.
## DFAULT_PRECISE2: release the head-hold on fault DELIVERY, not detection.
## IWALK_EXACT: exact-PC staleness check on walker fetch faults (was page-granular, so a
##   fault for PC X was charged to any other PC in X's page).
if {[info exists ::RVC_RESERVED_TRAP] && $::RVC_RESERVED_TRAP} { lappend DEFINES RVC_RESERVED_TRAP=1 }
if {[info exists ::ROB_NO_RETIRE_EXC] && $::ROB_NO_RETIRE_EXC} { lappend DEFINES ROB_NO_RETIRE_EXC=1 }
if {[info exists ::DFAULT_PRECISE2]   && $::DFAULT_PRECISE2}   { lappend DEFINES DFAULT_PRECISE2=1 }
if {[info exists ::IWALK_EXACT]       && $::IWALK_EXACT}       { lappend DEFINES IWALK_EXACT=1 }
## C2_BUSERR_QUAL (2026-09-26): address-qualify the I$ bus-error delivery. ROOT-CAUSE fix for
## the last Linux instruction access fault, measured via GIVEUP_DETECT (CSR 0xFC0 bit[1]=1).
## cvw_icache_wrap.sv `mo_err_hold_q` is sticky with no line association, so a wrong-path
## fetch's error was delivered on the next legitimate fetch's ack. Macro-off byte-identical.
if {[info exists ::C2_BUSERR_QUAL]    && $::C2_BUSERR_QUAL}    { lappend DEFINES C2_BUSERR_QUAL=1 }
## C2_BUSERR_ADDR now gates ONLY the erroring-address PORT (the sim-only counters/$display/final
## moved to C2_BUSERR_COUNT on 2026-09-26), so it is safe to synthesise and is REQUIRED by
## C2_IAF_WITNESS. C2_IAF_WITNESS is observation-only: sticky capture of the first delivered
## instruction-access fault -- which of the three af_if1_raw terms won, the erroring line address
## and the PC it was charged to -- exposed as read-only CSRs 0xFC1/0xFC2. Off byte-identical.
if {[info exists ::C2_BUSERR_ADDR]    && $::C2_BUSERR_ADDR}    { lappend DEFINES C2_BUSERR_ADDR=1 }
if {[info exists ::C2_IAF_WITNESS]    && $::C2_IAF_WITNESS}    { lappend DEFINES C2_IAF_WITNESS=1 }
## C2_BUSERR_PCQUAL (2026-09-26): second stage of the bus-error attribution fix -- gate
## icache_fetch_err_i against current_pc_if at 32-BYTE line granularity. Requires C2_BUSERR_ADDR.
if {[info exists ::C2_BUSERR_PCQUAL]  && $::C2_BUSERR_PCQUAL}  { lappend DEFINES C2_BUSERR_PCQUAL=1 }
## C2_BUSERR_DRAMONLY (2026-09-26): drop I$ bus errors whose erroring address is outside DRAM.
## Such a fetch is already faulted by PMA synchronously; the bus error only adds a LATE fault
## after the wrong path is squashed (~4836/boot, measured via CSR 0xFC2). Errors on valid DRAM
## lines are still delivered. Requires C2_BUSERR_QUAL (uses its latched erroring address).
if {[info exists ::C2_BUSERR_DRAMONLY] && $::C2_BUSERR_DRAMONLY} { lappend DEFINES C2_BUSERR_DRAMONLY=1 }
# DFAULT_PRECISE (2026-09-23): hold a STORE's ROB entry at the head until its MEM-stage
# translation pre-check resolves (BOOM's unsafe-until-safe invariant). Without it the store
# retires early, a late page fault has no live entry, and the design blames rob_head --
# flushing OLDER in-flight loads whose register writebacks are then lost.
if {[info exists ::DFAULT_PRECISE] && $::DFAULT_PRECISE} { lappend DEFINES DFAULT_PRECISE=1 }
# AMOCAP: 2026-06-23 — expose the AMO RMW datapath (amo_rdata_latched/settled,
# compute_en/_dly, RMW result/wdata/addr/op/width) as dbg_amo_* output ports threaded
# lsu -> data_path -> rv64imac_top -> soc_top (mark_debug there). PROD14 Candidate #1
# ILA. Pure observation, no functional change. Gated; OFF for production. Set via
# ::AMOCAP (see src/out_login_prod15/ila_amocap/wrap.tcl).
if {[info exists ::AMOCAP] && $::AMOCAP} { lappend DEFINES AMOCAP=1 }
# RFLPROBE: 2026-06-18 — expose the L2 outport REFILL/READ path (l2_cache_outport
# read FSM + the L2<->MIG AR/R handshake) as dbg_rf_* output ports threaded
# data_path -> rv64imac_top -> soc_top (bound via .*), so an ILA can see the stuck
# refill AR address, whether AR was accepted, whether any R beats returned, and
# which read-FSM state is wedged at the create_linear silicon hang. Pure
# observation (combinational taps of existing FSM regs/AXI wires; no BRAM, no
# functional change). Gated; OFF for production. Set via ::RFLPROBE
# (see src/out_refill/wrap.tcl).
if {[info exists ::RFLPROBE] && $::RFLPROBE} { lappend DEFINES RFLPROBE=1 }
# REFILL_DATA_PROBE: 2026-07-22 — the UPSTREAM-VISIBLE refill-DATA taps that the
# prior hiwordmig build was missing (its bare mig_rvalid + wildcard
# *axi_intercon*/ram_rdata taps opt-folded -> "no net ... skipped" in impl.log, so
# neither Stage-1 nor Stage-2 data was ever captured). Adds explicit
# keep/dont_touch/mark_debug wires that survive opt with stable names:
#   axi_intercon.sv  dbg_rd_mig_*  (Stage 1, mig_clk, PRE-CDC MIG R beat + rvalid)
#   axi_intercon.sv  dbg_rd_cdc_*  (Stage 2, core_clk, axi_cdc DST beat + rvalid + hidrop)
#   l2_cache_outport.sv dbg_rfd_*  (Stage 2.5, core_clk, refill beat written into the line
#                                   + beat index + hidrop trigger; SAME core_clk domain as
#                                   dbg_w_ld_cache/dbg_w_wb_data -> one ILA core, one trigger)
# Pure observation (RHS reads only) -> byte-identical when OFF. Set via ::REFILL_DATA_PROBE.
if {[info exists ::REFILL_DATA_PROBE] && $::REFILL_DATA_PROBE} { lappend DEFINES REFILL_DATA_PROBE=1 }
# CDCPROBE: 2026-07-19 — instantiate the OBSERVATION-ONLY gray-pointer metastability
# / beat-tear detector inside the R-channel axi_cdc FIFO (cdc_fifo_gray_dst, gated by
# CDCP_DEBUG=1 which axi_cdc.sv passes ONLY to i_cdc_fifo_gray_r). Exposes internal
# mark_debug nets gen_cdcprobe/cdcp_* (synced write-ptr gray, its glitch flag, the
# beat about to be captured, held-beat-mutation flag) for the CDC read-tear ILA
# (insert_ila_cdcprobe.tcl / ILA_TARGET=cdcprobe). Taps existing nets + drives only
# ILA probes -> cannot alter functional behavior; macro-off byte-identical. Gated;
# OFF for production. Set via ::CDCPROBE (see wrap_cdcprobe_ila_20260719.tcl).
if {[info exists ::CDCPROBE] && $::CDCPROBE} { lappend DEFINES CDCPROBE=1 }
# CDC_VALDROP_PROBE: 2026-07-22 — the RIGOROUS same-beat upper-word VALUE-MISMATCH
# detector inside the R-channel axi_cdc FIFO (cdc_fifo_gray, gated by CDCP_DEBUG=1 which
# axi_cdc.sv passes ONLY to i_cdc_fifo_gray_r). Source-tags the upper 32 bits of each R
# beat per FIFO slot at the mig-side WRITE (async_srchi), then at the destination pop
# compares that STABLE source value against the actually-committed upper word:
# dbg_cdc_valdrop = beat_pop & (cdc_src_hi != cdc_dst_hi). Catches BOTH drop-to-zero AND
# corrupt-to-garbage (the observed silicon signature: epc/ra upper words = garbage, not
# 0). CANNOT false-fire on benign data (which crosses with src_hi==dst_hi for ANY value,
# including a legit 0). axi_cdc.sv computes HIWORD_LSB = offset of data[63:32] within
# r_chan_t. Pure observation (mark_debug regs, no functional fan-out) -> byte-identical
# when OFF. Set via ::CDC_VALDROP_PROBE. Combine with ::CDC_RDATA_SYNC_FIX 0 (baseline)
# to test whether the ORIGINAL (2-stage) design corrupts the upper word.
if {[info exists ::CDC_VALDROP_PROBE] && $::CDC_VALDROP_PROBE} { lappend DEFINES CDC_VALDROP_PROBE=1 }
# CDC_RDATA_SYNC_FIX: 2026-07-22 — THE axi_cdc R-data hiword-drop fix. Silicon ILA
# (REFILL_DATA_PROBE) measured 64-bit read beats losing their upper 32 bits AT the
# axi_cdc DST output (dbg_rd_cdc_hidrop fired) while the MIG source was clean, with
# the CDCPROBE cdcp_gray_glitch detector firing on multi-bit synced write-pointer
# jumps. Fix deepens ONLY the mig->core R-channel FIFO's destination write-pointer
# synchronizer 2->3 stages (axi_cdc.sv RDataWptrSync -> cdc_fifo_gray[_dst]
# WPTR_SYNC_STAGES): lowers the gray-pointer metastability probability AND gives the
# wide async_data bus one extra ~98 ns core-clk period to settle before the spill
# register samples it. Pure latency/pessimism increase on ONE FIFO — cannot corrupt
# ordering / over-underflow; other channels untouched; the run_impl_y2.tcl CDC
# max_delay/false_path targets (gen_sync*/i_sync/reg_q_reg[0], the async endpoint at
# any depth) and REFILL_DATA_PROBE / CDCP_DEBUG taps are unchanged. FUNCTIONAL — ON by
# default for production; set ::CDC_RDATA_SYNC_FIX 0 to A/B against the old 2-stage RTL.
if {![info exists ::CDC_RDATA_SYNC_FIX] || $::CDC_RDATA_SYNC_FIX} { lappend DEFINES CDC_RDATA_SYNC_FIX=1 }
# CDC_RDATA_COTIMED: 2026-07-22 — the STRONGER, correct-by-construction R-data settle
# fix (supersedes/composes over CDC_RDATA_SYNC_FIX). Applied to the mig->core R-data
# axi_cdc FIFO (i_cdc_fifo_gray_r) ONLY. Two co-timing guarantees:
#   (SOURCE) cdc_fifo_gray_src exports a write pointer that lags the true wptr_q by one
#            mig cycle -> the destination observes "slot written" a full mig cycle after
#            the 64-bit data_q flop (upper 32b in far tiles) was clocked -> provably
#            settled+held before the pointer is even exposed to the CDC.
#   (DEST)   cdc_fifo_gray_dst inserts an EXTRA registered settle stage (lossless
#            spill_register) that samples the wide async_data[rptr] bus into a real
#            core-clk flop for one more cycle before the output spill register, plus the
#            write-pointer synchronizer is deepened to DEEPSYNC_STAGES (default 4).
# Pure +1/+1-cycle latency on ONE FIFO (depth-16 gray FIFO has slack); ordering /
# overflow cannot change; other channels + define-off are byte-identical. Set via
# ::CDC_RDATA_COTIMED. Sweep the destination sync depth via ::DEEPSYNC_STAGES (4/5/...).
if {[info exists ::CDC_RDATA_COTIMED] && $::CDC_RDATA_COTIMED} {
    lappend DEFINES CDC_RDATA_COTIMED=1
    if {[info exists ::DEEPSYNC_STAGES] && $::DEEPSYNC_STAGES ne ""} {
        lappend DEFINES DEEPSYNC_STAGES=$::DEEPSYNC_STAGES
    }
}
# COREPROBE: 2026-06-18 — expose the CORE pipeline / fetch / trap state (current_pc_if,
# inst_valid_if2/id/exe/mem/wb, rob_stall/lsu_stall/atomic_unit_stall/flush_div, commit
# exception/mret/sret/exception_inflight, rob_head/next_rob_id/rob_n) as dbg_c_* output
# ports threaded data_path -> rv64imac_top -> soc_top (bound via .*), so an ILA can read
# off WHERE the core PC is wedged and WHY at the create_linear silicon hang (the L2 D-
# outport is IDLE — core wedge, no data-mem transaction). Pure observation (combinational
# taps of existing pipeline regs; no BRAM, no functional change). Gated; OFF for
# production. Set via ::COREPROBE (see src/out_core/wrap.tcl).
if {[info exists ::COREPROBE] && $::COREPROBE} { lappend DEFINES COREPROBE=1 }
# L2LKDBG: 2026-06-21 — expose the L2 STATE_LOOKUP accept/escape root-cause taps
# (inport_accept_o, inport_rd_i/|inport_wr_i, inport_rd_m_q/|inport_wr_m_q,
# tag_hit_any_m_w, lookup_escape_w + counter-armed, b2b/settle1/settle2 hazards) as a
# packed dbg_lk[10:0] output threaded l2_cache_core_vipt -> l2_cache -> data_path ->
# rv64imac_top -> soc_top (bound via .*), for the SECOND silicon freeze ILA. The first
# freeze ILA proved state_q stuck at LOOKUP / ack=0 / read_active=0 forever but LACKED
# the accept + M-stage + escape-arm signals, so it could not say WHY accept is pinned 0
# or WHY L2LOOKUP_ESCAPE never fired. Pure observation (combinational views of existing
# nets; no BRAM, no functional change). Gated; OFF for production. Set via ::L2LKDBG
# (see src/out_freeze2/wrap.tcl).
if {[info exists ::L2LKDBG] && $::L2LKDBG} { lappend DEFINES L2LKDBG=1 }
# UCPROBE: 2026-06-21 — expose the UNCACHED-MMIO (UC FSM) AXI-handshake + stall/control
# + addr/data observation taps (uc_state_q, uncached_axi_ar/r/aw/b handshake, uc_ack_q,
# uncached_stall, mem-stage stall/control core_mem_read/mem_write_mem/sel_hptw/DTLBMissM/
# atomic_unit_stall/lsu_stall/icache_stall/commit_reg/mem_wb_reg_en, current_pc_mem[6:0],
# mem_addr_mem[15:0], uc_rdata_q[15:0], dcache_ack_o) as dbg_uc_* output ports threaded
# data_path -> rv64imac_top -> soc_top (bound via .*), for the SILICON PLIC-read-freeze
# ILA SET (insert_ila_plic{1,2,3}.tcl). Answers: was the uncached read AR ISSUED+ACCEPTED
# but R NEVER RETURNED (slave/path drop), or did R RETURN but the UC FSM fail to capture
# it (FSM bug)? Pure observation (combinational/registered views of existing nets; no
# BRAM, no functional change). Gated; OFF for production. Set via ::UCPROBE (see
# src/out_plic{1,2,3}/wrap.tcl).
if {[info exists ::UCPROBE] && $::UCPROBE} { lappend DEFINES UCPROBE=1 }
# UCPDBG: 2026-06-21 — expose the UC READ fire-gate INPUTS + AXI handshake as ONE packed
# 16-bit bus dbg_ucp[15:0] = {araddr[7], hptw_stall, uc_ack_q, rready, rvalid, arready,
# arvalid, core_mem_read, uc_done_q, is_dcacheable, DTLBMissM, sel_hptw, uncached_rd_req,
# uc_state_q[2:0]} (GATE INPUTS FIRST), threaded data_path -> rv64imac_top -> soc_top (bound
# via .*) and mark_debug'd as a SINGLE bus at soc_top. The PROVEN packed-bus pattern (freeze2
# dbg_lk[10:0]) that survives synth — unlike the loose UCPROBE per-net taps which opt folded
# away (all 8 plic1 probes skipped). Answers the silicon first-S-mode-PLIC-read freeze:
# HPTW page-walk livelock (sel_hptw/hptw_stall stuck) vs UC gate-blocked (uncached_rd_req
# never fires) vs AXI handshake stuck (arvalid/rvalid). Pure observation; macro-off
# byte-identical. Gated; OFF for production. Set via ::UCPDBG (see src/out_ucp2/wrap.tcl).
if {[info exists ::UCPDBG] && $::UCPDBG} { lappend DEFINES UCPDBG=1 }
# HIWORDPROBE: 2026-06-19 — expose the high-word-drop observation taps (regfile
# writeback value+rd+pc, EXE/ALU result+is_word, load-return cache+rob data+funct3,
# store data) plus HARDWARE-computed per-tap drop bits (high32==0 && low32[31]==1)
# as dbg_w_* output ports threaded data_path -> rv64imac_top -> soc_top (bound via
# .*), so an ILA can trigger on the sign-ext-drop event during Linux boot. Pure
# observation (combinational taps of existing pipeline regs + small compare logic;
# no BRAM, no functional change). Gated; OFF for production. Set via ::HIWORDPROBE
# (see src/out_hiword/wrap.tcl). See HIWORD_ILA_2026_06_19.md.
if {[info exists ::HIWORDPROBE] && $::HIWORDPROBE} { lappend DEFINES HIWORDPROBE=1 }
# LDORPHAN_ROBID_SCOPE: 2026-08-04 HANG FIX -- scope lsu.sv `load_orphaned_q` to the orphaned
# transaction by rob_id and self-clear it once a DIFFERENT load is in flight. Without this the
# flag latches forever when a flush cancels the outstanding request (no ack ever arrives), and
# every subsequent cache-load completion is suppressed -> core silently stops retiring.
if {[info exists ::LDORPHAN_ROBID_SCOPE] && $::LDORPHAN_ROBID_SCOPE} { lappend DEFINES LDORPHAN_ROBID_SCOPE=1 }
# LDORPHAN_ASSERT: sim-only witness -- prints how many cycles `load_orphaned_q` stays high.
if {[info exists ::LDORPHAN_ASSERT] && $::LDORPHAN_ASSERT} { lappend DEFINES LDORPHAN_ASSERT=1 }
# STFWD_BSEL_NONZERO: 2026-08-04 hardening -- a ZERO head_ld_bsel makes the store-forward compare
# trivially true, which pins st_fwd_hit, blocks store issue, stalls the comm_q drain and freezes
# ALL commits via lsu_rob_stall. Require a non-zero byte-select.
if {[info exists ::STFWD_BSEL_NONZERO] && $::STFWD_BSEL_NONZERO} { lappend DEFINES STFWD_BSEL_NONZERO=1 }
# COMMQ_ASSERT: sim-only witnesses for st_fwd_hit stuck-high / zero-bsel forwarding.
if {[info exists ::COMMQ_ASSERT] && $::COMMQ_ASSERT} { lappend DEFINES COMMQ_ASSERT=1 }
# CT_LDPATH: keep ONLY G-commit + C/E (load-completion) sources, so absence of a C/E record at the
# freeze is EVIDENCE rather than a drop artifact.
if {[info exists ::CT_LDPATH] && $::CT_LDPATH} { lappend DEFINES CT_LDPATH=1 }
# ROBHEAD_WDOG: make the silent ROB-head freeze OBSERVABLE (sticky flag + stuck PC).
if {[info exists ::ROBHEAD_WDOG] && $::ROBHEAD_WDOG} { lappend DEFINES ROBHEAD_WDOG=1 }
# ROB_GEN_TAG: the generation/EPOCH gate rob.sv:219 promised but that was never implemented.
# Distinguishes a STALE completion (flushed load, slot since reallocated) from a LEGITIMATE one,
# so stale is rejected AND legitimate is ALWAYS accepted -- closing BOTH the corruption and the
# silent-hang failure modes.
# ROB64: 6-bit rob_id (ROB_DEPTH=64) -- ids recycle every 64 instead of 32
# STDBG: the SINGLE store/ROB debug-counter flag. Replaces STQ_ACCT, STQ_ORPHDBG,
# STALEDBG and ROBSTALL_WHY, which were independently settable and therefore nestable --
# four ifdef-nesting faults came from exactly that, the last of which silently dropped the
# STQ_ROBUST liveness interface and lost every store. One flag cannot be half-on.
if {[info exists ::STDBG] && $::STDBG} { lappend DEFINES STDBG=1 }
# L2DBG: cache fill-path counters (CSR 0xdcc-0xdce). Measured 2026-09-21: the store unit is
# innocent for the Linux copy_to_user corruption (orphans=0, all gates 0), so count the L2
# refill path instead -- refills started / beats acked / RAM writes / short refills.
# IMPLIES STDBG: the csr_file ports sit inside the STDBG block, so L2DBG without STDBG would
# leave data_path driving connections to ports that do not exist.
if {[info exists ::L2DBG] && $::L2DBG} {
    lappend DEFINES L2DBG=1
    if {[lsearch -exact $DEFINES STDBG=1] < 0} { lappend DEFINES STDBG=1 }
}
# STQ_DUP_ADDR: comp_q duplicate CAM qualified with addr+bsel (recycled rob_id false-duplicate drop)
# STQ_BYPASS_ANY: bypass_direct without the comp_full term: a committing store not in comp_q is never dropped
if {[info exists ::ROB64] && $::ROB64} { lappend DEFINES ROB64=1 }
if {[info exists ::ROB_GEN_TAG] && $::ROB_GEN_TAG} { lappend DEFINES ROB_GEN_TAG=1 }
# LDROBID_TAP: carry the completion's rob_id + the ROB head in the E-source aux, to determine
# whether a CORRECT completion is being aimed at the WRONG ROB entry.
if {[info exists ::LDROBID_TAP] && $::LDROBID_TAP} { lappend DEFINES LDROBID_TAP=1 }
# ROBSTALL_CLASS: the ROB STALL CLASSIFIER (rob.sv). Makes the core NAME why its head stopped
# retiring instead of costing one 90-minute silicon cycle per hypothesis. Read at the wedge from
# a halted hart via custom read-only CSR 0x7C0 -- seconds, no image transfer, no ring parse.
# Proven RED-before-GREEN in Verilator: silent on a healthy core, reports code=2 on an injected
# store orphan. Entirely self-contained in rob.sv (no cross-module plumbing that can silently
# fail to connect -- the failure mode of the LDROBID_TAP / ms_aux taps).
# NOTE: ROBSTALL_LIMIT is a fixed localparam in rob.sv (the ROBSTALL_FAST / ROBSTALL_INJECT_*
# sim-only overrides were removed 2026-09-23 -- nothing set them). Never add sim knobs here.
if {[info exists ::ROBSTALL_CLASS] && $::ROBSTALL_CLASS} { lappend DEFINES ROBSTALL_CLASS=1 }
# ROBSTALL_WHY: companion table in store_unit.sv, direct-mapped by rob_id, recording WHICH
# `do_enq` gate refused each store. Read at CSR 0x7C1. Turns "code 2 = store orphan" into
# "orphaned because gate G", i.e. straight to the fix.
# STQ_ORPHDBG (2026-09-17): ORPHAN-QUALIFIED gate attribution. STQ_DUP_ADDR did NOT fix the
# defect on silicon (290 -> 290), and CSR 0xdca (WHY) cannot identify the gate because it
# latches the last refusal of ANY kind (it reads 0x4 even in ZERO-orphan runs). These counters
# increment only on the orphan event (acct_gone && !acct_seen_q), using the existing per-rob_id
# blk_why_q table, plus a FALSE-DUPLICATE counter that tests the mechanism on the unfixed
# design. Requires ROBSTALL_WHY (for blk_why_q) and STQ_ACCT (for the orphan event).
# STQ_COMPVALID_FIX (2026-09-17): THE FIX. store_unit.sv drove
#   st_comp_has_entry_o = !comp_empty
# which says only "the queue is non-empty", carrying NO information about WHICH store. The
# "which store" job fell to st_rob_id_o, which uses {ROB_BITS{1'b1}} as a "non-matching"
# sentinel -- but with ROB64 unset that is 31, a VALID rob_id and a head value the ROB hits
# once every 32 commits. Head==31 + head store not in comp_q + queue non-empty => the ROB
# commits a store that never enqueued; it is then refused at MEM as a ghost (g6) and lost
# silently. Also builds the evidence counter on CSR 0xdf9.
if {[info exists ::STQ_COMPVALID_FIX] && $::STQ_COMPVALID_FIX} {
    lappend DEFINES STQ_COMPVALID_FIX=1
}
# ROB_STENQ (Option A, 2026-09-17): the DURABLE fix. Adds a 1-bit `st_enqueued` to each ROB
# entry, set when the LSU actually gives THAT store a comp_q slot, and uses it as the
# store-commit condition instead of (lsu_st_rob_id == head && lsu_st_comp_valid). That test
# identified a store by a 5-bit recycling rob_id plus a sentinel ({ROB_BITS{1'b1}} = 31) that
# is itself a valid id -- so the ROB could commit a store that never entered comp_q. A tag of
# any width eventually aliases; a per-entry bit cannot. Cost: 32 FFs, no comparators.
# ROB16 (2026-09-18): 16-entry ROB, 4-bit rob_id -> ids recycle every 16 instructions
# instead of 32. DIAGNOSTIC, not a fix: if the store loss is driven by a stale COPY of a
# rob_id outliving its entry, halving the recycle period should make it markedly worse.
# Unchanged error counts would mean recycling is not the driver. (ROB64 was tried and
# failed PLACEMENT: 69,245 LUTs vs 63,400 available; 16 shrinks the design instead.)
if {[info exists ::ROB16] && $::ROB16} {
    lappend DEFINES ROB16=1
}
# STVALDBG (2026-09-18): counts (a) st_valid_i && !do_enq, and (b) WHICH st_valid_i
# qualifier suppressed a store. st_valid_i has SEVEN qualifiers upstream of do_enq's seven
# gates; a store killed at stage 1 never reaches do_enq, so blk_why_q cannot see it and
# "g6 accounts for 100% of orphans" may be an artifact of probe placement. CSR 0xdf9-0xdfc.
# STQ8: store-queue depth 8 (independent of ROB depth). Tests whether the period-4 alignment
# nulls are set by STORE_QUEUE_DEPTH -- if so, depth 8 should change the spacing to 8.
# STALEDBG (2026-09-18): the counters that test the stale-comp_q-entry theory directly.
#  - stale entry cycles: an entry valid but OUTSIDE the live ROB window
#  - commit-CAM address mismatch: the ROB commits on an entry whose ADDRESS differs from the
#    store at MEM sharing its rob_id -> that entry provably is not that store's
#  - RAW rob_id match with/without the liveness term: `already_in_comp_q` (hence dup_all_q)
#    requires liveness, so a match against a stale entry has been invisible until now
#  - commit-CAM hit count (commit_slot_found) -- previously uncounted
# STALEDBG MUST imply STQ_ACCT: it reads acct_vd_q / acct_id_q / acct_gone / acct_seen_q,
# which only exist under STQ_ACCT. Without this the block compiles to undefined variables.
# STQ_ROBUST (2026-09-18): the ROB<->comp_q handshake redesign.
#  1. ROB-slot generation CAPTURED AT DISPATCH and carried id->exe->mem (lib.sv), so
#     (rob_id,gen) is a unique instance identity. STQ_GEN_TAG queries it at MEM instead,
#     which re-reads the thing it must detect a change in -- why that tag never worked.
#  2. EXACT liveness: st_in_rob becomes "does the slot still hold THIS instance?"
#  3. HONEST backpressure: st_ready_o releases MEM only on capture, legitimate discard, or
#     provable death. Previously it reported only comp_full -- 13 of 14 conditions dropped
#     the store while telling MEM "accepted".
#  4. complete_wb gains the {in-range, valid, !complete} guard the other sources all have.
if {[info exists ::STQ_ROBUST] && $::STQ_ROBUST} { lappend DEFINES STQ_ROBUST=1 }
# FAULTWITNESS: CSR 0x7C6 store-page-fault vs sfence counters (data_path.sv). Splits
# "kernel never flushes" from "flush happens but the retry still faults" in one silicon reading.

# PCWITNESS: the PC-TRIGGERED COMMIT WITNESS (rob.sv + csr_file.sv). This DM implements NO debug
# trigger module (no tselect/tdata1/mcontrol), so GDB `watch` cannot arm -- which is why a
# DETERMINISTIC-per-image corruption stayed uncatchable. This is the replacement watchpoint:
#   CSR 0x7C8 (RW)  write the PC to watch, over JTAG, BEFORE resume  -> no rebuild per target
#   CSR 0x7C9/A/B   result value of the 1st/2nd/3rd commit at that PC
#   CSR 0x7CC       {commits_total[63:32], hits[31:0]}  <- POSITIVE CONTROL: total==0 => VOID
# Verified to FIRE in sim before synthesis (commits_total=5288 hits=1) per the red-before-green rule.
# NEVER set PCWITNESS_SIMTRIG here -- that is the sim-only preset of the watched PC.

# STWATCH: store-address watchpoint (CSR 0x7D0-0x7D3). See wrap_stwatch_20260806.tcl.
# STWATCH_LAST (2026-08-06): ATTRIBUTION MODE -- latch the LAST matching store instead of the FIRST.
# Sticky-first is useless on a STACK SLOT, which is reused by many frames: measured 604 matches at
# one slot, the latched PC being an unrelated function that touched it earliest in the boot. Keeping
# the LAST match names the final writer before the core stopped retiring, which is the only way to
# ask "who put THIS value here". Requires STWATCH. 70/70 PASSED with it on.
# STWATCH_PCMODE (2026-08-06): ADDRESS-BY-PC mode. Arming 0x7D0 with a sign-extended kernel PC
# (bit63=1) matches on current_pc_mem and captures mem_addr_mem into 0x7D1 -- i.e. "what address did
# THIS instruction actually store to". Arming a physical address (bit63=0) keeps the original
# behaviour, so the mode bit is free and unambiguous. Requires STWATCH. 70/70 PASSED with it on.
# STWATCH_CADDR (2026-08-06): CSR 0x7C7 = the address of the LAST COMMITTED execution of the armed
# PC (promote-at-commit of the PCMODE staged address). Splits committed-wrong-address / committed-
# right-address-then-lost / never-presented in ONE boot. Requires STWATCH_PCMODE. 70/70 PASSED.
# FWD_GEN_FIX (2026-08-06): generation-compare on the ROB operand forward-read (rob.sv/rst.sv/
# data_path.sv). Fixes the silicon-proven stale-base-register store (0x7C7 caught an OLDER frame's
# s0-136 at the committed store, 4 reproductions). 70/70 PASSED with fix on. Requires ROB_GEN_TAG.
if {[info exists ::FWD_GEN_FIX] && $::FWD_GEN_FIX} { lappend DEFINES FWD_GEN_FIX=1 }
# FWDSEL_WITNESS (2026-08-06): CSR 0x7CF = {forward_rd1_id, rst_rs1_valid, value[55:0]} staged
# when the armed PC (0x7D0) is in ID, promoted at its commit. Names the path serving the operand.
# EXEFWD_VALID_FIX (2026-08-06): stage-validity qualifiers on ALL 5 EXE/MEM forward match terms
# (forwarding_unit.sv:101-106). FWDSEL proved ID serves the correct base while committed MEM addr
# is stale -- the unqualified EXE bypass is the measured hole. 70/70 PASSED.
if {[info exists ::EXEFWD_VALID_FIX] && $::EXEFWD_VALID_FIX} { lappend DEFINES EXEFWD_VALID_FIX=1 }
# FWDSEL2_WITNESS (2026-08-06): EXE-side promote-at-commit witness, REPURPOSES CSR 0x7D6 =
# {fwd_rd1_exe, inst_valid_mem, inst_valid_wb, rd_mem, rd_wb, rdata1_frw_exe[49:0]}. 70/70 PASSED.
# STQTRACE (2026-08-06): alias-free store-queue lifecycle tracker for the armed PC. Repurposes
# 0x7D4=last enq addr, 0x7D5=last issued addr, 0x7D6={enq,mov,iss} counts. 70/70 PASSED.
# STQ_DUP_OVERWRITE (2026-08-06): THE FIX for the proven traversal mechanism (dup=82/82 on
# silicon): a duplicate-CAM hit OVERWRITES the surviving comp_q entry's payload with the latest
# traversal's EA/data instead of refusing. store_unit.sv main always_ff. 70/70 PASSED.
# STQ_GEN_TAG (2026-08-06): THE FIX for the complete measured mechanism (OW=0/dup=124: the ROB
# commits straight off a FLUSHED traversal's stale comp_q entry before the re-execution reaches
# MEM). Gen-tags comp_q entries; both the duplicate CAM and the commit CAM require gen equality,
# so a recycled-rob_id stale entry never matches: the ROB waits, the live re-execution enqueues
# fresh with the correct EA. rob.sv exports rob_head_gen_o. 70/70 PASSED.
# EAWITNESS (2026-08-07): names WHICH EA ingredient is stale at the armed store's MEM cycle.
# Repurposes 0x7D1=reg_rdata1_mem, 0x7D2=alu_result_mem, 0x7C7=imm_mem (promote-at-commit).
# EAW2 (2026-08-07): FRAME-INDEPENDENT store-vs-load EA comparison. Second PC armed via 0x7D7 (RW).
# 0x7D1 = store EA, 0x7D2 = load EA (each promote-at-commit), 0x7C7 = {store_hits, load_hits}.
if {[info exists ::EAW2] && $::EAW2} { lappend DEFINES EAW2=1 }
# BASECMP (2026-08-07): per-invocation base comparator (needs EAW2). PC_A=0x7D0 known-good store
# (+208), PC_B=0x7D7 failing store (+136). 0x7C7={pairs,mismatches}, 0x7D1/0x7D2 = first bad pair.
if {[info exists ::BASECMP] && $::BASECMP} { lappend DEFINES BASECMP=1 }
# BADCTX (2026-08-07): freeze the concurrent machine state on the SINGLE base mismatch
# (BASECMP measured 1 bad in 130 => dynamic trigger, not a static instruction property).
if {[info exists ::BADCTX] && $::BADCTX} { lappend DEFINES BADCTX=1 }
# MEMCTX (2026-08-07): capture at the TRUE corrupting instant — the failing store's MEM cycle where
# its computed base != the known-good store's base (already latched this invocation). Freezes the
# forwarding selects (forward_rd1_id/exe), rst_rs1_valid, pipeline enables and stall/wrap state.
# RST_FLUSH_INSERT_GUARD (2026-08-07): THE ROOT-CAUSE FIX. rst.sv's flush branch had no insert_exe
# guard (the commit branch above it does) and ranks the STALE rob_id under NBA; being last in the
# always_ff its `valid<=1` overrode a live insert's `valid<=0`, marking an IN-FLIGHT register as
# settled-in-RF so the next consumer read the PREVIOUS committed value (an outer frame's s0).
# Silicon-measured at the corrupting instant: rst_rs1_valid=1 with forward_rd1_id=000. 70/70 PASSED.
if {[info exists ::RST_FLUSH_INSERT_GUARD] && $::RST_FLUSH_INSERT_GUARD} { lappend DEFINES RST_FLUSH_INSERT_GUARD=1 }
# TRIPOINT (2026-08-07): the SAME base value sampled in ID / EXE / MEM, each in its own stage,
# promoted together at the mismatching commit. ID proven correct, MEM EA wrong ⇒ the first stage
# that deviates NAMES the corrupting latch. 0x7D1=ID, 0x7D2=EXE, 0x7C7[31:9]=MEM.
if {[info exists ::TRIPOINT] && $::TRIPOINT} { lappend DEFINES TRIPOINT=1 }
# TRIATTR (2026-08-07): rob_id-tags the three TRIPOINT samples + records the committing
# rob_head, and adds alu_result_mem (the REAL store address) beside reg_rdata1_mem (a
# carried-along field for a plain store). Publishes bcmp_a_q/bcmp_b_q so the MEM sample can
# be tied to the address that actually issued. Requires TRIPOINT + BASECMP + MEMCTX + EAW2.
if {[info exists ::TRIATTR] && $::TRIATTR} { lappend DEFINES TRIATTR=1 }
# MEMSLOT (cycle 28): rob_id-INDEXED capture. Fixes the instance-aliasing confound that
# invalidated cycles 26/27 (mem_rid=26 vs cmt_rid=31). Defect test is self-contained in ONE
# instruction: its own EA+136 vs its own EXE base.
if {[info exists ::MEMSLOT] && $::MEMSLOT} { lappend DEFINES MEMSLOT=1 }
# LDSLOT (cycle 29): the LOAD side, rob_id-indexed. Requires MEMSLOT. Arms the load PC on
# CSR 0x7C8. Separates the two hypotheses conflated all session: address corruption (a base is
# wrong) vs data loss (addresses equal but the write never reached memory).
if {[info exists ::LDSLOT] && $::LDSLOT} { lappend DEFINES LDSLOT=1 }
# LDDATA (cycle 30): THE DATA PATH. Cycle 29 proved the load's ADDRESS is correct yet it
# committed 0xFFFFFFFF where the store wrote 0. This subdivides: memory-system value vs
# committed value. Also adds the same-cycle array bypass that made cycle 29's ms_bad a phantom.
if {[info exists ::LDDATA] && $::LDDATA} { lappend DEFINES LDDATA=1 }
# FWDWITNESS (staged for cycle 31): exposes lsu.st_fwd_hit so the core can tell whether a load
# was fed by store-to-load FORWARDING or by a cache-line read. Inert unless enabled.
# LSUACC (staged for cycle 31): exports the ROB's ACCEPT decision for the load-completion port so
# a witness can mirror the guard instead of recording completions the ROB rejected.
if {[info exists ::LSUACC] && $::LSUACC} { lappend DEFINES LSUACC=1 }
# FWDCAP (cycle 31): captures WHICH SOURCE fed the failing load (store-forward vs cache) plus
# both byte-selects. Requires FWDWITNESS + LDDATA.
if {[info exists ::FWDCAP] && $::FWDCAP} { lappend DEFINES FWDCAP=1 }
# STMATCH (cycle 33): ADDRESS-KEYED store lookup — ties the store to the SAME invocation as the
# failing load, which neither rob_id-keying nor a run-specific physical address can do.
if {[info exists ::STMATCH] && $::STMATCH} { lappend DEFINES STMATCH=1 }
# TRIADDR (cycle 35): three addresses from ONE call (load / failing store / control store).
# Two agree, the odd one out names the corrupted side — store-misdirected vs load-misdirected.
if {[info exists ::TRIADDR] && $::TRIADDR} { lappend DEFINES TRIADDR=1 }
# RS1SRC (cycle 36): rs1 SOURCE+VALUE at ID for the failing store AND the control store
# (8 bytes apart, same s0, one right one wrong) — names where the wrong base comes from.
if {[info exists ::RS1SRC] && $::RS1SRC} { lappend DEFINES RS1SRC=1 }
# BAKED_TRIGGERS (2026-08-08): preset the three watched PCs at RESET (load 0x...bd50,
# store 0x...bcbc, control 0x...bcb4) so arming needs NO JTAG CSR write. Added because the
# trimmed build stopped accepting CSR writes (A/B-proven) and binary-searching 24 dropped
# defines would cost several 45-min builds. SILICON-SAFE: it only changes reset values of
# debug-instrument CSRs, and they remain JTAG-writable if the write path works.
if {[info exists ::BAKED_TRIGGERS] && $::BAKED_TRIGGERS} { lappend DEFINES BAKED_TRIGGERS=1 }
# EXECAP (cycle 37): the failing store's OWN EXE base vs its OWN issued address, rob_id-indexed
# WITH a same-cycle bypass. Closes the ID->memory-port window after cycle 36 proved ID is correct.
if {[info exists ::EXECAP] && $::EXECAP} { lappend DEFINES EXECAP=1 }
# IDXFER (cycle 38): the id_exe TRANSFER control state at the store's own ID cycle, plus what
# actually reached EXE. Cycle 37 proved the value is right at ID and wrong at EXE; since `clear`
# zeroes the register (lib.sv:229), a stale neighbouring-frame s0 at EXE means the register HELD.
if {[info exists ::IDXFER] && $::IDXFER} { lappend DEFINES IDXFER=1 }

# IDSTAB (cycle 39): FIRST vs LAST ID-stage operand for the same instance, plus how many cycles
# it sat at ID. Answers whether the operand MOVED under a stall (mux re-select against a retiring
# producer) rather than being lost in the id_exe transfer. Readout shares 0x7C7 and takes
# priority over IDXFER in the readout mux.
if {[info exists ::IDSTAB] && $::IDSTAB} { lappend DEFINES IDSTAB=1 }

# AGUCAP (cycle 40): base at EXE + the ALU-computed address + the address at the memory port, all
# for the SAME rob_id in ONE boot. Closes EXE->AGU->exe_mem->port, the only span left after c38
# (ID==EXE in-boot) and c35 (memory-port base +0x290 in-boot). Takes readout priority over IDSTAB.
if {[info exists ::AGUCAP] && $::AGUCAP} { lappend DEFINES AGUCAP=1 }

# STPRES (cycle 42): a store presents at MEM ~3x (390 occurrences vs 130 commits). Capture the
# FIRST and LAST valid presentation per rob_id plus the store data and a presentation COUNT that
# doubles as the mandatory positive control (npres==0 => VOID, never "clean").
if {[info exists ::STPRES] && $::STPRES} { lappend DEFINES STPRES=1 }

# STQOUT (cycle 43): exports the COMMITTED-QUEUE view from lsu.sv (has_entry/bsel/addr/data) —
# pure observability, no functional change — so data_path can answer "did this rob_id leave the
# queue, and with what BYTE SELECT?". Justified by cycle 42 (address correct 3/3 presentations,
# data 0, load still read -1 => the write is lost AFTER the port).

# BASECMP2 (cycle 44): the failing STORE's base vs the faulting LOAD's base, SAME boot, SAME loop
# iteration (paired by in-order commit). Adjudicates c33/c35 vs c40/c42, which disagree and were
# each measured in a DIFFERENT boot of a non-deterministic fault.
if {[info exists ::BASECMP2] && $::BASECMP2} { lappend DEFINES BASECMP2=1 }

# L1WCAP (cycle 45): the FIRST L1 D-cache data-RAM write after the armed store presents at MEM.
# black-box claim about that cache is STALE for this path.
if {[info exists ::L1WCAP] && $::L1WCAP} { lappend DEFINES L1WCAP=1 }

# WAYCMP (cycle 46): STORE-write way vs LOAD-read way for the same set, instance-bound. Tests the
# documented false-alias hazard (a wrong-way write installs an alias; a later read hits the stale
# way), which every existing tap was too coarse to see -- they are ANY-WAY. Needs no new ports:
if {[info exists ::WAYCMP] && $::WAYCMP} { lappend DEFINES WAYCMP=1 }
# CT_TRIG_NONCANON: freeze the commit-trace ring on a fault with a NON-CANONICAL address, so the
# ring holds the PRE-trigger run-up containing the corrupting instruction. A free-running ring
# holds only the last ~1M commits (irrelevant history); a PC trigger cannot work because the
# corruption strikes a different location every boot. Trigger on the violated INVARIANT instead.
if {[info exists ::CT_TRIG_NONCANON] && $::CT_TRIG_NONCANON} { lappend DEFINES CT_TRIG_NONCANON=1 }
# CT_STPATH (cycle 47): keep ONLY G + the STORE path (W1 store->cache, W2 writeback, W3 AXI beat),
# muting the load/ALU sources. The default set drops ~82% of events, which makes ABSENCE of a
# record meaningless -- and absence at a stage is exactly the evidence this cycle needs.
if {[info exists ::CT_STPATH] && $::CT_STPATH} { lappend DEFINES CT_STPATH=1 }
# CT_FREEZE_ON_WEDGE (cycle 48): the writer's post-trigger countdown is in ACCEPTED RECORDS, so a
# failure that WEDGES the core never freezes the ring (commits stop -> fifo_push stops). Adds a
# cycle-based fallback. This is why FR5 and cycle 47 both gave a full ring with CTW_FROZEN=0.
if {[info exists ::CT_FREEZE_ON_WEDGE] && $::CT_FREEZE_ON_WEDGE} { lappend DEFINES CT_FREEZE_ON_WEDGE=1 }
# UC_WDOG: per-wait-state give-up timeout on the uncached/MMIO FSM (data_path.sv). Its wait
# states exited ONLY on their AXI handshake -- one lost beat wedged the core silently forever.
# PROVEN by a RED gate: plan_e/ucdrop_gate.S + UCDROP_INJECT hangs to the sim cap without it
# (classifier code=5 rd=1 uc_state=2, the exact silicon signature) and completes at 1ms with it.
# Mirrors the cached path's give-up-fault; trips at 2^12 cycles.
if {[info exists ::UC_WDOG] && $::UC_WDOG} { lappend DEFINES UC_WDOG=1 }
# CT_CLEAN_PROBE: 2026-07-19 — clean single-copy dont_touch commit-trace registers
# (dbg_ct_pc/data/ldcache/rd/valid...) inside the HIWORDPROBE block, so the ILA gets a
# coherent 64-bit PC probe for a die()/panic() PC-value trigger (the raw dbg_w_wb_pc is
# shattered into 39 name-colliding fragments by flatten+opt). Requires HIWORDPROBE=1
# (it reads the dbg_w_* wires). mark_debug is in RTL (no XDC). Gated; OFF for production.
if {[info exists ::CT_CLEAN_PROBE] && $::CT_CLEAN_PROBE} { lappend DEFINES CT_CLEAN_PROBE=1 }
# CT_TRACE_WRITER: 2026-07-19 — DRAM commit-trace flight recorder (streams the
# dbg_ct_* clean commit taps, uncached/L2-bypass, to the reserved ring
# 0x84000000..0x86000000). Requires CT_CLEAN_PROBE (for the taps).
# CT_TRACE_WRITER_XBAR adds the 4th axi_intercon master (NoMasters 3->4) that
# carries the ring writes; without it the writer's master is null-sunk (sims
# standalone). DEBUG-ONLY, OFF for production (TEMPORARY_FPGA_CHANGES.md row 13).
if {[info exists ::CT_TRACE_WRITER] && $::CT_TRACE_WRITER} { lappend DEFINES CT_TRACE_WRITER=1 }
if {[info exists ::CT_TRACE_WRITER_XBAR] && $::CT_TRACE_WRITER_XBAR} { lappend DEFINES CT_TRACE_WRITER_XBAR=1 }
# CT_MULTISRC: 2026-08-01 — multi-stage flight recorder. Adds a src-id round-robin
# arbiter to commit_trace_writer + boundary taps (B bridge-out, C cache-out, E ROB,
# D I-fetch, F forwarding) surfaced data_path->rv64imac_top->soc_top. Captures the
# COMPLETE bridge->cache->core path so the host can find the first stage where the
# value diverges. Requires CT_TRACE_WRITER(_XBAR)+CT_CLEAN_PROBE. Verilator 70/70 +
# VM verified. DEBUG-ONLY, OFF for production (TEMPORARY_FPGA_CHANGES.md).
if {[info exists ::CT_MULTISRC] && $::CT_MULTISRC} { lappend DEFINES CT_MULTISRC=1 }
# (moved 2026-09-07 16:50: these hooks MUST precede the DEFINES consumption at set_property/synth_design)
# DBG_CSR_READ (2026-09-07): drive the DM abstract CSR read for the instrument range (was undriven).
if {[info exists ::DBG_CSR_READ] && $::DBG_CSR_READ} { lappend DEFINES DBG_CSR_READ=1 }

# CT_TRIG_PCMATCH (2026-09-07): freeze-arm the commit-trace ring when the baked PC ::CT_TRIG_PC_VAL commits (needs CT_TRIG_NONCANON for the trig_ext wiring).
if {[info exists ::CT_TRIG_PCMATCH] && $::CT_TRIG_PCMATCH} { lappend DEFINES CT_TRIG_PCMATCH=1; lappend DEFINES CT_TRIG_PC_VAL=64'h$::CT_TRIG_PC_VAL }
# fix12 (2026-09-07): MISS-event recorder source (src_id 8) + the dense G/W1/W1b/MISS source set.
if {[info exists ::CT_MISSSRC] && $::CT_MISSSRC} { lappend DEFINES CT_MISSSRC=1 }
if {[info exists ::CT_MISSPATH] && $::CT_MISSPATH} { lappend DEFINES CT_MISSPATH=1 }
# fix13 candidates (2026-09-07): I-TLB miss settle filter (fix13a) and the IADU loop cut (fix13b).
if {[info exists ::ITLB_MISS_SETTLE] && $::ITLB_MISS_SETTLE} { lappend DEFINES ITLB_MISS_SETTLE=1 }
if {[info exists ::IADU_NOC_FORCE0] && $::IADU_NOC_FORCE0} { lappend DEFINES IADU_NOC_FORCE0=1 }
# fix15 (2026-09-08): PC-ranged G commits + store-path-only source set (dense ring => absence is evidence).
if {[info exists ::CT_PCRANGE] && $::CT_PCRANGE} { lappend DEFINES CT_PCRANGE=1; lappend DEFINES CT_PC_LO1=64'h$::CT_PC_LO1; lappend DEFINES CT_PC_HI1=64'h$::CT_PC_HI1 }
if {[info exists ::CT_STPATH2] && $::CT_STPATH2} { lappend DEFINES CT_STPATH2=1 }
if {[info exists ::CT_EDGE_W1] && $::CT_EDGE_W1} { lappend DEFINES CT_EDGE_W1=1 }
if {[info exists ::CT_W1RANGE] && $::CT_W1RANGE} { lappend DEFINES CT_W1RANGE=1; lappend DEFINES CT_W1_LO=32'h$::CT_W1_LO; lappend DEFINES CT_W1_HI=32'h$::CT_W1_HI }
if {[info exists ::CT_W1PCWIN] && $::CT_W1PCWIN} { lappend DEFINES CT_W1PCWIN=1; lappend DEFINES CT_W1PC_LO=64'h$::CT_W1PC_LO; lappend DEFINES CT_W1PC_HI=64'h$::CT_W1PC_HI }
# DIAG_HIWORD: 2026-06-19 — RIGOROUS source-side high-word-drop probes (dbg_d_*).
# Distinct from HIWORDPROBE: a DIAG drop flag fires ONLY when the op MUST produce
# an all-ones high word (signed lw/lh/lb or a *w ALU op whose source sign bit is 1)
# AND the captured high word is NOT all-ones -> UNAMBIGUOUS proof of a drop at that
# exact site (Site A=aligner, Site C=ALU *w, Site B=store heuristic). Always 0 in
# zero-delay sim; fires only on the silicon drop. Probe bundles registered one cycle
# (static flop for the ILA). Threaded data_path -> rv64imac_top -> soc_top via .*.
# Pure observation; no functional change. Gated; OFF for production. Set via
# ::DIAG_HIWORD (see src/out_diag/wrap.tcl). See DIAG_HIWORD_ILA_2026_06_19.md.
if {[info exists ::DIAG_HIWORD] && $::DIAG_HIWORD} { lappend DEFINES DIAG_HIWORD=1 }
# DIAG_MEM: 2026-06-19 — L2 data-RAM STORAGE + READ-OUT observation probes (dbg_m_*)
# for localising the silicon high-word drop INSIDE the L2 memory (M storage vs R
# read-out/tile-skew vs W write). Registered taps shadow the read mux (data_r), the
# registered return (inport_data_rd_o), the write port (data, addr, byte-en), the read
# index + read-row-transition flag, and the corruption signature dbg_m_rd_drop.
# Threaded l2_cache_core_vipt -> l2_cache -> data_path -> rv64imac_top -> soc_top via .*.
# Pure observation; no functional change; macro-off byte-identical. Gated; OFF for
# production. Set via ::DIAG_MEM (see src/out_diagmem/wrap.tcl). See DIAGMEM_ILA_2026_06_19.md.
if {[info exists ::DIAG_MEM] && $::DIAG_MEM} { lappend DEFINES DIAG_MEM=1 }
# DIAG_CONSUME: 2026-06-19 — CYCLE-ALIGNED 4-stage consume-path high-word-drop localiser
# (dbg_c_*). data_r (L2 way+word mux) is brought up from l2_cache_core_vipt; data_path.sv
# aligns all 4 stages (data_r/inport_data_rd_o/lsu_rob_data_o/rob.rd_data) to one ILA
# sample and computes per-boundary transition-drop flags (dbg_c_drop_ldret/lsu/rob,
# dbg_c_any_drop). Threaded l2_cache_core_vipt -> l2_cache -> data_path -> rv64imac_top ->
# soc_top via .*. Pure observation; macro-off byte-identical. Gated; OFF for production.
# Set via ::DIAG_CONSUME (see src/out_consume/wrap.tcl). See DIAG_CONSUME_ILA_2026_06_19.md.
if {[info exists ::DIAG_CONSUME] && $::DIAG_CONSUME} { lappend DEFINES DIAG_CONSUME=1 }
# ICACHE_NOHIT: force the icache to always miss (every fetch refills from DRAM).
# bug#4 bring-up test/workaround. DECOUPLED from CAP_BUILD 2026-06-12: it makes
# the core wedge on back-to-back fetches before reaching the store, so the store
# shadow-capture can't see the store. Now gated on ::NOHIT only.
if {[info exists ::NOHIT] && $::NOHIT} { lappend DEFINES ICACHE_NOHIT=1 }
# ADP_MIG_DATA_REG (2026-07-25, candidate #2): register MIG read+write data at
# the MIG<->CDC boundary in axi_mig_id_adapter.sv via a spill_register. Macro-off
# path is byte-identical to the proven baseline. See CAND2_MIG_DATAREG_2026_07_25.md.
if {[info exists ::ADP_MIG_DATA_REG] && $::ADP_MIG_DATA_REG} { lappend DEFINES ADP_MIG_DATA_REG=1 }
# CDC_RDATA_DSTREG (2026-07-26, candidate #5): register the mig->core R-data at the
# axi_cdc CDC boundary (extra lossless spill_register settle stage in
# cdc_fifo_gray_dst + 3-stage write-ptr sync), R FIFO only. Macro-off path is
# byte-identical to the proven baseline. See CAND5_CDC_DSTREG_2026_07_26.md.
if {[info exists ::CDC_RDATA_DSTREG] && $::CDC_RDATA_DSTREG} { lappend DEFINES CDC_RDATA_DSTREG=1 }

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
read_verilog -sv $SOC_DIR/core/perf/c2_perf_events.sv
read_verilog -sv $SOC_DIR/core/csr_file.sv
read_verilog -sv $SOC_DIR/core/imm_gen.sv
read_verilog -sv $SOC_DIR/core/decode_control.sv
read_verilog -sv $SOC_DIR/core/reg_file.sv
read_verilog -sv $SOC_DIR/core/forwarding_unit.sv
read_verilog -sv $SOC_DIR/core/hazard_controller.sv
read_verilog -sv $SOC_DIR/core/pipeline_controller.sv
read_verilog -sv $SOC_DIR/core/decompressor.sv
read_verilog -sv $SOC_DIR/core/iadu.sv
## Front end (perf/fetch-pipeline 21397c3, merged 2026-10-13): ifu_v2b, decoupled + pipelined I$ lookup.
read_verilog -sv $SOC_DIR/core/ifu/ifu_v2b.sv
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
read_verilog -sv $SOC_DIR/core/lsu/lsu_ql.sv
read_verilog -sv $SOC_DIR/core/lsu/lsulq.sv
read_verilog -sv $SOC_DIR/core/lsu/lsudq.sv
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
read_verilog -sv $SOC_DIR/core/boot_rom_axi.sv
read_verilog -sv $SOC_DIR/core/spi2_axi.sv
read_verilog -sv $SOC_DIR/core/uart_axi.sv
read_verilog -sv $SOC_DIR/core/wb_axi_slave.sv
## ---------- DMA (docs/DMA_INTEGRATION_PLAN.md): xbar master 3 + slave 7, only with ::DMA_EN ----------
if {[info exists ::DMA_EN] && $::DMA_EN} {
    lappend DEFINES DMA_EN=1
    foreach _f {deps/pulp_axi_stream/axi_stream_intf.sv deps/opentitan/prim_util_pkg.sv deps/opentitan/top_pkg.sv deps/opentitan/prim_mubi_pkg.sv deps/opentitan/prim_secded_pkg.sv deps/opentitan/tlul_pkg.sv deps/opentitan/prim_subreg_pkg.sv rtl/dma_pkg.sv rtl/dma_reg_pkg.sv deps/opentitan/top_racl_pkg.sv deps/opentitan/prim_alert_pkg.sv rtl/dma.sv rtl/dma_axi_datapath.sv rtl/dma_axi_lite_csr_adapter.sv rtl/dma_reg_top.sv deps/opentitan/prim_alert_sender.sv deps/opentitan/prim_buf.sv deps/opentitan/prim_diff_decode.sv deps/opentitan/prim_flop.sv deps/opentitan/prim_flop_2sync.sv deps/opentitan/prim_flop_en.sv deps/opentitan/prim_intr_hw.sv deps/opentitan/prim_onehot_check.sv deps/opentitan/prim_reg_we_check.sv deps/opentitan/prim_sec_anchor_buf.sv deps/opentitan/prim_sec_anchor_flop.sv deps/opentitan/prim_sparse_fsm_flop.sv deps/opentitan/prim_subreg.sv deps/opentitan/prim_subreg_arb.sv deps/opentitan/prim_subreg_ext.sv deps/opentitan/prim_xnor2.sv dma_lite_bridge.sv dma_wrap.sv} {
        read_verilog -sv $SOC_DIR/dma/$_f
    }
}
## ---------- LiteSDCard (src/soc/sdcard): xbar slave 8, only with ::SDCARD_EN (needs ::DMA_EN) ----------
if {[info exists ::SDCARD_EN] && $::SDCARD_EN} {
    if {!([info exists ::DMA_EN] && $::DMA_EN)} { error "SDCARD_EN needs DMA_EN" }
    lappend DEFINES SDCARD_EN=1
    # SD pins on this controller (native 4-bit), boot ROM rom_native.mem
    if {[info exists ::SDCARD_NATIVE] && $::SDCARD_NATIVE} { lappend DEFINES SDCARD_NATIVE=1 }
    read_verilog     $SOC_DIR/sdcard/litesdcard_core.v
    read_verilog -sv $SOC_DIR/sdcard/sdcard_wrap.sv
}
read_verilog -sv $SOC_DIR/core/axi_mig_id_adapter.sv
read_verilog -sv $SOC_DIR/core/l2_cache_axi.sv
read_verilog -sv $SOC_DIR/core/l2_cache_core_vipt.sv
read_verilog -sv $SOC_DIR/core/l2_cache_core.sv
read_verilog -sv $SOC_DIR/core/l2_cache_data_ram.sv
read_verilog -sv $SOC_DIR/core/l2_cache_outport.sv
read_verilog -sv $SOC_DIR/core/l2_cache_tag_ram.sv
# ---- CVW L1 D-cache (dcache_inst = cvw_cache_wrap, data_path.sv:3079). D$ only; I$ stays ----
# ---- l2_cache_32 (no CVW_ICACHE). Mirrors verilator.f's frozen CVW block (14 files);      ----
# ---- the 9 CVW generic modules are NOT re-read (byte-identical to soc/core/generic/*).     ----
read_verilog -sv $SOC_DIR/core/cvw_cache/swbytemask.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/ram1p1rwe.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/ram1p1rwbe.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/subcachelineread.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cacheLRU.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cachefsm.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cacheway.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cache.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/buscachefsm.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/ahbcacheinterface.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cvw_ahb_to_memout.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cvw_core_adapter.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cvw_cache_wrap.sv
read_verilog -sv $SOC_DIR/core/cvw_cache/cvw_icache_wrap.sv
# ---- end CVW L1 D-cache ----
# FAIL-LOUD (2026-07-29, user directive): the OLD pre-CVW l2_cache_32 I-cache files are
# INTENTIONALLY REMOVED from the read list. The I$ is now cvw_icache_wrap (registered
# read-out) via `ifdef CVW_ICACHE in rv64imac_top.sv. If CVW_ICACHE is ever NOT defined,
# rv64imac_top instantiates l2_cache_32, which is now UNDEFINED -> synth ERRORS instead of
# silently building the wrong (combinational, tearing) I-cache. To re-enable the old I$,
# restore these reads AND define CVW_ICACHE=0.
# FAIL-LOUD: only l2_cache_32.v (the OLD top I$ module) stays removed — rv64imac_top
# instantiates it under `ifndef CVW_ICACHE, so its absence ERRORS if CVW_ICACHE is ever off.
# read_verilog     $SOC_DIR/core/l2_cache_32.v
# The other *_32 modules are SHARED and REUSED by cvw_icache_wrap (l2_cache_core_32 +
# l2_cache_outport_32 and their deps) — they MUST stay in the read list (2026-07-29 fix).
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

## ---------- Commit-trace flight recorder (DEBUG-ONLY) ----------
## Instantiated in soc_top.sv under `ifdef CT_TRACE_WRITER; must be read so
## synth can resolve the module even though it is gated OFF by default.
read_verilog -sv $SOC_DIR/debug/commit_trace_writer.sv

## ---------- SoC Top ----------
read_verilog -sv $SOC_DIR/soc_top.sv

## =============================================================================
## MIG 7-Series DDR2 Controller RTL (synthesis version, NOT sim)
## (AXKU5: skipped; the DDR4 IP is read below instead.)
## =============================================================================

if {!$AXKU5} {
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
} else {
## AXKU5 DDR4 IP (src/axku5/create_ddr4_ip.tcl -> ip/ddr4_0/ddr4_0.xci), synthesized
## out-of-context and linked into the top as a black box. Same CONFIG as the
## board-proven stage-2 example except Debug_Signal.
set_part $PART
set DDR4_XCI $SRC_DIR/axku5/ip/ddr4_0/ddr4_0.xci
if {![file exists $DDR4_XCI]} { error "AXKU5: $DDR4_XCI missing -- run src/axku5/create_ddr4_ip.tcl" }
read_ip $DDR4_XCI
generate_target all [get_ips ddr4_0]
synth_ip [get_ips ddr4_0]
}

## ---------- Synthesis Wrapper (top-level) ----------
if {$AXKU5} {
    read_verilog -sv $SRC_DIR/axku5/soc_top_synth_wrapper_axku5.sv
} else {
read_verilog -sv $SRC_DIR/soc_top_synth_wrapper.sv
}

## =============================================================================
## STEP 2: Read Constraints
## =============================================================================

# MIG DDR2 pin/timing constraints
if {$AXKU5} {
    read_xdc $SRC_DIR/axku5/axku5_pins.xdc
    # micro-SD pins: native 4-bit (SDCARD_NATIVE) or SPI mode (default), never both
    if {[info exists ::SDCARD_NATIVE] && $::SDCARD_NATIVE} {
        read_xdc $SRC_DIR/axku5/axku5_sd_native.xdc
    } else {
        read_xdc $SRC_DIR/axku5/axku5_sd_spi.xdc
    }
} else {
read_xdc $MIG_DIR/constraints/mig_7series_0.xdc

# SoC-level pin constraints (UART, JTAG, GPIO, reset).
# Onboard-JTAG build drops the Pmod JTAG pin block (those ports no longer exist
# under USE_FPGA_JTAG); BSCANE2 needs no pin constraints.
if {$ONBOARD_JTAG} {
    read_xdc $SOC_DIR/pin-assignment-bscan.xdc
} else {
    read_xdc $SOC_DIR/pin-assignment.xdc
}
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

