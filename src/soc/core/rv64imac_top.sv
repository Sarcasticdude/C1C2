module rv64imac_top import cvw::*; #(
    parameter cvw_t P,
    parameter DMEM_DEPTH = 1024, 
    parameter IMEM_DEPTH = 1024
)(
    input logic clk, 
    input logic reset_n,

    // memory bus (changed addr and data to 64 bits wide!)
    output logic [63:0] mem_addr_mem, 
    output logic [63:0] mem_wdata_mem, 
    output logic mem_write_mem, 
    output logic [2:0] mem_op_mem,
    input logic [63:0] mem_rdata_mem,
    output logic mem_read_mem,
    output logic [7:0] mem_wsel_mem,
    input logic mem_ack_mem,
    input logic mem_err_mem,


    // inst mem access (current_pc changed to 64 bits!)
    output logic [63:0] current_pc,         
    input logic [31:0] inst,

    // stall signal from wishbone 
    input logic stall_pipl,

    `ifndef PD_BUILD
        `ifndef USE_SRAM
        output   if_id_reg_en,
        `endif
    `endif

    // timer interrupt from the clint
    input logic timer_irq,
    input logic [63:0] mtime_i,   // CLINT mtime for the time CSR (rdtime)
    input logic m_external_irq,
    input logic s_external_irq,
    input logic msip_out,

    // Debug Signals 
    output logic core_resumeack,
    output logic core_running,
    output logic core_halted,

    input  logic dbg_haltreq,
    input  logic dbg_resumereq,

    // di, do changed to 64 bits wide!
    input  logic        dbg_ar_en,
    input  logic        dbg_ar_wr,
    input  logic [15:0] dbg_ar_ad,
    output logic [63:0] dbg_ar_di,
    output logic        dbg_ar_done,
    input  logic [63:0] dbg_ar_do,

    // --------------------------------------------------------
    // D-CACHE AXI MASTER INTERFACE (passed through to SoC)
    // --------------------------------------------------------
    // AXI Write Address Channel
    output logic         dcache_axi_awvalid_o,
    input  logic         dcache_axi_awready_i,
    output logic [31:0]  dcache_axi_awaddr_o,
    output logic [3:0]   dcache_axi_awid_o,
    output logic [7:0]   dcache_axi_awlen_o,
    output logic [1:0]   dcache_axi_awburst_o,
    // AXI Write Data Channel
    output logic         dcache_axi_wvalid_o,
    input  logic         dcache_axi_wready_i,
    output logic [63:0]  dcache_axi_wdata_o,
    output logic [7:0]   dcache_axi_wstrb_o,
    output logic         dcache_axi_wlast_o,
    // AXI Write Response Channel
    input  logic         dcache_axi_bvalid_i,
    output logic         dcache_axi_bready_o,
    input  logic [1:0]   dcache_axi_bresp_i,
    input  logic [3:0]   dcache_axi_bid_i,
    // AXI Read Address Channel
    output logic         dcache_axi_arvalid_o,
    input  logic         dcache_axi_arready_i,
    output logic [31:0]  dcache_axi_araddr_o,
    output logic [3:0]   dcache_axi_arid_o,
    output logic [7:0]   dcache_axi_arlen_o,
    output logic [1:0]   dcache_axi_arburst_o,
    // AXI Read Data Channel
    input  logic         dcache_axi_rvalid_i,
    output logic         dcache_axi_rready_o,
    input  logic [63:0]  dcache_axi_rdata_i,
    input  logic [1:0]   dcache_axi_rresp_i,
    input  logic [3:0]   dcache_axi_rid_i,
    input  logic         dcache_axi_rlast_i,

    // --------------------------------------------------------
    // I-CACHE AXI MASTER INTERFACE (read-only, passed through to SoC)
    // --------------------------------------------------------
    // AXI Read Address Channel
    output logic         icache_axi_arvalid_o,
    input  logic         icache_axi_arready_i,
    output logic [31:0]  icache_axi_araddr_o,
    output logic [3:0]   icache_axi_arid_o,
    output logic [7:0]   icache_axi_arlen_o,
    output logic [1:0]   icache_axi_arburst_o,
    // AXI Read Data Channel
    input  logic         icache_axi_rvalid_i,
    output logic         icache_axi_rready_o,
    input  logic [63:0]  icache_axi_rdata_i,
    input  logic [1:0]   icache_axi_rresp_i,
    input  logic [3:0]   icache_axi_rid_i,
    input  logic         icache_axi_rlast_i,

    // --------------------------------------------------------
    // UNCACHED AXI MASTER INTERFACE (peripheral bypass D-cache)
    // --------------------------------------------------------
    // AXI Write Address Channel
    output logic         uncached_axi_awvalid_o,
    input  logic         uncached_axi_awready_i,
    output logic [31:0]  uncached_axi_awaddr_o,
    output logic [3:0]   uncached_axi_awid_o,
    output logic [7:0]   uncached_axi_awlen_o,
    output logic [1:0]   uncached_axi_awburst_o,
`ifdef UC_AXSIZE_REAL
    output logic [2:0]   uncached_axi_awsize_o, // AUDIT-FIX MP4
`endif
    // AXI Write Data Channel
    output logic         uncached_axi_wvalid_o,
    input  logic         uncached_axi_wready_i,
    output logic [63:0]  uncached_axi_wdata_o,
    output logic [7:0]   uncached_axi_wstrb_o,
    output logic         uncached_axi_wlast_o,
    // AXI Write Response Channel
    input  logic         uncached_axi_bvalid_i,
    output logic         uncached_axi_bready_o,
    input  logic [1:0]   uncached_axi_bresp_i,
    input  logic [3:0]   uncached_axi_bid_i,
    // AXI Read Address Channel
    output logic         uncached_axi_arvalid_o,
    input  logic         uncached_axi_arready_i,
    output logic [31:0]  uncached_axi_araddr_o,
    output logic [3:0]   uncached_axi_arid_o,
    output logic [7:0]   uncached_axi_arlen_o,
    output logic [1:0]   uncached_axi_arburst_o,
`ifdef UC_AXSIZE_REAL
    output logic [2:0]   uncached_axi_arsize_o, // AUDIT-FIX MP4
`endif
    // AXI Read Data Channel
    input  logic         uncached_axi_rvalid_i,
    output logic         uncached_axi_rready_o,
    input  logic [63:0]  uncached_axi_rdata_i,
    input  logic [1:0]   uncached_axi_rresp_i,
    input  logic [3:0]   uncached_axi_rid_i,
    input  logic         uncached_axi_rlast_i
`ifdef ICACHE_CAP
    ,output logic [31:0] dbg_icache_rdata   // icache cache OUTPUT (post-extraction)
    ,output logic        dbg_icache_ack     // icache data valid
    // Internal I-cache lookup observability (from u_icache), 2026-06-16 diag
    ,output logic [31:0] dbg_ic_idx         // inport_addr_m_q (registered req addr)
    ,output logic [31:0] dbg_ic_dramaddr    // data_addr_m_r (data-RAM read index)
    ,output logic [31:0] dbg_ic_tag         // req_addr_tag_cmp_m_w (tag compared)
    ,output logic [31:0] dbg_ic_hitway      // {tag3..0_hit, replace_way_q, hit_any}
    // Core instruction-fetch FSM observability (2026-06-16 stale-ACK/redirect diag)
    ,output logic [31:0] dbg_outstanding    // outstanding_addr_q (issued fetch addr)
    // dbg_fetchst bit layout:
    //   [6:5] = ic_state_q (0=IC_IDLE,1=IC_WAIT_ACCEPT,2=IC_WAIT_ACK)
    //   [4]   = redirect_pending_q
    //   [3]   = redirect_active (redirect_pending_q || redirect_now)
    //   [2]   = redirect_now
    //   [1]   = icache_ack
    //   [0]   = icache_accept
    ,output logic [31:0] dbg_fetchst         // packed fetch-FSM state, see layout above
`endif
`ifdef HPTWPROBE
    // HPTWPROBE (2026-06-16): pass-through of the data_path DTLB/HPTW/handshake
    // probe nets up to soc_top (bound via .* from data_path_inst to these wires).
    ,output logic        dbg_hp_dtlbmiss
    ,output logic        dbg_hp_itlbmiss
    ,output logic        dbg_hp_dtlbwrite
    ,output logic        dbg_hp_itlbwrite
    ,output logic [63:0] dbg_hp_lsva
    ,output logic [63:0] dbg_hp_pte
    ,output logic [1:0]  dbg_hp_pagetype
    ,output logic [3:0]  dbg_hp_wstate
    ,output logic        dbg_hp_selhptw
    ,output logic        dbg_hp_dtlbwalk
    ,output logic [1:0]  dbg_hp_hptwrw
    ,output logic        dbg_hp_rd_gated
    ,output logic [7:0]  dbg_hp_wr_gated
    ,output logic        dbg_hp_cpu_accept
    ,output logic        dbg_hp_dcache_ack
    ,output logic        dbg_hp_rd_accepted
    ,output logic        dbg_hp_own_ack
    ,output logic        dbg_hp_bus_stall
`endif
`ifdef STWCAP
    // STWCAP (2026-06-16): D-cache data-RAM write-port taps, bound via .* from
    // data_path_inst, passed up to soc_top for the store-corruption shadow capture.
    ,output logic        dbg_dw_we
    ,output logic [31:0] dbg_dw_strb
    ,output logic [15:0] dbg_dw_addr
    ,output logic [ 3:0] dbg_dw_state
    ,output logic [ 1:0] dbg_dw_lane
    ,output logic [63:0] dbg_dw_data
`endif

`ifdef AMOCAP
    // AMOCAP (2026-06-23, TEMPORARY — PROD14 Candidate #1): AMO RMW datapath taps,
    // bound via .* from data_path_inst, passed up to soc_top for the AMO-RMW ILA.
    ,output logic [63:0] dbg_amo_rdata_latched
    ,output logic [63:0] dbg_amo_rdata_settled
    ,output logic        dbg_amo_compute_en
    ,output logic        dbg_amo_compute_en_dly
    ,output logic        dbg_amo_load_issue
    ,output logic        dbg_amo_store_issue
    ,output logic        dbg_amo_unit_done
    ,output logic [63:0] dbg_amo_wdata
    ,output logic [63:0] dbg_amo_result
    ,output logic [63:0] dbg_amo_addr
    ,output logic [ 4:0] dbg_amo_op
    ,output logic [ 2:0] dbg_amo_funct3
    ,output logic        dbg_amo_is_word
`endif

`ifdef L2LKDBG
    // L2LKDBG (2026-06-21): STATE_LOOKUP accept/escape taps, bound via .* from
    // data_path_inst, passed up to soc_top for the second silicon freeze ILA.
    ,output logic [10:0] dbg_lk
`endif

`ifdef UCPROBE
    // UCPROBE (2026-06-21): uncached-MMIO (UC FSM) taps, bound via .* from
    // data_path_inst, passed up to soc_top for the silicon PLIC-read-freeze ILA set.
    ,output logic [2:0]  dbg_uc_state
    ,output logic        dbg_uc_arvalid
    ,output logic        dbg_uc_arready
    ,output logic        dbg_uc_rvalid
    ,output logic        dbg_uc_rready
    ,output logic [1:0]  dbg_uc_rresp
    ,output logic        dbg_uc_ack
    ,output logic        dbg_uc_stall
    ,output logic [5:0]  dbg_uc_araddr
    ,output logic        dbg_uc_awvalid
    ,output logic        dbg_uc_bvalid
    ,output logic        dbg_uc_atomic_stall
    ,output logic        dbg_uc_lsu_stall
    ,output logic        dbg_uc_selhptw
    ,output logic        dbg_uc_dtlbmiss
    ,output logic        dbg_uc_memread
    ,output logic        dbg_uc_memwrite
    ,output logic        dbg_uc_commit_reg
    ,output logic        dbg_uc_wbregen
    ,output logic [6:0]  dbg_uc_pcmem
    ,output logic [15:0] dbg_uc_memaddr
    ,output logic [15:0] dbg_uc_rdata
    ,output logic        dbg_uc_dcache_ack
    // icache_stall is in THIS module (not data_path); drive it directly below.
    ,output logic        dbg_uc_icache_stall
`endif

`ifdef UCPDBG
    // UCPDBG (2026-06-21): the FULL uncached-MMIO READ handshake as ONE packed 16-bit
    // bus, bound via .* from data_path_inst, passed up to soc_top for the silicon
    // PLIC-read-freeze ILA. Replaces the loose UCPROBE per-net taps that synth folded
    // away. Bit map documented in data_path.sv / soc_top.sv / ucp_mark_debug.xdc.
    ,output logic [15:0] dbg_ucp
`endif

`ifdef DIAG_MEM
    // DIAG_MEM (2026-06-19): L2 data-RAM STORAGE + READ-OUT taps, bound via .* from
    // data_path_inst, passed up to soc_top for the high-word-drop localisation ILA.
    ,output logic [63:0] dbg_m_rdata
    ,output logic [63:0] dbg_m_data_rd
    ,output logic [63:0] dbg_m_wdata
    ,output logic [13:0] dbg_m_raddr
    ,output logic [13:0] dbg_m_waddr
    ,output logic [ 7:0] dbg_m_wbe
    ,output logic        dbg_m_re
    ,output logic        dbg_m_we
    ,output logic        dbg_m_ack
    ,output logic        dbg_m_rd_rowtrans
    ,output logic [ 3:0] dbg_m_data_rd_hi
    ,output logic        dbg_m_rd_drop
    ,output logic        dbg_m_rd_rowtrans_drop
`endif

`ifdef DIAG_CONSUME
    // DIAG_CONSUME (2026-06-19): cycle-aligned 4-stage consume-path taps, bound via .*
    // from data_path_inst, passed up to soc_top for the high-word-drop localisation ILA.
    ,output logic [63:0] dbg_c_s1_data_r
    ,output logic [63:0] dbg_c_s2_inport
    ,output logic [63:0] dbg_c_s3_lsu
    ,output logic [63:0] dbg_c_s4_rob
    ,output logic        dbg_c_drop_ldret
    ,output logic        dbg_c_drop_lsu
    ,output logic        dbg_c_drop_rob
    ,output logic        dbg_c_any_drop
    ,output logic [3:0]  dbg_c_s1_hi
    ,output logic [3:0]  dbg_c_s2_hi
    ,output logic [3:0]  dbg_c_s3_hi
    ,output logic [3:0]  dbg_c_s4_hi
    ,output logic [4:0]  dbg_c_lsu_rob_id
    ,output logic        dbg_c_lsu_complete
    ,output logic [15:0] dbg_c_s4_lo
`endif

`ifdef RFLPROBE
    // RFLPROBE (2026-06-18): L2-outport REFILL/READ-path taps, bound via .* from
    // data_path_inst, passed up to soc_top for the refill-wedge ILA.
    ,output logic [31:0] dbg_rf_araddr
    ,output logic        dbg_rf_arvalid
    ,output logic        dbg_rf_arready
    ,output logic        dbg_rf_rvalid
    ,output logic        dbg_rf_rready
    ,output logic        dbg_rf_rlast
    ,output logic [ 1:0] dbg_rf_rresp
    ,output logic        dbg_rf_read_active
    ,output logic [ 1:0] dbg_rf_read_beat
    ,output logic        dbg_rf_read_done
    ,output logic        dbg_rf_read_error
    ,output logic        dbg_rf_read_block
    ,output logic        dbg_rf_req_valid
    ,output logic        dbg_rf_req_rd
    ,output logic        dbg_rf_req_accept
    ,output logic        dbg_rf_wr_active
    ,output logic        dbg_rf_wr_pending
    ,output logic [13:0] dbg_rf_wdog
    ,output logic        dbg_rf_retry
    ,output logic [ 3:0] dbg_rf_retry_cnt
    ,output logic        dbg_rf_giveup
`endif
`ifdef COREPROBE
    // COREPROBE (2026-06-18): core-pipeline / fetch / trap taps, bound via .* from
    // data_path_inst, passed up to soc_top for the core-wedge ILA.
    ,output logic [63:0] dbg_c_pc_if
    ,output logic        dbg_c_iv_if2
    ,output logic        dbg_c_iv_id
    ,output logic        dbg_c_iv_exe
    ,output logic        dbg_c_iv_mem
    ,output logic        dbg_c_iv_wb
    ,output logic        dbg_c_rob_stall
    ,output logic        dbg_c_rob_stall_id
    ,output logic        dbg_c_rob_empty
    ,output logic        dbg_c_lsu_stall
    ,output logic        dbg_c_atomic_stall
    ,output logic        dbg_c_flush_div
    ,output logic        dbg_c_commit_reg
    ,output logic        dbg_c_commit_store
    ,output logic        dbg_c_cmt_exc
    ,output logic [5:0]  dbg_c_cmt_exc_code
    ,output logic        dbg_c_cmt_pc_sel
    ,output logic        dbg_c_cmt_mret
    ,output logic        dbg_c_cmt_sret
    ,output logic        dbg_c_exc_inflight
    ,output logic [3:0]  dbg_c_rob_head
    ,output logic [3:0]  dbg_c_next_rob_id
    ,output logic [4:0]  dbg_c_rob_n
    ,output logic [63:0] dbg_c_cmt_exc_pc
    ,output logic [63:0] dbg_c_cmt_next_pc
`endif
`ifdef HIWORDPROBE
    // HIWORDPROBE pass-through (2026-06-19): high-word-drop observation taps,
    // bound via .* from data_path_inst, passed up to soc_top for the ILA.
    ,output logic [63:0] dbg_w_wb_data
    ,output logic [4:0]  dbg_w_wb_rd
    ,output logic        dbg_w_wb_valid
`ifdef CT_TRIG_NONCANON
    ,output logic        dbg_ct_trig_noncanon
`endif
    ,output logic [63:0] dbg_w_wb_pc
    ,output logic        dbg_w_wb_drop
    ,output logic [63:0] dbg_w_exe_res
    ,output logic        dbg_w_exe_isword
    ,output logic [2:0]  dbg_w_exe_fun3
    ,output logic        dbg_w_exe_drop
    ,output logic [63:0] dbg_w_ld_cache
    ,output logic [63:0] dbg_w_ld_rob
    ,output logic [2:0]  dbg_w_ld_fun3
    ,output logic        dbg_w_ld_drop
`ifdef CT_MULTISRC
    // --- multi-stage flight recorder taps (pass-through from data_path via .*) ---
    ,output logic        dbg_w_ld_valid
    ,output logic [63:0] dbg_w_ld_pc
    ,output logic [63:0] dbg_w_ld_addr
    ,output logic [4:0]  dbg_w_ld_rd
`ifdef LDROBID_TAP
    ,output logic [4:0]  dbg_w_ld_robid    // rob_id carried WITH the load completion
    ,output logic [4:0]  dbg_w_rob_head    // current ROB head index
`endif
    ,output logic [255:0] dbg_w_bridge_data
    ,output logic [31:0] dbg_w_bridge_addr
    ,output logic        dbg_w_bridge_valid
    ,output logic [63:0] dbg_w_fwd1_data
    ,output logic [63:0] dbg_w_rf1_data
    ,output logic [63:0] dbg_w_x1_data
    ,output logic [63:0] dbg_w_alu1_data
    ,output logic [63:0] dbg_w_alures
    ,output logic [63:0] dbg_w_exe_pc
    ,output logic        dbg_w_exe_valid_t
    ,output logic [63:0] dbg_w_jtgt_mem
    ,output logic [63:0] dbg_w_jpc_mem
    ,output logic        dbg_w_jtaken_mem
    ,output logic [31:0] dbg_w_inst_id
    ,output logic [63:0] dbg_w_instpc_id
    ,output logic [4:0]  dbg_w_robid_id
    ,output logic [4:0]  dbg_w_robid_exe
    ,output logic [63:0] dbg_w_imm_exe
    ,output logic [63:0] dbg_w_fwd_pc
    ,output logic [4:0]  dbg_w_fwd_rs1
    ,output logic        dbg_w_fwd_valid
    // --- write-path taps (pass-through from data_path via .*) ---
    ,output logic        dbg_w_st_valid
    ,output logic [63:0] dbg_w_st_addr
`ifdef CT_MISSSRC
    ,output logic        dbg_w_miss_valid
    ,output logic [9:0]  dbg_w_miss_kind
    ,output logic [63:0] dbg_w_miss_pc
    ,output logic [63:0] dbg_w_miss_addr
`endif
    ,output logic [255:0] dbg_w_wbk_data
    ,output logic [31:0] dbg_w_wbk_addr
    ,output logic        dbg_w_wbk_valid
    ,output logic [63:0] dbg_w_axiw_data
    ,output logic [31:0] dbg_w_axiw_addr
    ,output logic        dbg_w_axiw_valid
`endif
    ,output logic [63:0] dbg_w_st_data
    ,output logic        dbg_w_st_drop
    ,output logic        dbg_w_any_drop
    ,output logic        dbg_w_val_match
    ,output logic        dbg_w_lo_match
`endif
`ifdef DIAG_HIWORD
    // DIAG_HIWORD pass-through (2026-06-19): RIGOROUS source-side high-word-drop
    // taps, bound via .* from data_path_inst, passed up to soc_top for the ILA.
    ,output logic [2:0]  dbg_d_lda_fun3
    ,output logic        dbg_d_lda_signbit
    ,output logic [3:0]  dbg_d_lda_hi
    ,output logic        dbg_d_lda_drop
    ,output logic [39:0] dbg_d_lda_pc
    ,output logic        dbg_d_lda_pc_hi
    ,output logic        dbg_d_aluw_signbit
    ,output logic [3:0]  dbg_d_aluw_hi
    ,output logic        dbg_d_aluw_drop
    ,output logic [39:0] dbg_d_aluw_pc
    ,output logic [2:0]  dbg_d_imm_fmt
    ,output logic        dbg_d_imm_signbit
    ,output logic [3:0]  dbg_d_imm_hi
    ,output logic        dbg_d_imm_drop
    ,output logic [39:0] dbg_d_imm_pc
    ,output logic [3:0]  dbg_d_strig_srchi
    ,output logic [3:0]  dbg_d_strig_dsthi
    ,output logic        dbg_d_st_rig_drop
    ,output logic [39:0] dbg_d_strig_pc
    ,output logic        dbg_d_lui_signbit
    ,output logic [3:0]  dbg_d_lui_hi
    ,output logic        dbg_d_lui_drop
    ,output logic [39:0] dbg_d_lui_pc
    ,output logic [3:0]  dbg_d_auipc_hi
    ,output logic        dbg_d_auipc_drop
    ,output logic [39:0] dbg_d_auipc_pc
    ,output logic        dbg_d_rig_any
    ,output logic        dbg_d_src_any
`endif
);

    // if_id_reg_en is implicitly declared via output port
    
    // controller to the data path 
    logic reg_write_id; 
    logic mem_write_id;
    logic mem_to_reg_id; 
    logic branch_id; 
    logic alu_src_id;
    logic jump_id; 
    logic lui_id;
    logic auipc_id; 
    logic jal_id;
    logic r_type_id;
    logic [1:0] alu_op_id;
    logic sys_inst_id;
    logic is_atomic_id;
    logic illegal_inst_id;
    logic [9:0] alu_ctrl_exe;
    logic pc_sel_mem;
    logic trap;
    logic trap_ret;
    logic trap_ret_mem;
    logic sfencevmaM;
