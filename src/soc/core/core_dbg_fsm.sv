import debug_pkg::*;
module core_dbg_fsm #(
    // DRAIN_HALT=1 (rv64imac_top): a halt request first stops dispatch (halt_drain_o) and the hart halts
    // once nothing is in flight (core_quiet_i: ROB empty, committed stores drained), with dpc = the next
    // undispatched instruction. Nothing is lost or re-executed. DRAIN_HALT=0: the original rule (halt with
    // an instruction in WB, dpc = oldest PC in MEM..IF), which loses or strands instructions that are past
    // MEM but not retired (a divide or multiply in its unit, completed results waiting in the ROB):
    // DEFECT_LOG F11.
    parameter bit DRAIN_HALT = 1'b0
) (
    input logic clk_i, 
    input logic reset_i,
    input logic ebreak_inst_mem,
    input logic dbg_resumereq_i, 
    input logic dbg_haltreq_i,
    input logic trap,
    input logic trap_ret,
    input logic inst_valid_wb,
    input logic core_quiet_i,          // DRAIN_HALT: nothing dispatched is still unretired
    output logic halt_drain_o,         // DRAIN_HALT: a halt request is pending, stop dispatch

    output logic core_resumeack_o,
    output logic core_running_o,
    output logic core_halted_o,
    output logic dbg_ret,
    output logic dont_trap,

    input logic [63:0] cinst_pc,
    input logic [63:0] next_pc_if1,
 
    output logic [63:0] dcsr_o, 
    output logic [63:0] dpc_o,

    // abstract register access interface 
    input  logic        dbg_ar_en,
    input  logic        dbg_ar_wr,
    input  logic [15:0] dbg_ar_ad,
    input  logic [63:0] dbg_ar_do
);

    logic [63:0] dpc, dcsr;
    dcause_e debug_cause;
    logic debug_step;
    logic stepie;

    enum logic [1:0] {RUNNING, HALTED, RESUME} pstate, nstate;
    always_ff@(posedge clk_i or posedge reset_i)
    begin
        if(reset_i)
            pstate <= RUNNING;
        else
            pstate <= nstate;
    end
    // ----------------------------------------------------------------------
    // Option (A): haltreq forces a halt even with NO forward progress.
    // RISC-V Debug Spec: "running harts will halt whenever their halt request
    // bit is set." The base RUNNING->HALTED condition below only halts at a
    // retire/trap boundary (trap|trap_ret|inst_valid_wb), so a WEDGED hart
    // (e.g. fetch stuck on uninitialized DRAM at the reset vector) never halts,
    // and OpenOCD examine()/halt fails. This watchdog forces HALTED after the
    // hart shows no forward progress for HALT_FORCE_TIMEOUT core-clk cycles
    // while haltreq is pending.
    //
    // Frequency-portable: the count is in CORE-CLK CYCLES, so it behaves the
    // same regardless of core frequency. Wall-clock latency = TIMEOUT/f_core,
    // e.g. ~205 us @20 MHz and ~41 us @100 MHz (the target range) — both far
    // inside OpenOCD's multi-second halt timeout. The threshold is generous so
    // a slow-but-progressing op (div, cache miss, MMIO) retires and resets the
    // counter before it can fire; it only trips on a genuine no-progress wedge.
    //
    // SAFETY: the counter only advances while dbg_haltreq_i is asserted, so with
    // no debugger attached it never moves -> NORMAL execution is unaffected even
    // when this feature is compiled in. Entering HALTED flushes the whole
    // pipeline (pipeline_controller.sv core_halted -> *_reg_clr), so a wedged
    // (nothing-uncommitted) core force-halts cleanly.
    // ----------------------------------------------------------------------
    localparam int unsigned HALT_FORCE_TIMEOUT = 4096;          // core-clk cycles
    logic [$clog2(HALT_FORCE_TIMEOUT+1)-1:0] halt_force_cnt;
    wire halt_progress = (trap | trap_ret | inst_valid_wb);
    always_ff@(posedge clk_i or posedge reset_i)
    begin
        if(reset_i)
            halt_force_cnt <= '0;
        else if((pstate != RUNNING) || !dbg_haltreq_i || halt_progress)
            halt_force_cnt <= '0;                               // reset on progress / not-running / no halt req
        else
            halt_force_cnt <= halt_force_cnt + 1'b1;            // haltreq pending, hart not progressing
    end
    wire halt_force = (halt_force_cnt >= HALT_FORCE_TIMEOUT);
    assign halt_drain_o = DRAIN_HALT & (pstate == RUNNING) & dbg_haltreq_i;
