import riscv_types::*;

module data_path import cvw::*; #(
    parameter cvw_t P,
    parameter DMEM_DEPTH = 1024, 
    parameter IMEM_DEPTH = 1024,
    parameter ROB_DEPTH = 32
)(
    input logic clk, 
    input logic reset_n,

    // outputs to controller 
    output logic [6:0] opcode_id,
    // additional signal has been added 
    output logic [6:0] fun7_exe,
    output logic [2:0] fun3_exe, fun3_mem,
    output logic zero_mem,
    output logic [1:0] alu_op_exe,
    output logic jump_mem, 
    output logic branch_mem,

    // control signals from the controller 
    input logic reg_write_id, 
    input logic mem_write_id, 
    input logic mem_to_reg_id, 
    input logic branch_id, 
    input logic alu_src_id,
    input logic jump_id, 
    input logic lui_id,
    input logic auipc_id, 
    input logic is_word_id,
    input logic jal_id,
    input logic r_type_id,
    input logic [1:0] alu_op_id,
    input logic sys_inst_id,
    input logic is_atomic_id,
    input logic illegal_inst_id,
    input logic is_montgomery_id,

    // modified
    input logic [9:0] alu_ctrl_exe,
    // additional signal has been added for AES
    input logic pc_sel_mem,


    // forwarding unit stuff
    output wire [4:0] rs1_id,
    output wire [4:0] rs2_id,
    output wire [4:0] rs1_exe,
    output wire [4:0] rs2_exe,
    output wire [4:0] rs2_mem,
    output wire [4:0] rd_mem,
    output wire [4:0] rd_wb,
    output wire [4:0] commit_rd,
    output wire commit_reg,
    output wire [4:0] mul_rd_wb,
    output wire reg_write_mem,
    output wire reg_write_wb,

    input  wire [2:0] forward_rd1_id,
    input  wire [2:0] forward_rd2_id,
    input  wire [1:0] forward_rd1_exe,
    input  wire [1:0] forward_rd2_exe,
    input  wire forward_rd2_mem,


    // hazard handler data required from the data path
    output  wire mem_to_reg_exe,
    output  wire mem_to_reg_pipl_mem,  // pipelined mem_to_reg from exe_mem register (stable for forwarding)
    output  wire [4:0] rd_exe,
    output  wire [4:0] mul_rd_stage2, mul_rd_stage3, mul_rd_stage4, mul_rd,
    output  wire       load_hazard,


    // signals to control the flow of the pipeline
    input logic if_id_reg_clr, 
    input logic id_exe_reg_clr,
    input logic exe_mem_reg_clr,
    input logic mem_wb_reg_clr,

    input logic if_id_reg_en, 
    input logic id_exe_reg_en,
    input logic exe_mem_reg_en,
    input logic mem_wb_reg_en,
    input logic pc_reg_en,


    // memory bus (addr, data was changed to 64 bits!)
    output logic [63:0] mem_addr_mem_o,  // TODO
    output logic [63:0] mem_wdata_mem_o, // TODO
    output logic [2:0] mem_op_mem_o,  // TODO
    input logic [63:0] mem_rdata_mem, 
    output logic mem_write_mem_o,     // TODO
    output logic mem_to_reg_mem,
    output logic [7:0] mem_wsel_mem,
    input logic mem_ack_mem,
    input logic mem_err_mem,




    // to pipeline controller from memory bus
    output logic lsu_stall,
    output logic atomic_unit_stall,
    output logic is_atomic_mem,
    output logic is_mul_exe,
    output logic div_busy,
    output logic div_ready, 
    output logic mul_ready,
    output logic inst_valid_mem,
    output logic is_div_exe,
    output logic [4:0] div_rd,
    input logic  flush_div,
    output logic mul_busy,

    // inst mem access (pc was changed to 64 bits!)
    output logic [63:0] current_pc_if,
    input logic [31:0] inst_if,

    // timer interrupt from the clint
    input logic timer_irq,
    input logic [63:0] mtime_i,   // CLINT mtime for the time CSR (rdtime)
    input logic m_external_irq,
    input logic s_external_irq,
    input logic msip_out,

    output logic trap,
    output logic trap_ret_mem,
    output logic sfencevmaM,
    output logic fenceiM,

    output logic [63:0] next_pc_if1,        // (pc was changed to 64 bits!)
    output logic        ebreak_inst_mem,

    input  logic        core_halted,
    input  logic        dbg_ar_en,
    input  logic        dbg_ar_wr,
    input  logic [15:0] dbg_ar_ad,
    // do, gpr_rdata, csr_result all changed to 64 bits!
    input  logic [63:0] dbg_ar_do,

    output logic [63:0] dbg_gpr_rdata,
    output logic [63:0] dbg_csr_result,


    output logic inst_valid_wb,
    // pcs changed to 64 bits!
    output logic [63:0] cinst_pc,
        input  logic [63:0] dpc,
        input  logic dbg_ret,
        input  logic dont_trap,
        input  logic core_running,
    output logic is_montgomery_exe,
    output logic rob_stall_id,
    output logic mem_to_reg_wb,
    output logic is_atomic_wb,
    output logic rst_rs1_valid,
    output logic rst_rs2_valid,

    // ROB ID signals for WB forwarding guard (needed by forwarding unit)
    output logic [4:0] rs1_rob_id,
    output logic [4:0] rs2_rob_id,
    output logic [4:0] rob_id_wb,

    // PORTS FOR I-CACHE CONTROL
    output logic [63:0] SATP_REGW_o,          // Expose SATP
    output logic [1:0]  current_priv_mode_o,  // Expose Privilege Level
    output logic        ITLBMissF_o,          // Expose ITLB Miss status
    output logic        hptw_stall_o,         // Expose Page Walker Stall

    // --------------------------------------------------------
    // D-CACHE AXI MASTER INTERFACE (exposed to SoC level)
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
    // UNCACHED AXI MASTER INTERFACE (for peripheral bypassing D-cache)
    // --------------------------------------------------------
    // AXI Write Address Channel
    output logic         uncached_axi_awvalid_o,
    input  logic         uncached_axi_awready_i,
    output logic [31:0]  uncached_axi_awaddr_o,
    output logic [3:0]   uncached_axi_awid_o,
    output logic [7:0]   uncached_axi_awlen_o,
    output logic [1:0]   uncached_axi_awburst_o,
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
    // AXI Read Data Channel
    input  logic         uncached_axi_rvalid_i,
    output logic         uncached_axi_rready_o,
    input  logic [63:0]  uncached_axi_rdata_i,
    input  logic [1:0]   uncached_axi_rresp_i,
    input  logic [3:0]   uncached_axi_rid_i,
    input  logic         uncached_axi_rlast_i

`ifdef HPTWPROBE
    // ===================================================================
    // HPTWPROBE (2026-06-16): raw DTLB-fill / HPTW / handshake nets exposed
    // to soc_top for FF-based shadow capture of the sv39 DTLB-fill/re-lookup
    // LIVELOCK. All core_clk domain. Capture FFs + counters + DM window live
    // in soc_top (mirrors the ICACHE_CAP pattern). Pure observation.
    // ===================================================================
    // -- TLB / fill (priority 1)
    ,output logic        dbg_hp_dtlbmiss      // DTLBMissM (D-side TLB miss → walk request)
    ,output logic        dbg_hp_itlbmiss      // ITLBMissF (I-side TLB miss)
    ,output logic        dbg_hp_dtlbwrite     // DTLBWriteM (D-TLB fill write-enable, esp. at LEAF)
    ,output logic        dbg_hp_itlbwrite     // ITLBWriteF (I-TLB fill write-enable)
    ,output logic [63:0] dbg_hp_lsva          // mem_addr_mem_virt (current D lookup VA)
    ,output logic [63:0] dbg_hp_pte           // PTE captured by the walker (leaf at LEAF)
    ,output logic [1:0]  dbg_hp_pagetype      // PageType (00=4K,01=2M,10=1G)
    // -- HPTW (priority 2)
    ,output logic [3:0]  dbg_hp_wstate        // WalkerState (raw 4-bit FSM)
    ,output logic        dbg_hp_selhptw       // sel_hptw (HPTW owns the bus)
    ,output logic        dbg_hp_dtlbwalk      // DTLBWalk (1=this walk is D-side)
    ,output logic [1:0]  dbg_hp_hptwrw        // HPTWRW {rd,wr} the walker issues
    // -- HPTW↔dcache handshake (priority 3)
    ,output logic        dbg_hp_rd_gated      // dcache_rd_gated
    ,output logic [7:0]  dbg_hp_wr_gated      // dcache_wr_gated
    ,output logic        dbg_hp_cpu_accept    // dcache_cpu_accept_o
    ,output logic        dbg_hp_dcache_ack    // dcache_ack_o
    ,output logic        dbg_hp_rd_accepted   // hptw_rd_accepted_q
    ,output logic        dbg_hp_own_ack       // hptw_own_ack
    ,output logic        dbg_hp_bus_stall     // hptw_bus_stall_input (DCacheBusStallM into HPTW)
`endif

`ifdef STWCAP
    // STWCAP (2026-06-16): pass-through of the D-cache data-RAM write-port taps
    // from dcache_inst (l2_cache → l2_cache_core_vipt) up to soc_top, where the
    // last-2-write + counter shadow capture lives. Pure observation, no logic.
    ,output logic        dbg_dw_we
    ,output logic [31:0] dbg_dw_strb
    ,output logic [15:0] dbg_dw_addr
    ,output logic [ 3:0] dbg_dw_state
    ,output logic [ 1:0] dbg_dw_lane
    ,output logic [63:0] dbg_dw_data
`endif

`ifdef RFLPROBE
    // RFLPROBE (2026-06-18): pass-through of the L2-outport REFILL/READ-path taps
    // from dcache_outport_inst up to soc_top (bound via .*). Pure observation.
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
    // ===================================================================
    // COREPROBE (2026-06-18): raw CORE-PIPELINE / FETCH / TRAP nets exposed to
    // soc_top for the create_linear core-wedge ILA. The L2 D-outport is IDLE at
    // the hang (no pending refill) — so the core is wedged with no data-memory
    // transaction. These taps read off WHERE the core PC is stuck and WHY (stall
    // reasons, pipeline occupancy, retire/trap activity). All core_clk domain,
    // pure observation (driven by `assign` below). Bound .* up through
    // rv64imac_top -> soc_top, mark_debug'd via core_mark_debug.xdc.
    // ===================================================================
    // -- WHERE: fetch PC + pipeline-stage occupancy (ESSENTIAL)
    ,output logic [63:0] dbg_c_pc_if          // current_pc_if (the fetch PC)
    ,output logic        dbg_c_iv_if2         // inst_valid_if2
    ,output logic        dbg_c_iv_id          // inst_valid_id
    ,output logic        dbg_c_iv_exe         // inst_valid_exe
    ,output logic        dbg_c_iv_mem         // inst_valid_mem
    ,output logic        dbg_c_iv_wb          // inst_valid_wb
    // -- WHY (stalls)
    ,output logic        dbg_c_rob_stall      // rob_stall (ROB full)
    ,output logic        dbg_c_rob_stall_id   // rob_stall_id
    ,output logic        dbg_c_rob_empty      // rob_empty
    ,output logic        dbg_c_lsu_stall      // lsu_stall
    ,output logic        dbg_c_atomic_stall   // atomic_unit_stall
    ,output logic        dbg_c_flush_div      // flush_div
    // -- TRAP / retire (is it redirecting/trapping at commit?)
    ,output logic        dbg_c_commit_reg     // commit_reg (a reg-write retired)
    ,output logic        dbg_c_commit_store   // commit_store (a store retired)
    ,output logic        dbg_c_cmt_exc        // commit_exception
    ,output logic [5:0]  dbg_c_cmt_exc_code   // commit_exception_code
    ,output logic        dbg_c_cmt_pc_sel     // commit_pc_select
    ,output logic        dbg_c_cmt_mret       // commit_trap_mret
    ,output logic        dbg_c_cmt_sret       // commit_trap_sret
    ,output logic        dbg_c_exc_inflight   // exception_inflight (sticky latch)
    // -- ROB pointers (full/empty/stuck)
    ,output logic [3:0]  dbg_c_rob_head       // rob_head
    ,output logic [3:0]  dbg_c_next_rob_id    // next_rob_id
    ,output logic [4:0]  dbg_c_rob_n          // rob_n (occupancy)
    // -- HIGH VALUE: 64-bit PC flow at retire
    ,output logic [63:0] dbg_c_cmt_exc_pc     // commit_exception_pc (faulting PC)
    ,output logic [63:0] dbg_c_cmt_next_pc    // commit_next_pc (retire PC flow)
`endif

// changed address and data to 64 bits!
    `ifdef tracer
        ,output logic [31:0] rvfi_insn,
        output logic [4:0]  rvfi_rs1_addr,
        output logic [4:0]  rvfi_rs2_addr,
        output logic [63:0] rvfi_rs1_rdata,
        output logic [63:0] rvfi_rs2_rdata,
        output logic [4:0]  rvfi_rd_addr,
        output logic [63:0] rvfi_rd_wdata,
        output logic [63:0] rvfi_pc_rdata,
        output logic [63:0] rvfi_pc_wdata,
        output logic [63:0] rvfi_mem_addr,
        output logic [63:0] rvfi_mem_wdata,
        output logic [63:0] rvfi_mem_rdata,
        output logic        rvfi_valid
    `endif
    );
        
        // 2 bits are being added for selection between SHA instructions 
        logic [4:0]  func5_exe;
        logic [4:0]  sha_sel_exe;
        logic [6:0]  opcode_exe;
        logic        no_jump;
        logic [63:0] current_pc_id;         // pc changed to 64 bits!
        logic        prv_fetch_busy;
        // hw048: ILA visibility — pipeline-stage PCs for execution tracking
        logic [31:0] inst_id, inst_exe, inst_mem;
        logic [63:0] current_pc_exe, current_pc_mem, current_pc_mem_;      // pc changed to 64 bits!
        // all regs are now 64 bits wide!
        logic [63:0] reg_rdata1_id, reg_rdata1_exe, reg_rdata1_mem;
        logic [63:0] reg_rdata2_id, reg_rdata2_exe;
        logic [63:0] reg_wdata_wb;
        // all imms are now 64 bits wide!
        logic [63:0] imm_id,imm_exe, imm_mem, imm_wb;
        // all pcs are now 64 bit wide!
        logic [63:0] pc_plus_4_if1, pc_plus_4_id, pc_plus_4_exe, pc_plus_4_mem,pc_plus_4_wb;
        logic [63:0] pc_minus_2_if1;
        logic [63:0] corrected_pc_if1, corrected_pc_if2;
        logic [63:0] pc_jump_exe, pc_jump_mem;
        logic [63:0] result_wb;                                     // also should be 64 bits!
        logic [63:0] tvec, trap_base_pc, trap_pc,  trap_return_pc, misa_csr_reg;
        logic [63:0] trap_pc_tmp;
        logic [5:0]  trap_cause;
        // trap_ret_mem already declared as output port
        // hw048: ILA visibility — trap signals
        logic        trap_mret_id, trap_mret_exe, trap_mret_mem;
        logic        trap_sret_id, trap_sret_exe, trap_sret_mem;
        logic        trap_mret;
        logic        trap_sret;
        // logic        trap_ret_id, trap_ret_exe;
    
    
        logic        reg_write_id_, reg_write_exe;
        logic        alu_src_exe;
        logic        mem_write_exe;
        logic        branch_exe;
        logic        jump_exe, jump_wb;
        logic        lui_exe, lui_mem, lui_wb;
        logic        auipc_exe, auipc_mem, auipc_wb;
        logic        jal_exe, jal_mem, jal_wb;
        logic        zero_exe;
        logic        csr_en_id, csr_en_exe, csr_en_mem;
        logic        csr_inst_id, csr_inst_exe, csr_inst_mem;  
        logic        sret_inst_id; 
        logic        mret_inst_id; 
        logic        wfi_inst_id;  
        logic        pc_sel_wb; // used in the trap logic 
        logic        is_comp_if2;
        logic        is_word_exe;
    
    
        // atomic extension (_data go to 64 bits!)
        logic        is_atomic_exe;
        logic [4:0]  fun5_mem;
        logic        mem_write_req_mem;
        logic        mem_to_reg_req_mem;
        logic [63:0] mem_wdata_frw_mem;
        logic [63:0] atomic_unit_wdata_mem;
        logic        atomic_unit_valid_rd_mem;
        logic [63:0] mem_rdata_wb;
    
        /// additional signal for crypto result (signals now 64 bits wide!)
        logic [63:0] result_exe;
        logic [63:0] crypto_result_exe;                     
        logic [63:0] alu_result_exe, alu_result_mem;
        logic [63:0] result_mem;
        logic [63:0] rdata2_frw_mem;
        logic [63:0] current_pc_if1;
        logic [63:0] current_pc_if2, pc_plus_2_if2, pc_plus_4_if2;
        logic [31:0] inst_if2;
        logic [11:0] csr_addr_id, csr_addr_exe, csr_addr_mem;                       // addr to reg file?
        logic [31:0] inst_if2_uncomp;
    
        logic        is_mul_id;
        logic        is_div_id;
        logic [63:0] mul_result_mem;                                 // now 64 bits wide
        logic [63:0] div_result;                                                    // now 64 bits wide
        // logic [4:0]  mul_rd;
    `ifdef tracer
        logic [63:0] div_pc;                                                        // now 64 bits wide
        logic [31:0] div_inst;
    `endif
        logic [$clog2(ROB_DEPTH)-1:0] div_rob_id;
    
        logic        reg_write_mem_;
    
    
        // exeptions support (5 exceptions supported yet)
        logic        ecall_inst_id, ecall_exe, ecall_mem; 
        logic        inst_addr_malign_mem;
        logic        inst_access_fault_mem;
        logic        load_addr_malign_mem;
        logic        load_access_fault_mem;
        logic        illegal_inst_exe, illegal_inst_mem;
        logic        csr_illegal_access;
        logic        store_amo_addr_malign_mem;
        logic        store_amo_access_fault_mem;
        logic        ebreak_inst_id, ebreak_inst_exe;
    
    
        logic inst_valid_if2, inst_valid_id, inst_valid_exe;
    
        logic is_montgomery_mem, is_montgomery_wb;
    
        //Virtual Memory
        bit [63 : 0] PTE;
        bit [1 : 0] PageType;
        bit [ 1 : 0] PreLSURWM, LSUAtomicM;
        bit DTLBWriteM, ITLBWriteF;

        bit DataUpdateDAM;
        bit DTLBMissOrUpdateDAM;
        bit [63 : 0] mem_addr_mem_virt;
        bit LSULoadAccessFaultM, LSUStoreAmoAccessFaultM;
        bit LSULoadPageFaultM, LSUStoreAmoPageFaultM;
        bit [63:0] atomic_unit_wdata_intermediate; // Intermediate signal
        bit [6 : 0] fun7_mem;
    
        // ROB signals 
        logic [$clog2(ROB_DEPTH)-1:0] next_rob_id;
        logic [$clog2(ROB_DEPTH)-1:0] rob_id_id, rob_id_exe, rob_id_mem;
        // rob_id_wb is now an output port
        logic [$clog2(ROB_DEPTH)-1:0] flush_reg_id;
        logic flush_rst;
        logic rob_stall;
        logic rob_empty;
        logic [$clog2(ROB_DEPTH)-1:0] rob_head;
        logic lsu_st_direct_valid;
        logic rob_head_is_store;  // store at MEM matching ROB head, bypass comp_q
        logic [$clog2(ROB_DEPTH):0] rob_n;  // current ROB occupancy
        logic commit_store;
        logic [$clog2(ROB_DEPTH)-1:0] commit_rob_id;
        logic [63:0] commit_data;

        // AMO LSU-ROB signals
        logic        lsu_amo_set_store;
        logic [$clog2(ROB_DEPTH)-1:0] lsu_amo_rob_id;
    
        logic commit_pc_select;
        logic commit_trap_mret;
        logic commit_trap_sret;
        logic [63:0] commit_next_pc;
        logic commit_exception;
        logic [5:0] commit_exception_code;
        logic [63:0] commit_exception_pc;
        logic [63:0] commit_mtval;
        logic [63:0] rob_rs1_data;
        logic [63:0] rob_rs2_data;
        logic        rob_rs1_ready;
        logic        rob_rs2_ready;
    
    
        // RST signals
        // rs1_rob_id and rs2_rob_id are now output ports
    
        logic [$clog2(ROB_DEPTH)-1:0] mul_rob_id;
    
    
        logic        mem_write_mem; 
        logic [2:0]  mem_op_mem;
        logic [63:0] mem_addr_mem;
        logic [63:0] mem_wdata_mem;
    
    
    
    
        // turned data and pc to 64 bits!
        `ifdef tracer 
            logic [31:0] inst_wb;
            logic [4:0]  rs1_mem;
            logic [4:0]  rs1_wb, rs2_wb;
            logic [63:0] reg_rdata1_wb, reg_rdata2_wb;
            logic [63:0] current_pc_wb;
            logic [63:0] mem_wdata_wb, mem_addr_wb;
        `endif
    
        // ============================================   
        //                Fetch Stage 1 
        // ============================================  
     
        // pc adder (accomodated for 64 bits [tvec, trap_pc_tmp..])
        logic increment_pc_by_2;
        logic hold_pc;
        // hw048: ILA visibility — exception_mem fires on memory-stage trap
        logic exception_mem;
        // inst_valid_mem-gated branch/jump redirect (see no_jump below)
        logic pc_sel_mem_v;

        assign pc_plus_4_if1 = hold_pc           ? (corrected_pc_if1) : (corrected_pc_if1 + 4);
        assign pc_minus_2_if1 = current_pc_if1 - 2;
        assign trap_base_pc = { tvec[63:2], 2'b00 };
         // Asynchronous interrupts set pc to BASE+4×cause (ref: c3.1 pg40)
        assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && ~commit_exception) ? (trap_base_pc + (trap_cause << 2)) : {1'b0,trap_base_pc};
        assign trap_pc      = trap_pc_tmp[63:0];
    
        // assign no_jump = ~(trap | (trap_ret & dont_trap) | commit_pc_select);
        // pc_sel_mem (branch/jump taken, from branch_controller) is NOT gated by
        // inst_valid_mem at its source — unlike sfencevmaM/fenceiM (lines ~1641-1642)
        // and illegal_inst_mem (~1637). A stale branch/jump can sit in the EXE/MEM
        // pipeline register with branch_mem/jump_mem still asserted while
        // inst_valid_mem is low (e.g. during the multi-cycle uncached-store stall),
        // re-firing pc_sel_mem every cycle and force-redirecting the PC (pc_reg_en is
        // bypassed via ~no_jump in the PC wen). Gate it by inst_valid_mem to mirror
        // the fence redirects. Silicon-only: functional sim doesn't hold a stale
        // branch in MEM long enough to expose the re-fire.
        // PC_PROBE MEASUREMENT (2026-06-13): revert the redirect-gate fix to the
        // contradiction-era (committed/pre-fix) behavior so the ILA observes the
        // SAME logic that produced the StageAB-vs-proof contradiction. pc_sel_mem_v
        // here is just a renamed alias of the UNGATED pc_sel_mem so the rest of the
        // file + the ILA probe still reference pc_sel_mem_v.
        assign pc_sel_mem_v = pc_sel_mem;
        assign no_jump = ~(trap | trap_ret_mem | pc_sel_mem_v | sfencevmaM | fenceiM); // redirect PC at MEM stage for trap returns, branches, traps, SFENCE.VMA, and FENCE.I

        assign trap_ret_mem = trap_mret_mem | trap_sret_mem;

        always_comb begin
            if      (dbg_ret)          next_pc_if1 = dpc;
            else if (trap)             next_pc_if1 = trap_pc;
            else if (trap_ret_mem)     next_pc_if1 = trap_return_pc; // redirect at MEM stage, not commit
            else if (sfencevmaM)       next_pc_if1 = pc_plus_4_mem;  // SFENCE.VMA: re-fetch after fence
            else if (fenceiM)          next_pc_if1 = pc_plus_4_mem;  // FENCE.I: re-fetch to see stores to insn mem
            else if (pc_sel_mem_v)     next_pc_if1 = pc_jump_mem;
            else                       next_pc_if1 = pc_plus_4_if1;
        end
    
        // ============================================
        //               Program Counter
        // ============================================
    
        // changed to 64 bits!
    
        n_bit_reg #( // TODO might need a register with clear
            .n(64),
            `ifdef BOOT
    		.RESET_VALUE(64'hfffff000)
    	`elsif VCS_SIM
    		`ifdef tracer
                         .RESET_VALUE(64'h80000000)
                            // .RESET_VALUE(64'h10000000)
    		`else 
    	             .RESET_VALUE(64'h80000000)
    		`endif
                //.RESET_VALUE(64'hFFFFF000)
        `elsif VIVADO_SIM
                .RESET_VALUE(64'h80000000)
    	`elsif tracer
                .RESET_VALUE(64'h80000000)
        `else
                .RESET_VALUE(64'hfffff000)
        `endif
    
        ) PC_inst (
            .clk(clk),
            .reset_n(reset_n),
            // bug#4 fix: include dbg_ret so a debug RESUME force-loads next_pc_if1
            // (=dpc) into the PC even when the IF stage is stalled. Without this,
            // resuming a HALTREQ_FORCE-halted (wedged mid-fetch) core kept the
            // stale PC and the core ran garbage instead of the debugger-set dpc.
            .wen(pc_reg_en | ~no_jump | dbg_ret),
            .data_i(next_pc_if1),
            .data_o(current_pc_if1)
        );
        assign corrected_pc_if1 = increment_pc_by_2 ? (pc_minus_2_if1):(current_pc_if1);
        // assign current_pc_if    = corrected_pc_if1;


        //==============================================
        //              IMMU
        //==============================================

        //csr_file signals
        bit [63 : 0] SATP_REGW;
        bit STATUS_MXR;
        bit STATUS_SUM;
        bit STATUS_MPRV;  
        bit [1 : 0] STATUS_MPP; 
        bit ENVCFG_PBMTE;   
        bit ENVCFG_ADUE;
        bit TLBFlush;
        bit Exec_to_mem_prev;
        bit ITLBMissOrUpdateAF;
        bit ITLBMissF;
        bit InstrUpdateAF;
        var bit [7 : 0] PMPCFG_ARRAY_REGW [P.PMP_ENTRIES-1 : 0];
        var bit [53 : 0] PMPADDR_ARRAY_REGW [P.PMP_ENTRIES-1 : 0];
        logic [1:0] current_priv_mode;

        bit hptw_instr_page_fault;
        bit hptw_instr_access_fault;
        bit instr_page_fault_if;
        bit instr_access_fault_if;
        bit final_instr_pf_if;
        bit final_instr_af_if;

        //Flop to capture the enable signal of execute to memory from previous stage
        always_ff@(posedge clk or negedge reset_n)
            begin
                if(!reset_n)
                    Exec_to_mem_prev <= 1'b0;
                else
                    Exec_to_mem_prev <= exe_mem_reg_en; //Storing previous stage
            end

        // sfencevmaM is driven from the MEM-stage pipeline register (see below)
        //
        // SILICON HPTW LIVELOCK FIX (2026-06-14, v2): TLBFlush MUST be a true
        // single-cycle pulse. The previous `sfencevmaM & ~Exec_to_mem_prev` form
        // did NOT pulse when the pipeline STALLS: while a `sd -> sfence.vma -> ld`
        // sequence is in flight, the sd (or ld) takes a DTLB miss and the HPTW
        // walks for ~14 cycles. During that stall the sfence sits in MEM with
        // sfencevmaM held high and exe_mem_reg_en=0, so Exec_to_mem_prev stays 0
        // and TLBFlush stayed HIGH continuously. When the HPTW reached LEAF and
        // asserted DTLBWriteM, the held-high TLBFlush forced the new megapage
        // entry's valid bit to ~TLBFlush=0 (tlbcamline.sv:105) -> the DTLB write
        // never satisfied the re-lookup -> DTLBMissM re-asserted -> the walker
        // re-walked forever (the 9-cycle silicon livelock in Linux __set_fixmap).
        // Behavioral-DDR sim only exposes it when the sd/sfence/ld actually run
        // (start the replica at the sd, not the ld), because then the sfence is
        // resident in MEM concurrently with the load's HPTW walk.
        //
        // Fix: edge-detect sfencevmaM and emit a self-clearing one-shot. This
        // (a) flushes the TLB exactly once per sfence as intended, and (b) is
        // guaranteed NOT to be high on a later cycle when the HPTW writes the
        // DTLB during the same stall. A pending sfence still flushes correctly:
        // the one-shot fires the cycle it first appears in MEM; the sfence then
        // re-fetches (line ~482) so any TLB state filled meanwhile is re-flushed
        // by program order if architecturally required.
        logic sfencevma_seen_q;
        always_ff @(posedge clk or negedge reset_n)
            if (!reset_n)            sfencevma_seen_q <= 1'b0;
            else if (~sfencevmaM)    sfencevma_seen_q <= 1'b0; // re-arm when sfence leaves MEM
            else if (TLBFlush)       sfencevma_seen_q <= 1'b1; // latch: pulse consumed
        assign TLBFlush = sfencevmaM & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF; // FIXED one-shot (restored 2026-06-14 after a subagent's before/after test left the buggy form active)
        // ORIGINAL BUGGY form (DO NOT use): assign TLBFlush = sfencevmaM & ~Exec_to_mem_prev;

`ifdef HPTW_TLB_PROBE
        always @(posedge clk) if (DTLBWriteM || (sfencevmaM && sel_hptw))
            $display("[FLUSHPROBE] @t=%0t sfencevmaM=%b Exec_to_mem_prev=%b TLBFlush=%b DTLBWriteM=%b sel_hptw=%b inst_valid_mem=%b mem_wb_reg_clr=%b",
                     $time, sfencevmaM, Exec_to_mem_prev, TLBFlush, DTLBWriteM, sel_hptw, inst_valid_mem, mem_wb_reg_clr);
`endif


        mmu #(.P(P), .TLB_ENTRIES(P.ITLB_ENTRIES), .IMMU(1))
    //These are defined inside CSR
        immu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
            .PrivilegeModeW(current_priv_mode), .DisableTranslation(1'b0),
            // Use the stable I-walk VA while the HPTW is filling the ITLB so the
            // tlbcam writes the entry under the SAME VPN the walk translated
            // (see iptw_vaddr_stable / hptw_pcspill below). When not walking,
            // VAdr is the live fetch PC so TLB-hit fetches see zero latency.
            .VAdr({2'b00, hptw_pcspill}),
            .Size(2'b10),
            .PTE(PTE),  //From hptw
            .PageTypeWriteVal(PageType),    //From hptw
            .TLBWrite(ITLBWriteF),  //From hptw
            .TLBFlush(TLBFlush),    
            .PhysicalAddress(current_pc_if),
            .TLBMiss(ITLBMissF),
            .Cacheable(), .Idempotent(), .SelTIM(),
            .InstrAccessFaultF(instr_access_fault_if), .LoadAccessFaultM(), .StoreAmoAccessFaultM(),
            .InstrPageFaultF(instr_page_fault_if), .LoadPageFaultM(), .StoreAmoPageFaultM(),
            .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
            .UpdateDA(), .CMOpM(4'b0),
            .AtomicAccessM(1'b0),.ExecuteAccessF(1'b1), .WriteAccessM(1'b0), .ReadAccessM(1'b0),
            .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW);
        
        
            assign ITLBMissOrUpdateAF = ITLBMissF | (P.SVADU_SUPPORTED & InstrUpdateAF);    //This will be sent as an input to the idau and lsu
            assign final_instr_pf_if = instr_page_fault_if | hptw_instr_page_fault;
            assign final_instr_af_if = instr_access_fault_if | hptw_instr_access_fault;





        // ============================================
        //              IF1-IF2 Pipeline Register
        // ============================================
        
        logic if_id_reg_en_ff;
        logic if_id_reg_clr_ff;
        n_bit_reg_wo_en #(
            .n(1)
        ) if_id_reg_en_ff_inst (
            .*,
            .data_i(if_id_reg_en),
            .data_o(if_id_reg_en_ff)
        );
        n_bit_reg_wo_en #(
            .n(1)
        ) if_id_reg_clr_ff_inst (
            .*,
            .data_i(if_id_reg_clr),
            .data_o(if_id_reg_clr_ff)
        );
    
    
        if1_if2_reg_t if1_if2_bus_i, if1_if2_bus_o;
    
        assign if1_if2_bus_i = {
            corrected_pc_if1
        };
    
        // IF1-IF2 must NOT be cleared on branch_hazard - clearing it to pc=0
        // creates a phantom instruction that can enter the ROB when a stall
        // outlasts the 2-cycle delayed clear on IF2-ID. Only clear on
        // reset-like events; branch flushing is handled by IF2-ID clears.
        wire if1_if2_clr = core_halted | trap | trap_ret_mem | dbg_ret;

        n_bit_reg_wclr #(
            .n($bits(if1_if2_reg_t)) // Automatically sets width
        ) if1_if2_reg (
            .clk(clk),
            .reset_n(reset_n),
            .clear(if1_if2_clr),
            .wen(if_id_reg_en),
            .data_i(if1_if2_bus_i),
            .data_o(if1_if2_bus_o)
        );
    
        assign current_pc_if2  = if1_if2_bus_o.current_pc;
    
    
        // ============================================   
        //                Fetch Stage 2 
        // ============================================   
        logic [31:0] inst_if_ff;
    
        n_bit_reg_wclr #(
            .n(32),
            .CLR_VALUE(32'h00000013)
        ) if2_reg (
            .*,
            .data_i(inst_if),
            .data_o(inst_if_ff),
            .wen(if_id_reg_en_ff),
            .clear(if1_if2_clr)
        );
        assign inst_if2 = if_id_reg_en_ff ? inst_if : inst_if_ff;
    
    
    
        // ============================================
        //     Instruction Align and Decompress Unit
        // ============================================
        
        iadu iadu_inst (
            .clk(clk),
            .reset_n(reset_n),
            .i_misa(misa_csr_reg),
            .i_inst(inst_if2),
            .i_pc(current_pc_if2),
            .i_pc_if1(current_pc_if1),
            .i_decode_busy(~if_id_reg_en),
            .i_flush(if_id_reg_clr),
            .o_inst(inst_if2_uncomp),
            .o_is_comp(is_comp_if2),
            .o_hold(hold_pc),
            .o_pc_corrected(corrected_pc_if2),
            .o_increment_pc_by_2(increment_pc_by_2),
            .o_fetch_busy(prv_fetch_busy)
        );
 

    
        assign pc_plus_2_if2  = corrected_pc_if2 + 2;
        assign pc_plus_4_if2  = corrected_pc_if2 + 4;
        assign inst_valid_if2 =  |inst_if2_uncomp; // valid if not zero
    
        // ============================================
        //              IF2-ID Pipeline Register
        // ============================================
        
        if2_id_reg_t if2_id_bus_i, if2_id_bus_o;
    
        assign if2_id_bus_i = {
            corrected_pc_if2,
            is_comp_if2 ? (pc_plus_2_if2):(pc_plus_4_if2),
            inst_if2_uncomp,
            inst_valid_if2,
            final_instr_pf_if,
            final_instr_af_if
        };
    
        // Persistent flush flag: keeps IF2-ID cleared until the pipeline
        // actually advances (if_id_reg_en) after a flush event.  This handles
        // the case where a stall (e.g. atomic_unit_stall) outlasts the 2-cycle
        // delayed clear, which would otherwise let wrong-path instructions
        // slip from IF2 into ID.
        logic if2_id_flush_active;
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)
                if2_id_flush_active <= 1'b0;
            else if (if_id_reg_clr)
                if2_id_flush_active <= 1'b1;   // Flush event, start clearing
            else if (if_id_reg_en)
                if2_id_flush_active <= 1'b0;   // Pipeline advanced, done
        end

        n_bit_reg_wclr #(
            .n($bits(if2_id_reg_t)) // Automatically sets width
        ) if_id_reg (
            .clk(clk),
            .reset_n(reset_n),
            .clear(if_id_reg_clr | if_id_reg_clr_ff | if2_id_flush_active),
            .wen(if_id_reg_en),
            .data_i(if2_id_bus_i),
            .data_o(if2_id_bus_o)
        );

        bit instr_pf_id;
        bit instr_af_id;
       
        assign instr_af_id    = if2_id_bus_o.final_instr_af;
        assign instr_pf_id    = if2_id_bus_o.final_instr_pf; 
        assign current_pc_id  = if2_id_bus_o.current_pc;
        assign pc_plus_4_id   = if2_id_bus_o.pc_plus_4;
        assign inst_id        = if2_id_bus_o.inst;
        assign inst_valid_id  = if2_id_bus_o.inst_valid;
    
        // // Track if instruction is fresh (just loaded) or stale (held from stall)
        // // This prevents re-allocating the same instruction to ROB multiple times
        // logic if_id_reg_en_prev;
        // logic inst_is_fresh_id;
    
        // always_ff @(posedge clk, negedge reset_n) begin
        //     if (~reset_n) begin
        //         if_id_reg_en_prev <= 1'b0;
        //     end else begin
        //         if_id_reg_en_prev <= if_id_reg_en;
        //     end
        // end
    
        // // Instruction is fresh if IF-ID register was enabled in previous cycle
        // // This means a new instruction was loaded, not held
        // assign inst_is_fresh_id = if_id_reg_en_prev | if_id_reg_clr | if_id_reg_clr_ff;
    
        // ============================================
        //                Decode Stage
        // ============================================
    
        // Giving descriptive names to field of instructions 
        logic [4:0]  rd_id;
        logic [6:0]  fun7_id;
        logic [2:0]  fun3_id;
        logic [11:0] fun12_id;
    
        // additional signal has been added trap_ret
        logic [4:0] func5_id;
        // sha selector has been added 
        logic [4:0] sha_sel_id;
    
        // AMO Operation
        logic [4:0] amo_op_id, amo_op_exe, amo_op_mem;
    
        assign rs1_id      = inst_id[19:15];
        assign rs2_id      = inst_id[24:20];
        assign rd_id       = inst_id[11:7] ;
        assign fun3_id     = inst_id[14:12];
        assign fun7_id     = inst_id[31:25];
        assign opcode_id   = inst_id[6:0];
        assign csr_addr_id = inst_id[31:20];
        assign fun12_id    = inst_id[31:20];
    
        // these additional assignments are for AES 
        assign func5_id    = inst_id[29:25];
        // sha selector has been extracted 
        assign sha_sel_id  = rs2_id;
        assign amo_op_id   = fun7_id[6:2]; // Extract AMO funct5
    
    
        assign csr_inst_id    = sys_inst_id & ~(fun3_id == 0);
        assign csr_en_id      = csr_inst_id & ~((fun3_id[1] & rs1_id  == 0) | (fun3_id[2] & fun3_id[1] & imm_id==0));
        assign ecall_inst_id  = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h000);
        assign ebreak_inst_id = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h001);
        assign mret_inst_id   = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h302);
        assign sret_inst_id   = sys_inst_id & (fun3_id == 0) & (fun12_id == 12'h102);
        assign wfi_inst_id    = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h105);
        logic sfencevma_id;
        assign sfencevma_id   = sys_inst_id &  (fun3_id == 0) &  (fun7_id == 7'b0001001);
        logic fencei_id;
        assign fencei_id      = (opcode_id == 7'b0001111) & (fun3_id == 3'b001);
        assign trap_mret_id    = mret_inst_id;
        assign trap_sret_id    = sret_inst_id;
        assign is_mul_id      = r_type_id   & fun7_id[0] & ~|fun7_id[6:1]    & ~fun3_id[2];
        assign is_div_id      = r_type_id   & fun7_id[0] & ~|fun7_id[6:1]    &  fun3_id[2];

        // ---- Invalid sub-encoding detection (funct3/funct7 validation) ----
        logic invalid_encoding_id;
        always_comb begin
            invalid_encoding_id = 1'b0;
            case (opcode_id)
                7'b0110011: begin // R-type (OP)
                    case (fun7_id)
                        7'h00: ; // ADD, SLL, SLT, SLTU, XOR, SRL, OR, AND — all funct3 valid
                        7'h01: ; // MUL, MULH, MULHSU, MULHU, DIV, DIVU, REM, REMU — all funct3 valid
                        7'h20: if (fun3_id != 3'b000 && fun3_id != 3'b101) // SUB (f3=0), SRA (f3=5) only
                                   invalid_encoding_id = 1'b1;
                        default: invalid_encoding_id = 1'b1;
                    endcase
                end
                7'b0111011: begin // OP-32 (R-type word)
                    case (fun7_id)
                        7'h00: if (fun3_id != 3'b000 && fun3_id != 3'b001 && fun3_id != 3'b101) // ADDW, SLLW, SRLW
                                   invalid_encoding_id = 1'b1;
                        7'h01: if (fun3_id == 3'b001 || fun3_id == 3'b010 || fun3_id == 3'b011) // MULW(0), DIVW(4), DIVUW(5), REMW(6), REMUW(7)
                                   invalid_encoding_id = 1'b1;
                        7'h20: if (fun3_id != 3'b000 && fun3_id != 3'b101) // SUBW (f3=0), SRAW (f3=5)
                                   invalid_encoding_id = 1'b1;
                        default: invalid_encoding_id = 1'b1;
                    endcase
                end
                7'b0010011: begin // I-type ALU (OP-IMM)
                    case (fun3_id)
                        3'b001: if (fun7_id[6:1] != 6'b000000) // SLLI — top 6 bits must be 0
                                    invalid_encoding_id = 1'b1;
                        3'b101: if (fun7_id[6:1] != 6'b000000 && fun7_id[6:1] != 6'b010000) // SRLI/SRAI
                                    invalid_encoding_id = 1'b1;
                        default: ; // ADDI, SLTI, SLTIU, XORI, ORI, ANDI — any immediate
                    endcase
                end
                7'b0011011: begin // OP-IMM-32 (I-type word)
                    case (fun3_id)
                        3'b000: ; // ADDIW — any immediate
                        3'b001: if (fun7_id != 7'b0000000) // SLLIW
                                    invalid_encoding_id = 1'b1;
                        3'b101: if (fun7_id != 7'b0000000 && fun7_id != 7'b0100000) // SRLIW/SRAIW
                                    invalid_encoding_id = 1'b1;
                        default: invalid_encoding_id = 1'b1; // Only f3=0,1,5 valid
                    endcase
                end
                7'b0000011: begin // LOAD
                    if (fun3_id == 3'b111) // No load with funct3=7
                        invalid_encoding_id = 1'b1;
                end
                7'b0100011: begin // STORE
                    if (fun3_id != 3'b000 && fun3_id != 3'b001 && fun3_id != 3'b010 && fun3_id != 3'b011) // SB, SH, SW, SD
                        invalid_encoding_id = 1'b1;
                end
                7'b1100011: begin // BRANCH
                    if (fun3_id == 3'b010 || fun3_id == 3'b011) // Only 0,1,4,5,6,7 valid
                        invalid_encoding_id = 1'b1;
                end
                7'b1110011: begin // SYSTEM
                    if (fun3_id == 3'b100) // f3=4 not valid
                        invalid_encoding_id = 1'b1;
                    if (fun3_id == 3'b000) begin // ECALL/EBREAK/MRET/SRET/WFI/SFENCE.VMA
                        if (fun12_id != 12'h000 && fun12_id != 12'h001 &&
                            fun12_id != 12'h302 && fun12_id != 12'h102 && fun12_id != 12'h105 &&
                            fun7_id != 7'b0001001) // exclude SFENCE.VMA (fun7=0001001, rs2/rs1 variable)
                            invalid_encoding_id = 1'b1;
                    end
                end
                7'b0101111: begin // AMO
                    if (fun3_id != 3'b010 && fun3_id != 3'b011) // Only .W (f3=2) and .D (f3=3)
                        invalid_encoding_id = 1'b1;
                end
                7'b0001111: begin // MISC-MEM: FENCE (f3=000), FENCE.I (f3=001) valid; others reserved
                    if (fun3_id != 3'b000 && fun3_id != 3'b001)
                        invalid_encoding_id = 1'b1;
                end
                default: ; // decode_control.sv already flags unknown opcodes
            endcase
        end
    
        assign reg_write_id_  = sys_inst_id ? csr_inst_id : reg_write_id; 
    
        logic [63:0] reg_rdata1, reg_rdata2;            // changed to 64 bits!
        logic [63:0] rf_rdata1, rf_rdata2;              
        assign dbg_gpr_rdata = reg_rdata1;
    
        logic dbg_gpr_write;
        assign dbg_gpr_write = dbg_ar_en & dbg_ar_wr & 
                               (dbg_ar_ad>= 32'h1000 && dbg_ar_ad <= 32'h101f);
    
    
        // Track whether current EXE instruction has been inserted into RST
        // This ensures we insert exactly once per instruction, handling both:
        // - Load hazard: exe_mem_reg_en oscillates, but we only insert once
        // - Div conflict: stalled for many cycles, insert when conflict clears
        logic exe_inserted;
        logic valid_exe_to_rst;

        assign valid_exe_to_rst = inst_valid_exe & ~exe_mem_reg_clr & exe_mem_reg_en & ~exe_inserted;

        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)
                exe_inserted <= 1'b0;
            else if (id_exe_reg_en)
                exe_inserted <= 1'b0;  // New instruction arriving at EXE, reset flag
            else if (valid_exe_to_rst)
                exe_inserted <= 1'b1;  // We inserted it, set flag
        end

        // regsiter status table (decode stage)
        rst #(
            .ROB_DEPTH(ROB_DEPTH)
        )   rst_inst (
            .clk(clk),
            .reset_n(reset_n),
            .rs1_id(rs1_id),
            .rs2_id(rs2_id),
            // .rd_id(rd_id),
            // .valid_id(inst_valid_id & ~id_exe_reg_clr & id_exe_reg_en),
            // .reg_write_id(reg_write_id_),
            // .rob_id_id(next_rob_id),
            .rd_exe(rd_exe),
            .valid_exe(valid_exe_to_rst),
            .reg_write_exe(reg_write_exe),
            .rob_id_exe(rob_id_exe),
    
            .commit_reg(commit_reg),
            .commit_rd(commit_rd),
            .commit_rob_id  (commit_rob_id  ),
            .flush_rst(flush_rst),
            .flush_reg_id(flush_reg_id),
            .flush_rob_id(rob_id_mem),
            .rob_head(rob_head),
            .trap_flush(trap),
            .rs1_rob_id(rs1_rob_id),
            .rs2_rob_id(rs2_rob_id),
            .rs1_valid(rst_rs1_valid),
            .rs2_valid(rst_rs2_valid)
        );
    
        // register file (decode stage)
        reg_file reg_file_inst (
            .clk         (clk        ),
            .reset_n     (reset_n    ),
            .reg_write   (core_halted? dbg_gpr_write  : commit_reg),
            .raddr1      (core_halted? dbg_ar_ad[4:0] : rs1_id),
            .raddr2      (rs2_id),
            .waddr       (core_halted? dbg_ar_ad[4:0] : commit_rd),
            .wdata       (core_halted? dbg_ar_do      : commit_data),
            .rdata1      (rf_rdata1),
            .rdata2      (rf_rdata2)
        );
    
        // TODO: final rs1 rs2 data after considering RST (decode stage)
        assign reg_rdata1 = rst_rs1_valid ? rf_rdata1 : rob_rs1_data;
        assign reg_rdata2 = rst_rs2_valid ? rf_rdata2 : rob_rs2_data;
    
        // Immediate unit (decode stage_)
        imm_gen imm_gen_inst (
            .inst(inst_id[31:7]),
            .j_type(jal_id),
            .b_type(branch_id),
            .s_type(mem_write_id),
            .lui(lui_id),
            .auipc(auipc_id),
            .csr_inst(csr_inst_id),
            .imm(imm_id)
        );
    
       // changed to 64 bits wide!
    
       // Forwarding mux for rd1 (decode stage) - 5-way mux using always_comb
       // Selects from: register file, EXE result, MEM result, WB result, ROB data
       // Priority: EXE > MEM > WB > ROB (if !rst_valid) > RegFile
        always_comb begin
            case (forward_rd1_id)
                3'b000: reg_rdata1_id = reg_rdata1;           // No forwarding - use register file
                3'b001: reg_rdata1_id = result_exe;           // Forward from EXE stage (just computed)
                3'b010: reg_rdata1_id = result_mem;  // Forward from MEM stage
                3'b011: reg_rdata1_id = reg_wdata_wb;         // Forward from WB stage
                3'b100: reg_rdata1_id = rob_rs1_data;         // Forward from ROB
                default: reg_rdata1_id = reg_rdata1;
            endcase
        end
    
        // Forwarding mux for rd2 (decode stage) - 5-way mux using always_comb
        // Selects from: register file, EXE result, MEM result, WB result, ROB data
        // Priority: EXE > MEM > WB > ROB (if !rst_valid) > RegFile
        always_comb begin
            case (forward_rd2_id)
                3'b000: reg_rdata2_id = reg_rdata2;           // No forwarding - use register file
                3'b001: reg_rdata2_id = result_exe;           // Forward from EXE stage (just computed)
                3'b010: reg_rdata2_id = result_mem;  // Forward from MEM stage
                3'b011: reg_rdata2_id = reg_wdata_wb;         // Forward from WB stage
                3'b100: reg_rdata2_id = rob_rs2_data;         // Forward from ROB
                default: reg_rdata2_id = reg_rdata2;
            endcase
        end
    
        logic rob_read_stall;
        assign rob_read_stall = (forward_rd1_id == 3'b100 && !rob_rs1_ready) | 
                                (forward_rd2_id == 3'b100 && !rob_rs2_ready);
    
`ifdef STFWD_STALL
        // ====================================================================
        // STFWD_STALL (2026-06-19) — FUNCTIONAL fix for the silicon *w->sd
        // store-data high-word drop (the Linux login blocker).
        //
        // PINNED SILICON BUG: a `*w` op (sext.w/addiw/addw/sllw — sign-extends a
        // 32-bit result to 64-bit, high word = 0xffffffff for bit31=1) whose
        // result is forwarded BACK-TO-BACK into a `sd` (64-bit store) loses its
        // high 32 bits on silicon — the store lands 0x0000_0000_XXXXXXXX instead
        // of 0xffff_ffff_XXXXXXXX. A 4-nop GAP, or a full `li` producer, is
        // correct. The high word [63:32] is alu.sv's 32-fanout replication of the
        // *w sign bit; on the combinational EXE->ID store-data forward
        // (reg_rdata2_id = result_exe, line 1149) it does NOT settle within the
        // back-to-back cycle when captured at reg_rdata2_exe, while the low word
        // (a direct ALU output) does. The prior STDATFWFIX / STFWD_HIWORD_FIX are
        // placement-only (dont_touch buffers) and INSUFFICIENT — the drop
        // persists on silicon because they do not give the high word a settled
        // cycle, they only re-route the same single-cycle combinational forward.
        //
        // FIX (option a — the robust functional fix): when the store in ID takes
        // its store-data (rs2) via the EXE-result forward (forward_rd2_id==001)
        // AND the producer in EXE is a *w op (is_word_exe), STALL the store one
        // cycle by OR-ing into rob_stall_id. rob_stall_id freezes IF/ID/PC and
        // clears the id_exe register (a bubble into EXE), while exe_mem_reg_en is
        // NOT gated by rob_stall_id — so the *w producer advances to MEM. Next
        // cycle the store reads rs2 from the SETTLED MEM-forward
        // (forward_rd2_id==010 -> result_mem, a pipe register) or the regfile,
        // exactly mirroring the working "4-nop gap" / `li` cases. This is a pure
        // one-cycle, self-clearing bubble (is_word_exe for that producer is gone
        // once it leaves EXE), so it cannot deadlock and does not perturb AMO or
        // normal (non-*w) stores. Unlike the placement fixes it CHANGES CYCLE
        // TIMING, so it is directly verifiable in zero-delay simulation.
        logic stfwd_wsd_hazard;
        assign stfwd_wsd_hazard = mem_write_id
                                & (forward_rd2_id == 3'b001)
                                & is_word_exe;
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall
                            | stfwd_wsd_hazard;
`else
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall;
`endif
        assign rob_id_id   = next_rob_id;

        `ifdef SIM_DEBUG
        // DEBUG: track CSR stall behavior with ebreak-triggered watch window
        integer dp_cyc;
        integer dp_ebreak_watch;
        always @(posedge clk or negedge reset_n) begin
            if (!reset_n) begin
                dp_cyc <= 0;
                dp_ebreak_watch <= 0;
            end else begin
                dp_cyc <= dp_cyc + 1;
                // Start watch window when ebreak enters ID stage
                if (ebreak_inst_id & inst_valid_id & ~id_exe_reg_clr)
                    dp_ebreak_watch <= 30;
                else if (dp_ebreak_watch > 0)
                    dp_ebreak_watch <= dp_ebreak_watch - 1;
            end
        end
        always @(posedge clk) begin
            // Print pipeline state in ebreak watch window
            if (dp_ebreak_watch > 0)
                $display("PIPE_DBG cyc=%0d: pc_id=%h pc_exe=%h pc_mem=%h v_id=%b v_exe=%b v_mem=%b csr_en_mem=%b rob_empty=%b rob_ins=%b id_exe_en=%b id_exe_clr=%b exe_mem_en=%b exe_mem_clr=%b trap=%b ew=%0d", dp_cyc, current_pc_id, current_pc_exe, current_pc_mem, inst_valid_id, id_exe_bus_o.inst_valid, inst_valid_mem, csr_en_mem, rob_empty, rob_insert_id, id_exe_reg_en, id_exe_reg_clr, exe_mem_reg_en, exe_mem_reg_clr, trap, dp_ebreak_watch);
        end
        `endif

        // ============================================
        //             ID-EXE Pipeline Register
        // ============================================
        
        id_exe_reg_t id_exe_bus_i, id_exe_bus_o;
    
        assign id_exe_bus_i = {
            // data signals 
            current_pc_id, // 64
            pc_plus_4_id,  // 64
            rs1_id,        // 64
            rs2_id,
            rd_id, 
            fun3_id,
            fun7_id, 
            func5_id,
            sha_sel_id,
            amo_op_id, // Added
            opcode_id,
            reg_rdata1_id,
            reg_rdata2_id,
            imm_id,
            csr_addr_id,
            rob_id_id,
            // control signals
            reg_write_id_,
            mem_write_id,
            mem_to_reg_id, 
            branch_id,
            alu_src_id,
            jump_id,
            lui_id,
            auipc_id,
            jal_id,
            alu_op_id,
            csr_inst_id,
            csr_en_id,
            trap_mret_id,
            trap_sret_id,
            is_atomic_id,
            is_mul_id, 
            is_div_id,
            ecall_inst_id,
            illegal_inst_id | invalid_encoding_id,
            inst_valid_id,
            ebreak_inst_id,
            is_montgomery_id,
            is_word_id,
            inst_id,
            instr_pf_id,
            instr_af_id,
            sfencevma_id,
            fencei_id
        };

    n_bit_reg_wclr #(
        .n($bits(id_exe_reg_t))
    ) id_exe_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(id_exe_reg_clr),
        .wen(id_exe_reg_en),
        .data_i(id_exe_bus_i),
        .data_o(id_exe_bus_o)
    );

    bit instr_pf_exe;
    bit instr_af_exe;
    assign instr_pf_exe = id_exe_bus_o.final_instr_pf;
    assign instr_af_exe = id_exe_bus_o.final_instr_af;
    // data signals 
    assign current_pc_exe  = id_exe_bus_o.current_pc; // 64
    assign pc_plus_4_exe   = id_exe_bus_o.pc_plus_4;  // 64
    assign rs1_exe         = id_exe_bus_o.rs1;     // 5
    assign rs2_exe         = id_exe_bus_o.rs2;
    assign rd_exe          = id_exe_bus_o.rd; 
    assign fun3_exe        = id_exe_bus_o.fun3;
    assign fun7_exe        = id_exe_bus_o.fun7;
    // additional signals are being added for AES 
    assign func5_exe       = id_exe_bus_o.fun5;
    assign sha_sel_exe     = id_exe_bus_o.sha_sel;
    assign amo_op_exe      = id_exe_bus_o.amo_op; // Added
    assign opcode_exe      = id_exe_bus_o.opcode;    

    assign reg_rdata1_exe  = id_exe_bus_o.reg_rdata1;
    assign reg_rdata2_exe  = id_exe_bus_o.reg_rdata2;
    assign imm_exe         = id_exe_bus_o.imm;
    assign csr_addr_exe    = id_exe_bus_o.csr_addr;

    // control signals
    assign reg_write_exe     = id_exe_bus_o.reg_write;
    assign mem_write_exe     = id_exe_bus_o.mem_write;
    assign mem_to_reg_exe    = id_exe_bus_o.mem_to_reg;
    assign branch_exe        = id_exe_bus_o.branch;
    assign alu_src_exe       = id_exe_bus_o.alu_src;
    assign jump_exe          = id_exe_bus_o.jump;
    assign lui_exe           = id_exe_bus_o.lui; 
    assign auipc_exe         = id_exe_bus_o.auipc;
    assign jal_exe           = id_exe_bus_o.jal;
    assign alu_op_exe        = id_exe_bus_o.alu_op;
    assign csr_inst_exe      = id_exe_bus_o.csr_inst;
    assign csr_en_exe        = id_exe_bus_o.csr_en;
    assign trap_mret_exe     = id_exe_bus_o.trap_mret;
    assign trap_sret_exe     = id_exe_bus_o.trap_sret;
    assign is_atomic_exe     = id_exe_bus_o.is_atomic;
    assign is_mul_exe        = id_exe_bus_o.is_mul;
    assign is_div_exe        = id_exe_bus_o.is_div;
    assign ecall_exe         = id_exe_bus_o.ecall;
    assign illegal_inst_exe  = id_exe_bus_o.illegal_inst; 
    assign inst_valid_exe    = id_exe_bus_o.inst_valid;
    assign ebreak_inst_exe   = id_exe_bus_o.ebreak_inst;
    assign is_montgomery_exe = id_exe_bus_o.is_montgomery;
    assign is_word_exe       = id_exe_bus_o.is_word;
    logic is_sfencevma_exe;
    assign is_sfencevma_exe  = id_exe_bus_o.is_sfencevma;
    logic is_fencei_exe;
    assign is_fencei_exe     = id_exe_bus_o.is_fencei;
    assign inst_exe          = id_exe_bus_o.inst;
    assign rob_id_exe        = id_exe_bus_o.rob_id;



    // ============================================
    //                Execute Stage 
    // ============================================


    // forwarding multiplexers (now 64 bits wide!)
    wire [63:0] rdata1_frw_exe, rdata2_frw_exe;

    // // logic added to handle core case in the forwarding 
    // logic [31:0] rdata1_frw_exe_tmp, rdata2_frw_exe_tmp;
    // logic [31:0] rdata1_frw_exe_tmp_ff, rdata2_frw_exe_tmp_ff;
    // logic        exe_mem_reg_en_ff;
    // logic        exe_mem_reg_en_drop;
    // logic        exe_mem_reg_en_rise;
    // always_ff @(posedge clk, negedge reset_n) begin 
    //     if(~reset_n) exe_mem_reg_en_ff <= 'b0;
    //     else exe_mem_reg_en_ff <= exe_mem_reg_en;
    // end
    // assign exe_mem_reg_en_drop =  exe_mem_reg_en_ff & ~exe_mem_reg_en;
    // assign exe_mem_reg_en_rise = ~exe_mem_reg_en_ff &  exe_mem_reg_en;

    // always_ff @(posedge clk, negedge reset_n) begin 
    //     if(~reset_n) begin 
    //         rdata1_frw_exe_tmp_ff <= 'b0;
    //         rdata2_frw_exe_tmp_ff <= 'b0;
    //     end
    //     else if(exe_mem_reg_en_drop) begin 
    //         rdata1_frw_exe_tmp_ff <= rdata1_frw_exe_tmp;
    //         rdata2_frw_exe_tmp_ff <= rdata2_frw_exe_tmp;
    //     end
    // end
    // assign rdata1_frw_exe = (exe_mem_reg_en_rise & ~|forward_rd1_exe) ? rdata1_frw_exe_tmp_ff : rdata1_frw_exe_tmp;
    // assign rdata2_frw_exe = (exe_mem_reg_en_rise & ~|forward_rd2_exe) ? rdata2_frw_exe_tmp_ff : rdata2_frw_exe_tmp;


    // Forwarding now happens at DECODE stage, so EXE stage just uses the forwarded values
    // Data has already been forwarded at ID stage through reg_rdata1_id and reg_rdata2_id
    assign rdata1_frw_exe = reg_rdata1_exe;
    assign rdata2_frw_exe = reg_rdata2_exe;


    // jalr multiplexer
    logic jalr_exe;
    assign jalr_exe = ~jal_exe & jump_exe;
    logic [63:0] jump_base_pc_exe;              // go to 64 bits
    logic [64:0] pc_jump_exe_temp;              // go to 65 bits (why 65? previously was 33 bits)
    
    // Adjusted for 64 bits!
    mux2x1 #(
        .n(64)
    ) jalr_pc_mux (
        .sel(jalr_exe),             // jalr means jump to ([rs1] + imm)
        .in0(current_pc_exe[63:0]),       // all other (pc + imm)
        .in1(rdata1_frw_exe[63:0]),
        .out_(jump_base_pc_exe[63:0])
    );
    assign pc_jump_exe_temp = jump_base_pc_exe + imm_exe;
    assign pc_jump_exe      = {pc_jump_exe_temp[63:1], 1'b0};



    // multiplxers at alu inputs (exe stage) [now 64 bits wide!]
    logic [63:0] alu_op1_exe;
    logic [63:0] alu_op2_exe;
    mux2x1 #(
        .n(64)
    ) alu_op1_mux (
        .sel(auipc_exe),
        .in0(rdata1_frw_exe),
        .in1(current_pc_exe),
        .out_(alu_op1_exe)       
    );

    // (exe stage)  [now 64 bits wide!]
    mux2x1 #(
        .n(64)
    ) alu_op2_mux (
        .sel(alu_src_exe),
        .in0(rdata2_frw_exe),
        .in1(imm_exe),
        .out_(alu_op2_exe)       
    );


    // ============================================
    //                     ALU
    // ============================================
    alu alu_inst (
        .alu_ctrl(alu_t'(alu_ctrl_exe)),
        .op1(alu_op1_exe),
        .op2(alu_op2_exe),
        .is_word(is_word_exe),
        .alu_result(alu_result_exe), 
        .zero(zero_exe)
    );


// `ifdef pqc
//     logic [31:0] pqc_result_exe;
//     pqc_top pqc_top_inst (
//         .operand1_i    (rdata1_frw_exe),          
//         .operand2_i    (rdata2_frw_exe),         
//         .inst_28_27_26 (fun7_exe[3:1]),          // bits [28:26] of your decoded instruction
//         .result_o      (pqc_result_exe)          
//     );
// `endif

`ifdef crypto
    // ============================================
    //                 Crypto Unit 
    // ============================================

    // additional logic has been added for crypto_unit 
    // add an additional mux here to seelct between aes and sha 

    logic [63:0] crypto_alu_result_exe;
   // assign crypto_result_exe = {32d'0 , crypto_result_exe};

    logic crypto_valid;
    // didnt make any changes here for the moment
    crypto_unit crypto_unit_inst(
                .rs1(rdata1_frw_exe),
                .rs2(rdata2_frw_exe),
                .sha_sel(sha_sel_exe[1:0]),
                .crypto_result(crypto_result_exe),
                .crypto_ctrl(alu_t'(alu_ctrl_exe)),
                .result_valid(crypto_valid)
                );
    
    mux2x1 #(
        .n(64)
    ) crypto_alu_mux (
        .sel(crypto_valid),
        .in0(alu_result_exe),
        .in1(crypto_result_exe),
        .out_(crypto_alu_result_exe)
    );

// didnt make any changes here for the moment
    `ifdef pqc

        logic [63:0] pqc_result_mem;
        logic [63:0] pqc_result_wb;
        pqc_top pqc_top_inst (
            .clk, 
            .reset_n,
            .en(exe_mem_reg_en),
            .operand1_i    (rdata1_frw_exe[63:0]),          
            .operand2_i    (rdata2_frw_exe[63:0]),         
            .inst_28_27_26 (fun7_exe[3:1]),          // bits [28:26] of your decoded instruction
            .result_o      (pqc_result_mem)          
        );

        // assign result_exe = is_montgomery_exe ? pqc_result_exe: crypto_alu_result_exe;
        assign result_exe = crypto_alu_result_exe;
    `else 
        assign result_exe = crypto_alu_result_exe;
    `endif
`else
    `ifdef pqc
        // assign result_exe = is_montgomery_exe ? pqc_result_exe: alu_result_exe;
        assign result_exe = alu_result_exe;
    `else
        assign result_exe = alu_result_exe;
    `endif
`endif




    // ============================================
    //               Two Stage Multiplier
    // ============================================
    mul_unit #(64, ROB_DEPTH) mul_inst (
        .clk(clk),
        .reset_n(reset_n),
        .valid_i(is_mul_exe & ~exe_mem_reg_clr & exe_mem_reg_en),
        .is_word_i(is_word_exe),
        .stall_i(1'b0),  // No stall needed - mul writes directly to ROB
        .funct3_i(fun3_exe),
        .rd_i(rd_exe & {5{is_mul_exe & ~exe_mem_reg_clr & exe_mem_reg_en}}), 
        .rob_id_i(rob_id_exe),
        .rs1_i(rdata1_frw_exe),
        .rs2_i(rdata2_frw_exe),
        .rd_ff  (mul_rd_stage2),
        .rd_ff1 (mul_rd_stage3),
        .rd_ff2 (mul_rd_stage4),
        .rd_o   (mul_rd),
        .rob_id_o(mul_rob_id),
        .busy_o(mul_busy),
        .result_o(mul_result_mem),
        .valid_o (mul_ready)
    );   

    // ============================================
    //   Multicycle Division (out_ of the Pipeline)
    // ============================================
    logic flush_div_;

    // assign flush_div_ = trap | core_halted | flush_div;
    assign flush_div_ = trap | core_halted; // TODO: as of now not flushing on WAW
    div_unit #(64, ROB_DEPTH) div_unit (
        .clk(clk),
        .reset_n(reset_n),
        .flush_i(flush_div_),
        .start_i(is_div_exe & ~exe_mem_reg_clr & exe_mem_reg_en),
        .funct3_i(fun3_exe),
        .rs1_i(rdata1_frw_exe),
        .rs2_i(rdata2_frw_exe),
        .is_word_i(is_word_exe),
        .rd_i(rd_exe),
        .ready_o(div_ready),
        .busy_o(div_busy),
`ifdef tracer 
        .pc_i(current_pc_exe),
        .inst_i(inst_exe),
        .pc_o(div_pc),
        .inst_o(div_inst),
`endif
        .rob_id_i(rob_id_exe),
        .rob_id_o(div_rob_id),
        .rd_o(div_rd),
        .result_o(div_result)
    );


    //////////////////////////////////////////////////////////////////
    //                          HPTW                                //
    //////////////////////////////////////////////////////////////////
    

    bit hptw_stall;       // Stalls pipeline during page walk
    bit sel_hptw;         // High when HPTW controls the bus (Hazard prevention)
    bit hptw_flush;       // internal flush signal (optional depending on LSU)
    // RAW HPTW outputs (registered when sel_hptw=0 because of LSU→HPTW pipeline cut).
    // Use the BYPASSED versions (`hptw_muxed_addr` / `hptw_muxed_rw`) elsewhere —
    // those keep DMMU/cache zero-latency when sel_hptw=0.
    bit [65:0] hptw_muxed_addr_raw;
    bit [1 : 0] hptw_muxed_rw_raw;
    bit core_mem_read;
    bit core_mem_write;
    bit dcache_ack_o;

    // Capture mem_addr_mem_virt at the start of each DTLB walk so the HPTW
    // sees a stable virtual address throughout the multi-cycle page-table walk.
    // mem_addr_mem_virt is a live combinational LSU queue output that can change
    // (e.g. due to store-forwarding dequeuing the head entry) in the same cycle
    // that DTLBMissOrUpdateDAM fires.
    logic [63:0] hptw_vaddr_stable;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_vaddr_stable <= '0;
        else if (DTLBMissOrUpdateDAM && !sel_hptw)
            hptw_vaddr_stable <= mem_addr_mem_virt;
    end

    // SILICON ITLB-GARBAGE FIX (2026-06-14): mirror hptw_vaddr_stable on the
    // I-side. The instruction-side HPTW walk was fed PCSpillF = corrected_pc_if1
    // LIVE (combinational fetch PC). When the front-end redirects mid-walk
    // (e.g. an in-program `sfence.vma` re-fetch, or the 16-bit-spill PC
    // increment), corrected_pc_if1 changes WHILE the I-walk is in flight. The
    // walker's HPTWReadAdr uses TranslationVAdr (= PCSpillF) combinationally at
    // each level (hptw.sv:153/258-267), so a mid-walk VA change makes the next
    // level read the wrong page-table slot, captures PTE=0, short-circuits
    // L1_ADR->LEAF on ~ValidNonLeafPTE (hptw.sv:304-305), and installs a
    // GARBAGE I-TLB entry with PPN=0 (ITLBWriteF, hptw.sv:234). The next fetch
    // then HITS that bogus entry and wanders. The D-side never saw this because
    // it already latches a stable VA (hptw_vaddr_stable, above). Fix: latch the
    // fetch VA at I-walk start and feed the HPTW a STABLE PCSpillF for the whole
    // walk, exactly like the D-side. A real redirect simply re-fetches and
    // re-walks for the new PC; the in-flight walk finishes consistently for the
    // VA it started on and never produces a zero-PTE leaf.
    logic [63:0] iptw_vaddr_stable;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            iptw_vaddr_stable <= '0;
        // Latch on the cycle an I-side walk is about to begin: ITLB miss/AF
        // pending, no concurrent D-side walk request, and the walker is idle
        // (sel_hptw low). D-side requests take priority in the walker, so only
        // latch when this will actually be an I-walk.
        else if (ITLBMissOrUpdateAF && !DTLBMissOrUpdateDAM && !sel_hptw)
            iptw_vaddr_stable <= corrected_pc_if1;
    end
    // Feed the HPTW a stable fetch VA while it is walking (sel_hptw=1); when
    // idle, pass the live PC so the walk-start latch captures the correct VA
    // and so TLB-hit fetches see zero added latency.
    wire [63:0] hptw_pcspill = sel_hptw ? iptw_vaddr_stable : corrected_pc_if1;


    // Constructing AtomicM for Wally compatibility
    bit [1:0] AtomicM;
    bit is_lr_sc; // True if instruction is LR or SC

    // Helper: Check funct5 to distinguish LR/SC from standard AMOs
    // AMO_LR = 5'b00010, AMO_SC = 5'b00011
    assign is_lr_sc = (fun5_mem == 5'b00010) | (fun5_mem == 5'b00011);

    always_comb begin
        if (!is_atomic_mem) begin
            AtomicM = 2'b00; // Standard Load/Store
        end else if (is_lr_sc) begin
            AtomicM = 2'b01; // Load-Reserved / Store-Conditional
        end else begin
            AtomicM = 2'b10; // Standard Atomic (Swap, Add, etc.)
        end
    end

    wire [63 : 0] dcache_rdata_raw;     // Raw read data from D-cache
    wire [63 : 0] mem_rdata_mem_cache;  // Muxed read data (cache or uncached)

    // ============================================
    // LSU → HPTW Pipeline Cut (50 MHz timing closure)
    // ============================================
    // Critical path goes from `load_unit/ld_q.addr` through store-to-load
    // forwarding compare, lsu_controller stall logic, into HPTW's PTE/Walker
    // D-input cones, through DMMU/TLB CAM/RAM, atomic_unit_stall, pipeline
    // reg enables, and lands on `rob_entries[i].pc.CE` (wrong-path-flush enable).
    // The path is ~47 LUTs (38.2 ns at 50 MHz; 84% routing).
    //
    // Cut strategy: register the LSU outputs feeding HPTW's internal state
    // machine + PTE/Walker D-input cones so those cones see stable register
    // outputs. To keep the common case (sel_hptw=0, HPTW idle) zero-cycle-
    // latency, bypass the HPTW's rwmux/lsupadrmux passthrough externally —
    // DMMU/cache see the unregistered LSU outputs when sel_hptw=0. When
    // sel_hptw=1 (HPTW walking), DMMU uses HPTW's outputs as before. Net:
    //   • TLB-hit load/store: zero cycles added (DMMU + cache combinational).
    //   • TLB-miss walk: +1 cycle setup latency (small vs walk's many cycles).
    //   • Trap/redirect path: unchanged.
    //
    // SIGNALS REGISTERED: only MemRWM and the LSU-driven half of IEUAdrExtM.
    // These are the signals that travel through the deep st_fwd_hit/lsu_ctl
    // → HPTW combinational cone. Other HPTW inputs (DTLBMissOrUpdateDAM,
    // AtomicM, Funct3M, etc.) come from already-registered upstream sources
    // (DMMU TLB-miss flop, EXE/MEM pipeline register) so re-registering them
    // doesn't help timing and registering DTLBMissOrUpdateDAM would break
    // pipeline-stall propagation on the cycle the miss is detected.
    // ============================================
    bit core_mem_read_q, core_mem_write_q;
    bit [63:0] mem_addr_mem_virt_q;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            core_mem_read_q     <= 1'b0;
            core_mem_write_q    <= 1'b0;
            mem_addr_mem_virt_q <= 64'd0;
        end else begin
            core_mem_read_q     <= core_mem_read;
            core_mem_write_q    <= core_mem_write;
            mem_addr_mem_virt_q <= mem_addr_mem_virt;
        end
    end

    // Declared early (forward reference resolved). Driven below.
    logic hptw_bus_stall_input;

    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM({core_mem_read_q, core_mem_write_q}), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(ITLBMissOrUpdateAF), .ITLBWriteF(ITLBWriteF),
      .DTLBMissOrUpdateDAM(DTLBMissOrUpdateDAM), .DTLBWriteM(DTLBWriteM),
      .FlushW(mem_wb_reg_clr), .DCacheBusStallM(hptw_bus_stall_input), .SATP_REGW(SATP_REGW), .PCSpillF({2'b00, hptw_pcspill}),
      .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_ADUE(ENVCFG_ADUE), .PrivilegeModeW(current_priv_mode),
      .ReadDataM(mem_rdata_mem_cache), // ReadDataM is LLEN, but HPTW only needs XLEN
      .WriteDataM(atomic_unit_wdata_intermediate), .Funct3M(mem_op_mem), .LSUFunct3M(), .Funct7M(fun7_mem), .LSUFunct7M(),
      .IEUAdrExtM({2'b00, (sel_hptw ? hptw_vaddr_stable : mem_addr_mem_virt_q)}), .PTE(PTE), .IHWriteDataM(mem_wdata_mem), .PageType(PageType), .PreLSURWM(hptw_muxed_rw_raw), .LSUAtomicM(LSUAtomicM),
      .IHAdrM(hptw_muxed_addr_raw), .CMOpM('b0), .LSUCMOpM(), .HPTWStall(hptw_stall), .SelHPTW(sel_hptw),
      .HPTWFlushW(hptw_flush), .LSULoadAccessFaultM(LSULoadAccessFaultM), .LSUStoreAmoAccessFaultM(LSUStoreAmoAccessFaultM),
      .LoadAccessFaultM(), .StoreAmoAccessFaultM(), .HPTWInstrAccessFaultF(hptw_instr_access_fault),
      .LoadPageFaultM(), .StoreAmoPageFaultM(), .LSULoadPageFaultM(LSULoadPageFaultM), .LSUStoreAmoPageFaultM(LSUStoreAmoPageFaultM), .HPTWInstrPageFaultF(hptw_instr_page_fault)
`ifdef HPTWPROBE
      ,.WalkerStateProbe(hptw_walker_state), .PageTypeProbe(hptw_page_type),
       .DTLBWalkProbe(hptw_dtlb_walk), .HPTWRWProbe(hptw_rw_probe)
`endif
    );
`ifdef HPTWPROBE
    wire [3:0] hptw_walker_state;
    wire [1:0] hptw_page_type;
    wire       hptw_dtlb_walk;
    wire [1:0] hptw_rw_probe;
`endif

    // External bypass mux: keep DMMU + downstream consumers at zero-cycle
    // latency when HPTW is idle. HPTW's internal rwmux/lsupadrmux passthrough
    // now lags by 1 cycle (registered MemRWM/IEUAdrExtM inputs) — bypass it.
    wire [1:0]  hptw_muxed_rw   = sel_hptw ? hptw_muxed_rw_raw   : {core_mem_read, core_mem_write};
    wire [65:0] hptw_muxed_addr = sel_hptw ? hptw_muxed_addr_raw : {2'b00, mem_addr_mem_virt};

    // ILA companion: low 16 bits of the load/store virtual address (the wedge
    // is on `ld s0,8(sp)` at VA ...80008296 — low bits pin the offending access).
    wire [15:0] dbg_mem_va_lo = mem_addr_mem_virt[15:0];

    assign mem_to_reg_mem = hptw_muxed_rw[1];
    assign mem_write_mem = hptw_muxed_rw[0];
    // assign mem_rdata_mem_cache = mem_rdata_mem;
    // assign atomic_unit_wdata_intermediate = mem_wdata_mem_o;
    logic DTLBMissM;

    //////////////////////////////////////////////////////////////////
    //                          DMMU                                //
    //////////////////////////////////////////////////////////////////
    bit is_dcacheable;

    mmu #(.P(P), .TLB_ENTRIES(P.DTLB_ENTRIES), .IMMU(0))
    dmmu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
      .PrivilegeModeW(current_priv_mode), .DisableTranslation(sel_hptw), 
      .VAdr(hptw_muxed_addr), 
      .Size(fun3_mem[1 : 0]),
      .PTE(PTE), 
      .PageTypeWriteVal(PageType), 
      .TLBWrite(DTLBWriteM),
      .TLBFlush(TLBFlush),    // FIX restored: 1-cycle pulse
      .PhysicalAddress(mem_addr_mem), 
      .TLBMiss(DTLBMissM), 
      .Cacheable(is_dcacheable), .Idempotent(), .SelTIM(),
      .InstrAccessFaultF(), .LoadAccessFaultM(LSULoadAccessFaultM), .StoreAmoAccessFaultM(LSUStoreAmoAccessFaultM), 
      .InstrPageFaultF(), .LoadPageFaultM(LSULoadPageFaultM), .StoreAmoPageFaultM(LSUStoreAmoPageFaultM),
      .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
      .UpdateDA(DataUpdateDAM), .CMOpM('b0),
      .AtomicAccessM(|LSUAtomicM), .ExecuteAccessF(1'b0), .WriteAccessM(hptw_muxed_rw[0]), .ReadAccessM(hptw_muxed_rw[1]),
      .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW
      );

    assign DTLBMissOrUpdateDAM = DTLBMissM | (P.SVADU_SUPPORTED & DataUpdateDAM);





    // ============================================
    //           EXE-MEM Pipeline Register
    // ============================================
    
    exe_mem_reg_t exe_mem_bus_i, exe_mem_bus_o;

    assign exe_mem_bus_i = {
    // data signals 
    pc_plus_4_exe,  
    pc_jump_exe,     
    rs2_exe,
    rd_exe, 
    fun3_exe,
    amo_op_exe, // Added
    rdata2_frw_exe,
    imm_exe,
    result_exe,
    rdata1_frw_exe, // send the forwarded rs1 data
    csr_addr_exe,
    current_pc_exe,
    rob_id_exe,
    // control signals
    reg_write_exe,
    mem_write_exe,
    mem_to_reg_exe, 
    branch_exe,
    jump_exe,
    lui_exe,
    zero_exe,
    csr_inst_exe,
    csr_en_exe,
    trap_mret_exe,
    trap_sret_exe,
    is_atomic_exe,
    ecall_exe,
    illegal_inst_exe,
    inst_valid_exe,
    ebreak_inst_exe,
    is_montgomery_exe,
    inst_exe,
    fun7_exe,
    instr_pf_exe,
    instr_af_exe,
    is_sfencevma_exe,
    is_fencei_exe
    `ifdef tracer
        ,rs1_exe
    `endif
    };

    n_bit_reg_wclr #(
        .n($bits(exe_mem_reg_t))
    ) exe_mem_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear((exe_mem_reg_clr & mem_wb_reg_en) | trap | trap_ret | ((is_div_exe | is_mul_exe) & exe_mem_reg_en)),
        .wen(exe_mem_reg_en),
        .data_i(exe_mem_bus_i),
        .data_o(exe_mem_bus_o)
    );


    // Track flushes that couldn't clear exe_mem due to stall.
    // When flush_rst fires but exe_mem_reg doesn't clear (because mem_wb_reg_en=0
    // from lsu_stall/atomic_unit_stall), the wrong-path instruction survives in
    // the exe_mem register. This flag suppresses its mem_read/mem_write so it
    // doesn't enter the LSU queues as an orphan.
    logic flush_stale_mem;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            flush_stale_mem <= 1'b0;
        else if (trap | trap_ret)
            flush_stale_mem <= 1'b0;  // trap/trap_ret always clears exe_mem unconditionally
        else if (flush_rst && !mem_wb_reg_en)
            flush_stale_mem <= 1'b1;  // flush fired but exe_mem clear was suppressed
        else if (mem_wb_reg_en)
            flush_stale_mem <= 1'b0;  // pipeline advanced, stale instruction flushed
    end

    logic instr_pf_mem;
    logic instr_af_mem;
    assign instr_pf_mem         = exe_mem_bus_o.final_instr_pf;
    assign instr_af_mem         = exe_mem_bus_o.final_instr_af;

    // data signals 
    assign pc_plus_4_mem   = exe_mem_bus_o.pc_plus_4;  // 64
    assign pc_jump_mem     = exe_mem_bus_o.pc_jump;
    assign rs2_mem         = exe_mem_bus_o.rs2;
    assign fun3_mem        = exe_mem_bus_o.fun3;
    assign amo_op_mem      = exe_mem_bus_o.amo_op; // Added
    assign rdata2_frw_mem  = exe_mem_bus_o.rdata2_frw;
    assign imm_mem         = exe_mem_bus_o.imm;
    assign alu_result_mem  = exe_mem_bus_o.crypto_alu_result;
    assign reg_rdata1_mem  = exe_mem_bus_o.reg_rdata1;
    assign csr_addr_mem    = exe_mem_bus_o.csr_addr;
    assign current_pc_mem_ = exe_mem_bus_o.current_pc;
    assign fun7_mem             = exe_mem_bus_o.fun7;

    // control signals
    assign reg_write_mem_      = exe_mem_bus_o.reg_write;
    assign mem_write_req_mem   = exe_mem_bus_o.mem_write;
    assign mem_to_reg_req_mem  = exe_mem_bus_o.mem_to_reg;
    assign mem_to_reg_pipl_mem = exe_mem_bus_o.mem_to_reg;  // pipelined version for forwarding unit
    assign branch_mem          = exe_mem_bus_o.branch;
    assign jump_mem            = exe_mem_bus_o.jump;
    assign lui_mem             = exe_mem_bus_o.lui; 
    assign zero_mem            = exe_mem_bus_o.zero;
    assign csr_inst_mem        = exe_mem_bus_o.csr_inst;
    assign csr_en_mem          = exe_mem_bus_o.csr_en;
    assign trap_mret_mem        = exe_mem_bus_o.trap_mret;
    assign trap_sret_mem        = exe_mem_bus_o.trap_sret;
    assign is_atomic_mem       = exe_mem_bus_o.is_atomic;
    assign ecall_mem           = exe_mem_bus_o.ecall;
    assign illegal_inst_mem    = (exe_mem_bus_o.illegal_inst | csr_illegal_access) & inst_valid_mem;
    assign ebreak_inst_mem     = exe_mem_bus_o.ebreak_inst;
    assign is_montgomery_mem   = exe_mem_bus_o.is_montgomery;
    assign rob_id_mem          = exe_mem_bus_o.rob_id;
    assign sfencevmaM          = exe_mem_bus_o.is_sfencevma & inst_valid_mem;
    assign fenceiM             = exe_mem_bus_o.is_fencei    & inst_valid_mem;
    // assign inst_mem            = exe_mem_bus_o.inst;
    `ifdef tracer 
    assign rs1_mem             = exe_mem_bus_o.rs1;
    `endif

    // ============================================
    //                Memory Stage 
    // ============================================
    
    // generating memory access signals (write/read) 
    // logic added to handle core case in the forwarding 

    // now 64 bits wide!
    logic [63:0] mem_wdata_frw_mem_tmp;
    logic [63:0] mem_wdata_frw_mem_tmp_ff;

    logic        mem_wb_reg_en_ff;
    logic        mem_wb_reg_en_drop;
    logic        mem_wb_reg_en_rise;
    always_ff @(posedge clk, negedge reset_n) begin 
        if(~reset_n) mem_wb_reg_en_ff <= 'b0;
        else         mem_wb_reg_en_ff <= mem_wb_reg_en;
    end

    assign mem_wb_reg_en_drop =  mem_wb_reg_en_ff & ~mem_wb_reg_en;
    assign mem_wb_reg_en_rise = ~mem_wb_reg_en_ff &  mem_wb_reg_en;

    always_ff @(posedge clk, negedge reset_n) begin 
        if (~reset_n) begin 
            mem_wdata_frw_mem_tmp_ff <= 'b0;        
        end else if(mem_wb_reg_en_drop) begin 
            mem_wdata_frw_mem_tmp_ff <= mem_wdata_frw_mem_tmp;
        end
    end
`ifdef STDATFWFIX
    // ====================================================================
    // STDATFWFIX (2026-06-16) — silicon-physical store-data high-word drop.
    //
    // PINNED SILICON BUG: a `*w` (e.g. addiw) sign-extended ALU result that is
    // EXE->ID forwarded into a BACK-TO-BACK store loses its high 32 bits — the
    // store lands 0x0000_0000_82853af7 instead of 0xffff_ffff_82853af7. With a
    // 4-nop GAP, or with a full `li` (no *w producer), the store is correct.
    //
    // ROOT CAUSE is silicon-physical, NOT an RTL logic hole: Verilator's X3
    // directed repro (stdatfw_x3.S) passes 70/70-clean — the forward mux below
    // already carries the full 64-bit sign-extended value, and alu.sv:47 emits
    // {{32{result_w[31]}}, result_w}. The high word [63:32] is the 32-fanout
    // sign-extension replication of result_w[31]; on the back-to-back forward it
    // travels the long EXE-result -> forward_rd2_id mux -> exe_mem reg ->
    // rdata2_frw_mem -> mem_data_in_mux -> store-aligner combinational chain and
    // does not settle within the cycle on silicon (the low word, which is a
    // direct ALU output, does). A GAP gives the high word an extra cycle to
    // settle (correct); back-to-back does not.
    //
    // FIX: insert a dedicated, placement-stable, dont_touch'd identity buffer on the
    // FULL 64-bit forwarded store data before it feeds the store path. The
    // buffer (a) keeps all 64 bits as one tightly-placed net so [63:32] route
    // together with [31:0] instead of fanning out along the slow sign-extension
    // chain, and (b) dont_touch prevents the synthesizer from re-absorbing the
    // buffer back into that chain. It is a pure identity pass-through, so it is
    // value-EXACT for EVERY operand class (sign-extended *w results AND genuine
    // 64-bit values such as full `li`/forwarded `ld`) and is FUNCTIONALLY INERT
    // in zero-delay simulation (mem_wdata_frw_mem == the unfixed expression every
    // cycle). Only the silicon PLACEMENT/routing of the high bits is stabilized.
    (* keep = "true", dont_touch = "true" *) logic [63:0] mem_wdata_src;
    assign mem_wdata_src = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff
                                              : mem_wdata_frw_mem_tmp;
    (* keep = "true", dont_touch = "true" *) logic [63:0] mem_wdata_stable_buf;
    assign mem_wdata_stable_buf = mem_wdata_src;       // identity; dont_touch holds it
    assign mem_wdata_frw_mem    = mem_wdata_stable_buf;
`else
    assign mem_wdata_frw_mem = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff : mem_wdata_frw_mem_tmp;
`endif

    // forwarding for mem_write_data
    mux2x1 #(64) mem_data_in_mux (
        .sel(forward_rd2_mem),
        .in0(rdata2_frw_mem),
        .in1(reg_wdata_wb),
        .out_(mem_wdata_frw_mem_tmp)
    );

       
    // assign mem_op_mem = fun3_mem;
    logic [63:0] mem_addr;              // now 64 bits wide!
    assign mem_addr = is_atomic_mem ? reg_rdata1_mem : alu_result_mem;
    

    // ============================================
    //              ATOMIC ACCESS LOGIC
    // ============================================

    assign fun5_mem = csr_addr_mem[11:7]; // csr addr is fun12

    // atomic_access_controller aac_inst (
    //     .clk(clk),
    //     .rst(~reset_n),
    //     .is_atomic_mem(is_atomic_mem),
    //     .core_halted(core_halted),
    //     .amo_funct5_mem(fun5_mem),
    //     .amo_funct3_mem(fun3_mem),
    //     .rs2_val_mem(mem_wdata_frw_mem),
    //     .mem_read_req(mem_to_reg_req_mem),
    //     .mem_write_req(mem_write_req_mem),
    //     .mem_addr_req(mem_addr), 
    //     .mem_wdata_req(mem_wdata_frw_mem),
    //     .mem_op_mem(mem_op_mem),
        
    //     .mem_read(mem_to_reg_mem),
    //     .mem_write(mem_write_mem),
    //     .mem_addr(mem_addr_mem),
    //     .mem_wdata(mem_wdata_mem),
    //     .mem_rdata(mem_rdata_mem),
    //     .mem_ack(mem_ack_mem),
    //     .mem_err(mem_err_mem),

    //     .stall_mem(atomic_unit_stall),
    //     .result_rd(atomic_unit_wdata_mem),
    //     .valid_rd(atomic_unit_valid_rd_mem),
    //     .load_addr_malign(load_addr_malign_mem),
    //     .load_access_fault(load_access_fault_mem),
    //     .store_amo_addr_malign(store_amo_addr_malign_mem),
    //     .store_amo_access_fault(store_amo_access_fault_mem)
    // );

    logic lsu_rob_complete_mem;
    logic [$clog2(ROB_DEPTH)-1:0] lsu_rob_id_mem;
    logic [$clog2(ROB_DEPTH)-1:0] lsu_st_rob_id_mem;
    logic [$clog2(ROB_DEPTH)-1:0] st_comm_rob_id_o;
    logic [63:0] lsu_rob_data_mem;
    logic        lsu_rob_stall;
    logic        lsu_st_comp_valid;
    logic [7:0] st_bsel;
    bit dummy_ack;

    // Forward declarations for uncached AXI FSM signals (defined later in file)
    // uc_ack_q mark_debug'd for the ILA_UNCSTORE ILA (single-cycle UC-complete
    // pulse). TEMPORARY — see TEMPORARY_FPGA_CHANGES.md.
`ifdef ILA_UNCSTORE
    logic uc_ack_q;
`else
    logic        uc_ack_q;
`endif
    logic        uncached_stall;

`ifdef SFENCE_DRAIN_FIX
    // SFENCE_DRAIN_FIX (2026-06-17): LSU store-queue-drained indication. High when
    // both the completed_q and committed_q in store_unit are empty (all committed
    // stores have reached the L2 / are globally visible).
    wire         lsu_store_drained;
`endif

    lsu lsu_inst (
        .clk(clk),
        .reset_n(reset_n),

        .mem_addr_mem_i(mem_addr), 
        .mem_wdata_mem_i(mem_wdata_frw_mem),
        .mem_fun3_mem_i(fun3_mem),
        .mem_rd_mem_i(rd_mem),
        // FIX (2026-06-15): also suppress the LSU op on a PAGE fault, not just an
        // access fault. Previously a page-faulting store still posted to the store
        // queue (wrote memory!) and a page-faulting load still issued — and because
        // the store wasn't held at MEM, its exception was reported one instruction
        // late (wrong mepc/mtval). Gating on LSULoad/StoreAmoPageFaultM mirrors the
        // access-fault gating so a faulting access neither performs the memory op
        // nor advances the pipeline before the trap. Verified by exc_fault_matrix.S.
        .mem_read_i(mem_to_reg_req_mem   & ~load_addr_malign_mem & ~store_amo_addr_malign_mem & ~load_access_fault_mem & ~LSULoadPageFaultM & ~flush_stale_mem),
        .mem_write_i(mem_write_req_mem & ~store_amo_addr_malign_mem & ~store_amo_access_fault_mem & ~LSUStoreAmoPageFaultM & ~flush_stale_mem),
        .mem_rob_id_mem_i(rob_id_mem),

        // AMO support
        .is_amo_mem_i(is_atomic_mem),
        .amo_op_mem_i(amo_op_mem),
        .rs2_data_mem_i(mem_wdata_frw_mem),

        // interface to memory system 
        .mem_addr_mem_o     (mem_addr_mem_virt),
        .mem_wdata_mem_o    (atomic_unit_wdata_intermediate),
        .mem_fun3_mem_o     (mem_op_mem),
        .mem_read_mem_o     (core_mem_read),
        .mem_write_mem_o    (core_mem_write),
        .mem_wsel_mem_o     (mem_wsel_mem),
        .mem_rdata_mem_i    (mem_rdata_mem_cache),
        .mem_ack_mem_i      ((dummy_ack | uc_ack_q) & ~sel_hptw),     //was changed from .mem_ack_mem_i(mem_ack_mem & ~sel_hptw),
        .mem_err_mem_i      (mem_err_mem),
        .mem_hold_i         (DTLBMissM | sel_hptw | uncached_stall),  // Block LSU transaction start during DTLB miss/HPTW walk/uncached txn

        .lsu_rob_complete_o (lsu_rob_complete_mem),
        .lsu_comm_rob_id_o  (st_comm_rob_id_o),
        .lsu_rob_id_o       (lsu_rob_id_mem),
        .lsu_st_rob_id_o    (lsu_st_rob_id_mem),
        .lsu_rob_data_o     (lsu_rob_data_mem),

        // AMO ROB interface
        .lsu_amo_set_store_o(lsu_amo_set_store),
        .lsu_amo_rob_id_o   (lsu_amo_rob_id),

        // exceptions signals can be added here TODO:
        .rob_commit_valid_i(commit_store),
        .rob_commit_rob_id_i(commit_rob_id),

        .rob_flush_i(flush_rst | trap),
        .rob_flush_rob_id_i(rob_id_mem),
        .rob_head_i(rob_head),
        .rob_n_i(rob_n),
        .rob_head_is_store_i(rob_head_is_store),
        .lsu_st_direct_valid_o(lsu_st_direct_valid),
        .trap_i(trap),
        .lsu_stall_o(lsu_stall), // to be sent to the pipeline controller 

        // hazard detection interface 
        .rd_mem_i(exe_mem_bus_o.rd),
        .rs1_id_i(rs1_id),
        .rs2_id_i(rs2_id),
        .load_hazard_o(load_hazard),
        .lsu_rob_stall_o(lsu_rob_stall),
        .lsu_st_comp_valid_o(lsu_st_comp_valid)
`ifdef SFENCE_DRAIN_FIX
        , .store_drained_o(lsu_store_drained)
`endif
    );
    // Load address misalignment: fires when a load EA is not naturally aligned.
    logic ld_misalign_raw;
    always_comb begin
        case (fun3_mem[1:0])
            2'b01: ld_misalign_raw = mem_addr[0];        // LH/LHU: 2-byte align
            2'b10: ld_misalign_raw = |mem_addr[1:0];     // LW/LWU: 4-byte align
            2'b11: ld_misalign_raw = |mem_addr[2:0];     // LD:      8-byte align
            default: ld_misalign_raw = 1'b0;              // LB/LBU:  always aligned
        endcase
    end
    // Store/AMO address misalignment: same rules, covers stores and AMOs.
    logic st_misalign_raw;
    always_comb begin
        case (fun3_mem[1:0])
            2'b01: st_misalign_raw = mem_addr[0];        // SH: 2-byte align
            2'b10: st_misalign_raw = |mem_addr[1:0];     // SW: 4-byte align
            2'b11: st_misalign_raw = |mem_addr[2:0];     // SD: 8-byte align
            default: st_misalign_raw = 1'b0;              // SB: always aligned
        endcase
    end

    // PMA check at MEM stage using the pipeline-register address (mem_addr).
    // This fires combinationally before the LSU queue is written, so it correctly
    // gates mem_read_i / mem_write_i and raises the exception in-stage.
    logic pma_load_fault_mem, pma_store_amo_fault_mem;
    logic mem_stage_cacheable;
    // hw_014 (2026-06-06): pmachecker keeps the original VA-based check (works in bare
    // mode where VA==PA). For sv39 mode, this checker is suppressed (gated below) and
    // we rely solely on the D-MMU's internal pmachecker via LSU*AccessFaultM.
    pmachecker #(P) mem_stage_pma(
        .PhysicalAddress(mem_addr[P.PA_BITS-1:0]),
        .Size(fun3_mem[1:0]),
        .CMOpM('b0),
        .AtomicAccessM(is_atomic_mem),
        .ExecuteAccessF(1'b0),
        .WriteAccessM(mem_write_req_mem | is_atomic_mem),
        .ReadAccessM(mem_to_reg_req_mem & ~is_atomic_mem),
        .PBMemoryType(2'b00),
        .Cacheable(mem_stage_cacheable),
        .Idempotent(),
        .SelTIM(),
        .PMAInstrAccessFaultF(),
        .PMALoadAccessFaultM(pma_load_fault_mem),
        .PMAStoreAmoAccessFaultM(pma_store_amo_fault_mem)
    );

    // Zicclsm: when ZICCLSM_SUPPORTED and address is cacheable, misaligned
    // loads/stores are handled in hardware — suppress the fault.
    // Misaligned atomics still fault (they become access faults per spec).
    logic zicclsm_suppress;
    assign zicclsm_suppress = P.ZICCLSM_SUPPORTED & mem_stage_cacheable;

    assign load_addr_malign_mem = mem_to_reg_req_mem & ~is_atomic_mem & ld_misalign_raw
                                  & ~zicclsm_suppress;
    assign store_amo_addr_malign_mem = (mem_write_req_mem | is_atomic_mem) & st_misalign_raw
                                       & ~(zicclsm_suppress & ~is_atomic_mem);
    // hw_014 v7 (2026-06-07): use mem_stage_pma in BARE mode only, LSU*AccessFaultM in
    // SV39 mode only. Never OR them — the D-MMU's internal pmachecker fires spurious
    // faults on legit MMIO/DRAM stores in bare mode (verified Phase 12 WFI loop on
    // store to UART IER 0x20000004 and DRAM 0x80046e48).
    wire mmu_active_w = (|SATP_REGW[63:60]);
    assign load_access_fault_mem      = mmu_active_w ? LSULoadAccessFaultM      : pma_load_fault_mem;
    assign store_amo_access_fault_mem = mmu_active_w ? LSUStoreAmoAccessFaultM : pma_store_amo_fault_mem;
    // assign atomic_unit_stall = 1'b0;


    assign mem_write_mem_o = mem_write_mem; // connect with lsu
    assign mem_addr_mem_o  = mem_addr_mem;   // connect with lsu
    // assign mem_wdata_mem_o = mem_wdata_mem;  // connect with lsu
    assign mem_op_mem_o    = mem_op_mem;     // connect with lsu


    // ========================================================================
    // 1. D-CACHE MODE LOGIC
    // ========================================================================
    logic paging_enabled;
    // P.XLEN is available from import cvw::*;
    assign paging_enabled = (P.XLEN == 32) ? SATP_REGW[31] : (|SATP_REGW[63:60]);

    // Effective Privilege for Data (Handling MPRV)
    logic [1:0] effective_priv;
    assign effective_priv = (current_priv_mode == 2'b11 && STATUS_MPRV) ? STATUS_MPP : current_priv_mode;

    // Determine VIPT usage
    logic dcache_use_vipt;
    // If paging enabled and not in Machine mode (or effective Machine mode), use VIPT
    assign dcache_use_vipt = paging_enabled && (effective_priv < 2'b11);

    // FORCE PIPT if HPTW is active (sel_hptw == 1)
    logic dcache_mode_pipt; // This signal corresponds to your HPTWSel logic
    assign dcache_mode_pipt = sel_hptw ? 1'b1 : ~dcache_use_vipt;

    // // Gating Logic:
    // // If HPTW is active, use HPTW's read signal (hptw_muxed_rw[1]).
    // // If HPTW is inactive, use Core's read (core_mem_read), but GATE it if DTLB miss.
    // logic dcache_req;
    // assign dcache_req = (sel_hptw) ? hptw_muxed_rw[1] : (core_mem_read & ~DTLBMissM);

    // // Stall logic: Requesting but no ACK yet
    // logic dcache_stall_signal;
    // assign dcache_stall_signal = dcache_req & ~dcache_ack_o;


    bit dcache_stall;
    bit [7 : 0] dcache_wstb;
    wire dcache_cpu_accept_o;
    bit wait_for_dcache_ready;
    bit [63:0] aligned_wdata;


    always_comb 
        begin
            dcache_wstb = 8'h00;
            if(mem_write_mem && ~DTLBMissM && ~sel_hptw && is_dcacheable)
                begin
                   dcache_wstb = mem_wsel_mem;
                    // case(fun3_mem)
                    //     3'b000: dcache_wstb = 8'h01 << hptw_muxed_addr[2 : 0];      //Store byte
                    //     3'b001: dcache_wstb = 8'h03 << hptw_muxed_addr[2 : 0];      //Store half word
                    //     3'b010: dcache_wstb = 8'h0F << hptw_muxed_addr[2 : 0];      //Store word
                    //     3'b011: dcache_wstb = 8'hFF;                                //Store double word
                    //     default: dcache_wstb = 8'h00;
                    // endcase
                end 
        end


    // ---------------------------------------------------------
    // 1. Request Gating Logic (The Fix)
    // ---------------------------------------------------------
    logic dcache_rd_gated;
    logic [7:0] dcache_wr_gated;

    always_comb begin
        if (sel_hptw) begin
            // HPTW is in control: Pass HPTW signals directly
            dcache_rd_gated = hptw_muxed_rw[1];
            
            // HPTW write strobe (expand single bit to byte enables if needed, 
            // usually HPTW writes 64-bit PTEs so all enables high or based on size)
            // Assuming HPTW writes are full-width or handled internally:
            dcache_wr_gated = hptw_muxed_rw[0] ? 8'hFF : 8'h00; 
        end else begin
            // Core is in control:
            // CRITICAL: Gate the signal if there is a TLB Miss. 
            // The cache must NOT see this request.
            dcache_rd_gated = core_mem_read & ~DTLBMissM & is_dcacheable;
            dcache_wr_gated = (DTLBMissM | ~is_dcacheable) ? 8'h00 : dcache_wstb; 
        end
    end

    always_comb begin
        // if(mem_write_mem)
        //     begin
        //         aligned_wdata = mem_wdata_mem << (hptw_muxed_addr[2:0] * 8);
        //     end
        // else
            aligned_wdata = mem_wdata_mem;
    end


    logic [63:0] dcache_addr_muxed;

    // If HPTW is active, use the HPTW address (which is Physical).
    // If Core is active, use the DMMU Output (mem_addr_mem), which is Physical.
    // NOTE: hptw_muxed_addr is the VA when sel_hptw=0. We must NOT use it then.
    assign dcache_addr_muxed = sel_hptw ? hptw_muxed_addr[63:0] : mem_addr_mem;

    // --------------------------------------------------------
    // D-CACHE: l2_cache instantiation (cache core only, outport moved here)
    // --------------------------------------------------------
    // Cache core outport wires (256-bit wide, connects to l2_cache_outport)
    wire          cache_mem_out_wr;
    wire          cache_mem_out_rd;
    wire [ 31:0]  cache_mem_out_addr;
    wire [255:0]  cache_mem_out_write_data;
    wire          cache_mem_out_accept;
    wire          cache_mem_out_ack;
    wire          cache_mem_out_error;
    wire [255:0]  cache_mem_out_read_data;

    // Internal AXI signals from l2_cache_outport (cache line bursts)
    wire          cache_axi_awvalid, cache_axi_awready;
    wire [31:0]   cache_axi_awaddr;
    wire [3:0]    cache_axi_awid;
    wire [7:0]    cache_axi_awlen;
    wire [1:0]    cache_axi_awburst;
    wire          cache_axi_wvalid, cache_axi_wready;
    wire [63:0]   cache_axi_wdata;
    wire [7:0]    cache_axi_wstrb;
    wire          cache_axi_wlast;
    wire          cache_axi_bvalid, cache_axi_bready;
    wire [1:0]    cache_axi_bresp;
    wire [3:0]    cache_axi_bid;
    wire          cache_axi_arvalid, cache_axi_arready;
    wire [31:0]   cache_axi_araddr;
    wire [3:0]    cache_axi_arid;
    wire [7:0]    cache_axi_arlen;
    wire [1:0]    cache_axi_arburst;
    wire          cache_axi_rvalid, cache_axi_rready;
    wire [63:0]   cache_axi_rdata;
    wire [1:0]    cache_axi_rresp;
    wire [3:0]    cache_axi_rid;
    wire          cache_axi_rlast;

    l2_cache #(
        .AXI_ID(0)
    )
    dcache_inst (
        .clk_i(clk),
        .rst_i(~reset_n),
`ifdef DBG_AXI_MEM
        // Coherency for debug image load: flush the D-cache on debug RESUME so
        // any debug-written data is consistent and no stale line survives. See
        // bug #3 plan (l2_cache: flush_w = !dbg_mode_i & dbg_mode_q).
        .dbg_mode_i(core_halted),
`else
        .dbg_mode_i(1'b0),
`endif

        // CPU <-> cache core
        .SelHPTW(dcache_mode_pipt),
        .inport_addr_i(dcache_addr_muxed[31:0]),
        .inport_data_wr_i(aligned_wdata),
        .inport_rd_i(dcache_rd_gated),
        .inport_wr_i(dcache_wr_gated),
        .inport_data_rd_o(dcache_rdata_raw),
        .inport_accept_o(dcache_cpu_accept_o),
        .inport_ack_o(dcache_ack_o),
        .inport_error_o(),

        // Cache core outport (256-bit, goes to l2_cache_outport)
        .mem_out_wr_o(cache_mem_out_wr),
        .mem_out_rd_o(cache_mem_out_rd),
        .mem_out_addr_o(cache_mem_out_addr),
        .mem_out_write_data_o(cache_mem_out_write_data),
        .mem_out_accept_i(cache_mem_out_accept),
        .mem_out_ack_i(cache_mem_out_ack),
        .mem_out_error_i(cache_mem_out_error),
        .mem_out_read_data_i(cache_mem_out_read_data)
`ifdef STWCAP
        ,.dbg_dw_we_o(dbg_dw_we)
        ,.dbg_dw_strb_o(dbg_dw_strb)
        ,.dbg_dw_addr_o(dbg_dw_addr)
        ,.dbg_dw_state_o(dbg_dw_state)
        ,.dbg_dw_lane_o(dbg_dw_lane)
        ,.dbg_dw_data_o(dbg_dw_data)
`endif
    );

    // --------------------------------------------------------
    // l2_cache_outport: Converts 256-bit cache line ops to 64-bit AXI bursts
    // (Moved here from inside l2_cache wrapper)
    // --------------------------------------------------------
    l2_cache_outport #(
        .AXI_ID(0)
    )
    dcache_outport_inst (
        .clk_i(clk),
        .rst_i(~reset_n),

        // Cache core <-> outport
        .inport_wr_i(cache_mem_out_wr),
        .inport_rd_i(cache_mem_out_rd),
        .inport_addr_i(cache_mem_out_addr),
        .inport_write_data_i(cache_mem_out_write_data),
        .inport_accept_o(cache_mem_out_accept),
        .inport_ack_o(cache_mem_out_ack),
        .inport_error_o(cache_mem_out_error),
        .inport_read_data_o(cache_mem_out_read_data),

        // AXI master out (cache line bursts)
        .outport_awvalid_o(cache_axi_awvalid),
        .outport_awaddr_o(cache_axi_awaddr),
        .outport_awid_o(cache_axi_awid),
        .outport_awlen_o(cache_axi_awlen),
        .outport_awburst_o(cache_axi_awburst),
        .outport_wvalid_o(cache_axi_wvalid),
        .outport_wdata_o(cache_axi_wdata),
        .outport_wstrb_o(cache_axi_wstrb),
        .outport_wlast_o(cache_axi_wlast),
        .outport_bready_o(cache_axi_bready),
        .outport_arvalid_o(cache_axi_arvalid),
        .outport_araddr_o(cache_axi_araddr),
        .outport_arid_o(cache_axi_arid),
        .outport_arlen_o(cache_axi_arlen),
        .outport_arburst_o(cache_axi_arburst),
        .outport_rready_o(cache_axi_rready),

        .outport_awready_i(cache_axi_awready),
        .outport_wready_i(cache_axi_wready),
        .outport_bvalid_i(cache_axi_bvalid),
        .outport_bresp_i(cache_axi_bresp),
        .outport_bid_i(cache_axi_bid),
        .outport_arready_i(cache_axi_arready),
        .outport_rvalid_i(cache_axi_rvalid),
        .outport_rdata_i(cache_axi_rdata),
        .outport_rresp_i(cache_axi_rresp),
        .outport_rid_i(cache_axi_rid),
        .outport_rlast_i(cache_axi_rlast)
`ifdef RFLPROBE
        ,.dbg_rf_araddr_o(dbg_rf_araddr)
        ,.dbg_rf_arvalid_o(dbg_rf_arvalid)
        ,.dbg_rf_arready_o(dbg_rf_arready)
        ,.dbg_rf_rvalid_o(dbg_rf_rvalid)
        ,.dbg_rf_rready_o(dbg_rf_rready)
        ,.dbg_rf_rlast_o(dbg_rf_rlast)
        ,.dbg_rf_rresp_o(dbg_rf_rresp)
        ,.dbg_rf_read_active_o(dbg_rf_read_active)
        ,.dbg_rf_read_beat_o(dbg_rf_read_beat)
        ,.dbg_rf_read_done_o(dbg_rf_read_done)
        ,.dbg_rf_read_error_o(dbg_rf_read_error)
        ,.dbg_rf_read_block_o(dbg_rf_read_block)
        ,.dbg_rf_req_valid_o(dbg_rf_req_valid)
        ,.dbg_rf_req_rd_o(dbg_rf_req_rd)
        ,.dbg_rf_req_accept_o(dbg_rf_req_accept)
        ,.dbg_rf_wr_active_o(dbg_rf_wr_active)
        ,.dbg_rf_wr_pending_o(dbg_rf_wr_pending)
        ,.dbg_rf_wdog_o(dbg_rf_wdog)
        ,.dbg_rf_retry_o(dbg_rf_retry)
        ,.dbg_rf_retry_cnt_o(dbg_rf_retry_cnt)
        ,.dbg_rf_giveup_o(dbg_rf_giveup)
`endif
    );

    // --------------------------------------------------------
    // Connect cache AXI directly to dcache_axi output ports
    // --------------------------------------------------------
    assign dcache_axi_awvalid_o  = cache_axi_awvalid;
    assign cache_axi_awready     = dcache_axi_awready_i;
    assign dcache_axi_awaddr_o   = cache_axi_awaddr;
    assign dcache_axi_awid_o     = cache_axi_awid;
    assign dcache_axi_awlen_o    = cache_axi_awlen;
    assign dcache_axi_awburst_o  = cache_axi_awburst;
    assign dcache_axi_wvalid_o   = cache_axi_wvalid;
    assign cache_axi_wready      = dcache_axi_wready_i;
    assign dcache_axi_wdata_o    = cache_axi_wdata;
    assign dcache_axi_wstrb_o    = cache_axi_wstrb;
    assign dcache_axi_wlast_o    = cache_axi_wlast;
    assign cache_axi_bvalid      = dcache_axi_bvalid_i;
    assign dcache_axi_bready_o   = cache_axi_bready;
    assign cache_axi_bresp       = dcache_axi_bresp_i;
    assign cache_axi_bid         = dcache_axi_bid_i;
    assign dcache_axi_arvalid_o  = cache_axi_arvalid;
    assign cache_axi_arready     = dcache_axi_arready_i;
    assign dcache_axi_araddr_o   = cache_axi_araddr;
    assign dcache_axi_arid_o     = cache_axi_arid;
    assign dcache_axi_arlen_o    = cache_axi_arlen;
    assign dcache_axi_arburst_o  = cache_axi_arburst;
    assign cache_axi_rvalid      = dcache_axi_rvalid_i;
    assign dcache_axi_rready_o   = cache_axi_rready;
    assign cache_axi_rdata       = dcache_axi_rdata_i;
    assign cache_axi_rresp       = dcache_axi_rresp_i;
    assign cache_axi_rid         = dcache_axi_rid_i;
    assign cache_axi_rlast       = dcache_axi_rlast_i;

    // ================================================================
    // UNCACHED AXI MASTER - For peripheral (non-cacheable) accesses
    // Single-beat AXI transactions bypassing the D-cache entirely
    // Directly connected to uncached_axi_* output ports -> sb master
    // port of AXI interconnect -> io slave -> AXI2WB bridge -> WB
    // ================================================================

    // Determine if current request is uncached (and not HPTW)
    logic uncached_req_active;
    // UCDBG: mark_debug the uncached-store FSM regs for the silicon-only
    // UNCACHED-STORE-WEDGE ILA (ILA_UNCSTORE). Reveals whether the FSM ever
    // leaves UC_IDLE and which handshake wait-state it wedges in. Gated so
    // production stays clean. TEMPORARY — see TEMPORARY_FPGA_CHANGES.md.
