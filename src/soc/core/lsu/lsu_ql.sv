///////////////////////////////////////////////////////////////////////////////
// lsu_ql.sv — Queueless LSU for Concordia-2
//
// Drop-in replacement for `lsu` (soc/core/lsu/lsu.sv), selected in data_path.sv
// by +define+LSU_QUEUELESS. Port-identical so the existing instantiation binds
// unchanged.
//
// WHAT CHANGED vs `lsu`
//   `lsu` buffers accesses in load_unit/store_unit (4-deep each): a store waits
//   for ROB commit in completed_q, moves to committed_q, and drains in the
//   background while the pipeline runs on. This module removes both queues and
//   issues straight from the MEM stage, CVW/Wally-style, holding the pipeline
//   with lsu_stall_o until the access acks.
//
// WHY THAT IS LEGAL (docs/LSU_QUEUE_REMOVAL_PLAN.md §1)
//   - In-order issue: only one instruction occupies MEM.
//   - Redirect happens at MEM, not at commit (data_path.sv:968), so a store
//     reaching MEM has no older unresolved branch in front of it.
//   - The ROB's other completion ports (mul/div) cannot trap.
//   - mem_read_i / mem_write_i arrive ALREADY fault-gated from data_path.sv:3305,
//     so a faulting access never reaches this module at all.
//
// COST: every cacheable access stalls MEM for the full cache latency (2 cycles
// on a hit, 3 under CVW_DATA_DOREG, plus miss/refill). Accepted by design.
//
// STRUCTURE
//   - No queues. One outstanding transaction, tracked by txn_state.
//   - ld_ctx / amo_ctx: small context latches. Needed because exe_mem_reg_clr is
//     NOT gated by lsu_stall (pipeline_controller.sv:62), so a trap mid-access
//     clears the EXE/MEM register while this FSM is still running.
//   - *_done_q: re-trigger guards. MEM holds its request asserted while stalled,
//     so without these the same instruction re-fires forever after completion.
//     Same mechanism as the uncached FSM's uc_done_q (data_path.sv:4639).
//   - amo_unit is REUSED UNCHANGED. It carries AMO_W_ADDR2_FIX (addr[2] word
//     select for .w AMOs) and the F-A3 reservation-invalidate-on-trap that
//     Priv 1.12 §8.5 / Linux cmpxchg depend on. Only its plumbing moves from the
//     load-queue head to amo_ctx.
///////////////////////////////////////////////////////////////////////////////

