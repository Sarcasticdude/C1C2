import riscv_types::*;

module data_path import cvw::*; #(
    parameter cvw_t P,
    parameter DMEM_DEPTH = 1024, 
    parameter IMEM_DEPTH = 1024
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
    output wire reg_write_mem,
    output wire reg_write_wb,

    input  wire forward_rd1_id,
    input  wire forward_rd2_id,
    input  wire [1:0] forward_rd1_exe,
    input  wire [1:0] forward_rd2_exe,
    input  wire forward_rd2_mem,


    // hazard handler data required from the data path
    output  wire mem_to_reg_exe,
    output  wire [4:0] rd_exe,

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
    output logic [63:0] mem_addr_mem, 
    output logic [63:0] mem_wdata_mem, 
    output logic [2:0] mem_op_mem,
    input logic [63:0] mem_rdata_mem,
    output logic mem_write_mem,
    output logic mem_to_reg_mem,
    input logic mem_ack_mem,
    input logic mem_err_mem,

    // to pipeline controller from memory bus
    output logic atomic_unit_stall,
    output logic is_atomic_mem,
    output logic is_mul_exe,
    output logic div_busy,

    // inst mem access (pc was changed to 64 bits!)
    output logic [63:0] current_pc_if,
    input logic [31:0] inst_if,

    // timer interrupt from the clint
    input logic timer_irq,
    input logic irq_mode_vec,
    input wire msip_out,

    output logic trap,
    output logic trap_ret,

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
    input  logic         dcache_axi_rlast_i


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
    logic [63:0] non_mul_result_wb;                                     // also should be 64 bits!
    logic [63:0] tvec, trap_base_pc, trap_pc,  trap_return_pc, misa_csr_reg;
    logic [63:0] trap_pc_tmp;
    logic [5:0]  trap_cause;
    logic        trap_ret_id, trap_ret_exe, trap_ret_mem;
    logic        trap_mret_id, trap_mret_exe, trap_mret_mem;
    logic        trap_sret_id, trap_sret_exe, trap_sret_mem;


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
    logic [63:0] crypto_result_exe;                     
    logic [63:0] alu_result_exe, alu_result_mem;
    logic [63:0] result_mem;
    logic [63:0] rdata2_frw_mem;
    logic [63:0] current_pc_if1;
    logic [63:0] current_pc_if2, pc_plus_2_if2, pc_plus_4_if2;
    logic [31:0] inst_if2;
    logic [11:0] csr_addr_id, csr_addr_exe, csr_addr_mem;                       // addr to reg file?
    logic [31:0] inst_if2_uncomp;

    logic        is_mul_id, is_mul_mem, is_mul_wb;
    logic        is_div_id, is_div_exe, div_ready;
    logic [63:0] mul_result_mem, mul_result_wb;                                 // now 64 bits wide
    logic [63:0] div_result;                                                    // now 64 bits wide
    logic [4:0]  div_rd;
    logic [63:0] div_pc;                                                        // now 64 bits wide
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


    logic inst_valid_if2, inst_valid_id, inst_valid_exe, inst_valid_mem;

    logic is_montgomery_mem, is_montgomery_wb;

    logic [1:0] current_priv_mode;
    
    //Virtual Memory
    bit [63 : 0] PTE;
    bit [1 : 0] PageType;
    bit [ 1 : 0] PreLSURWM, LSUAtomicM;
    bit DTLBWriteM, ITLBWriteF;

    bit DTLBMissOrUpdateDAM;
    bit [63 : 0] mem_addr_mem_virt;
    bit LSULoadAccessFaultM, LSUStoreAmoAccessFaultM;
    bit LSULoadPageFaultM, LSUStoreAmoPageFaultM;
    bit [63:0] atomic_unit_wdata_intermediate; // Intermediate signal
    bit [6 : 0] fun7_mem;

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
    logic exception_mem; // from mem stage

    assign pc_plus_4_if1 = hold_pc           ? (corrected_pc_if1) : (corrected_pc_if1 + 4);
    assign pc_minus_2_if1 = current_pc_if1 - 2;
    assign trap_base_pc = { tvec[63:2], 2'b00 };
    // Asynchronous interrupts set pc to BASE+4×cause (ref: c3.1 pg40)
    assign trap_pc_tmp  = (tvec[1:0] == 2'b01 && ~exception_mem) ? (trap_base_pc + (trap_cause << 2)) : {1'b0,trap_base_pc};
    assign trap_pc      = trap_pc_tmp[63:0];

    assign trap_ret = trap_mret_mem | trap_sret_mem;

    assign no_jump = ~(trap | (trap_ret & dont_trap) | pc_sel_mem); 

    always_comb begin 
        if      (dbg_ret)    next_pc_if1 = dpc;
        else if (trap)       next_pc_if1 = trap_pc;
        else if (trap_ret)   next_pc_if1 = trap_return_pc;
        else if (pc_sel_mem) next_pc_if1 = pc_jump_mem;
        else                 next_pc_if1 = pc_plus_4_if1;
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


    //Amendments for MMU
    //Support variables of IMMU
    bit [3 : 0] satp_mode;
    bit         ITLBMissOrUpdateAF;

    // assign satp_mode = SATP_REGW[63 : 60];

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
    var bit [7 : 0] PMPCFG_ARRAY_REGW [63 : 0];
    var bit [53 : 0] PMPADDR_ARRAY_REGW [63:0];
    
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

    bit sfencevmaM;
    assign TLBFlush = sfencevmaM & ~Exec_to_mem_prev;   //TLBFlush pulse


    mmu #(.P(P), .TLB_ENTRIES(P.ITLB_ENTRIES), .IMMU(1))
   //These are defined inside CSR
    immu(.clk, .reset(~reset_n), .SATP_REGW(SATP_REGW), .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM0), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_PBMTE(ENVCFG_PBMTE), .ENVCFG_ADUE(ENVCFG_ADUE),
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
    
    bit if_id_reg_en_ff;
    bit if_id_reg_clr_ff;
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

    n_bit_reg_wclr #(
        .n($bits(if1_if2_reg_t)) // Automatically sets width
    ) if1_if2_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(if_id_reg_clr),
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
        .clear(if_id_reg_clr)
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

    n_bit_reg_wclr #(
        .n($bits(if2_id_reg_t)) // Automatically sets width
    ) if_id_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(if_id_reg_clr | if_id_reg_clr_ff),
        .wen(if_id_reg_en),
        .data_i(if2_id_bus_i),
        .data_o(if2_id_bus_o)
    );

    bit instr_pf_id;
    bit instr_af_id;
    assign instr_af_id               = if2_id_bus_o.final_instr_af;
    assign instr_page_fault_id       = if2_id_bus_o.final_instr_pf;
    assign current_pc_id             = if2_id_bus_o.current_pc;
    assign pc_plus_4_id              = if2_id_bus_o.pc_plus_4;
    assign inst_id                   = if2_id_bus_o.inst;
    assign inst_valid_id             = if2_id_bus_o.inst_valid;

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


    assign csr_inst_id    = sys_inst_id & ~(fun3_id == 0);
    // csr_en is only high for write op on csr
    assign csr_en_id      = csr_inst_id & ~((fun3_id[1] & rs1_id  == 0) | (fun3_id[2] & fun3_id[1] & imm_id==0));
    assign ecall_inst_id  = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h000);
    assign ebreak_inst_id = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h001);
    assign sret_inst_id   = sys_inst_id & (fun3_id == 0) & (fun12_id == 12'h102);
    assign mret_inst_id   = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h302);
    assign wfi_inst_id    = sys_inst_id &  (fun3_id == 0) &  (fun12_id == 12'h105);
    assign is_mul_id      = r_type_id   & fun7_id[0] & ~|fun7_id[6:1]    & ~fun3_id[2];
    assign is_div_id      = r_type_id   & fun7_id[0] & ~|fun7_id[6:1]    &  fun3_id[2];

    assign reg_write_id_  = sys_inst_id ? csr_inst_id : reg_write_id; 

    logic [63:0] reg_rdata1, reg_rdata2;            // changed to 64 bits!
    assign dbg_gpr_rdata = reg_rdata1;

    logic dbg_gpr_write;
    assign dbg_gpr_write = dbg_ar_en & dbg_ar_wr & 
                           (dbg_ar_ad>= 32'h1000 && dbg_ar_ad <= 32'h101f);

    // register file (decode stage)
    reg_file reg_file_inst (
        .clk         (clk        ),
        .reset_n     (reset_n    ),
        .reg_write   (core_halted? dbg_gpr_write  : reg_write_wb),
        .raddr1      (core_halted? dbg_ar_ad[4:0] : rs1_id),
        .raddr2      (rs2_id),
        .waddr       (core_halted? dbg_ar_ad[4:0] : rd_wb),
        .wdata       (core_halted? dbg_ar_do      : reg_wdata_wb),
        .rdata1      (reg_rdata1),
        .rdata2      (reg_rdata2)
    );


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

   // forwarding mux for rd1 (decode stage)
    mux2x1 #(64) reg_file_rd1_mux (
        .sel(forward_rd1_id),
        .in0(reg_rdata1),
        .in1(reg_wdata_wb),
        .out_(reg_rdata1_id)
    );

    // forwarding mux for rd2 (decode stage)
    mux2x1 #(64) reg_file_rd2_mux (
        .sel(forward_rd2_id),
        .in0(reg_rdata2),
        .in1(reg_wdata_wb),
        .out_(reg_rdata2_id)
    );  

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
        opcode_id,
        reg_rdata1_id,
        reg_rdata2_id,
        imm_id,
        csr_addr_id,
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
        mret_inst_id,
        sret_inst_id,
        is_atomic_id,
        is_mul_id, 
        is_div_id,
        ecall_inst_id,
        illegal_inst_id,
        inst_valid_id,
        ebreak_inst_id,
        is_montgomery_id,
        is_word_id,
        inst_id,
        instr_pf_id,
        instr_af_id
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
    assign inst_exe          = id_exe_bus_o.inst;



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


    // Forwarding mux for rd1 (now 64 bits wide!)
    mux3x1 #(64) forwarding_mux_a (
        .sel(forward_rd1_exe),
        .in0(reg_rdata1_exe),
        .in1(result_mem),
        .in2(reg_wdata_wb),
        .out_(rdata1_frw_exe)
    );

    // Forwarding mux for rd2 (now 64 bits wide!)
    mux3x1 #(64) forwarding_mux_b (
        .sel(forward_rd2_exe),
        .in0(reg_rdata2_exe),
        .in1(result_mem),
        .in2(reg_wdata_wb),
        .out_(rdata2_frw_exe)
    );      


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

    logic [63:0] result_exe;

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
    mul_unit #(64) mul_inst (
        .clk(clk),
        .reset_n(reset_n),
        .stall_i(~exe_mem_reg_en),
        .funct3_i(fun3_exe),
        .rs1_i(rdata1_frw_exe),
        .rs2_i(rdata2_frw_exe),
        .is_word_i(is_word_exe),
        .result_o(mul_result_mem)
    );   

    // ============================================
    //   Multicycle Division (out_ of the Pipeline)
    // ============================================
    logic flush_div;

    assign flush_div = trap | core_halted;
    div_unit #(64) div_unit (
        .clk(clk),
        .reset_n(reset_n),
        .flush_i(flush_div),
        .start_i(is_div_exe & ~exe_mem_reg_clr & exe_mem_reg_en),
        .is_word_i(is_word_exe),
        .funct3_i(fun3_exe),
        .rs1_i(rdata1_frw_exe),
        .rs2_i(rdata2_frw_exe),
        .rd_i(rd_exe),
        .pc_i(current_pc_exe),
        .ready_o(div_ready),
        .busy_o(div_busy),
        .rd_o(div_rd),
        .result_o(div_result),
        .pc_o(div_pc)
    );   


    //////////////////////////////////////////////////////////////////
    //                          HPTW                                //
    //////////////////////////////////////////////////////////////////
    

    bit hptw_stall;       // Stalls pipeline during page walk
    bit sel_hptw;         // High when HPTW controls the bus (Hazard prevention)
    bit hptw_flush;       // internal flush signal (optional depending on LSU)
    bit [65:0] hptw_muxed_addr;   // IHAdrM (P.XLEN+2 width)
    bit core_mem_read;
    bit core_mem_write;
    bit [1 : 0] hptw_muxed_rw;
    bit dcache_ack_o;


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

    wire [63 : 0] mem_rdata_mem_cache;  //Cause it cause an error in cache that's why the name of inport port is changed

    
    hptw #(P) hptw(.clk, .reset(~reset_n), .MemRWM({core_mem_read, core_mem_write}), .AtomicM(AtomicM), .ITLBMissOrUpdateAF(ITLBMissOrUpdateAF), .ITLBWriteF(ITLBWriteF),
      .DTLBMissOrUpdateDAM(DTLBMissOrUpdateDAM), .DTLBWriteM(DTLBWriteM),
      .FlushW(mem_wb_reg_clr), .DCacheBusStallM(hptw_bus_stall_input), .SATP_REGW(SATP_REGW), .PCSpillF({2'b00, corrected_pc_if1}),
      .STATUS_MXR(STATUS_MXR), .STATUS_SUM(STATUS_SUM), .STATUS_MPRV(STATUS_MPRV), .STATUS_MPP(STATUS_MPP), .ENVCFG_ADUE(ENVCFG_ADUE), .PrivilegeModeW(current_priv_mode),
      .ReadDataM(mem_rdata_mem_cache), // ReadDataM is LLEN, but HPTW only needs XLEN
      .WriteDataM(atomic_unit_wdata_intermediate), .Funct3M(fun3_mem), .LSUFunct3M(), .Funct7M(fun7_mem), .LSUFunct7M(),
      .IEUAdrExtM({2'b00, mem_addr_mem_virt}), .PTE(PTE), .IHWriteDataM(mem_wdata_mem), .PageType(PageType), .PreLSURWM(hptw_muxed_rw), .LSUAtomicM(LSUAtomicM),
      .IHAdrM(hptw_muxed_addr), .CMOpM('b0), .LSUCMOpM(), .HPTWStall(hptw_stall), .SelHPTW(sel_hptw),
      .HPTWFlushW(hptw_flush), .LSULoadAccessFaultM(LSULoadAccessFaultM), .LSUStoreAmoAccessFaultM(LSUStoreAmoAccessFaultM),
      .LoadAccessFaultM(), .StoreAmoAccessFaultM(), .HPTWInstrAccessFaultF(hptw_instr_access_fault),
      .LoadPageFaultM(), .StoreAmoPageFaultM(), .LSULoadPageFaultM(LSULoadPageFaultM), .LSUStoreAmoPageFaultM(LSUStoreAmoPageFaultM), .HPTWInstrPageFaultF(hptw_instr_page_fault)
    );

    assign mem_to_reg_mem = hptw_muxed_rw[1];
    assign mem_write_mem = hptw_muxed_rw[0];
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
      .TLBFlush(sfencevmaM),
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
    rdata2_frw_exe,
    imm_exe,
    result_exe,
    rdata1_frw_exe, // send the forwarded rs1 data
    csr_addr_exe,
    current_pc_exe,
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
    is_mul_exe,
    ecall_exe,
    illegal_inst_exe,
    inst_valid_exe,
    ebreak_inst_exe,
    is_montgomery_exe,
    inst_exe,
    fun7_exe,
    instr_pf_exe,
    instr_af_exe
    `ifdef tracer 
        ,rs1_exe
    `endif
    };

    n_bit_reg_wclr #(
        .n($bits(exe_mem_reg_t))
    ) exe_mem_reg (
        .clk(clk),
        .reset_n(reset_n),
        .clear(exe_mem_reg_clr),
        .wen(exe_mem_reg_en),
        .data_i(exe_mem_bus_i),
        .data_o(exe_mem_bus_o)
    );

    logic instr_pf_mem;
    logic instr_af_mem;
    assign instr_pf_mem         = exe_mem_bus_o.final_instr_pf;
    assign instr_af_mem         = exe_mem_bus_o.final_instr_af;
    

    assign pc_plus_4_mem        = exe_mem_bus_o.pc_plus_4;  // 64
    assign pc_jump_mem          = exe_mem_bus_o.pc_jump;
    assign rs2_mem              = exe_mem_bus_o.rs2;
    assign fun3_mem             = exe_mem_bus_o.fun3;
    assign rdata2_frw_mem       = exe_mem_bus_o.rdata2_frw;
    assign imm_mem              = exe_mem_bus_o.imm;
    assign alu_result_mem       = exe_mem_bus_o.crypto_alu_result;
    assign reg_rdata1_mem       = exe_mem_bus_o.reg_rdata1;
    assign csr_addr_mem         = exe_mem_bus_o.csr_addr;
    assign current_pc_mem_      = exe_mem_bus_o.current_pc;
    assign fun7_mem             = exe_mem_bus_o.fun7;

    // control signals
    assign reg_write_mem_      = exe_mem_bus_o.reg_write;
    assign mem_write_req_mem   = exe_mem_bus_o.mem_write;
    assign mem_to_reg_req_mem  = exe_mem_bus_o.mem_to_reg;
    assign branch_mem          = exe_mem_bus_o.branch;
    assign jump_mem            = exe_mem_bus_o.jump;
    assign lui_mem             = exe_mem_bus_o.lui; 
    assign zero_mem            = exe_mem_bus_o.zero;
    assign csr_inst_mem        = exe_mem_bus_o.csr_inst;
    assign csr_en_mem          = exe_mem_bus_o.csr_en;
    assign trap_mret_mem       = exe_mem_bus_o.trap_mret;
    assign trap_sret_mem       = exe_mem_bus_o.trap_sret;    
    assign is_atomic_mem       = exe_mem_bus_o.is_atomic;
    assign is_mul_mem          = exe_mem_bus_o.is_mul;
    assign ecall_mem           = exe_mem_bus_o.ecall;
    assign illegal_inst_mem    = exe_mem_bus_o.illegal_inst | csr_illegal_access; // illegal inst exception incase for illegal csr access
    assign ebreak_inst_mem     = exe_mem_bus_o.ebreak_inst;
    assign is_montgomery_mem   = exe_mem_bus_o.is_montgomery;

    assign inst_mem            = exe_mem_bus_o.inst;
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
    
       
    assign mem_op_mem = fun3_mem;
    logic [63:0] mem_addr;              // now 64 bits wide!
    assign mem_addr = is_atomic_mem ? reg_rdata1_mem : alu_result_mem;
    
    // // ============================================
    // //                       PQC 
    // // ============================================
    // `ifdef pqc
    //     logic [31:0] pqc_result_mem;
    //     logic [31:0] pqc_result_wb;
    //     pqc_top pqc_top_inst (
    //         .operand1_i    (reg_rdata1_mem),          
    //         .operand2_i    (rdata2_frw_mem),         
    //         .inst_28_27_26 (csr_addr_mem[8:6]),          // bits [28:26] of your decoded instruction
    //         .result_o      (pqc_result_mem)          
    //     );
    // `endif


    // ============================================
    //              ATOMIC ACCESS LOGIC
    // ============================================

    assign fun5_mem = csr_addr_mem[11:7]; // csr addr is fun12

    atomic_access_controller aac_inst (
        .clk(clk),
        .rst(~reset_n | mem_wb_reg_clr),
        .is_atomic_mem(is_atomic_mem),
        .core_halted(core_halted),
        .amo_funct5_mem(fun5_mem),
        .amo_funct3_mem(fun3_mem),
        .rs2_val_mem(mem_wdata_frw_mem),
        .mem_read_req(mem_to_reg_req_mem),
        .mem_write_req(mem_write_req_mem),
        .mem_addr_req(mem_addr), 
        .mem_wdata_req(mem_wdata_frw_mem),
        .mem_op_mem(mem_op_mem),
        
        .mem_read(core_mem_read),
        .mem_write(core_mem_write),
        .mem_addr(mem_addr_mem_virt),
        .mem_wdata(atomic_unit_wdata_intermediate),
        .mem_rdata(mem_rdata_mem_cache),
        .mem_ack(mem_ack_mem & ~ sel_hptw),
        .mem_err(mem_err_mem),

        .stall_mem(aac_stall),
        .result_rd(atomic_unit_wdata_mem),
        .valid_rd(atomic_unit_valid_rd_mem),
        .load_addr_malign(load_addr_malign_mem),
        // .load_access_fault(load_access_fault_mem),
        .store_amo_addr_malign(store_amo_addr_malign_mem),
        .store_amo_access_fault(store_amo_access_fault_mem)
    );
    assign load_access_fault_mem = 0;
    
    //Instantiating the cache wrapper with AXI slave memory encapsulated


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
            if(mem_write_mem && ~DTLBMissM && ~sel_hptw)
                begin
                    case(fun3_mem)
                        3'b000: dcache_wstb = 8'h01 << hptw_muxed_addr[2 : 0];      //Store byte
                        3'b001: dcache_wstb = 8'h03 << hptw_muxed_addr[2 : 0];      //Store half word
                        3'b010: dcache_wstb = 8'h0F << hptw_muxed_addr[2 : 0];      //Store word
                        3'b011: dcache_wstb = 8'hFF;                                //Store double word
                        default: dcache_wstb = 8'h00;
                    endcase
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
            dcache_rd_gated = mem_to_reg_req_mem & ~DTLBMissM;
            dcache_wr_gated = DTLBMissM ? 8'h00 : dcache_wstb; 
        end
    end

    always_comb begin
        if(mem_write_mem)
            begin
                aligned_wdata = mem_wdata_mem << (hptw_muxed_addr[2:0] * 8);
            end
        else
            aligned_wdata = mem_wdata_mem;
    end


    logic [63:0] dcache_addr_muxed;

    // If HPTW is active, use the HPTW address (which is Physical).
    // If Core is active, use the DMMU Output (mem_addr_mem), which is Physical.
    // NOTE: hptw_muxed_addr is the VA when sel_hptw=0. We must NOT use it then.
    assign dcache_addr_muxed = sel_hptw ? hptw_muxed_addr[63:0] : mem_addr_mem;

    // --------------------------------------------------------
    // D-CACHE: Direct l2_cache instantiation with AXI exposed
    // --------------------------------------------------------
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
        .inport_data_rd_o(mem_rdata_mem_cache),
        .inport_accept_o(dcache_cpu_accept_o),
        .inport_ack_o(dcache_ack_o),
        .inport_error_o(),

        // AXI master out (cache → interconnect)
        .outport_awvalid_o(dcache_axi_awvalid_o),
        .outport_awaddr_o(dcache_axi_awaddr_o),
        .outport_awid_o(dcache_axi_awid_o),
        .outport_awlen_o(dcache_axi_awlen_o),
        .outport_awburst_o(dcache_axi_awburst_o),
        .outport_wvalid_o(dcache_axi_wvalid_o),
        .outport_wdata_o(dcache_axi_wdata_o),
        .outport_wstrb_o(dcache_axi_wstrb_o),
        .outport_wlast_o(dcache_axi_wlast_o),
        .outport_bready_o(dcache_axi_bready_o),
        .outport_arvalid_o(dcache_axi_arvalid_o),
        .outport_araddr_o(dcache_axi_araddr_o),
        .outport_arid_o(dcache_axi_arid_o),
        .outport_arlen_o(dcache_axi_arlen_o),
        .outport_arburst_o(dcache_axi_arburst_o),
        .outport_rready_o(dcache_axi_rready_o),

        // AXI master in (interconnect → cache)
        .outport_awready_i(dcache_axi_awready_i),
        .outport_wready_i(dcache_axi_wready_i),
        .outport_bvalid_i(dcache_axi_bvalid_i),
        .outport_bresp_i(dcache_axi_bresp_i),
        .outport_bid_i(dcache_axi_bid_i),
        .outport_arready_i(dcache_axi_arready_i),
        .outport_rvalid_i(dcache_axi_rvalid_i),
        .outport_rdata_i(dcache_axi_rdata_i),
        .outport_rresp_i(dcache_axi_rresp_i),
        .outport_rid_i(dcache_axi_rid_i),
        .outport_rlast_i(dcache_axi_rlast_i)
    );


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
    logic [63:0] last_serviced_pc;
    state_t state_q, state_d;
    logic hptw_req_active, hptw_pipeline_stall;

    // Detect if current instruction is a Read/Write
    assign hptw_req_active = (hptw_muxed_rw[0] | hptw_muxed_rw[1]);

    // --------------------------------------------------------
    // NEXT STATE LOGIC
    // --------------------------------------------------------
    always_comb begin
        state_d = state_q; 

        case (state_q)
            IDLE: begin
                if (hptw_req_active) begin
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
                if (dcache_ack_o) 
                    // Don't go to IDLE yet! Go to REQ_DONE.
                    state_d = REQ_DONE; 
            end
            
            REQ_DONE: begin
                // DEADLOCK BREAKER:
                // We stay here (unstalled) until the pipeline actually advances.
                // We know it advanced if the PC changes or the request drops.
                if ((current_pc_mem != last_serviced_pc) || !hptw_req_active) begin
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
                if (hptw_req_active && (current_pc_mem != last_serviced_pc))
                    hptw_pipeline_stall = 1'b1;
            end
            WAIT_ACCEPT: hptw_pipeline_stall = 1'b1;
            WAIT_ACK:    hptw_pipeline_stall = ~dcache_ack_o; 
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
            last_serviced_pc <= '0;
        end else begin
            state_q <= state_d;
            
            // Capture the PC when we receive an ACK
            if (state_q == WAIT_ACK && dcache_ack_o) begin
                last_serviced_pc <= current_pc_mem; // Ensure 'current_pc' is the signal for the MEM stage
            end
        end
    end

    // assign dcache_stall = (hptw_muxed_rw[0] | hptw_muxed_rw[1]) & ~dcache_ack_o;
    // assign wait_for_dcache_ready = (hptw_muxed_rw[0] | hptw_muxed_rw[1]) & ~dcache_cpu_accept_o;
    // assign atomic_unit_stall = aac_stall | hptw_stall | dcache_stall | wait_for_dcache_ready;
    assign atomic_unit_stall = aac_stall | hptw_stall | hptw_pipeline_stall;
   
    // ============================================
    //               Exception Encoder
    // ============================================
    logic [5:0] e_code_mem;
    logic pc_in_boot_rom;
    logic pc_in_imem;
    logic [63:0] mtval;
    logic [63:0] stval;
    logic [1:0] PrivilegeModeW;
    assign PrivilegeModeW = current_priv_mode; // for mmu
    
    assign pc_in_boot_rom        = (current_pc_mem & 64'hFFFFF000) == 64'hFFFFF000;
`ifdef tracer    // allow double space for tracer 64kb
    assign pc_in_imem            = ((current_pc_mem & 64'hFFFF0000) == 64'h80000000) | ((current_pc_mem & 64'hFFFF0000) == 64'h40000000);
`else 
    assign pc_in_imem            = (current_pc_mem & 64'hFFFF8000) == 64'h80000000;
`endif
    assign inst_addr_malign_mem  =  current_pc_mem[0]; 
    assign inst_access_fault_mem = inst_valid_mem & ~(pc_in_boot_rom | pc_in_imem) & (current_pc_mem != 0); 
    assign e_code_mem[5] = 1'b0;

    exception_encoder exception_encoder_inst (
        .ecall                   (ecall_mem),
        .ebreak                  (ebreak_inst_mem),
        .inst_addr_malign        (inst_addr_malign_mem),
        .inst_access_fault       (inst_access_fault_mem | instr_af_mem),
        .load_addr_malign        (load_addr_malign_mem),
        .load_access_fault       (load_access_fault_mem | LSULoadAccessFaultM),
        .store_amo_addr_malign   (store_amo_addr_malign_mem),
        .store_amo_access_fault  (store_amo_access_fault_mem | LSUStoreAmoAccessFaultM),
        .illegal_inst            (illegal_inst_mem),
        .faulting_inst_addr      (current_pc_mem),
        .faulting_lsu_addr       (mem_addr_mem),
        .faulting_instr          (inst_mem),
        .exception_o             (exception_mem),
        .exception_code_o        (e_code_mem[4:0]),
        .mtval_value_o           (mtval),
        .stval_value_o           (stval),
        .current_priv_mode       (current_priv_mode),
        .instr_page_fault        (instr_pf_mem),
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

    // PC of Oldest Valid (Uncommitted) Instruction
    // mux2x1 #(32) oldest_valid_inst_pc_mux (
    //     .sel(pc_sel_wb),
    //     .in1(current_pc_if1),
    //     .in0(current_pc_mem),
    //     .out_(cinst_pc)
    // ); 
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


    csr_file csr_file_inst (
        .clk             (clk           ),
        .reset_n         (reset_n       ),
        .exe_mem_reg_en  (exe_mem_reg_en),
        .exe_mem_reg_clr (exe_mem_reg_clr),
        .dont_trap       (dont_trap     ),
        .csr_en          (core_halted ? dbg_csr_write   : csr_en_mem    ),
        .csr_cmd         (core_halted ? 2'b01           : csr_cmd_mem   ), // read and write csr through the debug
        .csr_addr        (core_halted ? dbg_ar_ad[11:0] : csr_addr_mem  ),
        .csr_wdata       (core_halted ? dbg_ar_do       : csr_wdata_mem ),
        .csr_rdata       (csr_rdata_mem ),
        .cinst_pc        (cinst_pc      ),
        .exception_i     (exception_mem ),
        .e_code          (e_code_mem    ),
        .irq_timer       (timer_irq),
        .irq_mode_vec    (irq_mode_vec),
        .priv_lvl        (current_priv_mode),
        .trap            (trap          ),
        .tvec            (tvec          ),
        .epc             (trap_return_pc), // EPC: Exception Program Counter
        .trap_cause      (trap_cause    ),
        .trap_mret       (trap_mret_mem & ~dont_trap),
        .trap_sret       (trap_sret_mem & ~dont_trap), 
        .mtval_i         (mtval),
        .stval_i         (stval),
        .illegal_access  (csr_illegal_access),
        .msip_out        (msip_out),
        .csr_inst        (csr_inst_mem),
        .misa            (misa_csr_reg),
        .SATP_REGW(SATP_REGW), 
        .STATUS_MXR(STATUS_MXR), 
        .STATUS_SUM(STATUS_SUM),
        .STATUS_MPRV(STATUS_MPRV),  
        .STATUS_MPP(STATUS_MPP), 
        .ENVCFG_PBMTE(ENVCFG_PBMTE),   
        .ENVCFG_ADUE(ENVCFG_ADUE),
        .PMPCFG_ARRAY_REGW, 
        .PMPADDR_ARRAY_REGW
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


    // ============================================
    //       FIX: Division Result Sticky Logic
    // ============================================
    logic        div_ready_latched;
    logic [63:0] div_result_latched;
    logic [4:0]  div_rd_latched;
    logic [63:0] div_pc_latched;

    // Logic to capture division result if pipeline is stalled
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            div_ready_latched   <= 1'b0;
            div_result_latched  <= 64'b0;
            div_rd_latched      <= 5'b0;
            div_pc_latched      <= 64'b0;
        end else begin
            // CASE 1: Result arrived, but pipeline is stalled.
            // We use !mem_wb_reg_en because that gates the destination register.
            if (div_ready && !mem_wb_reg_en) begin
                div_ready_latched   <= 1'b1;
                div_result_latched  <= div_result;
                div_rd_latched      <= div_rd;
                div_pc_latched      <= div_pc;
            end
            // CASE 2: Pipeline moves (unstalled). Clear the latch.
            // The data is now being captured by mem_wb_reg, so we can drop the latch.
            else if (mem_wb_reg_en) begin
                div_ready_latched   <= 1'b0;
            end
        end
    end

    // Create "Stable" versions of the signals that stay high if latched
    wire        div_valid_stable;
    wire [63:0] div_result_stable;
    wire [4:0]  div_rd_stable;
    wire [63:0] div_pc_stable;

    assign div_valid_stable  = div_ready  | div_ready_latched;
    // If live ready is high, use live data; otherwise use latched data
    assign div_result_stable = div_ready  ? div_result : div_result_latched;
    assign div_rd_stable     = div_ready  ? div_rd     : div_rd_latched;
    assign div_pc_stable     = div_ready  ? div_pc     : div_pc_latched;


    // Use the STABLE signal (valid | latched) to drive the mux
    assign result_mem = div_valid_stable         ? div_result_stable : 
                        atomic_unit_valid_rd_mem ? atomic_unit_wdata_mem : mem_result_mux_1_o; 

    assign rd_mem     = div_valid_stable ? div_rd_stable : exe_mem_bus_o.rd;

    // Extend the write enable pulse
    assign reg_write_mem  = reg_write_mem_ | is_mul_mem | div_valid_stable;

    // Ensure PC is correct even if 'div_busy' has dropped but we are still latched
    assign current_pc_mem = (div_valid_stable | div_busy) ? div_pc_stable : current_pc_mem_;

    // Mark instruction as valid if we have a pending division result
    assign inst_valid_mem = exe_mem_bus_o.inst_valid | div_valid_stable;



    // // div result is included in the mem result but mul is not becuase of critical path caused by mul
    // assign result_mem = div_ready                ? div_result : 
    //                     atomic_unit_valid_rd_mem ? atomic_unit_wdata_mem : mem_result_mux_1_o; 
    // assign rd_mem     = div_ready ? div_rd     : exe_mem_bus_o.rd;  
    // assign reg_write_mem  = reg_write_mem_ | is_mul_mem | div_ready;
    // assign current_pc_mem = (div_ready | div_busy) ? div_pc : current_pc_mem_; 
    // assign inst_valid_mem = exe_mem_bus_o.inst_valid | div_ready;

    // ============================================
    //            MEM-WB Pipeline Register
    // ============================================


    // --------------------------------------------------------
    // Load Aligner (Read Path)
    // --------------------------------------------------------
    logic [63:0] aligned_rdata;
    logic [63:0] rdata_shifted;
    
    // 1. Shift the data right so the desired byte/halfword is at bit 0
    assign rdata_shifted = mem_rdata_mem_cache >> (hptw_muxed_addr[2:0] * 8);

    // 2. Sign-Extend or Zero-Extend based on funct3 (LB, LH, LW, LBU, etc.)
    always_comb begin
        if(mem_to_reg_mem)  
        begin
            case (fun3_mem)
                // --- SIGNED LOADS (Sign-extend to 64 bits) ---
                3'b000: aligned_rdata = {{56{rdata_shifted[7]}},  rdata_shifted[7:0]};   // LB
                3'b001: aligned_rdata = {{48{rdata_shifted[15]}}, rdata_shifted[15:0]};  // LH
                3'b010: aligned_rdata = {{32{rdata_shifted[31]}}, rdata_shifted[31:0]};  // LW
                3'b011: aligned_rdata = rdata_shifted;                                   // LD (64-bit)

                // --- UNSIGNED LOADS (Zero-extend to 64 bits) ---
                3'b100: aligned_rdata = {56'b0, rdata_shifted[7:0]};                     // LBU
                3'b101: aligned_rdata = {48'b0, rdata_shifted[15:0]};                    // LHU
                3'b110: aligned_rdata = {32'b0, rdata_shifted[31:0]};                    // LWU

                default: aligned_rdata = rdata_shifted;
            endcase
        end
        else
            aligned_rdata = mem_rdata_mem_cache;
    end
    
    mem_wb_reg_t mem_wb_bus_i, mem_wb_bus_o;
    logic [63:0] alu_mem_result_wb;
    logic mem_to_reg_wb;

    assign mem_wb_bus_i = {
    // data signals 
    rd_mem, 
    result_mem,
    aligned_rdata,
    mul_result_mem,
    `ifdef pqc
        pqc_result_mem,
        is_montgomery_mem,
    `endif
    // control signals
    reg_write_mem,
    mem_to_reg_req_mem,
    is_mul_mem,
    inst_valid_mem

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
        .clear(mem_wb_reg_clr),
        .wen(mem_wb_reg_en),
        .data_i(mem_wb_bus_i),
        .data_o(mem_wb_bus_o)
    );
    logic [4:0] rd_wb_;
    logic       reg_write_wb_;
    // data signals 
    assign rd_wb_                   = mem_wb_bus_o.rd; 
    assign non_mul_result_wb        = mem_wb_bus_o.result;
    assign mem_rdata_wb             = mem_wb_bus_o.mem_rdata;
    assign mul_result_wb            = mem_wb_bus_o.mul_result;
    `ifdef pqc 
        assign pqc_result_wb        = mem_wb_bus_o.pqc_result;
        assign is_montgomery_wb     = mem_wb_bus_o.is_montgomery;
    `endif
    
    // control signals
    assign reg_write_wb_            = mem_wb_bus_o.reg_write;
    assign mem_to_reg_wb            = mem_wb_bus_o.mem_to_reg;
    assign is_mul_wb                = mem_wb_bus_o.is_mul;
    assign inst_valid_wb            = mem_wb_bus_o.inst_valid;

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


    assign reg_wdata_wb = is_mul_wb ? mul_result_wb:
              `ifdef pqc  is_montgomery_wb ? pqc_result_wb: `endif
                          mem_to_reg_wb    ? mem_rdata_wb : non_mul_result_wb; 
    assign rd_wb        = rd_wb_;
    assign reg_write_wb = reg_write_wb_;
// data and pc changed to 64 bits
    `ifdef tracer
        assign rvfi_insn      = inst_wb;
        assign rvfi_rs1_addr  = rs1_wb;
        assign rvfi_rs2_addr  = rs2_wb;
        assign rvfi_rd_addr   = rd_wb;
        assign rvfi_rs1_rdata = reg_rdata1_wb;
        assign rvfi_rs2_rdata = reg_rdata2_wb;
        assign rvfi_rd_wdata  = reg_wdata_wb;
        assign rvfi_pc_rdata  = current_pc_wb;
        assign rvfi_pc_wdata  = pc_sel_wb ? current_pc_if1 : current_pc_mem;
        assign rvfi_mem_addr  = 63'd0;
        assign rvfi_mem_rdata = 63'd0;
        assign rvfi_mem_wdata = 63'd0;
        assign rvfi_valid     = inst_valid_wb;
    `endif


    // ============================================
    //         Outputs to Top Level (I-Cache Control)
    // ============================================
    assign SATP_REGW_o         = SATP_REGW;
    assign current_priv_mode_o = current_priv_mode;
    assign ITLBMissF_o         = ITLBMissF;
    assign hptw_stall_o        = hptw_stall;

endmodule
