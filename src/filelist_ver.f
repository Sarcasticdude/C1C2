+define+TRACER_CORECLK
+define+RVFI_RETIRE_FIX
+define+COSIM_TRACE
+define+tracer
+define+IWALK_EXACT
+define+C2_BUSERR_ADDR
+define+C2_BUSERR_QUAL
+define+C2_IAF_WITNESS
+define+C2_BUSERR_PCQUAL
+define+C2_BUSERR_DRAMONLY
+define+DFAULT_PRECISE
+define+DFAULT_PRECISE2
+define+ROB_NO_RETIRE_EXC
+define+ROB_ASSERT
# =============================================================================
# filelist.f - THE single filelist for the Concordia-2 Y2 SoC (VCS and Verilator)
# =============================================================================
# Everything needed to elaborate the design is in this one file: simulator flags,
# include paths, the COMPLETE define set, every RTL source and the single testbench
# (tb/tb_mig_top.sv). No build script is required:
#
#   VCS:       vcs -full64 -sverilog -timescale=1ps/100fs -f filelist.f -top tb_mig_top -o simv
#   Verilator: verilator --binary --timing --top-module tb_mig_top -f filelist.f -o Vtb_mig_top
#
# Define policy (mirrors wrap_fixes.tcl prod16 boot stack, Sept 2026):
#   - all RTL defect fixes and silicon-only settling fixes are ON below;
#   - BEHAVIORAL_DDR replaces the MIG with tb/axi_behavioral_mem.sv (fast, deterministic);
#   - board-only flags (USE_FPGA_JTAG, BSCAN_UPDATE_FIX, CORE_CLK_MMCM*) are OFF here: they
#     belong to the FPGA wrapper, not to this testbench;
#   - debug/instrument CSRs (STWATCH*, PCWITNESS, BAKED_TRIGGERS, STWCAP, CT_*) are OFF.
# =============================================================================

# ---- include paths ----
+incdir+soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/include
+incdir+soc/core
+incdir+soc/dma/deps/opentitan
+incdir+soc/core/shared
+incdir+soc/uncore/uart
+incdir+soc/uncore/ptc
+incdir+soc/uncore/i2c/rtl

# ---- defines: simulator/environment ----
# instruction tracer: writes trace_core_00000001.log (disable for long boots; log ~1 GB / 10 min)
+define+tracer
+define+VIVADO_SIM
+define+USE_MIG_DDR2
+define+BEHAVIORAL_DDR
+define+Y2_DUALCLK_TB
+define+LDORPHAN_ROBID_SCOPE=1
+define+ROB_STENQ=1

# ---- defines: prod16 boot stack (wrap_fixes.tcl, Sept 2026) ----
+define+IDX_FIX
+define+SPANFIX
+define+STDATFWFIX
+define+STFWD_HIWORD_FIX
+define+STFWD_STALL
+define+LDALIGN_HIWORD_FIX
+define+LDALIGN_LATCH
+define+BRAMCOLFIX
+define+LDRET_ACKLATCH
+define+DCACHE_B2B_STALL
+define+L2RD_SETTLE_STALL
+define+L2RD_SETTLE_STALL2
+define+L2_RDSEL_TXNALIGN
+define+ICACHE_B2B_STALL
+define+HPTWFIX
+define+HPTW_NATIVE_ACK
+define+INST_AF_ENABLE
+define+FENCEI_ICACHE_INVAL
+define+SYS_TW_TVM_TRAP
+define+INT_BOUNDARY_GATE
+define+UC_FLUSH_AXI_SAFE
+define+PMP_DATA_FAULT_ENFORCE
+define+SFENCE_DRAIN_FIX
+define+HPTW_STORE_ORDER_FIX
+define+WB_SEL_WIDTH_FIX
+define+SBEAT_FILL
+define+HPTW_STALE_ACK_FIX
+define+L2_OUTPORT_WDOG
+define+ICWAIT_REDIRECT_FIX
+define+Y2_DUAL_CLOCK
+define+AMO_RMW_STALE_FIX
+define+HPTW_FSMEDGE_FIX
+define+HPTW_NATIVE_INTACK
+define+HPTW_UC_SETTLE
+define+L2_GIVEUP_FAULT
+define+MMIO_HPTW_WDOG
+define+RDBLK_WPEND_TO
+define+SBEAT_RDWDOG
+define+UC_BSKID
+define+UC_RSKID

