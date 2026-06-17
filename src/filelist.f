# =============================================================================
# filelist.f — VCS filelist for Concordia-2 SoC with MIG DDR2
# =============================================================================
# Compile order: xeclib primitives -> MIG RTL -> DDR2 model -> glbl ->
#                SoC packages/libs -> SoC RTL -> testbench
# =============================================================================

# ---- Compilation Flags ----
-timescale=1ps/100fs
-sverilog
+v2k

# ---- Include paths ----
+incdir+soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/include
+incdir+soc/mig_7series_0/mig_7series_0/example_design/sim

# ---- Defines ----
+define+VCS_SIM
+define+USE_MIG_DDR2
+define+DBG_AXI_MEM
+define+tracer
# +define+crypto   # disabled — matches 100T FPGA build (AES/PQC removed to fit LUTs)
# +define+pqc      # disabled — matches 100T FPGA build
+define+x1Gb
+define+MAX_MEM_ASSOC
+define+sg25E
+define+x16

# =============================================================================
# SECTION 1: Xilinx simulation primitives (Vivado unisims — full behavioral)
# =============================================================================
# Use Vivado unisims (behavioral models) instead of xeclib (formal stubs).
# xeclib PLLE2_ADV/MMCME2_ADV are empty black-boxes that never produce clocks
# or LOCKED — causing ui_clk to stay X and the simulation to hang.
# The retarget library provides IBUFGDS → IBUFDS wrapper (not in unisims).
-y /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/verilog/src/unisims
-y /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/verilog/src/retarget
+libext+.v

# SecureIP encrypted models required by unisims PHY_CONTROL, PHASER_IN_PHY,
# PHASER_OUT_PHY, IN_FIFO, OUT_FIFO (SIP_*), ISERDESE2 (B_ISERDESE2),
# OSERDESE2 (B_OSERDESE2)
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/phy_control/phy_control_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/phy_control/phy_control_002.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/phaser_in/phaser_in_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/phaser_in/phaser_in_002.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/phaser_out/phaser_out_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/phaser_out/phaser_out_002.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/in_fifo/in_fifo_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/in_fifo/in_fifo_002.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/out_fifo/out_fifo_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/out_fifo/out_fifo_002.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/iserdese2/iserdese2_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/iserdese2/iserdese2_002.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/oserdese2/oserdese2_001.vp
-v /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/secureip/oserdese2/oserdese2_002.vp

# =============================================================================
# SECTION 2: MIG 7-Series user_design RTL (sub-modules first, top last)
# =============================================================================
# -- clocking --
soc/mig_7series_0/mig_7series_0/user_design/rtl/clocking/mig_7series_v4_1_clk_ibuf.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/clocking/mig_7series_v4_1_infrastructure.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/clocking/mig_7series_v4_1_iodelay_ctrl.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/clocking/mig_7series_v4_1_tempmon.v
# -- controller --
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_arb_mux.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_arb_row_col.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_arb_select.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_bank_cntrl.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_bank_common.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_bank_compare.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_bank_mach.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_bank_queue.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_bank_state.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_col_mach.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_mc.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_rank_cntrl.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_rank_common.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_rank_mach.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/controller/mig_7series_v4_1_round_robin_arb.v
# -- ecc --
soc/mig_7series_0/mig_7series_0/user_design/rtl/ecc/mig_7series_v4_1_ecc_buf.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ecc/mig_7series_v4_1_ecc_dec_fix.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ecc/mig_7series_v4_1_ecc_gen.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ecc/mig_7series_v4_1_ecc_merge_enc.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ecc/mig_7series_v4_1_fi_xor.v
# -- ip_top --
soc/mig_7series_0/mig_7series_0/user_design/rtl/ip_top/mig_7series_v4_1_memc_ui_top_axi.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ip_top/mig_7series_v4_1_mem_intfc.v
# -- phy --
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_byte_group_io.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_byte_lane.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_calib_top.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_if_post_fifo.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_mc_phy.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_mc_phy_wrapper.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_of_pre_fifo.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_4lanes.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ck_addr_cmd_delay.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_dqs_found_cal.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_dqs_found_cal_hr.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_init.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_cntlr.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_data.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_edge.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_lim.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_mux.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_po_cntlr.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_ocd_samp.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_oclkdelay_cal.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_prbs_rdlvl.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_rdlvl.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_tempmon.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_top.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_wrcal.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_wrlvl.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_phy_wrlvl_off_delay.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_ddr_prbs_gen.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_poc_cc.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_poc_edge_store.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_poc_meta.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_poc_pd.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_poc_tap_base.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/phy/mig_7series_v4_1_poc_top.v
# -- ui --
soc/mig_7series_0/mig_7series_0/user_design/rtl/ui/mig_7series_v4_1_ui_cmd.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ui/mig_7series_v4_1_ui_rd_data.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ui/mig_7series_v4_1_ui_top.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/ui/mig_7series_v4_1_ui_wr_data.v
# -- axi --
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_ctrl_addr_decode.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_ctrl_read.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_ctrl_reg.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_ctrl_reg_bank.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_ctrl_top.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_ctrl_write.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_ar_channel.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_aw_channel.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_b_channel.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_cmd_arbiter.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_cmd_fsm.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_cmd_translator.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_fifo.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_incr_cmd.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_r_channel.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_simple_fifo.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_w_channel.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_wrap_cmd.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_axi_mc_wr_cmd_fsm.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_a_upsizer.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_axi_register_slice.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_axi_upsizer.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_axic_register_slice.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_carry_and.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_carry_latch_and.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_carry_latch_or.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_carry_or.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_command_fifo.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_comparator.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_comparator_sel.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_comparator_sel_static.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_r_upsizer.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/axi/mig_7series_v4_1_ddr_w_upsizer.v
# -- MIG top wrappers (simulation version) --
soc/mig_7series_0/mig_7series_0/user_design/rtl/mig_7series_0.v
soc/mig_7series_0/mig_7series_0/user_design/rtl/mig_7series_0_mig_sim.v

