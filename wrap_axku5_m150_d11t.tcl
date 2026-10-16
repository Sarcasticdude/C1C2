## 150 MHz build of the full-feature AXKU5 core (LSUDQ+CQ, AXI bursts, ifu_v2b fetch, branch predictor).
## fmax MEASUREMENT (2026-10-09): cut7 = cut6 + HPTW_OWN_Q at CDIV 13 = 100 MHz.
## fmax MEASUREMENT (2026-10-09): cut5 flags at CDIV 13 = 100.0 MHz (10 ns), user goal; failing target on purpose.
## + boot ROM SPI dividers for 46.43 MHz (rom_stage0.S: SPER=1, init /128 = 363 kHz, then /16).
## cut3 at the measured fmax (2026-10-07): production wrap_axku5.tcl define set + ICACHE_PADR_Q,
## HPTW_WALKPC_Q, TRAP_DMMU_CUT at AXKU5_CORE_CDIV 28 = 46.43 MHz (cut3 signed off at 21.07 ns = 47.5 MHz
## against a 50 MHz target). Built from a clean worktree: origin/axku5-port + the cut3 patch only.
## =============================================================================
## wrap_lsu_pmpfix.tcl — queueless LSU + IMMU_PMP_TLBMISS_Q (instr-access-fault root-cause fix, 2026-09-24).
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
set ::HOLD_CLEAN_GATE 1   ;# overridden below for AXKU5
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
set ::PLACE_DIRECTIVE     Explore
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
set ::DFAULT_ATTRIB_FIX 1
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

## ---- 2026-09-23 QUEUELESS LSU ----
## Selects soc/core/lsu/lsu_ql.sv over lsu.sv at data_path.sv:3270. The load and
## store queues are removed; MEM blocks until the access acks.
## Sim-verified on this define stack: ACT 243/243 pass (0 fail), xv6 boots to
## [10] scheduler — identical to the queued baseline.
## Fixes carried in lsu_ql vs the first cut (all validity-window bugs):
##   1. lsu_stall_o must cover the request-ACCEPTANCE cycle, not just T_BUSY
##   2. amo_unit.wdata_o latched on the done edge (it is '0 by the store phase)
##   3. AMO suppressed on STORE-side faults via mem_read_i (an AMO is a store
##      for fault purposes; gating is_amo_mem_i instead would reclassify it as a
##      plain load and issue it anyway)
set ::LSU_QUEUELESS 1

set ::IMMU_PMP_TLBMISS_Q 1


## =============================================================================
## 2026-09-26 — C2FIX8: the eight defects fixed and verified in Verilator today.
## Sim evidence for THIS exact define stack (src/filelist_ver.f):
##   ACT 310/312 PASS, 0 TIMEOUT (was 278/32/2)   riscv-tests 109/114 (5 N/A)
##   riscv-dv 13/13 MATCH                          directed 62/70 lock-step, 7.8M retires
##   xv6 -> `init: starting sh` @ COMMIT #6,300,000, 0 panics, 0 assertions
##   CoreMark 3/3 reference CRCs                   Dhrystone 18/18 self-checks
##   ISA coverage 100.0% (98/98), 13/13 implementable trap causes
## Five of the eight are SOURCE-level (data_path.sv, csr_file.sv, rob.sv,
## decode_control.sv, iadu.sv) and carry into the netlist with no define.
## The flags below are the define-gated remainder. All four of the first group had NO
## pass-through in run_synthesis_y2.tcl until today's patch -- setting them in a wrap
## before that patch would have been silently dropped.
set ::RVC_RESERVED_TRAP  1
set ::ROB_NO_RETIRE_EXC  1
set ::DFAULT_PRECISE2    1
set ::IWALK_EXACT        1
## DFAULT_PRECISE is the companion head-hold that DFAULT_PRECISE2 releases correctly;
## the sim config carries both. LDORPHAN_ROBID_SCOPE is the lsu.sv orphan-latch hang fix
## (a no-op under LSU_QUEUELESS, set for exactness with the verified filelist).
set ::DFAULT_PRECISE         1
set ::LDORPHAN_ROBID_SCOPE   1

