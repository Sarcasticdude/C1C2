`ifndef ROB_ID_W
    `define ROB_ID_W 5
`endif
import riscv_types::*;

// ---- ILA_UNCSTORE debug attribute (moved here: it was declared
// AFTER its first use, which is illegal for a preprocessor `define) ----
 `define UCDBG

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
`ifdef BP_PLUMB
    output logic bp_redirect_mem,   // MEM mispredict -> control_unit branch_hazard
`endif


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
    // I$ core port: request from the fetch unit (ifu), response from the I$ in rv64imac_top
    output logic        icache_req,
    output logic [11:0] icache_nextset,   // ifu_v2b stage A index (I$ PIPE mode)
    output logic [31:0] icache_pa,        // fetch step 3: stage C physical address
    input  logic        icache_cstall,    // fetch step 3: I$ CacheStall
    input  logic        icache_accept,
    input  logic        icache_ack,
    input  logic [31:0] icache_rdata,
    output logic        icache_stall_pc,
    output logic        trap_ret_delay,
    output logic        ifu_icache_inval,     // extra I$ invalidate from the fetch unit (v2a; 0 in v1)
    // FIX #1b: icache refill give-up / AXI bus-error on the delivered
    // fetch (inport_error_o was unconnected). Routed into the instruction-access-
    // fault so a give-up (zeroed/stale instruction, 45.png) faults cleanly instead
    // of derailing on corrupt opcode. Bound via .* from rv64imac_top.
    input logic        icache_fetch_err_i,
    input logic [31:0] icache_fetch_err_addr_i,   // C-2: address of the line that errored

    // timer interrupt from the clint
    input logic timer_irq,
    input logic [63:0] mtime_i,   // CLINT mtime for the time CSR (rdtime)
    input logic m_external_irq,
    input logic s_external_irq,
    input logic msip_out,

    output logic trap,
    output logic trap_ret_mem,
    output logic sfencevmaM,
    output logic satp_wr_mem,      // CSR op on satp in MEM: treated as a fetch barrier (refetch pc+4)
`ifdef BARE_PMP_EXE
    output logic csr_bar_mem,      // write to mstatus / pmpcfg / pmpaddr in MEM: refetch barrier
`endif
    output logic fenceiM,
    output logic fencei_icache_reinval,  // I$ invalidate on the fence.i drain's last stalled cycle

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
        input  logic halt_drain,      // debug halt request pending: stop dispatch (core_dbg_fsm DRAIN_HALT)
        output logic core_quiet,      // nothing dispatched is unretired: the hart may halt (DEFECT_LOG F11)
        input  logic core_running,
    output logic is_montgomery_exe,
    output logic rob_stall_id,
    output logic mem_to_reg_wb,
    output logic is_atomic_wb,
    output logic rst_rs1_valid,
    output logic rst_rs2_valid,

    // ROB ID signals for WB forwarding guard (needed by forwarding unit)
    output logic [`ROB_ID_W-1:0] rs1_rob_id,
    output logic [`ROB_ID_W-1:0] rs2_rob_id,
    output logic [`ROB_ID_W-1:0] rob_id_wb,

    // PORTS FOR I-CACHE CONTROL
    output logic [63:0] SATP_REGW_o,          // Expose SATP
    output logic [1:0]  current_priv_mode_o,  // Expose Privilege Level
    output logic        ITLBMissF_o,          // Expose ITLB Miss status
    output logic        hptw_stall_o,         // Expose Page Walker Stall

    // PMU observation inputs from rv64imac_top (docs/PERF_COUNTERS.md)
    output logic        icache_stall,         // fetch freeze term (from the ifu)
    input  logic [4:0]  ic_perf,              // I$ {CacheMiss, CacheAccess, CacheStall, refill req, 0}
    input  logic [1:0]  ic_axi_perf,          // I-side AXI {AR handshake, last-R handshake}
    input  logic [5:0]  pmu_haz,              // control_unit hazard terms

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
        logic [63:0] pc_plus_4_id, pc_plus_4_exe, pc_plus_4_mem,pc_plus_4_wb;
        logic [63:0] corrected_pc_if1, corrected_pc_if2;
        logic  fencei_l1_pulse;   // moved forward (VCS: used before declaration)
        wire  fencei_l1_busy;   // moved forward (VCS: used before declaration)
        // VCS-XZ-FIX: forward-declare signals whose first USE precedes their
        // declaration (same class as hptw_pcspill below). Verilator and Vivado resolve these by
        // whole-file elaboration; VCS creates an implicit 1-bit undriven net at the use site.
        bit          sel_hptw;             // HPTW owns the bus
`ifdef SELHPTW_Q
        logic        sel_hptw_qi, sel_hptw_qd;   // registered copies of sel_hptw (I / D VA selects)
`endif
`ifdef ITLB_VA_NOPRIV
        logic [63:0] itlb_va;                    // I-TLB lookup VA (no privilege term)
`endif
        logic        if_fault_pending_q;   // IFAULT_DELIVER_FIX
        logic        ifu_walk_inhibit, ifu_iwalk_start;   // fetch unit (ifu) <-> I-walk start; declared before first use (VCS)
        logic        hptw_flushw;                         // HPTW FlushW (walker reset)
        logic        hptw_iwalk_accept;                   // HPTW accepted an I-side walk this cycle (hptw.IWalkAcceptF)
        logic        ifu_fencei_busy;                     // fence.i D$ drain in progress (fencei_drain_busy_q), a fetch barrier
        logic        immu_pma_af, immu_pmp_af;            // I-MMU age-separated fault terms (fetch step 3)
        // Whole-ROB/RST flush: a committed trap, or a debug resume. A halt request drains the ROB before the
        // hart halts (core_dbg_fsm DRAIN_HALT, DEFECT_LOG F11), so after such a halt this flush finds the ROB
        // empty. It matters for the other halt kinds: a forced (wedge) halt, ebreak and single-step, where
        // the resume restarts at dpc and an entry left in the ROB (e.g. an excepting one) must not commit.
        wire         rob_flush_all = trap | dbg_ret;
        logic [63:0] mem_addr;             // MEM-stage address (64 bits)
        // VCS-XZ-FIX: forward-declare hptw_pcspill before its first use at the I-MMU
        // instantiation. Declared only at its assignment (after first use), VCS creates an
        // implicit 1-bit UNDRIVEN net at the use site per the LRM and ignores the later
        // `wire [63:0]`, so the I-MMU/HPTW VAdr read high-Z from reset and looped on
        // InstrAccessFault. Vivado's whole-file elaboration masked it.
        logic [63:0] hptw_pcspill;
        logic [63:0] pc_jump_exe, pc_jump_mem;
`ifdef BP_PLUMB
        // Branch prediction plumbing (docs/BRANCH_PREDICTOR_PLAN.md, Phase 1). The fetch-stage
        // prediction travels with the instruction; the target is compared in EXE (registered) and
        // the outcome decided in MEM. Only a MISPREDICT redirects fetch and flushes younger work.
        logic        pred_taken_exe, pred_taken_mem, pred_tgt_mismatch_mem;
        logic [63:0] pred_target_exe;
        logic [63:0] bp_redir_target_mem;
`ifdef BP_BHT
        logic        bht_upd_v;     // conditional branch resolved in MEM, once per instruction
`endif
`ifdef BP_BTB
        logic        btb_upd_v;     // indirect jump (not a return) mispredicted in MEM, once per instruction