# ---- defines: remaining production fixes (were passed on the command line before) ----
+define+CVW_ICACHE
+define+COUNTEREN_TM
// CSR: read-only access to a non-existent CSR traps (not only writes)
+define+CSR_NONEXIST_READ_TRAP
// Fetch: an all-zero instruction word traps as illegal instead of being dropped as a bubble
+define+ZERO_INST_ILLEGAL
+define+RVC_RESERVED_TRAP
// DMMU pre-check: latch data access faults (PMP / unbacked PA) like page faults
+define+DPRECHECK_AF_LATCH
// A: misaligned LR/SC/AMO raise access faults (LR: load, SC/AMO: store/AMO), not address-misaligned
+define+ATOMIC_MISALIGN_AF
// A: LR is checked as a load, SC/AMO as store/AMO (fault cause + W permission)
+define+ATOMIC_ACCESS_TYPE
// LSU: a trap cancels an in-flight AMO's write
+define+AMO_TRAP_KILL
// IMMU: in M-mode (no translation) the fetch uses the live PC even while a D-walk runs
+define+IMMU_MMODE_LIVE_PC
// PMP: enforce data-access PMP with satp=Bare (was PMA-only)
+define+PMP_BARE_DATA_CHECK
// LSU: drop a committed store whose MEM-stage translation/PMP check faulted
// STQ (2026-09-16): the comp_q duplicate CAM matched on rob_id ALONE. With ROB_BITS=5 ids
// recycle every 32 instructions, so under real DRAM latency a lingering entry makes a LIVE
// store look like a duplicate; do_enq then drops it silently and nothing retries it (the
// store is lost with no trap). Qualify the match with the address+bsel the entry already
// carries. Local to store_unit; no ROB plumbing, so it cannot perturb the ROB completion
// path (ROB_GEN_TAG, the repo's other candidate, regresses 3 Zaamo tests). ACT 243/243.
+define+STQ_DUP_ADDR
+define+STORE_FAULT_CANCEL
// CSR: with mstatus.TVM=1 any S-mode satp access traps (not only writes)
+define+TVM_SATP_READ_TRAP
// Fetch: a held wrong-path fetch fault is cleared on a branch/jump redirect
+define+IFAULT_HOLD_REDIRECT_CLR
// PMP: RV64 pmpaddr implements bits 53:0 only (upper bits read zero)
+define+PMPADDR_WARL_54
// PMP: pmpcfg locks only on its own L bit; pmpaddr also locks under a locked TOR entry above it
+define+PMP_LOCK_RULES
// MMU: a PMP/access fault on a data walk's PTE read takes the original access type (store vs load)
+define+PTW_AF_ACCESS_TYPE
// CSR: implement senvcfg (FIOM only)
+define+SENVCFG_CSR
// Sim: do not inject the RVFI tracer parity into m_external_irq
+define+TRACER_NO_IRQ_INJECT
// MMIO: 8-byte store keeps its real address (addr[2] from the start of the byte strobe)
+define+UC_WADDR_8B_FIX
// CLINT: 64-bit Wishbone lanes (8-byte mtimecmp/mtime stores and reads)
+define+CLINT_WB64
// Interrupts: evaluate enables with the post-mret/sret state on an xRET commit boundary
+define+XRET_INT_POSTSTATE
// SIMULATION/TEST ONLY: software-controlled MEIP/SEIP lines for ACT (not for FPGA builds)
+define+SIM_INT_GEN
// WFI: illegal in U-mode; waits in MEM until a locally enabled interrupt is pending
+define+WFI_U_ILLEGAL
+define+WFI_WAIT
+define+XRET_PRIV_ILLEGAL
+define+MSTATUS_WARL
+define+MENVCFG_FIOM
+define+SRET_MPRV_CLR
+define+MEDELEG_18_19
+define+ZICNTR_M
+define+SRET_PRIV_FETCH
+define+XRET_STALL_HOLD
+define+AXI_WAIT_NO_FORCE
+define+ICLDRET_ACKLATCH
+define+DCACHE_WB2B_STALL
+define+L2RD_SETTLE_ROWHOLD
+define+L2RD_SWAP_DEFER
+define+STFWD_LD_SETTLE
+define+L2ACK_WDOG
+define+L2WR_GIVEUP
+define+L2_POISON_NOINSTALL
+define+GIVEUP_FAULT_ALLPATHS
+define+SBEAT_WRITE
+define+SBEAT_LINECLR
+define+UC_FLUSH_COMMITSTORE_FIX
+define+CDC_RDATA_SYNC_FIX
+define+FENCEI_DCACHE_DRAIN
+define+FENCEI_L1_DRAIN
// fence.i: re-invalidate the I-cache when the D-cache drain releases (needs FENCEI_ICACHE_INVAL + FENCEI_DCACHE_DRAIN)
+define+FENCEI_ICACHE_POSTDRAIN
+define+SATP_WRITE_REFETCH
+define+IFAULT_DELIVER_FIX
+define+DPRECHECK_FIX
+define+DFAULT_DEFER_EPC
+define+ROB_STALE_EXC_FIX
+define+EPC_INT_NEXT
+define+HALTREQ_FORCE
+define+DBG_AXI_MEM
+define+L2_OUTPORT_WDOG_RETRIES=63