module lsu_ql #(
    parameter ADDR_WIDTH = 64,
    parameter DATA_WIDTH = 64,
    parameter ROB_BITS    = 5,
    parameter LOAD_QUEUE_DEPTH  = 4,   // accepted for drop-in parity; unused
    parameter STORE_QUEUE_DEPTH = 4    // accepted for drop-in parity; unused
) (
    input  logic                  clk,
    input  logic                  reset_n,

    // ---- MEM stage request (already fault-gated at data_path.sv:3305) ----
    input  logic [ADDR_WIDTH-1:0] mem_addr_mem_i,
    input  logic [DATA_WIDTH-1:0] mem_wdata_mem_i,
    input  logic [2:0]            mem_fun3_mem_i,
    input  logic [4:0]            mem_rd_mem_i,
    input  logic                  mem_read_i,
    input  logic                  mem_write_i,
    input  logic [ROB_BITS-1:0]   mem_rob_id_mem_i,

    // ---- AMO operands from MEM ----
    input  logic                  is_amo_mem_i,
    input  logic [4:0]            amo_op_mem_i,
    input  logic [DATA_WIDTH-1:0] rs2_data_mem_i,

    // ---- memory interface ----
    output logic [ADDR_WIDTH-1:0] mem_addr_mem_o,
    output logic [DATA_WIDTH-1:0] mem_wdata_mem_o,
    output logic [2:0]            mem_fun3_mem_o,
    output logic                  mem_read_mem_o,
    output logic                  mem_write_mem_o,
    output logic [7:0]            mem_wsel_mem_o,
    input  logic                  mem_ack_mem_i,
    input  logic                  mem_err_mem_i,
    input  logic                  mem_hold_i,

    // ---- hazard detection ----
    input  logic [4:0]            rd_mem_i,
    input  logic [4:0]            rs1_id_i,
    input  logic [4:0]            rs2_id_i,
    output logic                  load_hazard_o,
    input  logic [DATA_WIDTH-1:0] mem_rdata_mem_i,

    // ---- ROB completion ----
    output logic                  lsu_rob_complete_o,
    output logic [ROB_BITS-1:0]   lsu_rob_id_o,
    output logic [ROB_BITS-1:0]   lsu_comm_rob_id_o,
    output logic [ROB_BITS-1:0]   lsu_st_rob_id_o,
    output logic                  lsu_txn_busy_o,
`ifdef LSU_BUSY_Q
    // LSU_BUSY_Q (2026-10-13): registered copies of lsu_txn_busy_o, loaded from the next state of
    // txn_q / amo_q, for data_path's D-MMU VA select. The decoded busy (fo 87) headed the
    // amo_q -> busy -> dmmu_core_va -> D-TLB cone (-0.319 @152.9 MHz). a_busy_q checks equality.
    output logic                  lsu_txn_busy_qa_o,
    output logic                  lsu_txn_busy_qb_o,
`endif
`ifdef LSU_ADDR_Q
    // LSU_ADDR_Q (2026-10-14): the active transaction's address as ONE register, loaded with
    // mem_addr_mem_i on either start (ctx_q.addr / amo_ctx.addr latch the same input then, and only
    // one FSM runs at a time). mem_addr_mem_o is a state-decoded mux of those two (A_LOAD/A_STORE
    // ? amo_ctx.addr : T_BUSY ? ctx_q.addr : 0); with LSU_BUSY_Q that mux headed round 9's worst
    // path (amo_q/txn_q fo 146-158 -> D-TLB CAM, -0.720 @152.9 MHz). a_busy_addr checks equality
    // whenever a request is presented.
    output logic [ADDR_WIDTH-1:0] lsu_busy_addr_o,
`endif
    output logic [DATA_WIDTH-1:0] lsu_rob_data_o,
    output logic                  lsu_amo_set_store_o,
    output logic [ROB_BITS-1:0]   lsu_amo_rob_id_o,

    // ---- ROB control ----
    input  logic                  rob_commit_valid_i,
    input  logic [ROB_BITS-1:0]   rob_commit_rob_id_i,
    input  logic                  rob_flush_i,
    input  logic [ROB_BITS-1:0]   rob_flush_rob_id_i,
    input  logic [ROB_BITS-1:0]   rob_head_i,
    input  logic                  trap_i,
    input  logic                  st_cancel_i,
    input  logic [ROB_BITS-1:0]   st_cancel_rob_id_i,
    output logic                  lsu_stall_o,
    output logic                  lsu_rob_stall_o,
    output logic                  lsu_st_comp_valid_o,
    output logic                  lsu_st_direct_valid_o,
    input  logic                  rob_head_is_store_i,
    input  logic [ROB_BITS:0]     rob_n_i
    , output logic                store_drained_o
);

    // =====================================================================
    // Request classification
    // =====================================================================
    // A plain (non-AMO) access present in MEM this cycle.
    wire req_ld_raw = mem_read_i  & ~is_amo_mem_i;
    wire req_st_raw = mem_write_i & ~is_amo_mem_i;
    wire req_amo_raw = is_amo_mem_i & mem_read_i;   // §3c-ter: inherit the fault gate

    // =====================================================================
    // Alignment / byte-select (unchanged logic, sourced from MEM not a queue)
    // =====================================================================
    logic [7:0]  st_bsel;
    logic [63:0] st_wdata_aligned;
    store_aligner u_store_align (
        .wdata       (mem_wdata_mem_i),
        .store_type  (store_t'(mem_fun3_mem_i[1:0])),
        .addr        (mem_addr_mem_i[2:0]),
        .mem_write   (mem_write_i),
        .wsel        (st_bsel),
        .aligned_data(st_wdata_aligned)
    );

    // =====================================================================
    // Context latch (plan §3c). exe_mem_reg_clr is NOT gated by lsu_stall
    // (pipeline_controller.sv:62), so a trap mid-access clears the MEM-stage
    // signals while this FSM still needs addr/fun3/rob_id to finish and retire.
    // =====================================================================
    typedef struct packed {
        logic [ADDR_WIDTH-1:0] addr;
        logic [2:0]            fun3;
        logic [ROB_BITS-1:0]   rob_id;
        logic                  is_ld;
        logic                  is_st;
`ifdef LSU_QL_TRAPSAFE
        logic [7:0]            wsel;    // last live store strobe before a kill
        logic [63:0]           wdata;   // last live store data   before a kill
`endif
    } ctx_t;

    ctx_t ctx_q;

    // =====================================================================
    // Transaction FSM — one outstanding access, MEM held by lsu_stall_o
    // =====================================================================
    typedef enum logic [1:0] { T_IDLE, T_BUSY, T_DONE } tstate_t;
    tstate_t txn_q;

    // Re-trigger guard (plan §3c-bis). MEM keeps its request asserted while
    // stalled, so completion alone would immediately re-issue the same access.
    // Cleared when a different instruction reaches MEM, exactly like uc_done_q.
    logic                ld_done_q;
    logic [ROB_BITS-1:0] done_rob_id_q;

    // Forward-declared: referenced by start_plain below, driven in the AMO
    // section. Declared here so no forward reference survives to Vivado, which
    // this codebase has been bitten by before (see the VCS-XZ-FIX notes in
    // data_path.sv).
    logic                amo_active;

    // The guards mean "the instruction NOW in MEM has completed its access", so they apply only to
    // the ROB id they were set for. Unqualified, a memory instruction entering MEM in the cycle right
    // after another one completed saw the stale guard: neither stalled nor started, it passed MEM
    // without its access (the load never completed, the ROB hung). The original 2-cycle fetch always
    // left a bubble in MEM between memory ops, which cleared the guard first; back-to-back issue
    // (decoupled fetch, docs/FETCH_PIPELINE_PLAN.md) exposed it. Reproducer:
    // verif/tests/fetch/b2b_store_load.S.
    wire ld_done_here  = ld_done_q  & (mem_rob_id_mem_i == done_rob_id_q);
    wire amo_done_here;
`ifdef LSU_QL_TRAPSAFE
    // LSU_QL_TRAPSAFE (2026-10-06, AXKU5 ssh-keygen freeze): exe_mem_reg is cleared by a trap
    // or flush in the SAME edge that would latch a start, so a start in a kill cycle leaves a
    // "ghost" transaction whose MEM-stage strobe/data are already gone -> no D$ request, no ack,
    // txn_q stuck in T_BUSY, lsu_stall high forever, no watchdog. Never start in a kill cycle.
    wire kill_now    = trap_i | rob_flush_i;
    wire start_plain = (txn_q == T_IDLE) & ~mem_hold_i & ~ld_done_here
                     & (req_ld_raw | req_st_raw) & ~amo_active & ~kill_now;
    logic ctx_killed_q;   // this transaction's instruction was flushed while in flight
`else
    // perf/fetch-pipeline F14 (merged 2026-10-13): LSU_QL_TRAPSAFE above is the superset
    // (trap OR flush, plus the kill-in-flight handling); without it, at least no start on a trap.
    // No start in a trap cycle: a trap is taken at the ROB head, so the memory instruction in MEM is
    // younger and is being flushed; a transaction started now is never answered (the request is
    // squashed downstream) and txn_q stayed T_BUSY for ever (lsu_stall stuck, core hung). Exposed by
    // the decoupled fetch timing (a store entering MEM in the trap cycle), riscv-dv illegal_instr_78.
    wire start_plain = (txn_q == T_IDLE) & ~mem_hold_i & ~ld_done_here & ~trap_i
                     & (req_ld_raw | req_st_raw) & ~amo_active;
`endif
    wire txn_resolve = mem_ack_mem_i | mem_err_mem_i;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            txn_q          <= T_IDLE;
            ctx_q          <= '0;
            ld_done_q      <= 1'b0;
            done_rob_id_q  <= '0;
`ifdef LSU_QL_TRAPSAFE
            ctx_killed_q   <= 1'b0;
`endif
        end else begin
`ifdef LSU_QL_TRAPSAFE
            // Kill tracking: a trap/flush while T_BUSY squashes this transaction's ROB entry.
            // The access still completes (its request can no longer vanish), but its ROB
            // completion is dropped so it cannot land on a recycled ROB id.
            if (txn_q == T_IDLE)                 ctx_killed_q <= 1'b0;
            else if (txn_q == T_BUSY && kill_now) ctx_killed_q <= 1'b1;
            // Track the LIVE strobe/data every T_BUSY cycle until the kill edge (the MEM stage
            // is still valid during the kill cycle itself), so the request is byte-identical to
            // the baseline while nothing is killed and stays alive after MEM is cleared.
            if (txn_q == T_BUSY && !ctx_killed_q) begin
                ctx_q.wsel  <= st_bsel;
                ctx_q.wdata <= st_wdata_aligned;
            end
`endif
            case (txn_q)
                T_IDLE: if (start_plain) begin
                    txn_q        <= T_BUSY;
                    ctx_q.addr   <= mem_addr_mem_i;
                    ctx_q.fun3   <= mem_fun3_mem_i;
                    ctx_q.rob_id <= mem_rob_id_mem_i;
                    ctx_q.is_ld  <= req_ld_raw;
                    ctx_q.is_st  <= req_st_raw;
                end
                T_BUSY: if (txn_resolve) begin
                    txn_q         <= T_IDLE;
                    ld_done_q     <= 1'b1;
                    done_rob_id_q <= ctx_q.rob_id;
                end
                default: txn_q <= T_IDLE;
            endcase

            // Clear the guard once a different instruction occupies MEM.
            if (ld_done_q && (mem_rob_id_mem_i != done_rob_id_q))
                ld_done_q <= 1'b0;

            // A flush of this access's own entry retires the guard immediately.
            if (rob_flush_i || trap_i)
                ld_done_q <= 1'b0;
        end
    end

    // =====================================================================
    // AMO — amo_unit reused unchanged, plumbing re-sourced to amo_ctx
    // =====================================================================
    logic                  amo_done_q;
    logic [ROB_BITS-1:0]   amo_done_id_q;
    ctx_t                  amo_ctx;
    logic [4:0]            amo_op_q;
    logic [DATA_WIDTH-1:0] amo_rs2_q;

    typedef enum logic [2:0] {
        A_IDLE, A_LOAD, A_COMPUTE, A_STORE, A_DONE
    } astate_t;
    astate_t amo_q;

    logic [DATA_WIDTH-1:0] amo_rdata_q;
    logic                  amo_killed_q;
    // amo_unit.wdata_o is COMBINATIONAL and defaults to '0 (amo_unit.sv:183);
    // it is only valid while the unit is in EXECUTE (or IDLE+enable for SC).
    // By A_STORE the unit is back in IDLE, so the store-back MUST use a latched
    // copy or every AMO writes zero. The old `lsu` latched this as
    // amo_wdata_latched; same requirement here.
    logic [DATA_WIDTH-1:0] amo_wdata_q;

    assign amo_done_here = amo_done_q & (mem_rob_id_mem_i == amo_done_id_q);
    wire amo_start = (amo_q == A_IDLE) & req_amo_raw & ~amo_done_here & ~trap_i   // same as start_plain
                   & ~mem_hold_i & (txn_q == T_IDLE);

    assign amo_active = (amo_q != A_IDLE);

    // amo_unit interface
    logic                  amo_u_done, amo_u_wreq, amo_u_isword;
    logic [DATA_WIDTH-1:0] amo_u_wdata, amo_u_result, amo_u_addr;
    wire                   amo_compute_en = (amo_q == A_COMPUTE);
    wire                   amo_is_lr = (amo_op_q == 5'b00010);

    amo_unit #(.DATA_WIDTH(DATA_WIDTH)) u_amo (
        .clk            (clk),
        .rst_n          (reset_n),
        .enable_i       (amo_compute_en),
        .amo_op_i       (amo_op_q),
        .amo_funct3_i   (amo_ctx.fun3),
        .rdata_i        (amo_rdata_q),
        .rs2_data_i     (amo_rs2_q),
        .addr_i         (amo_ctx.addr),
        .flush_i        (rob_flush_i | trap_i),
        .is_word_o      (amo_u_isword),
        .addr_o         (amo_u_addr),
        .mem_write_req_o(amo_u_wreq),
        .wdata_o        (amo_u_wdata),
        .result_o       (amo_u_result),
        .done_o         (amo_u_done)
    );

    // AMO store-back alignment, from amo_ctx (was: load-queue head)
    logic [7:0]  amo_st_bsel;
    logic [63:0] amo_st_aligned;
    load_bsel_decoder u_amo_bsel (
        .addr  (amo_ctx.addr[2:0]),
        .funct3(amo_ctx.fun3),
        .bsel  (amo_st_bsel)
    );
    store_aligner u_amo_store_align (
        .wdata       (amo_wdata_q),
        .store_type  (store_t'(amo_ctx.fun3[1:0])),
        .addr        (amo_ctx.addr[2:0]),
        .mem_write   (1'b1),
        .wsel        (),
        .aligned_data(amo_st_aligned)
    );

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            amo_q         <= A_IDLE;
            amo_ctx       <= '0;
            amo_op_q      <= '0;
            amo_rs2_q     <= '0;
            amo_rdata_q   <= '0;
            amo_wdata_q   <= '0;
            amo_done_q    <= 1'b0;
            amo_done_id_q <= '0;
            amo_killed_q  <= 1'b0;
        end else begin
            // Trap mid-AMO: suppress the write but still walk to A_DONE so the
            // ROB entry retires. Abandoning it wedges the head (rob.sv:343).
            if (trap_i && amo_active) amo_killed_q <= 1'b1;

            case (amo_q)
                A_IDLE: if (amo_start) begin
                    amo_q          <= A_LOAD;
                    amo_ctx.addr   <= mem_addr_mem_i;
                    amo_ctx.fun3   <= mem_fun3_mem_i;
                    amo_ctx.rob_id <= mem_rob_id_mem_i;
                    amo_ctx.is_ld  <= 1'b1;
                    amo_ctx.is_st  <= 1'b0;
                    amo_op_q       <= amo_op_mem_i;
                    amo_rs2_q      <= rs2_data_mem_i;
                    amo_killed_q   <= 1'b0;
                end
                A_LOAD: if (mem_ack_mem_i) begin
                    amo_rdata_q <= mem_rdata_mem_i;
                    amo_q       <= A_COMPUTE;
                end else if (mem_err_mem_i) begin
                    amo_q       <= A_DONE;
                end
                A_COMPUTE: if (amo_u_done) begin
                    amo_wdata_q <= amo_u_wdata;   // capture while still valid
                    if (amo_is_lr || !amo_u_wreq || amo_killed_q) amo_q <= A_DONE;
                    else                                          amo_q <= A_STORE;
                end
                A_STORE: if (mem_ack_mem_i | mem_err_mem_i) amo_q <= A_DONE;
                A_DONE: begin
                    amo_q         <= A_IDLE;
                    amo_done_q    <= 1'b1;
                    amo_done_id_q <= amo_ctx.rob_id;
                end
                default: amo_q <= A_IDLE;
            endcase

            if (amo_done_q && (mem_rob_id_mem_i != amo_done_id_q))
                amo_done_q <= 1'b0;
            if (rob_flush_i || trap_i)
                amo_done_q <= 1'b0;
        end
    end

    // =====================================================================
    // Memory request mux
    // =====================================================================
    wire amo_load_issue  = (amo_q == A_LOAD);
    wire amo_store_issue = (amo_q == A_STORE);

    always_comb begin
        if (amo_load_issue) begin
            mem_addr_mem_o  = amo_ctx.addr;
            mem_wdata_mem_o = '0;
            mem_fun3_mem_o  = amo_ctx.fun3;
            mem_read_mem_o  = 1'b1;
            mem_write_mem_o = 1'b0;
        end else if (amo_store_issue) begin
            mem_addr_mem_o  = amo_ctx.addr;
            mem_wdata_mem_o = amo_st_aligned;
            mem_fun3_mem_o  = amo_ctx.fun3;
            mem_read_mem_o  = 1'b0;
            mem_write_mem_o = 1'b1;
        end else if (txn_q == T_BUSY) begin
            mem_addr_mem_o  = ctx_q.addr;
`ifdef LSU_QL_TRAPSAFE
            mem_wdata_mem_o = ctx_killed_q ? ctx_q.wdata : st_wdata_aligned;
`else
            mem_wdata_mem_o = st_wdata_aligned;
`endif
            mem_fun3_mem_o  = ctx_q.fun3;
            mem_read_mem_o  = ctx_q.is_ld;
            mem_write_mem_o = ctx_q.is_st;
        end else begin
            mem_addr_mem_o  = '0;
            mem_wdata_mem_o = '0;
            mem_fun3_mem_o  = 3'b000;
            mem_read_mem_o  = 1'b0;
            mem_write_mem_o = 1'b0;
        end
    end

`ifdef LSU_QL_TRAPSAFE
    // After a kill the MEM stage is empty (live st_bsel = 0, the request would vanish), so a
    // killed store presents its last live strobe; otherwise exactly the baseline live value.
    assign mem_wsel_mem_o = amo_store_issue ? amo_st_bsel
                          : ((txn_q == T_BUSY && ctx_killed_q && ctx_q.is_st) ? ctx_q.wsel : st_bsel);
`else
    assign mem_wsel_mem_o = amo_store_issue ? amo_st_bsel : st_bsel;
`endif

    // =====================================================================
    // Observability aliases for the old `lsu` internal names.
    // tb_mig_top.sv:1739 probes lsu_inst.load_in_progress / store_in_progress /
    // amo_active as an "LSU busy" signal. Keep the names so the TB binds to
    // either LSU variant unchanged; semantics are exact.
    // =====================================================================
    wire load_in_progress  = (txn_q == T_BUSY) & ctx_q.is_ld;
    wire store_in_progress = (txn_q == T_BUSY) & ctx_q.is_st;

    // =====================================================================
    // Load return alignment
    // =====================================================================
    logic [63:0] ld_aligned;
    load_aligner u_load_align (
        .addr        (ctx_q.addr[2:0]),
        .fun3        (ctx_q.fun3),
        .rdata       (mem_rdata_mem_i),
        .aligned_data(ld_aligned)
    );

    // =====================================================================
    // ROB completion
    //   Loads   : on ack, with aligned data.
    //   Stores  : on ack (plan §2c-bis step 2a) — ROB_ST_READY is gone.
    //   AMO     : at A_DONE, returning the pre-op value.
    // =====================================================================
    wire plain_done = (txn_q == T_BUSY) & txn_resolve;
    wire amo_done   = (amo_q == A_DONE);

    // LDALIGN_LATCH port to the QUEUELESS LSU (2026-09-24).
    //
    // lsu.sv:895 carries this fix; lsu_ql.sv did NOT when I wrote it, so the
    // shipped LSU drives lsu_rob_data_o from the load_aligner's LIVE
    // combinational mux + sign-extension replicate cone straight into the ROB
    // capture edge -- the exact structure lsu.sv documents as the silicon
    // high-word drop ("0xffffffff_fffff023 -> 0x00000000_fffff023", described
    // there as "the current Linux login blocker"). The load-align fix alone is
    // explicitly stated to be INSUFFICIENT: it re-routes the same single-cycle
    // replicate rather than giving the high word a SETTLED cycle.
    //
    // Fix (identical intent to lsu.sv): register the whole completion bundle
    // {complete, rob_id, data} by exactly one cycle so the ROB samples a STATIC
    // flop. NOTE this is a SILICON-only settling hazard -- zero-delay simulation
    // is value-exact and will never show it, so sim parity is expected and is
    // NOT evidence either way.
    logic                  rob_cmpl_q;
    logic [ROB_BITS-1:0]   rob_id_q;
    logic [DATA_WIDTH-1:0] rob_data_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rob_cmpl_q <= 1'b0;
            rob_id_q   <= '0;
            rob_data_q <= '0;
        end else begin
`ifdef LSU_QL_TRAPSAFE
            rob_cmpl_q <= (plain_done & ~ctx_killed_q & ~kill_now) | amo_done;
`else
            rob_cmpl_q <= plain_done | amo_done;
`endif
            rob_id_q   <= amo_done ? amo_ctx.rob_id : ctx_q.rob_id;
            rob_data_q <= amo_done ? amo_u_result
                                   : (ctx_q.is_ld ? ld_aligned : '0);
        end
    end
    assign lsu_rob_complete_o = rob_cmpl_q;
    assign lsu_rob_id_o       = rob_id_q;
    assign lsu_rob_data_o     = rob_data_q;

    // =====================================================================
    // Pipeline stall — this is the whole backpressure mechanism.
    // =====================================================================
    // MUST assert the moment the request appears in MEM, not when the FSM
    // reaches T_BUSY. T_IDLE is the cycle in which the request is ACCEPTED
    // (start_plain latches ctx_q); if MEM is allowed to advance during it, the
    // next instruction's request is dropped on the floor because start_plain is
    // then blocked by txn_q != T_IDLE. Symptom: a load silently never writes
    // back (x14=0 -> `jalr x0,x14,0` spinning at PA 0).
    assign lsu_stall_o = ((req_ld_raw | req_st_raw) & ~ld_done_here)
                       | (txn_q == T_BUSY)
                       | amo_active
                       | (req_amo_raw & ~amo_done_here);

    // Re-sourced from load_in_progress|store_in_progress|amo_active (§2d 1b).
    assign lsu_txn_busy_o = (txn_q != T_IDLE) | amo_active;
`ifdef LSU_BUSY_Q
    wire txn_busy_next = ((txn_q == T_IDLE) & start_plain) | ((txn_q == T_BUSY) & ~txn_resolve);
    wire amo_busy_next = ((amo_q == A_IDLE) & amo_start)
                       | (amo_q == A_LOAD) | (amo_q == A_COMPUTE) | (amo_q == A_STORE);
    (* keep = "true" *) logic busy_qa, busy_qb;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin busy_qa <= 1'b0; busy_qb <= 1'b0; end
        else begin
            busy_qa <= txn_busy_next | amo_busy_next;
            busy_qb <= txn_busy_next | amo_busy_next;
        end
    assign lsu_txn_busy_qa_o = busy_qa;
    assign lsu_txn_busy_qb_o = busy_qb;
`ifdef LSU_ADDR_Q
    (* keep = "true" *) logic [ADDR_WIDTH-1:0] busy_addr_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                                                        busy_addr_q <= '0;
        else if (((txn_q == T_IDLE) & start_plain) | ((amo_q == A_IDLE) & amo_start)) busy_addr_q <= mem_addr_mem_i;
    assign lsu_busy_addr_o = busy_addr_q;
`ifndef SYNTHESIS
    a_busy_addr: assert property (@(posedge clk) disable iff (!reset_n)
        (mem_read_mem_o | mem_write_mem_o) |-> (busy_addr_q == mem_addr_mem_o));
`endif
`endif
`ifndef SYNTHESIS
    a_busy_q: assert property (@(posedge clk) disable iff (!reset_n)
        (busy_qa == lsu_txn_busy_o) && (busy_qb == lsu_txn_busy_o));
`endif
`endif

    // =====================================================================
    // Load-use hazard: a dependent instruction in ID behind a load in MEM.
    // =====================================================================
    assign load_hazard_o = req_ld_raw &
                           ((rd_mem_i != 5'd0) &&
                            ((rd_mem_i == rs1_id_i) || (rd_mem_i == rs2_id_i)));

    // =====================================================================
    // Tie-offs for the queue-era ROB handshake. These all exist to coordinate
    // the store queue with ROB commit; with no queue they are constant.
    //   - ROB_ST_READY / lsu_st_comp_valid_o : stores now retire on `complete`.
    //   - lsu_st_direct_valid_o : comp_q-full deadlock escape hatch.
    //   - lsu_amo_set_store_o   : already 1'b0 in `lsu` (lsu.sv:972).
    //   - store_drained_o       : superseded by CacheCommitted (plan §2c step 4);
    //                             1 = "nothing buffered", which is always true.
    // =====================================================================
    assign lsu_st_comp_valid_o   = 1'b0;
    assign lsu_st_direct_valid_o = 1'b0;
    assign lsu_st_rob_id_o       = '0;
    assign lsu_comm_rob_id_o     = '0;
    assign lsu_rob_stall_o       = 1'b0;
    assign lsu_amo_set_store_o   = 1'b0;
    assign lsu_amo_rob_id_o      = '0;
    assign store_drained_o = 1'b1;



    // Unused in the queueless design; referenced to keep lint quiet.
    wire _unused = &{1'b0, rob_commit_valid_i, rob_commit_rob_id_i, rob_head_i,
                     rob_head_is_store_i, rob_n_i, rob_flush_rob_id_i,
                     mem_rd_mem_i, mem_err_mem_i};


`ifdef AXKU5_ILA
    // AXKU5 freeze-capture taps (debug build only). Names start ila_ for insert_ila_axku5core.tcl.
    (* mark_debug = "true" *) wire [1:0] ila_txn_q       = txn_q;
    (* mark_debug = "true" *) wire       ila_start_plain = start_plain;
    (* mark_debug = "true" *) wire       ila_trap_i      = trap_i;
    (* mark_debug = "true" *) wire       ila_rob_flush_i = rob_flush_i;
    (* mark_debug = "true" *) wire       ila_mem_write_i = mem_write_i;
    (* mark_debug = "true" *) wire       ila_mem_read_i  = mem_read_i;
    (* mark_debug = "true" *) wire       ila_ctx_is_st   = ctx_q.is_st;
    (* mark_debug = "true" *) wire       ila_ctx_is_ld   = ctx_q.is_ld;
    (* mark_debug = "true" *) wire [7:0] ila_st_bsel     = st_bsel;
    (* mark_debug = "true" *) wire       ila_mem_hold_i  = mem_hold_i;
    (* mark_debug = "true" *) wire       ila_ld_done_q   = ld_done_q;
    (* mark_debug = "true" *) wire       ila_txn_resolve = txn_resolve;
    (* mark_debug = "true" *) wire       ila_mem_err_i   = mem_err_mem_i;
`endif

endmodule