`endif
`endif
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
        // logic trap_ret_id, trap_ret_exe;
    
    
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
        // logic [4:0] mul_rd;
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
        logic [63:0] commit_seq_next_pc;   // retiring instr's pc+2/pc+4 (compression-aware)
        logic [63:0] commit_mtval;
        // ROB instruction-commit boundary (head valid & retiring).
        logic        rob_head_commit;
        // csr_file's real "this trap is an interrupt" flag.
        logic        is_interrupt_w;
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
        // Fetch Stage 1
        // ============================================
     
        // pc adder (accomodated for 64 bits [tvec, trap_pc_tmp..])
        // hw048: ILA visibility — exception_mem fires on memory-stage trap
        logic exception_mem;
        // inst_valid_mem-gated branch/jump redirect (see no_jump below)
        logic pc_sel_mem_v;

        assign trap_base_pc = { tvec[63:2], 2'b00 };
         // Asynchronous interrupts set pc to BASE+4×cause (ref: c3.1 pg40)
        // the vectored 4*cause offset
        // applies ONLY to interrupts. The old `~commit_exception` proxy is the ROB-head
        // exception bit, unrelated to whether THIS cycle's trap is an interrupt — on an
        // interrupt+exception collision it wrongly routed the interrupt to BASE. Use the
        // real is_interrupt_w (= csr_file take_interrupt) instead.
`ifdef TRAP_VEC_SPLIT
        // TRAP_VEC_SPLIT (2026-10-15): cause << 2 is at most 252, so only the low 8 bits add; the carry
        // selects tvec[63:8] or csr_file's tvec_hi_inc (adders on the CSR flops). Removes the 64-bit
        // carry chain after trap_to_s_mode (fo 87) on the commit -> trap-PC -> fetch-PC path.
        logic [55:0] tvec_hi_inc;
        wire  [8:0]  trap_vec_lo = {1'b0, tvec[7:2], 2'b00} + {1'b0, trap_cause, 2'b00};
        assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && is_interrupt_w)
                            ? {(trap_vec_lo[8] ? tvec_hi_inc : tvec[63:8]), trap_vec_lo[7:0]} : {1'b0,trap_base_pc};
`ifndef SYNTHESIS
        a_trap_vec_split: assert property (@(posedge clk) disable iff (!reset_n)
            trap_pc_tmp == ((tvec[1:0] == 2'b01 && is_interrupt_w) ? (trap_base_pc + (trap_cause << 2)) : trap_base_pc));
`endif
`else
        assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && is_interrupt_w) ? (trap_base_pc + (trap_cause << 2)) : {1'b0,trap_base_pc};
`endif
`ifdef TRAP_PC_PRE
        logic [63:0] trap_pc_pre;
        assign trap_pc      = trap_pc_pre;
`ifndef SYNTHESIS
        a_trap_pc_pre: assert property (@(posedge clk) disable iff (!reset_n) trap_pc_pre == trap_pc_tmp[63:0]);
`endif
`else
        assign trap_pc      = trap_pc_tmp[63:0];
`endif
    
        // pc_sel_mem (branch/jump taken, from branch_controller) is NOT gated by inst_valid_mem
        // at its source, unlike sfencevmaM/fenceiM and illegal_inst_mem. A stale branch/jump can
        // sit in the EXE/MEM pipeline register with branch_mem/jump_mem still asserted while
        // inst_valid_mem is low (e.g. during a multi-cycle uncached-store stall), re-firing
        // pc_sel_mem every cycle and force-redirecting the PC. Gate it by inst_valid_mem to
        // mirror the fence redirects. Silicon-only: functional sim does not hold a stale branch
        // in MEM long enough to expose the re-fire.
        // pc_sel_mem_v is a renamed alias of the UNGATED pc_sel_mem: the gate described above is not
        // applied (DEFECT_LOG F12, review finding, not reproduced). Both front ends redirect on this level.
        assign pc_sel_mem_v = pc_sel_mem;

        assign trap_ret_mem = trap_mret_mem | trap_sret_mem;



        //==============================================
        // IMMU
        //==============================================

        //csr_file signals
        bit [63 : 0] SATP_REGW;
        logic csr_int_pending;   // csr_file: an interrupt would be taken at the next boundary
`ifdef LSUDQ
`ifndef LSULQ
        `error "LSUDQ (lsudq.sv) builds on the LSULQ hooks: define LSULQ too."
`endif
`endif
`ifdef LSUDQ_CQ
`ifndef LSUDQ
        `error "LSUDQ_CQ (committed store queue) is part of lsudq.sv: define LSUDQ too."
`endif
`endif
`ifdef LSULQ
        // lsulq (load request queue) <-> data_path: queued load on the D$ port / queue
        // non-empty / MEM-stage access is cacheable (bare-mode PMA).
        logic lsulq_bg_req, lsulq_busy, lsulq_cacheable;
        logic lsulq_exc_mem;   // exception in MEM, excluding the CSR illegal-access term
`ifdef LSUDQ_CQ
        // LSUDQ_CQ: LQ + speculative stores empty (interrupt boundary) / committed stores
        // still to be written (CSRs wait for them too)
        logic lsulq_spec_drained, lsulq_cq_busy;
`endif
        // Interrupt liveness (merged 2026-10-13 with perf/fetch-pipeline): an interrupt is taken
        // only at a commit with the load queue / speculative stores empty (int_committed_busy).
        // The old front end left fetch bubbles that let the queue drain; ifu_v2b keeps a load
        // loop's queue full forever (lsuq l6_irqlive: 2 of 20 timer interrupts in 200k loops).
        // While an interrupt is pending, dispatch nothing until the queue is empty. Safe: queued
        // entries drain without new dispatch. Registered pending flag: off the CSR -> stall
        // path at 100 MHz; one extra stall cycle after the trap at most.
        logic int_pend_q;
        always_ff @(posedge clk or negedge reset_n)
            if (!reset_n) int_pend_q <= 1'b0;
            else          int_pend_q <= csr_int_pending;
        wire  int_drain_stall = int_pend_q & lsulq_busy;
`ifdef LSULQ_SV39
        logic        lsulq_en_w;   // MEM load may be queued (Bare, or Sv39 pre-check passed)
        logic [63:0] lsulq_pa_w;   // its PHYSICAL address
`endif
`endif
        bit STATUS_MXR;
        bit STATUS_SUM;
        bit STATUS_TW;   // mstatus.TW
        bit STATUS_TSR;  // mstatus.TSR
        bit STATUS_TVM;  // mstatus.TVM
        bit STATUS_MPRV;
        bit [1 : 0] STATUS_MPP; 
        bit STATUS_SPP;
        bit ENVCFG_PBMTE;   
        bit ENVCFG_ADUE;
        bit TLBFlush;
        bit Exec_to_mem_prev;
        bit ITLBMissOrUpdateAF;
        bit ITLBMissF;
        bit InstrUpdateAF;
        var logic [7 : 0] PMPCFG_ARRAY_REGW [P.PMP_ENTRIES-1 : 0];
        var logic [53 : 0] PMPADDR_ARRAY_REGW [P.PMP_ENTRIES-1 : 0];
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

        // sfencevmaM is driven from the MEM-stage pipeline register (see below).
        // TLBFlush MUST be a true single-cycle pulse. A `sfencevmaM & ~Exec_to_mem_prev` form
        // does not pulse when the pipeline stalls: during a `sd -> sfence.vma -> ld` the sd/ld
        // takes a DTLB miss and the HPTW walks, so the sfence sits in MEM with sfencevmaM high
        // and TLBFlush stayed high continuously. When the HPTW asserted DTLBWriteM the held-high
        // TLBFlush forced the new entry's valid bit to 0, the write never satisfied the re-lookup
        // and the walker re-walked forever. Fix: edge-detect into a self-clearing one-shot.
        logic sfencevmaM_pure;            // pure SFENCE.VMA (TLB flush only); assigned next to sfencevmaM
        logic sfencevma_seen_q;
        always_ff @(posedge clk or negedge reset_n)
            if (!reset_n)            sfencevma_seen_q <= 1'b0;
            else if (~sfencevmaM_pure) sfencevma_seen_q <= 1'b0; // re-arm when sfence leaves MEM
            else if (TLBFlush)       sfencevma_seen_q <= 1'b1; // latch: pulse consumed
  `define SFENCE_REQ sfencevmaM_pure
        assign TLBFlush = `SFENCE_REQ & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF; // FIXED one-shot
        // ORIGINAL BUGGY form (DO NOT use): assign TLBFlush = sfencevmaM & ~Exec_to_mem_prev;



        // I-MMU privilege. Baseline: the committed privilege, unmodified.
        // The mret M->{S,U} trap-return privilege-vs-fetch race and the
        // look-ahead that used to mask it are recorded in docs/FETCH_MMU_REWORK_PLAN.md (D2/I2).
        // That look-ahead was removed: it never shipped and did not fix the boot.
        logic [1:0] immu_priv_eff;
        logic [1:0] immu_priv_pretrap;
        logic [1:0] immu_priv_base;
        assign immu_priv_base = current_priv_mode;

        // sret redirects at MEM, but priv changes only when the sret commits. For sret S->U the
        // first user fetches were translated as S, and S may not execute U pages -> ITLB page
        // fault on the user entry point, and the sret never committed. Present the return
        // privilege U to the I-MMU from the MEM-stage redirect until the sret commits, or until
        // any trap supersedes it. ACT U-mode tests enter U via mret, so this was not covered.
        wire  sret_to_user = trap_sret_mem & inst_valid_mem & (current_priv_mode == 2'b01) & ~STATUS_SPP;
        logic sret_priv_settle_q;
        always_ff @(posedge clk or negedge reset_n) begin
            if (!reset_n)                          sret_priv_settle_q <= 1'b0;
            else if (trap | commit_trap_sret)      sret_priv_settle_q <= 1'b0;
            else if (sret_to_user)                 sret_priv_settle_q <= 1'b1;
        end
        assign immu_priv_pretrap = (sret_to_user | sret_priv_settle_q) ? 2'b00 : immu_priv_base;

        assign immu_priv_eff = immu_priv_pretrap;

        mmu #(.P(P), .TLB_ENTRIES(P.ITLB_ENTRIES), .IMMU(1))
    //These are defined inside CSR
        immu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
            .PrivilegeModeW(immu_priv_eff), .DisableTranslation(1'b0),
            // Use the stable I-walk VA while the HPTW is filling the ITLB so the
            // tlbcam writes the entry under the SAME VPN the walk translated
            // (see iptw_vaddr_stable / hptw_pcspill below). When not walking,
            // VAdr is the live fetch PC so TLB-hit fetches see zero latency.
            .VAdr({2'b00, hptw_pcspill}),
`ifdef DTLB_VA_CORE
`ifdef ITLB_VA_NOPRIV
            .VAdrTLB({2'b00, itlb_va}),        // ITLB_VA_NOPRIV: no privilege term in front of the I-TLB CAM
`else
            .VAdrTLB({2'b00, hptw_pcspill}),   // I-side unchanged
`endif
`endif
            .Size(2'b10),
            .PTE(PTE),  //From hptw
            .PageTypeWriteVal(PageType),    //From hptw
            .TLBWrite(ITLBWriteF),  //From hptw
            .TLBFlush(TLBFlush),    
            .PhysicalAddress(current_pc_if),
            .TLBMiss(ITLBMissF),
            .Cacheable(), .Idempotent(), .SelTIM(),
            .PMAInstrAccessFaultRawF(immu_pma_af), .PMPInstrAccessFaultRawF(immu_pmp_af),
            .InstrAccessFaultF(instr_access_fault_if), .LoadAccessFaultM(), .StoreAmoAccessFaultM(),
            .InstrPageFaultF(instr_page_fault_if), .LoadPageFaultM(), .StoreAmoPageFaultM(),
            .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
            .UpdateDA(), .CMOpM(4'b0),
            .AtomicAccessM(1'b0),.ExecuteAccessF(1'b1), .WriteAccessM(1'b0), .ReadAccessM(1'b0),
            .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW
            );
        
        
            assign ITLBMissOrUpdateAF = (ITLBMissF | (P.SVADU_SUPPORTED & InstrUpdateAF)) & ~ifu_walk_inhibit;
            assign final_instr_pf_if = instr_page_fault_if | hptw_instr_page_fault;
            assign final_instr_af_if = instr_access_fault_if | hptw_instr_access_fault | icache_fetch_err_i;





        // Instruction fetch
        logic [63:0] iptw_vaddr_stable;
        if2_id_reg_t if2_id_bus_i, if2_id_bus_o;
        // Signals of the original front end that ifu_v2b does not have, still read by the team's
        // pipeline controller, PMU, cosim and CSR witness logic: tied here (constant-folded in synthesis).
        // ifu_v2b never freezes the pipeline (back-pressure stops only its aligner) and needs no delayed
        // IF2/ID clears (FETCH_V2_SPEC §3.5); the access-fault witness CSRs 0xFC1-0xFC4 read 0.
        // Removing the consumers belongs to the stall-network rework (FMAX_STUDY.md §4).
        logic        if_id_reg_clr_ff, if2_id_flush_active;
        logic [63:0] iafw_addrs_w, iafw_terms_w, iafw_lterm_w, iafw_xterm_w;
        assign icache_stall        = 1'b0;
        assign icache_stall_pc     = 1'b0;
        assign if_id_reg_clr_ff    = 1'b0;
        assign if2_id_flush_active = 1'b0;
        assign {iafw_addrs_w, iafw_terms_w, iafw_lterm_w, iafw_xterm_w} = '0;
        wire   _unused_fetch = &{1'b0, icache_accept, icache_fetch_err_addr_i};
        // fetch unit: ifu_v2b (docs/FETCH_V2_SPEC.md §4). The original front end (ifu_v1) and the
        // step-2 front end (ifu_v2a) are in git history (perf/fetch-pipeline, before step 4).
        // An I-side walk the walker actually accepts this cycle, reported by the walker itself (a trap or
        // debug halt resets it in that cycle, FlushW). Feeds only the fetch unit's walk record (a register),
        // so it does not close the trap -> walk-permission -> trap loop (ifu_walk_inhibit stays free of it).
        assign ifu_iwalk_start = hptw_iwalk_accept;
        ifu_v2b ifu_inst (        // pipelined I$ lookup on the CVW I$ (cvw_icache_wrap PIPE=1)
            .clk                    (clk),
            .reset_n                (reset_n),
            .core_running           (core_running),
            .core_halted            (core_halted),
            .dbg_ret                (dbg_ret),
            .dpc                    (dpc),
            .trap                   (trap),
            .trap_pc                (trap_pc),
            .trap_ret_mem           (trap_ret_mem),
            .trap_return_pc         (trap_return_pc),
            .xret_commit            (commit_trap_mret | commit_trap_sret),
            .fencei_busy            (ifu_fencei_busy),
            .sfencevmaM             (sfencevmaM),
            .satp_wr_mem            (satp_wr_mem),
`ifdef BARE_PMP_EXE
            .csr_bar_mem            (csr_bar_mem),
`endif
            .fenceiM                (fenceiM),
            .pc_plus_4_mem          (pc_plus_4_mem),
`ifdef BP_PLUMB
            .pc_sel_mem_v           (bp_redirect_mem),      // mispredict, not "taken"
            .pc_jump_mem            (bp_redir_target_mem),  // actual target, or pc+4 if not taken
`ifdef BP_RAS
            .ras_restore_ptr        (exe_mem_bus_o.ras_ptr),   // applied on a mispredict redirect
`endif
`ifdef BP_BTB
            .btb_upd_v              (btb_upd_v),
            .btb_upd_pc             (current_pc_mem),
            .btb_upd_tgt            (pc_jump_mem),
`endif
`ifdef BP_BHT
            .bht_upd_v              (bht_upd_v),
            .bht_upd_pc             (current_pc_mem),
            .bht_upd_taken          (pc_sel_mem),
`endif
`else
            .pc_sel_mem_v           (pc_sel_mem_v),
            .pc_jump_mem            (pc_jump_mem),
`endif
            .if_id_reg_en           (if_id_reg_en),
            .if_id_reg_clr          (if_id_reg_clr),
            .misa_csr_reg           (misa_csr_reg),
            .current_pc_if          (current_pc_if),
            .ITLBMissF_o            (ITLBMissF_o),
            .instr_page_fault_if    (instr_page_fault_if),
            .immu_pma_af            (immu_pma_af),
            .immu_pmp_af            (immu_pmp_af),
            .hptw_instr_page_fault  (hptw_instr_page_fault),
            .hptw_instr_access_fault(hptw_instr_access_fault),
            .sel_hptw               (sel_hptw),
            .iptw_vaddr_stable      (iptw_vaddr_stable),
            .iwalk_start            (ifu_iwalk_start),
            .ifu_walk_inhibit       (ifu_walk_inhibit),
            .icache_req             (icache_req),
            .icache_nextset         (icache_nextset),
            .icache_pa              (icache_pa),
            .icache_cstall          (icache_cstall),
            .icache_ack             (icache_ack),
            .icache_rdata           (icache_rdata),
            .icache_fetch_err_i     (icache_fetch_err_i),
            .ifu_icache_inval       (ifu_icache_inval),
            .trap_ret_delay         (trap_ret_delay),
            .next_pc_if1            (next_pc_if1),
            .current_pc_if1         (current_pc_if1),
            .corrected_pc_if1       (corrected_pc_if1),
            .current_pc_if2         (current_pc_if2),
            .corrected_pc_if2       (corrected_pc_if2),
            .inst_if2_uncomp        (inst_if2_uncomp),
            .is_comp_if2            (is_comp_if2),
            .inst_valid_if2         (inst_valid_if2),
            .if2_id_bus_i           (if2_id_bus_i),
            .prv_fetch_busy         (prv_fetch_busy),
            .if_fault_pending_q     (if_fault_pending_q)
        );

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
        bit instr_fhi_id;
       
        assign instr_af_id    = if2_id_bus_o.final_instr_af;
        assign instr_pf_id    = if2_id_bus_o.final_instr_pf; 
        assign instr_fhi_id   = if2_id_bus_o.final_instr_fhi;
        assign current_pc_id  = if2_id_bus_o.current_pc;
        assign pc_plus_4_id   = if2_id_bus_o.pc_plus_4;
        assign inst_id        = if2_id_bus_o.inst;
        assign inst_valid_id  = if2_id_bus_o.inst_valid;
    
        // // Track if instruction is fresh (just loaded) or stale (held from stall)
        // // This prevents re-allocating the same instruction to ROB multiple times
        // logic if_id_reg_en_prev;
        // logic inst_is_fresh_id;
    
        // always_ff @(posedge clk, negedge reset_n) begin
        // if (~reset_n) begin
        // if_id_reg_en_prev <= 1'b0;
        // end else begin
        // if_id_reg_en_prev <= if_id_reg_en;
        // end
        // end
    
        // // Instruction is fresh if IF-ID register was enabled in previous cycle
        // // This means a new instruction was loaded, not held
        // assign inst_is_fresh_id = if_id_reg_en_prev | if_id_reg_clr | if_id_reg_clr_ff;
    
        // ============================================
        // Decode Stage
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
        // Zicsr: only CSRRS/CSRRC (fun3[1]=1) skip the write when rs1=x0, and only CSRRSI/CSRRCI
        // when uimm=0. CSRRW/CSRRWI always write — `csrw satp, zero` must clear satp.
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
        // mret below M, and sret in U (or in S with TSR=1),
        // are illegal instructions. Decode them as illegal in ID and keep trap_*ret_id low, so
        // the MEM-stage xRET redirect (epc = trap_mret_mem ? mepc : sepc) cannot fire for them.
        // Before: ACT S-00 `mret` in S-mode at 0x80002d38 redirected to mepc (0x80002d14) ahead
        // of its illegal-instruction trap (Sail: scause=2, stval=0x30200073, sepc=0x80002d38).
        wire xret_priv_illegal_id = (mret_inst_id & (current_priv_mode != 2'b11))
                                  | (sret_inst_id & ((current_priv_mode == 2'b00) |
                                                     ((current_priv_mode == 2'b01) & STATUS_TSR)));
        assign trap_mret_id    = mret_inst_id & ~xret_priv_illegal_id;
        assign trap_sret_id    = sret_inst_id & ~xret_priv_illegal_id;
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
                                                // ECALL/EBREAK/MRET/
                        // SRET/WFI must have rd==0 and rs1==0 — a non-zero field is an
                        // illegal encoding. SFENCE.VMA (fun7=0001001) is excluded (it
                        // legitimately uses rs1=vaddr, rs2=asid).
                        if ((fun12_id == 12'h000 || fun12_id == 12'h001 ||
                             fun12_id == 12'h302 || fun12_id == 12'h102 ||
                             fun12_id == 12'h105) &&
                            (rd_id != 5'b0 || rs1_id != 5'b0))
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
`ifdef RST_BYP_EXE
`ifdef RST_BYP_NOCLR
            // RST_BYP_NOCLR (2026-10-12): drop ~exe_mem_reg_clr (trap/branch/sfence/fence.i/
            // div_conflict/halt): in those cycles every reader of the bypass is masked or the ID
            // instruction is squashed with clear/trap_flush/forced-PC priority (family F2).
            .valid_exe_byp(inst_valid_exe & ~exe_inserted),
`else
            .valid_exe_byp(inst_valid_exe & ~exe_mem_reg_clr & ~exe_inserted),
`endif
`endif
            .reg_write_exe(reg_write_exe),
            .rob_id_exe(rob_id_exe),
    
            .commit_reg(commit_reg),
            .commit_rd(commit_rd),
            .commit_rob_id  (commit_rob_id  ),
            .flush_rst(flush_rst),
            .flush_reg_id(flush_reg_id),
            .flush_rob_id(rob_id_mem),
            .rob_head(rob_head),
            .trap_flush(rob_flush_all),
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


    
        // ====================================================================
        // FUNCTIONAL fix for the silicon *w->sd store-data high-word drop.
        // A `*w` op (sext.w/addiw/addw/sllw; high word = 0xffffffff when bit31 is set) whose
        // result is forwarded BACK-TO-BACK into an `sd` loses its high 32 bits on silicon. The
        // high word is alu.sv's 32-fanout replication of the *w sign bit, and on the
        // combinational EXE->ID store-data forward it does not settle within the back-to-back
        // cycle; the low word, a direct ALU output, does. A 4-nop gap or a full `li` producer is
        // correct. Placement-only buffering is insufficient -- it re-routes the same
        // single-cycle forward without giving the high word a settled cycle.
        // Fix: when the store in ID takes rs2 via the EXE-result forward and the producer in EXE
        // is a *w op, stall the store one cycle via rob_stall_id. IF/ID/PC freeze and id_exe
        // bubbles while exe_mem_reg_en stays ungated, so the producer advances to MEM and the
        // store reads rs2 from the settled MEM forward or the regfile. Self-clearing, so it
        // cannot deadlock and does not perturb AMOs or non-*w stores.
        logic stfwd_wsd_hazard;
        assign stfwd_wsd_hazard = mem_write_id
                                & (forward_rd2_id == 3'b001)
                                & is_word_exe;
        wire stfwd_auipc_hazard = 1'b0;
        // The SAME unsettled single-cycle EXE->ID forward also drops on silicon when a LOAD
        // forwards its BASE (rs1) from an EXE producer: auipc a5 -> lw a5,off(a5) (GCC
        // %pcrel_hi/%pcrel_lo), which faulted with a stale base. The guard above covers only
        // store-DATA *w; extend the settle-stall to the load-base forward. Self-clearing 1-cycle
        // bubble, so the load reads its base from the settled MEM-forward next cycle.
        logic stfwd_ld_base_hazard;
        assign stfwd_ld_base_hazard = mem_to_reg_id & (forward_rd1_id == 3'b001);
`ifdef LSULQ
        // LSULQ: a CSR instruction (satp, pmp*, mstatus, ...) must not overtake a queued
        // load: the queue issues under the translation state its loads were checked under.
        // lsulq_busy also covers a trap-killed load still finishing on the D$ port.
`ifdef LSUDQ_CQ
        // LSUDQ_CQ: stores retire before they are written; a CSR also waits for those.
        assign rob_stall_id = rob_stall | (csr_inst_id & (~rob_empty | lsulq_busy | lsulq_cq_busy))
                            | rob_read_stall | stfwd_auipc_hazard
                            | stfwd_wsd_hazard | stfwd_ld_base_hazard
                            | halt_drain      // debug halt: dispatch nothing more, let the ROB drain
                            | int_drain_stall; // pending interrupt: let the load queue drain
`else
        assign rob_stall_id = rob_stall | (csr_inst_id & (~rob_empty | lsulq_busy)) | rob_read_stall | stfwd_auipc_hazard
                            | stfwd_wsd_hazard | stfwd_ld_base_hazard
                            | halt_drain      // debug halt: dispatch nothing more, let the ROB drain
                            | int_drain_stall; // pending interrupt: let the load queue drain
`endif
`else
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall | stfwd_auipc_hazard
                            | stfwd_wsd_hazard | stfwd_ld_base_hazard
                            | halt_drain;     // debug halt: dispatch nothing more, let the ROB drain
`endif
        assign rob_id_id   = next_rob_id;


        // ============================================
        // ID-EXE Pipeline Register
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
            // WFI traps illegal when
            // mstatus.TW=1 and priv<M; SFENCE.VMA traps illegal when mstatus.TVM=1
            // in S-mode. current_priv_mode (committed priv) is exact here because
            // priv transitions flush the pipeline. Not a Linux-boot blocker (Linux
            // runs with TW=0/TVM=0); conformance/virtualization fix, gated.
            illegal_inst_id | invalid_encoding_id
              | (inst_id == 32'd0)   // all-zero word: illegal (bubbles are masked by inst_valid in MEM)
              | (wfi_inst_id   & STATUS_TW  & (current_priv_mode != 2'b11))
              | xret_priv_illegal_id
              // With S-mode implemented, WFI in U-mode raises
              // illegal-instruction (Priv spec §3.1.6.5; ACT InterruptsU-00 wfi @0x80000770).
              | (wfi_inst_id   & (current_priv_mode == 2'b00))
              | (sfencevma_id  & STATUS_TVM & (current_priv_mode == 2'b01)),
            inst_valid_id,
            ebreak_inst_id,
            is_montgomery_id,
            is_word_id,
            inst_id,
            instr_pf_id,
            instr_af_id,
            instr_fhi_id,
            sfencevma_id,
            fencei_id
`ifdef BP_PLUMB
            , if2_id_bus_o.pred_taken
            , if2_id_bus_o.pred_target
`endif
`ifdef BP_RAS
            , if2_id_bus_o.ras_ptr
`endif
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
    bit instr_fhi_exe;
    assign instr_pf_exe = id_exe_bus_o.final_instr_pf;
    assign instr_af_exe = id_exe_bus_o.final_instr_af;
    assign instr_fhi_exe = id_exe_bus_o.final_instr_fhi;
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
    // Execute Stage
    // ============================================


    // forwarding multiplexers (now 64 bits wide!)
    wire [63:0] rdata1_frw_exe, rdata2_frw_exe;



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

    // (exe stage) [now 64 bits wide!]
    mux2x1 #(
        .n(64)
    ) alu_op2_mux (
        .sel(alu_src_exe),
        .in0(rdata2_frw_exe),
        .in1(imm_exe),
        .out_(alu_op2_exe)       
    );


    // ============================================
    // ALU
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
// logic [31:0] pqc_result_exe;
// pqc_top pqc_top_inst (
// .operand1_i (rdata1_frw_exe),
// .operand2_i (rdata2_frw_exe),
// .inst_28_27_26 (fun7_exe[3:1]), // bits [28:26] of your decoded instruction
// .result_o (pqc_result_exe)
// );
// `endif

`ifdef crypto
    // ============================================
    // Crypto Unit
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
    // Two Stage Multiplier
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
    // Multicycle Division (out_ of the Pipeline)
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
    // HPTW //
    //////////////////////////////////////////////////////////////////
    

    bit hptw_stall;       // Stalls pipeline during page walk
`ifdef DSTALL_NO_DTLB
    logic hptw_stall_pipe;  // HPTWStall without the IDLE & DTLBMissOrUpdateDAM term (pipeline enables only)
`endif
    wire  dmmu_serve_mem;
`ifdef DMMU_TP_SPLIT
    wire  tp_core_miss, tp_core_cacheable, tp_hold;   // assigned after the precheck flops
`endif
    wire  lsu_txn_busy;
`ifdef LSU_BUSY_Q
    wire  lsu_txn_busy_qa, lsu_txn_busy_qb;
`endif
`ifdef LSUDQ_HEAD_Q
`ifndef LSUDQ
    `error "LSUDQ_HEAD_Q is an lsudq port"
`endif
    wire [63:0] lsu_req_addr;      // lsudq: registered address of the access on the port
`endif
`ifdef LSUDQ_BUSY_Q
`ifndef LSUDQ_HEAD_Q
    `error "LSUDQ_BUSY_Q selects lsu_req_addr: needs LSUDQ_HEAD_Q"
`endif
    wire        lsu_txn_busy_q;    // lsudq: registered copy of lsu_txn_busy (a_busy_q)
`endif
`ifdef LSU_ADDR_Q
    wire [63:0] lsu_busy_addr;
`endif
    wire  dprecheck_hold;
    wire  dprecheck_st_pending;
    wire  lpf_mem_eff, spf_mem_eff;
    // HPTW data-side fault outputs (previously unconnected). Each is the HPTW's internal mux
    // `TakeHPTWFault ? <delayed HPTW fault> : <LSU fault>`, so qualifying with sel_hptw
    // isolates the walker-originated half and leaves the existing LSU path untouched.
    wire  hptw_load_page_fault_mux, hptw_store_page_fault_mux;
    wire  hptw_load_access_fault_mux, hptw_store_access_fault_mux;
`ifdef HPTW_OWN_Q
    wire  hptw_lpf_own, hptw_spf_own;   // driven by hptw (TakeHPTWFault & the walker's *Delay flops)
`else
    wire  hptw_lpf_own = hptw_load_page_fault_mux   & sel_hptw;
    wire  hptw_spf_own = hptw_store_page_fault_mux  & sel_hptw;
`endif
    logic precheck_done_q, precheck_clean_q, precheck_lpf_q, precheck_spf_q, precheck_fault_q;
    logic precheck_laf_q, precheck_saf_q;
    logic atomic_malign_mem;   // forward decl (driven below)
    // WFI must actually wait. It was a no-op, so an interrupt armed just
    // before WFI (ACT InterruptsSm-00 cp_wfi_mie_1_tw_*: mtimecmp = mtime+100; wfi) was never
    // taken — the test disabled the timer again before it fired. Hold MEM on a valid WFI until a
    // locally enabled interrupt is pending (mie & mip); WFI then commits and a globally enabled
    // interrupt is taken at that commit boundary with epc = wfi+4, as in Sail.
    logic wfi_wake;
    logic wfi_dec_illegal_mem;   // = exe_mem_bus_o.illegal_inst (assigned with the MEM-stage decodes)
    // Use the registered decode-illegal bit, NOT illegal_inst_mem: the latter includes csr_file's
    // illegal_decode (fed by csr_en <- mem_wb_reg_en), which closed a combinational loop
    // csr_en -> illegal_decode -> wfi_wait_stall -> atomic_unit_stall -> take_interrupt -> trap
    // -> LSU flush -> lsu_stall -> mem_wb_reg_en -> csr_en.
    // WFI is never a CSR instruction, so csr_illegal_access cannot apply to it; the U-mode WFI
    // illegal term is decoded in ID and is part of exe_mem_bus_o.illegal_inst.
    wire  wfi_wait_stall = inst_valid_mem & (inst_mem == 32'h10500073) & ~wfi_dec_illegal_mem
                         & ~wfi_wake & ~core_halted;
    logic store_fault_cancel_mem;   // forward decl (STORE_FAULT_CANCEL; driven at the DPRECHECK block)
    logic dmmu_laf_cls, dmmu_saf_cls;   // forward decl (PTW_AF_ACCESS_TYPE; driven at the DPRECHECK block)
    // (declaration moved to the forward-declaration block near the top — VCS needs it before first use)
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

`ifdef DMMU_VA_REG
`ifndef TRAP_DMMU_CUT
  `error "DMMU_VA_REG requires TRAP_DMMU_CUT: the non-cut precise_block_w reads is_dcacheable ungated"
`endif
    // DMMU_VA_REG (2026-10-08): select the D-TLB lookup / walker VA with REGISTERED state
    // (lsu_txn_busy = lsu_ql txn_q/amo_q, sel_hptw = walker state) instead of dmmu_serve_mem,
    // whose dsettle / precheck / uncached_stall terms headed every failing path of the cut3
    // 50 MHz build (dsettle_q merged with ifault_settle_q). serve=1 implies busy=0 and busy=1
    // implies serve=0, so the selects differ only when serve=0 & busy=0 & sel_hptw=0: then
    // core_mem_read/write are 0, every TLB/PMA/PMP output is access-gated to 0, and the
    // ungated ones (PA -> idle D$ set-up read, is_dcacheable) are unused under TRAP_DMMU_CUT.
`ifdef LSULQ
  `ifdef LSU_BUSY_Q
    `error "LSU_BUSY_Q / LSU_ADDR_Q add ports to lsu_ql only; not available with LSULQ/LSUDQ"
  `endif
  `ifdef DMMU_TP_SPLIT
    `error "DMMU_TP_SPLIT assumes the blocking lsu_ql (no queued requests); not available with LSULQ/LSUDQ"
  `endif
`endif
`ifdef LSU_ADDR_Q
  `ifndef LSU_BUSY_Q
    `error "LSU_ADDR_Q requires LSU_BUSY_Q"
  `endif
    // LSU_ADDR_Q: both legs of the D-MMU VA select are flops (lsu_ql busy_addr_q / exe_mem).
    wire [63:0] dmmu_core_va = {lsu_txn_busy_qa ? lsu_busy_addr[63:32] : mem_addr[63:32],
                                lsu_txn_busy_qb ? lsu_busy_addr[31:0]  : mem_addr[31:0]};
`elsif LSU_BUSY_Q
    // Two registered copies of lsu_txn_busy split the 64-bit select (halves) so neither drives fo 87.
    wire [63:0] dmmu_core_va = {lsu_txn_busy_qa ? mem_addr_mem_virt[63:32] : mem_addr[63:32],
                                lsu_txn_busy_qb ? mem_addr_mem_virt[31:0]  : mem_addr[31:0]};
`elsif LSUDQ_HEAD_Q
    // LSUDQ_HEAD_Q: the busy leg is lsudq's registered request address (a_req_addr_q proves it
    // equals mem_addr_mem_virt whenever an access is presented), so both legs are flops.
`ifdef LSUDQ_BUSY_Q
    // LSUDQ_BUSY_Q: the select is a flop too (lsudq busy_q, next-state derived, max_fanout 24)
    wire [63:0] dmmu_core_va = lsu_txn_busy_q ? lsu_req_addr : mem_addr;
`else
    wire [63:0] dmmu_core_va = lsu_txn_busy ? lsu_req_addr : mem_addr;
`endif
`else
    wire [63:0] dmmu_core_va = lsu_txn_busy ? mem_addr_mem_virt : mem_addr;
`endif
`endif
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_vaddr_stable <= '0;
        else if (DTLBMissOrUpdateDAM && !sel_hptw)
`ifdef DMMU_VA_REG
            hptw_vaddr_stable <= dmmu_core_va;
`else
            hptw_vaddr_stable <= dmmu_serve_mem ? mem_addr : mem_addr_mem_virt;
`endif
    end

    // I-side analogue of the stable-VA latch above. The instruction-side walk was fed
    // PCSpillF = corrected_pc_if1 LIVE, so a front-end redirect mid-walk changed the VA while
    // the walk was in flight. HPTWReadAdr uses TranslationVAdr combinationally at each level,
    // so the next level read the wrong page-table slot, captured PTE=0, short-circuited
    // L1_ADR->LEAF and installed a garbage PPN=0 I-TLB entry that the next fetch hit. Fix:
    // latch the fetch VA at I-walk start; a real redirect simply re-fetches and re-walks.
    // (moved: declares hptw_imiss_in used by the always_ff below; VCS needs decl before use.)
    wire inj_abort = 1'b0;
    assign hptw_flushw = mem_wb_reg_clr | inj_abort;
`ifdef ITLB_Q
    // ITLB_Q (2026-10-15, costs cycles): the live I-TLB miss reached every pipeline enable through
    // the walker's walk-start stall (HPTWStallNoD: IDLE & I-miss -> atomic_unit_stall -> mem_wb_reg_en,
    // fo 106; m150_bppe what-if: fva -> RST -1.01, ctx_q -0.96, ROB / SQ -0.86, hpm_cnt -0.71).
    // An I-walk now starts only when the miss was pending last cycle too, and the stall term reads
    // that flop alone (hptw ITLBMissStallF), so every walk start is still covered by a stall.
    // +1 cycle per I-walk; imiss_q without a live miss (fetch redirected) only adds a stall cycle.
`ifndef DSTALL_NO_DTLB
    `error "ITLB_Q cuts the HPTWStallNoD term; it needs DSTALL_NO_DTLB"
`endif
    logic imiss_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) imiss_q <= 1'b0;
        else          imiss_q <= ITLBMissOrUpdateAF;
    wire hptw_imiss_in = ITLBMissOrUpdateAF & imiss_q;
`else
    wire hptw_imiss_in = ITLBMissOrUpdateAF;
`endif

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            iptw_vaddr_stable <= '0;
        // Latch on the cycle an I-side walk is about to begin: ITLB miss/AF
        // pending, no concurrent D-side walk request, and the walker is idle
        // (sel_hptw low). D-side requests take priority in the walker, so only
        // latch when this will actually be an I-walk.
        else if (hptw_imiss_in && !DTLBMissOrUpdateDAM && !sel_hptw)
            iptw_vaddr_stable <= corrected_pc_if1;
    end
    // Feed the HPTW a stable fetch VA while it is walking (sel_hptw=1); when idle, pass the
    // live PC so the walk-start latch captures the correct VA and TLB-hit fetches see no
    // added latency. Only an I-side walk needs the walker's latched VA, and the I-MMU
    // translates nothing when its effective privilege is M, so no I-walk can be in progress
    // then. A D-walk started by an MPRV data access in M-mode left iptw_vaddr_stable=0 on the
    // IMMU: current_pc_if became PA 0, the I$ fetched PA 0, took an AXI error and reported it
    // on the next real fetch as a phantom instruction access fault on M-mode code. So give
    // the IMMU the live PC then.
    // VCS-XZ-FIX: plain continuous assign; the net is forward-declared above. Continuous
    // assignments are order-independent, so only the NET DECLARATION had to precede first use.
`ifdef ITLB_VA_NOPRIV
  `ifndef SELHPTW_Q
    `error "ITLB_VA_NOPRIV requires SELHPTW_Q"
  `endif
  `ifndef DTLB_VA_CORE
    `error "ITLB_VA_NOPRIV requires DTLB_VA_CORE (the mmu VAdrTLB port)"
  `endif
    // ITLB_VA_NOPRIV (2026-10-15, fmax): the I-TLB looks up sel ? stable : pc without the
    // immu_priv_eff != M term. That term only matters when the I-MMU is in M-mode, where
    // Translate=0 gates every I-TLB output (tlbcontrol.sv), so the TLB result is unused there; the
    // bypass / PMA address (hptw_pcspill) keeps the full select. An I-TLB fill only happens on a
    // translating I-walk, so its key is unchanged. Removes priv_lvl -> select (fo 64) from the
    // front of the I-TLB -> ITLBMissF -> stall cone (-1.64 @152.9 MHz, combined core).
    assign itlb_va = sel_hptw_qi ? iptw_vaddr_stable : corrected_pc_if1;
`ifndef SYNTHESIS
    a_itlb_va_nopriv: assert property (@(posedge clk) disable iff (!reset_n)
        (immu_priv_eff != 2'b11) |-> (itlb_va == hptw_pcspill));
`endif
`endif
`ifdef SELHPTW_Q
    assign hptw_pcspill = (sel_hptw_qi && immu_priv_eff != 2'b11) ? iptw_vaddr_stable : corrected_pc_if1;
`else
    assign hptw_pcspill = (sel_hptw && immu_priv_eff != 2'b11) ? iptw_vaddr_stable : corrected_pc_if1;
`endif
`ifdef SPAN_VA_CMP
    assign fetch_va_o   = hptw_pcspill;    // the VA the I-MMU translates into current_pc_if
`endif

    // the fix12c silicon ring showed the
    // walker starting on EVERY 32-byte fetch block with no I-TLB write (transient I-TLB miss per fetch
    // address transition). Reproduce that density in sim: pulse an I-side walker start whenever the
    // IF1 fetch block changes while translation is on and the walker is idle.



    // Constructing AtomicM for the MMU interface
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
    // LSU -> HPTW pipeline cut (50 MHz timing closure)
    // ============================================
    // The critical path ran from load_unit/ld_q.addr through store-to-load forwarding, the
    // lsu_controller stall logic, the HPTW PTE/Walker D-input cones, DMMU/TLB CAM/RAM,
    // atomic_unit_stall and the pipeline register enables onto rob_entries[i].pc.CE --
    // ~47 LUTs, mostly routing.
    // Cut: register the LSU outputs feeding the HPTW state machine and PTE/Walker D-input
    // cones. To keep the common case (HPTW idle) zero-latency, the HPTW rwmux/lsupadrmux
    // passthrough is bypassed externally, so DMMU/cache see the unregistered LSU outputs
    // when sel_hptw=0. A TLB-hit load/store adds no cycles; a TLB-miss walk adds one.
    // Only MemRWM and the LSU-driven half of IEUAdrExtM are registered -- the other HPTW
    // inputs already come from registered sources, and registering DTLBMissOrUpdateDAM
    // would break stall propagation on the cycle the miss is detected.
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

    // HPTW walk-start inputs come from the REGISTERED core request (the FPGA-timing cut on
    // MemRWM/IEUAdrExtM), not the live core_mem_read/write/mem_addr_mem_virt.
    wire [1:0]  hptw_memrw_in  = {core_mem_read_q, core_mem_write_q};
    wire [63:0] hptw_idle_addr = mem_addr_mem_virt_q;

 `define DMMU_WR_REQ dmmu_wr_req_mem
 `define DMMU_LAF dmmu_laf_cls
 `define DMMU_SAF dmmu_saf_cls
    // access TYPE for the MEM-stage pre-check of LR/SC/AMO.
    // mem_write_req_mem is not set for atomics, so SC and AMO were translated/checked as
    // READS: a faulting SC/AMO reported a LOAD access/page fault and did not need W. Priv spec
    // 20260120 §3.1.15: LR raises load exceptions; SC and AMO raise store/AMO exceptions.
    // (ACT sv39_exceptions_Zalrsc_Smode: sc @VA 0x140000000 -> cause 5, Sail 7.)
    wire dmmu_wr_req_mem = mem_write_req_mem | (is_atomic_mem & (fun5_mem != 5'b00010));
    // HPTW_WALKPC_Q (2026-10-07): the walker reads PCSpillF only through vadrmux ->
    // VPN/HPTWReadAdr in non-IDLE states (sel_hptw=1), where hptw_pcspill is already
    // iptw_vaddr_stable; that latch fires on exactly the I-walk StartWalk condition. Feeding the
    // live corrected_pc_if1 in IDLE only built a path PC -> walker -> IHAdrM -> dmmu_vaddr ->
    // D-PMP -> exception_mem (fmax50 top-10 rows 5-10). The IMMU VAdr keeps the live PC.
`ifdef HPTW_WALKPC_Q
    wire [63:0] hptw_walk_pcspill = iptw_vaddr_stable;
`else
    wire [63:0] hptw_walk_pcspill = hptw_pcspill;
`endif
`ifdef DMMU_VA_REG
    // MemRWM / IEUAdrExtM only matter while the walker runs (sel_hptw=1): IEUAdrExtM's idle arm
    // reaches nothing (IHAdrM is consumed only under sel_hptw; UpperBitsUnequalD is read in
    // LEAF), and during a walk serve and ~busy agree (MEM is held by mem_hold_i, a PTE fault
    // drives the walker to FAULT before any own-ack). MemRWM must change too: it feeds
    // SetDirty/UpdatePTE -> HPTWWriteAdrMux -> IHAdrM -> dmmu_vaddr's sel_hptw leg.
    wire [1:0]  hptw_memrw_sel = lsu_txn_busy ? hptw_memrw_in : {mem_to_reg_req_mem, dmmu_wr_req_mem};
    wire [63:0] hptw_ieuadr    = hptw_vaddr_stable;
`else
    wire [1:0]  hptw_memrw_sel = dmmu_serve_mem ? {mem_to_reg_req_mem, dmmu_wr_req_mem} : hptw_memrw_in;
    wire [63:0] hptw_ieuadr    = sel_hptw ? hptw_vaddr_stable : (dmmu_serve_mem ? mem_addr : hptw_idle_addr);
`endif
    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM(hptw_memrw_sel), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(hptw_imiss_in), .ITLBWriteF(ITLBWriteF),
`ifdef ITLB_Q
      .ITLBMissStallF(imiss_q),
`endif
      .DTLBMissOrUpdateDAM(DTLBMissOrUpdateDAM), .DTLBWriteM(DTLBWriteM),
      .FlushW(hptw_flushw), .DCacheBusStallM(hptw_bus_stall_input), .SATP_REGW(SATP_REGW), .PCSpillF({2'b00, hptw_walk_pcspill}),
      .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_ADUE(ENVCFG_ADUE), .PrivilegeModeW(current_priv_mode),
      .ReadDataM(mem_rdata_mem_cache), // ReadDataM is LLEN, but HPTW only needs XLEN
      .WriteDataM(atomic_unit_wdata_intermediate), .Funct3M(mem_op_mem), .LSUFunct3M(), .Funct7M(fun7_mem), .LSUFunct7M(),
      .IEUAdrExtM({2'b00, hptw_ieuadr}), .PTE(PTE), .IHWriteDataM(mem_wdata_mem), .PageType(PageType), .PreLSURWM(hptw_muxed_rw_raw), .LSUAtomicM(LSUAtomicM),
      .IHAdrM(hptw_muxed_addr_raw), .CMOpM('b0), .LSUCMOpM(), .HPTWStall(hptw_stall), .SelHPTW(sel_hptw),
`ifdef SELHPTW_Q
      .SelHPTWQi(sel_hptw_qi), .SelHPTWQd(sel_hptw_qd),
`endif
`ifdef DSTALL_NO_DTLB
      .HPTWStallNoD(hptw_stall_pipe),
`endif
`ifdef HPTW_OWN_Q
      .HPTWLoadPageFaultOwn(hptw_lpf_own), .HPTWStoreAmoPageFaultOwn(hptw_spf_own),
`endif
      .HPTWFlushW(hptw_flush), .LSULoadAccessFaultM(LSULoadAccessFaultM), .LSUStoreAmoAccessFaultM(LSUStoreAmoAccessFaultM),
      // these four were left DANGLING, so every HPTW-originated
      // DATA-side fault was silently discarded -- only the instruction-side pair was wired.
      // Measured on sv39_nleaf_pte_DAU_Smode (reserved non-leaf PTE with D/A/U set):
      // the walker restarted 51373 times and asserted a fault for 102742 of 375000 cycles,
      // yet only 29 traps reached the core (those being instruction-side). The data access
      // simply retried forever.
      .LoadAccessFaultM(hptw_load_access_fault_mux), .StoreAmoAccessFaultM(hptw_store_access_fault_mux),
      .HPTWInstrAccessFaultF(hptw_instr_access_fault),
      .LoadPageFaultM(hptw_load_page_fault_mux), .StoreAmoPageFaultM(hptw_store_page_fault_mux),
      .LSULoadPageFaultM(LSULoadPageFaultM), .LSUStoreAmoPageFaultM(LSUStoreAmoPageFaultM), .HPTWInstrPageFaultF(hptw_instr_page_fault),
      .IWalkAcceptF(hptw_iwalk_accept)
    );

    // External bypass mux: keep DMMU + downstream consumers at zero-cycle
    // latency when HPTW is idle. HPTW's internal rwmux/lsupadrmux passthrough
    // now lags by 1 cycle (registered MemRWM/IEUAdrExtM inputs) — bypass it.
    wire [1:0]  hptw_muxed_rw   = sel_hptw ? hptw_muxed_rw_raw   : {core_mem_read, core_mem_write};
    wire [65:0] hptw_muxed_addr = sel_hptw ? hptw_muxed_addr_raw : {2'b00, mem_addr_mem_virt};
    // The DMMU's TLB LOOKUP address (its .VAdr) is a separate input from the walker's
    // IEUAdrExtM. Overriding only the walker's view made the walker walk the pre-checked VA
    // and write the right DTLB entry while the lookup still used the LSU's (idle = 0) VA ->
    // miss -> walk -> miss forever ([DTLB_WR] key 0x80400 / [DTLB_LK] VAdr=0, u_fetch stuck
    // at its 2nd trip). The D$ keeps hptw_muxed_addr; only the DMMU sees the pre-check VA.
`ifdef DMMU_VA_REG
`ifdef SELHPTW_Q
    wire [65:0] dmmu_vaddr = sel_hptw_qd ? hptw_muxed_addr_raw : {2'b00, dmmu_core_va};
`else
    wire [65:0] dmmu_vaddr = sel_hptw ? hptw_muxed_addr_raw : {2'b00, dmmu_core_va};
`endif
`else
    wire [65:0] dmmu_vaddr = sel_hptw ? hptw_muxed_addr_raw
                           : (dmmu_serve_mem ? {2'b00, mem_addr} : {2'b00, mem_addr_mem_virt});
`endif

    // ILA companion: low 16 bits of the load/store virtual address (the wedge
    // is on `ld s0,8(sp)` at VA ...80008296 — low bits pin the offending access).
    wire [15:0] dbg_mem_va_lo = mem_addr_mem_virt[15:0];

    assign mem_to_reg_mem = hptw_muxed_rw[1];
    assign mem_write_mem = hptw_muxed_rw[0];
    // assign mem_rdata_mem_cache = mem_rdata_mem;
    // assign atomic_unit_wdata_intermediate = mem_wdata_mem_o;
    logic DTLBMissM;

    //////////////////////////////////////////////////////////////////
    // DMMU //
    //////////////////////////////////////////////////////////////////
    // D-side cacheability comes straight from the PMA attribute. is_dcacheable_pma also feeds
    // the mmu-internal misalignment/atomic FAULT logic. The I-cache pmachecker .Cacheable()
    // output is unconnected, so the I-cache always caches.
    bit is_dcacheable_pma;
    `UCDBG wire is_dcacheable = is_dcacheable_pma;   // ILA: cached vs uncached routing


    // D-MMU privilege. Baseline: the committed privilege; mmu.sv still applies the
    // architectural MPRV override (EffPriv = MPRV ? MPP : this). The post-mret D-side race
    // and the look-ahead that masked it are recorded in docs/FETCH_MMU_REWORK_PLAN.md (D2/I2).
    // The look-ahead was removed: it never shipped.
    logic [1:0] dmmu_priv_eff;
    assign dmmu_priv_eff = current_priv_mode;

    mmu #(.P(P), .TLB_ENTRIES(P.DTLB_ENTRIES), .IMMU(0))
    dmmu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
`ifdef LSULQ_SV39
      // LSULQ_SV39: a queued (background) load already carries its PHYSICAL address
      // (translated by the MEM-stage pre-check), so it must not be translated again: no
      // second lookup, no TLB miss, no walk on its behalf. The pre-check and background
      // issue are mutually exclusive (lsu_txn_busy / mem_hold_i); ~dmmu_serve_mem is belt
      // and braces so a pre-check can never be passed untranslated.
      .PrivilegeModeW(dmmu_priv_eff), .DisableTranslation(sel_hptw | (lsulq_bg_req & ~dmmu_serve_mem)),
`else
      .PrivilegeModeW(dmmu_priv_eff), .DisableTranslation(sel_hptw),
`endif
      .VAdr(dmmu_vaddr),
`ifdef DTLB_VA_CORE
  `ifndef DMMU_VA_REG
    `error "DTLB_VA_CORE requires DMMU_VA_REG (dmmu_core_va)"
  `endif
      .VAdrTLB({2'b00, dmmu_core_va}),    // no walker address in front of the D-TLB CAM
`endif
      .Size(fun3_mem[1 : 0]),
      .PTE(PTE), 
      .PageTypeWriteVal(PageType), 
      .TLBWrite(DTLBWriteM),
      .TLBFlush(TLBFlush),    // FIX restored: 1-cycle pulse
      .PhysicalAddress(mem_addr_mem), 
      .TLBMiss(DTLBMissM), 
      .Cacheable(is_dcacheable_pma), .Idempotent(), .SelTIM(),
      .InstrAccessFaultF(), .LoadAccessFaultM(LSULoadAccessFaultM), .StoreAmoAccessFaultM(LSUStoreAmoAccessFaultM), 
      .InstrPageFaultF(), .LoadPageFaultM(LSULoadPageFaultM), .StoreAmoPageFaultM(LSUStoreAmoPageFaultM),
      .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
      .UpdateDA(DataUpdateDAM), .CMOpM('b0),
      .AtomicAccessM(|LSUAtomicM), .ExecuteAccessF(1'b0), .WriteAccessM((dmmu_serve_mem & ~sel_hptw) ? `DMMU_WR_REQ : hptw_muxed_rw[0]), .ReadAccessM((dmmu_serve_mem & ~sel_hptw) ? mem_to_reg_req_mem : hptw_muxed_rw[1]),
      .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW
      );

    assign DTLBMissOrUpdateDAM = DTLBMissM | (P.SVADU_SUPPORTED & DataUpdateDAM);
`ifdef DTLB_VA_CORE
`ifndef SYNTHESIS
    // The D-TLB key written on a fill must be the VPN the walk translated (hptw_vaddr_stable,
    // latched at walk start); MEM holds the op through the walk, so dmmu_core_va still carries it.
    a_dtlb_fill_key: assert property (@(posedge clk) disable iff (!reset_n)
        DTLBWriteM |-> (dmmu_core_va[P.VPN_BITS+11:12] == hptw_vaddr_stable[P.VPN_BITS+11:12]));
`endif
`endif






    // ============================================
    // EXE-MEM Pipeline Register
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
    instr_fhi_exe,
    is_sfencevma_exe,
    is_fencei_exe
`ifdef BP_PLUMB
    , pred_taken_exe
    , (pc_jump_exe != pred_target_exe)
`endif
`ifdef BP_RAS
    , id_exe_bus_o.ras_ptr
`endif
`ifdef tracer
        ,rs1_exe
`endif
    };

    n_bit_reg_wclr #(
        .n($bits(exe_mem_reg_t))
    ) exe_mem_reg (
        .clk(clk),
        .reset_n(reset_n),
        // VCS-XZ-FIX: use trap_ret_mem (= trap_mret_mem | trap_sret_mem). The old `trap_ret` was
        // a stale name from a rename and is undeclared here, so VCS made it an implicit undriven
        // 1-bit net (x/z) feeding this register clear and the flush_stale_mem reset below.
        // An mret/sret redirecting from MEM while MEM is stalled (mem_wb_reg_en=0) was cleared
        // out of exe_mem before it could move to WB, so it never completed in the ROB: priv never
        // changed and the ROB wedged behind it. Branches already clear only with mem_wb_reg_en;
        // xRETs now do the same, so the redirect re-fires while held, like a held branch.
        .clear((exe_mem_reg_clr & mem_wb_reg_en) | trap | (trap_ret_mem & mem_wb_reg_en) | ((is_div_exe | is_mul_exe) & exe_mem_reg_en)),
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
        else if (trap | trap_ret_mem)   // VCS-XZ-FIX: was `trap_ret` (stale/undriven)
            flush_stale_mem <= 1'b0;  // trap/trap_ret_mem always clears exe_mem unconditionally
        else if (flush_rst && !mem_wb_reg_en)
            flush_stale_mem <= 1'b1;  // flush fired but exe_mem clear was suppressed
        else if (mem_wb_reg_en)
            flush_stale_mem <= 1'b0;  // pipeline advanced, stale instruction flushed
    end

    logic instr_pf_mem;
    logic instr_af_mem;
    logic instr_fhi_mem;
    assign instr_pf_mem         = exe_mem_bus_o.final_instr_pf;
    assign instr_af_mem         = exe_mem_bus_o.final_instr_af;
    assign instr_fhi_mem        = exe_mem_bus_o.final_instr_fhi;

    // data signals
    assign pc_plus_4_mem   = exe_mem_bus_o.pc_plus_4;  // 64
    assign pc_jump_mem     = exe_mem_bus_o.pc_jump;
`ifdef BP_PLUMB
    assign pred_taken_exe        = id_exe_bus_o.pred_taken;
    assign pred_target_exe       = id_exe_bus_o.pred_target;
    assign pred_taken_mem        = exe_mem_bus_o.pred_taken;
    assign pred_tgt_mismatch_mem = exe_mem_bus_o.pred_tgt_mismatch;
    // Mispredict = direction differs, or taken to a different target. pc_sel_mem (actual taken)
    // is a level that re-fires while MEM is held, exactly like the old redirect; bubbles carry
    // pred_taken = 0 (cleared with the struct), so with predictions tied off this equals pc_sel_mem.
    assign bp_redirect_mem     = (pc_sel_mem != pred_taken_mem)
                               | (pc_sel_mem & pred_taken_mem & pred_tgt_mismatch_mem);
    assign bp_redir_target_mem = pc_sel_mem ? pc_jump_mem : pc_plus_4_mem;
`ifdef BP_BHT
    // pc_sel_mem / branch_mem are levels while MEM is held: train the BHT once per ROB id
    logic                         bht_upd_q;
    logic [$clog2(ROB_DEPTH)-1:0] bht_upd_id_q;
    wire  bht_br_mem = branch_mem & inst_valid_mem;
    assign bht_upd_v = bht_br_mem & ~(bht_upd_q & (rob_id_mem == bht_upd_id_q));
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin bht_upd_q <= 1'b0; bht_upd_id_q <= '0; end
        else          begin bht_upd_q <= bht_br_mem; bht_upd_id_q <= rob_id_mem; end
`endif
`ifdef BP_BTB
    // jalr (decompressed: c.jr / c.jalr too) whose rs1 is not a link register unless rd is the same
    // link (a return is the RAS's job): train on a mispredict, once per ROB id
    wire  bp_jalr_mem  = inst_valid_mem & (inst_mem[6:0] == 7'b1100111);
    wire  bp_rs1_link  = (inst_mem[19:15] == 5'd1) | (inst_mem[19:15] == 5'd5);
    wire  bp_rd_link   = (inst_mem[11:7]  == 5'd1) | (inst_mem[11:7]  == 5'd5);
    wire  bp_ret_mem   = bp_rs1_link & ~(bp_rd_link & (inst_mem[11:7] == inst_mem[19:15]));
    logic                         btb_upd_q;
    logic [$clog2(ROB_DEPTH)-1:0] btb_upd_id_q;
    wire  btb_cand     = bp_jalr_mem & ~bp_ret_mem & bp_redirect_mem;
    assign btb_upd_v   = btb_cand & ~(btb_upd_q & (rob_id_mem == btb_upd_id_q));
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin btb_upd_q <= 1'b0; btb_upd_id_q <= '0; end
        else          begin btb_upd_q <= btb_cand; btb_upd_id_q <= rob_id_mem; end
`endif
`endif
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
    // A CSR write to satp was NOT a fetch barrier: instructions already fetched at the old
    // translation kept executing. Linux head.S relocate_enable_mmu loads the trampoline satp
    // and RELIES on the very next fetch (VA != PA) faulting into stvec; here it fell through
    // at the physical PC. Any CSR op on satp in MEM now flushes younger instructions and
    // refetches pc+4 (the sfence.vma path); the top holds I-fetch 2 cycles so the refetch
    // translates with the committed satp.
    assign satp_wr_mem = csr_en_mem & inst_valid_mem & (csr_addr_mem == 12'h180);
`ifdef BARE_PMP_EXE
    // Refetch barrier for writes to the CSRs the EXE-stage bare check reads: mstatus (MPRV/MPP),
    // pmpcfg0-15 (0x3a0-0x3af), pmpaddr0-63 (0x3b0-0x3ef). Same redirect as satp_wr_mem (flush
    // younger, re-fetch pc+4) but no TLB flush, no store drain, no fetch settle.
    assign csr_bar_mem = csr_en_mem & inst_valid_mem
                       & ((csr_addr_mem == 12'h300) | ((csr_addr_mem >= 12'h3a0) & (csr_addr_mem <= 12'h3ef)));
`endif
    assign trap_mret_mem        = exe_mem_bus_o.trap_mret;
    assign trap_sret_mem        = exe_mem_bus_o.trap_sret;
    assign is_atomic_mem       = exe_mem_bus_o.is_atomic;
    assign ecall_mem           = exe_mem_bus_o.ecall;
    assign illegal_inst_mem    = (exe_mem_bus_o.illegal_inst | csr_illegal_access) & inst_valid_mem;
    assign wfi_dec_illegal_mem = exe_mem_bus_o.illegal_inst;
    assign ebreak_inst_mem     = exe_mem_bus_o.ebreak_inst;
    assign is_montgomery_mem   = exe_mem_bus_o.is_montgomery;
    assign rob_id_mem          = exe_mem_bus_o.rob_id;
    // The exported sfencevmaM (ROB flush, pipeline-controller IF/ID/EXE clears, redirect,
    // srp reset, store drain) INCLUDES a CSR op on satp: measured in sim, flushing only the
    // ROB left the prefetched younger instructions alive in ID/EXE; their completions landed
    // in the recycled ROB slots of the refetched copies (li a0,68 / jal ra crossed -> ra=0x44
    // -> M-mode fetch fault at 0x44 in sbi_hart_reinit). Only the TLB flush stays pure.
    assign sfencevmaM_pure     = exe_mem_bus_o.is_sfencevma & inst_valid_mem;
    assign sfencevmaM          = sfencevmaM_pure | satp_wr_mem;
    assign fenceiM             = exe_mem_bus_o.is_fencei    & inst_valid_mem;
    // assign inst_mem = exe_mem_bus_o.inst;
`ifdef tracer
    assign rs1_mem             = exe_mem_bus_o.rs1;
`endif

    // ============================================
    // Memory Stage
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
    // ====================================================================
    // Placement hardening for the same *w->sd high-word drop described at the store-data
    // stall earlier. The forward mux already carries the full 64-bit value and a directed
    // repro passes in simulation, so this is physical: [63:32] travels the long EXE-result ->
    // forward mux -> exe_mem reg -> store-aligner chain and does not settle in one cycle.
    // A dont_touch'd identity buffer on the full 64-bit forwarded store data keeps all 64
    // bits as one tightly-placed net and stops the synthesizer re-absorbing it. Pure identity
    // pass-through: value-exact for every operand class, inert in zero-delay simulation.
    (* keep = "true", dont_touch = "true" *) logic [63:0] mem_wdata_src;
`ifdef LSUDQ_WDATA_Q
`ifndef LSUDQ
    `error "LSUDQ_WDATA_Q is proven for lsudq only"
`endif
`ifdef WDATA_SRC_LIVE
    `error "LSUDQ_WDATA_Q and WDATA_SRC_LIVE are alternatives"
`endif
    // LSUDQ_WDATA_Q (200 MHz plan, cut W, 2026-10-14): the select is a FLOP. mem_first_q marks the
    // first cycle of the current MEM content (EXE->MEM loaded last cycle). That cycle uses the
    // live forwarded data; every later cycle (MEM held) uses the copy captured in the first cycle.
    // The old select, mem_wb_reg_en_rise, carried the whole stall network (I-TLB miss -> stall ->
    // mem_wb_reg_en -> store data -> uc_wdata_q / D$ / store queue: the W family, -2.6 ns at 5 ns).
    // Same values wherever a consumer samples: a store that stalls does so from its first MEM
    // cycle, so the old drop-cycle capture IS the first-cycle capture; a_wdata_q_equiv compares
    // new vs old at every lsudq sample point (store push, AMO start, blocking store on the port).
    logic        mem_first_q;
    logic [63:0] mem_wdata_cap_q;
    always_ff @(posedge clk, negedge reset_n) begin
        if (~reset_n) begin
            mem_first_q     <= 1'b0;
            mem_wdata_cap_q <= '0;
        end else begin
            mem_first_q <= exe_mem_reg_en;
            if (mem_first_q) mem_wdata_cap_q <= mem_wdata_frw_mem_tmp;
        end
    end
    assign mem_wdata_src = mem_first_q ? mem_wdata_frw_mem_tmp : mem_wdata_cap_q;
`elsif WDATA_SRC_LIVE
`ifdef LSUDQ
    // Merge 2026-10-14: the lsudq store queue captures st_wdata_aligned when the store leaves MEM,
    // which can be the mem_wb_reg_en RISE cycle the stall-capture (_ff) exists for, so the
    // "consumers only sample while lsu_stall=1" argument below does not hold.
    `error "WDATA_SRC_LIVE is only proven for lsu_ql; not available with LSUDQ"
`endif
    // WDATA_SRC_LIVE (2026-10-12): every consumer (lsu_ql T_BUSY store data / ctx_q, amo_rs2_q at
    // amo_start) samples only while lsu_stall=1, i.e. mem_wb_reg_en=0, where the rise select is 0.
    // Takes mem_wb_reg_en (the whole stall network) off the store-data path (family F1).
    assign mem_wdata_src = mem_wdata_frw_mem_tmp;
`else
    assign mem_wdata_src = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff
                                              : mem_wdata_frw_mem_tmp;
`endif
    (* keep = "true", dont_touch = "true" *) logic [63:0] mem_wdata_stable_buf;
    assign mem_wdata_stable_buf = mem_wdata_src;       // identity; dont_touch holds it
    assign mem_wdata_frw_mem    = mem_wdata_stable_buf;

    // forwarding for mem_write_data
    mux2x1 #(64) mem_data_in_mux (
        .sel(forward_rd2_mem),
        .in0(rdata2_frw_mem),
        .in1(reg_wdata_wb),
        .out_(mem_wdata_frw_mem_tmp)
    );

       
    // assign mem_op_mem = fun3_mem;
    // (declaration moved to the forward-declaration block near the top)
    assign mem_addr = is_atomic_mem ? reg_rdata1_mem : alu_result_mem;
    

    // ============================================
    // ATOMIC ACCESS LOGIC
    // ============================================

    assign fun5_mem = csr_addr_mem[11:7]; // csr addr is fun12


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
    logic        uc_ack_q;
    `UCDBG logic uncached_stall;              // ILA: is the pipeline actually held?

    // enable the SFENCE_DRAIN_FIX plumbing
    // (lsu_store_drained from the LSU store queue) AND add l2_store_settled from
    // the cache, so the sfence.vma stall waits for BOTH the LSU queue empty AND the
    // store actually settled into the L2 data RAM (a true commit barrier).
    wire         lsu_store_drained;
    wire         l2_store_settled;
    // The cache's data-coupled INTERNAL read-hit ack
    // (inport_ack_r), driven out of l2_cache for the skew-immune HPTW own-ack. See the
    // native-ack glue below.
    wire         dcache_int_ack_o;

    // forward-declared sticky give-up state.
    // Driven in the always_ff near the L2ACK_WDOG block below; referenced here so
    // the LSU-op suppression (mem_read_i/mem_write_i) can hold off a store whose
    // give-up beacon fault is about to trap it. See the full comment block below.
    logic        giveup_fault_q;
    logic [63:0] giveup_addr_q;
    logic        giveup_is_hptw_q;
    wire         giveup_lsu_suppress = giveup_fault_q;
    // Queueless LSU (docs/LSU_QUEUE_REMOVAL_PLAN.md). Port-identical to `lsu`,
    // so the connection list below is shared verbatim between both variants.
`ifdef LSULQ
    // LSULQ: lsu_ql + a load request queue (lsu/lsulq.sv): cacheable loads with satp=Bare
    // leave MEM after one cycle and complete into the ROB later. Same connections + lq_*.
`ifdef LSUDQ
    // LSUDQ: lsulq + STORES in the same in-order queue (lsu/lsudq.sv); a store retires from
    // the ROB head only after its D$ ack. Same ports as lsulq.
    lsudq lsu_inst (
`else
    lsulq lsu_inst (
`endif
`ifdef LSULQ_SV39
        .lq_en_i         (lsulq_en_w),             // Bare, or Sv39 S/U with the pre-check passed
        .lq_pa_i         (lsulq_pa_w),
`else
        .lq_en_i         (~(|SATP_REGW[63:60])),   // satp.MODE == Bare: PA == VA, no walk
`endif
        .mem_cacheable_i (lsulq_cacheable),
        .lq_bg_req_o     (lsulq_bg_req),
        .lq_busy_o       (lsulq_busy),
`ifdef LSUDQ_CQ
        .spec_drained_o  (lsulq_spec_drained),
        .cq_busy_o       (lsulq_cq_busy),
`endif
`else
    lsu_ql lsu_inst (
`endif
        .st_cancel_i(store_fault_cancel_mem),
        .st_cancel_rob_id_i(rob_id_mem),
        .clk(clk),
        .reset_n(reset_n),

        .mem_addr_mem_i(mem_addr),
        .mem_wdata_mem_i(mem_wdata_frw_mem),
        .mem_fun3_mem_i(fun3_mem),
        .mem_rd_mem_i(rd_mem),
        // Suppress the LSU op on a PAGE fault, not just an access fault. A page-faulting store
        // still posted to the store queue (wrote memory) and a page-faulting load still issued;
        // because the store was not held at MEM its exception was reported one instruction late
        // (wrong mepc/mtval). Gating on LSULoad/StoreAmoPageFaultM mirrors the access-fault
        // gating.
        // An AMO is a STORE for fault purposes, but the load gating carries only LOAD terms and
        // lsu_ql starts its AMO FSM on (is_amo & mem_read_i), so such an AMO would run its full
        // RMW. Suppress via mem_read_i, NOT is_amo_mem_i: zeroing that reclassifies the op as a
        // plain load and it issues anyway.
        .mem_read_i(mem_to_reg_req_mem   & ~load_addr_malign_mem & ~store_amo_addr_malign_mem & ~load_access_fault_mem & ~lpf_mem_eff & ~flush_stale_mem & ~giveup_lsu_suppress & ~atomic_malign_mem
                    & ~(is_atomic_mem & (store_amo_access_fault_mem | spf_mem_eff))),
        .mem_write_i(mem_write_req_mem & ~store_amo_addr_malign_mem & ~store_amo_access_fault_mem & ~spf_mem_eff & ~flush_stale_mem & ~giveup_lsu_suppress & ~atomic_malign_mem),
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
        .lsu_txn_busy_o     (lsu_txn_busy),
`ifdef LSU_BUSY_Q
        .lsu_txn_busy_qa_o  (lsu_txn_busy_qa),
        .lsu_txn_busy_qb_o  (lsu_txn_busy_qb),
`endif
`ifdef LSU_ADDR_Q
        .lsu_busy_addr_o    (lsu_busy_addr),
`endif
`ifdef LSUDQ_HEAD_Q
        .lsu_req_addr_o     (lsu_req_addr),
`endif
`ifdef LSUDQ_BUSY_Q
        .lsu_txn_busy_q_o   (lsu_txn_busy_q),
`endif
`ifdef DSTALL_NO_DTLB
        // DSTALL_NO_DTLB: in T_IDLE / A_IDLE without serving, the dmmu access type is 0, so
        // DTLBMissM is 0 there; in every other state the FSM itself blocks a start.
`ifdef DMMU_TP_SPLIT
        // DMMU_TP_SPLIT: also hold until a paged op's pre-check is done (the dsettle window had
        // serve=0 before done; a start there would wait forever on tp_core_miss).
        .mem_hold_i         (sel_hptw | uncached_stall | dmmu_serve_mem | tp_hold),
`else
        .mem_hold_i         (sel_hptw | uncached_stall | dmmu_serve_mem),
`endif
`else
        .mem_hold_i         (DTLBMissM | sel_hptw | uncached_stall | dmmu_serve_mem),
`endif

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

`ifdef BARE_PMP_EXE
        // csr_bar_mem flushes the younger ROB entries (flush_rst) but must not reach lsu_ql: its
        // amo_unit drops the LR reservation on rob_flush_i, so a csrw mstatus between LR and SC
        // failed the SC (ACT sv39_exceptions_Zalrsc_Mmode). MEM then holds the CSR op, so every
        // flush_rst that cycle comes from the barrier and holds no LSU state.
        .rob_flush_i((flush_rst & ~csr_bar_mem) | trap),
`else
        .rob_flush_i(flush_rst | trap),
`endif
        .rob_flush_rob_id_i(rob_id_mem),
        .rob_head_i(rob_head),
        .rob_n_i(rob_n),
        .rob_head_is_store_i(rob_head_is_store),
        .lsu_st_direct_valid_o(lsu_st_direct_valid),
`ifdef LSULQ
        // merged 2026-10-13 (perf/fetch-pipeline): the ROB/RST are also flushed by a debug resume
        // (rob_flush_all = trap | dbg_ret, rob.sv trap_flush resets head/tail), so the queued and
        // speculative LSU entries must be dropped with it -- their ROB ids are reused afterwards.
        .trap_i(rob_flush_all),
`else
        .trap_i(trap),
`endif
        .lsu_stall_o(lsu_stall), // to be sent to the pipeline controller

        // hazard detection interface
        .rd_mem_i(exe_mem_bus_o.rd),
        .rs1_id_i(rs1_id),
        .rs2_id_i(rs2_id),
        .load_hazard_o(load_hazard),
        .lsu_rob_stall_o(lsu_rob_stall),
        .lsu_st_comp_valid_o(lsu_st_comp_valid)
        , .store_drained_o(lsu_store_drained)
    );
    // Load address misalignment: fires when a load EA is not naturally aligned.
    logic ld_misalign_raw;
    always_comb begin
        case (fun3_mem[1:0])
            2'b01: ld_misalign_raw = mem_addr[0];        // LH/LHU: 2-byte align
            2'b10: ld_misalign_raw = |mem_addr[1:0];     // LW/LWU: 4-byte align
            2'b11: ld_misalign_raw = |mem_addr[2:0];     // LD: 8-byte align
            default: ld_misalign_raw = 1'b0;              // LB/LBU: always aligned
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
    // hw_014: pmachecker keeps the original VA-based check (works in bare
    // mode where VA==PA). For sv39 mode, this checker is suppressed (gated below) and
    // we rely solely on the D-MMU's internal pmachecker via LSU*AccessFaultM.
    pmachecker #(P) mem_stage_pma(
        .PhysicalAddress(mem_addr[P.PA_BITS-1:0]),
        .Size(fun3_mem[1:0]),
        .CMOpM('b0),
        .AtomicAccessM(is_atomic_mem),
        .ExecuteAccessF(1'b0),
        // bare-mode PMA check: LR is a load, SC/AMO are store/AMO (was: every atomic a write)
        .WriteAccessM(mem_write_req_mem | (is_atomic_mem & (fun5_mem != 5'b00010))),
        .ReadAccessM((mem_to_reg_req_mem & ~is_atomic_mem) | (is_atomic_mem & (fun5_mem == 5'b00010))),
        .PBMemoryType(2'b00),
        .Cacheable(mem_stage_cacheable),
        .Idempotent(),
        .SelTIM(),
        .PMAInstrAccessFaultF(),
        .PMALoadAccessFaultM(pma_load_fault_pma),
        .PMAStoreAmoAccessFaultM(pma_store_amo_fault_pma)
    );
    // With satp=Bare the data-side fault is taken from this
    // PMA-only checker (the D-MMU's combined PMA|PMP fault is deliberately ignored in bare
    // mode, hw_014 v7), so S/U-mode data PMP was NEVER enforced without paging: a load or
    // store in a locked/no-R/no-W region simply ran (ACT PMPS_cfg_XWR: `lb` in locked entry 5
    // with R=0 -> Sail load-access-fault, core read 0x67; 0 data PMP traps in the whole run).
    // Add a PMP-only check on the same bare-mode PA / size / access type, at the effective
    // (MPRV-aware) privilege; pmpchecker itself only enforces M-mode on locked entries.
    logic pma_load_fault_pma, pma_store_amo_fault_pma;
    logic pmp_bare_load_fault, pmp_bare_store_fault;
    wire [1:0] pmp_bare_priv = (current_priv_mode == 2'b11 && STATUS_MPRV) ? STATUS_MPP : current_priv_mode;
    pmpchecker #(P) mem_stage_pmp (
        .PhysicalAddress(mem_addr[P.PA_BITS-1:0]),
        .EffectivePrivilegeModeW(pmp_bare_priv),
        .PMPCFG_ARRAY_REGW(PMPCFG_ARRAY_REGW),
        .PMPADDR_ARRAY_REGW(PMPADDR_ARRAY_REGW),
        .ExecuteAccessF(1'b0),
        .WriteAccessM(mem_write_req_mem | (is_atomic_mem & (fun5_mem != 5'b00010))),
        .ReadAccessM((mem_to_reg_req_mem & ~is_atomic_mem) | (is_atomic_mem & (fun5_mem == 5'b00010))),
        .Size(fun3_mem[1:0]),
        .CMOpM(4'b0),
        .PMPInstrAccessFaultF(),
        .PMPLoadAccessFaultM(pmp_bare_load_fault),
        .PMPStoreAmoAccessFaultM(pmp_bare_store_fault)
    );
`ifdef BARE_PMP_EXE
    // BARE_PMP_EXE (2026-10-13): the bare-mode PMA + PMP access check runs on the EXE-stage
    // address and its verdict rides in a flop beside exe_mem_reg (same wen / clear), so MEM reads
    // a register instead of pmpaddr/pmpcfg -> TOR compare -> fault -> exception -> ROB (1,098
    // endpoints, -0.433 @152.9 MHz). Bare / M-mode ops skip the pre-check, so a MEM-side latch
    // would cost a cycle; this costs none. The inputs it reads that can change between EXE and
    // MEM are the PMP CSRs and mstatus (MPRV/MPP): a write to those is a refetch barrier
    // (csr_bar_mem) so no younger op carries a pre-write verdict. a_bare_pmp_exe checks equality.
`ifdef BARE_ADDR_ADD
    // BARE_ADDR_ADD (2026-10-13): a dedicated rs1 + imm adder for the EXE-stage bare check, so the
    // ALU operand-2 mux (fo 82), op select and result mux are not in front of the PMP compare
    // (ALU -> bare_fault_reg, -0.289 @152.9 MHz). A load/store address is rs1 + imm, which is
    // what the ALU produces for it; a_bare_addr_add checks that.
    wire [63:0] bare_ls_addr_exe = rdata1_frw_exe + imm_exe;
    wire [63:0] bare_addr_exe = is_atomic_exe ? rdata1_frw_exe : bare_ls_addr_exe;
`ifndef SYNTHESIS
    a_bare_addr_add: assert property (@(posedge clk) disable iff (!reset_n)
        (inst_valid_exe & ~is_atomic_exe & (mem_to_reg_exe | mem_write_exe)) |-> (bare_ls_addr_exe == result_exe));
`endif
`else
    wire [63:0] bare_addr_exe = is_atomic_exe ? rdata1_frw_exe : result_exe;
`endif
    wire [4:0]  bare_fun5_exe = csr_addr_exe[11:7];
    wire        bare_wr_exe   = mem_write_exe | (is_atomic_exe & (bare_fun5_exe != 5'b00010));
    wire        bare_rd_exe   = (mem_to_reg_exe & ~is_atomic_exe) | (is_atomic_exe & (bare_fun5_exe == 5'b00010));
    logic bx_pma_ld, bx_pma_st, bx_pmp_ld, bx_pmp_st;
    pmachecker #(P) exe_stage_pma(
        .PhysicalAddress(bare_addr_exe[P.PA_BITS-1:0]), .Size(fun3_exe[1:0]), .CMOpM('b0),
        .AtomicAccessM(is_atomic_exe), .ExecuteAccessF(1'b0),
        .WriteAccessM(bare_wr_exe), .ReadAccessM(bare_rd_exe), .PBMemoryType(2'b00),
        .Cacheable(), .Idempotent(), .SelTIM(), .PMAInstrAccessFaultF(),
        .PMALoadAccessFaultM(bx_pma_ld), .PMAStoreAmoAccessFaultM(bx_pma_st));
    pmpchecker #(P) exe_stage_pmp(
        .PhysicalAddress(bare_addr_exe[P.PA_BITS-1:0]), .EffectivePrivilegeModeW(pmp_bare_priv),
        .PMPCFG_ARRAY_REGW(PMPCFG_ARRAY_REGW), .PMPADDR_ARRAY_REGW(PMPADDR_ARRAY_REGW),
        .ExecuteAccessF(1'b0), .WriteAccessM(bare_wr_exe), .ReadAccessM(bare_rd_exe),
        .Size(fun3_exe[1:0]), .CMOpM(4'b0), .PMPInstrAccessFaultF(),
        .PMPLoadAccessFaultM(bx_pmp_ld), .PMPStoreAmoAccessFaultM(bx_pmp_st));
    logic [1:0] bare_fault_q;   // {load, store/amo}
    n_bit_reg_wclr #(.n(2)) bare_fault_reg (
        .clk(clk), .reset_n(reset_n),
        .clear((exe_mem_reg_clr & mem_wb_reg_en) | trap | (trap_ret_mem & mem_wb_reg_en) | ((is_div_exe | is_mul_exe) & exe_mem_reg_en)),
        .wen(exe_mem_reg_en),
        .data_i({bx_pma_ld | bx_pmp_ld, bx_pma_st | bx_pmp_st}),
        .data_o(bare_fault_q));
    assign pma_load_fault_mem      = bare_fault_q[1];
    assign pma_store_amo_fault_mem = bare_fault_q[0];
`ifndef SYNTHESIS
    a_bare_pmp_exe: assert property (@(posedge clk) disable iff (!reset_n)
        (inst_valid_mem & ~lsu_txn_busy) |-> (bare_fault_q == {pma_load_fault_pma | pmp_bare_load_fault,
                                                               pma_store_amo_fault_pma | pmp_bare_store_fault}));
`endif
`else
    assign pma_load_fault_mem      = pma_load_fault_pma      | pmp_bare_load_fault;
`ifdef LSULQ
`ifndef LSULQ_SV39
    assign lsulq_cacheable = mem_stage_cacheable;
`endif
`endif
    assign pma_store_amo_fault_mem = pma_store_amo_fault_pma | pmp_bare_store_fault;
`endif

    // Zicclsm: when ZICCLSM_SUPPORTED and address is cacheable, misaligned
    // loads/stores are handled in hardware — suppress the fault.
    // Misaligned atomics still fault (they become access faults per spec).
    logic zicclsm_suppress;
    assign zicclsm_suppress = P.ZICCLSM_SUPPORTED & mem_stage_cacheable;

    assign load_addr_malign_mem = mem_to_reg_req_mem & ~is_atomic_mem & ld_misalign_raw
                                  & ~zicclsm_suppress;
    // A misaligned LR/SC/AMO raises an ACCESS fault, not an address-misaligned exception.
    // Priv spec §3.6.4: LR/SC always raise when misaligned, a misaligned AMO without a MAG
    // PMA raises, and implementations may raise access-fault instead of address-misaligned
    // to signal the instruction should not be emulated by a trap handler (OpenSBI emulates
    // only plain loads/stores). §3.1.15: LR raises LOAD exceptions, SC/AMO raise store/AMO
    // exceptions -- the old path reported cause 6 for LR too. Like the misaligned exception
    // it replaces, it outranks the page fault.
    assign atomic_malign_mem  = is_atomic_mem & st_misalign_raw;
    wire atomic_malign_lr_mem = atomic_malign_mem & (fun5_mem == 5'b00010);
    wire atomic_malign_laf    = atomic_malign_lr_mem;
    wire atomic_malign_saf    = atomic_malign_mem & ~atomic_malign_lr_mem;
    assign store_amo_addr_malign_mem = mem_write_req_mem & ~is_atomic_mem & st_misalign_raw
                                       & ~zicclsm_suppress;
    // hw_014 v7: use mem_stage_pma in BARE mode only, LSU*AccessFaultM in
    // SV39 mode only. Never OR them — the D-MMU's internal pmachecker fires spurious
    // faults on legit MMIO/DRAM stores in bare mode (verified Phase 12 WFI loop on
    // store to UART IER 0x20000004 and DRAM 0x80046e48).
    wire mmu_active_w = (|SATP_REGW[63:60]);
    // The L2 outport lost-beat watchdog, after exhausting its retries, FORCES a refill
    // completion with stale/zeroed read data and read_error_q=1. That error was DROPPED (the
    // port was unconnected), so the core consumed a whole-pointer ZERO silently. Route it
    // into the architectural load/store ACCESS-FAULT so a give-up (or a real AXI
    // SLVERR/DECERR) becomes a clean oops with a faulting PC. Gated to the core's own data
    // access (~sel_hptw) and to the completion cycle, so it fires exactly on the corrupt op.
    // VCS single-pass fwd-decl: net driven by the .inport_error_o port connection later.
    wire dcache_giveup_error_w;
`ifdef GIVEUP_STICKY_ONLY
    // GIVEUP_STICKY_ONLY (2026-10-15, fmax): the live term put the D$ ack (C_ACTIVE & ~CacheStall, the
    // tag compare) on lsudq's mem_read_i / mem_write_i and so on lsu_stall and every pipeline enable
    // (m150_bppe what-if after DBG_QUIET_Q: D$ -> RST -0.79, ROB -0.64, SQ -0.63). With LSUDQ the D$
    // op is usually an LQ/SQ entry, not the MEM instruction, so the live attribution was not exact
    // anyway. The sticky giveup_fault_q below still turns every give-up into a precise access fault on
    // the next valid MEM instruction (stval = give-up address). Only a bus give-up changes behaviour.
    wire l2_giveup_err_mem = 1'b0;
`else
    wire l2_giveup_err_mem = dcache_giveup_error_w & dcache_ack_o & ~sel_hptw;
`endif
`ifdef DFAULT_Q
    // DFAULT_Q (2026-10-08): D-MMU faults reach the MEM stage only through the precheck flops,
    // never live. The live D-TLB -> PA -> PMP -> fault cone headed every failing path of the
    // 81.25 MHz cut4b build (-> exception_mem / LSU request gating / dfault arming -> ROB).
    // dprecheck_hold holds MEM through the detect cycle, so the fault is delivered one cycle
    // later from the flop instead: +1 cycle on a faulting paged access, nothing otherwise.
    assign load_access_fault_mem      = (mmu_active_w ? precheck_laf_q : pma_load_fault_mem)
`else
    assign load_access_fault_mem      = (mmu_active_w ? ((`DMMU_LAF & dmmu_serve_mem) | precheck_laf_q) : pma_load_fault_mem)
`endif
                                        | (l2_giveup_err_mem & mem_to_reg_req_mem)
                                        | atomic_malign_laf
                                        ;
`ifdef DFAULT_Q
    assign store_amo_access_fault_mem = (mmu_active_w ? precheck_saf_q : pma_store_amo_fault_mem)
`else
    assign store_amo_access_fault_mem = (mmu_active_w ? ((`DMMU_SAF & dmmu_serve_mem) | precheck_saf_q) : pma_store_amo_fault_mem)
`endif
                                        | (l2_giveup_err_mem & (mem_write_req_mem | is_atomic_mem))
                                        | atomic_malign_saf
                                        ;
    // assign atomic_unit_stall = 1'b0;


    assign mem_write_mem_o = mem_write_mem; // connect with lsu
    assign mem_addr_mem_o  = mem_addr_mem;   // connect with lsu
    // assign mem_wdata_mem_o = mem_wdata_mem; // connect with lsu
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

    wire  memop_in_mem = inst_valid_mem & (mem_to_reg_req_mem | mem_write_req_mem)
                       & mmu_active_w & (effective_priv != 2'b11);
    // Privilege-settle guard (mirrors the proven I-side `ifault_settle`): for a few cycles
    // around a trap / trap return the DMMU still checks with the OLD privilege, so a U-page
    // access seen "from S" raises a transient, meaningless permission fault. Sampling it here
    // armed the deferred EPC and corrupted the NEXT trap's return address — u_fetch then
    // stopped after exactly one S<->U trip.
    logic [2:0] dsettle_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) dsettle_q <= 3'b0;
        else          dsettle_q <= {dsettle_q[1:0], (trap | trap_ret_mem | dbg_ret)};
    // REGISTERED ONLY (no combinational trap/trap_ret term): the combinational `trap` here
    // closed a loop trap -> dsettle -> dmmu_serve_mem -> DMMU fault -> exception_mem -> ROB
    // -> trap (Vivado DRC LUTLP-1, 1951 LUTs; Verilator UNOPTFLAT on `trap`). The 3-cycle
    // registered window still covers the privilege settle (the IC FSM itself waits 2).
    wire  dsettle = |dsettle_q;
    // The D$ takes its PA from the DMMU output, so lending the DMMU while the LSU has a
    // transaction in flight hands it a foreign PA: it cannot complete, the stall starves the
    // I$ ack and the IC FSM times out. Wait for the LSU to be idle; an in-flight op finishes
    // on the cache ack, not on retirement, so this cannot deadlock.
    // A store in MEM whose pre-check has not resolved must NOT retire, or a late page fault
    // has no live entry, the design blames rob_head, and older in-flight loads are flushed
    // with their writebacks lost. Hold ONLY a real DMMU pre-check candidate --
    // `is_dcacheable` is the discriminator, since an uncached store's pre-check never
    // resolves and holding it is a circular wait. Release on fault DELIVERY, not detection;
    // exactly one of precheck_done_q, dfault_delivered_q or mem_wb_reg_clr always arrives.
    logic dfault_delivered_q;   // assigned below, after dfault_fire is declared
`ifdef TRAP_DMMU_CUT
    // TRAP_DMMU_CUT (2026-10-07): the live is_dcacheable put the whole dmmu (TLB CAM, PMA, PMP
    // on mem_addr) into rob head_blocked -> commit_exception / rob_head_commit -> `trap`, the
    // front half of every fmax50 top-10 path. pb_uc_q is the same discriminator proven by a
    // clean pre-check of THIS MEM instruction (precheck_clean implies dmmu_serve_mem), cleared
    // on the precheck_done_q condition, so it never outlives the instruction. Until it sets the
    // store is held, a superset of today's hold; an uncached store cannot issue before its
    // pre-check anyway (dprecheck_uc_block), so the extra hold is at most ~1 cycle on MMIO.
    //
    // pb_exc_q releases on ANY exception stamped for this MEM instruction. Needed because a
    // walker-owned page fault (hptw_*_own, e.g. a non-leaf PTE with D/A/U set) reaches the ROB
    // through exception_mem with dfault_fire=0, so neither precheck_done_q nor
    // dfault_delivered_q ever arrives; the flag-off design only trapped because the live
    // is_dcacheable happened to read 0 in that cycle. Holding it re-walked forever
    // (ACT sv39_nleaf_pte_DAU_{S,U}mode). Registered, so the head releases on the cycle the
    // stamped entry is first visible -- the same cycle the flag-off design traps.
    logic pb_uc_q, pb_exc_q;   // assigned after precheck_clean below
    wire precise_block_w = memop_in_mem & mem_write_req_mem
                         & ~pb_uc_q
                         & ~pb_exc_q
                         & ~precheck_done_q
                         & ~dfault_delivered_q;
`else
    wire precise_block_w = memop_in_mem & mem_write_req_mem
                         & is_dcacheable
                         & ~precheck_done_q
                         & ~dfault_delivered_q;
`endif
    assign dmmu_serve_mem = memop_in_mem & ~precheck_done_q & ~precheck_fault_q
                          & ~uncached_stall & ~dsettle & ~lsu_txn_busy;
    wire  dfault_any_now = LSULoadPageFaultM | LSUStoreAmoPageFaultM
                         | LSULoadAccessFaultM | LSUStoreAmoAccessFaultM;
    wire  precheck_clean = dmmu_serve_mem & ~DTLBMissM & ~sel_hptw & ~dfault_any_now;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            precheck_clean_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) precheck_clean_q <= 1'b0;
        else                                     precheck_clean_q <= precheck_clean;
`ifdef TRAP_DMMU_CUT
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                              pb_uc_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr)   pb_uc_q <= 1'b0;
        else if (precheck_clean & ~is_dcacheable)  pb_uc_q <= 1'b1;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                              pb_exc_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr)   pb_exc_q <= 1'b0;
        else if (exception_mem & inst_valid_mem)   pb_exc_q <= 1'b1;
`endif
`ifdef DMMU_TP_SPLIT
    // DMMU_TP_SPLIT (2026-10-12): the core D$ / uncached request gating no longer reads the live
    // D-TLB (DTLBMissM) or the PMA on its PA (is_dcacheable). At 152.9 MHz the walker-state ->
    // dmmu VA mux -> D-TLB CAM -> PA -> PMA -> request -> D$ adapter accept CE chain was the worst
    // path (-0.622). A paged S/U op uses its pre-check verdict instead: miss = ~precheck_done_q,
    // cacheable = is_dcacheable latched on the clean cycle (the translation cannot change while
    // MEM holds the op, see PRECHK_1CLEAN). Bare / M-mode ops never translate (DTLBMissM = 0) and
    // take cacheability from the MEM-stage PMA on the same address (mem_stage_cacheable).
    // Sim assertions a_tp_* below compare every rewritten term with the live original.
    // Enable on every serve cycle, not on precheck_clean: precheck_clean carries the whole
    // D-TLB -> PMP fault cone, and synth -retiming folded the flop back into it (cut9: the
    // walker -> TLB -> PMP -> precheck_*_q paths went 17 -> 22 levels, -0.60 -> -1.78). The last
    // serve cycle before precheck_done_q is the clean cycle, so the held value is the same.
    // dont_touch keeps both new flops out of retiming.
    (* dont_touch = "true" *) logic pchk_cacheable_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            pchk_cacheable_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) pchk_cacheable_q <= 1'b0;
        else if (dmmu_serve_mem & ~sel_hptw)     pchk_cacheable_q <= is_dcacheable;
    // A started lsu_ql transaction can outlive its MEM instruction (a trap clears MEM while a
    // store is in flight, LSU_QL_TRAPSAFE). Freeze the verdict for the whole transaction: track it
    // while lsu_txn_busy=0 and use the value from the start cycle while busy. A paged transaction
    // starts only after its pre-check is done (tp_hold), so its miss term is 0 while busy.
    wire tp_paged = mmu_active_w & (effective_priv != 2'b11);
    wire tp_cache_idle = tp_paged ? pchk_cacheable_q : mem_stage_cacheable;
    (* dont_touch = "true" *) logic tp_cache_hold_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)           tp_cache_hold_q <= 1'b0;
        else if (!lsu_txn_busy) tp_cache_hold_q <= tp_cache_idle;
    assign tp_core_miss      = ~lsu_txn_busy & tp_paged & ~precheck_done_q;
    assign tp_core_cacheable = lsu_txn_busy ? tp_cache_hold_q : tp_cache_idle;
    assign tp_hold           = memop_in_mem & ~precheck_done_q;
    `define TP_MISS  tp_core_miss
    `define TP_CACHE tp_core_cacheable
`else
    `define TP_MISS  DTLBMissM
    `define TP_CACHE is_dcacheable
`endif
    wire  precheck_resolved = precheck_clean & precheck_clean_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            precheck_done_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) precheck_done_q <= 1'b0;
`ifdef PRECHK_1CLEAN
`ifndef PRECHK_HOLD_Q
  `error "PRECHK_1CLEAN requires PRECHK_HOLD_Q"
`endif
        // PRECHK_1CLEAN (2026-10-12): one clean cycle resolves the pre-check. While MEM holds the
        // op its translation inputs cannot change (satp/status/priv/PMP only via MEM instructions,
        // traps or flushes, which clear these flops; D-TLB written only by a D-walk). The one
        // second-cycle hazard, a Svadu A/D update, is excluded by ~DTLBMissOrUpdateDAM.
        // -1 cycle per paged S/U memop.
        else if (precheck_clean & ~DTLBMissOrUpdateDAM) precheck_done_q <= 1'b1;
`else
        else if (precheck_resolved)              precheck_done_q <= 1'b1;
`endif
    wire  precheck_fault_now = dmmu_serve_mem & dfault_any_now;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            begin precheck_fault_q <= 1'b0; precheck_lpf_q <= 1'b0; precheck_spf_q <= 1'b0; end
        else if (mem_wb_reg_en | mem_wb_reg_clr) begin precheck_fault_q <= 1'b0; precheck_lpf_q <= 1'b0; precheck_spf_q <= 1'b0; end
        else begin
            if (precheck_fault_now)                     precheck_fault_q <= 1'b1;
            if (dmmu_serve_mem & LSULoadPageFaultM)     precheck_lpf_q <= 1'b1;
            if (dmmu_serve_mem & LSUStoreAmoPageFaultM) precheck_spf_q <= 1'b1;
        end
    end
    // Latch pre-check ACCESS faults like page faults.
    // A DMMU access fault (PMP / unbacked PA) is only visible while dmmu_serve_mem is high;
    // the next cycle precheck_fault_q drops dmmu_serve_mem, so load/store_access_fault_mem
    // fell back to 0 while the fault was still asserted. If MEM was stalled in that single
    // cycle the exception was lost and the store went out anyway (ACT sv39_exceptions_Smode:
    // `sw` to VA 0x140000010 -> PA 0x10 took no trap; probe: saf_mem=1 for one cycle with
    // mem_wb_reg_en=0, then 0, then the store launched on the uncached path).
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            begin precheck_laf_q <= 1'b0; precheck_saf_q <= 1'b0; end
        else if (mem_wb_reg_en | mem_wb_reg_clr) begin precheck_laf_q <= 1'b0; precheck_saf_q <= 1'b0; end
        else begin
            if (dmmu_serve_mem & `DMMU_LAF)     precheck_laf_q <= 1'b1;
            if (dmmu_serve_mem & `DMMU_SAF) precheck_saf_q <= 1'b1;
        end
    end
`ifdef LSULQ_SV39
    // LSULQ_SV39: the D-MMU output is the MEM load's own translation only while the pre-check
    // serves it, and precheck_resolved is the last such cycle. Latch the PA and its PMA
    // cacheability there; the load is pushed on the next (precheck_done_q) cycle. Valid for
    // the MEM instruction until it leaves MEM, exactly like precheck_done_q.
    logic [63:0] lsulq_pa_q;
    logic        lsulq_pa_cacheable_q;
`ifdef LSULQ_PA_SERVE
    // LSULQ_PA_SERVE (200 MHz plan, cut Q, 2026-10-14): load on EVERY serve cycle instead of only
    // the clean one. The clean cycle is the last serve cycle (precheck_done_q sets and drops
    // dmmu_serve_mem), so the register still holds the clean cycle's PA when it is used; earlier
    // serve cycles (miss, walk) load values nobody reads (lsulq_en_w needs precheck_done_q). Takes
    // the D-TLB -> PA -> PMP -> FirstMatch verdict off the 61-wide clock enable.
`ifndef PRECHK_1CLEAN
    `error "LSULQ_PA_SERVE assumes PRECHK_1CLEAN (done on the first clean cycle)"
`endif
    wire lsulq_pa_latch = dmmu_serve_mem;
`elsif PRECHK_1CLEAN
    // PRECHK_1CLEAN (merge 2026-10-14): the pre-check now resolves on its FIRST clean cycle
    // (precheck_done_q <= precheck_clean & ~DTLBMissOrUpdateDAM) and serve drops right after, so
    // precheck_resolved (two clean cycles) never fires: latch on the cycle done_q sets instead,
    // or a queued Sv39 load would carry a stale PA. a_lsulq_pa_fresh checks it.
    wire lsulq_pa_latch = precheck_clean & ~DTLBMissOrUpdateDAM;
`else
    wire lsulq_pa_latch = precheck_resolved;
`endif
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)               begin lsulq_pa_q <= '0;           lsulq_pa_cacheable_q <= 1'b0; end
        else if (lsulq_pa_latch)    begin lsulq_pa_q <= mem_addr_mem; lsulq_pa_cacheable_q <= is_dcacheable; end
`ifndef SYNTHESIS
    // The PA must be captured on the very cycle the pre-check resolves (precheck_done_q sets).
    a_lsulq_pa_fresh: assert property (@(posedge clk) disable iff (!reset_n)
        $rose(precheck_done_q) |-> $past(lsulq_pa_latch));
`ifdef LSULQ_PA_SERVE
    // reference copy with the original latch condition; equal whenever the PA is used
    logic [63:0] lsulq_pa_ref_q; logic lsulq_pa_ref_c_q;
    always_ff @(posedge clk) if (precheck_clean & ~DTLBMissOrUpdateDAM) begin
        lsulq_pa_ref_q <= mem_addr_mem; lsulq_pa_ref_c_q <= is_dcacheable; end
    a_lsulq_pa_serve: assert property (@(posedge clk) disable iff (!reset_n)
        (mmu_active_w & memop_in_mem & precheck_done_q & ~precheck_fault_q)
        |-> (lsulq_pa_q == lsulq_pa_ref_q) && (lsulq_pa_cacheable_q == lsulq_pa_ref_c_q));
`endif
`endif
    // Bare: PA == VA (bare PMA checker). Sv39 S/U: only after a clean pre-check. Effective-M
    // loads with satp != Bare (memop_in_mem = 0) are not queued: their D-MMU fault checks run
    // on the live LSU output, which a background request would occupy.
    assign lsulq_en_w      = ~mmu_active_w | (memop_in_mem & precheck_done_q & ~precheck_fault_q);
    assign lsulq_pa_w      = mmu_active_w ? lsulq_pa_q : mem_addr;
    assign lsulq_cacheable = mmu_active_w ? lsulq_pa_cacheable_q : mem_stage_cacheable;
`endif
`ifdef PRECHK_HOLD_Q
`ifndef DFAULT_Q
  `error "PRECHK_HOLD_Q requires DFAULT_Q"
`endif
    // PRECHK_HOLD_Q (2026-10-09): release on "this MEM op was clean LAST cycle" (precheck_clean_q)
    // instead of the live precheck_resolved = clean & clean_q, taking the D-TLB -> PA -> PMP
    // verdict off hptw_pipeline_stall -> atomic_unit_stall -> every pipeline enable (the 81 MHz
    // limiter). The two forms differ only when clean_q & ~clean, which for a held MEM op is
    // reachable only with sel_hptw=1 (an I-walk start); hptw_stall is then 1 in the same OR, so
    // atomic_unit_stall is unchanged. precheck_done_q still needs two clean cycles.
    assign dprecheck_hold = memop_in_mem & ~precheck_done_q & ~precheck_fault_q & ~precheck_clean_q;
`elsif DFAULT_Q
    // DFAULT_Q: no ~precheck_fault_now -- hold through the detect cycle; the fault is delivered
    // from precheck_*_q the next cycle, when precheck_fault_q releases the hold.
    assign dprecheck_hold = memop_in_mem & ~precheck_done_q & ~precheck_resolved
                          & ~precheck_fault_q;
`else
    assign dprecheck_hold = memop_in_mem & ~precheck_done_q & ~precheck_resolved
                          & ~precheck_fault_now & ~precheck_fault_q;
`endif
    assign dprecheck_st_pending = dprecheck_hold & mem_write_req_mem;
    // The store commits BEFORE it is translated (proved: gating that commit starves the page
    // walker — the LSU then has no address, lsu_va=0, and the walk loops forever). So let it
    // commit, and instead: (1) stall commit of instructions BEHIND it while its pre-check is
    // in flight, so nothing younger retires and nothing gets re-executed by the later sret;
    // (2) deliver the exception to the still-live ROB head; (3) override epc with the store's
    // own PC (captured here while it is still the MEM instruction) so sret re-executes it.
    logic [63:0] dfault_pc_q;
    logic        dfault_armed_q;
    // The deferred store page fault must be stamped on the FAULTING STORE's own ROB entry,
    // never on whatever sits at the head. Forcing rob_id_mem to rob_head attributes the
    // exception to an older, still-in-flight instruction: the ROB's selective flush then
    // uses distance 0 and wipes everything younger (the remaining loads AND the store), the
    // head "commits" an exception it never caused, and epc is overridden to the store's PC.
    // Every instruction between head and store is flushed and never re-executed, so their
    // register writebacks are lost and later stores write stale registers.
    logic [$clog2(ROB_DEPTH)-1:0] dfault_rob_id_q;
    logic                         dfault_live_q;
    // PAGE FAULTS ONLY. Redirecting every DMMU-flagged fault to the ROB head corrupted the
    // tval of ordinary MEM-stage exceptions: a misaligned load reported mtval=0. Misaligned
    // loads are not delegated (medeleg bit 4 clear), so OpenSBI emulates them in M-mode from
    // mtval and mtval=0 silently returns garbage from PA 0. Non-page faults keep the original
    // MEM-stage attribution.
    // DMMU ACCESS faults (PMP / unbacked PA) share the page faults' problem -- the
    // pre-checked store's ROB entry can retire before the fault is known, so a plain
    // MEM-stage exception has no live entry and is dropped. They use the deferred path too.
    // Misaligned faults stay excluded: they are not DMMU faults.
`ifdef DFAULT_Q
    // DFAULT_Q: arm from the registered fault (a level until MEM advances; dfault_armed_q stops a
    // re-arm). MEM still holds the faulting access on this cycle (dprecheck_hold above), so
    // current_pc_mem / rob_id_mem are still its own.
    wire         pf_now      = precheck_lpf_q | precheck_spf_q | precheck_laf_q | precheck_saf_q;
`else
    wire         pf_now      = dmmu_serve_mem & (LSULoadPageFaultM | LSUStoreAmoPageFaultM
                                                | `DMMU_LAF | `DMMU_SAF);
`endif
    logic        pf_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            pf_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) pf_q <= 1'b0;
        else if (pf_now)                         pf_q <= 1'b1;
    wire         dfault_fire = pf_now | pf_q;
    // B-3: set when the deferred fault is actually STAMPED into the ROB; cleared when the memop
    // leaves MEM. Declared earlier (near precise_block_w) so the hold can reference it.
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                            dfault_delivered_q <= 1'b0;
        else if (mem_wb_reg_en | mem_wb_reg_clr) dfault_delivered_q <= 1'b0;
        else if (exception_mem & dfault_fire)    dfault_delivered_q <= 1'b1;
    // MEASURED: exception_mem stays asserted ~10 cycles and pf_now
    // re-fires for LATER MEM instructions, so re-deriving the target each cycle made it drift
    // 12 -> 13, go dead, and fall back to rob_head -- stamping the innocent OLDER load again
    // and reintroducing the very bug this fix exists to remove.
    // BOOM's discipline (v4 rob.scala:437 `rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx))`)
    // is that a late LSU fault carries ONE fixed rob_idx, decided once. Freeze both the target
    // and its liveness at the ARMING cycle and never re-evaluate them while armed.
    wire arming_w = pf_now & ~dfault_armed_q;
    wire [$clog2(ROB_DEPTH)-1:0] dfault_tgt_id_w   = arming_w ? rob_id_mem : dfault_rob_id_q;
    wire                         dfault_tgt_live_w;                       // liveness of candidate
    wire                         dfault_use_tgt_w  = arming_w ? dfault_tgt_live_w : dfault_live_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                            begin dfault_pc_q <= '0; dfault_armed_q <= 1'b0; end
        else if (trap)                           begin                    dfault_armed_q <= 1'b0; end
        // The armed entry was flushed/recycled without ever trapping: disarm, or the epc
        // override would linger and hijack a later unrelated trap.
        else if (dfault_armed_q & dfault_live_q & ~dfault_tgt_live_w)
                                                 begin                    dfault_armed_q <= 1'b0; end
        else if (pf_now & ~dfault_armed_q) begin
            dfault_pc_q    <= current_pc_mem;    // still the faulting load/store
            dfault_armed_q <= 1'b1;
            dfault_rob_id_q <= rob_id_mem;       // ...and ITS rob entry, not the head's
            dfault_live_q   <= dfault_tgt_live_w; // ...and whether that entry was LIVE then
        end
    end
    // Candidate entry for the deferred fault. On the ARMING cycle the faulting store is still
    // the MEM instruction, so rob_id_mem is its id; later cycles use the captured id.
    // Liveness is queried combinationally from the ROB (registers only, so no comb loop).
    // The epc override must be qualified. Delaying delivery until the store reaches the head
    // makes the armed window long, and dfault_armed_q clears only on `trap` -- so during that
    // window the override forced dfault_pc_q onto whatever trap was taken next, returning an
    // unrelated exception to the wrong PC. When we stamped the store's OWN entry the override
    // is valid only for that entry's trap; on the rob_head fallback the window is short, so
    // the original unqualified behaviour is kept there.
    wire  dfault_epc_valid_w = dfault_armed_q
                             & (dfault_live_q ? (commit_rob_id == dfault_rob_id_q) : 1'b1);
    // Hold back ONLY younger instructions, never the faulting store itself, and do NOT block
    // commit: blocking it via lsu_rob_stall desynchronises the ROB from the LSU, because
    // rob.sv's commit_store is not gated by lsu_rob_stall -- the store unit consumed the
    // commit while the ROB never retired the head, leaving a head store with no queue entry
    // that could never retire. It is also unnecessary: while the pre-checked store is held
    // in MEM nothing younger can pass MEM, so nothing younger can retire before the fault.
    wire  dfault_commit_block = 1'b0;
    // an access fault on the page-table READ of a data walk takes
    // the type of the ORIGINAL access (Priv spec: implicit PTE accesses raise the exception of the
    // explicit access that caused the walk). While the MEM data access is served and the walker
    // runs, the D-MMU's pmpchecker sees the PTE read and flags a LOAD access fault even for a
    // store (ACT sv39_pmp_on_pte_Smode: PMP-protected page-table page, store -> cause 5, Sail 7).
    // Outside a walk the D-MMU classification is unchanged; attribution is unchanged too.
    wire dmmu_walk_af = sel_hptw & (LSULoadAccessFaultM | LSUStoreAmoAccessFaultM);
    assign dmmu_laf_cls = sel_hptw ? (dmmu_walk_af & ~`DMMU_WR_REQ) : LSULoadAccessFaultM;
    assign dmmu_saf_cls = sel_hptw ? (dmmu_walk_af &  `DMMU_WR_REQ) : LSUStoreAmoAccessFaultM;
    // the pre-checked store faulted -> drop its (already committed) LSU entry
    assign store_fault_cancel_mem = dmmu_serve_mem & mem_write_req_mem & ~is_atomic_mem
                                  & (LSUStoreAmoPageFaultM | `DMMU_SAF);
    // The HPTW-originated terms are NOT gated by dmmu_serve_mem: during a walk the DMMU is
    // not serving the MEM stage, which is exactly why these faults were being dropped.
`ifdef DFAULT_Q
    assign lpf_mem_eff = precheck_lpf_q | hptw_lpf_own;   // hptw_*_own come from the walker's Delay flops
    assign spf_mem_eff = precheck_spf_q | hptw_spf_own;
`else
    assign lpf_mem_eff = (LSULoadPageFaultM     & dmmu_serve_mem) | precheck_lpf_q | hptw_lpf_own;
    assign spf_mem_eff = (LSUStoreAmoPageFaultM & dmmu_serve_mem) | precheck_spf_q | hptw_spf_own;
`endif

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
    // dcache refill bus-error / outport-watchdog
    // give-up flag (inport_error_o = error_q). Was unconnected -> silent corruption.
    // (declaration moved up for VCS single-pass; see fwd-decl above)
    bit wait_for_dcache_ready;
    bit [63:0] aligned_wdata;


    always_comb 
        begin
            dcache_wstb = 8'h00;
            if(mem_write_mem && ~`TP_MISS && ~sel_hptw && `TP_CACHE)
                begin
                   dcache_wstb = mem_wsel_mem;
                    // case(fun3_mem)
                    // 3'b000: dcache_wstb = 8'h01 << hptw_muxed_addr[2 : 0]; //Store byte
                    // 3'b001: dcache_wstb = 8'h03 << hptw_muxed_addr[2 : 0]; //Store half word
                    // 3'b010: dcache_wstb = 8'h0F << hptw_muxed_addr[2 : 0]; //Store word
                    // 3'b011: dcache_wstb = 8'hFF; //Store double word
                    // default: dcache_wstb = 8'h00;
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
            // No D$ transaction may START while the DMMU is lent to the MEM-stage pre-check:
            // the D$ takes its PA from the DMMU, so a request accepted now carries the
            // pre-check's PA and can never complete once the port is handed back (measured:
            // I$ and D$ both silent for ~200 cycles right after `serve` drops, every store).
            dcache_rd_gated = core_mem_read & ~`TP_MISS & `TP_CACHE & ~dmmu_serve_mem;
            dcache_wr_gated = (`TP_MISS | ~`TP_CACHE | dmmu_serve_mem) ? 8'h00 : dcache_wstb;
        end
    end

    always_comb begin
        // if(mem_write_mem)
        // begin
        // aligned_wdata = mem_wdata_mem << (hptw_muxed_addr[2:0] * 8);
        // end
        // else
            aligned_wdata = mem_wdata_mem;
    end


    logic [63:0] dcache_addr_muxed;

    // If HPTW is active, use the HPTW address (which is Physical).
    // If Core is active, use the DMMU Output (mem_addr_mem), which is Physical.
    // NOTE: hptw_muxed_addr is the VA when sel_hptw=0. We must NOT use it then.
    assign dcache_addr_muxed = sel_hptw ? hptw_muxed_addr[63:0] : mem_addr_mem;

    // fence.i must make this hart's prior cached stores visible to its own instruction
    // fetch. The D-cache is write-back and the I-cache is a SEPARATE AXI master refilling
    // from DRAM, so freshly-written code sits dirty in the D-cache while the invalidated
    // I-cache refills stale DRAM. On a fence.i, pulse the D-cache whole-cache dirty-line
    // write-back FSM exactly once (edge-detect fenceiM) so the dirty lines drain before the
    // post-fence.i refetch, which is held off until the flush settles.
    logic fencei_dc_seen_q;
    logic fencei_dc_flush_pulse;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)        fencei_dc_seen_q <= 1'b0;
        else if (~fenceiM)   fencei_dc_seen_q <= 1'b0;  // re-arm when fence.i leaves MEM
        else if (fenceiM)    fencei_dc_seen_q <= 1'b1;  // latch: pulse consumed
    assign fencei_dc_flush_pulse = fenceiM & ~fencei_dc_seen_q;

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
`ifdef GIVEUP_DETECT
    // Watchdog-timeout taps from l2_cache_outport (GIVEUP_DETECT). read_retry pending =
    // the read watchdog TIMED OUT and RE-ISSUED (the #1 AXI4 same-ID-ownership precondition).
    // These decide whether the bridge-watchdog branch is even ARMED on real boots.
    wire          gd_retry;       // read_retry_q: a re-issue is pending (each timeout)
    wire [3:0]    gd_retry_cnt;   // read_retry_cnt_q (low 4b): retries attempted this txn
`endif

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

    // The L2 request address is presented LIVE. Holding it stable across a stall was tried
    // and regressed Sv39 giga-page walks: during a walk the request address legitimately
    // advances across a stall, so a held address presents a STALE PTE address and corrupts
    // the walk. The in-L2 read-row settle hold is what removes the read-row settling race.
    wire [31:0] dcache_addr_to_l2   = dcache_addr_muxed[31:0];
    wire        dcache_mode_to_l2   = dcache_mode_pipt;


    logic [4:0] dc_perf;   // PMU: D$ {CacheMiss, CacheAccess, CacheStall, refill req, write-back req}
    cvw_cache_wrap #(
        .AXI_ID(0)
    )
    dcache_inst (
        .clk_i(clk),
        .rst_i(~reset_n),
        // Coherency for debug image load: flush the D-cache on debug RESUME so
        // any debug-written data is consistent and no stale line survives. See
        // bug #3 plan (l2_cache: flush_w = !dbg_mode_i & dbg_mode_q).
        .dbg_mode_i(core_halted),
        .fencei_flush_i(fencei_l1_pulse),
        .fencei_l1_busy_o(fencei_l1_busy),

        // CPU <-> cache core
        .SelHPTW(dcache_mode_to_l2),
        .inport_addr_i(dcache_addr_to_l2),
        .inport_data_wr_i(aligned_wdata),
        .inport_rd_i(dcache_rd_gated),
        .inport_wr_i(dcache_wr_gated),
        .inport_data_rd_o(dcache_rdata_raw),
        .inport_accept_o(dcache_cpu_accept_o),
        .inport_ack_o(dcache_ack_o),
        .inport_error_o(dcache_giveup_error_w),

        // Cache core outport (256-bit, goes to l2_cache_outport)
        .mem_out_wr_o(cache_mem_out_wr),
        .mem_out_rd_o(cache_mem_out_rd),
        .mem_out_addr_o(cache_mem_out_addr),
        .mem_out_write_data_o(cache_mem_out_write_data),
        .mem_out_accept_i(cache_mem_out_accept),
        .mem_out_ack_i(cache_mem_out_ack),
        .mem_out_error_i(cache_mem_out_error),
        .mem_out_read_data_i(cache_mem_out_read_data)
        ,.store_settled_o(l2_store_settled)
        ,.inport_ack_internal_o(dcache_int_ack_o)
        ,.perf_o(dc_perf)

    );


    // Hold the post-fence.i refetch until the D-cache has drained its dirty (freshly-written
    // code) lines to DRAM, so the separate I-cache master refills the new code and not stale
    // DRAM. The flush FSM takes many cycles, so we cannot release on the pulse alone; the
    // cache reports idle via l2_store_settled. The fence.i pulse ARMS the drain, busy holds
    // atomic_unit_stall (keeping the fence.i in MEM), and the drain completes once the flush
    // has walked every set and the LSU store queue is empty. A "started" flag stops us
    // clearing on the still-settled cycle before the flush begins; a bounded watchdog can
    // only RELEASE the stall early, never extend it, so it cannot wedge.
`define FENCEI_DRAIN_WDOG_WIDE_ACTIVE
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
    // ROOT CAUSE of the userspace death on silicon (every process dying in ld.so): the
    // watchdog below RELEASED the post-fence.i refetch while the whole-cache dirty
    // write-back was still running. A full flush is tens of thousands of cycles whenever the
    // D$ holds real dirty data (always, under Linux), so the I-cache refilled the
    // just-written code from STALE DRAM -- line 1 correct, line 2+ zero.
    // FIX: the watchdog is a SAFETY NET, not the release condition. The counter is sized far
    // beyond any legitimate flush, so the refetch is released by fencei_drain_done (cache
    // settled + LSU drained), as designed.
    localparam int FENCEI_DRAIN_WDOG_MAX = 24'd1048576;
    logic        fencei_drain_busy_q;
    logic        fencei_drain_started_q;
    logic [23:0] fencei_drain_wdog_q;
`else
    localparam int FENCEI_DRAIN_WDOG_MAX = 16'd4096;
    logic        fencei_drain_busy_q;
    logic        fencei_drain_started_q;
    logic [15:0] fencei_drain_wdog_q;
`endif
    logic [1:0]  fencei_seq_q;
    // (declaration of fencei_l1_pulse moved to the forward-declaration block above)
    // (declaration of fencei_l1_busy moved to the forward-declaration block above)
    wire         fencei_flush_active = ~l2_store_settled; // cache busy with the flush
    wire         fencei_drain_done   = (fencei_seq_q == 2'd2) & ~fencei_l1_pulse & ~fencei_l1_busy & l2_store_settled & lsu_store_drained;
    wire         fencei_drain_wdog   = (fencei_drain_wdog_q >= FENCEI_DRAIN_WDOG_MAX);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fencei_drain_busy_q    <= 1'b0;
            fencei_drain_started_q <= 1'b0;
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
            fencei_drain_wdog_q    <= '0;
`else
            fencei_drain_wdog_q    <= 16'd0;
`endif
        end else if (fencei_dc_flush_pulse) begin
            // (re)arm on every fence.i — drain the just-written code page.
            fencei_drain_busy_q    <= 1'b1;
            fencei_drain_started_q <= 1'b0;
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
            fencei_drain_wdog_q    <= '0;
`else
            fencei_drain_wdog_q    <= 16'd0;
`endif
        end else if (fencei_drain_busy_q) begin
            // fence.i sequencing: the L2 flush only begins once the L1 has
            // written its dirty lines INTO the L2 (fencei_seq_q==WAIT_L2); "started"
            // then tracks the L2 walk exactly as before.
            if (fencei_flush_active && fencei_seq_q == 2'd2)
                fencei_drain_started_q <= 1'b1;   // L1 flush has begun (cache left ACCESS)
`ifdef FENCEI_DRAIN_WDOG_WIDE_ACTIVE
            fencei_drain_wdog_q <= fencei_drain_wdog_q + 1'b1;
`else
            fencei_drain_wdog_q <= fencei_drain_wdog_q + 16'd1;
`endif
            if ((fencei_drain_done && fencei_seq_q == 2'd2) || fencei_drain_wdog)
                fencei_drain_busy_q <= 1'b0;       // drained (or watchdog bail-out)
        end
    end

    // The correct fence.i drain is a SEQUENCE:
    //   IDLE -pulse-> WAIT_LSU: hold until the LSU store queue has emptied into the D$ (the
    //     youngest stores -- the new code's last line -- were still queued at fenceiM), then
    //     pulse the D$ whole-cache write-back
    //   -> WAIT_L1: until the D$ reports FlushDone, is settled again and the LSU is drained
    //   -> IDLE.
    // The D$ is a SINGLE level: dcache_inst is a cvw_cache_wrap that replaced the old
    // l2_cache (same ports), so the old module's drain FSM is no longer instantiated.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fencei_seq_q <= 2'd0; fencei_l1_pulse <= 1'b0;
        end else begin
            fencei_l1_pulse <= 1'b0;
            if (fencei_dc_flush_pulse)                       fencei_seq_q <= 2'd1;
            else if (fencei_drain_wdog)                      fencei_seq_q <= 2'd0;   // safety net
            else case (fencei_seq_q)
                2'd1: if (lsu_store_drained) begin fencei_seq_q <= 2'd2; fencei_l1_pulse <= 1'b1; end
                2'd2: if (fencei_drain_done)                 fencei_seq_q <= 2'd0;
                default: ;
            endcase
        end
    end

    // Stall term OR'd into atomic_unit_stall (see below). Holds the MEM stage / the
    // fence.i refetch until the drain completes.
    wire fencei_drain_stall = fencei_drain_busy_q & ~fencei_drain_wdog;
    // The decoupled front end keeps fetching while the pipeline is frozen, so it must also see the drain
    // as a barrier: a refill during the drain would read the pre-store code from DRAM (ifu_v2a, fence.i).
    assign ifu_fencei_busy = fencei_drain_busy_q;

    // Second I-cache invalidate at drain RELEASE. The entry pulse invalidates the I$ when
    // fence.i reaches MEM, but fenceiM holds redirect_now/next_pc=pc+4 for the whole drain,
    // so the I$ immediately REFILLS the next code line from DRAM -- before the D$ has written
    // the patched code back. After the drain that stale line is still valid and gets
    // executed. Pulse again on the cycle busy clears: the stall and fenceiM are still high,
    // exactly like the entry pulse, and DRAM now holds the patched code.
    assign fencei_icache_reinval = fencei_drain_busy_q & (fencei_drain_done | fencei_drain_wdog)
                                   & ((fencei_seq_q == 2'd2) | fencei_drain_wdog)
                                   & ~fencei_dc_flush_pulse;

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
`ifdef GIVEUP_DETECT
        ,.gd_wdog_retry_o(gd_retry)
        ,.gd_wdog_retry_cnt_o(gd_retry_cnt)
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
    `UCDBG logic uncached_rd_req;
    `UCDBG logic uncached_wr_req;
    `UCDBG logic uc_done_q;  // Stays set after transaction completes until instruction drains
    // Silicon PLIC-read wedge fix. The first PLIC access in Linux is DTLB-miss -> HPTW walk
    // -> TLB fill -> re-lookup hit -> sel_hptw drops -> UC fires the SAME cycle. A bare-metal
    // physical access fires from a settled bus and works; the post-walk UC access wedged (no
    // R beat) because the DMMU PA/is_dcacheable and xbar state are still settling the cycle
    // sel_hptw drops. Fix: hold the uncached fire for ONE cycle after the walk ends. Affects
    // only TLB-miss MMIO; TLB-hit MMIO and the whole cached path are untouched.
    logic sel_hptw_q_uc;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) sel_hptw_q_uc <= 1'b0;
        else          sel_hptw_q_uc <= sel_hptw;
    end
    wire uc_settle_ok = ~(~sel_hptw & sel_hptw_q_uc); // 0 ONLY the cycle the walk just ended
    // DPRECHECK_FIX part 3: while the DMMU is LENT to the MEM-stage pre-check,
    // `is_dcacheable` and the D$ PA both come from the PRE-CHECKED instruction, not from the
    // LSU's pending transaction. The cached request was masked (dcache_rd_gated/wr_gated) but
    // the uncached twins were not, so a committed CACHEABLE store could be re-classified
    // uncached and issued with a foreign PA. Measured reachable: 1199 lend-cycles on the
    // MMIO gate, 599 of them asserting uncached_wr_req. Mask them the same way.
    wire dprecheck_uc_block = dmmu_serve_mem;
    assign uncached_rd_req = ~sel_hptw & core_mem_read  & ~`TP_MISS & ~`TP_CACHE & ~uc_done_q & uc_settle_ok & ~dprecheck_uc_block;
    assign uncached_wr_req = ~sel_hptw & mem_write_mem  & ~`TP_MISS & ~`TP_CACHE & ~uc_done_q & uc_settle_ok & ~dprecheck_uc_block;
`ifdef DMMU_TP_SPLIT
`ifndef SYNTHESIS
    // Equivalence with the live terms wherever a core request can be raised.
    wire tp_rd_ref  = core_mem_read & ~DTLBMissM & is_dcacheable & ~dmmu_serve_mem;
    wire tp_wr_ref  = mem_write_mem & ~DTLBMissM & is_dcacheable & ~dmmu_serve_mem & (|mem_wsel_mem);
    wire tp_ucr_ref = core_mem_read & ~DTLBMissM & ~is_dcacheable & ~uc_done_q & uc_settle_ok & ~dprecheck_uc_block;
    wire tp_ucw_ref = mem_write_mem & ~DTLBMissM & ~is_dcacheable & ~uc_done_q & uc_settle_ok & ~dprecheck_uc_block;
    a_tp_dc_rd: assert property (@(posedge clk) disable iff (!reset_n) !sel_hptw |-> (dcache_rd_gated == tp_rd_ref));
    a_tp_dc_wr: assert property (@(posedge clk) disable iff (!reset_n) !sel_hptw |-> ((|dcache_wr_gated) == tp_wr_ref))
        else $display("[TPDBG] wr new=%b ref=%b paged=%b miss=%b dtlbmiss=%b cache_new=%b is_dc=%b mscache=%b serve=%b mw=%b wsel=%h addr=%h va=%h busy=%b inst_v=%b",
                      |dcache_wr_gated, tp_wr_ref, tp_paged, tp_core_miss, DTLBMissM, tp_core_cacheable, is_dcacheable, mem_stage_cacheable,
                      dmmu_serve_mem, mem_write_mem, mem_wsel_mem, mem_addr, dmmu_vaddr, lsu_txn_busy, inst_valid_mem);
    a_tp_uc_rd: assert property (@(posedge clk) disable iff (!reset_n) !sel_hptw |-> (uncached_rd_req == tp_ucr_ref));
    a_tp_uc_wr: assert property (@(posedge clk) disable iff (!reset_n) !sel_hptw |-> (uncached_wr_req == tp_ucw_ref));
`endif
`endif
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

    // AXI4 §A3.2.1: once AxVALID is asserted a master MUST hold it until xREADY completes.
    // The old flush branch dropped uc_arvalid_q / uc_awvalid_q / uc_wvalid_q unconditionally
    // on flush_rst, violating the protocol when a branch resolved while a speculative
    // uncached beat was mid-handshake -- the bridge could then orphan an R/B beat, giving
    // RID/data mis-pairing on the next UC transaction.
    // So we do NOT abort an in-flight request: set uc_flushed_q, let the transaction complete
    // on the bus, then discard the returned data. Only when no Ax/W is outstanding do we take
    // the cheap abort.
    logic uc_flushed_q;

    // uc_done_q: prevents the same MEM-stage instruction from re-firing UC
    // after its transaction completes. Latches the rob_id of the firing
    // instruction so back-to-back uncached MMIO ops with no idle bubble in
    // MEM (e.g. a load immediately followed by another load) still allow
    // the next instruction to fire — the old `~uc_raw_rd_req & ~uc_raw_wr_req`
    // clear required core_mem_read/mem_write_mem to drop, which doesn't
    // happen when the LSU has the next load in queue ready right after ack.
    logic uc_raw_rd_req, uc_raw_wr_req;
    assign uc_raw_rd_req = ~sel_hptw & core_mem_read & ~`TP_MISS & ~`TP_CACHE;
    assign uc_raw_wr_req = ~sel_hptw & mem_write_mem & ~`TP_MISS & ~`TP_CACHE;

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

    // ============================================================
    // UC-FSM watchdog (silicon S-mode MMIO hang)
    // ============================================================
    // The uncached FSM's only exit from a WAIT state is the AXI handshake it is waiting on,
    // and there was no timeout: on silicon the first S-mode PLIC access wedged forever and
    // the core froze silently, with no way to tell which phase hung.
    // Fix: a saturating counter incremented every cycle the FSM is in any WAIT state. On
    // timeout (far longer than any legitimate MMIO, which acks in under 10 cycles) force
    // the FSM to complete with an ERROR: assert uc_ack_q to release uncached_stall, and
    // latch a sticky watchdog fault plus the stuck MMIO address and direction. That fault
    // reaches the exception encoder as a load/store access-fault with stval = the stuck
    // MMIO PA, so the kernel oops prints PC and stval over the console.
`ifndef UC_WDOG_TIMEOUT_BIT
`define UC_WDOG_TIMEOUT_BIT 16    // trips at 65536 core_clk cycles
`endif
    logic [`UC_WDOG_TIMEOUT_BIT:0] uc_wdog_q;
    logic                          uc_wdog_to_w;
    wire   uc_in_wait = (uc_state_q != UC_IDLE);
    assign uc_wdog_to_w = uc_in_wait & uc_wdog_q[`UC_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                         uc_wdog_q <= '0;
        else if (!uc_in_wait || uc_ack_q)     uc_wdog_q <= '0;   // idle or completing: reset
        else if (uc_wdog_to_w)                uc_wdog_q <= '0;   // tripped: reset
        else if (!uc_wdog_q[`UC_WDOG_TIMEOUT_BIT])
                                              uc_wdog_q <= uc_wdog_q + 1'b1;  // saturate
    end

    // Sticky watchdog-fault latch: held until the resulting trap flushes the
    // pipeline (flush_rst | trap), so the access-fault is captured into the ROB
    // and committed before it clears. Address/direction captured at the moment
    // the watchdog trips.
    logic        uc_wdog_fault_q;
    logic [31:0] uc_wdog_addr_q;
    logic        uc_wdog_is_write_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_wdog_fault_q    <= 1'b0;
            uc_wdog_addr_q     <= '0;
            uc_wdog_is_write_q <= 1'b0;
        end else if (flush_rst || trap) begin
            uc_wdog_fault_q    <= 1'b0;   // trap took it: clear
            uc_wdog_addr_q     <= '0;
            uc_wdog_is_write_q <= 1'b0;
        end else if (uc_wdog_to_w) begin
            uc_wdog_fault_q    <= 1'b1;
            uc_wdog_addr_q     <= uc_addr_q;
            uc_wdog_is_write_q <= uc_is_write_q;
        end
    end

    // ============================================================
    // Uncached read-return skid latch (silicon S-mode PLIC freeze)
    // ============================================================
    // The FSM asserts RREADY only in UC_R_WAIT, but the xbar registers AX and NOT the R
    // channel. So RVALID can arrive while the FSM is still in UC_AR_WAIT (0-cycle AR->R
    // latency), or as a skewed single-cycle pulse across the UC_AR_WAIT->UC_R_WAIT
    // transition where RREADY is momentarily low. An uncaptured single-cycle RVALID is LOST
    // and the FSM wedges in UC_R_WAIT forever, leaving uncached_stall high and the core
    // frozen. The UART escapes this because its traffic is writes (B carries no data and is
    // held); the PLIC's first op is a read.
    // Fix (read-path only, write path untouched): a 1-deep skid latch on R. RREADY is
    // asserted whenever the skid is EMPTY and we are in a read transaction (both
    // UC_AR_WAIT and UC_R_WAIT), so a 0-cycle or skewed RVALID can never be missed. On
    // (rvalid & rready) the data and response are latched, and the FSM consumes the skid in
    // whichever WAIT state it is in.
    logic        uc_rskid_full_q;   // a captured R beat is pending consume
    logic [63:0] uc_rskid_data_q;   // latched RDATA
    logic        uc_rskid_err_q;    // latched |RRESP

    // We are in a read transaction whose R beat we must be ready to capture.
    wire uc_rd_inflight = (uc_state_q == UC_AR_WAIT) | (uc_state_q == UC_R_WAIT);
    // RREADY: ready to accept R whenever the skid is empty during a read txn.
    wire uc_rskid_rready = uc_rd_inflight & ~uc_rskid_full_q;
    // R beat accepted into the skid this cycle.
    wire uc_rskid_accept = uncached_axi_rvalid_i & uc_rskid_rready;
    // A beat is available for the FSM to consume (held OR accepted this cycle).
    wire uc_rskid_avail  = uc_rskid_full_q | uc_rskid_accept;
    // Combined data/error the FSM captures (held value, or the fresh beat).
    wire [63:0] uc_rskid_rdata = uc_rskid_full_q ? uc_rskid_data_q
                                                 : uncached_axi_rdata_i;
    wire        uc_rskid_rerr  = uc_rskid_full_q ? uc_rskid_err_q
                                                 : (|uncached_axi_rresp_i);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_rskid_full_q <= 1'b0;
            uc_rskid_data_q <= '0;
            uc_rskid_err_q  <= 1'b0;
        end else if (flush_rst) begin
            uc_rskid_full_q <= 1'b0;     // abort: drop any held beat on flush
            uc_rskid_data_q <= '0;
            uc_rskid_err_q  <= 1'b0;
        end else begin
            // Latch a newly accepted beat. The FSM consumes uc_rskid_avail in
            // the SAME cycle (it goes to UC_IDLE + pulses uc_ack_q), so a beat
            // accepted while uc_rd_inflight is consumed combinationally and the
            // held flag need only stay set if the FSM was NOT in a read WAIT
            // state when it arrived (cannot happen: accept requires inflight).
            if (uc_rskid_accept) begin
                // Consumed this cycle by the FSM (avail -> IDLE), so don't hold.
                uc_rskid_full_q <= 1'b0;
                uc_rskid_data_q <= uncached_axi_rdata_i;
                uc_rskid_err_q  <= |uncached_axi_rresp_i;
            end else if (uc_rskid_full_q) begin
                // Held beat consumed by the FSM the cycle it sampled avail.
                uc_rskid_full_q <= 1'b0;
            end
        end
    end

    // ============================================================
    // Uncached WRITE-response (B) skid latch (silicon store wedge)
    // ============================================================
    // Write-path twin of the read skid. The xbar registers only the AW/AR channels, not B,
    // so BVALID can arrive with 0-cycle latency relative to W acceptance -- while the UC FSM
    // is still in UC_AW_WAIT. That branch consumes only awready/wready, not bvalid, so an
    // un-held or single-cycle BVALID on that boundary is MISSED: the FSM advances to
    // UC_B_WAIT and waits forever for a B that already came and went, leaving uncached_stall
    // stuck high and the core frozen on the store.
    // Fix (write-path only, read path untouched): a 1-deep skid latch on B. BREADY is
    // asserted whenever the skid is EMPTY and we are in a write transaction (both
    // UC_AW_WAIT and UC_B_WAIT), so a 0-cycle or skewed BVALID can never be missed. On
    // (bvalid & bready) the response is latched and the FSM consumes it in whichever WAIT
    // state it is in.
    logic uc_bskid_full_q;   // a captured B beat is pending consume
    logic uc_bskid_err_q;    // latched |BRESP

    // In a write transaction whose B beat we must be ready to capture.
    wire uc_wr_inflight  = (uc_state_q == UC_AW_WAIT) | (uc_state_q == UC_B_WAIT);
    // BREADY: ready to accept B whenever the skid is empty during a write txn.
    wire uc_bskid_bready = uc_wr_inflight & ~uc_bskid_full_q;
    // B beat accepted into the skid this cycle.
    wire uc_bskid_accept = uncached_axi_bvalid_i & uc_bskid_bready;
    // A beat is available for the FSM to consume (held OR accepted this cycle).
    wire uc_bskid_avail  = uc_bskid_full_q | uc_bskid_accept;
    wire uc_bskid_berr   = uc_bskid_full_q ? uc_bskid_err_q
                                           : (|uncached_axi_bresp_i);

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            uc_bskid_full_q <= 1'b0;
            uc_bskid_err_q  <= 1'b0;
        end else if (flush_rst) begin
            uc_bskid_full_q <= 1'b0;     // abort: drop any held beat on flush
            uc_bskid_err_q  <= 1'b0;
        end else begin
            if (uc_bskid_accept) begin
                // Consumed this cycle by the FSM (avail -> IDLE), so don't hold.
                uc_bskid_full_q <= 1'b0;
                uc_bskid_err_q  <= |uncached_axi_bresp_i;
            end else if (uc_bskid_full_q) begin
                uc_bskid_full_q <= 1'b0;
            end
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
            uc_flushed_q <= 1'b0;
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
                        // The uncached store address reaches the bridge 8-byte-ALIGNED (mem_addr_mem[2:0]=0 for
                        // the awsize=3 AXI txn), so the bridge's captured address loses addr[2] and routes
                        // addr[2]=1 register writes to the wrong (read-only) register. Recover addr[2] from the
                        // byte strobe (mem_wsel_mem[4] = high nibble = addr[2]=1).
                        // addr[2]=1 only when the store STARTS in the upper half: an 8-byte store (wsel=0xFF)
                        // also has wsel[4] set, so it went out at addr+4 and the 32-bit lane swap scrambled it.
                        uc_addr_q    <= {mem_addr_mem[31:3], mem_wsel_mem[4] & ~mem_wsel_mem[0], 2'b00};
                        uc_wdata_q   <= mem_wdata_mem;
                        uc_wstrb_q   <= mem_wsel_mem;
                        uc_is_write_q <= 1'b1;
                        uc_awvalid_q <= 1'b1;
                        uc_wvalid_q  <= 1'b1;
                        uc_state_q   <= UC_AW_WAIT;
                    end
                end

                UC_AR_WAIT: begin
                    // The R beat can arrive while we are still in UC_AR_WAIT
                    // (0-cycle AR->R latency / un-registered xbar R). Capture
                    // it from the skid the moment it is available, regardless of
                    // whether arready has been seen yet — the skid asserted
                    // rready across AR_WAIT so the beat was accepted, not lost.
                    if (uc_rskid_avail) begin
                        uc_rdata_q   <= uc_rskid_rdata;
                        uc_ack_q     <= 1'b1;
                        uc_error_q   <= uc_rskid_rerr;
                        uc_arvalid_q <= 1'b0;
                        uc_state_q   <= UC_IDLE;
                    end else if (uncached_axi_arready_i) begin
                        uc_arvalid_q <= 1'b0;
                        uc_state_q   <= UC_R_WAIT;
                    end
                end

                UC_R_WAIT: begin
                    if (uc_rskid_avail) begin
                        uc_rdata_q <= uc_rskid_rdata;
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= uc_rskid_rerr;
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
                    // An early (0-cycle W->B) B beat can land in the skid
                    // while we are still in UC_AW_WAIT (the silicon store wedge). If
                    // AW & W are also done this cycle, complete right here so the
                    // beat is never stranded by the AW_WAIT->B_WAIT hop.
                    if (uc_bskid_avail &
                        (uncached_axi_awready_i | ~uc_awvalid_q) &
                        (uncached_axi_wready_i  | ~uc_wvalid_q)) begin
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= uc_bskid_berr;
                        uc_state_q <= UC_IDLE;
                    end else if ((uncached_axi_awready_i | ~uc_awvalid_q) &
                                 (uncached_axi_wready_i  | ~uc_wvalid_q)) begin
                        uc_state_q <= UC_B_WAIT;
                    end
                end

                UC_B_WAIT: begin
                    if (uc_bskid_avail) begin
                        uc_ack_q   <= 1'b1;
                        uc_error_q <= uc_bskid_berr;
                        uc_state_q <= UC_IDLE;
                    end
                end

                default: uc_state_q <= UC_IDLE;
            endcase



            // UC watchdog timeout: force-complete the stuck transaction with an
            // ERROR. Assert uc_ack_q (releases uncached_stall so the MEM-stage
            // op can advance and take the access-fault) and abort the AXI
            // channels. uc_wdog_fault_q (latched separately above) drives the
            // load/store access-fault into the exception_encoder. Placed AFTER
            // the case so it overrides whatever the WAIT-state branch did this
            // cycle.
            if (uc_wdog_to_w) begin
                uc_ack_q     <= 1'b1;
                uc_error_q   <= 1'b1;
                uc_state_q   <= UC_IDLE;
                uc_awvalid_q <= 1'b0;
                uc_wvalid_q  <= 1'b0;
                uc_arvalid_q <= 1'b0;
            end

            // AXI4-safe flush. A VALID asserted whose READY has not been seen this cycle is
            // mid-handshake and MUST NOT be dropped: raise uc_flushed_q and let the case logic run
            // the transaction to completion, discarding the data (acks are suppressed while
            // uc_flushed_q is set). Only when nothing is outstanding do we abort to IDLE.
            // Outstanding = VALID still high after this cycle's case updates AND READY not asserted.
            // An in-flight UC WRITE is ALWAYS a COMMITTED store: stores reach the bus only from
            // store_unit's comm_q, which is not flushed on a pipeline flush, so a committed store is
            // OLDER than any flush_rst from a younger sfence.vma/fence.i. Raising uc_flushed_q on it
            // suppressed its uc_ack_q and stranded the comm_q entry, so the store re-fired forever
            // with the PC frozen. Fix: never enter the flushed/discard path for a WRITE -- VALIDs
            // stay asserted and the transaction completes (this cures the PLIC read-wedge: the
            // orphaned W beat is no longer dropped) while the completion ack is allowed through so
            // the store retires and comm_q drains. The speculative-discard path below is preserved
            // unchanged for READS, which genuinely can be younger than the flush.
            if (flush_rst & ~uc_is_write_q) begin
                if ((uc_arvalid_q & ~uncached_axi_arready_i) |
                    (uc_awvalid_q & ~uncached_axi_awready_i) |
                    (uc_wvalid_q  & ~uncached_axi_wready_i)) begin
                    // Mid-handshake: keep VALID(s) asserted, finish the txn, drop result.
                    uc_flushed_q <= 1'b1;
                end else begin
                    // Nothing outstanding on Ax/W: safe to abort. If a read has been
                    // accepted (UC_R_WAIT) or a write is awaiting B (UC_B_WAIT), the
                    // slave still owes us an R/B beat — keep running to consume it but
                    // discard, so the bridge's resp accounting stays balanced.
                    if ((uc_state_q == UC_R_WAIT) | (uc_state_q == UC_B_WAIT)) begin
                        uc_flushed_q <= 1'b1;
                    end else begin
                        uc_state_q   <= UC_IDLE;
                        uc_awvalid_q <= 1'b0;
                        uc_wvalid_q  <= 1'b0;
                        uc_arvalid_q <= 1'b0;
                        uc_flushed_q <= 1'b0;
                    end
                end
            end
            // while a flushed transaction is draining, suppress the
            // completion ack (the consuming instruction is gone — discard the data,
            // flushed-buffer model). uc_flushed_q clears once the txn reaches IDLE.
            if (uc_flushed_q) begin
                uc_ack_q   <= 1'b0;
                uc_error_q <= 1'b0;
                if (uc_state_q == UC_IDLE) uc_flushed_q <= 1'b0;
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
    // Assert BREADY across the whole write transaction (UC_AW_WAIT AND
    // UC_B_WAIT) whenever the 1-deep skid is empty, so a 0-cycle / skewed BVALID
    // from the un-registered xbar B channel is ALWAYS captured and never lost —
    // defeats the silicon uncached-MMIO-store wedge. Write-path twin of UC_RSKID.
    assign uncached_axi_bready_o  = uc_bskid_bready;
    assign uncached_axi_arvalid_o = uc_arvalid_q;
    assign uncached_axi_araddr_o  = uc_addr_q;
    assign uncached_axi_arid_o    = 4'd1;           // Different ID from cache
    assign uncached_axi_arlen_o   = 8'd0;           // Single beat
    assign uncached_axi_arburst_o = 2'b00;          // FIXED
    // Assert RREADY across the whole read transaction (UC_AR_WAIT and UC_R_WAIT) whenever
    // the 1-deep skid is empty, so a 0-cycle, single-cycle or skewed RVALID from the
    // un-registered xbar R channel is always captured and never lost.
    // An always-ready RREADY let the bridge's resp-FIFO pop a single-cycle RVALID before the
    // FSM reached UC_R_WAIT, so uc_rdata_q never latched and the load fell back to 0. Writes
    // were immune (B carries no data). Sim-invisible: the TB R-return timing is fixed.
    assign uncached_axi_rready_o  = uc_rskid_rready;

    // Uncached stall: pipeline must stall while uncached transaction is in progress
    // uncached_stall declared earlier (forward declaration before LSU instance)
    assign uncached_stall = (uc_state_q != UC_IDLE) & ~uc_ack_q;

    // --------------------------------------------------------
    // Read Data Mux: select between D-cache and uncached path
    // --------------------------------------------------------
    assign mem_rdata_mem_cache = uc_ack_q ? uc_rdata_q : dcache_rdata_raw;

`ifdef FWDPROBE
    // Prove the tests actually REACH the condition under test rather than inferring it from
    // a clean architectural result.
    //   n_auipc_fwd : auipc in EXE with a dependent in ID taking the EXE forward
    //   n_wbrej*    : WB holds the architectural producer but the bare 5-bit rob_id guard
    //                 rejects the forward
    //   n_miss*     : forward select == REGISTER FILE while a producer is live in EXE/MEM/WB
    integer fp_cyc, n_auipc_fwd, n_wbrej1, n_wbrej2, n_miss1, n_miss2, n_auipc_exe, n_auipc_dep;
    wire fp_p1e = reg_write_exe & (rs1_id == rd_exe) & (rd_exe != 5'd0);
    wire fp_p1m = reg_write_mem & (rs1_id == rd_mem) & (rd_mem != 5'd0);
    wire fp_p1w = reg_write_wb  & (rs1_id == rd_wb ) & (rd_wb  != 5'd0);
    wire fp_p2e = reg_write_exe & (rs2_id == rd_exe) & (rd_exe != 5'd0);
    wire fp_p2m = reg_write_mem & (rs2_id == rd_mem) & (rd_mem != 5'd0);
    wire fp_p2w = reg_write_wb  & (rs2_id == rd_wb ) & (rd_wb  != 5'd0);
    wire fp_miss1 = (forward_rd1_id == 3'b000) & (rs1_id != 5'd0) & (fp_p1e | fp_p1m | fp_p1w);
    wire fp_miss2 = (forward_rd2_id == 3'b000) & (rs2_id != 5'd0) & (fp_p2e | fp_p2m | fp_p2w);
    wire fp_wbrej1 = fp_p1w & (rs1_rob_id != rob_id_wb);
    wire fp_wbrej2 = fp_p2w & (rs2_rob_id != rob_id_wb);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            fp_cyc<=0; n_auipc_fwd<=0; n_wbrej1<=0; n_wbrej2<=0; n_miss1<=0; n_miss2<=0; n_auipc_exe<=0; n_auipc_dep<=0;
        end else begin
            fp_cyc <= fp_cyc + 1;
            if (auipc_exe & ((forward_rd1_id==3'b001)|(forward_rd2_id==3'b001))) n_auipc_fwd <= n_auipc_fwd + 1;
            if (auipc_exe)                                   n_auipc_exe  <= n_auipc_exe + 1;
            if (auipc_exe & (rs1_id == rd_exe) & (rd_exe!=0)) n_auipc_dep  <= n_auipc_dep + 1;
            if (auipc_exe & (rs1_id == rd_exe) & (rd_exe!=0) & (n_auipc_dep < 6))
                $display("[FWDPROBE] auipc in EXE w/ dependent in ID: rd_exe=%0d rs1_id=%0d fwd1=%b regwr_exe=%b m2r_exe=%b",
                         rd_exe, rs1_id, forward_rd1_id, reg_write_exe, mem_to_reg_exe);
            if (fp_wbrej1) n_wbrej1 <= n_wbrej1 + 1;
            if (fp_wbrej2) n_wbrej2 <= n_wbrej2 + 1;
            if (fp_miss1) begin
                n_miss1 <= n_miss1 + 1;
                if (n_miss1 < 5) $display("[FWDPROBE] cyc=%0d MISSED rs1 fwd: rs1=%0d fwd=%b p(e/m/w)=%b%b%b rs1_rob=%0d rob_wb=%0d",
                                          fp_cyc, rs1_id, forward_rd1_id, fp_p1e, fp_p1m, fp_p1w, rs1_rob_id, rob_id_wb);
            end
            if (fp_miss2) begin
                n_miss2 <= n_miss2 + 1;
                if (n_miss2 < 5) $display("[FWDPROBE] cyc=%0d MISSED rs2 fwd: rs2=%0d fwd=%b p(e/m/w)=%b%b%b rs2_rob=%0d rob_wb=%0d",
                                          fp_cyc, rs2_id, forward_rd2_id, fp_p2e, fp_p2m, fp_p2w, rs2_rob_id, rob_id_wb);
            end
        end
    end
    final $display("[FWDPROBE] auipc_in_EXE=%0d auipc_with_dependent_in_ID=%0d | cycles=%0d auipc_exe_fwd_window=%0d wb_rob_guard_reject(rs1/rs2)=%0d/%0d MISSED_FWD(rs1/rs2)=%0d/%0d",
                   n_auipc_exe, n_auipc_dep, fp_cyc, n_auipc_fwd, n_wbrej1, n_wbrej2, n_miss1, n_miss2);
`endif

`ifdef UCHPTW_PROBE
    // UCHPTW_PROBE: count cycles where an uncached (MMIO) ack pulses WHILE the
    // page-table walker owns the data path. On such a cycle the unqualified read-data mux
    // mem_rdata_mem_cache = uc_ack_q ? uc_rdata_q : dcache_rdata_raw
    // hands hptw.ReadDataM the MMIO data instead of the PTE -> garbage PPN installed in the
    // TLB -> later loads through that entry read the WRONG physical page (no fault).
    // The ack into the LSU IS qualified (& ~sel_hptw); the data mux is not. Pure observation.
    integer uchptw_hits; integer uchptw_cyc;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin uchptw_hits <= 0; uchptw_cyc <= 0; end
        else begin
            uchptw_cyc <= uchptw_cyc + 1;
            if (uc_ack_q & sel_hptw) begin
                uchptw_hits <= uchptw_hits + 1;
                $display("[UCHPTW] cyc=%0d HIT #%0d : uc_ack_q=1 & sel_hptw=1 -> walker reads uc_rdata_q=%h instead of PTE (dcache_rdata_raw=%h)",
                         uchptw_cyc, uchptw_hits+1, uc_rdata_q, dcache_rdata_raw);
            end
        end
    end
    final $display("[UCHPTW] TOTAL uc_ack_q&sel_hptw coincidences = %0d over %0d cycles", uchptw_hits, uchptw_cyc);
`endif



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

    // HPTW stall logic. A dcache_ack_o belonging to the core (core_req_pending) must be
    // reported to the HPTW as a stalled bus. Two silicon guards:
    // D-side: scope the core_req_pending mask to ~sel_hptw. With sel_hptw=1 the dcache mux
    // serves the HPTW's PTE read, so the ack is the HPTW's and must not be masked. A stale
    // core_req_pending (a preceding store still unacked through the CDC) masked it and the
    // walk wedged permanently. Invisible in sim, where behavioural DDR acks in ~2 cycles.
    // I-side: honour the ack only once the HPTW's OWN read was accepted this walk. The cache
    // acks whenever its REGISTERED request hits, and that can be the preceding walk's, so a
    // stale ack on an I-walk's first L2_RD cycle would latch read-data reading 0 and install
    // a garbage PPN=0 I-TLB entry. Accept and ack can coincide, so same-cycle accept counts.
    logic hptw_rd_accepted_q;
    // VCS-parse: hptw_own_ack is used at the `else if` below but its `logic`
    // declaration lives inside the HPTW_NATIVE_ACK/elsif branch further down.
    // Hoist a single declaration here so VCS (use-before-decl strict) parses;
    // the per-branch declarations are demoted to plain `assign`s.
    logic hptw_own_ack;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_rd_accepted_q <= 1'b0;
        else if (!sel_hptw)
            hptw_rd_accepted_q <= 1'b0;                 // not walking: keep cleared
        // Acceptance of the HPTW's own read takes priority: if the cache accepts the HPTW read
        // this cycle, arm -- even if a stale ack is also present.
        // The HPTW also issues a WRITE in UPDATE_PTE (the A/D dirty-bit write-back). The original
        // arming condition covered only the READ, so during UPDATE_PTE hptw_rd_accepted_q never
        // armed, hptw_own_ack stayed 0 and UPDATE_PTE looped forever -- deadlocking any virtual
        // store that triggered a hardware Dirty-bit update. Arm on read OR write acceptance.
        else if ((dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o)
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

    // ============================================================
    // HPTW own-ack: consume the L2 cache's genuine per-request data-valid rather than
    // reconstructing it from the accept cone. The cache latches data_rd_q (= inport_data_rd_o)
    // and its read-ack on the same edge from the same hit, giving one response per issued PTE
    // read with the data valid on that cycle.
    //   req_issued_q : per-RD-EPISODE request-issued flag, force-cleared whenever
    //                  !hptw_rd_active, so a prior level's accept can never carry across the
    //                  ADR->RD edge and the lingering entry-ack is rejected.
    //   pte_rvalid_q : registered read-valid; a 1-cycle pulse, only ever inside an L*_RD
    //                  state, cleared on leaving RD so nothing carries into ADR.
    // hptw_own_ack is pte_rvalid_q, and the HPTW's DCacheBusStallM is ~pte_rvalid_q, so
    // PRegEn = HPTWRW[1] & ~DCacheBusStallM captures the correct PTE at any walk depth.
    // logic hptw_own_ack;  (hoisted above for VCS use-before-decl)
    logic rd_active_q;
    logic req_issued_q;
    logic pte_rvalid_q;
    wire  hptw_rd_active = (dcache_rd_gated || |dcache_wr_gated) && sel_hptw;
    // the cache is ACCEPTING our own L*_RD read/write THIS cycle (raw accept).
    wire  acc_this       = (dcache_rd_gated || |dcache_wr_gated) && dcache_cpu_accept_o;
    // An ack is OURS only when it is coupled to the data. A same-cycle accept+ack is always
    // the stale prior-level ack, never this level's data, so it is deliberately excluded.
    // Own-ack comes from the cache's DATA-COUPLED INTERNAL ack dcache_int_ack_o
    // (= inport_ack_r), the combinational lookup-hit ack that is high in the SAME cycle
    // data_rd_q latches the doubleword. Registering it one cycle makes the own-ack pulse
    // coincide exactly with data_rd_q, so the PTE is consumed only when THIS read's data is
    // valid -- at any walk depth and any ack-net skew. A cycle-count heuristic on the
    // EXTERNAL ack cannot: that net can skew arbitrarily on a cold walk, letting a lingering
    // prior-level ack pass while data_rd_q still holds the upper-level PTE, which captured
    // the L2 pointer (W=0) as the leaf and faulted stores to writable megapages.
    wire  ia_int_ack   = dcache_int_ack_o;
    wire  ia_valid_d   = ia_int_ack && req_issued_q && hptw_rd_active;
    // VCS-parse: the `ifndef SYNTHESIS sim-only assertion block below references
    // req_issued_eff. Declare it here so VCS elaborates the assertion.
    // Sim-only; never reaches synthesis (SYNTHESIS defined in Vivado).
    wire  req_issued_eff = req_issued_q && hptw_rd_active;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rd_active_q    <= 1'b0;
            req_issued_q   <= 1'b0;
            pte_rvalid_q   <= 1'b0;
        end else begin
            rd_active_q <= hptw_rd_active;
            if (!hptw_rd_active) begin
                req_issued_q   <= 1'b0;   // left RD: re-arm fresh per level (NO carry)
                pte_rvalid_q   <= 1'b0;   // clear: valid is RD-state only
            end else begin
                if (acc_this) req_issued_q <= 1'b1;   // our read accepted this RD
                pte_rvalid_q   <= ia_valid_d;         // registered data-coupled valid
            end
        end
    end
    assign hptw_own_ack = pte_rvalid_q;
    assign hptw_bus_stall_input = sel_hptw ? (~hptw_own_ack)
                                           : (~dcache_ack_o | core_req_pending);


`ifndef SYNTHESIS
    // md §7: simulation-only equality assertion.
    // On the cycle hptw_own_ack (= pte_rvalid_q) is high, ReadDataM
    // (mem_rdata_mem_cache) must equal the cache data presented on the PRIOR
    // dcache_ack_o cycle — proves the data_rd_q hold (§4b) holds and a separate
    // pte_rdata_q flop is unnecessary. data_rd_q only changes on a new inport_ack_r,
    // which cannot occur while the HPTW issues no new read, so the captured PTE on
    // pte_rvalid_q must match the value the cache acked one edge earlier.
    logic [63:0] hptw_na_data_prev_q;
    logic        hptw_na_ack_prev_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            hptw_na_data_prev_q <= 64'h0;
            hptw_na_ack_prev_q  <= 1'b0;
        end else begin
            // capture the cache data on the cycle it acks (the genuine read-valid edge).
            hptw_na_ack_prev_q  <= sel_hptw & dcache_ack_o & req_issued_eff;
            if (sel_hptw & dcache_ack_o)
                hptw_na_data_prev_q <= mem_rdata_mem_cache;
        end
    end
    always_ff @(posedge clk) begin
        if (reset_n && sel_hptw && pte_rvalid_q && hptw_na_ack_prev_q) begin
            if (mem_rdata_mem_cache !== hptw_na_data_prev_q) begin
                $error("HPTW_NATIVE_ACK: ReadDataM 0x%016x != cache data on prior ack cycle 0x%016x (data_rd_q hold violated)",
                       mem_rdata_mem_cache, hptw_na_data_prev_q);
            end
        end
    end
`endif

    // ============================================================
    // HPTW page-table-walk watchdog (silicon walk hang)
    // ============================================================
    // The walker owns the bus while sel_hptw=1, and on silicon a walk can hang with the
    // walker pinned in an L*_RD state: sel_hptw stays asserted, nothing retires, no fault,
    // the core freezes. There was no timeout on this path.
    // Fix: a saturating counter incremented every cycle sel_hptw is asserted. On timeout
    // (far above any legitimate walk, which completes in tens of cycles even on a cold L2
    // miss) raise a load/store access-fault on the stalled MEM op -- direction from the
    // walk's MemRWM, stval = the walk's faulting VA. The fault flag also masks the HPTW
    // stalls out of atomic_unit_stall so mem_wb_reg_en can assert and the trap commits; the
    // committing trap's FlushW terminates the walk cleanly and clears the latch.
`ifndef HPTW_WDOG_TIMEOUT_BIT
`define HPTW_WDOG_TIMEOUT_BIT 16   // trips at 65536 core_clk cycles
`endif
    logic [`HPTW_WDOG_TIMEOUT_BIT:0] hptw_wdog_q;
    logic                            hptw_wdog_to_w;
    assign hptw_wdog_to_w = sel_hptw & hptw_wdog_q[`HPTW_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                      hptw_wdog_q <= '0;
        else if (!sel_hptw)                hptw_wdog_q <= '0;   // walk done/idle: reset
        else if (hptw_wdog_to_w)           hptw_wdog_q <= '0;   // tripped: reset
        else if (!hptw_wdog_q[`HPTW_WDOG_TIMEOUT_BIT])
                                           hptw_wdog_q <= hptw_wdog_q + 1'b1;  // saturate
    end

    // Sticky walk-watchdog fault: held until the resulting trap flushes the
    // pipeline. Captures the walk VA + direction at the moment the watchdog
    // trips. core_mem_read_q/core_mem_write_q are the registered MemRWM the HPTW
    // is walking on behalf of (data_path.sv ~1937); a hardware A/D-bit write-back
    // walk has core_mem_write_q=1 -> store access-fault, otherwise load.
    logic        hptw_wdog_fault_q;
    logic [63:0] hptw_wdog_va_q;
    logic        hptw_wdog_is_write_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            hptw_wdog_fault_q    <= 1'b0;
            hptw_wdog_va_q       <= '0;
            hptw_wdog_is_write_q <= 1'b0;
        end else if (flush_rst || trap) begin
            hptw_wdog_fault_q    <= 1'b0;   // trap took it: clear
            hptw_wdog_va_q       <= '0;
            hptw_wdog_is_write_q <= 1'b0;
        end else if (hptw_wdog_to_w) begin
            hptw_wdog_fault_q    <= 1'b1;
            hptw_wdog_va_q       <= hptw_vaddr_stable;
            hptw_wdog_is_write_q <= core_mem_write_q;
        end
    end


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
    // rather than the raw hptw_muxed_rw: ~sel_hptw keeps us tracking core requests only, and
    // dcache_rd_gated is already gated by ~DTLBMissM, so on a DTLB miss the FSM stays in
    // IDLE and does not consume the HPTW's ack. The raw signal would start the FSM even
    // though the D-cache read is suppressed, so it would reach REQ_DONE on the HPTW's PTE
    // ack and the core's load would never complete.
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
                    // state_d = REQ_DONE;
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
                // FIXED 2026-10-05 -- this test was DEAD and deadlocked the core.
                // It compared st_comm_rob_id_o, which lsu_ql.sv:463 ties to a constant
                // '0 ("superseded by CacheCommitted"); last_serviced_pc also reset to
                // '0, so the test was 0 != 0, permanently false. That left only
                // !hptw_req_active -- and hptw_req_active is a pure LEVEL
                // (dcache_rd_gated | |dcache_wr_gated) that never dips between two
                // back-to-back cacheable accesses. On an `sd`/`sd` pair with no
                // intervening non-memory op the FSM therefore parked in REQ_DONE
                // forever: dummy_ack stayed 0, mem_ack_mem_i never reasserted,
                // lsu_ql's txn_q stuck at T_BUSY, lsu_stall_o stuck high. Store N had
                // already committed; store N+1 never retired. Measured on silicon: PC
                // parked on `sd s0,16(sp)` right after `sd ra,24(sp)` to the same page
                // succeeded, no trap, no watchdog (l2ack only watches WAIT_ACK).
                // rob_id_mem (= exe_mem_bus_o.rob_id) is the LIVE MEM-stage id, already
                // fed to lsu_ql as mem_rob_id_mem_i, and is what "advanced" really means.
                if ((rob_id_mem != last_serviced_pc) || !hptw_req_active) begin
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
`ifdef DSTALL_NO_DTLB
                // DSTALL_NO_DTLB: hptw_req_active (dcache_rd_gated: ~DTLBMissM & is_dcacheable) is
                // only ever 1 while lsu_ql is in T_BUSY / an AMO state, where lsu_stall is already
                // 1, so this arm adds nothing to the enables -- it only carried the live D-TLB.
                hptw_pipeline_stall = 1'b0;
`else
                // Stall if active request, UNLESS we already serviced this PC
                if (hptw_req_active)
                    hptw_pipeline_stall = 1'b1;
                else
                    hptw_pipeline_stall = 1'b0;
`endif
            end
            WAIT_ACCEPT: hptw_pipeline_stall = 1'b1;
`ifdef DPORT_STALL_NOACK
            // DPORT_STALL_NOACK (2026-10-15): ~dummy_ack is the D$ ack (C_ACTIVE & ~CacheStall, the tag
            // compare), and it released the pipeline enables combinationally (m150_r4 signoff: D$ tag ->
            // ack -> atomic_unit_stall -> exe_mem_reg_en -> ROB -1.02, RST -1.00, id_exe -0.89). A
            // MEM-owned request (~lsulq_bg_req) is a T_BUSY / AMO transaction, whose lsu_stall is 1 in
            // the ack cycle too, so holding the stall through WAIT_ACK leaves the enables unchanged
            // (a_dport_noack). Only atomic_unit_stall_q (interrupt boundary) sees one more busy cycle.
            WAIT_ACK:    hptw_pipeline_stall = 1'b1;
`else
            WAIT_ACK:    hptw_pipeline_stall = ~dummy_ack; 
`endif
            REQ_DONE:    hptw_pipeline_stall = 1'b0; // Explicitly UNSTALL
            default:     hptw_pipeline_stall = 1'b0;
        endcase
        if (dprecheck_hold) hptw_pipeline_stall = 1'b1;
    end

    // --------------------------------------------------------
    // SEQUENTIAL LOGIC
    // --------------------------------------------------------
    always_ff @(posedge clk or negedge reset_n) begin
    if (~reset_n) begin
        state_q <= IDLE;
        last_serviced_pc <= '1; // Set to all 1s (invalid ID)
    end else begin
            state_q <= state_d;
            
            // Capture the PC when we receive an ACK
            if (state_q == WAIT_ACK && dcache_ack_o) begin
                last_serviced_pc <= rob_id_mem; // Ensure 'current_pc' is the signal for the MEM stage
            end
        end
    end

    // ============================================================
    // L2-core inport-ack watchdog (silicon cached/HPTW freeze)
    // ============================================================
    // On silicon the L2 core can accept an inport request and never return its ack, so
    // DCacheBusStallM stays high forever and the core freezes with no retire and no fault.
    // Either the L2 wedges before launching the refill, or it asserts inport_ack_o and the
    // pulse is missed (the ack and inport_data_rd_o are combinational, not stable post-ack).
    // This watchdog is LOCAL to the cached/HPTW d-cache handshake; the uncached-MMIO FSM has
    // its own. Both freeze cases leave an accepted inport request owing an ack, so we count
    // cycles in that state with no dcache_ack_o. On timeout we latch a sticky fault plus the
    // stuck address and direction, which:
    //   (1) masks only THIS request's L2 stalls out of atomic_unit_stall -- never
    //       uncached_stall or lsu_stall, so it cannot brick early boot;
    //   (2) is OR'd into the exception encoder as a load/store ACCESS fault (scause 5/7)
    //       with stval = the stuck address.
    // The released stall lets the fault commit, and the trap's FlushW resets the walker and
    // clears the latch -> a clean, UART-printable oops instead of a silent hang.
`ifndef L2ACK_WDOG_TIMEOUT_BIT
`define L2ACK_WDOG_TIMEOUT_BIT 16   // trips at 65536 core_clk cycles
`endif
    // L2 inport request outstanding (accepted by L2, owed an inport_ack), on the
    // cached/HPTW path only. Excludes the uncached-MMIO FSM by construction:
    // WAIT_ACK is the dummy_ack FSM (core cached, ~sel_hptw by hptw_req_active),
    // and the HPTW term is sel_hptw-gated.
    wire l2ack_req_outstanding = (state_q == WAIT_ACK)
                               | (sel_hptw & hptw_rd_accepted_q);
    // stalled = an L2 request is outstanding AND no inport ack this cycle.
    wire l2ack_stalled = l2ack_req_outstanding & ~dcache_ack_o;

    logic [`L2ACK_WDOG_TIMEOUT_BIT:0] l2ack_wdog_q;
    logic                             l2ack_wdog_to_w;
    assign l2ack_wdog_to_w = l2ack_stalled & l2ack_wdog_q[`L2ACK_WDOG_TIMEOUT_BIT];
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                       l2ack_wdog_q <= '0;
        else if (!l2ack_stalled)            l2ack_wdog_q <= '0;   // ack/idle: reset
        else if (l2ack_wdog_to_w)           l2ack_wdog_q <= '0;   // tripped: reset
        else if (!l2ack_wdog_q[`L2ACK_WDOG_TIMEOUT_BIT])
                                            l2ack_wdog_q <= l2ack_wdog_q + 1'b1;  // saturate
    end

    // Sticky L2-ack-watchdog fault: held until the resulting trap flushes the pipeline.
    // Captures the stuck access address and direction at trip time -- for an HPTW read the
    // page-table PTE address the walker presented, for a cached op the data physical
    // address. Direction: an HPTW A/D write-back or a core store gives a store access-fault,
    // otherwise load.
    logic        l2ack_wdog_fault_q;
    logic [63:0] l2ack_wdog_addr_q;
    logic        l2ack_wdog_is_write_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            l2ack_wdog_fault_q    <= 1'b0;
            l2ack_wdog_addr_q     <= '0;
            l2ack_wdog_is_write_q <= 1'b0;
        end else if (flush_rst || trap) begin
            l2ack_wdog_fault_q    <= 1'b0;   // trap took it: clear
            l2ack_wdog_addr_q     <= '0;
            l2ack_wdog_is_write_q <= 1'b0;
        end else if (l2ack_wdog_to_w) begin
            l2ack_wdog_fault_q    <= 1'b1;
            // Stuck address: the actual L2 inport address presented this cycle.
            // For the HPTW path that is the PTE physical addr (dcache_addr_muxed =
            // hptw_muxed_addr); for the core path it is mem_addr_mem. dcache_addr_
            // muxed already selects between them by sel_hptw.
            l2ack_wdog_addr_q     <= {32'h0, dcache_addr_muxed[31:0]};
            // direction: HPTW write-back (core_mem_write_q under sel_hptw) or a
            // core store (any non-zero dcache_wr_gated) -> store; else load.
            l2ack_wdog_is_write_q <= sel_hptw ? core_mem_write_q : (|dcache_wr_gated);
        end
    end
    // Release: mask the L2-core stalls so the access-fault can reach WB. LOCAL to
    // the hptw_stall / hptw_pipeline_stall terms (see atomic_unit_stall below).
    wire l2ack_wdog_release = l2ack_wdog_fault_q;

    // ============================================================
    // Surface EVERY L2 read give-up as a trap
    // ============================================================
    // The baseline give-up path raises a load/store access-fault only when the give-up
    // completes on a DEMANDING op in MEM this cycle with ~sel_hptw. Two classes escaped it
    // and stayed silent: an HPTW PTE-read give-up (masked by the ~sel_hptw gate, so the
    // walker just consumes zeroed/torn PTE data), and a squashed wrong-path load give-up
    // (the refill completes but the demanding load was flushed, so no valid MEM op carries
    // the fault).
    // This sticky latch is PATH-AGNOSTIC: the L2 core's error_q sets on the forced errored
    // give-up completion regardless of requester, so demand, speculative and HPTW give-ups
    // are all caught. It remembers the give-up and forces a precise access-fault at the next
    // VALID MEM instruction (so sepc is meaningful), with stval overridden to the captured
    // give-up address, and clears when the resulting trap flushes the pipeline. A give-up can
    // therefore never be silent.
    wire giveup_pulse_w = dcache_giveup_error_w & dcache_ack_o;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            giveup_fault_q   <= 1'b0;
            giveup_addr_q    <= '0;
            giveup_is_hptw_q <= 1'b0;
        end else if (flush_rst || trap) begin
            giveup_fault_q   <= 1'b0;   // the injected give-up trap took it: clear
            giveup_addr_q    <= '0;
            giveup_is_hptw_q <= 1'b0;
        end else if (giveup_pulse_w) begin
            giveup_fault_q   <= 1'b1;
            // Captured give-up address: the L2 inport addr presented this cycle
            // (dcache_addr_muxed selects the HPTW PTE phys addr vs the data phys
            // addr by sel_hptw), so stval points at what actually gave up.
            giveup_addr_q    <= {32'h0, dcache_addr_muxed[31:0]};
            giveup_is_hptw_q <= sel_hptw;
        end
    end
    // Inject on the next VALID MEM instruction; categorize by that op so a store is
    // suppressed correctly (the LSU-op suppression above holds the store off memory,
    // and this raises the matching store access-fault so it retires as a trap).
    wire        gaf_inject      = giveup_fault_q & inst_valid_mem;
    wire        gaf_is_store_op = mem_write_req_mem | is_atomic_mem;
    wire        gaf_load_inj    = gaf_inject & ~gaf_is_store_op;
    wire        gaf_store_inj   = gaf_inject &  gaf_is_store_op;

`ifdef GIVEUP_DETECT
    // Observation-only STICKY give-up detector. NO control-flow effect: records whether a
    // give-up/rresp EVER fired for D and I, read via read-only CSR 0xFC0. Taps RAW events:
    // D = the l2_cache_outport read give-up pulse, I = icache_fetch_err_i.
    // Set-and-hold-to-reset; RHS reads only. Also records whether the read watchdog ever
    // re-issued (dcache_wdog_ever_q) and the max retry count, to tell an inert watchdog
    // from a firing one.
    logic dcache_giveup_ever_q, icache_giveup_ever_q;
    logic dcache_wdog_ever_q; logic [3:0] dcache_retry_max_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            dcache_giveup_ever_q <= 1'b0;
            icache_giveup_ever_q <= 1'b0;
            dcache_wdog_ever_q   <= 1'b0;
            dcache_retry_max_q   <= 4'd0;
        end else begin
            if (cache_mem_out_error & cache_mem_out_ack) dcache_giveup_ever_q <= 1'b1;
            if (gd_retry)                                dcache_wdog_ever_q   <= 1'b1;
            if (gd_retry_cnt > dcache_retry_max_q)       dcache_retry_max_q   <= gd_retry_cnt;
            if (icache_fetch_err_i)                      icache_giveup_ever_q <= 1'b1;
        end
    end
`endif

    // When the HPTW-walk watchdog has tripped, release the HPTW stalls so the
    // pipeline can advance, mem_wb_reg_en asserts, and the access-fault is
    // captured into the ROB + committed. The committing trap's FlushW then
    // resets the walker. uncached_stall is NOT masked here (the UC watchdog
    // releases it natively via uc_ack_q). hptw_wdog_release is constant-0 until
    // the walk watchdog fires, so normal operation is unaffected.
    wire hptw_wdog_release = hptw_wdog_fault_q;
    // sfence.vma must order prior page-table stores
    // before subsequent implicit address translations. SFENCE_DRAIN_FIX stalled the
    // sfence only until the LSU store queue emptied (lsu_store_drained) — but a store
    // can have left the LSU queue and been ACCEPTED by the cache while it is still
    // committing into the L2 data RAM (M-stage write not yet settled). The HPTW walk
    // that fires right after the fence could then read the stale (pre-store) PTE on
    // the silicon Read-First TDP BRAM. Here we AND in l2_store_settled (the cache is
    // in STATE_LOOKUP with NO M-stage write pending), so the sfence holds until the
    // store has BOTH left the LSU queue AND settled into the L2 data RAM — a true
    // L2-commit barrier. Same no-deadlock argument as SFENCE_DRAIN_FIX: stores keep
    // flowing to L2 while the sfence waits; the stall deasserts the cycle both
    // conditions are met. (Layer 2 — the data-RAM WRITE_FIRST bypass — independently
    // makes any store-vs-walk same-row collision return fresh data, so this Layer 1
    // is belt-and-suspenders for the drain-then-walk ordering.)
    wire sfence_drain_stall = sfencevmaM & ~(lsu_store_drained & l2_store_settled);
`ifdef LSULQ
    // LSULQ: a queued load on the D$ port (lsulq_bg_req) does not belong to the MEM-stage
    // instruction, so the per-access hold (hptw_pipeline_stall) must not freeze the pipeline
    // for it -- removing that hold is the point of the queue.
    // lsulq_exc_hold: an excepting instruction in MEM traps only when it reaches the ROB head,
    // i.e. after the older QUEUED loads complete. Until then hold the pipeline, or wrong-path
    // instructions behind it reach MEM and act (an sret there skipped the ROB count update in
    // a commit cycle -> rob.sv fml_occupancy_matches_pointers, ACT InterruptsU-00). The trap
    // needs only rob_entries[head].exception, not the instruction leaving MEM, so no deadlock.
    // Uses lsulq_exc_mem, NOT exception_mem: exception_mem includes csr_illegal_access, which
    // depends on csr_en = ... & mem_wb_reg_en, so the hold would close a combinational loop
    // through this stall. A CSR instruction never sits in MEM with loads queued (rob_stall_id
    // holds it in ID until the ROB and the queue are empty), so the term is not needed here.
    wire lsulq_exc_hold = lsulq_exc_mem & inst_valid_mem & lsulq_busy;
`ifdef DSTALL_NO_DTLB
    // DSTALL_NO_DTLB + LSULQ (merged 2026-10-12): hptw_stall_pipe drops HPTWStall's IDLE &
    // DTLBMissOrUpdateDAM term. A D-TLB access happens only while the pre-check serves
    // (dprecheck_hold) or the LSU blocking path runs (T_BUSY / AMO: lsu_stall); queued requests
    // bypass the D-MMU (DisableTranslation), so the argument carries over -- checked by a
    // sim-only assertion below. The ~lsulq_bg_req mask, the explicit dprecheck_hold and
    // lsulq_exc_hold are kept exactly as without the cut.
`ifdef LSULQ_SV39
    assign atomic_unit_stall = ((hptw_stall_pipe | (hptw_pipeline_stall & ~lsulq_bg_req) | dprecheck_hold) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall | lsulq_exc_hold;
`else
    assign atomic_unit_stall = ((hptw_stall_pipe | (hptw_pipeline_stall & ~lsulq_bg_req)) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall | lsulq_exc_hold;
`endif
`else
`ifdef LSULQ_SV39
    // dprecheck_hold is OR'd into hptw_pipeline_stall; it belongs to the MEM instruction, so
    // it must survive the background-request mask (a Sv39 load's pre-check holds MEM).
    assign atomic_unit_stall = ((hptw_stall | (hptw_pipeline_stall & ~lsulq_bg_req) | dprecheck_hold) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall | lsulq_exc_hold;
`else
    assign atomic_unit_stall = ((hptw_stall | (hptw_pipeline_stall & ~lsulq_bg_req)) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall | lsulq_exc_hold;
`endif
`endif
`elsif DSTALL_NO_DTLB
    // DSTALL_NO_DTLB: hptw_stall_pipe = HPTWStall without its IDLE & DTLBMissOrUpdateDAM term. A
    // D-TLB access happens only while the pre-check serves (dprecheck_hold=1) or lsu_ql is in
    // T_BUSY / an AMO state (lsu_stall=1), so that term never decided an enable; it only put the
    // live D-TLB on the enable network. hptw_stall_o (I$ request gate) keeps the full HPTWStall.
    assign atomic_unit_stall = ((hptw_stall_pipe | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall;
`else
    assign atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall) & ~hptw_wdog_release & ~l2ack_wdog_release) | uncached_stall | sfence_drain_stall | fencei_drain_stall | wfi_wait_stall;
`endif



    // ============================================
    // Exception Encoder
    // ============================================
    logic [5:0] e_code_mem;
    logic pc_in_boot_rom;
    logic pc_in_imem;
    logic [63:0] mtval;
    logic [63:0] stval;
    
    assign pc_in_boot_rom        = (current_pc_mem & 64'hFFFFF000) == 64'hFFFFF000;
`ifdef tracer
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF0000) == 64'h80000000;
`else
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF8000) == 64'h80000000;
`endif
    // Instruction address misaligned (cause 0) on a taken branch/jump target.
    // IALIGN follows misa.C: 16 bits when C is implemented, else 32. Only bit[1] is ever
    // tested -- bit[0] cannot be set because pc_jump_exe forces it to 0 (JALR clears the LSB
    // per spec; branch/JAL immediates are even). With C implemented IALIGN=16, so this fault
    // can never fire, which is what the spec requires. Testing |pc_jump_mem[1:0]
    // unconditionally trapped every legal RVC branch whose target is 2-mod-4.
    assign inst_addr_malign_mem  = pc_sel_mem_v & pc_jump_mem[1] & ~misa_csr_reg[2];
    // the core could
    // NEVER take an instruction access-fault — the detection was commented out and
    // the signal tied to 0. In bare/M-mode (OpenSBI) there was therefore ZERO fetch-
    // fault coverage; a wild jump to unbacked PA fetched garbage instead of trapping
    // scause=1. In sv39 mode the MMU/HPTW path (instr_af_mem) already covers fetch
    // faults, so this bare-mode check is gated by ~mmu_active_w to avoid double/
    // spurious faults. A dedicated fetch-PA pmachecker (ExecuteAccessF=1) on the
    // MEM-stage PC (VA==PA in bare mode) drives PMAInstrAccessFaultF. Verified not to
    // fault legitimate fetches across the full DRAM/boot-ROM/peripheral map.
    logic pma_fetch_af;
    pmachecker #(P) fetch_stage_pma(
        .PhysicalAddress(current_pc_mem[P.PA_BITS-1:0]),
        .Size(2'b10),
        .CMOpM('b0),
        .AtomicAccessM(1'b0),
        .ExecuteAccessF(1'b1),
        .WriteAccessM(1'b0),
        .ReadAccessM(1'b0),
        .PBMemoryType(2'b00),
        .Cacheable(),
        .Idempotent(),
        .SelTIM(),
        .PMAInstrAccessFaultF(pma_fetch_af),
        .PMALoadAccessFaultM(),
        .PMAStoreAmoAccessFaultM()
    );
    assign inst_access_fault_mem = inst_valid_mem & ~mmu_active_w & pma_fetch_af;
    assign e_code_mem[5] = 1'b0;
    

    // OR the UC-FSM + HPTW-walk watchdog access-faults into the
    // exception_encoder so a timed-out MMIO transaction (UC) or page-table walk
    // (HPTW) surfaces as a clean load/store access-fault (scause 5/7) instead of
    // a silent freeze. Direction comes from the latched watchdog flags. The
    // faulting address (stval) is overridden to the stuck MMIO PA (uc_wdog_addr_q,
    // typically 0x21xxxxxx for the PLIC) or the walk VA (hptw_wdog_va_q). The UC
    // address takes priority in the unlikely case both latch (they are on
    // mutually-exclusive paths: sel_hptw vs ~sel_hptw, so this is belt-and-braces).
    wire        wdog_load_af  = (uc_wdog_fault_q   & ~uc_wdog_is_write_q)
                              | (hptw_wdog_fault_q & ~hptw_wdog_is_write_q);
    wire        wdog_store_af = (uc_wdog_fault_q   &  uc_wdog_is_write_q)
                              | (hptw_wdog_fault_q &  hptw_wdog_is_write_q);
    wire        wdog_any      = uc_wdog_fault_q | hptw_wdog_fault_q;
    wire [63:0] wdog_tval     = uc_wdog_fault_q ? {32'h0, uc_wdog_addr_q}
                                                : hptw_wdog_va_q;
    wire        ee_load_af    = load_access_fault_mem      | wdog_load_af;
    wire        ee_store_af   = store_amo_access_fault_mem | wdog_store_af;
    wire [63:0] ee_lsu_addr   = wdog_any ? wdog_tval : mem_addr;
    // OR the L2-core inport-ack watchdog access-fault into the
    // exception_encoder. Composes ON TOP of whatever base selects are active
    // (NOPROG_WDOG > MMIO_HPTW_WDOG > plain), so the macros stack. A stalled L2
    // cached load / HPTW PTE read -> load/store access-fault (scause 5/7) with
    // stval = the stuck L2 inport address (l2ack_wdog_addr_q: a PTE phys addr
    // 0x80xxxxxx for an HPTW read, or the data phys addr for a cached op). When
    // l2ack_wdog_fault_q is set, the watchdog tval overrides the base lsu addr.
    wire        l2ack_load_af   = l2ack_wdog_fault_q & ~l2ack_wdog_is_write_q;
    wire        l2ack_store_af  = l2ack_wdog_fault_q &  l2ack_wdog_is_write_q;
    // Base selects = the highest-priority existing tier (mirrors the encoder
    // port-connect priority below).
    wire        la_base_load_af  = ee_load_af;
    wire        la_base_store_af = ee_store_af;
    wire [63:0] la_base_lsu_addr = ee_lsu_addr;
    wire        la_load_af   = la_base_load_af  | l2ack_load_af;
    wire        la_store_af  = la_base_store_af | l2ack_store_af;
    wire [63:0] la_lsu_addr  = l2ack_wdog_fault_q ? l2ack_wdog_addr_q : la_base_lsu_addr;
    // compose the give-up beacon ON TOP of the highest
    // existing fault tier (L2ACK_WDOG > NOPROG_WDOG > MMIO_HPTW_WDOG > plain), then
    // OR in the sticky give-up injection + override stval with the give-up address.
    wire        gaf_b_load_af  = la_load_af;
    wire        gaf_b_store_af = la_store_af;
    wire [63:0] gaf_b_lsu_addr = la_lsu_addr;
    wire        gaf_final_load_af  = gaf_b_load_af  | gaf_load_inj;
    wire        gaf_final_store_af = gaf_b_store_af | gaf_store_inj;
    wire [63:0] gaf_final_lsu_addr = giveup_fault_q ? giveup_addr_q : gaf_b_lsu_addr;
    exception_encoder exception_encoder_inst (
        .ecall                   (ecall_mem),
        .ebreak                  (ebreak_inst_mem),
        .inst_addr_malign        (inst_addr_malign_mem),
        .inst_access_fault       (inst_access_fault_mem | instr_af_mem), // | instr_af_mem),
        .load_addr_malign        (load_addr_malign_mem),
        .load_access_fault       (gaf_final_load_af),
        .store_amo_addr_malign   (store_amo_addr_malign_mem),
        .store_amo_access_fault  (gaf_final_store_af),
        .illegal_inst            (illegal_inst_mem),
        // F7: a fetch fault in the second half of a straddling 32-bit instruction reports the
        // faulting portion (pc+2) in tval (priv spec 3.1.16); mepc stays at the instruction (ROB pc).
        .faulting_inst_addr      (inst_addr_malign_mem ? pc_jump_mem
                                  : (current_pc_mem + {62'd0, instr_fhi_mem, 1'b0})),
        // Use the pipeline-register virtual address (mem_addr) for mtval/stval.
        // The RISC-V spec requires the virtual faulting address. mem_addr_mem (physical)
        // and mem_addr_mem_virt (LSU queue output) are both 0 when the misalignment
        // exception fires; mem_addr is valid immediately at the MEM stage.
        // MMIO_HPTW_WDOG overrides this with the stuck MMIO PA / walk VA.
        .faulting_lsu_addr       (gaf_final_lsu_addr),
        .faulting_instr          (inst_mem),
        .exception_o             (exception_mem),
        .exception_code_o        (e_code_mem[4:0]),
        .mtval_value_o           (mtval), // why mtval and stval? they are same ... change to tval?
        .stval_value_o           (stval),
        .current_priv_mode       (current_priv_mode)
        // TO BE ADDED with MMU ------------------
        ,.instr_page_fault        (instr_pf_mem), //instr_pf_mem),
        // FIX: data load/store page faults were hard-wired to 1'b0,
        // so the core could NEVER take a data page fault — an invalid/illegal PTE
        // on a load/store fell through to a PMA access fault (mcause 5/7) instead
        // of a page fault (mcause 13/15). On silicon this turned the kernel's
        // get_page_from_freelist bad-pointer access into a non-delegated access
        // fault (OpenSBI medeleg lacks bit 5/7) that wedged in M-mode instead of a
        // delegated page fault that the kernel would oops on. LSULoad/StoreAmoPageFaultM
        // are the dmmu TLBPageFault outputs (combinational at MEM, mirror of the
        // LSULoad/StoreAmoAccessFaultM wiring) and are naturally 0 when satp=Bare or
        // in M-mode (Translate=0). Reproduced + verified by hptw_invalid_pte_fault.S.
        // a misaligned LR/SC/AMO access fault outranks the page fault
        .load_page_fault         (lpf_mem_eff & ~atomic_malign_mem),
        .store_amo_page_fault    (spf_mem_eff & ~atomic_malign_mem)
    );
`ifdef LSULQ
    // Same encoder without the CSR illegal-access term (see lsulq_exc_hold). Only exception_o
    // is used; synthesis keeps just that OR.
    exception_encoder lsulq_exc_nocsr_inst (
        .ecall                   (ecall_mem),
        .ebreak                  (ebreak_inst_mem),
        .inst_addr_malign        (inst_addr_malign_mem),
        .inst_access_fault       (inst_access_fault_mem | instr_af_mem),
        .load_addr_malign        (load_addr_malign_mem),
        .load_access_fault       (gaf_final_load_af),
        .store_amo_addr_malign   (store_amo_addr_malign_mem),
        .store_amo_access_fault  (gaf_final_store_af),
        .illegal_inst            (exe_mem_bus_o.illegal_inst & inst_valid_mem),
        .faulting_inst_addr      (current_pc_mem),
        .faulting_lsu_addr       (gaf_final_lsu_addr),
        .faulting_instr          (inst_mem),
        .exception_o             (lsulq_exc_mem),
        .exception_code_o        (),
        .mtval_value_o           (),
        .stval_value_o           (),
        .current_priv_mode       (current_priv_mode)
        ,.instr_page_fault       (instr_pf_mem),
        .load_page_fault         (lpf_mem_eff & ~atomic_malign_mem),
        .store_amo_page_fault    (spf_mem_eff & ~atomic_malign_mem)
    );
`endif


    // ============================================
    // CSR FILE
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

    // An interrupt may only be taken at an instruction boundary, with no in-flight
    // committed bus op preempted.
    // Boundary = rob_head_commit (ROB head valid and retiring this cycle). When it is high,
    // commit_exception_pc is the committing head's PC, so mepc/sepc latch the correct
    // interrupted-instruction PC instead of the 0 default when the head is not retiring --
    // the interrupt attaches to the committing instruction.
    // Not-busy = the head's committed bus operation has drained. atomic_unit_stall already
    // folds the HPTW stalls, uncached_stall and sfence_drain_stall, so an in-flight walk or
    // an in-flight uncached MMIO beat keeps it high and an interrupt cannot preempt a
    // partially-processed memory request. We additionally require the committed-store queue
    // to be globally visible, so a just-committed store is not double-issued by a
    // mid-flight ROB reset. The synchronous-exception path is unchanged (already
    // ROB-commit-gated).
`ifdef LSUDQ_CQ
    // committed stores survive the trap, so an interrupt waits only for the speculative side
    wire int_store_busy = ~lsulq_spec_drained;
`else
    wire int_store_busy = ~lsu_store_drained;
`endif
`ifdef TRAP_DMMU_CUT
    // TRAP_DMMU_CUT: atomic_unit_stall carries LIVE dmmu/immu terms into `trap` (HPTWStall's
    // IDLE&TLBMiss, hptw_req_active, dprecheck_hold, WAIT_ACK's dummy_ack). Use only FSM state
    // and flops: sel_hptw for a walk in flight, the D$ request FSM for an in-flight access,
    // lsu_txn_busy for a request being presented (lsu_ql only requests from T_BUSY/AMO), plus
    // atomic_unit_stall_q for anything the live terms flagged last cycle. It can only ADD busy
    // cycles, so an interrupt may be taken at most one cycle later, never wrongly. What it no
    // longer blocks is an interrupt in the first cycle of a walk start or pre-check, which the
    // trap's own FlushW / mem_wb_reg_clr aborts -- the same collision an exception trap takes.
    // Unlike M3c (main tree INT_BOUNDARY_CUT), this removes the cone at its source together
    // with precise_block_w above, instead of registering int_boundary_ok downstream of it.
    logic atomic_unit_stall_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) atomic_unit_stall_q <= 1'b0;
        else          atomic_unit_stall_q <= atomic_unit_stall;
    wire int_walk_busy = (sel_hptw | (state_q == WAIT_ACCEPT) | (state_q == WAIT_ACK))
                       & ~hptw_wdog_release & ~l2ack_wdog_release;
`ifdef INTB_SFENCE_Q
    // INTB_SFENCE_Q (2026-10-08): sfence_drain_stall carries l2_store_settled = ~D$ CacheStall
    // (cvw_cache_wrap.sv:350), the one live D-side term left in `trap` after TRAP_DMMU_CUT --
    // it headed every failing path of the cut3 50 MHz build. sfencevmaM is the MEM-register
    // decode the drain stall is ANDed from, so this only ADDS busy cycles: an interrupt waits
    // while an sfence / satp write sits in MEM, at most ~1 cycle past the drain.
    wire int_sfence_busy = sfencevmaM;
`else
    wire int_sfence_busy = sfence_drain_stall;
`endif
    wire int_committed_busy = int_walk_busy | lsu_txn_busy | uncached_stall | int_sfence_busy
                            | fencei_drain_stall | wfi_wait_stall | atomic_unit_stall_q
                            | int_store_busy;
`else
    wire int_committed_busy = atomic_unit_stall | int_store_busy;
`endif
    wire int_boundary_ok    = rob_head_commit & ~int_committed_busy;
    // debug halt (F11): everything dispatched has retired and committed stores are globally visible
`ifdef LSULQ
    // merged 2026-10-13 (F11 + LSUDQ_CQ): the ROB can be empty while committed stores are still
    // queued (LSUDQ_CQ) or being written; halt only once every store is in the D$ (debug memory
    // accesses then see them), like fence.i / sfence.vma.
    assign core_quiet = rob_empty & ~int_committed_busy & lsu_store_drained & l2_store_settled;
`else
    assign core_quiet = rob_empty & ~int_committed_busy;
`endif
`ifdef DBG_QUIET_Q
`ifndef SYNTHESIS
    // core_dbg_fsm halts on last cycle's core_quiet (sampled under halt_drain). With dispatch blocked
    // it must still hold now for everything an instruction creates: an empty ROB, no queued store.
    a_dbg_quiet_q: assert property (@(posedge clk) disable iff (!reset_n)
        ($past(halt_drain & core_quiet) & halt_drain) |-> (rob_empty & lsu_store_drained));
`endif
`endif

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
        // SILICON FIX: the old clear was `trap`-ONLY, so a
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


    // trap_ret should now be trap_mret and trap_sret (or OR of trap_mret and trap_sret)
    csr_file csr_file_inst (
        .clk             (clk           ),
        .reset_n         (reset_n       ),
        .exe_mem_reg_en  (exe_mem_reg_en),
        .exe_mem_reg_clr (exe_mem_reg_clr),
        .dont_trap       (dont_trap     ),
        .csr_en          (core_halted ? dbg_csr_write   : (csr_en_mem & mem_wb_reg_en & ~exception_inflight)),
`ifdef CSR_ILL_NOSTALL
        // CSR_ILL_NOSTALL (2026-10-08): the illegal-instruction check uses the decoded write
        // intent WITHOUT mem_wb_reg_en. Legality does not depend on whether MEM advances this
        // cycle; the stall enable only gates the WRITE. Takes lsu_stall / atomic_unit_stall ->
        // mem_wb_reg_en -> illegal_inst_mem -> exception_mem -> ROB off the critical path.
        .csr_chk_en      (core_halted ? dbg_csr_write   : (csr_en_mem & ~exception_inflight)),
`endif
        .csr_cmd         (core_halted ? 2'b01           : csr_cmd_mem   ), // read and write csr through the debug
        .csr_addr        (core_halted ? dbg_ar_ad[11:0] : csr_addr_mem  ),
`ifdef DBG_CSR_ILL_PIPE
        .csr_addr_pipe   (csr_addr_mem),
`endif
        .csr_wdata       (core_halted ? dbg_ar_do       : csr_wdata_mem ),
        .csr_rdata       (csr_rdata_mem ),
        .cinst_pc        (commit_exception_pc      ),
        .dfault_epc_valid(dfault_epc_valid_w       ),
        .dfault_epc      (dfault_pc_q              ),
        .exception_i     (commit_exception         ),
        .e_code          (commit_exception_code    ),
        .int_boundary_ok (int_boundary_ok          ),
        .commit_next_pc_i(commit_next_pc           ), // epc on INTERRUPT: redirect target ...
        .commit_pc_select_i(commit_pc_select        ), // ... only when the retiring instr redirected
        .commit_seq_next_pc_i(commit_seq_next_pc     ), // ... else its RVC-correct pc+2/pc+4
        .irq_timer       (timer_irq),
        .mtime_i         (mtime_i),
`ifdef GIVEUP_DETECT
        // 0xFC0: [7:4]=D max-retry, [3]=0, [2]=D wdog-fired-ever(#1 armed?), [1]=I giveup, [0]=D giveup
        .giveup_ever_i   ({dcache_retry_max_q, 1'b0, dcache_wdog_ever_q, icache_giveup_ever_q, dcache_giveup_ever_q}),
`endif
        .iafw_addrs_i    (iafw_addrs_w),
        .iafw_terms_i    (iafw_terms_w),
        .iafw_lterm_i    (iafw_lterm_w),
        .iafw_xterm_i    (iafw_xterm_w),
        .m_external_irq  (m_external_irq),
        .s_external_irq  (s_external_irq),
        .priv_lvl        (current_priv_mode),
        .trap            (trap          ),
        .tvec            (tvec          ),
`ifdef TRAP_VEC_SPLIT
        .tvec_hi_inc     (tvec_hi_inc   ),
`endif
`ifdef TRAP_PC_PRE
        .trap_pc_pre     (trap_pc_pre   ),
`endif
        .epc             (trap_return_pc), // EPC: Exception Program Counter
        .trap_cause      (trap_cause    ),
        .is_interrupt_o  (is_interrupt_w),
        .trap_mret       (trap_mret & ~dont_trap),
        .trap_sret       (trap_sret & ~dont_trap),
        .trap_mret_mem   (trap_mret_mem),
        .trap_sret_mem   (trap_sret_mem),
        .mtval_i         (commit_mtval),
        // stval from the ROB-captured value (same as mtval), not the encoder's combinational output
        // at trap time — that sampled whatever sat in MEM when the trap was finally taken.
        .stval_i         (commit_mtval),
        .illegal_access  (csr_illegal_access),
        .msip_out        (msip_out),
        .csr_inst        (csr_inst_mem),
        .instret_inc_i   (commit_reg),
        .pmu_count_en_i  (~core_halted),
        .retire_i        (pmu_retire),
        .pmu_cat_i       (pmu_cat),
        .pmu_ev2_i       (pmu_ev2),
        .pmu_ev3_i       (pmu_ev3),
        .pmu_ev4_i       (pmu_ev4),
        .misa            (misa_csr_reg)
        // TO BE ADDED with MMU --------------------
        ,.SATP_REGW       (SATP_REGW), 
        .STATUS_MXR      (STATUS_MXR),
        .STATUS_SUM      (STATUS_SUM),
        .STATUS_TW       (STATUS_TW),
        .STATUS_TSR      (STATUS_TSR),
        .wfi_wake_o      (wfi_wake),
        .int_pending_o   (csr_int_pending),
        .STATUS_TVM      (STATUS_TVM),
        .STATUS_MPRV     (STATUS_MPRV),
        .STATUS_MPP      (STATUS_MPP), 
        .STATUS_SPP      (STATUS_SPP),
        .ENVCFG_PBMTE    (ENVCFG_PBMTE),   
        .ENVCFG_ADUE     (ENVCFG_ADUE),
        .PMPCFG_ARRAY_REGW(PMPCFG_ARRAY_REGW), 
        .PMPADDR_ARRAY_REGW(PMPADDR_ARRAY_REGW)
    );

    assign dbg_csr_result = csr_rdata_mem;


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
    // registered shadow of the committed-PC / redirect
    // control state, mark_debug'd so the PC-probe ILA can answer whether, under
    // free-run, committed PC stays in the loop or ESCAPES — and via which
    // redirect (branch/jump pc_sel vs trap). Real flops => survive P&R intact.
    // Sampled every core_clk. TEMPORARY (TEMPORARY_FPGA_CHANGES.md): remove the
    // ILA_PCPROBE block before a production bitstream.
 `define PCDBG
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
    // ILA-WANDER companion block (TEMPORARY -- see TEMPORARY_FPGA_CHANGES.md)
    // ============================================================
    // PURE OBSERVATION: every signal is sampled into a mark_debug'd register on core_clk;
    // no logic change. Remove before a production bitstream.
    // Discriminates three causes of the silicon control-flow wander: a corrupted trap
    // vector (compare dbg_w_next_pc against dbg_w_trap_pc), a corrupted fetch after the
    // load (dbg_w_fetch_va / dbg_w_fetch_pa with the itlb_miss / sel_hptw context), and
    // ROB/commit PC corruption (dbg_w_commit_pc vs dbg_w_pc_mem). Addresses are captured
    // as {high tag, low 32b}; the *_hi nibble gives the sign-extension context.
`ifdef WANDER_ILA_OFF
    // WANDER_ILA_OFF (2026-10-15): no ILA reads these; without mark_debug synthesis prunes them.
    // They were failing endpoints on next_pc_if1 / the load-fault cone (m150_bppe -1.33).
`define WANDER_MD
`else
`define WANDER_MD (* mark_debug = "true" *)
`endif
    `WANDER_MD reg [31:0] dbg_w_fetch_va_lo;   // corrected_pc_if1[31:0] (IF fetch VA)
    `WANDER_MD reg [3:0]  dbg_w_fetch_va_hi;   // corrected_pc_if1[35:32]
    `WANDER_MD reg [31:0] dbg_w_fetch_pa_lo;   // current_pc_if[31:0] (ITLB-translated fetch PA)
    `WANDER_MD reg [31:0] dbg_w_next_pc_lo;    // next_pc_if1[31:0] (redirect target -> PC)
    `WANDER_MD reg [3:0]  dbg_w_next_pc_hi;    // next_pc_if1[35:32]
    `WANDER_MD reg [31:0] dbg_w_trap_pc_lo;    // trap_pc[31:0] (stvec/mtvec mux output)
    `WANDER_MD reg [31:0] dbg_w_pc_mem_lo;     // current_pc_mem[31:0] (PC running at MEM)
    `WANDER_MD reg [31:0] dbg_w_commit_pc_lo;  // commit_exception_pc[31:0](ROB-head PC @ commit/trap)
    `WANDER_MD reg [31:0] dbg_w_ld_va_lo;      // mem_addr_mem_virt[31:0] (the faulting ld data VA)
    `WANDER_MD reg [3:0]  dbg_w_ld_va_hi;      // mem_addr_mem_virt[35:32]
    `WANDER_MD reg [5:0]  dbg_w_ecode;         // e_code_mem (scause being written on trap)
    `WANDER_MD reg [1:0]  dbg_w_priv;          // current_priv_mode
    `WANDER_MD reg        dbg_w_trap;          // trap (commit-time redirect to vector)
    `WANDER_MD reg        dbg_w_trap_ret;      // trap_ret_mem (mret/sret redirect)
    `WANDER_MD reg        dbg_w_exc_mem;       // exception_mem (MEM-stage exception detected)
    `WANDER_MD reg        dbg_w_ivalid_mem;    // inst_valid_mem (commit/exec valid)
    `WANDER_MD reg        dbg_w_pc_sel_mem;    // pc_sel_mem (branch/jump-taken redirect)
    `WANDER_MD reg        dbg_w_itlb_miss;     // ITLBMissF (I-side TLB miss -> fetch walk)
    `WANDER_MD reg        dbg_w_dtlb_miss;     // DTLBMissM (D-side TLB miss)
    `WANDER_MD reg        dbg_w_sel_hptw;      // sel_hptw (HPTW owns the bus)
    `WANDER_MD reg        dbg_w_load_pf;       // LSULoadPageFaultM (load page-fault)
    `WANDER_MD reg        dbg_w_load_af;       // LSULoadAccessFaultM (load access-fault)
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

    // ============================================================
    // ILA_AUIPC
    // PURE OBSERVATION: registered shadow of the EXECUTE + WRITEBACK path for the auipc-drop
    // triage. Paired with the fetch-read-return probes in cvw_icache_wrap.sv, this lets the
    // die-PC ILA discriminate WHERE a5 loses the auipc result:
    // (a) fetched TORN -> dbg_a_inst_if/inst_id show a wrong opcode at the auipc PC
    // (cross-check with the cvw_icache_wrap fetch-read-return probes);
    // (b) executed wrong -> dbg_a_result_exe (auipc ALU output) is wrong at dbg_a_pc_exe;
    // (c) forward dropped -> dbg_a_rdata1_exe (base forwarded into the dependent lw) is wrong;
    // (d) writeback dropped-> dbg_a_commit_we/rd/data (the retire write into a5) is wrong/absent.
    // Sampled every core_clk; NO functional change.
    // ============================================================

    // ============================================
    // MEM-WB Pipeline Register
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
    // Write Back Stage
    // ============================================


    assign reg_wdata_wb =  
                          result_wb; 
    assign rd_wb        = rd_wb_;
    assign reg_write_wb = reg_write_wb_;



    // ============================================
    // Reordering Buffer
    // ============================================


`ifdef tracer
        wire [31:0] commit_inst;
        wire [63:0] commit_rdata1, commit_rdata2;
        wire [4:0]  commit_rs1, commit_rs2;
        wire [63:0] commit_pc;
`endif

    logic rob_insert_id;// only valid AND fresh instructions are sent to the rob
    assign rob_insert_id = inst_valid_id & ~id_exe_reg_clr & id_exe_reg_en;

    // PMU: instruction class from the decompressed instruction, and ROB observation outputs.
    wire [3:0] pmu_iclass_id = c2_perf_pkg::iclass_of(inst_id);
    logic       pmu_retire, pmu_retire_redirect, pmu_retire_rvc;
    logic [3:0] pmu_retire_iclass, pmu_head_iclass;
    logic       pmu_head_valid, pmu_head_complete, pmu_head_blocked;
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
        .iclass_id      (pmu_iclass_id  ),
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
`ifdef BP_PLUMB
        .bp_redirect_mem(bp_redirect_mem),
`endif
        .trap_mret_mem  (trap_mret_mem  ),
        .trap_sret_mem  (trap_sret_mem  ),
        // Stamp the deferred fault on the FAULTING STORE's own entry when that entry is
        // still live, so older in-flight instructions drain and retire normally (precise
        // trap). If it has already retired, fall back to rob_head -- bit-for-bit the
        // original behaviour, which is what the sv39 ACT tests rely on.
        .dfault_q_id    (dfault_tgt_id_w),
        .dfault_q_live  (dfault_tgt_live_w),
        .rob_id_mem     (dfault_fire ? (dfault_use_tgt_w ? dfault_tgt_id_w : rob_head)
                                     : rob_id_mem),
        .next_pc_mem    (pc_jump_mem    ),
        // pc_plus_4_id comes from the IF2 bus field `is_comp_if2 ? pc_plus_2_if2 : pc_plus_4_if2`,
        // so it is the RVC-correct sequential next PC of the instruction being dispatched.
        .seq_next_pc_id (pc_plus_4_id   ),
        .exception_mem  (exception_mem  ),
        .exception_code_mem(exception_mem ? e_code_mem : 6'd0),
        .mtval_mem      (exception_mem ? mtval : 64'd0),
        
        .complete_wb    (inst_valid_wb & ~mem_to_reg_wb & ~mem_write_wb & ~is_atomic_wb),
        .rob_id_wb      (rob_id_wb      ),
        .rd_data_wb     (reg_wdata_wb   ),

        .precise_block    (precise_block_w),
        .precise_block_id (rob_id_mem),
        .lsu_complete   (lsu_rob_complete_mem),
        .lsu_rob_id     (lsu_rob_id_mem ),
        .lsu_st_rob_id  (lsu_st_rob_id_mem),
        .lsu_rd_data    (lsu_rob_data_mem ),
        .lsu_rob_stall  (lsu_rob_stall | dfault_commit_block),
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
        .trap_flush     (rob_flush_all),
`ifdef BARE_PMP_EXE
        .sfencevmaM     (sfencevmaM | satp_wr_mem | csr_bar_mem),
`else
        .sfencevmaM     (sfencevmaM | satp_wr_mem),
`endif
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
        .commit_seq_next_pc(commit_seq_next_pc),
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
        .rob_head_commit_o   (rob_head_commit   ),
        .lsu_st_direct_valid (lsu_st_direct_valid),
        .retire_o            (pmu_retire         ),
        .retire_iclass_o     (pmu_retire_iclass  ),
        .retire_redirect_o   (pmu_retire_redirect),
        .retire_rvc_o        (pmu_retire_rvc     ),
        .head_valid_o        (pmu_head_valid     ),
        .head_complete_o     (pmu_head_complete  ),
        .head_iclass_o       (pmu_head_iclass    ),
        .head_blocked_o      (pmu_head_blocked   )
    );

    // ---------------- PMU event generation / commit-slot classifier ----------------
    logic [4:0]  pmu_cat;
    logic [23:0] pmu_ev2, pmu_ev3, pmu_ev4;
    c2_perf_events #(.ROB_ID_W($clog2(ROB_DEPTH))) u_perf_events (
        .clk                (clk),
        .reset_n            (reset_n),
        .retire             (pmu_retire),
        .retire_iclass      (pmu_retire_iclass),
        .retire_redirect    (pmu_retire_redirect),
        .retire_rvc         (pmu_retire_rvc),
        .head_valid         (pmu_head_valid),
        .head_complete      (pmu_head_complete),
        .head_iclass        (pmu_head_iclass),
        .head_blocked       (pmu_head_blocked),
        .rob_head           (rob_head),
        .rob_full           (rob_stall),
        .rob_empty          (rob_empty),
        .rob_insert         (rob_insert_id),
        .rob_tail           (next_rob_id),
        .trap               (trap),
        .is_interrupt       (is_interrupt_w),
`ifdef BP_PLUMB
        // with prediction only a mispredict flushes and refills: REDIRECT_BRANCH / set 4 bit 13 then
        // measure mispredicts (set 2 bit 5 "taken" still comes from the ROB's recorded outcome)
        .pc_sel_mem         (bp_redirect_mem),
`else
        .pc_sel_mem         (pc_sel_mem),
`endif
        .mem_wb_reg_en      (mem_wb_reg_en),
        .exe_mem_reg_en     (exe_mem_reg_en),
        .trap_ret_mem       (trap_ret_mem),
        .fenceiM            (fenceiM),
        .sfencevmaM         (sfencevmaM | satp_wr_mem),
        .inst_valid_mem     (inst_valid_mem),
        .rob_id_mem         (rob_id_mem),
        .lsu_complete       (lsu_rob_complete_mem),
        .lsu_complete_id    (lsu_rob_id_mem),
        .itlb_miss          (ITLBMissF),
        .itlb_miss_or_upd   (ITLBMissOrUpdateAF),
        .dtlb_miss          (DTLBMissM),
        .dtlb_miss_or_upd   (DTLBMissOrUpdateDAM),
        .ptw_busy           (sel_hptw),
        .dprecheck_hold     (dprecheck_hold),
        .dmmu_serve_mem     (dmmu_serve_mem),
        .uncached_stall     (uncached_stall),
        .uncached_fire      (uc_fire_now),
        .lsu_stall          (lsu_stall),
        .atomic_unit_stall  (atomic_unit_stall),
        .icache_stall       (icache_stall),
        .wfi_wait_stall     (wfi_wait_stall),
        .fencei_drain_stall (fencei_drain_stall),
        .sfence_drain_stall (sfence_drain_stall),
        .ic_perf            (ic_perf),
        .dc_perf            (dc_perf),
        .ic_axi             (ic_axi_perf),
        .dc_axi             ({dcache_axi_arvalid_o & dcache_axi_arready_i,
                              dcache_axi_rvalid_i & dcache_axi_rready_o,
                              dcache_axi_rvalid_i & dcache_axi_rready_o & dcache_axi_rlast_i,
                              dcache_axi_awvalid_o & dcache_axi_awready_i,
                              dcache_axi_bvalid_i & dcache_axi_bready_o}),
        .inst_valid_id      (inst_valid_id),
        .csr_inst_id        (csr_inst_id),
        .rob_read_stall     (rob_read_stall),
        .fetch_straddle     (prv_fetch_busy),
        .haz                (pmu_haz),
        .div_busy           (div_busy),
        .div_rob_id         (div_rob_id),
        .inst_valid_if2     (inst_valid_if2),
        .inst_valid_exe     (inst_valid_exe),
        .inst_valid_wb      (inst_valid_wb),
        .rob_id_exe         (rob_id_exe),
        .rob_id_wb          (rob_id_wb),
        .if_id_reg_en       (if_id_reg_en),
        .id_exe_reg_en      (id_exe_reg_en),
        .clr_id_eff         (if_id_reg_clr | if_id_reg_clr_ff | if2_id_flush_active),
        .clr_exe_eff        (id_exe_reg_clr),
        .clr_mem_eff        ((exe_mem_reg_clr & mem_wb_reg_en) | trap | (trap_ret_mem & mem_wb_reg_en) |
                             ((is_div_exe | is_mul_exe) & exe_mem_reg_en)),
        .clr_wb_eff         (mem_wb_reg_clr),
        .is_mul_exe         (is_mul_exe),
        .is_div_exe         (is_div_exe),
        .stfwd_hazard       (stfwd_auipc_hazard | stfwd_wsd_hazard | stfwd_ld_base_hazard),
        .precise_block_raw  (precise_block_w),
        .cat_o              (pmu_cat),
        .ev2_o              (pmu_ev2),
        .ev3_o              (pmu_ev3),
        .ev4_o              (pmu_ev4)
    );

`ifdef PMU_CYCLE_DUMP
    // Simulation-only audit trace (bench/host/cycle_audit.py): one line per cycle (from the first
    // PMU region on; column cnt = the cycle is counted) with raw pipeline state, so the commit-slot
    // classifier can be re-derived independently with continuous state across regions.
    // Enable with +define+PMU_CYCLE_DUMP and run with +pmu_dump=<file>. Not synthesised.
    integer      pmu_dump_fd = 0;
    logic [63:0] pmu_dump_cyc = '0;
    initial begin
        string fn;
        if ($value$plusargs("pmu_dump=%s", fn)) begin
            pmu_dump_fd = $fopen(fn, "w");
            $fwrite(pmu_dump_fd, "cyc cat commit commit_id head n empty full insert ins_id inst_id pc_id ",
                    "v_if2 v_id v_exe id_exe v_mem id_mem v_wb id_wb pc_exe pc_mem ",
                    "en_pc en_ifid en_idexe en_exemem en_memwb clr_ifid clr_idexe clr_exemem ",
                    "c_wb c_wb_id c_lsu c_lsu_id c_mul c_mul_id c_div c_div_id st_ok st_id st_direct lsu_rob_stall ",
                    "precise_blk exc head_cpl lsu_stall amo_stall ic_stall haz rob_stall_id ",
                    "pc_sel trap tret fencei sfence ic_perf dc_perf unc_stall ptw dtlb itlb div_busy pc_if ",
                    "clr_id_eff clr_exe_eff clr_mem_eff clr_wb_eff is_mul_exe is_div_exe csr_ser rob_read_stall ",
                    "stfwd straddle dtlb_upd head_blocked exc_mem wfi fencei_drain sfence_drain cnt\n");
        end
    end
    // mcycle counts from reset; start dumping only after the first time counting stops (the
    // first c2_pmu_start), so boot code and benchmark warm-up runs are not dumped.
    logic pmu_dump_armed = 1'b0;
    always_ff @(posedge clk) begin
        pmu_dump_cyc <= pmu_dump_cyc + 64'd1;
        if (reset_n && !csr_file_inst.cnt_cy) pmu_dump_armed <= 1'b1;
        if (pmu_dump_fd != 0 && reset_n && pmu_dump_armed)
            $fwrite(pmu_dump_fd,
                "%0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h %0h\n",
                pmu_dump_cyc, pmu_cat, pmu_retire, commit_rob_id, rob_head, rob_n, rob_empty, rob_stall,
                rob_insert_id, next_rob_id, inst_id, current_pc_id[31:0],
                inst_valid_if2, inst_valid_id, inst_valid_exe, rob_id_exe, inst_valid_mem, rob_id_mem,
                inst_valid_wb, rob_id_wb, current_pc_exe[31:0], current_pc_mem[31:0],
                pc_reg_en, if_id_reg_en, id_exe_reg_en, exe_mem_reg_en, mem_wb_reg_en,
                if_id_reg_clr, id_exe_reg_clr, exe_mem_reg_clr,
                inst_valid_wb & ~mem_to_reg_wb & ~mem_write_wb & ~is_atomic_wb, rob_id_wb,
                lsu_rob_complete_mem, lsu_rob_id_mem, mul_ready, mul_rob_id, div_ready, div_rob_id,
                lsu_st_comp_valid, lsu_st_rob_id_mem, lsu_st_direct_valid, lsu_rob_stall | dfault_commit_block,
                precise_block_w, commit_exception, pmu_head_complete,
                lsu_stall, atomic_unit_stall, icache_stall, pmu_haz, rob_stall_id,
                pc_sel_mem, trap, trap_ret_mem, fenceiM, sfencevmaM | satp_wr_mem,
                ic_perf, dc_perf, uncached_stall, sel_hptw, DTLBMissM, ITLBMissF, div_busy,
                current_pc_if[31:0],
                if_id_reg_clr | if_id_reg_clr_ff | if2_id_flush_active, id_exe_reg_clr,
                (exe_mem_reg_clr & mem_wb_reg_en) | trap | (trap_ret_mem & mem_wb_reg_en) | ((is_div_exe | is_mul_exe) & exe_mem_reg_en),
                mem_wb_reg_clr, is_mul_exe, is_div_exe, csr_inst_id & ~rob_empty, rob_read_stall,
                stfwd_auipc_hazard | stfwd_wsd_hazard | stfwd_ld_base_hazard, prv_fetch_busy,
                DTLBMissOrUpdateDAM, pmu_head_blocked, exception_mem, wfi_wait_stall,
                fencei_drain_stall, sfence_drain_stall, csr_file_inst.cnt_cy);
    end
`endif


`ifdef ROB_ASSERT
    // A1c.
    // First form compared the id actually sent against the LIVE `rob_id_mem`. That is wrong for
    // the fixed config: DFAULT_ATTRIB_FIX deliberately stamps the CAPTURED faulting id
    // (`dfault_tgt_id_w = arming_w ? rob_id_mem : dfault_rob_id_q`), and on any cycle after the
    // arming one the MEM stage has legitimately moved on, so captured != live and the assertion
    // fired on correct behaviour. Isolated: it fired on a1fix (no A2, no B-3), so B-3 was not the
    // cause -- the assertion was.
    // The real invariant is "the stamp lands on the instruction that faulted", which is expressed
    // differently per config:
    // with the fix -> the rob_head FALLBACK must never be taken for an actual exception
    // without the fix -> rob_head must coincide with the faulting memop's id
    // BOOM rob.scala:436 / hold this by construction.
    a_exc_no_head_fallback: assert property (
        @(posedge clk) disable iff (!reset_n)
        // not in a trap cycle: the MEM instruction is younger than the trapping head and is flushed,
        // and the ROB's whole-ROB trap_flush wins over any stamp in that cycle (rob.sv state machine);
        // reached with the decoupled fetch (a deferred fault coinciding with a trap), ACT
        // sv39_exceptions_*_Umode, behaviour identical to the original RTL (DEFECT_LOG F17)
        (exception_mem && dfault_fire && !trap) |-> dfault_use_tgt_w
    );
`endif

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
`ifdef RVFI_RETIRE_FIX
        // RVFI_RETIRE_FIX: rvfi_valid must mark an instruction RETIRING, which is what
        // every ISS-comparison methodology consumes.
        // The original form was `commit_reg & ~commit_trap_mret & ~commit_trap_sret`, i.e. "an
        // instruction wrote a register", which omits:
        // - stores and branches (no rd)
        // - mret/sret (explicitly excluded)
        // - EVERY excepting instruction, because commit_reg = reg_write & ~exception
        // The last one is why the retire stream could never have caught the ROB defect:
        // an instruction whose write was destroyed simply vanished from the trace.
        // rob_head_commit (rob.sv, INT_BOUNDARY_GATE) is "ROB head valid AND retiring this cycle"
        // and is asserted for an excepting head too, so it covers all of the above.
        assign rvfi_valid     = rob_head_commit;
`else
        assign rvfi_valid     = commit_reg & ~commit_trap_mret & ~commit_trap_sret;
`endif
`endif

    // ============================================
    // Outputs to Top Level (I-Cache Control)
    // ============================================
    assign SATP_REGW_o         = SATP_REGW;
    assign current_priv_mode_o = current_priv_mode;
    assign ITLBMissF_o         = ITLBMissF;
    assign hptw_stall_o        = hptw_stall;



















`ifdef AXKU5_ILA
    // ------------------------------------------------------------------------
    // AXKU5 freeze-capture taps (debug build only; absent unless AXKU5_ILA).
    // Read by insert_ila_axku5core.tcl. ila_store qualifies ILA storage to
    // handshake EVENTS, so a frozen pipeline stops filling the buffer;
    // ila_freeze (no D$ handshake for 2^23 core_clk cycles = 0.83 s) triggers it.
    // ------------------------------------------------------------------------
    (* mark_debug = "true" *) logic [31:0] ila_cyc;
    (* mark_debug = "true" *) wire         ila_store;
    (* mark_debug = "true" *) logic        ila_freeze;
    (* mark_debug = "true" *) wire  [1:0]  ila_state_q        = state_q;
    (* mark_debug = "true" *) wire  [5:0]  ila_last_serviced  = last_serviced_pc;
    (* mark_debug = "true" *) wire  [5:0]  ila_rob_id_mem     = rob_id_mem;
    (* mark_debug = "true" *) wire         ila_dc_accept      = dcache_cpu_accept_o;
    (* mark_debug = "true" *) wire         ila_dc_ack         = dcache_ack_o;
    (* mark_debug = "true" *) wire         ila_dummy_ack      = dummy_ack;
    (* mark_debug = "true" *) wire         ila_uc_ack_q       = uc_ack_q;
    (* mark_debug = "true" *) wire         ila_sel_hptw       = sel_hptw;
    (* mark_debug = "true" *) wire         ila_req_active     = hptw_req_active;
    (* mark_debug = "true" *) wire         ila_rd_gated       = dcache_rd_gated;
    (* mark_debug = "true" *) wire  [7:0]  ila_wr_gated       = dcache_wr_gated;
    (* mark_debug = "true" *) wire         ila_dprecheck_hold = dprecheck_hold;
    (* mark_debug = "true" *) wire         ila_hptw_pl_stall  = hptw_pipeline_stall;
    (* mark_debug = "true" *) wire         ila_hptw_stall     = hptw_stall;
    (* mark_debug = "true" *) wire         ila_uncached_stall = uncached_stall;
    (* mark_debug = "true" *) wire         ila_sfence_drain   = sfence_drain_stall;
    (* mark_debug = "true" *) wire         ila_fencei_drain   = fencei_drain_stall;
    (* mark_debug = "true" *) wire         ila_wfi_stall      = wfi_wait_stall;
    (* mark_debug = "true" *) wire         ila_atomic_stall   = atomic_unit_stall;
    (* mark_debug = "true" *) wire         ila_lsu_stall      = lsu_stall;
    (* mark_debug = "true" *) wire         ila_lsu_busy       = lsu_txn_busy;
    (* mark_debug = "true" *) wire         ila_dtlb_miss      = DTLBMissM;
    (* mark_debug = "true" *) wire         ila_dmmu_serve     = dmmu_serve_mem;
    (* mark_debug = "true" *) wire         ila_trap           = trap;
    (* mark_debug = "true" *) wire         ila_flush_stale    = flush_stale_mem;
    (* mark_debug = "true" *) wire         ila_inst_valid_mem = inst_valid_mem;
    // dcache_cpu_accept_o is a LEVEL (adapter idle), so only an accept WITH a request is an event.
    // (The first version used the bare level: ila_freeze could never fire.)
    wire ila_event = (dcache_cpu_accept_o & hptw_req_active) | dcache_ack_o | dummy_ack | uc_ack_q
                   | trap | flush_rst;
    logic [1:0]  ila_state_prev;
    logic        ila_busy_prev, ila_lsu_stall_prev;
    logic [23:0] ila_idle;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            ila_cyc <= '0; ila_idle <= '0;
            ila_state_prev <= '0; ila_busy_prev <= 1'b0; ila_lsu_stall_prev <= 1'b0;
        end else begin
            ila_cyc            <= ila_cyc + 32'd1;
            ila_state_prev     <= state_q;
            ila_busy_prev      <= lsu_txn_busy;
            ila_lsu_stall_prev <= lsu_stall;
            if (ila_event)            ila_idle <= '0;
            else if (!ila_idle[23])   ila_idle <= ila_idle + 24'd1;
        end
    end
    // Combinational: the qualified sample IS the event cycle (all probes share the ILA's
    // input pipeline, so they stay aligned).
    assign ila_store  = ila_event | (state_q != ila_state_prev) | (lsu_txn_busy != ila_busy_prev)
                      | (lsu_stall != ila_lsu_stall_prev);
    assign ila_freeze = ila_idle[23];
`endif


`ifndef SYNTHESIS
`ifdef PRECHK_HOLD_Q
    // PRECHK_HOLD_Q equivalence: the new hold may differ from the DFAULT_Q form only while the
    // walker owns the pipeline (hptw_stall=1 in the same atomic_unit_stall OR).
    a_prechk_hold_equiv: assert property (
        @(posedge clk) disable iff (!reset_n)
        (dprecheck_hold != (memop_in_mem & ~precheck_done_q & ~precheck_resolved & ~precheck_fault_q))
        |-> hptw_stall
    );
`endif
`ifdef DPORT_STALL_NOACK
`ifdef LSULQ
    // DPORT_STALL_NOACK: the dropped ack release must be covered by lsu_stall / the pre-check hold
    a_dport_noack: assert property (@(posedge clk) disable iff (!reset_n)
        ((state_q == WAIT_ACK) & ~lsulq_bg_req) |-> (lsu_stall | dprecheck_hold));
`endif
`endif
`ifdef ITLB_Q
    // ITLB_Q: an I-walk the walker accepts had its miss pending the cycle before, and the cycle an
    // I-walk starts the pipeline is stalled (the flop-only HPTWStallNoD term covers the live start).
    a_itlbq_start: assert property (@(posedge clk) disable iff (!reset_n)
        hptw_iwalk_accept |-> $past(ITLBMissOrUpdateAF));
    a_itlbq_cover: assert property (@(posedge clk) disable iff (!reset_n)
        (~sel_hptw & hptw_imiss_in) |-> hptw_stall_pipe);
`endif
`ifdef DSTALL_NO_DTLB
    // DSTALL_NO_DTLB equivalence: every dropped stall term must be covered by lsu_stall or the
    // pre-check hold in the same cycle.
`ifdef LSULQ
    // With LSULQ (merged 2026-10-12) the reference -- the LSULQ atomic_unit_stall without the
    // cut -- already masks hptw_pipeline_stall with ~lsulq_bg_req: a queued (background) request
    // never stalled the pipeline, so only MEM-owned requests must be covered. The dropped D-TLB
    // term (clause 1) is checked on its own.
    a_dstall_nodtlb_dtlb: assert property (
        @(posedge clk) disable iff (!reset_n)
        (hptw_stall & ~hptw_stall_pipe) |-> (lsu_stall | dprecheck_hold)
    );
    a_dstall_nodtlb_covered: assert property (
        @(posedge clk) disable iff (!reset_n)
        ((state_q == IDLE) & hptw_req_active & ~lsulq_bg_req) |-> (lsu_stall | dprecheck_hold)
    );
`else
    a_dstall_nodtlb_covered: assert property (
        @(posedge clk) disable iff (!reset_n)
        ((hptw_stall & ~hptw_stall_pipe) | ((state_q == IDLE) & hptw_req_active))
        |-> (lsu_stall | dprecheck_hold)
    );
`endif
`endif
`endif


`ifndef SYNTHESIS
`ifdef LSUDQ_WDATA_Q
    wire [63:0] wdata_src_old = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff : mem_wdata_frw_mem_tmp;
    a_wdata_q_equiv: assert property (@(posedge clk) disable iff (!reset_n)
        lsu_inst.wdata_sample_st |-> (mem_wdata_src == wdata_src_old));
`endif
`ifdef WDATA_SRC_LIVE
    a_wdata_src_live: assert property (@(posedge clk) disable iff (!reset_n)
        (lsu_txn_busy | lsu_inst.amo_start) |-> !mem_wb_reg_en);
`endif
`endif

endmodule
