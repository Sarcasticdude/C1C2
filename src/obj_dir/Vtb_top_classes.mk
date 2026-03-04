# Verilated -*- Makefile -*-
# DESCRIPTION: Verilator output: Make include file with class lists
#
# This file lists generated Verilated files, for including in higher level makefiles.
# See Vtb_top.mk for the caller.

### Switches...
# C11 constructs required?  0/1 (always on now)
VM_C11 = 1
# Timing enabled?  0/1
VM_TIMING = 1
# Coverage output mode?  0/1 (from --coverage)
VM_COVERAGE = 0
# Parallel builds?  0/1 (from --output-split)
VM_PARALLEL_BUILDS = 1
# Tracing output mode?  0/1 (from --trace/--trace-fst)
VM_TRACE = 1
# Tracing output mode in VCD format?  0/1 (from --trace)
VM_TRACE_VCD = 1
# Tracing output mode in FST format?  0/1 (from --trace-fst)
VM_TRACE_FST = 0

### Object file lists...
# Generated module classes, fast-path, compile with highest optimization
VM_CLASSES_FAST += \
	Vtb_top \
	Vtb_top___024root__DepSet_h7f86b803__0 \
	Vtb_top___024root__DepSet_h9ad02603__0 \
	Vtb_top_tb_top__DepSet_h54936347__0 \
	Vtb_top_tb_top__DepSet_hbfdbe147__0 \
	Vtb_top_soc_top__Pz1_D1000_I4000__DepSet_h2abc4677__0 \
	Vtb_top_soc_top__Pz1_D1000_I4000__DepSet_h45fb0477__0 \
	Vtb_top_uart_top__DepSet_hd620db07__0 \
	Vtb_top_rv64imac_top__Pz1_D1000_I4000__DepSet_haffa7a75__0 \
	Vtb_top_l2_cache_32__DepSet_hade0e404__0 \
	Vtb_top_data_path__Pz1_D1000_I4000__DepSet_h0dba1b01__0 \
	Vtb_top_data_path__Pz1_D1000_I4000__DepSet_h0dba1b01__1 \
	Vtb_top_data_path__Pz1_D1000_I4000__DepSet_h68f4c901__0 \
	Vtb_top_l2_cache__DepSet_h092fd6f2__0 \
	Vtb_top_l2_cache_core_32_vipt__DepSet_h2b7d3885__0 \
	Vtb_top_l2_cache_core_32_vipt__DepSet_h4639a685__0 \
	Vtb_top_axi_demux__pi2__DepSet_h269aac6f__0 \
	Vtb_top_axi_demux__pi2__DepSet_h5da58ab1__0 \
	Vtb_top_axi_demux__pi2__DepSet_h51d41a6f__0 \
	Vtb_top_axi_demux__pi2__DepSet_h05bd1831__0 \
	Vtb_top_axi_mux__pi4__DepSet_hb16330ef__0 \
	Vtb_top_axi_mux__pi4__DepSet_hdc2baeef__0 \
	Vtb_top_l2_cache_data_ram_32__DepSet_hf1d4716c__0 \
	Vtb_top_l2_cache_tag_ram_32__DepSet_h1104c64d__0 \
	Vtb_top_l2_cache_tag_ram_32__DepSet_h7c52844d__0 \
	Vtb_top_l2_cache_core_vipt__DepSet_hd3bffe63__0 \
	Vtb_top_l2_cache_core_vipt__DepSet_h3ef76c63__0 \
	Vtb_top_pmpchecker__Pz1__DepSet_hab60c25f__0 \
	Vtb_top_pmpchecker__Pz1__DepSet_hc62e805f__0 \
	Vtb_top_axi_demux_id_counters__pi6__DepSet_hafa1e203__0 \
	Vtb_top_l2_cache_data_ram__DepSet_h6ec58018__0 \
	Vtb_top_l2_cache_tag_ram__DepSet_h4c3ee407__0 \
	Vtb_top_tlbram__Pz1_T20__DepSet_haeafc998__0 \
	Vtb_top_tlbram__Pz1_T20__DepSet_hc9e77798__0 \
	Vtb_top_tlbcamline__Pz1_K34_S9__DepSet_ha3ce0c63__0 \
	Vtb_top__main \