`ifdef SATP_WRITE_REFETCH
    logic satp_wr_mem;              // from data_path (.*): CSR op on satp in MEM = fetch barrier
`endif
    logic fenceiM;
`ifdef FENCEI_ICACHE_POSTDRAIN
    // Re-invalidate the I$ when the fence.i D$ drain releases: the I$ refilled stale DRAM
    // during the drain (see data_path.sv FENCEI_ICACHE_POSTDRAIN). Bound via .* from data_path_inst.
    logic fencei_icache_reinval;
`endif
    logic lsu_stall;
    logic atomic_unit_stall;
    logic is_atomic_mem;
    logic is_mul_exe;
    logic is_div_exe;
    logic div_busy;
    logic div_ready;
    // mul_ready declared below as wire (forwarding unit)
    logic inst_valid_mem;
    logic flush_div;
    logic [4:0]  div_rd;    
    logic mul_busy;

    // data path to the controller 
    logic [6:0] opcode_id;
    logic [2:0] fun3_exe, fun3_mem;
    logic zero_mem;
    logic [1:0] alu_op_exe;
    logic jump_mem; 
    logic branch_mem;

    // additional signal has been added 
    logic [6:0] fun7_exe;


    // data path to the controller (forwarding unit)
    wire [4:0] rs1_id;
    wire [4:0] rs2_id;
    wire [4:0] rs1_exe;
    wire [4:0] rs2_exe;
    wire [4:0] rs2_mem;
    wire [4:0] rd_mem;
    wire [4:0] rd_wb;
    wire [4:0] commit_rd;
    wire       commit_reg;
    wire [4:0] mul_rd_wb;
    wire       mul_ready;
    wire       reg_write_mem;
    wire       reg_write_wb;
    wire       is_montgomery_id;
    wire       is_montgomery_exe;
    wire       is_word_id;
    wire        reg_write_exe;
    wire        rst_rs1_valid;
    wire        rst_rs2_valid;
    wire [4:0]  rs1_rob_id;
    wire [4:0]  rs2_rob_id;
    wire [4:0]  rob_id_wb;
    wire        mem_to_reg_wb;
    wire        is_atomic_wb;


    // controller(forwarding unit) to the data path 
    wire [2:0] forward_rd1_id;
    wire [2:0] forward_rd2_id;
    wire [1:0] forward_rd1_exe;
    wire [1:0] forward_rd2_exe;
    wire       forward_rd2_mem;
    wire       load_hazard;


    // data path to the controller (hazard handler)
    wire mem_to_reg_exe;
    wire [4:0] rd_exe;

    // signals to control the flow of the pipeline (handling hazards, stalls ... )
    logic if_id_reg_clr;
    logic id_exe_reg_clr;
    logic exe_mem_reg_clr;
    logic mem_wb_reg_clr;

    logic id_exe_reg_en;
    logic exe_mem_reg_en;
    logic mem_wb_reg_en;
    logic pc_reg_en;

    // inst mem access
    logic [63:0] current_pc_if;             // changed to 64
    logic [31:0] inst_if;

    logic mem_to_reg_mem;
    logic mem_to_reg_pipl_mem;  // pipelined version from exe_mem register for forwarding

    logic inst_valid_wb;
    logic [63:0] cinst_pc;                  // look into it!! (should change to 64 as it is pc)

    logic dbg_ret;


    assign current_pc = current_pc_if;
    // assign inst_if = inst;       //Changed when inst cache was moved inside core, may be changed later when AXI interconnect will be intregated

    // dbg (all changed to 64)
    logic [63:0] dbg_gpr_rdata;
    logic [63:0] dbg_csr_result;
    logic [63:0] next_pc_if1;
    logic        ebreak_inst_mem;
    logic        dont_trap;
    logic        rob_stall_id;

    logic [4:0] mul_rd_stage2, mul_rd_stage3, mul_rd_stage4, mul_rd;

