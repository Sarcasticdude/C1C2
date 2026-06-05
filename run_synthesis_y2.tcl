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
set OUT_DIR   $SRC_DIR/vivado_synth_output_a7100t
file mkdir $OUT_DIR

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
set SBEAT_FILL 0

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
if {[info exists ::ILA_BUILD] && $::ILA_BUILD} { lappend DEFINES ILA_ICACHE=1 }
# DCACHE_2WAY: cut dcache 4->2 ways (frees ~6 BRAM tiles) so the icache ILA fits.
# DIAGNOSTIC ONLY (with the ILA build); production stays 4-way. dcache is not
# exercised by the icache sled test, so 2-way is safe for the diagnostic.
if {[info exists ::ILA_BUILD] && $::ILA_BUILD} { lappend DEFINES DCACHE_2WAY=1 }
# ICACHE_CAP: shadow-register capture of the icache burst fetch (FFs, no BRAM),
# read via the debug bridge at 0x9000_00xx. Diagnostic for bug #4. Set by
# run_cap_build.tcl via ::CAP_BUILD. OFF for production.
if {[info exists ::CAP_BUILD] && $::CAP_BUILD} { lappend DEFINES ICACHE_CAP=1 }
# ICACHE_NOHIT: force the icache to always miss (every fetch refills from DRAM).
# bug#4 bring-up test/workaround. Set by run_cap_build.tcl via ::CAP_BUILD.
if {[info exists ::CAP_BUILD] && $::CAP_BUILD} { lappend DEFINES ICACHE_NOHIT=1 }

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
