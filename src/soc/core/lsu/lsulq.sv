///////////////////////////////////////////////////////////////////////////////
// lsulq.sv — lsu_ql + a LOAD REQUEST QUEUE (non-blocking cacheable loads)
//
// Selected in data_path.sv by +define+LSULQ (default off: lsu_ql is used).
// Same ports as lsu_ql plus four lq_* ports. lsu_ql's LSU_QL_TRAPSAFE logic is
// built in unconditionally.
//
// WHAT CHANGED vs lsu_ql
//   lsu_ql holds MEM (lsu_stall_o) until every access acks, so a load costs
//   ~4 cycles of MEM occupancy even on a D$ hit. Here an ELIGIBLE load is
//   pushed into a FIFO in its MEM cycle and MEM moves on at once; the queue
//   issues to the D$ in the background and completes into the ROB later.
//   Consumers already wait for that: a load's rd is not valid in the RST until
//   commit, the ID forwarding mux sends any load producer to the ROB path, and
//   rob_read_stall holds ID until the ROB entry is complete
//   (forwarding_unit.sv, data_path.sv rob_read_stall / rob_stall_id).
//
// ELIGIBLE (lq_en_i & mem_cacheable_i & plain load, fault-gated mem_read_i)
//   lq_en_i = satp.MODE == Bare. Then PA == VA and the D-MMU passes the LSU
//   output address through, and all load faults (misalign, bare PMA/PMP) are
//   resolved in MEM from the pipeline address before mem_read_i rises. satp can
//   only change via a CSR write, and CSR instructions wait in ID while lq_busy_o
//   (data_path.sv rob_stall_id), so an entry is always issued under the
//   translation state it was checked under.
//   Not eligible -> exactly the lsu_ql blocking path, after the queue drains:
//   stores, AMO/LR/SC, uncached/MMIO loads, any access with translation on.
//
// ORDERING (single hart)
//   The queue is FIFO and every non-queued access waits for it to drain, so
//   memory sees accesses in program order: no store can overtake an older load
//   (WAR), and a load after a store issues only after the store acked.
//
// KILL
//   trap_i (ROB + RST reset, all in-flight instructions are younger than the
//   commit point): every queued entry is dropped. An entry already on the
//   memory port keeps its request until the ack (a D$ handshake cannot be
//   abandoned) and its ROB completion is suppressed (lq_killed_q).
//   rob_flush_i without trap_i (flush_rst: branch/xRET/sfence/fence.i/satp in
//   MEM) kills NOTHING here: every queued load already left MEM, so it is
//   older than the redirecting instruction. Do not reuse kill_now for it.
//
// MEMORY PORT
//   One request at a time, as before. A queued load is presented in the cycle
//   AFTER it is started, and never in the cycle right after an ack, so the
//   request level always drops for a cycle between two accesses: that is what
//   lets data_path's dummy_ack FSM leave REQ_DONE (it otherwise waits for
//   rob_id_mem to change, which a background access does not cause).
//   lq_bg_req_o tells data_path the request is a background one, so the
//   per-access pipeline freeze (hptw_pipeline_stall) is not applied to it.
//
// KNOWN LIMITS (stage 1)
//   - Only satp=Bare loads are queued (M-mode code, boot, benchmarks). Linux /
//     xv6 user code runs with Sv39, so it still takes the blocking path.
//   - The L2-ack / give-up watchdog faults stamp the MEM-stage instruction; a
//     watchdog trip on a background load would be attributed to it. These are
//     silicon freeze escapes, not a normal-operation path.
///////////////////////////////////////////////////////////////////////////////

