`ifndef ROB_ID_W
    `define ROB_ID_W 5
`endif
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
        output   if_id_reg_en,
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
    output logic [2:0]   uncached_axi_arprot_o,
    output logic [2:0]   uncached_axi_awprot_o,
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
    logic satp_wr_mem;              // from data_path (.*): CSR op on satp in MEM = fetch barrier
    logic csr_bar_mem;              // from data_path (.*): mstatus/PMP write in MEM = refetch barrier
    logic fenceiM;
    // Re-invalidate the I$ when the fence.i D$ drain releases: the I$ refilled stale DRAM
    // during the drain (see data_path.sv). Bound via .* from data_path_inst.
    logic fencei_icache_reinval;
    logic ifu_icache_inval;          // from data_path (fetch unit): extra I$ invalidate (v2a)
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
    wire        reg_write_exe_fwd;
    wire        exe_nofwd;
    // The forwarding unit's EXE term needs to know whether the EXE instruction writes rd. This
    // wire used to have no driver (data_path kept reg_write_exe local), so it read 0 and the
    // EXE->ID forward (forward_rd*_id = 3'b001) never fired: a dependent instruction waited a
    // cycle and took the value from MEM or the ROB. Without EXE_ID_FWD it stays undriven, as before.
    assign reg_write_exe = reg_write_exe_fwd;
    wire        rst_rs1_valid;
    wire        rst_rs2_valid;
    wire [`ROB_ID_W-1:0]  rs1_rob_id;
    wire [`ROB_ID_W-1:0]  rs2_rob_id;
    wire [`ROB_ID_W-1:0]  rob_id_wb;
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
    logic        halt_drain, core_quiet;   // debug drain-halt (core_dbg_fsm <-> data_path, .*)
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
    logic [11:0] icache_nextset; // fetch step 3: stage A index (PIPE mode)
    logic [31:0] icache_pa;      // fetch step 3: stage C physical address (PIPE mode)
    logic        icache_cstall;  // fetch step 3: I$ CacheStall (PIPE mode)
    logic        icache_stall;   // Stall signal to pipeline
    logic [4:0]  ic_perf;        // PMU: I$ {CacheMiss, CacheAccess, CacheStall, refill req, 0} -> data_path
    logic [1:0]  ic_axi_perf;    // PMU: I-side AXI {AR handshake, last-R handshake} -> data_path
    logic [5:0]  pmu_haz;        // PMU: control_unit hazard terms -> data_path
    logic        icache_fetch_err_i; // I$ fetch/bus error -> instr access fault (data_path.sv:1121, .* connected). Restored with CVW I$ swap (2026-07-29).
    logic [31:0] icache_fetch_err_addr_i; // C-2: address of the erroring fetch (.* connected)
    logic        imem_addr2_ff; //for selecting the 32 bits out of 64 bits instruction
    logic        icache_stall_pc;   //Stall signal for the PC
    assign ic_axi_perf = {icache_axi_arvalid_o & icache_axi_arready_i,
                          icache_axi_rvalid_i & icache_axi_rready_o & icache_axi_rlast_i};
    logic branch_hazard;
    assign branch_hazard = pc_sel_mem;
    logic bp_redirect_mem;   // data_path: MEM-stage mispredict (redirect + flush younger)

    // GATING LOGIC:
    // icache_req comes from your FSM. We gate it here.
    // If ITLB misses or Walker is walking, DO NOT Request Cache.
    assign icache_req_gated = icache_req & ~ITLBMissF_o & ~hptw_stall_o;

    // Instruction fetch: ifu/ifu_v2b.sv (instantiated in data_path). The original I$ request FSM, stale-ACK
    // detection, IADU trace, icache_stall_pc and inst_if hold lived here (ifu_v1, removed in fetch step 4; git history).
    logic trap_ret_delay;   // from data_path (ifu), to the pipeline controller

`ifdef TRACE_RTL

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

    cvw_icache_wrap #(       // CVW I$ (registered read-out)
        .AXI_ID(0),          // Different ID from D-Cache
        .PIPE(1)             // ifu_v2b drives NextSet / PAdr / CacheRW directly
    ) u_icache (
        .clk_i(clk),
        .rst_i(~reset_n),
        // Coherency for debug image load: flush (invalidate) the I-cache on
        // debug RESUME (dbg_mode 1->0) so the core refetches freshly debug-loaded
        // code from DRAM instead of a stale line cached while halted/wedged.
        // (l2_cache: flush_w = !dbg_mode_i & dbg_mode_q.) See bug #3 plan.
        .dbg_mode_i(core_halted),
        .icache_inval_i(fenceiM_pulse | fencei_icache_reinval | ifu_icache_inval),
        .SelHPTW(icache_mode_pipt),

        // CPU <-> cache core (read-only)
        .inport_addr_i(current_pc[31:0] ),   // Current PC from Fetch Stage
        .inport_data_wr_i(32'b0),           // I-Cache is Read Only
        .inport_rd_i(icache_req & !ITLBMissF_o),           // Generated by FSM
        .inport_wr_i(4'b0),                 // Never write
        .inport_data_rd_o(icache_rdata),    // Goes to Instruction Mux
        .inport_accept_o(icache_accept),    // Goes to FSM
        .inport_ack_o(icache_ack),          // Goes to FSM
        .pipe_nextset_i(icache_nextset),    // PIPE mode only
        .pipe_pa_i(icache_pa),
        .pipe_rw_i(icache_req),
        .pipe_stall_o(icache_cstall),
        .inport_error_o(icache_fetch_err_i),   // CVW I$ fetch-error -> instr access fault (restored 2026-07-29)
        .inport_error_addr_o(icache_fetch_err_addr_i),   // C-2: WHICH line errored
        .perf_o(ic_perf),                   // PMU observation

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








    logic [63:0] dcsr, dpc;                  // changed to 64
    core_dbg_fsm #(.DRAIN_HALT(1'b1)) u_core_dbg_fsm (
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
        .core_quiet_i      (core_quiet),
        .halt_drain_o      (halt_drain),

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