// didnt change!
`ifdef tracer
     logic [31:0] rvfi_insn;
     logic [4:0]  rvfi_rs1_addr;
     logic [4:0]  rvfi_rs2_addr;
     logic [63:0] rvfi_rs1_rdata;
     logic [63:0] rvfi_rs2_rdata;
     logic [4:0]  rvfi_rd_addr;
     logic [63:0] rvfi_rd_wdata;
     logic [63:0] rvfi_pc_rdata;
     logic [63:0] rvfi_pc_wdata;
     logic [63:0] rvfi_mem_addr;
     logic [63:0] rvfi_mem_wdata;
     logic [63:0] rvfi_mem_rdata;
     logic        rvfi_valid;

    logic tracer_aggregate;

     assign tracer_aggregate = ^{rvfi_insn,
     rvfi_rs1_addr,
     rvfi_rs2_addr,
     rvfi_rs1_rdata,
     rvfi_rs2_rdata,
     rvfi_rd_addr,
     rvfi_rd_wdata,
     rvfi_pc_rdata,
     rvfi_pc_wdata,
     rvfi_mem_addr,
     rvfi_mem_wdata,
     rvfi_mem_rdata,
     rvfi_valid};

`endif


`ifdef VERILATOR
    // Sim-only net so the wildcard port connection can bind data_path's dbg_m_wayhit
    // output. Vivado auto-declares it implicitly, so the bitstream stays byte-identical
    // (VERILATOR is never defined for synthesis).
    wire [3:0] dbg_m_wayhit;
`endif
    data_path #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) data_path_inst (
