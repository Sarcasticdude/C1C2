module rv32i_top import cvw::*; #(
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
    input logic irq_mode_vec,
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
    input  logic [63:0] dbg_ar_do
);


    logic if_id_reg_en;

    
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
    logic atomic_unit_stall;
    logic is_atomic_mem;
    logic is_mul_exe;
    logic div_busy;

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
    wire       reg_write_mem;
    wire       reg_write_wb;
    wire       is_montgomery_id;
    wire       is_montgomery_exe;
    wire       is_word_id;

    // controller(forwarding unit) to the data path 
    wire       forward_rd1_id;
    wire       forward_rd2_id;
    wire [1:0] forward_rd1_exe;
    wire [1:0] forward_rd2_exe;
    wire       forward_rd2_mem;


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


    data_path #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) data_path_inst (
        .*
    );

    control_unit controller_inst(
        .*
    );

    assign mem_read_mem = mem_to_reg_mem;

    //Instruction cache

    // I-Cache Interface Signals
    logic        icache_accept;
    logic        icache_ack;
    logic [31:0] icache_rdata;   // 64-bit line from cache
    logic [31:0] icache_inst;    // The final 32-bit instruction
    logic        icache_req;     // Read request to cache
    logic        icache_stall;   // Stall signal to pipeline
    logic        imem_addr2_ff; //for selecting the 32 bits out of 64 bits instruction

    // ============================================================
    // I-Cache FSM (Instruction Fetch Handler)
    // ============================================================
    
    typedef enum logic [1:0] {
        IC_IDLE,
        IC_WAIT_ACCEPT,
        IC_WAIT_ACK
    } ic_state_t;

    ic_state_t ic_state_q, ic_state_d;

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
                // Always try to fetch instructions if core is running
                if (core_running && !core_halted) begin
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
                // Request is already in, just wait for data
                icache_stall = ~icache_ack; // Unstall the moment ACK arrives
                
                if (icache_ack) begin
                    ic_state_d = IC_IDLE;
                end
            end
            
            default: ic_state_d = IC_IDLE;
        endcase
    end


    cache_axi_32 #(
        .AXI_ID(0),         // Different ID from D-Cache
        .MEM_BYTES(1 << 14) // 16KB I-Cache
    ) u_icache (
        .clk_i(clk),
        .rst_i(~reset_n),
        .SelHPTW (1'b1),
        .cpu_addr_i(current_pc[31:0]), // Current PC from Fetch Stage
        .cpu_wdata_i(32'b0),           // I-Cache is Read Only
        .cpu_rd_i(icache_req),         // Generated by FSM
        .cpu_wr_i(3'b0),               // Never write
        
        .cpu_rdata_o(icache_rdata),    // Goes to Instruction Mux
        .cpu_accept_o(icache_accept),  // Goes to FSM
        .cpu_ack_o(icache_ack),        // Goes to FSM
        .cpu_error_o()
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
    assign inst_if = icache_rdata;


    // TODO
    // FIXME
    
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

endmodule   