`ifdef ILA_UNCSTORE
 `define UCDBG 
`else
 `define UCDBG
`endif
    `UCDBG logic uncached_rd_req;
    `UCDBG logic uncached_wr_req;
    `UCDBG logic uc_done_q;  // Stays set after transaction completes until instruction drains
    assign uncached_rd_req = ~sel_hptw & core_mem_read  & ~DTLBMissM & ~is_dcacheable & ~uc_done_q;
    assign uncached_wr_req = ~sel_hptw & mem_write_mem  & ~DTLBMissM & ~is_dcacheable & ~uc_done_q;
    assign uncached_req_active = uncached_rd_req | uncached_wr_req;

    // Uncached AXI FSM states
    typedef enum logic [2:0] {
        UC_IDLE,
        UC_AR_WAIT,     // Waiting for AR handshake
        UC_R_WAIT,      // Waiting for R data
        UC_AW_WAIT,     // Waiting for AW handshake
        UC_W_WAIT,      // Waiting for W handshake
        UC_B_WAIT       // Waiting for B response
    } uc_state_t;

    `UCDBG uc_state_t uc_state_q;
    uc_state_t uc_state_d;
    logic [63:0] uc_rdata_q;
    // uc_ack_q declared earlier (forward declaration before LSU instance)
    logic        uc_error_q;

    // Registered request info (latched when starting transaction)
    logic [31:0] uc_addr_q;
    logic [63:0] uc_wdata_q;
    logic [7:0]  uc_wstrb_q;
    logic        uc_is_write_q;

    // Uncached AXI output registers
    `UCDBG logic uc_awvalid_q;
    `UCDBG logic uc_wvalid_q;
    `UCDBG logic uc_arvalid_q;

    // uc_done_q: prevents the same MEM-stage instruction from re-firing UC
    // after its transaction completes. Latches the rob_id of the firing
    // instruction so back-to-back uncached MMIO ops with no idle bubble in
    // MEM (e.g. a load immediately followed by another load) still allow
    // the next instruction to fire — the old `~uc_raw_rd_req & ~uc_raw_wr_req`
    // clear required core_mem_read/mem_write_mem to drop, which doesn't
    // happen when the LSU has the next load in queue ready right after ack.
    logic uc_raw_rd_req, uc_raw_wr_req;
    assign uc_raw_rd_req = ~sel_hptw & core_mem_read & ~DTLBMissM & ~is_dcacheable;
    assign uc_raw_wr_req = ~sel_hptw & mem_write_mem & ~DTLBMissM & ~is_dcacheable;

    // Detect a UC fire this cycle (UC FSM transitioning out of IDLE because
    // a new rd/wr request was accepted). Used to latch the firing rob_id.
    wire uc_fire_now = (uc_state_q == UC_IDLE) & ~uc_ack_q &
                       (uncached_rd_req | uncached_wr_req);

    logic [$clog2(ROB_DEPTH)-1:0] uc_busy_rob_id_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_done_q        <= 1'b0;
            uc_busy_rob_id_q <= '0;
        end else if (flush_rst) begin
            uc_done_q        <= 1'b0;
            uc_busy_rob_id_q <= '0;
        end else begin
            // Latch firing rob_id when UC accepts a new request.
            if (uc_fire_now)
                uc_busy_rob_id_q <= rob_id_mem;
            // uc_done_q transitions
            if (uc_ack_q)
                uc_done_q <= 1'b1;
            else if (~uc_raw_rd_req & ~uc_raw_wr_req)
                uc_done_q <= 1'b0;
            else if (uc_done_q && (rob_id_mem != uc_busy_rob_id_q))
                uc_done_q <= 1'b0;
        end
    end

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_state_q   <= UC_IDLE;
            uc_rdata_q   <= '0;
            uc_ack_q     <= 1'b0;
            uc_error_q   <= 1'b0;
            uc_addr_q    <= '0;
            uc_wdata_q   <= '0;
            uc_wstrb_q   <= '0;
            uc_is_write_q <= 1'b0;
            uc_awvalid_q <= 1'b0;
            uc_wvalid_q  <= 1'b0;
            uc_arvalid_q <= 1'b0;
        end else begin
            uc_ack_q   <= 1'b0;  // default: single-cycle pulse
            uc_error_q <= 1'b0;

            case (uc_state_q)
                UC_IDLE: begin
                    if (~uc_ack_q & uncached_rd_req) begin
                        // hw065 read fix: same addr[2] loss as the store path, but loads
                        // have no byte strobe. Recover addr[2] from mem_addr_mem_virt[2]
                        // (the un-aligned LSU effective address) so uncached MMIO reads
                        // (e.g. OpenSBI polling LSR @0x14, addr[2]=1) hit the right reg.
                        uc_addr_q    <= {mem_addr_mem[31:3], mem_addr_mem_virt[2], 2'b00};
                        uc_is_write_q <= 1'b0;
                        uc_arvalid_q <= 1'b1;
                        uc_state_q   <= UC_AR_WAIT;
                    end else if (~uc_ack_q & uncached_wr_req) begin
                        // hw065 fix: the uncached store address reaches the bridge
                        // 8-byte-ALIGNED (mem_addr_mem[2:0]=0 for the awsize=3 AXI txn),
                        // so the bridge's io_captured_addr loses addr[2] and routes
                        // addr[2]=1 register writes to the wrong (read-only) register
                        // -> dropped. Silicon-proven by regmap (SCR@0x1C -> reg6/MSR).
                        // Recover addr[2] from the byte strobe (mem_wsel_mem[4]=high
                        // nibble = addr[2]=1), mirroring the DM hw047 address fix.
                        uc_addr_q    <= {mem_addr_mem[31:3], mem_wsel_mem[4], 2'b00};
                        uc_wdata_q   <= mem_wdata_mem;
                        uc_wstrb_q   <= mem_wsel_mem;
                        uc_is_write_q <= 1'b1;
                        uc_awvalid_q <= 1'b1;
                        uc_wvalid_q  <= 1'b1;
                        uc_state_q   <= UC_AW_WAIT;
                    end
                end

                UC_AR_WAIT: begin
                    if (uncached_axi_arready_i) begin
                        uc_arvalid_q <= 1'b0;
                        uc_state_q   <= UC_R_WAIT;
                    end
                end

                UC_R_WAIT: begin
                    if (uncached_axi_rvalid_i) begin
                        uc_rdata_q <= uncached_axi_rdata_i;
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= |uncached_axi_rresp_i;
                        uc_state_q <= UC_IDLE;
                    end
                end

                UC_AW_WAIT: begin
                    if (uncached_axi_awready_i) begin
                        uc_awvalid_q <= 1'b0;
                    end
                    if (uncached_axi_wready_i) begin
                        uc_wvalid_q <= 1'b0;
                    end
                    // Both AW and W accepted (could happen same or different cycles)
                    if ((uncached_axi_awready_i | ~uc_awvalid_q) &
                        (uncached_axi_wready_i  | ~uc_wvalid_q)) begin
                        uc_state_q <= UC_B_WAIT;
                    end
                end

                UC_B_WAIT: begin
                    if (uncached_axi_bvalid_i) begin
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= |uncached_axi_bresp_i;
                        uc_state_q <= UC_IDLE;
                    end
                end

                default: uc_state_q <= UC_IDLE;
            endcase

            // Flush: abort any pending uncached transaction
            if (flush_rst) begin
                uc_state_q   <= UC_IDLE;
                uc_awvalid_q <= 1'b0;
                uc_wvalid_q  <= 1'b0;
                uc_arvalid_q <= 1'b0;
            end
        end
    end

    // Uncached AXI output assignments
    assign uncached_axi_awvalid_o = uc_awvalid_q;
    assign uncached_axi_awaddr_o  = uc_addr_q;
    assign uncached_axi_awid_o    = 4'd1;           // Different ID from cache
    assign uncached_axi_awlen_o   = 8'd0;           // Single beat
    assign uncached_axi_awburst_o = 2'b00;          // FIXED
    assign uncached_axi_wvalid_o  = uc_wvalid_q;
    assign uncached_axi_wdata_o   = uc_wdata_q;
    assign uncached_axi_wstrb_o   = uc_wstrb_q;
    assign uncached_axi_wlast_o   = 1'b1;           // Single beat, always last
    assign uncached_axi_bready_o  = 1'b1;           // Always ready
    assign uncached_axi_arvalid_o = uc_arvalid_q;
    assign uncached_axi_araddr_o  = uc_addr_q;
    assign uncached_axi_arid_o    = 4'd1;           // Different ID from cache
    assign uncached_axi_arlen_o   = 8'd0;           // Single beat
    assign uncached_axi_arburst_o = 2'b00;          // FIXED
    // hw068 LOAD fix: only assert RREADY while the UC FSM is actually waiting to
    // CAPTURE the R beat (UC_R_WAIT). The old `1'b1` (always-ready) let the bridge's
    // resp-FIFO pop the single-cycle RVALID before the FSM reached UC_R_WAIT (the
    // xbar does not register the R channel — CUT_ALL_AX cuts only AX — so AR->R
    // latency is variable on silicon), so uc_rdata_q never latched and the load fell
    // back to dcache_rdata_raw=0. Writes were immune (B carries no data). Sim-invisible
    // because the TB R-return timing is fixed/benign. Gating rready holds the beat in
    // the resp-FIFO (AXI: slave holds RVALID until RREADY) until the FSM captures it.
    assign uncached_axi_rready_o  = (uc_state_q == UC_R_WAIT);

    // Uncached stall: pipeline must stall while uncached transaction is in progress
    // uncached_stall declared earlier (forward declaration before LSU instance)
    assign uncached_stall = (uc_state_q != UC_IDLE) & ~uc_ack_q;

    // --------------------------------------------------------
    // Read Data Mux: select between D-cache and uncached path
    // --------------------------------------------------------
    assign mem_rdata_mem_cache = uc_ack_q ? uc_rdata_q : dcache_rdata_raw;


    // Track if the Core has a pending request in the cache
    logic core_req_pending;
    
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            core_req_pending <= 1'b0;
        end else begin
            // Set when Core sends a request (that wasn't gated!) and Cache accepts it
            if (!sel_hptw && (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o)
                core_req_pending <= 1'b1;
            // Clear when ACK returns
            else if (dcache_ack_o)
                core_req_pending <= 1'b0;
        end
    end

    // HPTW Stall Logic
    // If dcache_ack_o is high, but it belongs to the Core (core_req_pending),
    // we must tell HPTW that the bus is STALLED (DCacheBusStallM = 1).
    // (declaration moved earlier; this is the driver)
    //
    // SILICON DEADLOCK FIX (2026-06-14): the core_req_pending mask must be
    // scoped to ~sel_hptw. When sel_hptw=1 the dcache input mux serves the
    // HPTW's PTE read (core requests are held off by mem_hold_i), so
    // dcache_ack_o belongs to the HPTW and must NOT be masked. A stale
    // core_req_pending (set by a preceding core store whose slow writeback
    // through the mig_clk CDC has not yet acked) was masking the HPTW's own
    // ack -> HPTW never captured the PTE, never re-issued, core_req_pending
    // never re-cleared -> permanent wedge on the `sd -> sfence.vma -> ld`
    // walk (Linux __set_fixmap). Invisible in sim: behavioral DDR acks the
    // store in ~2 cycles so the stale window is ~0.
    // SILICON ITLB-GARBAGE FIX (2026-06-14): track whether the HPTW's OWN PTE
    // read has been accepted by the cache before honoring dcache_ack_o for the
    // HPTW. The cache asserts inport_ack_o whenever it is in STATE_LOOKUP with
    // its REGISTERED request (inport_rd_m_q) hitting — that registered request
    // can belong to the PRECEDING walk/load. When an I-side walk starts back-to-
    // back after a D-side walk, the cache may still be presenting a STALE ack
    // (from the prior request) on the I-walk's very first L2_RD cycle. Without
    // gating, PRegEn fires on that stale ack and the HPTW PTEReg captures the
    // combinational read-data bus while it still reads 0 (Common Issue #6:
    // inport_data_rd_o is only valid on the cycle of the HPTW's own ack). The
    // walker then sees PTE=0 -> ~ValidNonLeafPTE -> short-circuits L1_ADR->LEAF
    // and installs a GARBAGE I-TLB entry (PPN=0), and the next fetch hits it and
    // wanders (the post-__set_fixmap silicon symptom). Fix: only treat
    // dcache_ack_o as the HPTW's read-complete once the HPTW's own read has been
    // accepted this walk. Accept+ack can coincide (single-cycle hit), so also
    // allow same-cycle accept. This is the I-side analogue of the D-side
    // core_req_pending guard above.
    logic hptw_rd_accepted_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_rd_accepted_q <= 1'b0;
        else if (!sel_hptw)
            hptw_rd_accepted_q <= 1'b0;                 // not walking: keep cleared
        // Acceptance of the HPTW's own read takes priority: if the cache accepts
        // the HPTW read this cycle, arm — even if a stale ack is also present.
`ifdef HPTWFIX
        // HPTWFIX (2026-06-16): the HPTW also issues a WRITE in UPDATE_PTE (the
        // A/D dirty-bit write-back, HPTWRW[0]=1 -> dcache_wr_gated=8'hFF). The
        // original arming condition only covered the HPTW's READ
        // (dcache_rd_gated), so during UPDATE_PTE hptw_rd_accepted_q never armed
        // -> hptw_own_ack stayed 0 -> hptw_bus_stall_input stuck high ->
        // UPDATE_PTE looped forever. This deadlocked any virtual STORE that
        // triggered a hardware Dirty-bit update (ENVCFG_ADUE=1), e.g. the Linux
        // _save_context `sd t3,224(sp)` after a faulting copy_from_kernel_nofault.
        // Arm on the HPTW's own read OR write acceptance.
        else if ((dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o)
`else
        else if (dcache_rd_gated && dcache_cpu_accept_o)
`endif
            hptw_rd_accepted_q <= 1'b1;                 // HPTW's read/write accepted by cache
        else if (hptw_own_ack)
            hptw_rd_accepted_q <= 1'b0;                 // HPTW's own access acked -> re-arm for next level
    end
    // The HPTW read is genuinely complete only when its own request was accepted
    // in a PRIOR cycle (hptw_rd_accepted_q) and the cache acks. This cache
    // registers the request on inport_accept_o and pulses inport_ack_o in the
    // following STATE_LOOKUP cycle, so the HPTW's own ack is always >=1 cycle
    // after its acceptance — a same-cycle accept+ack would be a STALE ack from
    // the prior request, which must be ignored.
    wire hptw_own_ack_live = dcache_ack_o & hptw_rd_accepted_q;

`ifdef TLB_REWALK_FIX
    // ============================================================
    // TLB_REWALK_FIX (HPTW_REWALK_LATCH, 2026-06-17): silicon create_linear_mapping
    // re-walk HANG. The walker leaves an L*_RD state only when DCacheBusStallM goes
    // low (hptw.sv:306/312/318/324), i.e. when hptw_own_ack pulses. hptw_own_ack is
    // a ONE-CYCLE COMBINATIONAL AND of two signals from INDEPENDENT flops that
    // share no handshake:
    //   * dcache_ack_o  : the L2 cache's registered ack. Under LDRET_ACKLATCH this
    //                     is ack_dly_q (l2_cache_core_vipt.sv:1559), clock-to-Q on
    //                     a short net.
    //   * hptw_rd_accepted_q : the arm flop here, SET by a DEEP combinational cone
    //                     (dcache_rd_gated / dcache_wr_gated -> the b2b accept logic
    //                     -> this flop's D-input).
    // In zero-delay sim the two flops update on the same edge so the coincidence is
    // guaranteed (the megapage TLB-flush test and tb_hptw_megapage both PASS). On
    // SILICON the deep arm cone settles a cycle LATER than the registered ack net;
    // the +1-shifted ack pulse can land while the arm flop still reads 0, then the
    // arm reads 1 the cycle the (single-cycle) ack pulse is already gone. The AND
    // never fires, DCacheBusStallM stays HIGH, and the walker is pinned in L*_RD
    // FOREVER — no retire, no fault, >80M cyc (the Linux create_linear_mapping_page_
    // table / __set_fixmap wedge: [sd PTE -> sfence.vma -> load fresh VA -> walk]).
    //
    // Fix: make the walker's level advance robust to a skewed/late ack by latching
    // the ack edge against the WALKER'S OWN read/write indication
    // (dcache_rd_gated/dcache_wr_gated, gated by sel_hptw) — a signal that is STABLE
    // for the whole L*_RD state, not the timing-sensitive arm flop. The latch:
    //   set   : dcache_ack_o pulses while the HPTW is driving its own outstanding
    //           read/write (rd_seen_accept qualifies it as OURS, not a stale ack)
    //   hold  : sticky until the walker advances (own_ack consumed)
    //   clear : on !sel_hptw (walk done -> IDLE)
    // The walker advances on (live coincidence OR latched). rd_seen_accept gates the
    // capture to our request so a stale ack from a prior load/level cannot set it.
    // INERT in zero-delay sim: the latch sets the SAME cycle the live AND would have
    // fired and clears before the next L*_RD, so behaviour is identical; the macro-
    // off path is byte-identical (the latch + qualifier + OR are `ifdef-gated).
    // Module repro: tb/tb_hptw_flush_rewalk.sv + run_hptw_flush_matrix.sh — the
    // +SILACK column HANGS macro-off and PASSES macro-on; ideal/prod-cache columns
    // PASS in both. Enable for silicon bitstreams.
    logic hptw_own_ack;          // forward-declared; driven below
    logic own_ack_latch_q;
    // rd_seen_accept: this level's HPTW read/write has been accepted at any point
    // (arm flop currently set, OR accept fires this cycle for our own request).
    wire  rd_seen_accept = hptw_rd_accepted_q |
                           ((dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            own_ack_latch_q <= 1'b0;
        else if (!sel_hptw)
            own_ack_latch_q <= 1'b0;                          // walk done: clear
        else if (dcache_ack_o & (dcache_rd_gated || |dcache_wr_gated) & rd_seen_accept)
            own_ack_latch_q <= 1'b1;                          // capture our ack edge (sticky)
        else if (hptw_own_ack)
            own_ack_latch_q <= 1'b0;                          // walker advanced this level
    end
    assign hptw_own_ack = hptw_own_ack_live | own_ack_latch_q;
`elsif HPTW_ACKWIDE_FIX
    // ============================================================
    // HPTW_ACKWIDE_FIX (2026-06-17): the CORRECT, megapage-safe replacement for the
    // discarded TLB_REWALK_FIX sticky own_ack latch.
    //
    // SAME root cause as TLB_REWALK_FIX: the walker leaves an L*_RD state only when
    // DCacheBusStallM drops (hptw.sv:306/312/318/324), gated by
    //   hptw_own_ack = dcache_ack_o & hptw_rd_accepted_q
    // a ONE-CYCLE combinational AND of two independent flops:
    //   * dcache_ack_o      : the L2 registered ack (short net; +1 under LDRET_ACKLATCH)
    //   * hptw_rd_accepted_q : the arm flop, set through a DEEP accept cone.
    // On silicon the registered ack net beats the deep arm cone by a cycle, the AND
    // never coincides, and the walker is pinned in L*_RD forever (the Linux
    // create_linear_mapping_page_table / __set_fixmap wedge).
    //
    // WHY NOT THE STICKY LATCH (TLB_REWALK_FIX): that latch's set branch has priority
    // over its clear, so a legitimately-set latch carries hptw_own_ack=1 for ONE extra
    // cycle INTO the following L*_ADR state. In the isolated HPTW that carry is
    // harmless (PRegEn is HPTWRW[1]-gated off in ADR). But it asserts ~DCacheBusStallM
    // during ADR on the design's longest combinational cone (LSU->HPTW->TLB->PMP->ROB)
    // and was DISPROVEN ON SILICON: a bitstream differing from baseline by ONLY
    // +TLB_REWALK_FIX deterministically traps in early boot (scause=6,
    // stval=0x8000000000081205, banner-only) on BOTH chips. So we DO NOT carry into
    // ADR.
    //
    // THE FIX: capture the ack edge in a SMALL flop (ack_seen_q) that is force-cleared
    // the cycle the walker leaves the read state (hptw_rd low). The walker advances on
    //   hptw_own_ack = own_rd_ack | (ack_seen_q & hptw_rd)
    // BOTH terms are gated by hptw_rd, so hptw_own_ack can ONLY be high INSIDE an
    // L*_RD state — it can NEVER assert during an L*_ADR/LEAF/IDLE state, so it cannot
    // perturb the ADR->RD/LEAF transition or capture a wrong-level PTE. This holds for
    // ALL walk depths: 4KB (L0 leaf), 2MB megapage (L1 leaf), and any L2 leaf.
    //
    //   own_rd_ack: the cache acks this cycle AND it is OUR read (in our RD state,
    //               and the read was accepted at any point — armed, outstanding, or
    //               the accept is firing THIS cycle, which is the +SILACK skew case
    //               where the registered ack beats the arm flop). A stale ack with no
    //               accept/arm/outstanding is rejected, so a foreign/prior-level ack
    //               cannot advance the walker early.
    //   ack_seen_q: latches own_rd_ack so the LIVE advance is robust to a 1-cycle
    //               skew, but is cleared the instant hptw_rd drops -> NO carry.
    //
    // INERT in zero-delay sim: own_rd_ack fires the same cycle the original live AND
    // would have fired (hptw_rd_accepted_q is set, dcache_ack_o pulses), so the walker
    // advances on exactly that edge; ack_seen_q clears entering ADR. Macro-off path is
    // byte-identical (everything here is `ifdef-gated).
    // Faithful megapage repro: tb/tb_hptw_megapage_skew.sv + run_hptw_megapage_skew.sh
    // (NOFIX +SILACK = HANG; HPTW_ACKWIDE_FIX +SILACK = PASS with the CORRECT megapage
    // leaf, PageType=01, 2 own-acks, L0_RD never entered). The 4KB scrutiny
    // (tb_hptw_rewscrut.sv) and the flush matrix (tb_hptw_flush_rewalk.sv) also PASS.
    logic hptw_own_ack;
    logic ack_seen_q;
    // own_rd_ack: the ack belongs to OUR read this cycle. Qualified by being in our RD
    // state (dcache_rd_gated under sel_hptw) AND the read accepted at any point: armed
    // (hptw_rd_accepted_q), outstanding (the accept-handshake; we re-derive it from the
    // arm flop's set condition), OR the accept firing THIS cycle (the +SILACK case).
    wire hptw_acc_this = (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o;
    wire own_rd_ack    = dcache_ack_o & (dcache_rd_gated || |dcache_wr_gated)
                         & (hptw_rd_accepted_q | hptw_acc_this);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                              ack_seen_q <= 1'b0;
        else if (!(dcache_rd_gated || |dcache_wr_gated) || !sel_hptw)
                                                   ack_seen_q <= 1'b0;  // left RD state: clear (NO carry)
        else if (own_rd_ack)                       ack_seen_q <= 1'b1;  // our ack observed in this RD
        else if (hptw_own_ack)                     ack_seen_q <= 1'b0;
    end
    // advance only INSIDE an L*_RD state (both terms gated by dcache_rd_gated/wr_gated)
    assign hptw_own_ack = own_rd_ack
                          | (ack_seen_q & (dcache_rd_gated || |dcache_wr_gated) & sel_hptw);
`elsif HPTW_HELDLVL_FIX
    // ============================================================
    // HPTW_HELDLVL_FIX (2026-06-17): present the unmodified bare-AND Wally HPTW a
    // TRUE HELD DCacheBusStallM level with STABLE ReadDataM, instead of patching
    // the HPTW with an ack-capture latch. This SUPERSEDES both TLB_REWALK_FIX and
    // HPTW_ACKWIDE_FIX, which were DISPROVEN: a faithful real-L2 cold-miss walk
    // (tb/tb_hptw_walk_cache.sv, run_hptw_walk_cache.sh) shows BOTH of them capture
    // the WRONG (L0-pointer) PTE 0x...40801 as the LEAF, even in zero-delay sim,
    // while the bare-AND captures the correct leaf. Under the silicon arm-cone-late
    // skew (+SILSKEW) the bare-AND ALSO corrupts (0x40801) — the original blocker —
    // and ONLY this held-level fix is correct in BOTH columns.
    //
    // ROOT CAUSE (cycle-precise, tb_hptw_walk_cache +DENSE):
    //   On a COLD-miss walk the cache returns each level's PTE several cycles after
    //   the level read is issued (LOOKUP->REFILL->READ->LOOKUP). The bare-AND
    //   `hptw_own_ack = dcache_ack_o & hptw_rd_accepted_q` happens to fire DURING the
    //   L*_ADR state (the prior level's late data-ack coincides with the arm flop
    //   still set), which CLEARS hptw_rd_accepted_q (its clear is `else if
    //   (hptw_own_ack)`), so at the next L*_RD's FIRST cycle the arm flop reads 0 and
    //   the lingering STALE entry-ack is correctly rejected. The walker then waits to
    //   the cycle the cache returns THIS level's data (ReadDataM valid+stable) and
    //   captures the correct PTE. The TLB_REWALK_FIX/HPTW_ACKWIDE_FIX patches GATE
    //   hptw_own_ack to fire only inside L*_RD (both terms &dcache_rd_gated), which
    //   SUPPRESSES that ADR-cycle clear; the arm flop stays set into L*_RD, the stale
    //   entry-ack fires hptw_own_ack ONE CYCLE EARLY, PRegEn (hptw.sv:166) captures
    //   the STALE ReadDataM (still the prior level's row) -> wrong-level PTE -> bad
    //   TLB entry -> garbage translation -> scause=6 store-addr-misaligned early trap.
    //
    // THE FIX (Wally's contract, no HPTW change): make hptw_bus_stall_input a held
    // level that drops EXACTLY when the cache returns THIS level's data:
    //   * hptw_rd_active : we are presenting our own L*_RD read/write this cycle.
    //   * rd_outstanding_q : our CURRENT-LEVEL read has been accepted and is awaiting
    //       data. Re-armed FRESH every level: CLEARED whenever !hptw_rd_active (ADR/
    //       LEAF/IDLE), so it is 0 at each level's entry cycle and the stale entry-ack
    //       is rejected (the live ack ANDs with rd_outstanding_q=0). SET the cycle
    //       AFTER our read is accepted, so it is 1 only from the 2nd read cycle on,
    //       by which time the stale entry-ack is gone and only THIS level's data-ack
    //       remains. CLEARED again on hptw_own_ack (level done).
    //   * hptw_own_ack = live cache ack AND rd_outstanding_q AND in our RD state.
    // ReadDataM is the cache's registered hit data (LDRET_ACKLATCH data_rd_q), stable
    // on the ack cycle. Net: DCacheBusStallM HIGH from level entry until valid stable
    // PTE, then LOW one cycle — Wally's held-level DCacheStallM behaviour, satisfied
    // by the unmodified PRegEn = HPTWRW[1] & ~DCacheBusStallM walker. No sticky latch,
    // no ADR carry, no early stale-ack capture. INERT/byte-identical macro-off.
    logic hptw_own_ack;
    logic rd_outstanding_q;
    wire  hptw_rd_active = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    wire  own_accept_hl  = hptw_rd_active && dcache_cpu_accept_o;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)             rd_outstanding_q <= 1'b0;
        else if (!hptw_rd_active) rd_outstanding_q <= 1'b0;   // ADR/LEAF/IDLE: re-arm fresh
        else if (hptw_own_ack)    rd_outstanding_q <= 1'b0;   // this level completed
        else if (own_accept_hl)   rd_outstanding_q <= 1'b1;   // our read accepted -> outstanding
    end
    assign hptw_own_ack = dcache_ack_o & rd_outstanding_q & hptw_rd_active;
`elsif HPTW_FSMEDGE_FIX
    // ============================================================
    // HPTW_FSMEDGE_FIX (2026-06-17): the fix that satisfies ALL FOUR silicon
    // datapoints simultaneously — the one neither the ack-capture family
    // (TLB_REWALK_FIX/HPTW_ACKWIDE_FIX) nor HPTW_HELDLVL_FIX could.
    //
    // GROUND-TRUTH cache ack timing (re-traced this session, real l2_cache_core_vipt
    // in tb_hptw_walk_cache, both warm-HIT and cold-MISS, +DENSE):
    //   * Under LDRET_ACKLATCH the cache's external ack is the +1-registered
    //     ack_dly_q (l2_cache_core_vipt.sv:1559) — it is therefore ALWAYS at least
    //     ONE cycle after the read is accepted/presented. So THIS level's real data
    //     ack can NEVER land on the FIRST cycle of an L*_RD state.
    //   * The ONLY ack present on the first L*_RD cycle is the STALE entry-ack: the
    //     PRIOR level's lingering ack_dly_q (warm hit: stale at RD cyc1, real at RD
    //     cyc3; cold miss: no ack at all on cyc1, real ack many cycles later after
    //     LOOKUP->REFILL->READ->LOOKUP). Verified: there is ALWAYS >=1 clean cycle
    //     between RD-entry and this level's real ack, for BOTH hits and misses, and
    //     this level's ack is ALWAYS strictly later than RD-entry.
    //
    // THE TENSION the other fixes hit:
    //   * bare-AND / HPTW_HELDLVL_FIX gate hptw_own_ack on an ACCEPT-derived flop
    //     (hptw_rd_accepted_q / rd_outstanding_q). On silicon the deep accept cone
    //     settles a cycle LATE vs the registered ack net, so on the single-cycle ack
    //     the flop still reads 0 -> the AND misses it -> the walker HANGS in L*_RD
    //     (the create_linear_mapping wedge; datapoints 1+2).
    //   * TLB_REWALK_FIX / HPTW_ACKWIDE_FIX latch the ack robustly (survive the skew)
    //     but qualify it with the LIVE COMBINATIONAL accept, which is ALSO asserted
    //     on the first RD cycle when the stale entry-ack is present -> they CAPTURE
    //     the stale entry-ack one cycle early -> wrong-level PTE (0x...40801) ->
    //     scause=6 early-boot trap (datapoint 3, the cold/warm walk_cache BADPTE).
    //
    // THE FIX: catch THIS level's ack with a sticky latch (robust to a single-cycle
    // pulse AND to the accept-cone skew, like the ack-capture fixes) BUT gate the
    // latch's SET on a CLEAN HPTW-FSM-DOMAIN signal — the read state must NOT be on
    // its FIRST cycle (the ADR->RD edge) — so the stale entry-ack (which is ONLY
    // ever on the first RD cycle) is rejected, while this level's real ack (always
    // >=2nd RD cycle) is caught. NO dependence on the skewed accept cone for the
    // catch. The latch is force-cleared the instant the read state drops (entering
    // ADR/LEAF/IDLE) so there is NO carry into ADR (the silicon-disproven
    // TLB_REWALK_FIX hazard). hptw_own_ack can ONLY assert INSIDE an L*_RD state.
    //
    //   hptw_rd_active : we are presenting our own L*_RD read/write this cycle
    //                    (derived from WalkerState via dcache_rd_gated/wr_gated &
    //                    sel_hptw — a clean FSM signal, NOT the accept cone).
    //   rd_first_cycle : the FIRST cycle of this L*_RD state (the ADR->RD edge),
    //                    rd_active rising. The stale entry-ack lives here and ONLY
    //                    here; mask it.
    //   own_ack_qual   : the cache acks while we are in our read state, PAST the
    //                    first cycle -> it is THIS level's real data ack.
    //   ack_caught_q   : sticky latch of own_ack_qual, cleared on leaving RD (no
    //                    carry) -> robust to the single-cycle pulse + skew.
    // INERT in zero-delay sim with the real +1 cache: own_ack_qual fires the same
    // cycle the bare-AND would on the real ack (RD cyc>=2), the latch clears entering
    // ADR. Macro-off path is byte-identical.
    logic hptw_own_ack;
    logic rd_active_q;
    logic ack_caught_q;
    wire  hptw_rd_active  = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    wire  rd_first_cycle  = hptw_rd_active && !rd_active_q;
    // this level's real ack: cache acks, we are in our read state, and NOT on the
    // first RD cycle (where only the stale prior-level ack can be present).
    wire  own_ack_qual    = dcache_ack_o && hptw_rd_active && !rd_first_cycle;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q  <= 1'b0;
            ack_caught_q <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active)        ack_caught_q <= 1'b0;  // left RD: clear (NO carry)
            else if (own_ack_qual)      ack_caught_q <= 1'b1;  // caught this level's ack (sticky)
            else if (hptw_own_ack)      ack_caught_q <= 1'b0;  // walker advanced
        end
    end
    // advance only INSIDE an L*_RD state; live qualified ack OR the sticky latch.
    assign hptw_own_ack = own_ack_qual | (ack_caught_q && hptw_rd_active);
`elsif HPTW_FIRSTACK_FIX
    // ============================================================
    // HPTW_FIRSTACK_FIX (2026-06-18): the fix for the silicon create_linear wedge
    // that HPTW_FSMEDGE_FIX cannot satisfy. ROOT CAUSE (proven on silicon ILA,
    // silicon_tests/core_wedge.csv, and reproduced in sim — tb_hptw_megapage_skew
    // +SILACK): FSMEDGE masks the level-advance ack on the FIRST cycle of an L*_RD
    // (own_ack_qual = dcache_ack_o && hptw_rd_active && !rd_first_cycle). That mask
    // rests on the assumption (data_path.sv:2925-2934) that this level's real data
    // ack can NEVER land on the first L*_RD cycle. On SILICON the single-beat PTE
    // read / fast L2 hit returns dcache_ack on cycle 1 (rd_first_cycle=1) ->
    // own_ack_qual=0 -> ack_caught_q never sets -> sel_hptw drops on the next
    // accept -> hptw_rd_active=0 -> hptw_own_ack=0 FOREVER -> bus_stall stuck ->
    // walker pinned in L*_RD -> fetch frozen -> core wedged, D-outport idle.
    //
    // THE DISCRIMINATOR (real first-cycle ack vs stale prior-level ack):
    //   The stale ack the FSMEDGE first-cycle mask was protecting against is the
    //   PRIOR level's lingering ack present on THIS level's RD-entry cycle (the
    //   cold-walk L0_RD-entry stale ack that captures the wrong 0x...40801 PTE and
    //   produces the scause=6 early-boot trap that killed TLB_REWALK_FIX /
    //   HPTW_ACKWIDE_FIX — tb_hptw_walk_cache walks 1+). The defect in those two
    //   fixes is that they qualified the ack with hptw_rd_accepted_q, which can be
    //   CARRIED-SET from the PRIOR level (re-armed in the intervening L*_ADR cycle)
    //   -> the lingering ack is mis-caught.
    //
    //   The correct "this read's ack" qualifier is a PER-RD-EPISODE request-issued
    //   flag (req_issued_q) that is RESET to 0 at EVERY RD entry (cleared whenever
    //   !hptw_rd_active, i.e. in every ADR/LEAF/IDLE cycle) and SET only when the
    //   cache ACCEPTS OUR read during THIS L*_RD episode (hptw_acc_this). Because it
    //   is force-cleared between levels it CANNOT carry a stale arm across the
    //   ADR->RD edge. An ack is OURS iff our read was issued/accepted in THIS RD
    //   episode: req_issued_q (accepted on an earlier cycle of this RD) OR
    //   hptw_acc_this (accept firing THIS cycle — the silicon cycle-1 hit, where the
    //   cache accepts and acks our single-beat read on the same cycle). This catches
    //   the cycle-1 ack (which FSMEDGE masks) WHILE rejecting the prior-level stale
    //   ack (whose qualifier in those configs was the carried arm flop, not a
    //   fresh-this-RD accept).
    //
    //   ack_caught_q: sticky latch of own_ack_qual, cleared on leaving RD (NO carry
    //   into ADR -> never perturbs the ADR->RD/LEAF transition, the silicon-disproven
    //   TLB_REWALK_FIX hazard) -> robust to the single-cycle ack pulse AND to the
    //   deep accept-cone skew. hptw_own_ack can ONLY assert INSIDE an L*_RD state.
    //
    // INERT in zero-delay sim with the real +1 cache: own_ack_qual fires the same
    // cycle the bare-AND / FSMEDGE would on a >=2nd-cycle ack (req_issued_q is set by
    // then); the latch clears entering ADR. Macro-off path is byte-identical
    // (everything here is `ifdef-gated).
    // Directed repro: tb_hptw_firstack.sv + run_hptw_firstack.sh (the cycle-1-ack
    // pin) plus tb_hptw_megapage_skew (+SILACK) and tb_hptw_walk_cache (warm-hit
    // stale-ack rejection) all PASS macro-on.
    logic hptw_own_ack;
    logic rd_active_q;
    logic req_issued_q;
    logic ack_caught_q;
    wire  hptw_rd_active  = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    // the cache is ACCEPTING our own L*_RD read/write THIS cycle (RAW accept, no arm
    // gate). This sets the per-RD request-issued flag below.
    wire  hptw_acc_raw    = (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o;
    // TWO qualifiers for "this read's real ack", differing only by WHEN the accept
    // happened relative to the ack:
    //   (a) NORMAL / +1 ack: our read was accepted on an EARLIER cycle of THIS L*_RD
    //       (req_issued_q, set by hptw_acc_raw and RESET at every RD entry, so it can
    //       NEVER carry a prior level's accept). This is the FSMEDGE/HELDLVL-correct
    //       path and it already rejects the prior-level stale ack: in the cold-walk
    //       stale case the lingering ack lands on the RD-entry cycle BEFORE
    //       req_issued_q has set, so (a) does not fire on it.
    //   (b) SILICON cycle-1 hit: the cache accepts AND acks our single-beat read on
    //       the SAME (first) RD cycle. This is the case FSMEDGE masks and hangs on.
    //       It is a GENUINE first-cycle ack ONLY when the global arm flop is NOT
    //       carried-set (hptw_rd_accepted_q=0): on a real cycle-1 hit the prior
    //       level's own_ack cleared the arm and the accept fires THIS cycle; on the
    //       COLD prior-level stale ack the arm was re-armed in the intervening
    //       L*_ADR (hptw_rd_accepted_q=1) and the ack present is the lingering prior-
    //       level ack with this level's data not yet returned. ~hptw_rd_accepted_q is
    //       THE discriminator (tb_hptw_megapage_skew +SILACK PASS vs
    //       tb_hptw_walk_cache walks 1+ rejecting the 0x...40801 capture).
    wire  cyc1_fresh_ack  = hptw_acc_raw && !hptw_rd_accepted_q;
    wire  req_issued_eff  = (req_issued_q | cyc1_fresh_ack) && hptw_rd_active;
    wire  own_ack_qual    = dcache_ack_o && req_issued_eff;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q  <= 1'b0;
            req_issued_q <= 1'b0;
            ack_caught_q <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active) begin
                req_issued_q <= 1'b0;                          // left RD: re-arm fresh per level
                ack_caught_q <= 1'b0;                          // clear (NO carry into ADR)
            end else begin
                if (hptw_acc_raw)      req_issued_q <= 1'b1;    // our read accepted this RD
                if (own_ack_qual)      ack_caught_q <= 1'b1;    // caught this level's ack (sticky)
                else if (hptw_own_ack) ack_caught_q <= 1'b0;    // walker advanced
            end
        end
    end
    // advance only INSIDE an L*_RD state; live qualified ack OR the sticky latch.
    assign hptw_own_ack = own_ack_qual | (ack_caught_q && hptw_rd_active);
`else
    wire hptw_own_ack = hptw_own_ack_live;
`endif
    assign hptw_bus_stall_input = sel_hptw ? (~hptw_own_ack)
                                           : (~dcache_ack_o | core_req_pending);

    typedef enum logic [1:0] {
        IDLE,
        WAIT_ACCEPT,
        WAIT_ACK,
        REQ_DONE  // New state to break the deadlock
    } state_t;

    // Register to remember which PC we just finished servicing
    logic [5:0] last_serviced_pc;
    state_t state_q, state_d;
    logic hptw_req_active, hptw_pipeline_stall;

    // Use the ACTUAL gated D-cache request signals (dcache_rd_gated / dcache_wr_gated)
    // instead of the raw hptw_muxed_rw. This is critical because:
    //   1. ~sel_hptw ensures we only track core requests (not HPTW PTE reads).
    //   2. dcache_rd_gated is already gated by ~DTLBMissM, so when there's a
    //      DTLB miss the FSM stays in IDLE and does NOT consume the HPTW's ACK.
    //      Using the raw hptw_muxed_rw would start the FSM even though the
    //      D-cache read is suppressed, leading to a desynchronisation where the
    //      FSM reaches REQ_DONE on the HPTW's PTE ACK and the core's load
    //      never completes.
    assign hptw_req_active = ~sel_hptw & (dcache_rd_gated | |dcache_wr_gated);

    // --------------------------------------------------------
    // NEXT STATE LOGIC
    // --------------------------------------------------------
    always_comb begin
        state_d = state_q; 
        dummy_ack = 1'b0;  // default: no ack

        case (state_q)
            IDLE: begin
                if (hptw_req_active) begin
                    dummy_ack = 0;
                    // OPTIONAL OPTIMIZATION:
                    // If we somehow looped back to IDLE but the PC hasn't changed 
                    // (and it's the same request), jump straight to REQ_DONE to avoid re-stalling.
                    // if (current_pc_mem == last_serviced_pc) begin
                    //     state_d = REQ_DONE;
                    // end
                    // else 
                    if (dcache_cpu_accept_o) 
                        state_d = WAIT_ACK;
                    else              
                        state_d = WAIT_ACCEPT;
                end
            end

            WAIT_ACCEPT: begin
                if (dcache_cpu_accept_o) 
                    state_d = WAIT_ACK;
            end

            WAIT_ACK: begin
                if (dcache_ack_o) begin
                    // Don't go to IDLE yet! Go to REQ_DONE.
                    state_d = REQ_DONE; 
                    dummy_ack = 1;
                end
                else
                    dummy_ack = 0;
            end
            
            REQ_DONE: begin
                dummy_ack = 0;
                // DEADLOCK BREAKER:
                // We stay here (unstalled) until the pipeline actually advances.
                // We know it advanced if the PC changes or the request drops.
                if ((st_comm_rob_id_o != last_serviced_pc) || !hptw_req_active) begin
                    state_d = IDLE;
                end
                // Else: Stay in REQ_DONE, keep stall = 0, wait for I-Cache to release.
            end

            default: state_d = IDLE;
        endcase
    end

    // --------------------------------------------------------
    // STALL LOGIC (Combinational)
    // --------------------------------------------------------
    always_comb begin
        hptw_pipeline_stall = 1'b0;

        case (state_q)
            IDLE: begin
                // Stall if active request, UNLESS we already serviced this PC
                if (hptw_req_active)
                    hptw_pipeline_stall = 1'b1;
                else
                    hptw_pipeline_stall = 1'b0;
            end
            WAIT_ACCEPT: hptw_pipeline_stall = 1'b1;
            WAIT_ACK:    hptw_pipeline_stall = ~dummy_ack; 
            REQ_DONE:    hptw_pipeline_stall = 1'b0; // Explicitly UNSTALL
            default:     hptw_pipeline_stall = 1'b0;
        endcase
    end

    // --------------------------------------------------------
    // SEQUENTIAL LOGIC
    // --------------------------------------------------------
    always_ff @(posedge clk or negedge reset_n) begin
    if (~reset_n) begin
        state_q <= IDLE;
        last_serviced_pc <= '0; // Set to all 1s (invalid ID)
    end else begin
            state_q <= state_d;
            
            // Capture the PC when we receive an ACK
            if (state_q == WAIT_ACK && dcache_ack_o) begin
                last_serviced_pc <= st_comm_rob_id_o; // Ensure 'current_pc' is the signal for the MEM stage
            end
        end
    end

    // assign dcache_stall = (hptw_muxed_rw[0] | hptw_muxed_rw[1]) & ~dcache_ack_o;
    // assign wait_for_dcache_ready = (hptw_muxed_rw[0] | hptw_muxed_rw[1]) & ~dcache_cpu_accept_o;
    // assign atomic_unit_stall = aac_stall | hptw_stall | dcache_stall | wait_for_dcache_ready;
`ifdef SFENCE_DRAIN_FIX
    // SFENCE_DRAIN_FIX (2026-06-17): RISC-V sfence.vma must order prior page-table
    // stores before subsequent implicit address translations. The LSU has NO store
    // drain on sfence (grep `sfence` in lsu/*.sv => nothing; sfencevmaM only drives
    // TLBFlush + a re-fetch). On silicon a just-written PTE (a cached store) sits in
    // the LSU store queue draining to L2 over many cycles (slow mig_clk CDC) while
    // the post-sfence fixmap access TLB-misses and the HPTW reads that PTE from L2
    // via the sel_hptw->dcache path, which BYPASSES store-to-load forwarding (the
    // st_fwd path is only for core loads). The walk reads the STALE PTE -> wrong
    // translation -> Linux hangs in create_linear_mapping_page_table / __set_fixmap.
    // Zero-delay sim drains in ~1 cycle so it never raced; this is sim-invisible.
    //
    // Fix: hold the sfence.vma in MEM (assert atomic_unit_stall) until the store
    // queue is fully drained (lsu_store_drained = both comp_q + comm_q empty), THEN
    // let TLBFlush + re-fetch proceed. The store path drains INDEPENDENTLY of this
    // stall (sel_st_trans_o in lsu_controller is not gated by atomic_unit_stall, same
    // as the AMO_DRAIN precedent), so there is NO deadlock: the stores keep flowing to
    // L2 while the sfence waits, and the stall deasserts the cycle the queue empties.
    // When the store queue is already empty an sfence does NOT stall (drain=1 -> 0).
    //
    // Interaction with the 2026-06-14 TLBFlush one-shot (sfencevma_seen_q): holding
    // sfencevmaM high LONGER (during the drain stall) is SAFE — the one-shot still
    // fires TLBFlush for exactly one cycle (the first cycle sfencevmaM & ~seen_q &
    // ~DTLBWriteM & ~ITLBWriteF). Note TLBFlush can fire on cycle 0 of the stall
    // (before drain completes); that is fine — the sfence then re-fetches (line ~482)
    // after the stall releases, and the post-sfence implicit walk (the thing the
    // PTE-visibility ordering protects) cannot begin until the sfence retires, which
    // it cannot until lsu_store_drained=1. So the ordering guarantee holds regardless
    // of when in the stall window the one-shot flush fired.
    wire sfence_drain_stall = sfencevmaM & ~lsu_store_drained;
    assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall | sfence_drain_stall;
`else
    assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall;
`endif



    // ============================================
    //               Exception Encoder
    // ============================================
    logic [5:0] e_code_mem;
    logic pc_in_boot_rom;
    logic pc_in_imem;
    logic [63:0] mtval;
    logic [63:0] stval;
    
    assign pc_in_boot_rom        = (current_pc_mem & 64'hFFFFF000) == 64'hFFFFF000;
`ifdef tracer    // allow double space for tracer 64kb
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF0000) == 64'h80000000;
`else 
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF8000) == 64'h80000000;
`endif
    // Instruction address misaligned: detect when a taken branch/jump in MEM stage
    // has a target address that is not 4-byte aligned (IALIGN=32, no RVC).
    // pc_sel_mem=1 iff a redirect is being taken; |pc_jump_mem[1:0] checks both
    // misalignment bits.  Because trap has priority over pc_sel_mem in the
    // next_pc_if1 mux, the IFU is automatically sent to the handler and never
    // fetches from the misaligned address.
    // With C extension, 2-byte alignment is valid; only bit 0 indicates misalignment.
    assign inst_addr_malign_mem  = pc_sel_mem_v & pc_jump_mem[0];
    // assign inst_access_fault_mem = inst_valid_mem & ~(pc_in_boot_rom | pc_in_imem); 
     assign inst_access_fault_mem = '0;
    assign e_code_mem[5] = 1'b0;
    

    exception_encoder exception_encoder_inst (
        .ecall                   (ecall_mem),
        .ebreak                  (ebreak_inst_mem),
        .inst_addr_malign        (inst_addr_malign_mem),
        .inst_access_fault       (inst_access_fault_mem | instr_af_mem), // | instr_af_mem),
        .load_addr_malign        (load_addr_malign_mem),
        .load_access_fault       (load_access_fault_mem), // | LSULoadAccessFaultM),
        .store_amo_addr_malign   (store_amo_addr_malign_mem),
        .store_amo_access_fault  (store_amo_access_fault_mem), // | LSUStoreAmoAccessFaultM),
        .illegal_inst            (illegal_inst_mem),
        .faulting_inst_addr      (inst_addr_malign_mem ? pc_jump_mem : current_pc_mem),
        // Use the pipeline-register virtual address (mem_addr) for mtval/stval.
        // The RISC-V spec requires the virtual faulting address. mem_addr_mem (physical)
        // and mem_addr_mem_virt (LSU queue output) are both 0 when the misalignment
        // exception fires; mem_addr is valid immediately at the MEM stage.
        .faulting_lsu_addr       (mem_addr),
        .faulting_instr          (inst_mem),
        .exception_o             (exception_mem),
        .exception_code_o        (e_code_mem[4:0]),
        .mtval_value_o           (mtval), // why mtval and stval? they are same ... change to tval?
        .stval_value_o           (stval),
        .current_priv_mode       (current_priv_mode)
        // TO BE ADDED with MMU ------------------
        ,.instr_page_fault        (instr_pf_mem), //instr_pf_mem),
        // FIX (2026-06-15): data load/store page faults were hard-wired to 1'b0,
        // so the core could NEVER take a data page fault — an invalid/illegal PTE
        // on a load/store fell through to a PMA access fault (mcause 5/7) instead
        // of a page fault (mcause 13/15). On silicon this turned the kernel's
        // get_page_from_freelist bad-pointer access into a non-delegated access
        // fault (OpenSBI medeleg lacks bit 5/7) that wedged in M-mode instead of a
        // delegated page fault that the kernel would oops on. LSULoad/StoreAmoPageFaultM
        // are the dmmu TLBPageFault outputs (combinational at MEM, mirror of the
        // LSULoad/StoreAmoAccessFaultM wiring) and are naturally 0 when satp=Bare or
        // in M-mode (Translate=0). Reproduced + verified by hptw_invalid_pte_fault.S.
        .load_page_fault         (LSULoadPageFaultM),
        .store_amo_page_fault    (LSUStoreAmoPageFaultM)
    );


    // ============================================
    //                   CSR FILE
    // ============================================


    logic [1:0] csr_cmd_mem;
    logic [63:0] csr_wdata_mem;
    logic [63:0] csr_rdata_mem;
    // logic [63:0] cinst_pc;
    assign csr_cmd_mem = fun3_mem[1:0];
    assign csr_wdata_mem = fun3_mem[2] ? imm_mem : reg_rdata1_mem; 
    assign trap_mret = commit_trap_mret;
    assign trap_sret = commit_trap_sret;

    always_comb begin 
        if(inst_valid_mem)                          cinst_pc = current_pc_mem;
        else if(inst_valid_exe)                     cinst_pc = current_pc_exe;
        else if(inst_valid_id)                      cinst_pc = current_pc_id;
        else if(inst_valid_if2 & ~if_id_reg_clr_ff) cinst_pc = current_pc_if2;
        else                                        cinst_pc = current_pc_if1;
    end

    logic dbg_csr_write;
    assign dbg_csr_write = dbg_ar_en & dbg_ar_wr &
                           (dbg_ar_ad< 32'h1000);

    // exception_inflight: set when an exception is detected in MEM (exception_mem=1),
    // cleared when trap commits (trap_flush). While set, suppress csr_en to prevent
    // wrong-path instructions still flowing through EXE->MEM from writing CSR state.
    logic exception_inflight;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            exception_inflight <= 1'b0;
        // SILICON FIX (2026-06-13): the old clear was `trap`-ONLY, so a
        // non-committing exception_mem (speculative/wrong-path instr, or a
        // pipeline bubble during DM-resume) latched exception_inflight HIGH
        // forever -> csr_en suppressed -> EVERY csrw a no-op on silicon
        // (confirmed: a committed ECALL trap cleared it and csrw came back).
        // Fix: also clear on dbg_ret (a debug RESUME must not carry stale state),
        // and only SET for a VALID excepting instr (inst_valid_mem) so a
        // bubble/wrong-path exception_mem can no longer stick it.
        else if (trap || dbg_ret)               // committing trap OR debug-resume flush
            exception_inflight <= 1'b0;
        else if (exception_mem & inst_valid_mem) // set only for a real, valid exception
            exception_inflight <= 1'b1;
    end

    // csr_file csr_file_inst (
    //     .clk             (clk           ),
    //     .reset_n         (reset_n       ),
    //     .exe_mem_reg_en  (exe_mem_reg_en),
    //     .exe_mem_reg_clr (exe_mem_reg_clr),
    //     .dont_trap       (dont_trap     ),
    //     .csr_en          (core_halted ? dbg_csr_write   : csr_en_mem    ),
    //     .csr_cmd         (core_halted ? 2'b01           : csr_cmd_mem   ), // read and write csr through the debug
    //     .csr_addr        (core_halted ? dbg_ar_ad[11:0] : csr_addr_mem  ),
    //     .csr_wdata       (core_halted ? dbg_ar_do       : csr_wdata_mem ),
    //     .csr_rdata       (csr_rdata_mem ),
    //     .cinst_pc        (commit_exception_pc),
    //     .exception_i     (commit_exception),
    //     .e_code          (commit_exception_code),
    //     .timer_irq       (timer_irq     ),
    //     .external_irq    (external_irq  ), 
    //     .trap            (trap          ),
    //     .mtvec           (tvec          ),
    //     .mepc            (trap_return_pc),
    //     .misa            (misa_csr_reg),
    //     .trap_cause      (trap_cause    ),
    //     .trap_ret        (trap_ret & ~dont_trap)
    // );

    // trap_ret should now be trap_mret and trap_sret (or OR of trap_mret and trap_sret)
    csr_file csr_file_inst (
        .clk             (clk           ),
        .reset_n         (reset_n       ),
        .exe_mem_reg_en  (exe_mem_reg_en),
        .exe_mem_reg_clr (exe_mem_reg_clr),
        .dont_trap       (dont_trap     ),
        .csr_en          (core_halted ? dbg_csr_write   : (csr_en_mem & mem_wb_reg_en & ~exception_inflight)),
        .csr_cmd         (core_halted ? 2'b01           : csr_cmd_mem   ), // read and write csr through the debug
        .csr_addr        (core_halted ? dbg_ar_ad[11:0] : csr_addr_mem  ),
        .csr_wdata       (core_halted ? dbg_ar_do       : csr_wdata_mem ),
        .csr_rdata       (csr_rdata_mem ),
        .cinst_pc        (commit_exception_pc      ),
        .exception_i     (commit_exception         ),
        .e_code          (commit_exception_code    ),
        .irq_timer       (timer_irq),
        .mtime_i         (mtime_i),
        .m_external_irq  (m_external_irq),
        .s_external_irq  (s_external_irq),
        .priv_lvl        (current_priv_mode),
        .trap            (trap          ),
        .tvec            (tvec          ),
        .epc             (trap_return_pc), // EPC: Exception Program Counter
        .trap_cause      (trap_cause    ),
        .trap_mret       (trap_mret & ~dont_trap),
        .trap_sret       (trap_sret & ~dont_trap),
        .trap_mret_mem   (trap_mret_mem),
        .trap_sret_mem   (trap_sret_mem),
        .mtval_i         (commit_mtval),
        .stval_i         (stval),
        .illegal_access  (csr_illegal_access),
        .msip_out        (msip_out),
        .csr_inst        (csr_inst_mem),
        .misa            (misa_csr_reg)
        // TO BE ADDED with MMU --------------------
        ,.SATP_REGW       (SATP_REGW), 
        .STATUS_MXR      (STATUS_MXR), 
        .STATUS_SUM      (STATUS_SUM),
        .STATUS_MPRV     (STATUS_MPRV),  
        .STATUS_MPP      (STATUS_MPP), 
        .ENVCFG_PBMTE    (ENVCFG_PBMTE),   
        .ENVCFG_ADUE     (ENVCFG_ADUE),
        .PMPCFG_ARRAY_REGW(PMPCFG_ARRAY_REGW), 
        .PMPADDR_ARRAY_REGW(PMPADDR_ARRAY_REGW)
    );

    assign dbg_csr_result = csr_rdata_mem;

    `ifdef SIM_DEBUG
    // DEBUG: track CSR writes (mscratch = 0x340)
    always @(posedge clk) begin
        if (csr_en_mem & mem_wb_reg_en & ~core_halted & (csr_addr_mem == 12'h340))
            $display("CSR_DBG cyc=%0d: WRITE mscratch wdata=%h rdata=%h pc=%h inst_valid=%b", dp_cyc, csr_wdata_mem, csr_rdata_mem, current_pc_mem, inst_valid_mem);
        if (trap)
            $display("CSR_DBG cyc=%0d: TRAP pc=%h trap_pc=%h", dp_cyc, commit_exception_pc, tvec);
    end
    `endif

    // selecting result in the memory stage
    // it can be used in the exe, incase it's needed 

    logic alu_to_reg_mem;
    logic [63:0] mem_result_mux_1_o;
    assign alu_to_reg_mem = ~( jump_mem | lui_mem | csr_inst_mem);
    one_hot_mux4x1 #(
        .n(64)
    ) mem_stage_result_sel_mux (
        .sel({csr_inst_mem,lui_mem, jump_mem, alu_to_reg_mem}),
        .in0(alu_result_mem),
        .in1(pc_plus_4_mem),
        .in2(imm_mem),
        .in3(csr_rdata_mem),
        .out_(mem_result_mux_1_o)
    );

    // mul_result now writes directly to ROB, no longer goes through MEM stage
    assign result_mem     = is_atomic_mem   ? 64'b0 : mem_result_mux_1_o; // tied to 0 for AMOs
    assign rd_mem         = exe_mem_bus_o.rd;
    assign reg_write_mem  = reg_write_mem_;
    
    assign current_pc_mem = current_pc_mem_;
    assign inst_valid_mem = exe_mem_bus_o.inst_valid;
    assign inst_mem       = exe_mem_bus_o.inst;

    // ============================================================
    // PC_PROBE (2026-06-13): registered shadow of the committed-PC / redirect
    // control state, mark_debug'd so the PC-probe ILA can answer whether, under
    // free-run, committed PC stays in the loop or ESCAPES — and via which
    // redirect (branch/jump pc_sel vs trap). Real flops => survive P&R intact.
    // Sampled every core_clk. TEMPORARY (TEMPORARY_FPGA_CHANGES.md): remove the
    // ILA_PCPROBE block before a production bitstream.
`ifdef ILA_UNCSTORE
 `define PCDBG 
`else
 `define PCDBG
`endif
    `PCDBG logic [63:0] pcprobe_pc_mem_q;      // committed PC at MEM (what runs)
    `PCDBG logic [63:0] pcprobe_next_pc_q;     // redirect target chosen this cycle
    `PCDBG logic [63:0] pcprobe_pc_jump_q;     // branch/jump target (pc_jump_mem)
    `PCDBG logic        pcprobe_ivalid_mem_q;  // inst_valid_mem
    `PCDBG logic        pcprobe_pc_sel_q;      // pc_sel_mem (UNGATED branch/jump-taken)
    `PCDBG logic        pcprobe_branch_mem_q;  // branch in MEM
    `PCDBG logic        pcprobe_jump_mem_q;    // jump in MEM
    `PCDBG logic        pcprobe_trap_q;        // trap redirect
    `PCDBG logic        pcprobe_dbg_ret_q;     // debug-resume redirect
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            pcprobe_pc_mem_q     <= 64'd0;
            pcprobe_next_pc_q    <= 64'd0;
            pcprobe_pc_jump_q    <= 64'd0;
            pcprobe_ivalid_mem_q <= 1'b0;
            pcprobe_pc_sel_q     <= 1'b0;
            pcprobe_branch_mem_q <= 1'b0;
            pcprobe_jump_mem_q   <= 1'b0;
            pcprobe_trap_q       <= 1'b0;
            pcprobe_dbg_ret_q    <= 1'b0;
        end else begin
            pcprobe_pc_mem_q     <= current_pc_mem;
            pcprobe_next_pc_q    <= next_pc_if1;
            pcprobe_pc_jump_q    <= pc_jump_mem;
            pcprobe_ivalid_mem_q <= inst_valid_mem;
            pcprobe_pc_sel_q     <= pc_sel_mem;
            pcprobe_branch_mem_q <= branch_mem;
            pcprobe_jump_mem_q   <= jump_mem;
            pcprobe_trap_q       <= trap;
            pcprobe_dbg_ret_q    <= dbg_ret;
        end
    end
    // ============================================================

    // ============================================================
    // ILA-WANDER companion block (TEMPORARY — TEMPORARY_FPGA_CHANGES.md).
    // Diagnoses the silicon CONTROL-FLOW WANDER after the D-side __set_fixmap
    // fix: PC leaves the wedge (0x...80008296) and creeps through UNMAPPED VA
    // 0xffffffffe0000000 (scause=0x0d load-page-fault, regs frozen). This block
    // is PURE OBSERVATION — every signal is sampled into a mark_debug'd register
    // on core_clk. NO logic change. Remove this block + restore the .ila_bak
    // before a production bitstream.
    //
    // Three hypotheses it discriminates:
    //   (1) trap delivered to a CORRUPTED vector: watch dbg_w_trap rise, then
    //       compare dbg_w_next_pc (the redirect target driven to the PC) vs
    //       dbg_w_trap_pc (the stvec/mtvec mux output). They should be equal &
    //       == 0x809b1a48; a mismatch / 0xe0000000 = corrupted trap vector.
    //   (2) corrupted FETCH after the ld: watch dbg_w_fetch_va (corrected_pc_if1)
    //       and dbg_w_fetch_pa (current_pc_if, the ITLB-translated fetch PA) walk
    //       into 0xe0000000 with dbg_w_itlb_miss / dbg_w_sel_hptw context.
    //   (3) ROB/commit PC corruption: watch dbg_w_commit_pc (commit_exception_pc,
    //       the ROB-head PC at commit/trap) vs dbg_w_pc_mem.
    // The ld fault path: dbg_w_ld_va (mem_addr_mem_virt) + dbg_w_dtlb_miss +
    // dbg_w_load_pf + dbg_w_ecode (scause being written).
    //
    // Addresses are captured as {high tag, low 32b}: the wedge VA's low half is
    // 0x80008296, the wander VA is 0xffffffff_e0000000 (low half 0xe0000000),
    // and stvec is 0x809b1a48 — all distinguishable in the low 32 bits, with the
    // *_hi nibble giving the sign-extension / 0xffffffff_ vs 0x0_ context.
    (* mark_debug = "true" *) reg [31:0] dbg_w_fetch_va_lo;   // corrected_pc_if1[31:0]  (IF fetch VA)
    (* mark_debug = "true" *) reg [3:0]  dbg_w_fetch_va_hi;   // corrected_pc_if1[35:32]
    (* mark_debug = "true" *) reg [31:0] dbg_w_fetch_pa_lo;   // current_pc_if[31:0]     (ITLB-translated fetch PA)
    (* mark_debug = "true" *) reg [31:0] dbg_w_next_pc_lo;    // next_pc_if1[31:0]        (redirect target -> PC)
    (* mark_debug = "true" *) reg [3:0]  dbg_w_next_pc_hi;    // next_pc_if1[35:32]
    (* mark_debug = "true" *) reg [31:0] dbg_w_trap_pc_lo;    // trap_pc[31:0]            (stvec/mtvec mux output)
    (* mark_debug = "true" *) reg [31:0] dbg_w_pc_mem_lo;     // current_pc_mem[31:0]     (PC running at MEM)
    (* mark_debug = "true" *) reg [31:0] dbg_w_commit_pc_lo;  // commit_exception_pc[31:0](ROB-head PC @ commit/trap)
    (* mark_debug = "true" *) reg [31:0] dbg_w_ld_va_lo;      // mem_addr_mem_virt[31:0]   (the faulting ld data VA)
    (* mark_debug = "true" *) reg [3:0]  dbg_w_ld_va_hi;      // mem_addr_mem_virt[35:32]
    (* mark_debug = "true" *) reg [5:0]  dbg_w_ecode;         // e_code_mem (scause being written on trap)
    (* mark_debug = "true" *) reg [1:0]  dbg_w_priv;          // current_priv_mode
    (* mark_debug = "true" *) reg        dbg_w_trap;          // trap (commit-time redirect to vector)
    (* mark_debug = "true" *) reg        dbg_w_trap_ret;      // trap_ret_mem (mret/sret redirect)
    (* mark_debug = "true" *) reg        dbg_w_exc_mem;       // exception_mem (MEM-stage exception detected)
    (* mark_debug = "true" *) reg        dbg_w_ivalid_mem;    // inst_valid_mem (commit/exec valid)
    (* mark_debug = "true" *) reg        dbg_w_pc_sel_mem;    // pc_sel_mem (branch/jump-taken redirect)
    (* mark_debug = "true" *) reg        dbg_w_itlb_miss;     // ITLBMissF (I-side TLB miss -> fetch walk)
    (* mark_debug = "true" *) reg        dbg_w_dtlb_miss;     // DTLBMissM (D-side TLB miss)
    (* mark_debug = "true" *) reg        dbg_w_sel_hptw;      // sel_hptw (HPTW owns the bus)
    (* mark_debug = "true" *) reg        dbg_w_load_pf;       // LSULoadPageFaultM (load page-fault)
    (* mark_debug = "true" *) reg        dbg_w_load_af;       // LSULoadAccessFaultM (load access-fault)
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dbg_w_fetch_va_lo  <= 32'd0;
            dbg_w_fetch_va_hi  <= 4'd0;
            dbg_w_fetch_pa_lo  <= 32'd0;
            dbg_w_next_pc_lo   <= 32'd0;
            dbg_w_next_pc_hi   <= 4'd0;
            dbg_w_trap_pc_lo   <= 32'd0;
            dbg_w_pc_mem_lo    <= 32'd0;
            dbg_w_commit_pc_lo <= 32'd0;
            dbg_w_ld_va_lo     <= 32'd0;
            dbg_w_ld_va_hi     <= 4'd0;
            dbg_w_ecode        <= 6'd0;
            dbg_w_priv         <= 2'd0;
            dbg_w_trap         <= 1'b0;
            dbg_w_trap_ret     <= 1'b0;
            dbg_w_exc_mem      <= 1'b0;
            dbg_w_ivalid_mem   <= 1'b0;
            dbg_w_pc_sel_mem   <= 1'b0;
            dbg_w_itlb_miss    <= 1'b0;
            dbg_w_dtlb_miss    <= 1'b0;
            dbg_w_sel_hptw     <= 1'b0;
            dbg_w_load_pf      <= 1'b0;
            dbg_w_load_af      <= 1'b0;
        end else begin
            dbg_w_fetch_va_lo  <= corrected_pc_if1[31:0];
            dbg_w_fetch_va_hi  <= corrected_pc_if1[35:32];
            dbg_w_fetch_pa_lo  <= current_pc_if[31:0];
            dbg_w_next_pc_lo   <= next_pc_if1[31:0];
            dbg_w_next_pc_hi   <= next_pc_if1[35:32];
            dbg_w_trap_pc_lo   <= trap_pc[31:0];
            dbg_w_pc_mem_lo    <= current_pc_mem[31:0];
            dbg_w_commit_pc_lo <= commit_exception_pc[31:0];
            dbg_w_ld_va_lo     <= mem_addr_mem_virt[31:0];
            dbg_w_ld_va_hi     <= mem_addr_mem_virt[35:32];
            dbg_w_ecode        <= e_code_mem;
            dbg_w_priv         <= current_priv_mode;
            dbg_w_trap         <= trap;
            dbg_w_trap_ret     <= trap_ret_mem;
            dbg_w_exc_mem      <= exception_mem;
            dbg_w_ivalid_mem   <= inst_valid_mem;
            dbg_w_pc_sel_mem   <= pc_sel_mem;
            dbg_w_itlb_miss    <= ITLBMissF;
            dbg_w_dtlb_miss    <= DTLBMissM;
            dbg_w_sel_hptw     <= sel_hptw;
            dbg_w_load_pf      <= LSULoadPageFaultM;
            dbg_w_load_af      <= LSULoadAccessFaultM;
        end
    end
    // ============================================================

    // ============================================
    //            MEM-WB Pipeline Register
    // ============================================
    
    mem_wb_reg_t mem_wb_bus_i, mem_wb_bus_o;
    logic [63:0] alu_mem_result_wb;
    // mem_to_reg_wb already declared as output port
    logic mem_write_wb;

    assign mem_wb_bus_i = {
    // data signals 
    rd_mem, 
    result_mem,
    mem_rdata_mem,
    rob_id_mem,
    `ifdef pqc
        pqc_result_mem,
        is_montgomery_mem,
    `endif
    // control signals
    reg_write_mem,
    mem_to_reg_req_mem,
    mem_write_req_mem,
    inst_valid_mem,  // mul_ready no longer goes through WB stage
    is_atomic_mem, // Added is_atomic_mem
    mul_rd

    `ifdef tracer 
    ,pc_sel_mem,
    inst_mem, 
    rs1_mem, 
    rs2_mem, 
    reg_rdata1_mem,
    rdata2_frw_mem,
    current_pc_mem,
    mem_wdata_mem, 
    mem_addr_mem
    `endif
    
    };

    n_bit_reg_wclr #(
        .n($bits(mem_wb_reg_t))
    ) mem_wb_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(mem_wb_reg_clr),  // Only clear on trap/halt, NOT on loads/atomics
        .wen(mem_wb_reg_en),
        .data_i(mem_wb_bus_i),
        .data_o(mem_wb_bus_o)
    );
    logic [4:0] rd_wb_;
    logic       reg_write_wb_;
    // data signals 
    assign rd_wb_                   = mem_wb_bus_o.rd; 
    assign result_wb                = mem_wb_bus_o.result;
    assign mem_rdata_wb             = mem_wb_bus_o.mem_rdata;
    `ifdef pqc 
        assign pqc_result_wb        = mem_wb_bus_o.pqc_result;
        assign is_montgomery_wb     = mem_wb_bus_o.is_montgomery;
    `endif
    
    // control signals
    assign reg_write_wb_            = mem_wb_bus_o.reg_write;
    assign mem_to_reg_wb            = mem_wb_bus_o.mem_to_reg;
    assign mem_write_wb             = mem_wb_bus_o.mem_write;
    assign inst_valid_wb            = mem_wb_bus_o.inst_valid;
    assign is_atomic_wb             = mem_wb_bus_o.is_atomic; // Added
    assign mul_rd_wb                = mem_wb_bus_o.mul_rd;
    assign rob_id_wb                = mem_wb_bus_o.rob_id;

    `ifdef tracer 
    assign pc_sel_wb                = mem_wb_bus_o.pc_sel;
    assign inst_wb                  = mem_wb_bus_o.inst;
    assign rs1_wb                   = mem_wb_bus_o.rs1;
    assign rs2_wb                   = mem_wb_bus_o.rs2;
    assign reg_rdata1_wb            = mem_wb_bus_o.reg_rdata1;
    assign reg_rdata2_wb            = mem_wb_bus_o.reg_rdata2;
    assign current_pc_wb            = mem_wb_bus_o.current_pc;
    assign mem_wdata_wb             = mem_wb_bus_o.mem_wdata;
    assign mem_addr_wb              = mem_wb_bus_o.mem_addr;
    `endif


    // ============================================
    //                Write Back Stage 
    // ============================================


    assign reg_wdata_wb =  
    `ifdef pqc
                          is_montgomery_wb ? pqc_result_wb: 
    `endif
                          result_wb; 
    assign rd_wb        = rd_wb_;
    assign reg_write_wb = reg_write_wb_;



    // ============================================
    //                Reordering Buffer
    // ============================================


    `ifdef tracer
        wire [31:0] commit_inst;
        wire [63:0] commit_rdata1, commit_rdata2;
        wire [4:0]  commit_rs1, commit_rs2;
        wire [63:0] commit_pc;
    `endif

    logic rob_insert_id;// only valid AND fresh instructions are sent to the rob
    assign rob_insert_id = inst_valid_id & ~id_exe_reg_clr & id_exe_reg_en;
    rob #(
        .DEPTH(ROB_DEPTH)
    ) rob_inst (
        .clk            (clk            ),
        .reset_n        (reset_n        ),
        .valid_id       (rob_insert_id  ),
        .rd_id          (rd_id          ),
        .pc_id          (current_pc_id  ),
        .reg_write_id   (reg_write_id   ),
        .is_store_id    (mem_write_id   ),
        .is_atomic_id   (is_atomic_id   ),
        .next_rob_id    (next_rob_id    ),
`ifdef tracer
        .inst_id        (inst_id        ),
        .reg_rdata1_wb  (reg_rdata1_wb  ),
        .reg_rdata2_wb  (reg_rdata2_wb  ),
        .rs1_wb         (rs1_wb         ),
        .rs2_wb         (rs2_wb         ),
`endif
        .rob_stall      (rob_stall      ),
        .rob_empty      (rob_empty      ),
        .pc_sel_mem     (pc_sel_mem     ),
        .trap_mret_mem  (trap_mret_mem  ),
        .trap_sret_mem  (trap_sret_mem  ),
        .rob_id_mem     (rob_id_mem     ),
        .next_pc_mem    (pc_jump_mem    ),
        .exception_mem  (exception_mem  ),
        .exception_code_mem(exception_mem ? e_code_mem : 6'd0),
        .mtval_mem      (exception_mem ? mtval : 64'd0),
        
        .complete_wb    (inst_valid_wb & ~mem_to_reg_wb & ~mem_write_wb & ~is_atomic_wb),
        .rob_id_wb      (rob_id_wb      ),
        .rd_data_wb     (reg_wdata_wb   ),

        .lsu_complete   (lsu_rob_complete_mem),
        .lsu_rob_id     (lsu_rob_id_mem ),
        .lsu_st_rob_id  (lsu_st_rob_id_mem),
        .lsu_rd_data    (lsu_rob_data_mem ),
        .lsu_rob_stall  (lsu_rob_stall),
        .lsu_st_comp_valid(lsu_st_comp_valid),

        // AMO: flip is_store on ROB entry
        .lsu_amo_set_store(lsu_amo_set_store),
        .lsu_amo_rob_id   (lsu_amo_rob_id),

        .mul_complete   (mul_ready      ),
        .mul_rob_id     (mul_rob_id     ),
        .mul_rd_data    (mul_result_mem ),

        .div_complete   (div_ready),
        .div_rob_id     (div_rob_id),
        .div_rd_data    (div_result),
        .trap_flush     (trap),
        .sfencevmaM     (sfencevmaM),
        .fenceiM        (fenceiM),

        .commit_reg     (commit_reg     ),
        .commit_rob_id  (commit_rob_id  ),
        .commit_rd      (commit_rd      ),
        .commit_data    (commit_data    ),
        .commit_store   (commit_store   ),
        .commit_is_atomic(), // unused at data_path level
`ifdef tracer
        .commit_inst    (commit_inst    ),
        .commit_rdata1  (commit_rdata1  ),
        .commit_rdata2  (commit_rdata2  ),
        .commit_rs1     (commit_rs1     ),
        .commit_rs2     (commit_rs2     ),
        .commit_pc      (commit_pc      ),

`endif
        .commit_pc_select(commit_pc_select), // TODO: not needed 
        .commit_trap_mret(commit_trap_mret),
        .commit_trap_sret(commit_trap_sret),
        .commit_next_pc (commit_next_pc ),   // TODO: needed for exceptions 
        .commit_exception(commit_exception),
        .commit_exception_code(commit_exception_code),
        .commit_exception_pc(commit_exception_pc),
        .commit_mtval   (commit_mtval),
        .rs1_rob_id     (rs1_rob_id  ),
        .rs2_rob_id     (rs2_rob_id  ),
        .rob_rs1_ready  (rob_rs1_ready  ),
        .rob_rs2_ready  (rob_rs2_ready  ),
        .rob_rs1_data   (rob_rs1_data   ),
        .rob_rs2_data   (rob_rs2_data   ),
        .flush_reg_id   (flush_reg_id   ),
        .flush_rst      (flush_rst      ),
        .rob_head_o          (rob_head          ),
        .rob_n_o             (rob_n             ),
        .rob_head_is_store_o (rob_head_is_store ),
        .lsu_st_direct_valid (lsu_st_direct_valid)
    );

    // exceptions signals can be added here TODO:
    // .rob_flush_rob_id_i(6'b0), // tied to 0 as it's unused
    // lsu_inst instantiation...

// data and pc changed to 64 bits
    `ifdef tracer
        assign rvfi_insn      = commit_inst;
        assign rvfi_rs1_addr  = commit_rs1;
        assign rvfi_rs2_addr  = commit_rs2;
        assign rvfi_rd_addr   = commit_rd;
        assign rvfi_rs1_rdata = commit_rdata1;
        assign rvfi_rs2_rdata = commit_rdata2;
        assign rvfi_rd_wdata  = commit_data;
        assign rvfi_pc_rdata  = commit_pc;
        assign rvfi_pc_wdata  = pc_sel_wb ? current_pc_if1 : current_pc_mem;
        assign rvfi_mem_addr  = 63'd0;
        assign rvfi_mem_rdata = 63'd0;
        assign rvfi_mem_wdata = 63'd0;
        assign rvfi_valid     = commit_reg & ~commit_trap_mret & ~commit_trap_sret;
    `endif

    // ============================================
    //         Outputs to Top Level (I-Cache Control)
    // ============================================
    assign SATP_REGW_o         = SATP_REGW;
    assign current_priv_mode_o = current_priv_mode;
    assign ITLBMissF_o         = ITLBMissF;
    assign hptw_stall_o        = hptw_stall;

`ifdef HPTWPROBE
    // Drive the raw HPTWPROBE nets out to soc_top (capture happens there).
    assign dbg_hp_dtlbmiss   = DTLBMissM;
    assign dbg_hp_itlbmiss   = ITLBMissF;
    assign dbg_hp_dtlbwrite  = DTLBWriteM;
    assign dbg_hp_itlbwrite  = ITLBWriteF;
    assign dbg_hp_lsva       = mem_addr_mem_virt;
    assign dbg_hp_pte        = PTE;
    assign dbg_hp_pagetype   = PageType;
    assign dbg_hp_wstate     = hptw_walker_state;
    assign dbg_hp_selhptw    = sel_hptw;
    assign dbg_hp_dtlbwalk   = hptw_dtlb_walk;
    assign dbg_hp_hptwrw     = hptw_rw_probe;
    assign dbg_hp_rd_gated   = dcache_rd_gated;
    assign dbg_hp_wr_gated   = dcache_wr_gated;
    assign dbg_hp_cpu_accept = dcache_cpu_accept_o;
    assign dbg_hp_dcache_ack = dcache_ack_o;
    assign dbg_hp_rd_accepted= hptw_rd_accepted_q;
    assign dbg_hp_own_ack    = hptw_own_ack;
    assign dbg_hp_bus_stall  = hptw_bus_stall_input;
`endif

`ifdef COREPROBE
    // Drive the raw COREPROBE pipeline/trap nets out to soc_top (capture there).
    assign dbg_c_pc_if       = current_pc_if;
    assign dbg_c_iv_if2      = inst_valid_if2;
    assign dbg_c_iv_id       = inst_valid_id;
    assign dbg_c_iv_exe      = inst_valid_exe;
    assign dbg_c_iv_mem      = inst_valid_mem;
    assign dbg_c_iv_wb       = inst_valid_wb;
    assign dbg_c_rob_stall   = rob_stall;
    assign dbg_c_rob_stall_id= rob_stall_id;
    assign dbg_c_rob_empty   = rob_empty;
    assign dbg_c_lsu_stall   = lsu_stall;
    assign dbg_c_atomic_stall= atomic_unit_stall;
    assign dbg_c_flush_div   = flush_div;
    assign dbg_c_commit_reg  = commit_reg;
    assign dbg_c_commit_store= commit_store;
    assign dbg_c_cmt_exc     = commit_exception;
    assign dbg_c_cmt_exc_code= commit_exception_code;
    assign dbg_c_cmt_pc_sel  = commit_pc_select;
    assign dbg_c_cmt_mret    = commit_trap_mret;
    assign dbg_c_cmt_sret    = commit_trap_sret;
    assign dbg_c_exc_inflight= exception_inflight;
    assign dbg_c_rob_head    = rob_head;
    assign dbg_c_next_rob_id = next_rob_id;
    assign dbg_c_rob_n       = rob_n;
    assign dbg_c_cmt_exc_pc  = commit_exception_pc;
    assign dbg_c_cmt_next_pc = commit_next_pc;
`endif

endmodule