module lsulq #(
    parameter ADDR_WIDTH = 64,
    parameter DATA_WIDTH = 64,
    parameter ROB_BITS    = 5,
    parameter LOAD_QUEUE_DEPTH  = 4,   // load request queue depth (power of 2, >= 2)
    parameter STORE_QUEUE_DEPTH = 4    // accepted for drop-in parity; unused
) (
    input  logic                  clk,
    input  logic                  reset_n,

    // ---- MEM stage request (already fault-gated in data_path.sv) ----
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

    // ---- load request queue ----
    , input  logic                lq_en_i          // queueing allowed (stage 1: satp.MODE == Bare)
`ifdef LSULQ_SV39
    , input  logic [ADDR_WIDTH-1:0] lq_pa_i        // PHYSICAL address of the MEM load (Sv39 pre-check)
`endif
    , input  logic                mem_cacheable_i  // MEM access is to cacheable memory (PMA)
    , output logic                lq_bg_req_o      // memory-port request is a queued load
    , output logic                lq_busy_o        // queue non-empty (incl. a killed in-flight entry)
);

    localparam int LQD = LOAD_QUEUE_DEPTH;
    localparam int LQW = $clog2(LOAD_QUEUE_DEPTH);

    // =====================================================================
    // Request classification
    // =====================================================================
    // A plain (non-AMO) access present in MEM this cycle.
    wire req_ld_raw = mem_read_i  & ~is_amo_mem_i;
    wire req_st_raw = mem_write_i & ~is_amo_mem_i;
    wire req_amo_raw = is_amo_mem_i & mem_read_i;   // §3c-ter: inherit the fault gate

    // A MEM-stage load that goes to the queue instead of the blocking path.
    wire lq_eligible = req_ld_raw & lq_en_i & mem_cacheable_i;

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
    // Context latch for the BLOCKING path (as lsu_ql, LSU_QL_TRAPSAFE built in).
    // exe_mem_reg_clr is NOT gated by lsu_stall (pipeline_controller.sv), so a
    // trap mid-access clears the MEM-stage signals while this FSM still needs
    // addr/fun3/rob_id to finish and retire.
    // =====================================================================
    typedef struct packed {
        logic [ADDR_WIDTH-1:0] addr;
        logic [2:0]            fun3;
        logic [ROB_BITS-1:0]   rob_id;
        logic                  is_ld;
        logic                  is_st;
        logic [7:0]            wsel;    // last live store strobe before a kill
        logic [63:0]           wdata;   // last live store data   before a kill
    } ctx_t;

    ctx_t ctx_q;

    // =====================================================================
    // Load request queue (FIFO). Entry = what the access needs after MEM is gone.
    // =====================================================================
    typedef struct packed {
        logic [ADDR_WIDTH-1:0] addr;
        logic [2:0]            fun3;
        logic [ROB_BITS-1:0]   rob_id;
    } lq_ent_t;

    lq_ent_t           lq_mem [LQD];
    logic [LQW-1:0]    lq_head_q, lq_tail_q;
    logic [LQW:0]      lq_cnt_q;
    logic              lq_issue_q;    // head is on the memory port, waiting for its ack
    logic              lq_killed_q;   // ...and was killed by a trap: drop its completion

    wire     lq_empty = (lq_cnt_q == '0);
    wire     lq_full  = (lq_cnt_q == LQD[LQW:0]);
    lq_ent_t lq_head;
    assign   lq_head  = lq_mem[lq_head_q];

    // =====================================================================
    // Transaction FSM — blocking path, one outstanding access, MEM held
    // =====================================================================
    typedef enum logic [1:0] { T_IDLE, T_BUSY, T_DONE } tstate_t;
    tstate_t txn_q;

    // Re-trigger guard (plan §3c-bis). MEM keeps its request asserted while
    // stalled, so acceptance alone would re-issue (or re-queue) the same access.
    // Cleared when a different instruction reaches MEM, exactly like uc_done_q.
    logic                ld_done_q;
    logic [ROB_BITS-1:0] done_rob_id_q;
    // The guard applies only while MEM still holds THAT instruction. lsu_ql uses
    // ld_done_q alone, which stays set for one cycle after a different
    // instruction enters MEM; a back-to-back load is then neither started nor
    // stalled. lsu_ql survives only because the I$ stalls the pipeline every
    // other cycle (measured 2026-10-07: icache_stall is what holds MEM in that
    // cycle). With loads leaving MEM after one cycle that cover is gone.
    wire                 ld_done = ld_done_q & (mem_rob_id_mem_i == done_rob_id_q);

    // Forward-declared: driven in the AMO section (no forward reference may
    // survive to Vivado; see the VCS-XZ-FIX notes in data_path.sv).
    logic                amo_active;

    // Never start in a kill cycle (LSU_QL_TRAPSAFE): exe_mem_reg is cleared by a
    // trap or flush in the SAME edge that would latch a start.
    wire kill_now = trap_i | rob_flush_i;

    // Blocking start: only for accesses the queue does not take, and only once
    // the queue has drained (program order, see ORDERING above).
    wire start_plain = (txn_q == T_IDLE) & ~mem_hold_i & ~ld_done
                     & (req_ld_raw | req_st_raw) & ~lq_eligible
                     & lq_empty & ~amo_active & ~kill_now;
    logic ctx_killed_q;   // this transaction's instruction was flushed while in flight

    wire txn_resolve = mem_ack_mem_i | mem_err_mem_i;

    // Queue push: the MEM load is accepted and MEM may advance this cycle.
    // lq_can_take has no trap term so lsu_stall_o does not depend on trap_i.
    wire lq_can_take = lq_eligible & ~lq_full & (txn_q == T_IDLE) & ~amo_active;
    wire lq_push     = lq_can_take & ~ld_done & ~kill_now;
    // Queue issue: head goes on the port NEXT cycle. Not in the ack cycle (the
    // port is still busy) -> one request-free cycle between accesses.
    wire lq_start    = ~lq_empty & ~lq_issue_q & (txn_q == T_IDLE) & ~amo_active
                     & ~mem_hold_i & ~trap_i;
    wire lq_ack      = lq_issue_q & txn_resolve;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            txn_q          <= T_IDLE;
            ctx_q          <= '0;
            ld_done_q      <= 1'b0;
            done_rob_id_q  <= '0;
            ctx_killed_q   <= 1'b0;
        end else begin
            // Kill tracking: a trap/flush while T_BUSY squashes this transaction's ROB entry.
            // The access still completes (its request can no longer vanish), but its ROB
            // completion is dropped so it cannot land on a recycled ROB id.
            if (txn_q == T_IDLE)                  ctx_killed_q <= 1'b0;
            else if (txn_q == T_BUSY && kill_now) ctx_killed_q <= 1'b1;
            // Track the LIVE strobe/data every T_BUSY cycle until the kill edge (the MEM stage
            // is still valid during the kill cycle itself), so the request is byte-identical to
            // lsu_ql while nothing is killed and stays alive after MEM is cleared.
            if (txn_q == T_BUSY && !ctx_killed_q) begin
                ctx_q.wsel  <= st_bsel;
                ctx_q.wdata <= st_wdata_aligned;
            end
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

            // Clear the guard once a different instruction occupies MEM. Must come BEFORE
            // the push below: the push happens in the first cycle a new load is in MEM,
            // which is exactly the cycle the previous instruction's guard is cleared
            // (last nonblocking assignment wins; the other order lost the set and pushed
            // every load twice -- dv c2_rand_instr_m_1, 2026-10-07).
            if (ld_done_q && (mem_rob_id_mem_i != done_rob_id_q))
                ld_done_q <= 1'b0;

            // A queued load is "done" for MEM the moment it is pushed.
            if (lq_push) begin
                ld_done_q     <= 1'b1;
                done_rob_id_q <= mem_rob_id_mem_i;
            end

            // A flush of this access's own entry retires the guard immediately.
            if (rob_flush_i || trap_i)
                ld_done_q <= 1'b0;
        end
    end

    // ---- load queue state ----
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            lq_head_q   <= '0;
            lq_tail_q   <= '0;
            lq_cnt_q    <= '0;
            lq_issue_q  <= 1'b0;
            lq_killed_q <= 1'b0;
            for (int i = 0; i < LQD; i++) lq_mem[i] <= '0;
        end else if (trap_i) begin
            // Drop every entry. One already on the port finishes its handshake
            // (killed); if it acks in this very cycle it is simply gone.
            if (lq_issue_q && !txn_resolve) begin
                lq_tail_q   <= lq_head_q + 1'b1;
                lq_cnt_q    <= {{LQW{1'b0}}, 1'b1};
                lq_killed_q <= 1'b1;
            end else begin
                lq_head_q   <= lq_tail_q;
                lq_cnt_q    <= '0;
                lq_issue_q  <= 1'b0;
                lq_killed_q <= 1'b0;
            end
        end else begin
            if (lq_push) begin
`ifdef LSULQ_SV39
                // Queue the PHYSICAL address: data_path issues background requests with
                // D-MMU translation disabled, so the entry must not need translating again.
                lq_mem[lq_tail_q] <= '{addr: lq_pa_i, fun3: mem_fun3_mem_i,
                                       rob_id: mem_rob_id_mem_i};
`else
                lq_mem[lq_tail_q] <= '{addr: mem_addr_mem_i, fun3: mem_fun3_mem_i,
                                       rob_id: mem_rob_id_mem_i};
`endif
                lq_tail_q <= lq_tail_q + 1'b1;
            end
            if (lq_ack) begin
                lq_head_q   <= lq_head_q + 1'b1;
                lq_issue_q  <= 1'b0;
                lq_killed_q <= 1'b0;
            end else if (lq_start) begin
                lq_issue_q  <= 1'b1;
            end
            lq_cnt_q <= lq_cnt_q + {{LQW{1'b0}}, lq_push} - {{LQW{1'b0}}, lq_ack};
        end
    end

    // =====================================================================
    // AMO — amo_unit reused unchanged, plumbing re-sourced to amo_ctx
    // =====================================================================
    logic                  amo_done_q;
    logic [ROB_BITS-1:0]   amo_done_id_q;
    // F1 (perf/fetch-pipeline, merged 2026-10-13): the guard applies only while MEM still holds
    // THAT AMO. amo_done_q is cleared one edge after MEM moves on, so with ifu_v2b an SC right
    // behind its LR (back-to-back in MEM) saw the LR's flag, neither started nor stalled, and
    // left MEM unexecuted: the ROB head never completed (rv64ua lrsc / ACT Zalrsc hang).
    wire                   amo_done_here = amo_done_q & (mem_rob_id_mem_i == amo_done_id_q);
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
    // copy or every AMO writes zero.
    logic [DATA_WIDTH-1:0] amo_wdata_q;

    // An AMO also waits for the load queue to drain (program order).
    // F14 (perf/fetch-pipeline, merged 2026-10-13): never start in a trap cycle -- the A_IDLE
    // arm clears amo_killed_q, so an AMO started then would read-modify-write for a flushed op.
    wire amo_start = (amo_q == A_IDLE) & req_amo_raw & ~amo_done_here & ~trap_i
                   & ~mem_hold_i & (txn_q == T_IDLE) & lq_empty;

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

    // AMO store-back alignment, from amo_ctx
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
    // Memory request mux (AMO, queued load and blocking access are exclusive)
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
        end else if (lq_issue_q) begin
            mem_addr_mem_o  = lq_head.addr;
            mem_wdata_mem_o = '0;
            mem_fun3_mem_o  = lq_head.fun3;
            mem_read_mem_o  = 1'b1;
            mem_write_mem_o = 1'b0;
        end else if (txn_q == T_BUSY) begin
            mem_addr_mem_o  = ctx_q.addr;
            mem_wdata_mem_o = ctx_killed_q ? ctx_q.wdata : st_wdata_aligned;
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

    // After a kill the MEM stage is empty (live st_bsel = 0, the request would vanish), so a
    // killed store presents its last live strobe; otherwise exactly the lsu_ql live value.
    // A queued load drives no strobe (a store may be waiting in MEM behind it).
    assign mem_wsel_mem_o = amo_store_issue ? amo_st_bsel
                          : lq_issue_q      ? 8'h00
                          : ((txn_q == T_BUSY && ctx_killed_q && ctx_q.is_st) ? ctx_q.wsel : st_bsel);

    // =====================================================================
    // Observability aliases for the old `lsu` internal names.
    // tb_mig_top.sv probes lsu_inst.load_in_progress / store_in_progress /
    // amo_active as an "LSU busy" signal. Keep the names.
    // =====================================================================
    wire load_in_progress  = ((txn_q == T_BUSY) & ctx_q.is_ld) | lq_issue_q;
    wire store_in_progress = (txn_q == T_BUSY) & ctx_q.is_st;

    // =====================================================================
    // Load return alignment (from the queue head for a queued load)
    // =====================================================================
    logic [63:0] ld_aligned;
    load_aligner u_load_align (
        .addr        (lq_issue_q ? lq_head.addr[2:0] : ctx_q.addr[2:0]),
        .fun3        (lq_issue_q ? lq_head.fun3      : ctx_q.fun3),
        .rdata       (mem_rdata_mem_i),
        .aligned_data(ld_aligned)
    );

    // =====================================================================
    // ROB completion (single port; the three sources are mutually exclusive)
    //   Blocking : on ack; dropped if killed (stale rob_id).
    //   Queued   : on ack; dropped if killed, or if the trap lands in the ack
    //              cycle (the ROB is reset by that same edge).
    //   AMO      : at A_DONE, returning the pre-op value.
    // Registered one cycle (LDALIGN_LATCH): the ROB samples a static flop.
    // =====================================================================
    wire plain_done = (txn_q == T_BUSY) & txn_resolve;
    wire lq_done    = lq_ack & ~lq_killed_q & ~trap_i;
    wire amo_done   = (amo_q == A_DONE);

    logic                  rob_cmpl_q;
    logic [ROB_BITS-1:0]   rob_id_q;
    logic [DATA_WIDTH-1:0] rob_data_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rob_cmpl_q <= 1'b0;
            rob_id_q   <= '0;
            rob_data_q <= '0;
        end else begin
            rob_cmpl_q <= (plain_done & ~ctx_killed_q & ~kill_now) | lq_done | amo_done;
            rob_id_q   <= amo_done ? amo_ctx.rob_id
                        : lq_ack   ? lq_head.rob_id
                        :            ctx_q.rob_id;
            rob_data_q <= amo_done ? amo_u_result
                        : lq_ack   ? ld_aligned
                        : (ctx_q.is_ld ? ld_aligned : '0);
        end
    end
    assign lsu_rob_complete_o = rob_cmpl_q;
    assign lsu_rob_id_o       = rob_id_q;
    assign lsu_rob_data_o     = rob_data_q;

    // =====================================================================
    // Pipeline stall — the whole backpressure mechanism.
    // =====================================================================
    // Covers the request-ACCEPTANCE cycle (lsu_ql §2d-0) for the blocking path.
    // A queueable load stalls only while the queue cannot take it; the cycle it
    // is pushed, MEM advances.
    assign lsu_stall_o = ((req_ld_raw | req_st_raw) & ~ld_done & ~lq_can_take)
                       | (txn_q == T_BUSY)
                       | amo_active
                       | (req_amo_raw & ~amo_done_here);

`ifdef LSULQ_SV39
    // data_path lends the D-MMU to the Sv39 pre-check only while ~lsu_txn_busy. Queued but
    // not yet issued entries do not use the D-MMU or the port (lq_start waits on mem_hold_i,
    // which includes dmmu_serve_mem), so only an access ON the port counts as busy -- or a
    // queued Sv39 load would block the next load's pre-check until the queue drained.
    assign lsu_txn_busy_o = (txn_q != T_IDLE) | amo_active | lq_issue_q;
`else
    assign lsu_txn_busy_o = (txn_q != T_IDLE) | amo_active | ~lq_empty;
`endif

    assign lq_bg_req_o = lq_issue_q;
    assign lq_busy_o   = ~lq_empty;

    // =====================================================================
    // Load-use hazard: a dependent instruction in ID behind a load in MEM.
    // Kept for queued loads: after the push the ROB path (rob_read_stall)
    // holds the consumer until the completion arrives.
    // =====================================================================
    assign load_hazard_o = req_ld_raw &
                           ((rd_mem_i != 5'd0) &&
                            ((rd_mem_i == rs1_id_i) || (rd_mem_i == rs2_id_i)));

    // =====================================================================
    // Tie-offs for the queue-era ROB/store handshake (as lsu_ql).
    // =====================================================================
    assign lsu_st_comp_valid_o   = 1'b0;
    assign lsu_st_direct_valid_o = 1'b0;
    assign lsu_st_rob_id_o       = '0;
    assign lsu_comm_rob_id_o     = '0;
    assign lsu_rob_stall_o       = 1'b0;
    assign lsu_amo_set_store_o   = 1'b0;
    assign lsu_amo_rob_id_o      = '0;
    // data_path reads this as "the LSU holds no buffered access": the fence.i D$ drain
    // waits for it before flushing (a queued load issued mid-flush read stale data: dv
    // c2_rand_instr_m_1), sfence.vma waits for it, and interrupts are taken only when it
    // is high (int_store_busy). Exceptions can still trap with loads queued (kill path).
    assign store_drained_o = lq_empty;

    // Unused here; referenced to keep lint quiet.
    wire _unused = &{1'b0, rob_commit_valid_i, rob_commit_rob_id_i, rob_head_i,
                     rob_head_is_store_i, rob_n_i, rob_flush_rob_id_i,
                     mem_rd_mem_i, st_cancel_i, st_cancel_rob_id_i};

`ifdef VERILATOR
    // Sim-only: a load must never be queued twice (a duplicate re-issues and completes its
    // ROB entry twice, silently, when nothing writes memory in between).
    always_ff @(posedge clk) if (reset_n && lq_push) begin
        for (int i = 0; i < LQD; i++) begin
            if (i < int'(lq_cnt_q) && !(i == 0 && lq_killed_q)
                && lq_mem[LQW'(lq_head_q + LQW'(i))].rob_id == mem_rob_id_mem_i)
                $error("lsulq: rob_id %0d queued twice", mem_rob_id_mem_i);
        end
    end
`endif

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
    (* mark_debug = "true" *) wire [2:0] ila_lq_cnt      = lq_cnt_q[2:0];
    (* mark_debug = "true" *) wire       ila_lq_issue    = lq_issue_q;
    (* mark_debug = "true" *) wire       ila_lq_killed   = lq_killed_q;
`endif

endmodule