`ifdef DBG_CSR_READ
        .dbg_csr_addr_i     (dbg_ar_ad[11:0]),
        .dbg_csr_rdata_o    (dbg_csr_result),
`endif
        `ifdef tracer
`ifdef TRACER_NO_IRQ_INJECT
            // TRACER_NO_IRQ_INJECT (2026-09-14): tracer_aggregate is the XOR parity of every RVFI
            // trace signal (a keep-alive for the trace nets). ORing it into m_external_irq made
            // MEIP go pending whenever that parity was 1: mip read 0x800 at random (ACT
            // Sm_shadow-00 sip_mip_1s: core 0x800, Sail 0) and any test enabling MEIE could take
            // phantom external interrupts. Simulation-only (+define+tracer); keep the parity net
            // but do not inject it.
            .m_external_irq(m_external_irq),
`else
            .m_external_irq(m_external_irq | tracer_aggregate),
`endif
            .s_external_irq(s_external_irq),
        `endif
        .mem_addr_mem_o(mem_addr_mem),
        .mem_wdata_mem_o(mem_wdata_mem),
        .mem_write_mem_o(mem_write_mem),
        .mem_op_mem_o(mem_op_mem),
        .*
    );

`ifdef NOPROG_WDOG
    // NOPROG_WDOG: the no-progress watchdog (in data_path) exports noprog_release_o.
    // Mask the icache_stall fed to the pipeline controller so a fetch/icache freeze
    // is released the cycle the watchdog trips, letting the pipeline advance and the
    // injected instruction/load/store access-fault commit. The raw icache_stall (and
    // icache_stall_pc derived from it) is left intact for the icache FSM / PC-gen.
    // noprog_release_o is constant-0 until the watchdog fires (byte-identical when
    // off — this whole block is `ifdef-gated).
    logic noprog_release_o;
    logic icache_stall_to_pipe;
    assign icache_stall_to_pipe = icache_stall & ~noprog_release_o;
    control_unit controller_inst(
        .*,
        .icache_stall(icache_stall_to_pipe)
    );
