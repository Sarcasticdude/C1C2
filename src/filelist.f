# Filelist for VCS simulation

# Compilation Flags
-timescale=1ns/10ps
-sverilog

# Include paths for PULP AXI 
+incdir+soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/include

#+define+PD_BUILD
#+define+SG
#+define+BOOT
+define+VCS_SIM   
// +define+USE_SRAM
+define+tracer
+define+crypto
+define+pqc


# lib that many module accesses should be compiled first
soc/core/lib.sv
soc/debug/debug_pkg.sv

# Core files
soc/core/alignment_units.sv
soc/core/alu_control.sv
soc/core/mul_unit.sv
soc/core/mul_64.sv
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
soc/core/atomic_access_controller.sv
soc/core/exception_encoder.sv
soc/core/crypto/crypto_bitmanip_lib.sv
soc/core/crypto/aes_unit.sv   
soc/core/crypto/crypto_unit.sv
soc/core/pqc/adder_16x16.v  
soc/core/pqc/sub_32x32.v
soc/core/pqc/multiplier_16x16.v 
soc/core/pqc/montgomery.sv  
soc/core/pqc/pqc_top.sv  
soc/core/alu.sv

#Config files for mmu
// soc/core/shared/BranchPredictorType.vh
soc/core/cvw.sv
// soc/core/rv64gc/config.vh
// soc/core/shared/config-shared.vh
// soc/core/shared/parameter-defs.vh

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

#Mem modules for mmu
// /home/icdesign/cvw-main/src/generic/mem/ram1p1rwbe.sv
// /home/icdesign/cvw-main/src/generic/mem/ram1p1rwbe_64x22.sv
// /home/icdesign/cvw-main/src/generic/mem/ram1p1rwbe_64x44.sv
// /home/icdesign/cvw-main/src/generic/mem/ram1p1rwbe_64x128.sv
// /home/icdesign/cvw-main/src/generic/mem/ram1p1rwe.sv
// /home/icdesign/cvw-main/src/generic/mem/ram2p1r1wbe.sv
// /home/icdesign/cvw-main/src/generic/mem/ram2p1r1wbe_64x32.sv
// /home/icdesign/cvw-main/src/generic/mem/ram2p1r1wbe_128x64.sv
// /home/icdesign/cvw-main/src/generic/mem/ram2p1r1wbe_1024x36.sv
// /home/icdesign/cvw-main/src/generic/mem/ram2p1r1wbe_1024x68.sv
// /home/icdesign/cvw-main/src/generic/mem/ram2p1r1wbe_2048x64.sv
// /home/icdesign/cvw-main/src/generic/mem/rom1p1r.sv
// /home/icdesign/cvw-main/src/generic/mem/rom1p1r_128x32.sv
// /home/icdesign/cvw-main/src/generic/mem/rom1p1r_128x64.sv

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


soc/core/data_path.sv
soc/core/control_unit.sv
soc/core/core_dbg_fsm.sv
soc/core/rv32i_top.sv

# Wishbone interconnect files
soc/WishboneInterconnect/wb_intercon_1.2.2-r1/wb_mux.v
soc/WishboneInterconnect/wb_intercon.sv
soc/WishboneInterconnect/wishbone_controller.sv

# PULP AXI Crossbar files (for D-cache interconnect)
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

# rv32i soc top
soc/io_mux.sv
soc/rv32i_soc.sv

# pad library and top module file 
pads/top_rv32i_soc.sv

# Testbench files

tb/core_logger.sv
rv32i_soc_tb.sv


# Optionally, include any other files you want for the simulation.
