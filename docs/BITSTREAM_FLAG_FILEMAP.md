# Bitstream flags -> RTL files

The working bitstream (`run_synthesis_y2.tcl`) defines **115** flags.

`+SIM` = also in `src/filelist_ver.f`. Files listed are the ones the flag
guarded BEFORE the cleanup (xN = number of `ifdef sites).


## Still conditional after the cleanup

| flag | in sim? | files (current `ifdef sites) | why it stayed |
|---|---|---|---|
| `BSCAN_UPDATE_FIX` | **no** | bscan_tap.sv x3 | synth-only: the two builds diverge |
| `CDC_RDATA_SYNC_FIX` | yes | axi_cdc.sv | upstream/vendored file, left untouched |
| `CORE_CLK_MMCM` | **no** | soc_top_synth_wrapper.sv | synth-only: the two builds diverge |
| `CORE_CLK_MMCM_FBBUF_OFF` | **no** | soc_top_synth_wrapper.sv | synth-only: the two builds diverge |
| `DBG_AXI_MEM` | yes | tb_mig_top.sv x2 | only the testbench branches on it now |
| `DFAULT_DEFER_EPC` | yes | tb_mig_top.sv | only the testbench branches on it now |
| `DPRECHECK_FIX` | yes | tb_mig_top.sv x7 | only the testbench branches on it now |
| `FENCEI_L1_DRAIN` | yes | cache.sv x2, cachefsm.sv x2 | upstream/vendored file, left untouched |
| `GIVEUP_DETECT` | **no** | csr_file.sv x4, data_path.sv x4, l2_cache_outport.sv x2 | synth-only: the two builds diverge |
| `L2_OUTPORT_WDOG_RETRIES` | yes | l2_cache_outport.sv | review |
| `MMIO_HPTW_WDOG` | yes | tb_mig_top.sv | only the testbench branches on it now |
| `USE_FPGA_JTAG` | **no** | debug_top.sv x2, soc_top.sv x2, soc_top_synth_wrapper.sv x2 | synth-only: the two builds diverge |
| `WB_SEL_WIDTH_FIX` | yes | (none since 2026-10-07: wb_intercon.sv / wb_mux.v removed by the APB migration) | dead flag, harmless |
| `Y2_DUAL_CLOCK` | yes | axi_intercon.sv | upstream/vendored file, left untouched |

## Now unconditional (inlined as default behaviour) -- 101 flags

