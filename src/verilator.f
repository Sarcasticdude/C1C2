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
+define+tracer
# SIM_DEBUG disabled: tb_mig_top SIM_DEBUG block has bitwise ops on unpacked
# rob_entries[] arrays that Verilator codegens as VlUnpacked &/~.
+define+USE_MIG_DDR2
+define+BEHAVIORAL_DDR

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