`ifdef DBG_QUIET_Q
    // DBG_QUIET_Q (2026-10-15): core_quiet_i carries the live D$ CacheStall (l2_store_settled) into
    // dont_trap, then through xret_m_now, the irq select, trap_to_s_mode and the trap-PC adder to the
    // fetch PC (m150_bppe -1.375). Use last cycle's core_quiet, sampled only while dispatch was
    // already blocked (halt_drain_o), so nothing entered the ROB after it was sampled. The drained
    // halt is taken one cycle later, never earlier.
    logic quiet_q;
    always_ff @(posedge clk_i or posedge reset_i)
        if (reset_i) quiet_q <= 1'b0;
        else         quiet_q <= halt_drain_o & core_quiet_i;
    wire halt_drained = DRAIN_HALT & dbg_haltreq_i & quiet_q;
`else
    wire halt_drained = DRAIN_HALT & dbg_haltreq_i & core_quiet_i;   // drained halt (see DRAIN_HALT)
`endif

    always_comb
    begin
        case(pstate)
            RUNNING: nstate = ((ebreak_inst_mem && dcsr[15]) || ((debug_step | (dbg_haltreq_i & ~DRAIN_HALT)) && (trap | trap_ret | inst_valid_wb))
                               || halt_drained || halt_force)? HALTED : RUNNING;
            HALTED:	nstate = dbg_resumereq_i? RESUME : HALTED;
            RESUME: nstate = dbg_resumereq_i? RESUME : RUNNING;
            default: nstate = RUNNING;
        endcase
    end
    assign core_resumeack_o = (pstate == RESUME);
    assign core_running_o = (pstate == RUNNING);
    assign core_halted_o = ((pstate == HALTED) || (pstate == RESUME));

    //dcsr
    always_ff@(posedge clk_i or posedge reset_i)
    begin
        if(reset_i)
            debug_cause <= NO_DBG_CAUSE;
        else if(core_running_o && ebreak_inst_mem && dcsr[15])
            debug_cause <= DBG_EBREAK;
        else if(core_running_o && dbg_haltreq_i)
            debug_cause <= DBG_HALTREQ;
        else if(core_running_o && debug_step)
            debug_cause <= DBG_STEP;
    end
    assign debug_step = (dcsr[2]);
    assign stepie     = (dcsr[9]);

    always_ff@(posedge clk_i or posedge reset_i)
    begin
            if(reset_i)
                dcsr <= 0;
            else if(dbg_ar_en && dbg_ar_wr && (dbg_ar_ad == 16'h07b0))
                dcsr <= dbg_ar_do;//add dcsr
    end
    //dpc
    always_ff@(posedge clk_i or posedge reset_i)
    begin
        if(reset_i)
            dpc <= 0;
        else if(dbg_ar_en & dbg_ar_wr & (dbg_ar_ad == 16'h07b1)) 
            dpc <= dbg_ar_do;
        else if(core_running_o & ebreak_inst_mem & dcsr[15])
            dpc <= cinst_pc;
        else if(core_running_o & halt_drained)
            dpc <= cinst_pc;    // nothing in flight: the instruction held in ID (or the next fetch PC)
        else if(core_running_o & (debug_step | (dbg_haltreq_i & ~DRAIN_HALT)) & inst_valid_wb)
            dpc <= cinst_pc;
        else if(core_running_o & (debug_step | (dbg_haltreq_i & ~DRAIN_HALT)) & (trap | trap_ret) )
            dpc <= next_pc_if1; // TODO the earliest valid insturction won't always be in wb, *bcz of flush*
        else if(core_running_o & halt_force)
            dpc <= next_pc_if1; // forced (wedge) halt: resume at the PC it was stuck fetching
    end

    assign dcsr_o = {32'd0, 4'd4, 12'd0, dcsr[15], 1'b0, dcsr[13:9], debug_cause, 1'b0, dcsr[4], 1'b0, dcsr[2], 2'd3}; // no warning on variable read but set?
    assign dpc_o  = dpc;

    logic core_running_o_ff;
    always @(posedge clk_i, posedge reset_i ) begin
        if(reset_i)
            core_running_o_ff <= 'b1;
        else 
            core_running_o_ff <= core_running_o;
    end
    
    
    assign dbg_ret = ~core_running_o_ff & core_running_o;


    assign dont_trap =  (~core_running_o | dbg_ret | (((debug_step | (dbg_haltreq_i & ~DRAIN_HALT)) & inst_valid_wb) | halt_drained
                        | (ebreak_inst_mem & dcsr[15])))
                        | (debug_step & ~stepie);

endmodule : core_dbg_fsm



/* 

import debug_pkg::*;

module core_dbg_fsm (
    input  logic         clk_i,
    input  logic         reset_i,

    // Debug requests and controls
    input  logic         ebreak_inst_mem,
    input  logic         dbg_resumereq_i,
    input  logic         dbg_haltreq_i,

    // Pipeline and trap signals
    input  logic         trap,
    input  logic         trap_ret,
    input  logic         inst_valid_wb,

    // Core status outputs
    output logic         core_resumeack_o,
    output logic         core_running_o,
    output logic         core_halted_o,
    output logic         dbg_ret,
    output logic         dont_trap,

    // PC interfaces
    input  logic [31:0]  current_pc_id,
    input  logic [31:0]  cinst_pc,
    input  logic [31:0]  next_pc_if1,
    input  logic         fetch_busy_i,

    output logic [31:0]  dcsr_o,
    output logic [31:0]  dpc_o,

    // Abstract register access interface
    input  logic         dbg_ar_en,
    input  logic         dbg_ar_wr,
    input  logic [15:0]  dbg_ar_ad,
    input  logic [31:0]  dbg_ar_do
);

    //------------------------------------------------------------------------
    // Local types & signals
    //------------------------------------------------------------------------
    typedef enum logic [1:0] {RUNNING, HALTED, RESUME} state_e;

    state_e        pstate, nstate;
    dcause_e       debug_cause;
    logic [31:0]   dcsr, dpc;

    // Single-step request bit from DCSR
    wire           debug_step = dcsr[2];

    // Composite signals
    wire           ebreak_en  = ebreak_inst_mem && dcsr[15];
    wire           step_req   = debug_step || dbg_haltreq_i;
    wire           step_event = step_req && (trap || trap_ret || inst_valid_wb);

    //------------------------------------------------------------------------
    // State Machine: core debug FSM
    //------------------------------------------------------------------------
    always_ff @(posedge clk_i or posedge reset_i) begin
        if (reset_i)
            pstate <= RUNNING;
        else
            pstate <= nstate;
    end

    always_comb begin
        unique case (pstate)
            RUNNING: nstate = (ebreak_en || step_event) ? HALTED : RUNNING;
            HALTED:  nstate = dbg_resumereq_i        ? RESUME : HALTED;
            RESUME:  nstate = dbg_resumereq_i        ? RESUME : RUNNING;
            default: nstate = RUNNING;
        endcase
    end

    assign core_resumeack_o = (pstate == RESUME);
    assign core_running_o   = (pstate == RUNNING);
    assign core_halted_o    = (pstate == HALTED) || (pstate == RESUME);

    //------------------------------------------------------------------------
    // Debug cause recorder
    //------------------------------------------------------------------------
    always_ff @(posedge clk_i or posedge reset_i) begin
        if (reset_i)
            debug_cause <= NO_DBG_CAUSE;
        else if (core_running_o && ebreak_en)
            debug_cause <= DBG_EBREAK;
        else if (core_running_o && dbg_haltreq_i)
            debug_cause <= DBG_HALTREQ;
        else if (core_running_o && debug_step)
            debug_cause <= DBG_STEP;
    end

    //------------------------------------------------------------------------
    // DCSR register write
    //------------------------------------------------------------------------
    always_ff @(posedge clk_i or posedge reset_i) begin
        if (reset_i)
            dcsr <= '0;
        else if (dbg_ar_en && dbg_ar_wr && dbg_ar_ad == 16'h07B0)
            dcsr <= dbg_ar_do;
    end

    //------------------------------------------------------------------------
    // DPC register write and update
    //------------------------------------------------------------------------
    always_ff @(posedge clk_i or posedge reset_i) begin
        if (reset_i)
            dpc <= '0;
        else if (dbg_ar_en && dbg_ar_wr && dbg_ar_ad == 16'h07B1)
            dpc <= dbg_ar_do;
        else if (core_running_o && ebreak_en)
            dpc <= cinst_pc;
        else if (core_running_o && step_req && inst_valid_wb)
            dpc <= cinst_pc;
        else if (core_running_o && step_req && (trap || trap_ret))
            dpc <= next_pc_if1; // earliest valid PC after flush
    end

    //------------------------------------------------------------------------
    // DCSR output formatting
    //------------------------------------------------------------------------
    // Format: {version[3:0], zeros[11:0], ebreak_m, rsrv1, prvm, stepie, rsrv2, ss, sb, explanation, union[1:0]}
    wire [3:0]  version = 4;
    wire [4:0]  cause   = debug_cause;
    wire [15:0] flags   = {
        dcsr[15],       // ebreak_m
        1'b0,           // reserved
        dcsr[13:9],     // mprven, etc.
        1'b0,           // reserved
        dcsr[4],        // stepie
        1'b0,           // reserved
        debug_step      // ss
    };

    assign dcsr_o = {version, 12'd0, flags, cause, 2'b11};
    assign dpc_o  = dpc;

    //------------------------------------------------------------------------
    // dbg_ret pulse generation
    //------------------------------------------------------------------------
    logic core_running_ff;
    always_ff @(posedge clk_i or posedge reset_i) begin
        if (reset_i)
            core_running_ff <= 1'b0;
        else
            core_running_ff <= core_running_o;
    end

    assign dbg_ret = core_running_o && ~core_running_ff;

    //------------------------------------------------------------------------
    // Trap suppression during debug
    //------------------------------------------------------------------------
    assign dont_trap = core_running_o && (
        (step_req && inst_valid_wb) ||
        ebreak_en
    );

endmodule : core_dbg_fsm


*/