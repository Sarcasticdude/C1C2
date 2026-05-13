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
    logic fenceiM;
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


    data_path #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) data_path_inst (
        `ifdef tracer
            .m_external_irq(m_external_irq | tracer_aggregate),
            .s_external_irq(s_external_irq),
        `endif
        .mem_addr_mem_o(mem_addr_mem),
        .mem_wdata_mem_o(mem_wdata_mem),
        .mem_write_mem_o(mem_write_mem),
        .mem_op_mem_o(mem_op_mem),
        .*
    );

    control_unit controller_inst(
        .*
    );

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
    assign redirect_now = branch_hazard || trap || trap_ret || dbg_ret || sfencevmaM || fenceiM;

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
    assign trap_ret_delay = trap_ret_delay_q1 | trap_ret_delay_q2;

    // Combined stale-ACK check (registered flag OR same-cycle redirect)
    logic redirect_active;
    assign redirect_active = redirect_pending_q || redirect_now;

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

                // 2. CONTROL THE STALL
                // Use redirect_active (registered flag OR same-cycle redirect)
                // to detect stale ACKs. This catches the case where
                // branch_hazard and icache_ack fire on the SAME cycle.
                if (icache_ack && redirect_active) begin
                    // STALE ACK: branch/trap redirect happened while waiting
                    icache_stall = 1'b1; 
                end else begin
                    // Normal behavior: Unstall when valid ACK arrives
                    icache_stall = ~icache_ack;
                end
            end
            
            default: ic_state_d = IC_IDLE;
        endcase
    end

    //Stall for PC gen
    always_comb begin
           
            // EXCEPTIONS (Overrides):
            // Only force it to 0 if we MUST jump to resolve a deadlock.
            // if (trap || trap_ret || branch_hazard) begin
            //     icache_stall_pc = 1'b0;
            // end
            if (trap || trap_ret || branch_hazard) begin
                icache_stall_pc = 1'b0;
            end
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

    l2_cache_32 #(
        .AXI_ID(0)           // Different ID from D-Cache
    ) u_icache (
        .clk_i(clk),
        .rst_i(~reset_n),
        .dbg_mode_i(1'b0),
        .SelHPTW(icache_mode_pipt),

        // CPU <-> cache core (read-only)
        .inport_addr_i(current_pc[31:0] ),   // Current PC from Fetch Stage
        .inport_data_wr_i(32'b0),           // I-Cache is Read Only
        .inport_rd_i(icache_req & !ITLBMissF_o),           // Generated by FSM
        .inport_wr_i(4'b0),                 // Never write
        .inport_data_rd_o(icache_rdata),    // Goes to Instruction Mux
        .inport_accept_o(icache_accept),    // Goes to FSM
        .inport_ack_o(icache_ack),          // Goes to FSM
        .inport_error_o(),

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
        else if (icache_ack && !redirect_active)
            inst_if_hold <= icache_rdata;  // Capture only valid (non-stale) ACKs
    end

    // I-cache redesign cut for 50 MHz timing closure: remove combinational
    // pass-through of icache_rdata. inst_if is now always the registered
    // inst_if_hold value. This adds 1 cycle to IF→ID latency on EVERY
    // fetch but breaks the I-cache tag-SRAM -> tag hit -> way MUX -> IF/ID
    // register-D combinational chain (~11 ns SRAM-clk-to-Q + ~20 ns logic)
    // that became the critical path after DMMU-output cut.
    //
    // The IF stage's downstream pipeline (iadu, IF/ID reg) naturally
    // absorbs the 1-cycle delay via inst_valid_if2 gating.
    always_comb begin
        inst_if = inst_if_hold;
    end


    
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

endmodule   
