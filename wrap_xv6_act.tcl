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

set ::OUT_DIR /home/ali/yocto_ACT/Concordia-2/src/out_xv6_act
file mkdir $::OUT_DIR

source /home/ali/yocto_ACT/Concordia-2/run_synth_then_impl_y2.tcl