## Deliberately NOT set (present in filelist_ver.f, sim-measurement only):
##   C2_BUSERR_ADDR LSU_STALE_ASSERT LDORPHAN_ASSERT FWDPROBE RVFI_RETIRE_FIX
##   DFAULT_PRECISE_DBG ROB_ASSERT and the *_PROBE set.
## ROB_STENQ / STQ_DUP_ADDR guard ZERO RTL sites (dead flags) -- not set.
## Board flags DBG_AXI_MEM HALTREQ_FORCE SBEAT_FILL Y2_DUAL_CLOCK L2_RDSEL_TXNALIGN are
## already defaulted ON inside run_synthesis_y2.tcl.
## L2LOOKUP_ESCAPE / UC_AXSIZE_REAL / UC_SPEC_GUARD are inherited from wrap_dfafix and are
## board-only (MIG/AXI uncached behaviour the behavioural-DDR sim does not model) -- kept.
## =============================================================================


## ---- 2026-09-26 GIVEUP_DETECT: measurement build for the remaining instruction access fault ----
## Observation-only, sticky, set-and-hold-to-reset. RHS reads only -> off byte-identical, on inert.
## Verified inert here: verilator --lint-only -f filelist_ver.f gives 177 warnings with AND
## without the define, and the csr_file port is genuinely driven (data_path.sv:7267,
## inside the same `ifdef`), not dangling -- a dangling port would read 0 and WRONGLY
## eliminate the give-up hypothesis.
## Read read-only CSR 0xFC0 after the panic, over JTAG, as `p/x $csr4032`:
##   [7:4]=D max-retry  [2]=D wdog-fired  [1]=I give-up ever  [0]=D give-up
## Numbered-CSR access is proven on this board (csr768 == mstatus), and an ABSENT CSR errors
## rather than reading 0, so "not implemented" cannot be confused with "zero".
set ::GIVEUP_DETECT 1


## ---- 2026-09-26 C2_BUSERR_QUAL: ROOT-CAUSE FIX for the last Linux instruction access fault ----
## Measured, not guessed: GIVEUP_DETECT bitstream ba2211f7 gave CSR 0xFC0 = 0x2, i.e. bit[1]
## "I give-up ever" SET while every D-side bit was 0. cvw_icache_wrap.sv `mo_err_hold_q` is a
## sticky bus-error flag with NO line association, so an error on a wrong-path/run-ahead line
## was delivered on the NEXT legitimate fetch's ack and charged to whatever PC IF1 held.
## Fix: qualify delivery with (erroring line == line being acked), compared at [31:5] because
## LINELEN=256 bits = 32 BYTES, against w_PAdr (cvw_core_adapter.sv:125 = the address LATCHED
## at request acceptance and held through the fill). Macro-off byte-identical; lint 177
## warnings with and without.
## GIVEUP_DETECT is deliberately KEPT so CSR 0xFC0 bit[1] can be re-read as a CONTROL: it must
## still be 1 on this build (the sticky tap is upstream of the new gate). A 0 would mean the
## gate perturbed something it should not have.
set ::C2_BUSERR_QUAL 1


## ---- 2026-09-26 C2_IAF_WITNESS: identify the REMAINING instruction access fault ----
## After C2_BUSERR_QUAL, Linux completed the whole init sequence (udev, runlevel 5, all three
## sshd host keys, syslogd) with zero faults, then Oops'd at __queue_work+0x34 inside a timer
## softirq. CSR 0xFC0 read 0x2 again -- and that bit taps `icache_fetch_err_i`, the wrapper
## output, i.e. POST-gate. So the gate PASSED: the erroring line was the line being fetched, the
## fault is now correctly attributed, and the open question is why a fetch gets rresp!=0 at all.
## This build answers it. Observation only, off byte-identical, lint 177 warnings either way.
##   CSR 0xFC1 = {charged_pc[31:0], erroring_line_addr[31:0]}
##   CSR 0xFC2 = [3]=seen [2]=term_hptw [1]=term_buserr [0]=term_pma/pmp   (FIRST delivered IAF)
## C2_BUSERR_ADDR is required (it gates the address PORT). Its sim-only integer counters,
## $display and `final` block were moved to C2_BUSERR_COUNT so nothing unsynthesisable comes in.
## Expect: term_buserr=1 and an err_addr that is either valid DRAM (=> fabric/DDR or R-channel
## mis-routing) or outside the decoded map (=> speculative fetch, DECERR).
set ::C2_BUSERR_ADDR 1
set ::C2_IAF_WITNESS 1