`else
    control_unit controller_inst(
        .*
    );
`endif

    assign mem_read_mem = mem_to_reg_mem;


    //Instruction cache

    // Wires to connect data_path outputs for I-Cache logic
    logic [63:0] SATP_REGW_o;          // Expose SATP
    logic [1:0]  current_priv_mode_o;  // Expose Privilege Level
    logic        ITLBMissF_o;          // Expose ITLB Miss status
    logic        hptw_stall_o;         // Expose Page Walker Stall

    // ========================================================================
    // 2. CACHE MODE LOGIC (I-SIDE)
    // ========================================================================
    logic paging_enabled;
    // Uses P.XLEN from parameters and satp_regw from data_path
    assign paging_enabled = (P.XLEN == 32) ? SATP_REGW_o[31] : (|SATP_REGW_o[63:60]);

    // I-Cache uses VIPT only if Paging is ON and we are NOT in Machine Mode
    logic icache_use_vipt;
    assign icache_use_vipt = paging_enabled && (current_priv_mode_o < 2'b11);
    
    // Signal: 1 = PIPT (Phys), 0 = VIPT (Virt)
    logic icache_mode_pipt;
    assign icache_mode_pipt = ~icache_use_vipt; 

    // ========================================================================
    // 3. I-CACHE INTEGRATION
    // ========================================================================
    logic icache_req_gated;

    // I-Cache Interface Signals
    logic        icache_accept;
    logic        icache_ack;
    logic [31:0] icache_rdata;   // 64-bit line from cache
    logic [31:0] icache_inst;    // The final 32-bit instruction
    logic        icache_req;     // Read request to cache
    logic        icache_stall;   // Stall signal to pipeline
    logic        icache_fetch_err_i; // I$ fetch/bus error -> instr access fault (data_path.sv:1121, .* connected). Restored with CVW I$ swap (2026-07-29).
    logic        imem_addr2_ff; //for selecting the 32 bits out of 64 bits instruction
    logic        icache_stall_pc;   //Stall signal for the PC
    logic branch_hazard;
    assign branch_hazard = pc_sel_mem;

    // GATING LOGIC:
    // icache_req comes from your FSM. We gate it here.
    // If ITLB misses or Walker is walking, DO NOT Request Cache.
    assign icache_req_gated = icache_req & ~ITLBMissF_o & ~hptw_stall_o;

    // ============================================================
    // I-Cache FSM (Instruction Fetch Handler)
    // ============================================================
    
    // Track the address of the request currently being processed by the cache
    logic [31:0] outstanding_addr_q;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            outstanding_addr_q <= 32'b0;
        end
        // Update ONLY when a NEW request is accepted by the cache
        else if (icache_req && icache_accept) begin
            outstanding_addr_q <= current_pc[31:0];
        end
    end


    typedef enum logic [1:0] {
        IC_IDLE,
        IC_WAIT_ACCEPT,
        IC_WAIT_ACK
    } ic_state_t;

    ic_state_t ic_state_q, ic_state_d;

    // ============================================================
    // Redirect-pending flag for stale ACK detection
    // ============================================================
    // Set when a branch/trap/debug redirect changes the PC while
    // the IC FSM is waiting for an ACK.  Cleared when the FSM
    // returns to IC_IDLE (ready for a fresh request).
    logic redirect_pending_q;

    // Combinational redirect signal: catches same-cycle branch+ACK
    // that the registered redirect_pending_q would miss by one cycle.
    logic redirect_now;
`ifdef SATP_WRITE_REFETCH
    assign redirect_now = branch_hazard || trap || trap_ret || dbg_ret || sfencevmaM || fenceiM || satp_wr_mem;
`else
    assign redirect_now = branch_hazard || trap || trap_ret || dbg_ret || sfencevmaM || fenceiM;
`endif

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            redirect_pending_q <= 1'b0;
        else if (redirect_now)
            redirect_pending_q <= 1'b1;
        else if (ic_state_q == IC_IDLE)
            redirect_pending_q <= 1'b0;
    end

    // ============================================================
    // Privilege-mode update delay for MRET/SRET
    // ============================================================
    // MRET/SRET redirects the PC at the MEM stage, but the privilege
    // mode (priv_lvl) updates at the WB/commit stage — one cycle later.
    // Without this guard, the first instruction fetch after MRET uses
    // the OLD privilege mode (M-mode), causing the IMMU to bypass Sv39
    // translation and fetch from the wrong physical address.
    // This one-cycle registered flag blocks I-cache requests and stalls
    // the PC until the privilege mode has been updated.
    logic trap_ret_delay_q1, trap_ret_delay_q2;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            trap_ret_delay_q1 <= 1'b0;
            trap_ret_delay_q2 <= 1'b0;
        end else begin
            trap_ret_delay_q1 <= trap_ret;
            trap_ret_delay_q2 <= trap_ret_delay_q1;
        end
    end
    // Block I-cache for TWO cycles after MRET/SRET:
    //   Cycle N:   trap_ret fires (MEM stage)
    //   Cycle N+1: trap_ret_delay_q1=1, commit_trap_mret fires (ROB WB)
    //   Cycle N+2: trap_ret_delay_q2=1, priv_lvl registers new value at clock edge
    //   Cycle N+3: both delay regs clear, priv_lvl now stable → safe to fetch
    logic trap_ret_delay;
`ifdef SATP_WRITE_REFETCH
    // Same 2-cycle hold after a satp write: the CSR is written when MEM->WB advances, so the
    // pc+4 refetch must not translate until the new satp is live (mirrors trap_ret_delay).
    logic satp_wr_delay_q1, satp_wr_delay_q2;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin satp_wr_delay_q1 <= 1'b0; satp_wr_delay_q2 <= 1'b0; end
        else begin satp_wr_delay_q1 <= satp_wr_mem; satp_wr_delay_q2 <= satp_wr_delay_q1; end
    end
    assign trap_ret_delay = trap_ret_delay_q1 | trap_ret_delay_q2 | satp_wr_delay_q1 | satp_wr_delay_q2;
`else
    assign trap_ret_delay = trap_ret_delay_q1 | trap_ret_delay_q2;
`endif

    // Combined stale-ACK check (registered flag OR same-cycle redirect)
    logic redirect_active;
    assign redirect_active = redirect_pending_q || redirect_now;

`ifdef ICWAIT_REDIRECT_FIX
    // ============================================================
    // IC_WAIT_ACK no-ACK watchdog (silicon create_linear fetch hang)
    // ============================================================
    // On silicon, when a redirect (sfence.vma/fence.i/branch/trap) supersedes an
    // in-flight fetch, the superseded request's icache_ack can NEVER arrive
    // (core_wedge.csv: ic_state_q=IC_WAIT_ACK, redirect_pending_q=1,
    // icache_accept=1, icache_ack=0, PC frozen >80M cycles at __set_fixmap's
    // post-sfence return). IC_WAIT_ACK's only exit is icache_ack, so it hangs
    // forever. A naive "abort the moment a redirect is pending and no ack this
    // cycle" is WRONG: in normal operation the ack is merely a cycle or two late,
    // so it would abandon an outstanding transaction the cache still owns and
    // desync the req/ack handshake (riscv-dv: 1-instruction stall). Instead a
    // bounded counter distinguishes a PERMANENT hang from a normal multi-cycle
    // miss: it only trips after IC_WAIT_ACK_TIMEOUT cycles of no-ack while a
    // redirect is pending. A real L2(+MIG) fetch acks in far fewer cycles than
    // the threshold, so the watchdog never fires in normal operation — behavior
    // is byte-identical (riscv-dv unaffected) and it fires only on the true
    // silicon deadlock. Same philosophy as L2_OUTPORT_WDOG.
    localparam int unsigned IC_WAIT_ACK_TIMEOUT_BIT = 10;  // trips at 1024 cyc
    logic [IC_WAIT_ACK_TIMEOUT_BIT:0] ic_wait_cnt_q;
    logic                             ic_wait_timeout;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            ic_wait_cnt_q <= '0;
        else if (ic_state_q != IC_WAIT_ACK || icache_ack)
            ic_wait_cnt_q <= '0;                                // reset out of state / on ack
        else if (!ic_wait_cnt_q[IC_WAIT_ACK_TIMEOUT_BIT])
            ic_wait_cnt_q <= ic_wait_cnt_q + 1'b1;              // saturate, don't wrap
    end
    assign ic_wait_timeout = ic_wait_cnt_q[IC_WAIT_ACK_TIMEOUT_BIT];
`endif

`ifdef SPANFIX
    // SPANFIX stale-address-ACK detector: the cache acked a word whose in-flight
    // fetch address (outstanding_addr_q) does not word-match the live fetch PC.
    // Word-aligned compare ([31:2]) so the IADU's ±2 increment_pc_by_2 wiggle on
    // current_pc[1] cannot spuriously trip it (the old, removed full-[31:0]
    // compare deadlocked precisely because the ±2 wiggle broke it during stalls).
    logic span_stale_ack;
    assign span_stale_ack = icache_ack && !redirect_active &&
                            (outstanding_addr_q[31:2] != current_pc[31:2]);
`endif

    // Sequential Block
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) 
            ic_state_q <= IC_IDLE;
        else          
            ic_state_q <= ic_state_d;
    end

    // Combinational Logic
    always_comb begin
        ic_state_d = ic_state_q;
        icache_req = 1'b0;      // Default 0
        icache_stall = 1'b0;    // Default 0

        case (ic_state_q)
            IC_IDLE: begin
                // Always try to fetch instructions if core is running.
                // Block requests for two cycles after MRET/SRET (trap_ret_delay)
                // to let the privilege mode update propagate from WB to the CSR file,
                // so the IMMU translates the first fetch at the new PC correctly.
                if (core_running && !core_halted && !ITLBMissF_o && !trap_ret_delay) begin
                    icache_req = 1'b1;
                    
                    if (icache_accept) begin
                        ic_state_d = IC_WAIT_ACK;
                        // If accepted immediately, we still wait for ACK.
                        // Stall if ACK doesn't come in the same cycle.
                        icache_stall = ~icache_ack; 
                    end else begin
                        ic_state_d = IC_WAIT_ACCEPT;
                        icache_stall = 1'b1;
                    end
                end
            end

            IC_WAIT_ACCEPT: begin
                icache_req   = 1'b1; // Keep requesting
                icache_stall = 1'b1; // Freeze pipeline
                
                if (icache_accept) begin
                    ic_state_d = IC_WAIT_ACK;
                end
            end

            IC_WAIT_ACK: begin
                // 1. Allow the FSM to finish the stale transaction
                // Even if the data is wrong, the cache hardware is done, so we must
                // go to IDLE to be ready for the *next* (correct) request.
                if (icache_ack) begin
                    ic_state_d = IC_IDLE;
                end
