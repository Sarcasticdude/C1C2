import riscv_types::*;

module data_path import cvw::*; #(
    parameter cvw_t P,
    parameter DMEM_DEPTH = 1024, 
    parameter IMEM_DEPTH = 1024,
    parameter ROB_DEPTH = 16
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
        logic exception_mem;

        assign pc_plus_4_if1 = hold_pc           ? (corrected_pc_if1) : (corrected_pc_if1 + 4);
        assign pc_minus_2_if1 = current_pc_if1 - 2;
        assign trap_base_pc = { tvec[63:2], 2'b00 };
         // Asynchronous interrupts set pc to BASE+4×cause (ref: c3.1 pg40)
        assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && ~commit_exception) ? (trap_base_pc + (trap_cause << 2)) : {1'b0,trap_base_pc};
        assign trap_pc      = trap_pc_tmp[63:0];
    
        // assign no_jump = ~(trap | (trap_ret & dont_trap) | commit_pc_select);
        assign no_jump = ~(trap | trap_ret_mem | pc_sel_mem | sfencevmaM | fenceiM); // redirect PC at MEM stage for trap returns, branches, traps, SFENCE.VMA, and FENCE.I

        assign trap_ret_mem = trap_mret_mem | trap_sret_mem;

        always_comb begin
            if      (dbg_ret)          next_pc_if1 = dpc;
            else if (trap)             next_pc_if1 = trap_pc;
            else if (trap_ret_mem)     next_pc_if1 = trap_return_pc; // redirect at MEM stage, not commit
            else if (sfencevmaM)       next_pc_if1 = pc_plus_4_mem;  // SFENCE.VMA: re-fetch after fence
            else if (fenceiM)          next_pc_if1 = pc_plus_4_mem;  // FENCE.I: re-fetch to see stores to insn mem
            else if (pc_sel_mem)       next_pc_if1 = pc_jump_mem;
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
            .wen(pc_reg_en | ~no_jump),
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
        assign TLBFlush = sfencevmaM & ~Exec_to_mem_prev;   //TLBFlush pulse


        mmu #(.P(P), .TLB_ENTRIES(P.ITLB_ENTRIES), .IMMU(1))
    //These are defined inside CSR
        immu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
            .PrivilegeModeW(current_priv_mode), .DisableTranslation(1'b0),
            .VAdr({2'b00, corrected_pc_if1}),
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
    
        assign rob_stall_id = rob_stall | (csr_inst_id & ~rob_empty) | rob_read_stall;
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

    // Unconditional load: captures every cycle's mem_addr_mem_virt. Forms a
    // strict pipeline boundary that Vivado retiming cannot bypass (with the
    // conditional CE gate the LUT-based D-input mux let retiming move LSU
    // forwarding combinational logic through this register, exposing the
    // ld_q.addr -> forwarding -> HPTW state path as the post-D-1 critical
    // path at -10.9 ns).
    //
    // Correctness: at cycle T+1, hptw_vaddr_stable Q = mem_addr_mem_virt at
    // cycle T. HPTW transitions to InitialWalkerState at T+1 on combinational
    // DTLBMissOrUpdateDAM=1 from cycle T. HPTW reads hptw_vaddr_stable Q at
    // T+1 = VA_T (the access that missed). During walks, sel_hptw=1 means
    // mem_hold_i blocks LSU, so mem_addr_mem_virt stays stable at VA_T.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            hptw_vaddr_stable <= '0;
        else
            hptw_vaddr_stable <= mem_addr_mem_virt;
    end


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

    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM({core_mem_read_q, core_mem_write_q}), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(ITLBMissOrUpdateAF), .ITLBWriteF(ITLBWriteF),
      .DTLBMissOrUpdateDAM(DTLBMissOrUpdateDAM), .DTLBWriteM(DTLBWriteM),
      .FlushW(mem_wb_reg_clr), .DCacheBusStallM(hptw_bus_stall_input), .SATP_REGW(SATP_REGW), .PCSpillF({2'b00, corrected_pc_if1}),
      .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_ADUE(ENVCFG_ADUE), .PrivilegeModeW(current_priv_mode),
      .ReadDataM(mem_rdata_mem_cache), // ReadDataM is LLEN, but HPTW only needs XLEN
      .WriteDataM(atomic_unit_wdata_intermediate), .Funct3M(mem_op_mem), .LSUFunct3M(), .Funct7M(fun7_mem), .LSUFunct7M(),
      .IEUAdrExtM({2'b00, (sel_hptw ? hptw_vaddr_stable : mem_addr_mem_virt_q)}), .PTE(PTE), .IHWriteDataM(mem_wdata_mem), .PageType(PageType), .PreLSURWM(hptw_muxed_rw_raw), .LSUAtomicM(LSUAtomicM),
      .IHAdrM(hptw_muxed_addr_raw), .CMOpM('b0), .LSUCMOpM(), .HPTWStall(hptw_stall), .SelHPTW(sel_hptw),
      .HPTWFlushW(hptw_flush), .LSULoadAccessFaultM(LSULoadAccessFaultM), .LSUStoreAmoAccessFaultM(LSUStoreAmoAccessFaultM),
      .LoadAccessFaultM(), .StoreAmoAccessFaultM(), .HPTWInstrAccessFaultF(hptw_instr_access_fault),
      .LoadPageFaultM(), .StoreAmoPageFaultM(), .LSULoadPageFaultM(LSULoadPageFaultM), .LSUStoreAmoPageFaultM(LSUStoreAmoPageFaultM), .HPTWInstrPageFaultF(hptw_instr_page_fault)
    );

    // External bypass mux: keep DMMU + downstream consumers at zero-cycle
    // latency when HPTW is idle. HPTW's internal rwmux/lsupadrmux passthrough
    // now lags by 1 cycle (registered MemRWM/IEUAdrExtM inputs) — bypass it.
    wire [1:0]  hptw_muxed_rw   = sel_hptw ? hptw_muxed_rw_raw   : {core_mem_read, core_mem_write};
    wire [65:0] hptw_muxed_addr = sel_hptw ? hptw_muxed_addr_raw : {2'b00, mem_addr_mem_virt};

    assign mem_to_reg_mem = hptw_muxed_rw[1];
    assign mem_write_mem = hptw_muxed_rw[0];
    // assign mem_rdata_mem_cache = mem_rdata_mem;
    // assign atomic_unit_wdata_intermediate = mem_wdata_mem_o;
    logic DTLBMissM;

    //////////////////////////////////////////////////////////////////
    //                          DMMU                                //
    //////////////////////////////////////////////////////////////////
    bit is_dcacheable;
    // DMMU-output register cut (re-applied for combined-cuts run):
    // captures dmmu's PhysicalAddress + Cacheable + TLBMiss into a
    // 1-cycle register at the dmmu/data_path boundary. Splits the
    // LSU forwarding -> HPTW state -> DMMU TLB -> HPTW state cone
    // -> pipeline reg -> ROB CE chain at the dmmu output.
    logic [63:0] mem_addr_mem_raw;
    bit          is_dcacheable_raw;
    bit          DTLBMissM_raw;

    mmu #(.P(P), .TLB_ENTRIES(P.DTLB_ENTRIES), .IMMU(0))
    dmmu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
      .PrivilegeModeW(current_priv_mode), .DisableTranslation(sel_hptw),
      .VAdr(hptw_muxed_addr),
      .Size(fun3_mem[1 : 0]),
      .PTE(PTE),
      .PageTypeWriteVal(PageType),
      .TLBWrite(DTLBWriteM),
      .TLBFlush(sfencevmaM),
      .PhysicalAddress(mem_addr_mem_raw),
      .TLBMiss(DTLBMissM_raw),
      .Cacheable(is_dcacheable_raw), .Idempotent(), .SelTIM(),
      .InstrAccessFaultF(), .LoadAccessFaultM(LSULoadAccessFaultM), .StoreAmoAccessFaultM(LSUStoreAmoAccessFaultM),
      .InstrPageFaultF(), .LoadPageFaultM(LSULoadPageFaultM), .StoreAmoPageFaultM(LSUStoreAmoPageFaultM),
      .LoadMisalignedFaultM(), .StoreAmoMisalignedFaultM(),
      .UpdateDA(DataUpdateDAM), .CMOpM('b0),
      .AtomicAccessM(|LSUAtomicM), .ExecuteAccessF(1'b0), .WriteAccessM(hptw_muxed_rw[0]), .ReadAccessM(hptw_muxed_rw[1]),
      .PMPCFG_ARRAY_REGW, .PMPADDR_ARRAY_REGW
      );

    // Pipeline register at DMMU output boundary
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            mem_addr_mem  <= '0;
            is_dcacheable <= 1'b0;
            DTLBMissM     <= 1'b0;
        end else begin
            mem_addr_mem  <= mem_addr_mem_raw;
            is_dcacheable <= is_dcacheable_raw;
            DTLBMissM     <= DTLBMissM_raw;
        end
    end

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
    assign mem_wdata_frw_mem = mem_wb_reg_en_rise ? mem_wdata_frw_mem_tmp_ff : mem_wdata_frw_mem_tmp;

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
    logic        uc_ack_q;
    logic        uncached_stall;

    lsu lsu_inst (
        .clk(clk),
        .reset_n(reset_n),

        .mem_addr_mem_i(mem_addr), 
        .mem_wdata_mem_i(mem_wdata_frw_mem),
        .mem_fun3_mem_i(fun3_mem),
        .mem_rd_mem_i(rd_mem),
        .mem_read_i(mem_to_reg_req_mem   & ~load_addr_malign_mem & ~store_amo_addr_malign_mem & ~load_access_fault_mem & ~flush_stale_mem),
        .mem_write_i(mem_write_req_mem & ~store_amo_addr_malign_mem & ~store_amo_access_fault_mem & ~flush_stale_mem),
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
    assign load_access_fault_mem      = pma_load_fault_mem;
    assign store_amo_access_fault_mem = pma_store_amo_fault_mem;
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
        .dbg_mode_i(1'b0),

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
    logic uncached_rd_req;
    logic uncached_wr_req;
    logic uc_done_q;  // Stays set after transaction completes until instruction drains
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

    uc_state_t uc_state_q, uc_state_d;
    logic [63:0] uc_rdata_q;
    // uc_ack_q declared earlier (forward declaration before LSU instance)
    logic        uc_error_q;

    // Registered request info (latched when starting transaction)
    logic [31:0] uc_addr_q;
    logic [63:0] uc_wdata_q;
    logic [7:0]  uc_wstrb_q;
    logic        uc_is_write_q;

    // Uncached AXI output registers
    logic        uc_awvalid_q, uc_wvalid_q, uc_arvalid_q;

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
                        uc_addr_q    <= mem_addr_mem[31:0];
                        uc_is_write_q <= 1'b0;
                        uc_arvalid_q <= 1'b1;
                        uc_state_q   <= UC_AR_WAIT;
                    end else if (~uc_ack_q & uncached_wr_req) begin
                        uc_addr_q    <= mem_addr_mem[31:0];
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
    assign uncached_axi_rready_o  = 1'b1;           // Always ready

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
    logic hptw_bus_stall_input;
    
    assign hptw_bus_stall_input = ~dcache_ack_o | core_req_pending;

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
    assign atomic_unit_stall = hptw_stall | hptw_pipeline_stall | uncached_stall;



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
    assign inst_addr_malign_mem  = pc_sel_mem & pc_jump_mem[0];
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
        .load_page_fault         (1'b0), //(LSULoadPageFaultM),
        .store_amo_page_fault    (1'b0) //(LSUStoreAmoPageFaultM)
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
        else if (trap)           // exception committed, pipeline about to flush
            exception_inflight <= 1'b0;
        else if (exception_mem)  // exception detected in MEM stage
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

endmodule