# ---- RTL sources ----
soc/core/lib.sv
soc/debug/debug_pkg.sv
soc/core/cvw.sv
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
soc/core/generic/flop/flop.sv
soc/core/generic/flop/flopen.sv
soc/core/generic/flop/flopenl.sv
soc/core/generic/flop/flopenr.sv
soc/core/generic/flop/flopenrc.sv
soc/core/generic/flop/flopr.sv
soc/core/generic/flop/synchronizer.sv
soc/core/mmu/tlb/tlb.sv
soc/core/mmu/tlb/tlbcam.sv
soc/core/mmu/tlb/tlbcamline.sv
soc/core/mmu/tlb/tlbcontrol.sv
soc/core/mmu/tlb/tlblru.sv
soc/core/mmu/tlb/tlbmixer.sv
soc/core/mmu/tlb/tlbram.sv
soc/core/mmu/tlb/tlbramline.sv
soc/core/mmu/tlb/vm64check.sv
soc/core/mmu/adrdec.sv
soc/core/mmu/adrdecs.sv
soc/core/mmu/hptw.sv
soc/core/mmu/mmu.sv
soc/core/mmu/pmachecker.sv
soc/core/mmu/pmpadrdec.sv
soc/core/mmu/pmpchecker.sv
soc/core/alignment_units.sv
soc/core/alu_control.sv
soc/core/mul_unit.sv
soc/core/mul_full_result.sv
soc/core/div_unit.sv
soc/core/branch_controller.sv
soc/core/perf/c2_perf_events.sv
soc/core/csr_file.sv
soc/core/imm_gen.sv
soc/core/decode_control.sv
soc/core/reg_file.sv
soc/core/forwarding_unit.sv
soc/core/hazard_controller.sv
soc/core/pipeline_controller.sv
soc/core/decompressor.sv
soc/core/iadu.sv
soc/core/ifu/ifu_v2b.sv
soc/core/lsu/amo_unit.sv
soc/core/lsu/load_bsel_decoder.sv
soc/core/lsu/load_unit.sv
soc/core/lsu/store_unit.sv
soc/core/lsu/lsu_controller.sv
soc/core/lsu/lsu_ql.sv
soc/core/lsu/lsulq.sv
soc/core/lsu/lsudq.sv
soc/core/lsu/lsu.sv
soc/core/exception_encoder.sv
soc/core/crypto/crypto_bitmanip_lib.sv
soc/core/alu.sv
soc/core/rob/rob.sv
soc/core/rob/rst.sv
soc/core/data_path.sv
soc/core/control_unit.sv
soc/core/core_dbg_fsm.sv
soc/core/rv64imac_top.sv
soc/WishboneInterconnect/wb_intercon_1.2.2-r1/wb_mux.v
soc/WishboneInterconnect/wb_intercon.sv
soc/WishboneInterconnect/wishbone_controller.sv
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
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/sync.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/binary_to_gray.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/gray_to_binary.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/cdc_fifo_gray.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_cdc.sv
soc/AxiInterconnect/axi_intercon.sv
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
soc/debug/dtm.sv
soc/debug/dm.sv
soc/debug/debug_top.sv
soc/core/sram_32k_wrapper.sv
soc/core/data_mem.sv
soc/core/data_mem_cache.sv
soc/core/inst_mem.sv
soc/core/l2_cache.sv
soc/core/axi_mem_slave.sv
soc/core/boot_rom_axi.sv
soc/core/spi2_axi.sv
soc/core/uart_axi.sv
soc/core/wb_axi_slave.sv
soc/core/axi_mig_id_adapter.sv
soc/core/l2_cache_axi.sv
soc/core/l2_cache_core_vipt.sv
soc/core/l2_cache_core.sv
soc/core/l2_cache_data_ram.sv
soc/core/l2_cache_outport.sv
soc/core/l2_cache_tag_ram.sv
soc/core/cvw_cache/swbytemask.sv
soc/core/cvw_cache/ram1p1rwe.sv
soc/core/cvw_cache/ram1p1rwbe.sv
soc/core/cvw_cache/subcachelineread.sv
soc/core/cvw_cache/cacheLRU.sv
soc/core/cvw_cache/cachefsm.sv
soc/core/cvw_cache/cacheway.sv
soc/core/cvw_cache/cache.sv
soc/core/cvw_cache/buscachefsm.sv
soc/core/cvw_cache/ahbcacheinterface.sv
soc/core/cvw_cache/cvw_ahb_to_memout.sv
soc/core/cvw_cache/cvw_core_adapter.sv
soc/core/cvw_cache/cvw_cache_wrap.sv
# AXI egress used by cvw_icache_wrap (CVW_ICACHE)
soc/core/l2_cache_outport_32.v
soc/core/cvw_cache/cvw_icache_wrap.sv
soc/axi2wb_bridge/skidbuffer.v
soc/axi2wb_bridge/sfifo.v
soc/axi2wb_bridge/axi_addr.v
soc/axi2wb_bridge/aximrd2wbsp.v
soc/axi2wb_bridge/aximwr2wbsp.v
soc/axi2wb_bridge/wbarbiter.v
soc/axi2wb_bridge/axim2wbsp.v
soc/io_mux.sv
# ---- DMA (docs/DMA_INTEGRATION_PLAN.md): compiled always, instantiated only with DMA_EN ----
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_intf.sv
soc/dma/deps/pulp_axi_stream/axi_stream_intf.sv
soc/dma/deps/opentitan/prim_util_pkg.sv
soc/dma/deps/opentitan/top_pkg.sv
soc/dma/deps/opentitan/prim_mubi_pkg.sv
soc/dma/deps/opentitan/prim_secded_pkg.sv
soc/dma/deps/opentitan/tlul_pkg.sv
soc/dma/deps/opentitan/prim_subreg_pkg.sv
soc/dma/rtl/dma_pkg.sv
soc/dma/rtl/dma_reg_pkg.sv
soc/dma/deps/opentitan/top_racl_pkg.sv
soc/dma/deps/opentitan/prim_alert_pkg.sv
soc/dma/rtl/dma.sv
soc/dma/rtl/dma_axi_datapath.sv
soc/dma/rtl/dma_axi_lite_csr_adapter.sv
soc/dma/rtl/dma_reg_top.sv
soc/dma/deps/opentitan/prim_alert_sender.sv
soc/dma/deps/opentitan/prim_buf.sv
soc/dma/deps/opentitan/prim_diff_decode.sv
soc/dma/deps/opentitan/prim_flop.sv
soc/dma/deps/opentitan/prim_flop_2sync.sv
soc/dma/deps/opentitan/prim_flop_en.sv
soc/dma/deps/opentitan/prim_intr_hw.sv
soc/dma/deps/opentitan/prim_onehot_check.sv
soc/dma/deps/opentitan/prim_reg_we_check.sv
soc/dma/deps/opentitan/prim_sec_anchor_buf.sv
soc/dma/deps/opentitan/prim_sec_anchor_flop.sv
soc/dma/deps/opentitan/prim_sparse_fsm_flop.sv
soc/dma/deps/opentitan/prim_subreg.sv
soc/dma/deps/opentitan/prim_subreg_arb.sv
soc/dma/deps/opentitan/prim_subreg_ext.sv
soc/dma/deps/opentitan/prim_xnor2.sv
soc/dma/dma_lite_bridge.sv
soc/dma/dma_wrap.sv
# ---- LiteSDCard (src/soc/sdcard): compiled always, instantiated only with SDCARD_EN ----
soc/sdcard/litesdcard_core.v
soc/sdcard/sdcard_wrap.sv
# SD card model, simulation only (instantiated in soc_top under SDCARD_EN, `ifndef SYNTHESIS)
+incdir+../verif/sdcard/model
../verif/sdcard/model/sd_common.v
../verif/sdcard/model/sd_phy.v
../verif/sdcard/model/sd_link.v
../verif/sdcard/model/sd_emulator.v
../verif/sdcard/model/sd_card_native_model.sv
soc/soc_top.sv
tb/core_logger.sv
tb/axi_behavioral_mem.sv
tb/tb_mig_top.sv
+define+LSU_QUEUELESS=1
+define+DFAULT_ATTRIB_FIX
+define+IMMU_PMP_TLBMISS_Q=1