`ifdef ICWAIT_REDIRECT_FIX
                // FETCH DEADLOCK FIX (silicon create_linear hang, core_wedge.csv).
                // A redirect (sfence.vma/fence.i/branch/trap) superseded this in-flight
                // fetch; on silicon the superseded request's icache_ack NEVER arrives, so
                // IC_WAIT_ACK (whose only other exit is icache_ack) hangs forever (frozen
                // >80M cycles). Only abandon the wait once the no-ack watchdog has elapsed
                // (>=1024 cycles) AND a redirect is pending — far longer than any real
                // L2/MIG fetch, so normal operation never trips this and stays
                // byte-identical (riscv-dv unaffected). The icache_ack branch above takes
                // priority, so a genuine (late) ack is never dropped; the stall logic below
                // holds the pipeline frozen until the re-fetch lands.
                else if (redirect_active && ic_wait_timeout) begin
                    ic_state_d = IC_IDLE;
                end
`endif

                // 2. CONTROL THE STALL
                // Use redirect_active (registered flag OR same-cycle redirect)
                // to detect stale ACKs. This catches the case where
                // branch_hazard and icache_ack fire on the SAME cycle.
                if (icache_ack && redirect_active) begin
                    // STALE ACK: branch/trap redirect happened while waiting
                    icache_stall = 1'b1;
                end
`ifdef SPANFIX
                // SPANFIX (silicon spanning-instruction parcel corruption):
                // An ACK whose in-flight fetch address (outstanding_addr_q) no
                // longer word-matches the live fetch PC (current_pc) is a STALE
                // word. On silicon a fetch can complete after the PC/icache have
                // desynced (deep-capture: outstanding=0x80bbdad0, current_pc=
                // 0x80bbea84, icache_ack=1, no redirect) and the IADU would pair
                // this stale word's lower parcel into the upper half of a spanning
                // 32-bit instruction. Refuse to release the pipeline on such an
                // ACK: keep stalling so the IC FSM re-issues a fetch for the
                // (frozen) current_pc and the matching word arrives. Word-aligned
                // [31:2] compare so the IADU's combinational increment_pc_by_2 ±2
                // wiggle (bit[1]) never trips it. INERT in event-driven sim — the
                // PC stays frozen during an outstanding miss so the compare always
                // holds (verified 0 mismatches under MIG-LITE), so behavior is
                // byte-identical; the guard only fires on a silicon timing desync.
                else if (span_stale_ack) begin
                    icache_stall = 1'b1;
                end
`endif
                else begin
                    // Normal behavior: Unstall when valid ACK arrives
                    icache_stall = ~icache_ack;
                end
            end
            
            default: ic_state_d = IC_IDLE;
        endcase
    end

`ifdef TRACE_RTL
    //-----------------------------------------------------------------
    // TRACE_RTL (instrumentation, gated): IADU / I-cache fetch FSM trace.
    // Tag = IADU. Prints IC FSM transitions (IDLE/WAIT_ACCEPT/WAIT_ACK), the
    // fetch PC, icache req/accept/ack, icache_stall, and any stale/redirect
    // condition. The icache_ack-never-arriving wedge is one of the freeze
    // signatures this hunt targets. Macro-off folds away -> byte-identical.
    //-----------------------------------------------------------------
    function [95:0] iadu_sname;
        input ic_state_t s;
        begin
            case (s)
                IC_IDLE:        iadu_sname = "IDLE";
                IC_WAIT_ACCEPT: iadu_sname = "WAIT_ACCEPT";
                IC_WAIT_ACK:    iadu_sname = "WAIT_ACK";
                default:        iadu_sname = "?";
            endcase
        end
    endfunction

    ic_state_t trc_ic_state_q;
    always_ff @(posedge clk or negedge reset_n)
    if (!reset_n)
        trc_ic_state_q <= IC_IDLE;
    else
    begin
        trc_ic_state_q <= ic_state_q;
        // IC FSM transition
        if (ic_state_q != trc_ic_state_q)
            $display("[%0t] IADU FSM %0s->%0s  pc=%016h req=%0d accept=%0d ack=%0d stall=%0d redirect=%0d outstanding=%08h",
                     $time, iadu_sname(trc_ic_state_q), iadu_sname(ic_state_q),
                     current_pc, icache_req, icache_accept, icache_ack, icache_stall,
                     redirect_active, outstanding_addr_q);
        // Fetch request accepted by the I-cache
        if (icache_req && icache_accept)
            $display("[%0t] IADU FETCH-ACCEPT pc=%016h state=%0s",
                     $time, current_pc, iadu_sname(ic_state_q));
        // Fetch ack (instruction word returned)
        if (icache_ack)
            $display("[%0t] IADU FETCH-ACK   pc=%016h outstanding=%08h stale=%0d redirect=%0d stall=%0d",
                     $time, current_pc, outstanding_addr_q,
                     (outstanding_addr_q[31:2] != current_pc[31:2]), redirect_active, icache_stall);
        // Persistent WAIT_ACK with no ack while a redirect is pending = the
        // create_linear fetch wedge signature.
        if (ic_state_q == IC_WAIT_ACK && !icache_ack && redirect_active)
            $display("[%0t] IADU WAIT-ACK-NOACK (potential fetch wedge) pc=%016h outstanding=%08h",
                     $time, current_pc, outstanding_addr_q);
    end

    //-----------------------------------------------------------------
    // TRACE_RTL: top-level pipeline-freeze term trace (Tag = PIPE). All three
    // freeze terms converge here. Prints mem_wb_reg_en edges with the full
    // breakdown (lsu_stall, atomic_unit_stall, icache_stall) and commit_reg
    // retires. Complements the data_path PIPE trace (which owns lsu/atomic).
    //-----------------------------------------------------------------
    logic trc_top_mwre_q;
    logic trc_frozen_q;
    wire  trc_frozen_w = !mem_wb_reg_en && (lsu_stall || atomic_unit_stall || icache_stall);
    always_ff @(posedge clk or negedge reset_n)
    if (!reset_n)
    begin
        trc_top_mwre_q <= 1'b0;
        trc_frozen_q   <= 1'b0;
    end
    else
    begin
        trc_top_mwre_q <= mem_wb_reg_en;
        trc_frozen_q   <= trc_frozen_w;
        if (mem_wb_reg_en != trc_top_mwre_q)
            $display("[%0t] PIPE(top) mem_wb_reg_en %0d->%0d  lsu_stall=%0d atomic_unit_stall=%0d icache_stall=%0d",
                     $time, trc_top_mwre_q, mem_wb_reg_en, lsu_stall, atomic_unit_stall, icache_stall);
        // Stuck-frozen detector (edge): the pipeline just entered a memory-side
        // freeze (not retiring AND a freeze term held). Edge-only to avoid
        // flooding the log on every stall cycle; a permanent hang prints once.
        if (trc_frozen_w && !trc_frozen_q)
            $display("[%0t] PIPE(top) FROZEN-ENTER mem_wb_reg_en=0 lsu_stall=%0d atomic_unit_stall=%0d icache_stall=%0d pc=%016h",
                     $time, lsu_stall, atomic_unit_stall, icache_stall, current_pc);
    end
`endif

    //Stall for PC gen
    always_comb begin
           
            // EXCEPTIONS (Overrides):
            // Only force it to 0 if we MUST jump to resolve a deadlock.
            // if (trap || trap_ret || branch_hazard) begin
            //     icache_stall_pc = 1'b0;
            // end
`ifdef SATP_WRITE_REFETCH
            // The satp-write refetch follows the MRET pattern exactly: FORCE the pc+4 load
            // through on the redirect cycle, then hold for the 2-cycle satp settle. Without
            // the forced load, a busy I-cache left the PC un-loaded, the hold froze it, and
            // the front-end resumed from garbage (OpenSBI init: M-mode fetch fault at 0x44).
            if (trap || trap_ret || branch_hazard || satp_wr_mem) begin
                icache_stall_pc = 1'b0;
            end
`else
            if (trap || trap_ret || branch_hazard) begin
                icache_stall_pc = 1'b0;
            end