| flag | files it shaped (pre-cleanup `ifdef sites) |
|---|---|
| `AMO_RMW_STALE_FIX` | lsu.sv x2 |
| `AMO_TRAP_KILL` | lsu_controller.sv x3, lsu.sv |
| `ATOMIC_ACCESS_TYPE` | data_path.sv x4 |
| `ATOMIC_MISALIGN_AF` | data_path.sv x9 |
| `AXI_WAIT_NO_FORCE` | l2_cache_outport.sv x3, l2_cache_outport_32.v, rv64imac_top.sv |
| `BRAMCOLFIX` | l2_cache_data_ram_32.v x4, l2_cache_data_ram.sv x4 |
| `C2_BUSERR_ADDR` | cvw_icache_wrap.sv x2, rv64imac_top.sv x2, data_path.sv |
| `C2_BUSERR_DRAMONLY` | cvw_icache_wrap.sv |
| `C2_BUSERR_PCQUAL` | data_path.sv |
| `C2_BUSERR_QUAL` | cvw_icache_wrap.sv |
| `C2_IAF_WITNESS` | csr_file.sv x4, data_path.sv x2 |
| `CLINT_WB64` | clint_wb.sv x3, soc_top.sv, clint_top.sv |
| `COUNTEREN_TM` | csr_file.sv x3 |
| `CSR_NONEXIST_READ_TRAP` | csr_file.sv |
| `CVW_ICACHE` | rv64imac_top.sv |
| `DCACHE_B2B_STALL` | l2_cache_core_vipt.sv x6 |
| `DCACHE_WB2B_STALL` | l2_cache_core_vipt.sv x4 |
| `DFAULT_ATTRIB_FIX` | data_path.sv x8 |
| `DFAULT_PRECISE` | data_path.sv x2 |
| `DFAULT_PRECISE2` | data_path.sv x2 |
| `DPRECHECK_AF_LATCH` | data_path.sv x7 |
| `EPC_INT_NEXT` | csr_file.sv x2, data_path.sv |
| `FENCEI_DCACHE_DRAIN` | data_path.sv x4, l2_cache.sv x2 |
| `FENCEI_ICACHE_INVAL` | l2_cache_32.v x2, rv64imac_top.sv x2, l2_cache_axi_32.sv |
| `FENCEI_ICACHE_POSTDRAIN` | data_path.sv x2, rv64imac_top.sv x2 |
| `GIVEUP_FAULT_ALLPATHS` | data_path.sv x6 |
| `HALTREQ_FORCE` | core_dbg_fsm.sv x2 |
| `HPTWFIX` | data_path.sv |
| `HPTW_FSMEDGE_FIX` | data_path.sv |
| `HPTW_NATIVE_ACK` | data_path.sv x2 |
| `HPTW_NATIVE_INTACK` | data_path.sv x3, cvw_cache_wrap.sv x2, l2_cache_core_vipt.sv x2, l2_cache.sv x2 |
| `HPTW_STALE_ACK_FIX` | l2_cache_core_vipt.sv x2 |
| `HPTW_STORE_ORDER_FIX` | data_path.sv x6, l2_cache_data_ram.sv x4, cvw_cache_wrap.sv x2, l2_cache_core_vipt.sv x2, l2_cache.sv x2, lsu_ql.sv x2, lsu.sv x2 |
| `HPTW_UC_SETTLE` | data_path.sv |
| `ICACHE_B2B_STALL` | l2_cache_core_32_vipt.v x4 |
| `ICLDRET_ACKLATCH` | l2_cache_core_32_vipt.v x2 |
| `ICWAIT_REDIRECT_FIX` | rv64imac_top.sv x2 |
| `IDX_FIX` | l2_cache_core_32_vipt.v x8 |
| `IFAULT_DELIVER_FIX` | data_path.sv x5 |
| `IFAULT_HOLD_REDIRECT_CLR` | data_path.sv |
| `IMMU_MMODE_LIVE_PC` | data_path.sv |
| `IMMU_PMP_TLBMISS_Q` | (none found) |
| `INST_AF_ENABLE` | data_path.sv |
| `INT_BOUNDARY_GATE` | data_path.sv x6, csr_file.sv x4 |
| `IWALK_EXACT` | data_path.sv |
| `L2ACK_WDOG` | data_path.sv x18 |
| `L2RD_SETTLE_ROWHOLD` | l2_cache_core_vipt.sv x3 |
| `L2RD_SETTLE_STALL` | l2_cache_core_vipt.sv x6 |
| `L2RD_SETTLE_STALL2` | l2_cache_core_vipt.sv x6 |
| `L2RD_SWAP_DEFER` | l2_cache_core_vipt.sv x8 |
| `L2WR_GIVEUP` | l2_cache_outport.sv |
| `L2_GIVEUP_FAULT` | data_path.sv x6, l2_cache_outport_32.v x4, cvw_cache_wrap.sv, cvw_icache_wrap.sv |
| `L2_OUTPORT_WDOG` | l2_cache_outport.sv x16 |
| `L2_POISON_NOINSTALL` | l2_cache_core_vipt.sv x3 |
| `L2_RDSEL_TXNALIGN` | l2_cache_core_vipt.sv |
| `LDALIGN_HIWORD_FIX` | alignment_units.sv x3 |
| `LDALIGN_LATCH` | lsu_ql.sv x2, lsu.sv |
| `LDORPHAN_ROBID_SCOPE` | lsu.sv |
| `LDRET_ACKLATCH` | l2_cache_core_vipt.sv x3 |
| `LSU_QUEUELESS` | data_path.sv x2 |
| `MEDELEG_18_19` | csr_file.sv |
| `MENVCFG_FIOM` | csr_file.sv |
| `MSTATUS_WARL` | csr_file.sv x3 |
| `PMPADDR_WARL_54` | csr_file.sv |
| `PMP_BARE_DATA_CHECK` | data_path.sv |
| `PMP_DATA_FAULT_ENFORCE` | (none found) |
| `PMP_LOCK_RULES` | csr_file.sv x2 |
| `PTW_AF_ACCESS_TYPE` | data_path.sv x3 |
| `RDBLK_WPEND_TO` | l2_cache_outport.sv x3 |
| `ROB_NO_RETIRE_EXC` | (none found) |
| `ROB_STALE_EXC_FIX` | (none found) |
| `RVC_RESERVED_TRAP` | decompressor.sv x8 |
| `SATP_WRITE_REFETCH` | data_path.sv x9, rv64imac_top.sv x4 |
| `SBEAT_FILL` | l2_cache_outport_32.v x2, l2_cache_outport.sv |
| `SBEAT_LINECLR` | l2_cache_outport.sv |
| `SBEAT_RDWDOG` | l2_cache_outport.sv x4 |
| `SBEAT_WRITE` | l2_cache_outport.sv x9 |
| `SENVCFG_CSR` | csr_file.sv x4 |
| `SFENCE_DRAIN_FIX` | data_path.sv x5, lsu_ql.sv x2, lsu.sv x2 |
| `SPANFIX` | rv64imac_top.sv x3 |
| `SRET_MPRV_CLR` | csr_file.sv x2 |
| `SRET_PRIV_FETCH` | data_path.sv x3, csr_file.sv x2 |
| `STDATFWFIX` | data_path.sv |
| `STFWD_HIWORD_FIX` | alu.sv x2 |
| `STFWD_LD_SETTLE` | load_unit.sv x2, data_path.sv |
| `STFWD_STALL` | data_path.sv |
| `STORE_FAULT_CANCEL` | data_path.sv x3, store_unit.sv x3, lsu.sv x2, lsu_ql.sv |
| `SYS_TW_TVM_TRAP` | data_path.sv x3, csr_file.sv x2 |
| `TVM_SATP_READ_TRAP` | csr_file.sv |
| `UC_BSKID` | data_path.sv x4 |
| `UC_FLUSH_AXI_SAFE` | data_path.sv x3 |
| `UC_FLUSH_COMMITSTORE_FIX` | data_path.sv |
| `UC_RSKID` | data_path.sv x4 |
| `UC_WADDR_8B_FIX` | data_path.sv |
| `WFI_U_ILLEGAL` | data_path.sv |
| `WFI_WAIT` | data_path.sv x7, csr_file.sv x2 |
| `XRET_INT_POSTSTATE` | csr_file.sv x4 |
| `XRET_PRIV_ILLEGAL` | data_path.sv x4, csr_file.sv x2 |
| `XRET_STALL_HOLD` | data_path.sv |
| `ZERO_INST_ILLEGAL` | data_path.sv x6, iadu.sv x5 |
| `ZICNTR_M` | csr_file.sv x4, data_path.sv |
