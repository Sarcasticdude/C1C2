// -----------------------------------------------------
// Store Unit with Two Queues:
//   - completed_q : finished in MEM, waiting for ROB commit
//   - committed_q : committed, waiting to hit memory
//
// Assumptions:
//   - Stores are enqueued into completed_q in program order.
//   - ROB commit for stores also happens in program order.
//   - When a store commits, it always corresponds to the
//     head of completed_q.
// -----------------------------------------------------
module store_unit #(
    parameter int XLEN      = 32,
    parameter int ROB_BITS  = 6,
    parameter int DEPTH     = 8
) (
    input  logic                 clk,
    input  logic                 rst_n,

    // Global flush (mispredict/exception)
    input  logic                 flush_i,
    input  logic [ROB_BITS-1:0]  flush_rob_id_i,
    input  logic [ROB_BITS-1:0]  rob_head_i,       // ROB head pointer for circular age comparison
    input  logic [ROB_BITS:0]    rob_n_i,           // current ROB occupancy (for ghost-store detection)
    input  logic                  rob_head_is_store_i, // 1 when ROB head entry is a store not yet committed
    // Trap-only flush: clears comp_q (ghost stores after exception)
    input  logic                 trap_i,
`ifdef STORE_FAULT_CANCEL
    // Cancel a store whose MEM-stage translation/PMP check faulted after it committed
    input  logic                 st_cancel_i,
    input  logic [ROB_BITS-1:0]  st_cancel_rob_id_i,
    input  logic                 st_head_busy_i,   // comm_q head is being written (store_in_progress)
`endif

    // =================================================
    // 1) Enqueue interface (from MEM stage)
    // =================================================
    input  logic                 st_valid_i,     // new store to enqueue to completed_q
    output logic                 st_ready_o,     // completed_q can accept (not full)

    input  logic [ROB_BITS-1:0]  st_rob_id_i,
    input  logic [XLEN-1:0]      st_addr_i,
`ifdef STQ_GEN_TAG
    input  logic [2:0]           st_gen_i,        // gen of the MEM store (rob_gen_query_val)
    input  logic [2:0]           commit_gen_i,    // gen of the ROB head (commit side)
`endif
    input  logic [XLEN-1:0]      st_data_i,      // aligned store data
    input  logic [7:0]           st_bsel_i,      // byte select mask
    input  logic [2:0]           st_funct3_i,    // Added funct3 input
    // input  logic                 st_is_atomic_i, // Atomic store (should not go to memory)

    // =================================================
    // 2) Commit interface (from ROB)
    //    - We assume commit_valid_i is asserted only
    //      when the ROB is committing a *store*,
    //      and that store corresponds to the head
    //      of completed_q (program order).
    // =================================================
    input  logic                 commit_valid_i,
    input  logic [ROB_BITS-1:0]  commit_rob_id_i, // optional, for assertion only

    // =================================================
    // 3) Dequeue / issue interface (to LSU controller)
    // =================================================
    // LSU controller chooses store_unit to issue one entry
    input  logic                 st_unqueue_i,

    // Current head of committed_q (combinational)
    output logic [ROB_BITS-1:0]  st_rob_id_o,
    output logic [ROB_BITS-1:0]  st_comm_rob_id_o,
    output logic [XLEN-1:0]      st_addr_o,
    output logic [XLEN-1:0]      st_data_o,
    output logic [7:0]           st_bsel_o,
    output logic [2:0]           st_funct3_o,    // Added funct3 output
    output logic                 st_has_entry_o, // committed_q not empty

    // =================================================
    // 4) Status flags
    // =================================================
    output logic                 empty_o,   // both queues empty
    output logic                 full_o,     // completed_q full (cannot accept more)

    // =================================================
    // 5) Load-store forwarding interface (byte-level)
    // =================================================
    input  logic                 fwd_check_i,      // 1 => check for forwarding this cycle
    input  logic [XLEN-1:0]      fwd_addr_i,       // load address
    input  logic [7:0]           fwd_ld_bsel_i,    // which bytes does the load need?
    input  logic [ROB_BITS-1:0]  fwd_rob_id_i,     // ROB ID of the requesting load

    output logic                 fwd_comp_o,       // 1 => all required bytes available
    output logic                 fwd_hit_o,        // 1 => at least some bytes available
    output logic [7:0]           fwd_bsel_o,       // which bytes are being forwarded
    output logic [XLEN-1:0]      fwd_data_o,        // forwarded data (partial or complete)

    output logic                 st_rob_stall_o,
    output logic                 st_comp_has_entry_o,

    // =================================================
    // 6) AMO store enqueue interface
    // =================================================
    input  logic                 amo_st_valid_i,
    input  logic [ROB_BITS-1:0]  amo_st_rob_id_i,
    input  logic [XLEN-1:0]      amo_st_addr_i,
    input  logic [XLEN-1:0]      amo_st_data_i,
    input  logic [7:0]           amo_st_bsel_i,
    input  logic [2:0]           amo_st_funct3_i,

    // Committed queue empty (needed for AMO drain)
    output logic                 comm_empty_o
`ifdef ROBSTALL_WHY
    ,
    // Which `do_enq` gate refused the store with this rob_id (see table below).
    input  logic [ROB_BITS-1:0]  why_query_id_i,
    output logic [6:0]           st_blk_why_o
`ifdef STQTRACE
    ,input  logic                stq_pcm_i        // pipeline MEM PC == armed PC (store present)
    ,output logic [63:0]         stq_info_o       // {enq_cnt[15:0], mov_cnt[15:0], iss_cnt[15:0], flags}
    ,output logic [63:0]         stq_enq_addr_o   // last tagged ENQUEUED address
    ,output logic [63:0]         stq_iss_addr_o   // last tagged ISSUED (comm_q head) address
`endif
`endif
);

    // -----------------------------
    // Store entry type
    // -----------------------------
    typedef struct packed {
        logic [ROB_BITS-1:0] rob_id;
        logic [XLEN-1:0]     addr;       // full address (for matching)
        logic [XLEN-1:0]     data;       // aligned/shifted store data
        logic [7:0]          bsel;       // byte select - which bytes are valid
        logic [2:0]          funct3;     // funct3
        // logic                is_atomic;  // is this an atomic store?
`ifdef STQ_GEN_TAG
        logic [2:0]          gen;        // ROB generation at enqueue — kills recycled-id matches
`endif
        logic                valid;
    } st_entry_t;

    // =================================================
    // completed_q : MEM-done, waiting for ROB commit
    // =================================================
    st_entry_t                   comp_q   [DEPTH];
    st_entry_t                   comm_q_in;


    logic [$clog2(DEPTH)-1:0]    comp_head_ptr;
    logic [$clog2(DEPTH)-1:0]    comp_tail_ptr;
    logic [$clog2(DEPTH):0]      comp_count;  // 0..DEPTH

    wire comp_empty = (comp_count == 0);
    wire comp_full  = (comp_count == DEPTH);

    // =================================================
    // committed_q : committed, waiting to hit memory
    // =================================================
    st_entry_t                   comm_q   [DEPTH];

    logic [$clog2(DEPTH)-1:0]    comm_head_ptr;
    logic [$clog2(DEPTH)-1:0]    comm_tail_ptr;
    logic [$clog2(DEPTH):0]      comm_count;  // 0..DEPTH

    wire comm_empty = (comm_count == 0);
    wire comm_full  = (comm_count == DEPTH);

    // -----------------------------
    // Status
    // -----------------------------
    assign empty_o   = comp_empty && comm_empty;
    assign full_o    = comp_full;       // cannot accept new stores when completed_q full
    assign st_comp_has_entry_o = !comp_empty;
    assign comm_empty_o = comm_empty;

    // -----------------------------
    // Issue interface (from committed_q head)
    // -----------------------------

    // TODO: need to check why vivado behave stupidly with assign and work with always_comb
    // assign st_rob_id_o    = comm_q[comm_head_ptr].rob_id;
    // assign st_addr_o      = comm_q[comm_head_ptr].addr;
    // assign st_data_o      = comm_q[comm_head_ptr].data;
    // assign st_funct3_o    = comm_q[comm_head_ptr].funct3;
    // assign st_has_entry_o = !comm_empty;

    // -----------------------------------------------------------------------
    // commit_slot: CAM lookup — declared here before use in always_comb blocks.
    // -----------------------------------------------------------------------
    logic [$clog2(DEPTH)-1:0] commit_slot;
    logic                     commit_slot_found;

    always_comb begin
        // CAM result: when commit_slot_found, output its rob_id (== commit_rob_id_i == rob_head)
        // so the ROB's (lsu_st_rob_id == head) check fires correctly.
        // When not found, output all-1s (non-matching) — ROB uses lsu_st_direct_valid path.
        st_rob_id_o    = commit_slot_found ? comp_q[commit_slot].rob_id : {ROB_BITS{1'b1}};
        st_comm_rob_id_o    = comm_q[comm_head_ptr].rob_id;
        st_addr_o      = comm_q[comm_head_ptr].addr;
        st_data_o      = comm_q[comm_head_ptr].data;
        st_bsel_o      = comm_q[comm_head_ptr].bsel;
        st_funct3_o    = comm_q[comm_head_ptr].funct3;
        st_has_entry_o = !comm_empty;
    end

    // -----------------------------
    // Control conditions
    // -----------------------------
    // Enqueue to completed_q
    logic do_enq;
    logic do_commit_move;

    // Track last enqueued ROB ID to prevent duplicate enqueues
    // when pipeline stalls but st_valid_i remains high
    logic [ROB_BITS-1:0] last_enq_rob_id;
    logic                last_enq_valid;
    logic                is_duplicate;
    logic                already_in_comp_q; // full CAM scan: MEM store already in comp_q?

    // Full CAM scan: is the current MEM-stage store's rob_id already in comp_q?
    // More robust than last_enq check — handles cases where the store enqueued
    // earlier (not just the last one) and the pipeline is frozen with it at MEM.
    // IMPORTANT: only count entries in the CURRENT ROB generation (live range check)
    // to avoid ghost entries from previous generations (which wrap around and appear
    // to have large distances from head, causing false duplicate detections).
    always_comb begin
        already_in_comp_q = 1'b0;
        for (int dk = 0; dk < DEPTH; dk++) begin
            if (comp_q[dk].valid && comp_q[dk].rob_id == st_rob_id_i &&
`ifdef STQ_GEN_TAG
                (comp_q[dk].gen == st_gen_i) &&
`endif
                ({1'b0, comp_q[dk].rob_id - rob_head_i} < rob_n_i))
                already_in_comp_q = 1'b1;
        end
    end

    // Use full CAM scan for is_duplicate (subsumes last_enq check)
`ifdef ROBSTALL_INJECT_VIA_DUP
    // Validate the WHY readout chain end-to-end: force the target store to be refused through a
    // REAL gate (`is_duplicate`) rather than bypassing the gates. blk_why bit[2] must then be set
    // and readable at CSR 0x7C1. "Reads zero on silicon" was the failure mode of both dead taps,
    // so the readout path itself must be proven, not assumed.
    assign is_duplicate = already_in_comp_q | inj_orphan_kill;
`else
    assign is_duplicate = already_in_comp_q;
`endif

    // st_ready: comp has space, OR the current MEM store is already in comp_q.
    // When comp_full=1 but the frozen MEM-stage store already enqueued (pipeline
    // frozen by icache_stall or similar), don't issue lsu_stall — let pipeline advance.
    assign st_ready_o = !comp_full || already_in_comp_q;
    // Gate enqueue with ~flush_i to prevent orphaned entries from flushed instructions.
    // Also gate with ~trap_i: a trap's NBA (comp_count<=0) would be overwritten by
    // the enqueue's NBA (comp_count<=comp_count+1) since the case statement runs after
    // the trap_i block in the always_ff — last-write-wins makes the enqueue "win".
    wire flush_no_trap = flush_i & ~trap_i;

    // First-free-slot CAM: find an invalid comp_q slot for the next enqueue.
    // Using first-free-slot instead of comp_tail_ptr avoids the FIFO-tail collision
    // bug that occurs when CAM commits a non-head slot (non-FIFO pop order) and
    // the advancing comp_tail_ptr wraps into an occupied slot.
    logic [$clog2(DEPTH)-1:0] enq_slot;
    logic                     enq_slot_found;
    always_comb begin
        enq_slot       = '0;
        enq_slot_found = 1'b0;
        for (int ek = 0; ek < DEPTH; ek++) begin
            if (!comp_q[ek].valid && !enq_slot_found) begin
                enq_slot       = ek[$clog2(DEPTH)-1:0];
                enq_slot_found = 1'b1;
            end
        end
    end

    // CAM lookup always_comb (fills commit_slot / commit_slot_found declared above)
    always_comb begin
        commit_slot       = '0;
        commit_slot_found = 1'b0;
        for (int ck = 0; ck < DEPTH; ck++) begin
            if (comp_q[ck].valid && comp_q[ck].rob_id == commit_rob_id_i
`ifdef STQ_GEN_TAG
                // A STALE entry (enqueued by a FLUSHED traversal, rob_id since recycled) must
                // NOT satisfy the commit — proven on silicon (OW=0/dup=124: the ROB was
                // committing straight off the stale entry before the re-execution reached MEM,
                // whose arrival then looked like a harmless post-commit ghost). With the gen
                // gate the ROB WAITS; the live re-execution (new gen) enqueues FRESH with the
                // correct EA; commit matches the fresh entry.
                && (comp_q[ck].gen == commit_gen_i)
`endif
                ) begin
                commit_slot       = ck[$clog2(DEPTH)-1:0];
                commit_slot_found = 1'b1;
            end
        end
    end

    // Separate CAM: is the current ROB head store already in comp_q?
    // (commit_slot_found only checks commit_rob_id_i which may be stale when commit_valid_i=0)
    logic head_in_comp_q;
    always_comb begin
        head_in_comp_q = 1'b0;
        for (int hk = 0; hk < DEPTH; hk++) begin
            if (comp_q[hk].valid && comp_q[hk].rob_id == rob_head_i)
                head_in_comp_q = 1'b1;
        end
    end

    // Direct bypass: store is at MEM stage (st_valid_i=1), matches commit_rob_id_i,
    // but comp_q is FULL with younger OOO stores (so it can't enqueue normally).
    // Bypasses comp_q and goes straight to comm_q so the ROB can drain the deadlock.
    // Guard with comp_full to prevent premature bypass when comp_q has space.
    wire bypass_direct = commit_valid_i && !comm_full
                         && !commit_slot_found
                         && comp_full              // only when comp_q is full (deadlock case)
                         && st_valid_i
                         && (st_rob_id_i == commit_rob_id_i);

    // Ghost-store detection: reject enqueue if store's rob_id is outside the live ROB range.
    // After a flush, the MEM-stage pipeline register may hold a stale rob_id for 1-2 extra
    // cycles before st_valid_i de-asserts. Such ghost stores (circular distance >= rob_n_i)
    // would fill comp_q with un-committable entries → permanent deadlock.
    wire [ROB_BITS-1:0] st_rob_dist = st_rob_id_i - rob_head_i;
    wire st_in_rob = (rob_n_i > 0) && ({1'b0, st_rob_dist} < rob_n_i);

    // Gate enqueue with ~flush_i to prevent orphaned entries from flushed instructions.
    // Also gate with ~trap_i, ~bypass_direct, and st_in_rob (no ghost stores).
`ifdef ROBSTALL_INJECT_ORPHAN
    // RED GATE: deliberately drop the Nth store's comp_q enqueue while its ROB entry stays
    // live. That is exactly the orphan the `do_enq` gating can produce (ghost-store guard,
    // false duplicate, trap-cycle collision). The ROB head must then wedge forever and the
    // classifier must report code 2. If it reports anything else, the classifier is wrong.
    // Count store ARRIVALS at MEM (rising edge of st_valid_i), not successful enqueues —
    // counting do_enq would freeze the counter the moment the kill engages, turning a
    // single-store orphan into a permanent block-everything.
    logic [31:0] inj_st_cnt_q;
    logic        inj_st_val_q;
    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n) begin
            inj_st_cnt_q <= '0;
            inj_st_val_q <= 1'b0;
        end else begin
            inj_st_val_q <= st_valid_i;
            if (st_valid_i && !inj_st_val_q) begin
                inj_st_cnt_q <= inj_st_cnt_q + 32'd1;
                $display("[INJ] store arrival #%0d rob_id=%0d do_enq=%b", inj_st_cnt_q+1, st_rob_id_i, do_enq);
            end
            if (inj_orphan_kill) $display("[INJ] *** KILL *** store rob_id=%0d orphaned", st_rob_id_i);
        end
    // MEASURED 2026-08-05: a ONE-CYCLE do_enq suppression is self-healing — the store sits at
    // MEM with st_valid_i held and simply re-presents next cycle (trace byte-identical to clean).
    // So a true orphan requires the gate to hold for the store's ENTIRE MEM residence. That also
    // narrows the real suspects: a 1-cycle `trap_i` collision CANNOT orphan a store; only a
    // persistent gate can (`is_duplicate` false-positive, or `!st_in_rob`).
    // Latch the kill on the target store's arrival and hold it until that store leaves MEM.
    logic inj_kill_arm_q;
    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n)                                                      inj_kill_arm_q <= 1'b0;
        else if ((inj_st_cnt_q == 32'd10) && st_valid_i && !inj_st_val_q) inj_kill_arm_q <= 1'b1;
        else if (!st_valid_i)                                            inj_kill_arm_q <= 1'b0;
    wire inj_orphan_kill = inj_kill_arm_q
                        || ((inj_st_cnt_q == 32'd10) && st_valid_i && !inj_st_val_q);
`else
    wire inj_orphan_kill = 1'b0;
`endif
    assign do_enq = (!inj_orphan_kill) &&
                   ((st_valid_i && !comp_full && !(comp_empty & do_commit_move) && !is_duplicate && !flush_no_trap && !trap_i && !bypass_direct && st_in_rob) ||
                    (amo_st_valid_i && !comp_full && !flush_no_trap && !trap_i));

`ifdef ROBSTALL_WHY
    // ============ WHY WAS THIS STORE REFUSED comp_q ENTRY? ============
    // `do_enq` has five independent gates that each DROP a store silently — nothing retries it,
    // because st_ready_o backpressures only on comp_full. If the store's ROB entry is still live,
    // it becomes an orphan the ROB can never retire (rob.sv classifier code 2).
    //
    // Direct-mapped by rob_id, so at wedge time the stuck ROB head index selects exactly the
    // record for the offending store. No stickiness needed: while the head is wedged it cannot
    // move, so nothing overwrites its entry.
    //   [0] comp_full   [1] comp_empty & do_commit_move   [2] is_duplicate
    //   [3] flush_no_trap   [4] trap_i   [5] bypass_direct   [6] !st_in_rob (ghost-store guard)
    logic [6:0] blk_why_q [2**ROB_BITS];
    wire st_blocked = st_valid_i && !do_enq;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (int b = 0; b < (2**ROB_BITS); b++) blk_why_q[b] <= '0;
        end else if (st_blocked) begin
            blk_why_q[st_rob_id_i] <= { ~st_in_rob, bypass_direct, trap_i, flush_no_trap,
                                        is_duplicate, (comp_empty & do_commit_move), comp_full };
`ifdef ROBSTALL_WHY_TRACE
            $display("[WHY] rob_id=%0d why=%b (bit6=!st_in_rob 5=bypass 4=trap 3=flush 2=dup 1=cemove 0=full)",
                     st_rob_id_i, { ~st_in_rob, bypass_direct, trap_i, flush_no_trap,
                                    is_duplicate, (comp_empty & do_commit_move), comp_full });
`endif
        end
    end
    assign st_blk_why_o = blk_why_q[why_query_id_i];
`endif

    // Select between normal store and AMO store data for enqueue
    logic [ROB_BITS-1:0] enq_rob_id;
    logic [XLEN-1:0]     enq_addr;
    logic [XLEN-1:0]     enq_data;
    logic [7:0]           enq_bsel;
    logic [2:0]           enq_funct3;

    always_comb begin
        if (amo_st_valid_i) begin
            enq_rob_id = amo_st_rob_id_i;
            enq_addr   = amo_st_addr_i;
            enq_data   = amo_st_data_i;
            enq_bsel   = amo_st_bsel_i;
            enq_funct3 = amo_st_funct3_i;
        end else begin
            enq_rob_id = st_rob_id_i;
            enq_addr   = st_addr_i;
            enq_data   = st_data_i;
            enq_bsel   = st_bsel_i;
            enq_funct3 = st_funct3_i;
        end
    end


`ifdef STORE_FAULT_CANCEL
    // STORE_FAULT_CANCEL (2026-09-14): a store COMMITS before its MEM-stage pre-check (DMMU
    // translation + PMP) finishes (see data_path DFAULT_DEFER_EPC: gating that commit starves
    // the page walker). When the pre-check then reports a store page/access fault, the trap is
    // delivered with the store's PC, but its entry was already in comm_q, which traps never
    // flush: it later drained to the untranslated PA, and until then loads FORWARDED its data
    // (ACT sv39_mstatus_mxr_Smode: faulting `sw a2` -> later `lw` read a2=0x820, Sail
    // 0xbeefcaf2; probe: no D$ write, value from the stale comm_q entry). While the faulting
    // store is held in MEM nothing younger can commit, so it is the comm_q TAIL (or is being
    // pushed this cycle). Drop it, unless it is the head already being written.
    logic                cxl_pend_q;
    logic [ROB_BITS-1:0] cxl_pend_id_q;
    wire                 cxl_act  = st_cancel_i | cxl_pend_q;
    wire [ROB_BITS-1:0]  cxl_id   = st_cancel_i ? st_cancel_rob_id_i : cxl_pend_id_q;
    wire [$clog2(DEPTH)-1:0] comm_tail_last = comm_tail_ptr - 1'b1;
    wire                 cxl_push = cxl_act && do_commit_move && (comm_q_in.rob_id == cxl_id);
    wire                 cxl_tail = cxl_act && !do_commit_move && !comm_empty
                                    && comm_q[comm_tail_last].valid && (comm_q[comm_tail_last].rob_id == cxl_id)
                                    && !((comm_tail_last == comm_head_ptr) && (st_head_busy_i || do_issue));
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)                  begin cxl_pend_q <= 1'b0; cxl_pend_id_q <= '0; end
        else if (cxl_push || cxl_tail) cxl_pend_q <= 1'b0;              // done
        else if (trap_i)               cxl_pend_q <= 1'b0;              // the store commits before its trap; give up
        else if (st_cancel_i)        begin cxl_pend_q <= 1'b1; cxl_pend_id_q <= st_cancel_rob_id_i; end
    end
`endif

    // Move a comp_q entry (by CAM match) or bypass via direct commit
    assign do_commit_move = commit_valid_i && !comm_full
                            && (commit_slot_found || bypass_direct);
    assign st_rob_stall_o = commit_valid_i && comm_full;
    // Issue (pop) from committed_q
    logic do_issue;
    assign do_issue = st_unqueue_i && !comm_empty;


    // Use CAM-found slot data when available; otherwise use the incoming store
    // (bypass_direct path: comp_q is full/mismatched, store goes directly from MEM).
    assign comm_q_in.rob_id = commit_slot_found ? comp_q[commit_slot].rob_id : enq_rob_id;
    assign comm_q_in.addr   = commit_slot_found ? comp_q[commit_slot].addr   : enq_addr  ;
    assign comm_q_in.data   = commit_slot_found ? comp_q[commit_slot].data   : enq_data  ;
    assign comm_q_in.bsel   = commit_slot_found ? comp_q[commit_slot].bsel   : enq_bsel  ;
`ifdef STQ_GEN_TAG
    assign comm_q_in.gen    = commit_slot_found ? comp_q[commit_slot].gen    : st_gen_i  ;
`endif
    assign comm_q_in.funct3 = commit_slot_found ? comp_q[commit_slot].funct3 : enq_funct3;
    // assign comm_q_in.is_atomic = comp_empty ? st_is_atomic_i : comp_q[comp_head_ptr].is_atomic;
    assign comm_q_in.valid  = 1'b1;

    // -----------------------------
    // Selective flush: identify comp_q entries younger than flush point
    // An entry's rob_id R is younger than flush_rob_id F (relative to ROB head H)
    // when (R - H) > (F - H), using unsigned modular arithmetic.
    // Since comp_q is in program order, flushed entries are contiguous at the tail.
    // -----------------------------
    logic [DEPTH-1:0] comp_flush_mask;
    logic [$clog2(DEPTH):0] comp_flush_count;

    always_comb begin
        comp_flush_count = '0;
        for (int f = 0; f < DEPTH; f++) begin
            // Check if this slot is a valid comp_q entry AND younger than flush point
            if (comp_q[f].valid &&
                ((comp_q[f].rob_id - rob_head_i) > (flush_rob_id_i - rob_head_i))) begin
                comp_flush_mask[f] = 1'b1;
                comp_flush_count = comp_flush_count + 1;
            end else begin
                comp_flush_mask[f] = 1'b0;
            end
        end
    end

    // -----------------------------
    // Sequential logic
    // -----------------------------
    integer i;
    `ifdef tracer
    logic assert_fail_dbg;
    logic [4:0] comp_q_head_rob_id;
    always_comb comp_q_head_rob_id = comp_q[comp_head_ptr].rob_id;
    `endif
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset pointers and counts
            comp_head_ptr <= '0;
            comp_tail_ptr <= '0;
            comp_count    <= '0;

            comm_head_ptr <= '0;
            comm_tail_ptr <= '0;
            comm_count    <= '0;

            // Reset duplicate tracking
            last_enq_rob_id <= '0;
            last_enq_valid  <= 1'b0;
            `ifdef tracer
            assert_fail_dbg <= 1'b0;
            `endif
            // Optional: clear contents for debug sanity
            for (i = 0; i < DEPTH; i++) begin
                comp_q[i] <= '{
                    rob_id: '0,
                    addr  : '0,
                    data  : '0,
                    bsel  : '0,
                    funct3: '0,
                    // is_atomic: '0,
`ifdef STQ_GEN_TAG
                    gen   : '0,
`endif
                    valid : '0
                
                };
                comm_q[i] <= '{
                    rob_id: '0,
                    addr  : '0,
                    data  : '0,
                    bsel  : '0,
                    funct3: '0,
                    // is_atomic: '0,
`ifdef STQ_GEN_TAG
                    gen   : '0,
`endif
                    valid : '0

                };
            end
        end else begin

            // =========================================
            // Update duplicate tracking
            // =========================================
            if (trap_i) begin
                // On exception commit (trap): flush speculative (comp_q) stores.
                // Between exception_mem and trap, wrong-path stores can enter
                // comp_q. By trap time all valid pre-exception stores are already
                // in comm_q, so it is safe to reset comp_q here.
                // NOTE: do NOT flush on branch-misprediction flush_i alone —
                // valid stores before the mispredicted branch may still be in comp_q.
                comp_head_ptr <= '0;
                comp_tail_ptr <= '0;
                comp_count    <= '0;
                for (i = 0; i < DEPTH; i++)
                    comp_q[i].valid <= 1'b0;
                last_enq_valid <= 1'b0;
            end else if (flush_i) begin
                // On branch-misprediction flush: clear duplicate tracking.
                // Selective comp_q cleanup is done AFTER the case statements below
                // (last-write-wins) to correctly combine with a simultaneous commit.
                last_enq_valid <= 1'b0;
            end else if (amo_st_valid_i) begin
                // AMO stores use their own enqueue path, no duplicate tracking needed
                last_enq_valid <= 1'b0;
            end else if (do_enq || bypass_direct) begin
                // Store enqueued to comp_q, OR committed directly via bypass.
                // Either way, record the ROB ID to prevent duplicate enqueue.
                last_enq_rob_id <= st_rob_id_i;
                last_enq_valid  <= 1'b1;
            end else if (st_valid_i && (st_rob_id_i != last_enq_rob_id)) begin
                // New store arrived (different ROB ID), allow it to enqueue
                last_enq_valid <= 1'b0;
            end

            // =========================================
            // 1) completed_q: enqueue + pop-on-commit
            //    controlled by (do_commit_move, do_enq)
            // =========================================
`ifdef STQ_DUP_OVERWRITE
            // =========================================================================
            // THE FIX (2026-08-06, traversal theory PROVEN on silicon 82/82/82/82):
            // a flushed traversal's STALE comp_q entry survives; the corrected
            // re-execution is REFUSED as `is_duplicate`; the STALE entry commits and
            // writes the WRONG slot. Remedy: when the MEM-stage store re-arrives and
            // CAMs as a duplicate, OVERWRITE the existing entry's payload with the
            // CURRENT (latest, architecturally-correct) EA/data. The last execution
            // wins — matching in-order semantics. rob_id/valid unchanged (identity
            // kept, so commit CAM still matches). Skipped on the same cycle the slot
            // commit-moves (payload already leaving; next boot's judge will show if
            // that residual window matters).
            // =========================================================================
            // v2 (21:58): guards DROPPED to the raw CAM match. Gen-tag run proved the store is
            // never re-inserted (same gen at commit) — the dup events are REPLAYS of the one
            // live entry, and the old guards (st_in_rob/flush/trap) were true at replay
            // presentation cycles, blocking all 124 overwrite opportunities (OW=0). The CAM
            // already distance-guards, and a post-commit ghost cannot match (entry moved).
            if (st_valid_i && is_duplicate) begin
                for (int dw = 0; dw < DEPTH; dw++) begin
                    if (comp_q[dw].valid && comp_q[dw].rob_id == st_rob_id_i &&
                        ({1'b0, comp_q[dw].rob_id - rob_head_i} < rob_n_i) &&
                        !(do_commit_move && commit_slot_found && (commit_slot == $clog2(DEPTH)'(dw)))) begin
                        comp_q[dw].addr   <= enq_addr;
                        comp_q[dw].data   <= enq_data;
                        comp_q[dw].bsel   <= enq_bsel;
                        comp_q[dw].funct3 <= enq_funct3;
                    end
                end
            end
`endif
            unique case ({do_commit_move, do_enq})

            // 00: nothing
            2'b00: ;

            // 01: only enqueue into completed_q
            2'b01: begin
                comp_q[enq_slot] <= '{  // first-free-slot, not FIFO tail (avoids collision)
                rob_id: enq_rob_id,
                addr  : enq_addr,
                data  : enq_data,
                bsel  : enq_bsel,
                funct3: enq_funct3,
`ifdef STQ_GEN_TAG
                gen   : st_gen_i,
`endif
                valid : 1'b1
                };
                comp_tail_ptr <= comp_tail_ptr + 1'b1;  // kept for forwarding heuristic
                comp_count    <= comp_count + 1'b1;
            end

            // 10: only commit (CAM dequeue or bypass — comp_q untouched for bypass)
            2'b10: begin
                if (commit_slot_found) begin
                    comp_q[commit_slot].valid <= 1'b0;
                    comp_count                <= comp_count - 1'b1;
                end
                // bypass_direct: comp_q unchanged; comm_q push is handled by committed_q case
            end

            // 11: enqueue + commit in same cycle
            2'b11: begin
                // enqueue new completed entry at first free slot
                comp_q[enq_slot] <= '{  // first-free-slot, not FIFO tail (avoids collision)
                rob_id: enq_rob_id,
                addr  : enq_addr,
                data  : enq_data,
                bsel  : enq_bsel,
                funct3: enq_funct3,
`ifdef STQ_GEN_TAG
                gen   : st_gen_i,
`endif
                valid : 1'b1
                };
                comp_tail_ptr <= comp_tail_ptr + 1'b1;  // kept for forwarding heuristic

                if (commit_slot_found) begin
                    // CAM-matched dequeue: clear the specific slot
                    comp_q[commit_slot].valid <= 1'b0;
                    // comp_count: +1 (enqueue) -1 (commit) = unchanged
                end else begin
                    // bypass_direct commit: comp_q not popped, only enqueued
                    comp_count <= comp_count + 1'b1;
                end
            end

            endcase


            // =========================================
            // 2) committed_q: push-on-commit + issue
            //    controlled by (do_commit_move, do_issue)
            // =========================================
            unique case ({do_commit_move, do_issue})

            // 00: nothing
            2'b00: ;

            // 01: only issue from committed_q
            2'b01: begin
                comm_head_ptr               <= comm_head_ptr + 1'b1;
                comm_q[comm_head_ptr].valid <= 1'b0;
                comm_count                  <= comm_count - 1'b1;
            end

            // 10: only push new committed entry
            2'b10: begin
                `ifdef tracer
                    // Assert: commit_slot should hold commit_rob_id_i
                    assert(!commit_slot_found || commit_rob_id_i == comp_q[commit_slot].rob_id) 
                        assert_fail_dbg <= 1'b0;
                    else begin
                        assert_fail_dbg <= 1'b1;
                        $error("assertion got triggered at time = %t", $time);
                        // Optional: $fatal(1); // Stop simulation immediately if you want
                    end
                    `endif
                // if (!comm_q_in.is_atomic) begin
                    comm_q[comm_tail_ptr] <= comm_q_in;
                    comm_tail_ptr         <= comm_tail_ptr + 1'b1;
                    comm_count            <= comm_count + 1'b1;
                // end
            end

            // 11: commit + issue same cycle -> depth unchanged
            2'b11: begin
                // if (!comm_q_in.is_atomic) begin
                    // push new committed entry at tail
                    comm_q[comm_tail_ptr] <= comm_q_in;
                    comm_tail_ptr         <= comm_tail_ptr + 1'b1;
                    // comm_count unchanged (push 1, pop 1)
                // end else begin
                    // atomic: no push, only issue (pop)
                    // comm_count            <= comm_count - 1'b1;
                // end

                // issue from head
                comm_head_ptr               <= comm_head_ptr + 1'b1;
                comm_q[comm_head_ptr].valid <= 1'b0;

                // comm_count unchanged
            end

            endcase

`ifdef STORE_FAULT_CANCEL
            // =========================================
            // 2b) STORE_FAULT_CANCEL: drop a committed store whose translation faulted
            // =========================================
            if (cxl_push) begin
                // it committed this very cycle: undo the push (tail slot not advanced, not valid)
                comm_q[comm_tail_ptr].valid <= 1'b0;
                comm_tail_ptr               <= comm_tail_ptr;
                comm_count                  <= do_issue ? comm_count - 1'b1 : comm_count;
            end else if (cxl_tail) begin
                comm_q[comm_tail_last].valid <= 1'b0;
                comm_tail_ptr                <= comm_tail_last;
                comm_count                   <= comm_count - 1'b1;
            end
`endif

            // =========================================
            // 3) Selective comp_q flush on branch mispredict
            //    This runs AFTER the case statements so it has
            //    last-write-wins priority for comp_tail_ptr and
            //    comp_count, correctly combining with a simultaneous
            //    do_commit_move (which only touches comp_head_ptr).
            // =========================================
            if (flush_no_trap && |comp_flush_count) begin
                for (i = 0; i < DEPTH; i++)
                    if (comp_flush_mask[i])
                        comp_q[i].valid <= 1'b0;
                // Commit (2'b10 case) may have decremented comp_count by 1 —
                // combine that with the flush-count decrement.
                // comp_tail_ptr is no longer used for writes (first-free-slot),
                // so we don't need to roll it back on flush.
                if (do_commit_move && !comp_empty) begin
                    comp_count <= comp_count - comp_flush_count - 1;
                end else begin
                    comp_count <= comp_count - comp_flush_count;
                end
            end
        end
    end

    // =================================================
    // Forwarding logic: search comp_q and comm_q
    // =================================================

    genvar j;
    logic comp_addr_match   [DEPTH];
    logic comm_addr_match   [DEPTH];
    logic [7:0] fwd_bsel_comp;
    logic [7:0] fwd_bsel_comm;
    logic [XLEN-1:0] fwd_data_comp;
    logic [XLEN-1:0] fwd_data_comm;

    generate 
        for(j = 0; j < DEPTH; j = j + 1) begin : GEN_FWD_MATCH
            // completed_q address match
            assign comp_addr_match[j] = (comp_q[j].addr[XLEN-1:3] == fwd_addr_i[XLEN-1:3]) & comp_q[j].valid;

            // committed_q address match
            assign comm_addr_match[j] = (comm_q[j].addr[XLEN-1:3] == fwd_addr_i[XLEN-1:3]) & comm_q[j].valid;
        end
    endgenerate 


    // data forwarding - byte by byte
    // comp_q uses first-free-slot (not FIFO tail), so comp_tail_ptr no longer tracks
    // the actual write positions. Scan ALL DEPTH entries and pick the youngest matching
    // store (max ROB-distance from head = most recently dispatched = highest priority).
    // comm_q is still FIFO so comm_tail_ptr-based chain remains valid.
    logic [ROB_BITS-1:0] fwd_comp_best_dist_b [8]; // per-byte best distance tracker
    logic [XLEN-1:0]     fwd_comp_best_data;        // accumulated per-byte result
    logic [ROB_BITS-1:0] fwd_comp_dist_tmp;         // per-iteration scratch
    logic [7:0]          fwd_comp_found_b;           // per-byte: found at least one match

    // Per-byte forwarding: for each byte, find the youngest comp_q entry
    // (highest ROB-distance from head) that covers that byte at the matching address.
    // AGE CHECK: only forward from stores that are OLDER than the requesting load
    // (store.rob_id < load.rob_id in circular sense, i.e., lower distance from head).
    // Without this, a younger-than-load store in comp_q could incorrectly supply data
    // to an older load, violating RISC-V memory ordering.
    // GHOST CHECK: also exclude entries outside current ROB live range.
    always_comb begin : FWD_COMP_SCAN
        fwd_comp_dist_tmp  = '0;
        fwd_comp_best_data = '0;
        fwd_comp_found_b   = '0;
        for (int bk = 0; bk < 8; bk++)
            fwd_comp_best_dist_b[bk] = '0;
        for (int jf = 0; jf < DEPTH; jf++) begin
            // store_dist < load_dist ensures store is OLDER than load in program order
            // ghost check: store_dist < rob_n_i ensures it's a live ROB entry (not ghost)
            if (comp_addr_match[jf]) begin
                fwd_comp_dist_tmp = comp_q[jf].rob_id - rob_head_i;
                if (({1'b0, fwd_comp_dist_tmp} < rob_n_i) &&               // live range
                    (fwd_comp_dist_tmp < (fwd_rob_id_i - rob_head_i))) begin // older than load
                    for (int bk = 0; bk < 8; bk++) begin
                        if (comp_q[jf].bsel[bk]) begin
                            if (!fwd_comp_found_b[bk] || fwd_comp_dist_tmp >= fwd_comp_best_dist_b[bk]) begin
                                fwd_comp_best_dist_b[bk]         = fwd_comp_dist_tmp;
                                fwd_comp_best_data[bk*8+7 -: 8]  = comp_q[jf].data[bk*8+7 -: 8];
                                fwd_comp_found_b[bk]              = 1'b1;
                            end
                        end
                    end
                end
            end
        end
        fwd_data_comp = fwd_comp_best_data;
    end

    genvar k;
    generate
        for (k = 0; k < 8; k = k + 1) begin : GEN_FWD_BSEL
            // committed_q byte select for forwarding (still FIFO-ordered, tail ptr valid)
            assign fwd_data_comm[k*8+7: k*8]   = comm_addr_match[(comm_tail_ptr-1) % DEPTH] & comm_q[(comm_tail_ptr-1) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-1) % DEPTH].data[k*8+7: k*8] :
                                                 comm_addr_match[(comm_tail_ptr-2) % DEPTH] & comm_q[(comm_tail_ptr-2) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-2) % DEPTH].data[k*8+7: k*8] :
                                                 comm_addr_match[(comm_tail_ptr-3) % DEPTH] & comm_q[(comm_tail_ptr-3) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-3) % DEPTH].data[k*8+7: k*8] :
                                                 comm_addr_match[(comm_tail_ptr-4) % DEPTH] & comm_q[(comm_tail_ptr-4) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-4) % DEPTH].data[k*8+7: k*8] :
                                                 comm_addr_match[(comm_tail_ptr-5) % DEPTH] & comm_q[(comm_tail_ptr-5) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-5) % DEPTH].data[k*8+7: k*8] :
                                                 comm_addr_match[(comm_tail_ptr-6) % DEPTH] & comm_q[(comm_tail_ptr-6) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-6) % DEPTH].data[k*8+7: k*8] :
                                                 comm_addr_match[(comm_tail_ptr-7) % DEPTH] & comm_q[(comm_tail_ptr-7) % DEPTH].bsel[k] ? comm_q[(comm_tail_ptr-7) % DEPTH].data[k*8+7: k*8] :
                                                                                                                      comm_q[comm_tail_ptr].data[k*8+7: k*8] ;
        end
    endgenerate

    // Byte select for completed_q    // Final Selection of Bytes from Completed or Committed Queues
    assign fwd_data_o[7:0]   = fwd_bsel_comp[0] ? fwd_data_comp[7:0]   :   fwd_data_comm[7:0];
    assign fwd_data_o[15:8]  = fwd_bsel_comp[1] ? fwd_data_comp[15:8]  :  fwd_data_comm[15:8];
    assign fwd_data_o[23:16] = fwd_bsel_comp[2] ? fwd_data_comp[23:16] : fwd_data_comm[23:16];
    assign fwd_data_o[31:24] = fwd_bsel_comp[3] ? fwd_data_comp[31:24] : fwd_data_comm[31:24];
    assign fwd_data_o[39:32] = fwd_bsel_comp[4] ? fwd_data_comp[39:32] : fwd_data_comm[39:32];
    assign fwd_data_o[47:40] = fwd_bsel_comp[5] ? fwd_data_comp[47:40] : fwd_data_comm[47:40];
    assign fwd_data_o[55:48] = fwd_bsel_comp[6] ? fwd_data_comp[55:48] : fwd_data_comm[55:48];
    assign fwd_data_o[63:56] = fwd_bsel_comp[7] ? fwd_data_comp[63:56] : fwd_data_comm[63:56];


    // Byte select signals — parameterized, works for any DEPTH.
    // Only include comp_q entries that are live (in current ROB range) AND
    // older than the requesting load (store_dist < load_dist from head).
    logic [7:0] fwd_bsel_comp_bits [DEPTH];
    logic [7:0] fwd_bsel_comm_bits [DEPTH];
    genvar bk;
    generate
        for (bk = 0; bk < DEPTH; bk++) begin : GEN_FWD_BSEL_BITS
            wire [ROB_BITS-1:0] bk_store_dist = comp_q[bk].rob_id - rob_head_i;
            wire bk_live     = {1'b0, bk_store_dist} < rob_n_i;
            wire bk_older    = bk_store_dist < (fwd_rob_id_i - rob_head_i);
            assign fwd_bsel_comp_bits[bk] = ({8{comp_addr_match[bk]}} & comp_q[bk].bsel) &
                                            {8{bk_live & bk_older}};
            assign fwd_bsel_comm_bits[bk] = {8{comm_addr_match[bk]}} & comm_q[bk].bsel;
        end
    endgenerate

    always_comb begin
        fwd_bsel_comp = '0;
        fwd_bsel_comm = '0;
        for (int bi = 0; bi < DEPTH; bi++) begin
            fwd_bsel_comp = fwd_bsel_comp | fwd_bsel_comp_bits[bi];
            fwd_bsel_comm = fwd_bsel_comm | fwd_bsel_comm_bits[bi];
        end
    end
    assign fwd_bsel_o      = (fwd_bsel_comp | fwd_bsel_comm);
    assign fwd_hit_o       = |fwd_bsel_o;
    assign fwd_comp_o      = ((fwd_bsel_comp | fwd_bsel_comm) & fwd_ld_bsel_i) == fwd_ld_bsel_i;



    // dumping for debugging 
    `ifdef tracer
    genvar n;
        generate 
            for(n = 0; n < DEPTH; n = n + 1) begin : GEN_DUMP_STORE
            logic [ROB_BITS-1:0] comp_rob_id;
            logic [XLEN-1:0]     comp_addr;       // full address (for matching)
            logic [XLEN-1:0]     comp_data;       // aligned/shifted store data
            logic [7:0]          comp_bsel;       // byte select - which bytes are valid
            logic                comp_valid;
            logic [ROB_BITS-1:0] comm_rob_id;
            logic [XLEN-1:0]     comm_addr;       // full address (for matching)
            logic [XLEN-1:0]     comm_data;       // aligned/shifted store data
            logic [7:0]          comm_bsel;       // byte select - which bytes are valid
            logic                comm_valid;
            wire compq_match, commq_match;
            
            assign compq_match = comp_addr_match[n];
            assign commq_match = comm_addr_match[n];
            assign comp_addr    = comp_q[n].addr;
            assign comp_data    = comp_q[n].data;
            assign comp_bsel    = comp_q[n].bsel;
            assign comp_rob_id  = comp_q[n].rob_id;
            assign comp_valid   = comp_q[n].valid;

            assign comm_addr    = comm_q[n].addr;
            assign comm_data    = comm_q[n].data;
            assign comm_bsel    = comm_q[n].bsel;
            assign comm_rob_id  = comm_q[n].rob_id;
            assign comm_valid   = comm_q[n].valid;


            end
        endgenerate
        logic [ROB_BITS-1:0] comm_q_in_rob_id;
        logic [XLEN-1:0]     comm_q_in_addr;       // full address (for matching)
        logic [XLEN-1:0]     comm_q_in_data;       // aligned/shifted store data
        logic [7:0]          comm_q_in_bsel;       // byte select - which bytes are valid
        logic                comm_q_in_valid;

        assign comm_q_in_rob_id    = comm_q_in.rob_id;
        assign comm_q_in_addr    = comm_q_in.addr;
        assign comm_q_in_data    = comm_q_in.data;
        assign comm_q_in_bsel  = comm_q_in.bsel;
        assign comm_q_in_valid   = comm_q_in.valid;
    `endif
        

`ifdef STQTRACE
    // =================================================================================
    // STQTRACE (2026-08-06): alias-free store-queue lifecycle tracker for the ARMED PC.
    // The PC-mode STWATCH readings were CROSS-INSTRUCTION ALIASING (pipeline PC paired
    // with the QUEUE-issued address, lsu.sv:604+). This tracker tags the armed store AT
    // ENQUEUE (pipeline-side identity, no aliasing) and follows the tag through
    // comp_q -> comm_q -> issue, latching the address at each hop.
    //   enq_cnt==mov_cnt==iss_cnt and iss_addr==enq_addr==fp-136  -> queue delivered
    //     correctly => the loss is in the CACHE WRITE/ack beyond the LSU.
    //   mov_cnt < enq_cnt  -> lost at the comp_q->comm_q move.
    //   iss_cnt < mov_cnt  -> lost in comm_q (never issued).
    //   iss_addr != enq_addr -> queue CORRUPTED the address between hops.
    // =================================================================================
    logic tag_comp [DEPTH-1:0];
    logic tag_comm [DEPTH-1:0];
    logic [15:0] stq_enq_cnt_q, stq_mov_cnt_q, stq_iss_cnt_q, stq_dup_cnt_q;
    logic [15:0] stq_ow_cnt_q;
    logic [63:0] stq_enq_addr_q, stq_iss_addr_q, stq_mvd_addr_q, stq_ow_addr_q;
    always_ff @(posedge clk or negedge rst_n) begin
      if (!rst_n) begin
        for (int i = 0; i < DEPTH; i++) begin tag_comp[i] <= 1'b0; tag_comm[i] <= 1'b0; end
        stq_enq_cnt_q <= '0; stq_mov_cnt_q <= '0; stq_iss_cnt_q <= '0; stq_dup_cnt_q <= '0;
        stq_ow_cnt_q <= '0;
        stq_enq_addr_q <= '0; stq_iss_addr_q <= '0; stq_mvd_addr_q <= '0; stq_ow_addr_q <= '0;
      end else begin
        if (trap_i) begin
          for (int i = 0; i < DEPTH; i++) tag_comp[i] <= 1'b0;  // comp_q is trap-flushed
        end else if (do_enq && stq_pcm_i) begin
          tag_comp[enq_slot] <= 1'b1;
          stq_enq_cnt_q      <= stq_enq_cnt_q + 16'd1;
          stq_enq_addr_q     <= enq_addr;
        end
        if (st_valid_i && is_duplicate && stq_pcm_i) begin
          // v4: single-driver OW witness (v3's counter was MULTI-DRIVEN across two always_ff
          // blocks — silently tolerated by --Wno-MULTIDRIVEN, synthesis let the reset driver
          // win, OW read 0 regardless of the fix). Mirrors the fix's outer condition; with the
          // fix overwriting unconditionally on that condition, ow_addr = the value it wrote.
          stq_ow_cnt_q  <= stq_ow_cnt_q + 16'd1;
          stq_ow_addr_q <= enq_addr;
        end
        if (st_valid_i && stq_pcm_i && is_duplicate && !do_enq) begin
          // v2: the armed store's RE-enqueue was REFUSED as duplicate — the traversal-theory
          // signature (a prior traversal's entry, possibly stale, already owns the rob_id slot).
          stq_dup_cnt_q <= stq_dup_cnt_q + 16'd1;
        end
        if (do_commit_move) begin
          if (commit_slot_found) begin
            tag_comm[comm_tail_ptr] <= tag_comp[commit_slot];
            tag_comp[commit_slot]   <= 1'b0;
            if (tag_comp[commit_slot]) begin
              stq_mov_cnt_q  <= stq_mov_cnt_q + 16'd1;
              stq_mvd_addr_q <= comp_q[commit_slot].addr;  // the entry that ACTUALLY moves at commit
            end
          end else begin
            tag_comm[comm_tail_ptr] <= (bypass_direct && stq_pcm_i);
            if (bypass_direct && stq_pcm_i) stq_mov_cnt_q <= stq_mov_cnt_q + 16'd1;
          end
        end
        if (do_issue) begin
          if (tag_comm[comm_head_ptr]) begin
            stq_iss_cnt_q  <= stq_iss_cnt_q + 16'd1;
            stq_iss_addr_q <= comm_q[comm_head_ptr].addr;
          end
          tag_comm[comm_head_ptr] <= 1'b0;
        end
      end
    end
    assign stq_info_o     = {stq_enq_cnt_q, stq_mov_cnt_q, stq_ow_cnt_q, stq_dup_cnt_q};  // v3: iss->OW
    assign stq_enq_addr_o = stq_ow_addr_q;  // v3: 0x7D4 = last OVERWRITE-written addr (0 = never fired)
    assign stq_iss_addr_o = stq_mvd_addr_q;  // v2: 0x7D5 now = the COMMIT-MOVED entry's address
`endif

endmodule