# Generated module classes, non-fast-path, compile with low/medium optimization
VM_CLASSES_SLOW += \
	Vtb_top__ConstPool_0 \
	Vtb_top___024root__Slow \
	Vtb_top___024root__DepSet_h7f86b803__0__Slow \
	Vtb_top___024root__DepSet_h9ad02603__0__Slow \
	Vtb_top_tb_top__Slow \
	Vtb_top_tb_top__DepSet_h54936347__0__Slow \
	Vtb_top_tb_top__DepSet_hbfdbe147__0__Slow \
	Vtb_top___024unit__Slow \
	Vtb_top___024unit__DepSet_hba4cee98__0__Slow \
	Vtb_top_soc_top__Pz1_D1000_I4000__Slow \
	Vtb_top_soc_top__Pz1_D1000_I4000__DepSet_h2abc4677__0__Slow \
	Vtb_top_soc_top__Pz1_D1000_I4000__DepSet_h45fb0477__0__Slow \
	Vtb_top_uart_top__Slow \
	Vtb_top_uart_top__DepSet_h416e8907__0__Slow \
	Vtb_top_rv64imac_top__Pz1_D1000_I4000__Slow \
	Vtb_top_rv64imac_top__Pz1_D1000_I4000__DepSet_haffa7a75__0__Slow \
	Vtb_top_rv64imac_top__Pz1_D1000_I4000__DepSet_hcab4e875__0__Slow \
	Vtb_top_l2_cache_32__Slow \
	Vtb_top_l2_cache_32__DepSet_hc8ae6204__0__Slow \
	Vtb_top_data_path__Pz1_D1000_I4000__Slow \
	Vtb_top_data_path__Pz1_D1000_I4000__DepSet_h0dba1b01__0__Slow \
	Vtb_top_data_path__Pz1_D1000_I4000__DepSet_h0dba1b01__1__Slow \
	Vtb_top_data_path__Pz1_D1000_I4000__DepSet_h68f4c901__0__Slow \
	Vtb_top_l2_cache__Slow \
	Vtb_top_l2_cache__DepSet_h646794f2__0__Slow \
	Vtb_top_l2_cache_core_32_vipt__Slow \
	Vtb_top_l2_cache_core_32_vipt__DepSet_h2b7d3885__0__Slow \
	Vtb_top_l2_cache_core_32_vipt__DepSet_h4639a685__0__Slow \
	Vtb_top_axi_demux__pi2__Slow \
	Vtb_top_axi_demux__pi2__DepSet_h5da58ab1__0__Slow \
	Vtb_top_axi_demux__pi2__DepSet_h51d41a6f__0__Slow \
	Vtb_top_axi_mux__pi4__Slow \
	Vtb_top_axi_mux__pi4__DepSet_hb16330ef__0__Slow \
	Vtb_top_axi_mux__pi4__DepSet_hdc2baeef__0__Slow \
	Vtb_top_l2_cache_data_ram_32__Slow \
	Vtb_top_l2_cache_data_ram_32__DepSet_h1ca2ef6c__0__Slow \
	Vtb_top_l2_cache_tag_ram_32__Slow \
	Vtb_top_l2_cache_tag_ram_32__DepSet_h7c52844d__0__Slow \
	Vtb_top_l2_cache_core_vipt__Slow \
	Vtb_top_l2_cache_core_vipt__DepSet_hd3bffe63__0__Slow \
	Vtb_top_l2_cache_core_vipt__DepSet_h3ef76c63__0__Slow \
	Vtb_top_pmpchecker__Pz1__Slow \
	Vtb_top_pmpchecker__Pz1__DepSet_hc62e805f__0__Slow \
	Vtb_top_axi_demux_id_counters__pi6__Slow \
	Vtb_top_axi_demux_id_counters__pi6__DepSet_hafa1e203__0__Slow \
	Vtb_top_axi_demux_id_counters__pi6__DepSet_hcaed6003__0__Slow \
	Vtb_top_l2_cache_data_ram__Slow \
	Vtb_top_l2_cache_data_ram__DepSet_h89913e18__0__Slow \
	Vtb_top_l2_cache_tag_ram__Slow \
	Vtb_top_l2_cache_tag_ram__DepSet_ha7786207__0__Slow \
	Vtb_top_tlbram__Pz1_T20__Slow \
	Vtb_top_tlbram__Pz1_T20__DepSet_haeafc998__0__Slow \
	Vtb_top_tlbram__Pz1_T20__DepSet_hc9e77798__0__Slow \
	Vtb_top_tlbcamline__Pz1_K34_S9__Slow \
	Vtb_top_tlbcamline__Pz1_K34_S9__DepSet_hce88ba63__0__Slow \

# Generated support classes, fast-path, compile with highest optimization
VM_SUPPORT_FAST += \
	Vtb_top__Dpi \
	Vtb_top__Trace__0 \
	Vtb_top__Trace__1 \
	Vtb_top__Trace__2 \
	Vtb_top__Trace__3 \

# Generated support classes, non-fast-path, compile with low/medium optimization
VM_SUPPORT_SLOW += \
	Vtb_top__Syms \
	Vtb_top__Trace__0__Slow \
	Vtb_top__TraceDecls__0__Slow \
	Vtb_top__Trace__1__Slow \
	Vtb_top__Trace__2__Slow \
	Vtb_top__Trace__3__Slow \
	Vtb_top__Trace__4__Slow \

# Global classes, need linked once per executable, fast-path, compile with highest optimization
VM_GLOBAL_FAST += \
	verilated \
	verilated_dpi \
	verilated_vcd_c \
	verilated_timing \
	verilated_threads \

# Global classes, need linked once per executable, non-fast-path, compile with low/medium optimization
VM_GLOBAL_SLOW += \


# Verilated -*- Makefile -*-
