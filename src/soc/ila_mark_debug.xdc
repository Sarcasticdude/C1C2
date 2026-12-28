## ila_mark_debug.xdc — MARK_DEBUG attrs for hw021_clean_ila combined ILA
##
## 2026-06-08: prior ILA insertions (v1/v2/v3 of hw020_clean variants) found
## only `core_halted` post-opt because the warning-clean RTL had no MARK_DEBUG
## attrs on debug-of-interest nets and opt_design folded them away. This XDC
## adds MARK_DEBUG=TRUE on the target nets via XDC API (no RTL edits — keeps
## DO-NOT-REGRESS clean), applied at synth time so opt_design preserves them.

# --- Reset chain (silicon Fix B verification 2026-06-08) ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*y2_core_rst_sync_reg*/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*init_calib_complete_w*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*mmcm_locked_w*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*ui_clk_sync_rst_w*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier core_reset_n]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier core_halted]
# --- ADDED 2026-06-08 for Fix B: CPU_RESETN + sync-chain visibility ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier CPU_RESETN]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier sys_rst_w]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier y2_mig_rst_n]
# Probe each stage of the 6-bit sync chain separately to see propagation
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {y2_core_rst_sync_reg[0]/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {y2_core_rst_sync_reg[1]/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {y2_core_rst_sync_reg[2]/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {y2_core_rst_sync_reg[3]/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {y2_core_rst_sync_reg[4]/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {y2_core_rst_sync_reg[5]/Q}]

# --- Commit anchor ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*reg_file_inst*/reg_write*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*reg_file_inst*/waddr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*reg_file_inst*/wdata*}]

# --- Pipeline stalls (the DEEP-B finding signals) ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/atomic_unit_stall*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/rob_stall_id*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/lsu_stall*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/load_hazard*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/branch_hazard*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/mul_hazard*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/div_hazard*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/icache_stall_pc*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/trap*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/trap_ret*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*controller_inst/pipeline_controller_inst/stall_pipl*}]

# --- CSRs (key trap/MMU state) ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*csr_file_inst/priv_lvl_reg*/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*csr_file_inst/mcause_reg*/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*csr_file_inst/mepc_reg*/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*csr_file_inst/mtval_reg*/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*csr_file_inst/satp_reg*/Q}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*csr_file_inst/mstatus_reg*/Q}]

# --- LSU AXI handshake (DEEP-A had all valids=0 — repeat to confirm) ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_awvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_awready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_awaddr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_wvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_wready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_bvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_bready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_arvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_arready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_araddr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_rvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*dcache_axi_rready*}]

# --- AAC stall (the FSM that asserts atomic_unit_stall) ---
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*atomic_access_controller*state*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*atomic_access_controller*stall_mem*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*aac_stall*}]

# --- MMIO STORE PATH (2026-06-11): core uncached_axi OUT + UART1 wb IN ---
# Localize where the running-core uncached MMIO store drops on silicon (works in
# every sim AND on the DM path). Probe the core AXI master, the APB bus and the UART input.
# AXI OUTPUT (core uncached_axi master — does the store FIRE here?):
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_awvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_awready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_awaddr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_wvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_wready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_wdata*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_wstrb*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_bvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_bready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_arvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_araddr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_rvalid*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uncached_axi_rdata*}]
# APB BUS (2026-10-07: replaced axim2wbsp + wb_intercon) -- does the access reach
# the peripheral bus, and with which address/data? Plan §8.6 ILA set.
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*apb_psel*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*apb_penable*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*apb_pready*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*apb_pwrite*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*apb_paddr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*apb_pwdata*}]
# UART1 INPUT (classic Wishbone into the UART -- does the store ARRIVE here?):
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uart1_wb_stb*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uart1_wb_we*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uart1_wb_adr*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uart1_wb_dat_o*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*uart1_wb_ack*}]
puts "  MMIO store path: uncached_axi OUT (13) + APB bus (6) + UART1 wb IN (5)"

# --- UC-FSM GATE INTERNALS (2026-06-12): WHERE inside the core does the store die? ---
# Store->AXI gate (data_path.sv:2142): uncached_wr_req = ~sel_hptw & mem_write_mem &
#   ~DTLBMissM & ~is_dcacheable & ~uc_done_q  -> UC FSM leaves IDLE -> uc_awvalid_q -> awvalid.
# Probe every gate so we SEE which one kills the store (is_dcacheable mis-route to dcache,
# DTLBMissM, sel_hptw hijack, or uc_done_q stuck re-fire gate).
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/mem_write_mem*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/is_dcacheable*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/DTLBMissM*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/sel_hptw*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/uc_done_q*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/uncached_wr_req*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/uncached_rd_req*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/uc_state_q*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/uc_fire_now*}]
set_property MARK_DEBUG TRUE [get_nets -quiet -hier {*data_path_inst/uc_ack_q*}]
puts "  UC-FSM gates: mem_write_mem,is_dcacheable,DTLBMissM,sel_hptw,uc_done_q,uncached_wr_req,uc_state_q,uc_fire_now,uc_ack_q"

# Diagnostic: print how many nets matched (will be in synth log)
puts "INFO: ila_mark_debug.xdc applied — marked debug nets:"
puts "  reset chain (5 patterns)"
puts "  commit (3 patterns)"
puts "  pipeline_controller stalls (11 patterns)"
puts "  CSRs (6 patterns)"
puts "  dcache AXI (12 patterns)"
puts "  AAC (3 patterns)"