## ---- 2026-09-26 C2FIX11: witness v2 + the SECOND-STAGE attribution fix ----
## Witness v1 was sticky on the FIRST af_if1_raw ever and latched a reset/JTAG-halt artifact:
## it returned charged_pc=0xfffff000, err_addr=0 on BOTH a bare-metal probe AND the Linux
## failure -- identical, matching neither workload. v2 instead COUNTS, for every I$ bus error
## the wrapper delivers, whether the erroring line matches the PC it would be charged to:
##   CSR 0xFC1 = {last_charged_pc, last_erroring_line}
##   CSR 0xFC2 = {blocked_cnt, delivered_cnt}   <- blocked_cnt>0 IS the misattribution, measured
##   CSR 0xFC3 = last af_if1 term attribution
## C2_BUSERR_PCQUAL is the fix for that misattribution: gate icache_fetch_err_i against
## current_pc_if at 32-byte line granularity (LINELEN=256 bits). The wrapper-level gate
## (C2_BUSERR_QUAL) was necessary but insufficient -- it compares against the line the ADAPTER
## is acking, which for a late error is still the wrong-path line, so the error was delivered
## and then charged to whatever IF1 held. Mechanism, established by measurement:
##   wrong-path fetch to an out-of-map address -> PMA fault raised and correctly SQUASHED with
##   the flush -> fabric routes the request to the IO default port (en_default_mst_port_i
##   includes the ifu) and answers LATE with an error -> charged to a valid committing PC.
## Both counters stay live, so this build proves the fix AND measures what it blocked.
set ::C2_BUSERR_PCQUAL 1


## ---- 2026-09-26 C2FIX12: remove the bus-error class at SOURCE + witness v3 ----
## Measured (CSR 0xFC2 on bitstream 34617e3f): ~4836 I$ bus errors per Linux boot, essentially
## all with the PC MATCHING the erroring line, at low addresses such as 0x800 -- i.e. wrong-path
## or pre-boot fetches to addresses the AXI fabric does not decode. Only ONE misattribution in
## the whole boot, so C2_BUSERR_PCQUAL (kept) was correct but is not the cure.
## C2_BUSERR_DRAMONLY drops bus errors whose erroring address is outside DRAM: PMA already
## faults those fetches synchronously and squashably, so the late bus error adds nothing but
## ~4836 chances per boot for a fault to escape the squash onto a committing instruction.
## Errors on VALID DRAM lines are still delivered -- those are real and must not be hidden.
## Witness v3 measures the same build:
##   0xFC1 = {first_DRAM_charged_pc, first_DRAM_erroring_line}  <- the fault that COMMITS
##   0xFC2 = {blocked_cnt, delivered_cnt}
##   0xFC3 = {low_err_cnt, dram_err_cnt}   <- proves where the errors come from
##   0xFC4 = first-DRAM-fault term attribution + last-fault terms
set ::C2_BUSERR_DRAMONLY 1