`endif
            else if (trap_ret_delay) begin
                // Stall the PC for two cycles after MRET/SRET to prevent it
                // from advancing before the privilege mode has been updated.
                // The PC was loaded with MEPC during the trap_ret cycle; this
                // keeps it there until the IMMU can translate correctly.
                icache_stall_pc = 1'b1;
            end
            else
                icache_stall_pc = icache_stall;
                // DEFAULT BEHAVIOR:
                // "In cases other than trap_ret, I need to stall pc as well."
                // This line does exactly that. If icache_stall is 1, icache_stall_pc becomes 1.

    end

`ifdef FENCEI_ICACHE_INVAL
    // AUDIT-FIX FLUSH F-1 (cvw ifu.sv:266 / cva6 controller.sv:148): fence.i must
    // INVALIDATE the I-cache, not merely re-fetch (a re-fetch still hits the stale
    // cached line). fenceiM is a level held while fence.i is in MEM; edge-detect it
    // into a self-clearing one-shot (mirrors the TLBFlush one-shot in data_path.sv
    // :903-908) so the I-cache flushes exactly once and the re-fetch then lands.
    logic fenceiM_seen_q;
    logic fenceiM_pulse;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)         fenceiM_seen_q <= 1'b0;
        else if (~fenceiM)    fenceiM_seen_q <= 1'b0;  // re-arm when fence.i leaves MEM
        else if (fenceiM)     fenceiM_seen_q <= 1'b1;  // latch: pulse consumed
    assign fenceiM_pulse = fenceiM & ~fenceiM_seen_q;
`endif

`ifdef CVW_ICACHE
    cvw_icache_wrap #(       // CVW I$ (registered read-out) — selected when +define+CVW_ICACHE