# =============================================================================
# SECTION 3: DDR2 model, wiredly, and Vivado glbl
# =============================================================================
soc/mig_7series_0/mig_7series_0/example_design/sim/wiredly.v
soc/mig_7series_0/mig_7series_0/example_design/sim/ddr2_model.v
/opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/verilog/src/glbl.v

# =============================================================================
# SECTION 4: SoC packages and libraries (must be compiled first)
# =============================================================================
soc/core/lib.sv
soc/debug/debug_pkg.sv
soc/core/cvw.sv

#Supporting fils for MMU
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

#flop modules for MMU
soc/core/generic/flop/flop.sv
soc/core/generic/flop/flopen.sv
soc/core/generic/flop/flopenl.sv
soc/core/generic/flop/flopenr.sv
soc/core/generic/flop/flopenrc.sv
soc/core/generic/flop/flopr.sv
soc/core/generic/flop/synchronizer.sv

#TLB files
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
soc/core/lsu/amo_unit.sv
soc/core/lsu/load_bsel_decoder.sv
soc/core/lsu/load_unit.sv
soc/core/lsu/store_unit.sv
soc/core/lsu/lsu_controller.sv
soc/core/lsu/lsu.sv
soc/core/exception_encoder.sv
soc/core/crypto/crypto_bitmanip_lib.sv   # keep: alu.sv unconditionally instantiates clmul/xperm/zip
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

# AXI-to-Wishbone bridge (ZipCPU wb2axip)
soc/axi2wb_bridge/skidbuffer.v
soc/axi2wb_bridge/sfifo.v
soc/axi2wb_bridge/axi_addr.v
soc/axi2wb_bridge/aximrd2wbsp.v
soc/axi2wb_bridge/aximwr2wbsp.v
soc/axi2wb_bridge/wbarbiter.v
soc/axi2wb_bridge/axim2wbsp.v

# PULP AXI Crossbar files (for D-cache interconnect)
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_pkg.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/cf_math_pkg.sv
soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_intf.sv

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
// DUT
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

# sram
# verilog model for simulation
soc/core/sram_32k_wrapper.sv

# spi-flash model for simulation

# system verilog models for prototyping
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

# soc top
soc/io_mux.sv
soc/soc_top.sv

# pad library and top module file
pads/soc_pad_top.sv

# Testbench files

tb/core_logger.sv
tb/tb_mig_top.sv
tb/axi_behavioral_mem.sv


# Optionally, include any other files you want for the simulation.