## ---- 2026-09-29 BOOTROM: boot ROM made reachable (docs/BOOTROM_GATE1_RESULT.md) ----
## Identical define stack to wrap_c2fix12.tcl. NO new defines -- every change is
## unconditional RTL, so the define-pass-through trap does not apply here.
## RTL deltas vs c2fix12:
##   config.vh        BOOTROM_BASE 0x00001000 -> 0xFFFFF000
##   adrdecs.sv       SelRegions [11:0]->[12:0], new bootromdec on [12] (AccessRX)
##   pmachecker.sv    SelRegions widened; ROM in IdempotentRegion only (not Cacheable)
##   axi_intercon.sv  NoSlaves 2->3, NoAddrRules 1->2, AddrMap idx 2 @0xFFFFF000, rom ports
##   axi_intercon.vh  rom_* wires + connections
##   soc_top.sv       boot ROM is now boot_rom_axi on xbar port 2; side door deleted
##   boot_rom_axi.sv  NEW read-only AXI ROM slave. NOT axi_mem_slave: its `byte mem[]`
##                    is rejected by Vivado as a $readmemh target (Synth 8-2898), so
##                    MEM_INIT_FILE is silently dropped and the ROM synthesises to zeros.
##   rom.sv           depth 256 -> 1024 words (unused by the fetch path now, still compiled)
## ROM SIZING RUN (2026-09-29, 2nd attempt):
##   Run 1 used WORDS=1024 with only 8 real instructions -- the 1016 zeros constant-folded,
##   so 91.87% LUT (+1035 vs the 90.24% baseline) UNDERSTATED a full ROM. Most of that +1035
##   was the 3rd xbar slave port, not the storage.
##   This run: WORDS=256 (1 KB) and rom.mem holds 256 DISTINCT instruction patterns, so
##   nothing can fold. This is the worst case for a real stage-0 bootloader.
##   Map tightened to agree at 1 KB: BOOTROM_RANGE=0x3FF, AddrMap 0xFFFFF000..0xFFFFF400
##   (which also drops the end_addr=0xFFFFFFFF wrap workaround).
##   Sim: 0 traps, all 4 markers, 255 retired -- the whole ROM is fetched and executed.
## Alinx AXKU5 port: identical flag set to the SD-proven wrap_bootrom.tcl (bit a29dfce2,
## commit 8f25d1f) plus BOARD_AXKU5. Paths are relative to THIS script so a worktree
## build can never read or overwrite the main tree's sources or src/out_bootrom.
set ::BOARD_AXKU5 1
## LSU_QL_TRAPSAFE: lsu_ql ghost-transaction fix (root cause of the ssh-keygen freeze,
## proven on silicon 2026-10-07). Board-independent; see run_synthesis_y2.tcl.
set ::LSU_QL_TRAPSAFE 1
## AXKU5: the hold-clean gate loops ~2 h against the 0.30 ns HOLD_UNCERTAINTY guard and cannot
## close on UltraScale+ (worst core_clk hold -0.23..-0.25 vs guard = +0.05..+0.07 ns real).
## The board-tested bitstream d3abb18f was built with it off.
set ::HOLD_CLEAN_GATE 0
set ::AXKU5_CORE_CDIV 7.0   ;# d11t: 5.385 ns target (peer m200_f186 achieved ~6.38 ns at this target)
set ::HPTW_WALKPC_Q 1
set ::TRAP_DMMU_CUT 1
set ::INTB_SFENCE_Q 1
set ::DCACHE_PADR_Q 1
set ::DMMU_VA_REG 1
set ::RST_BYP_EXE 1
set ::DFAULT_Q 1
set ::CSR_ILL_NOSTALL 1
set ::PRECHK_HOLD_Q 1
set ::DSTALL_NO_DTLB 1
set ::ROB_ALLOC_FREE 1
set ::HPTW_OWN_Q 1
## ---- merged 2026-10-12 (branch lsudq-cq-m100): LSU queues + committed store queue on the m100_c7 set ----
set ::LSULQ 1
set ::LSULQ_SV39 1
set ::LSUDQ 1
set ::LSUDQ_CQ 1
## AXI bursts: one INCR4 per 32-byte line (D$ refill / D$ writeback / I$ DRAM refill).
set ::AXI_BURST_DFILL 1
set ::AXI_BURST_DWB 1
set ::AXI_BURST_IFILL 1
## ---- merged 2026-10-13 (branch lsudq-cq-m100-fetch): perf/fetch-pipeline 21397c3 (Qamar Moavia) ----
## ifu_v2b decoupled fetch with the pipelined I$ lookup (cvw_icache_wrap PIPE=1) and the PMU
## (c2_perf_events). These need no define. Three m100 fetch cuts are dropped because the code they
## cut no longer exists: ICACHE_PADR_Q (PIPE=1 bypasses cvw_core_adapter for the I$), IF2_HOLD_ONLY
## and SPAN_VA_CMP (old IF1/IF2 path; SPAN_VA_CMP's fetch_va_o port is gone from rv64imac_top).
## Every other define equals wrap_axku5_m100_cq_burst.tcl, a superset of their wrap_c2fix12.tcl.
## ---- branch prediction (docs/BRANCH_PREDICTOR_PLAN.md): phases 1-5, predicted at the I$ push ----
set ::BP_PLUMB 1
set ::BP_JAL 1
set ::BP_BHT 1
set ::BP_RAS 1
set ::BP_BTB 1
## ---- 150 MHz (2026-10-14, branch axku5-150m): round 6 (minus WDATA_SRC_LIVE: not proven with LSUDQ),
## round 8 and the /512 boot ROM. Placed and routed at CDIV 8.5 (152.94 MHz), then retargeted to
## exactly 150.000 MHz with scripts/retarget_clk.tcl <dcp> <out> 6.0 8.0 (docs/FMAX_RESULTS.md).
set ::RST_BYP_NOCLR 1
set ::IRQ_PEND_3WAY 1
set ::ROB_CLR_CTRL 1
set ::PRECHK_1CLEAN 1
set ::DTLB_VA_CORE 1
set ::SELHPTW_Q 1
set ::DBG_CSR_ILL_PIPE 1
set ::BARE_PMP_EXE 1
set ::ROM_SD_DIV512 1
set ::PMU_EV_Q 1
set ::ITLB_VA_NOPRIV 1
## round r1 (2026-10-15): DBG_QUIET_Q, WANDER_ILA_OFF + the axku5-200m round-1 cuts
set ::DBG_QUIET_Q 1
set ::WANDER_ILA_OFF 1
set ::LSUDQ_HEAD_Q 1
set ::LSULQ_PA_SERVE 1
set ::LSUDQ_WDATA_Q 1
set ::BP_PREDECODE_Q 1
## round r4 (2026-10-15): + DC_SETTLED_FSM, ITLB_Q (costs cycles), TRAP_VEC_SPLIT, CLS_EV_Q, GIVEUP_STICKY_ONLY
set ::DC_SETTLED_FSM 1
set ::ITLB_Q 1
set ::TRAP_VEC_SPLIT 1
set ::CLS_EV_Q 1
set ::GIVEUP_STICKY_ONLY 1
## round r6 (2026-10-15): + DC_WORDSEL_SPLIT DC_RD_HITWAY BARE_ADDR_ADD PMP_PA32 IRQ_DEST_FIX TRAP_PC_PRE
set ::DC_WORDSEL_SPLIT 1
set ::DC_RD_HITWAY 1
set ::BARE_ADDR_ADD 1
set ::PMP_PA32 1
set ::IRQ_DEST_FIX 1
set ::TRAP_PC_PRE 1
## DMA build (2026-10-15, user request): xbar master 3 + register slave 7 at 0x20002000
set ::DMA_EN 1
## round d8 (2026-10-15): + DC_IDLE_CAPTURE LSUDQ_BUSY_Q DPORT_STALL_NOACK
set ::DC_IDLE_CAPTURE 1
set ::LSUDQ_BUSY_Q 1
set ::DPORT_STALL_NOACK 1
## round d10 (2026-10-16, user request): + native 4-bit SD controller (LiteSDCard, xbar slave 8; boot ROM rom_native.mem built for 150 MHz)
set ::SDCARD_EN 1
set ::SDCARD_NATIVE 1
## round d11 (2026-10-16): + DIV_PIPE (+1 cycle per DIV/REM)
set ::DIV_PIPE 1
set ::OUT_DIR [file normalize [file join [file dirname [info script]] src out_axku5_m150_d11t]]
file mkdir $::OUT_DIR

source [file normalize [file join [file dirname [info script]] run_synth_then_impl_y2.tcl]]