`else
    l2_cache_32 #(           // OLD pre-CVW I$ — l2_cache_32 REMOVED from filelist so this ERRORS (fail-loud) if CVW_ICACHE is not defined
`endif
        .AXI_ID(0)           // Different ID from D-Cache
    ) u_icache (
        .clk_i(clk),
        .rst_i(~reset_n),
`ifdef DBG_AXI_MEM
        // Coherency for debug image load: flush (invalidate) the I-cache on
        // debug RESUME (dbg_mode 1->0) so the core refetches freshly debug-loaded
        // code from DRAM instead of a stale line cached while halted/wedged.
        // (l2_cache: flush_w = !dbg_mode_i & dbg_mode_q.) See bug #3 plan.
        .dbg_mode_i(core_halted),
`else
        .dbg_mode_i(1'b0),
`endif
`ifdef FENCEI_ICACHE_INVAL
        `ifdef FENCEI_ICACHE_POSTDRAIN
        .icache_inval_i(fenceiM_pulse | fencei_icache_reinval),
`else
        .icache_inval_i(fenceiM_pulse),
`endif
`endif
        .SelHPTW(icache_mode_pipt),

        // CPU <-> cache core (read-only)
        .inport_addr_i(current_pc[31:0] ),   // Current PC from Fetch Stage
        .inport_data_wr_i(32'b0),           // I-Cache is Read Only
        .inport_rd_i(icache_req & !ITLBMissF_o),           // Generated by FSM
        .inport_wr_i(4'b0),                 // Never write
        .inport_data_rd_o(icache_rdata),    // Goes to Instruction Mux
        .inport_accept_o(icache_accept),    // Goes to FSM
        .inport_ack_o(icache_ack),          // Goes to FSM
        .inport_error_o(icache_fetch_err_i),   // CVW I$ fetch-error -> instr access fault (restored 2026-07-29)

        // AXI master out — Read Address Channel
        .outport_arvalid_o(icache_axi_arvalid_o),
        .outport_araddr_o(icache_axi_araddr_o),
        .outport_arid_o(icache_axi_arid_o),
        .outport_arlen_o(icache_axi_arlen_o),
        .outport_arburst_o(icache_axi_arburst_o),
        .outport_rready_o(icache_axi_rready_o),

        // AXI master in — Read Data Channel
        .outport_arready_i(icache_axi_arready_i),
        .outport_rvalid_i(icache_axi_rvalid_i),
        .outport_rdata_i(icache_axi_rdata_i),
        .outport_rresp_i(icache_axi_rresp_i),
        .outport_rid_i(icache_axi_rid_i),
        .outport_rlast_i(icache_axi_rlast_i),

        // AXI master out — Write channels (tied off, I-Cache never writes)
        .outport_awvalid_o(),   // left unconnected
        .outport_awaddr_o(),
        .outport_awid_o(),
        .outport_awlen_o(),
        .outport_awburst_o(),
        .outport_wvalid_o(),
        .outport_wdata_o(),
        .outport_wstrb_o(),
        .outport_wlast_o(),
        .outport_bready_o(),

        // AXI master in — Write response (tied off)
        .outport_awready_i(1'b0),
        .outport_wready_i(1'b0),
        .outport_bvalid_i(1'b0),
        .outport_bresp_i(2'b0),
        .outport_bid_i(4'b0)
`ifdef ICACHE_CAP
        ,.dbg_ic_idx_o(dbg_ic_idx)
        ,.dbg_ic_dramaddr_o(dbg_ic_dramaddr)
        ,.dbg_ic_tag_o(dbg_ic_tag)
        ,.dbg_ic_hitway_o(dbg_ic_hitway)
`endif
    );
    // Select upper or lower 32-bits based on PC[2]
    // If PC ends in 0 or 4, we align accordingly.
    // always_ff @(posedge clk, negedge reset_n) begin 
    // if(~reset_n)
    //     imem_addr2_ff <=  'b0;
    // else 
    //     imem_addr2_ff <=  current_pc[2];
    // end
    // assign icache_inst = imem_addr2_ff ? icache_rdata[63:32] : icache_rdata[31:0];
    
    // NOTE: You must modify your inst instantiation!
    // Change the line where you connect 'inst' to the decoder or pipeline register.
    // Instead of the input 'inst', use 'icache_inst'.
    // always@(posedge icache_ack) begin
    //     inst_if = icache_rdata;
    // end

    // always_ff @(posedge clk) begin
    //     // Only capture data if:
    //     // 1. Cache has valid data (ACK)
    //     // 2. The data arriving belongs to the address we are currently at (PC)
    //     if (icache_ack && (outstanding_addr_q == current_pc[31:0])) begin
    //         inst_if = icache_rdata;
    //     end
    // end


    // ============================================================
    // inst_if: Register-backed hold with combinational pass-through
    // ============================================================
    // FIX: The old code used a combinational latch with an address
    // comparison (outstanding_addr_q == current_pc). That comparison
    // fails during stall cycles because the IADU's combinational
    // feedback (increment_pc_by_2) changes current_pc while the
    // pipeline is stalled. When the comparison fails, inst_if
    // retains stale data, causing the IADU to misidentify
    // compressed instructions and advance the PC by 4 instead of 2.
    //
    // New approach: always capture icache data on ACK. Use a register
    // to hold the value between ACK cycles. No address comparison.
    // Stale-ACK handling is done by the IC FSM stall logic below.
    logic [31:0] inst_if_hold;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            inst_if_hold <= 32'h00000013; // NOP on reset
`ifdef SPANFIX
        // SPANFIX: only capture a word whose fetch address word-matches the live
        // fetch PC. A stale-address ACK (silicon PC/icache desync) is dropped, so
        // the IADU never ingests a foreign line's parcel; icache_stall is held
        // (see IC FSM) until the matching fetch re-issues and acks.
        else if (icache_ack && !redirect_active && !span_stale_ack)
            inst_if_hold <= icache_rdata;
`else
        else if (icache_ack && !redirect_active)
            inst_if_hold <= icache_rdata;  // Capture only valid (non-stale) ACKs
`endif
    end

`ifdef IADU_FIX
    // ====================================================================
    // IADU_FIX (2026-06-15) — break the combinational index<->icache loop.
    //
    // ROOT CAUSE of the silicon fetch corruption: the BRAM read index is
    //   inport_addr_i = current_pc = IMMU(corrected_pc_if1),
    //   corrected_pc_if1 = increment_pc_by_2 ? current_pc_if1-2 : current_pc_if1
    // and increment_pc_by_2 is the IADU's COMBINATIONAL output, derived from
    // inst_if2. inst_if2 (= inst_if when if_id_reg_en_ff) was, in the unfixed
    // design, driven by the COMBINATIONAL pass-through "inst_if = icache_rdata"
    // on an ack cycle. icache_rdata is the cache's combinational read of the
    // current index (see CLAUDE.md Issue #6: inport_data_rd_o is combinational).
    // That closes the loop:
    //   index -> icache_rdata -> inst_if -> inst_if2 -> IADU.increment_pc_by_2
    //         -> corrected_pc_if1 -> index.
    // During a word-spanning / 2-byte-misaligned compressed fetch the IADU's
    // increment_pc_by_2 depends on the very word the index just fetched, so the
    // index oscillates mid-cycle. Zero-delay sim settles, but on silicon the
    // BRAM latches a TRANSIENT wrong index and reads a foreign line.
    //
    // FIX: remove the combinational pass-through. inst_if is sourced ONLY from
    // the registered inst_if_hold (a flop, updated on ack). The IADU therefore
    // decodes a GLITCH-FREE registered word, so increment_pc_by_2 — and hence
    // the BRAM index — no longer depends on THIS fetch's own combinational
    // icache_rdata. The loop is broken: index now depends only on flop outputs
    // (current_pc_if1, and increment_pc_by_2 computed off the registered word),
    // never on the live cache data of the cycle being fetched.
    //
    // Progress / no-deadlock: inst_if is a pure flop output, so this only DELAYS
    // a freshly-acked word's visibility to the IADU by the single cycle it takes
    // inst_if_hold to capture it (it already captures on the same ack). The IF
    // FSM waits for icache_ack regardless, and the PC pipeline is untouched —
    // there is no held PC and no frozen select, so none of the first attempt's
    // desync/deadlock conditions can arise. Every fetch still advances:
    //  (1) STATE_NORMAL upper-half compressed (increment_pc_by_2=1): the word is
    //      captured in inst_if_hold on its ack; the next cycle the IADU sees it
    //      registered, sets increment_pc_by_2 off the flop -> index = the stable
    //      current_pc_if1-2 word -> served, PC advances.
    //  (2) STATE_FETCH_UPPER 32-bit spanning (increment_pc_by_2=0): each word is
    //      captured registered; prev_inst (already registered in the IADU) +
    //      registered current word assemble the spanning insn; PC advances +4.
    //  (3) STATE_HOLD back-to-back compressed: served from the IADU's registered
    //      prev_inst; index advances to the next word.
    // Settled value is identical to the unfixed design (verified equal to the
    // IDX_FIX golden instruction trace); only the fetch handshake is, like the
    // mutually-exclusive in-cache IDX_FIX, one cycle later on a just-acked word.
    assign inst_if = inst_if_hold;
`else
    always_comb begin
        if (icache_ack && !redirect_active)
            inst_if = icache_rdata;     // Combinational pass-through on valid ACK
        else
            inst_if = inst_if_hold;     // Hold previous value otherwise
    end
`endif

`ifdef SPANPROBE
    // Stale-ack-pairing probe: report every icache_ack whose outstanding fetch
    // address differs from the live fetch PC (current_pc). This is the window in
    // which inst_if_hold captures data for an OLD address while the IADU is at a
    // NEW PC -> spanning-instruction upper/lower parcel mismatch on silicon.
    always_ff @(posedge clk) begin
        if (icache_ack && !redirect_active) begin
            if (outstanding_addr_q != current_pc[31:0])
                $display("[SPANPROBE] t=%0t STALE-ACK ic_state=%0d ack_addr(outstanding)=%08x current_pc=%08x rdata=%08x captured_into_inst_if_hold",
                         $time, ic_state_q, outstanding_addr_q, current_pc[31:0], icache_rdata);
        end
    end
`endif

`ifdef ICACHE_CAP
    assign dbg_icache_rdata = icache_rdata;  // cache OUTPUT (post addr[4:2] extraction)
    assign dbg_icache_ack   = icache_ack;
    // Core instruction-fetch FSM snapshot (all signals local to rv64imac_top).
    assign dbg_outstanding  = outstanding_addr_q;
    assign dbg_fetchst      = {25'b0, ic_state_q,
                               redirect_pending_q, redirect_active, redirect_now,
                               icache_ack, icache_accept};
`endif

`ifdef UCPROBE
    // icache_stall lives in this module (rv64imac_top), not data_path. Drive the
    // UCPROBE tap directly. The rest of the dbg_uc_* outputs are auto-connected
    // by the data_path `.*` instance. Pure observation, macro-off byte-identical.
    assign dbg_uc_icache_stall = icache_stall;
`endif



    logic [63:0] dcsr, dpc;                  // changed to 64
    core_dbg_fsm u_core_dbg_fsm (
        .clk_i             (clk),
        .reset_i           (~reset_n),
        .ebreak_inst_mem   (ebreak_inst_mem),
        .dbg_resumereq_i   (dbg_resumereq),
        .dbg_haltreq_i     (dbg_haltreq),
        .core_resumeack_o  (core_resumeack),
        .core_running_o    (core_running),
        .core_halted_o     (core_halted),
        .dont_trap         (dont_trap),
        .cinst_pc          (cinst_pc),
        .next_pc_if1       (next_pc_if1),
        .dbg_ret           (dbg_ret),
        .trap              (trap),
        .trap_ret          (trap_ret),
        .inst_valid_wb     (inst_valid_wb),

        .dcsr_o            (dcsr),
        .dpc_o             (dpc),

        // abstract register access interface
        .dbg_ar_en         (dbg_ar_en),
        .dbg_ar_wr         (dbg_ar_wr),
        .dbg_ar_ad         (dbg_ar_ad),
        .dbg_ar_do         (dbg_ar_do)
    );

    always_comb begin 
        if(dbg_ar_ad < 32'h1000)
            case(dbg_ar_ad)
                16'h07b0: dbg_ar_di = dcsr;
                16'h07b1: dbg_ar_di = dpc;
                default:  dbg_ar_di = dbg_csr_result;
            endcase
        else if(dbg_ar_ad >= 32'h1000 && dbg_ar_ad <= 32'h101f)
             dbg_ar_di = dbg_gpr_rdata;
        else dbg_ar_di = dbg_gpr_rdata;
    end
    assign dbg_ar_done = dbg_ar_en;

    assign trap_ret = trap_ret_mem;


`ifdef ICACHE_STUCK_PROBE
    // Additive, ifdef-gated, default-OFF. Counts fetch-loop events and redirect
    // sources to find what pins the PC.
    integer p_cyc, p_pcchg, p_ack, p_bh, p_trap, p_tret, p_sfence, p_fencei, p_rep;
    logic [63:0] p_lastpc;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            p_cyc<=0; p_pcchg<=0; p_ack<=0; p_bh<=0; p_trap<=0; p_tret<=0;
            p_sfence<=0; p_fencei<=0; p_rep<=0; p_lastpc<=64'hFFFF_FFFF;
        end else begin
            p_cyc <= p_cyc + 1;
            if (current_pc_if != p_lastpc) begin p_pcchg <= p_pcchg + 1; p_lastpc <= current_pc_if; end
            if (icache_ack)  p_ack     <= p_ack + 1;
            if (branch_hazard) p_bh    <= p_bh + 1;
            if (trap)        p_trap    <= p_trap + 1;
            if (trap_ret)    p_tret    <= p_tret + 1;
            if (sfencevmaM)  p_sfence  <= p_sfence + 1;
            if (fenceiM)     p_fencei  <= p_fencei + 1;
            if ((p_cyc % 250000) == 249999 && p_rep < 6) begin
                p_rep <= p_rep + 1;
                $display("[FETCHLOOP] cyc=%0d pc_changes=%0d icache_ack=%0d | REDIRECTS: branch=%0d trap=%0d trap_ret=%0d sfence=%0d fencei=%0d | pc_if=%h ic_state=%0d",
                         p_cyc, p_pcchg, p_ack, p_bh, p_trap, p_tret, p_sfence, p_fencei,
                         current_pc_if, ic_state_q);
            end
        end
    end
    final $display("[FETCHLOOP-FINAL] cyc=%0d pc_changes=%0d ack=%0d branch=%0d trap=%0d trap_ret=%0d sfence=%0d fencei=%0d",
                   p_cyc, p_pcchg, p_ack, p_bh, p_trap, p_tret, p_sfence, p_fencei);
`endif

endmodule   
