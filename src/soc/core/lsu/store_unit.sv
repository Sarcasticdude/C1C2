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
`ifdef STQ_ROBUST
    // EXACT liveness for the store at MEM: the ROB reports whether (rob_id, carried gen) is
    // still the instance occupying that slot. Replaces the modular-distance guess
    //   st_in_rob = (rob_n_i>0) && (st_rob_dist < rob_n_i)
    // which cannot tell a genuine post-flush ghost from a live store whose entry was
    // wrongly popped -- the ambiguity that loses the store.
    input  logic                  st_alive_i,
    input  logic [`ROB_GEN_W-1:0] st_rgen_i,      // CARRIED gen of the store at MEM
    input  logic [`ROB_GEN_W-1:0] commit_rgen_i,  // CARRIED gen of the instance at the ROB head
`endif
    // Trap-only flush: clears comp_q (ghost stores after exception)
    input  logic                 trap_i,
`ifdef STORE_FAULT_CANCEL
    // Cancel a store whose MEM-stage translation/PMP check faulted after it committed
    input  logic                 st_cancel_i,
    input  logic [ROB_BITS-1:0]  st_cancel_rob_id_i,
`ifdef STQ_ROBUST
    // CARRIED generation of the faulting store. rob_id alone recycles every 2**ROB_BITS
    // instructions, and this cancel is LATCHED until it finds a match -- so without the
    // generation it can cancel a DIFFERENT, legitimate, already-committed store that merely
    // reuses the id. Same failure class as the g6 store loss.
    input  logic [`ROB_GEN_W-1:0] st_cancel_rgen_i,
`endif
    input  logic                 st_head_busy_i,   // comm_q head is being written (store_in_progress)
`endif

    // =================================================
    // 1) Enqueue interface (from MEM stage)
    // =================================================
    input  logic                 st_valid_i,     // new store to enqueue to completed_q
    output logic                 st_ready_o,     // completed_q can accept (not full)

    input  logic [ROB_BITS-1:0]  st_rob_id_i,
    input  logic [XLEN-1:0]      st_addr_i,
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
`ifdef STDBG
    ,output logic [63:0]         stq_acct_a_o   // {presented, enqueued}
    ,output logic [63:0]         stq_acct_b_o   // {issued, ORPHANS}
    ,output logic [63:0]         stq_acct_w_o   // last do_enq refusal reason bits
`ifdef STDBG
    ,output logic [63:0]         orph_a_o       // {gate0 comp_full, gate1 cemove}
    ,output logic [63:0]         orph_b_o       // {gate2 is_duplicate, gate3 flush_no_trap}
    ,output logic [63:0]         orph_c_o       // {gate4 trap_i, gate5 bypass_direct}
    ,output logic [63:0]         orph_d_o       // {gate6 !st_in_rob, no-reason}
    ,output logic [63:0]         orph_e_o       // {dup_all, dupfalse}
    ,output logic [63:0]         orph_f_o       // last false-dup: incoming addr
    ,output logic [63:0]         orph_g_o       // last false-dup: matched entry addr
    ,output logic [63:0]         orph_h_o       // last false-dup meta + last orphan why/rid
`endif
`ifdef STDBG
    ,output logic [63:0]         rpd_y_o   // {sentinel-alias events, alias with a live store at MEM}
`endif
`endif
`ifdef STDBG
    ,output logic [63:0]         stv_b2_o  // {stale comp_q entry cycles, commit-CAM addr mismatch}
    ,output logic [63:0]         stv_c2_o  // {raw rob_id match, raw match against a STALE entry}
    ,output logic [63:0]         stv_d2_o  // {commit-CAM hits, released-while-refused}
    ,output logic [63:0]         stv_e2_o  // {orphan age 0, orphan age 1}
    ,output logic [63:0]         stv_f2_o  // {orphan age >=2, sameID_newADDR}
    ,output logic [63:0]         stv_h2_o  // {enq via AMO, DOUBLE enqueue}
    ,output logic [63:0]         stv_i2_o  // {comp_q entries killed by flush, --}
    ,output logic [63:0]         stv_g2_o  // ORPHAN-qualified first snapshot
`endif
`ifdef STQACC
    // Address-keyed store-queue accounting (diagnostic). Tells, for ONE physical
    // address, whether its store was pushed into comm_q, whether it drained, and
    // whether a STORE_FAULT_CANCEL deleted it.
    ,input  logic [63:0]         stqa_addr_i
    ,output logic [63:0]         stqa_cnt_o   // {push[15:0], issue[15:0], cxl[15:0], fullstall[15:0]}
`endif
`ifdef STDBG
    ,
    // Which `do_enq` gate refused the store with this rob_id (see table below).
    input  logic [ROB_BITS-1:0]  why_query_id_i,
    output logic [6:0]           st_blk_why_o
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
`ifdef STQ_ROBUST
        logic [`ROB_GEN_W-1:0] rgen;  // CARRIED generation (STQ_GEN_TAG's is QUERIED at MEM)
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
    // st_comp_has_entry_o is assigned BELOW, after commit_slot_found is declared
    // (Vivado 2018.2 rejects the forward reference that Verilator accepts).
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

`ifdef STQ_COMPVALID_FIX
    // STQ_COMPVALID_FIX (2026-09-17). `st_rob_id_o` below uses {ROB_BITS{1'b1}} as a
    // "non-matching" sentinel when the committing store is NOT in comp_q. With ROB64 unset,
    // ROB_BITS=5, so that sentinel is 31 -- a PERFECTLY VALID rob_id, and a head value the ROB
    // reaches once every 32 commits. The ROB's commit test is
    //     (lsu_st_rob_id == head) && lsu_st_comp_valid
    // and lsu_st_comp_valid was merely `!comp_empty`, true whenever ANY unrelated store sits in
    // the queue. So with head==31 and the head store NOT enqueued, both terms are true and the
    // ROB commits/pops a store that never entered comp_q. That store is still at MEM; next cycle
    // its rob_id is outside the live window, do_enq refuses it as a ghost (g6), and it is lost
    // with no trap. Measured: POP{cmplONLY}=0 (every commit via st_match), WB{hitsSTORE}=0,
    // nearFlush=0, and g6 refusals FLAT (191,870/191,947/196,023) while errors went 1480/232/0.
    // Fix: qualify with the CAM result, so the signal means "the committing store IS in the
    // queue" rather than "the queue is non-empty". Sole consumer is the ROB commit check
    // (lsu.sv:522 -> rob.sv:390); traced, nothing else reads it.
    assign st_comp_has_entry_o = !comp_empty && commit_slot_found;
`else
    assign st_comp_has_entry_o = !comp_empty;
`endif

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
`ifdef STDBG
    // STQ_ORPHDBG (2026-09-17): STQ_DUP_ADDR did NOT fix the defect (290 -> 290 on silicon),
    // so the refusing gate must be MEASURED rather than inferred. CSR 0xdca (WHY) cannot do
    // it: it latches the last refusal of ANY kind and reads 0x4 even in ZERO-orphan runs.
    // These are qualified on the ORPHAN EVENT itself (acct_gone && !acct_seen_q), using the
    // existing per-rob_id blk_why_q table so the reason belongs to THAT store.
    logic [XLEN-1:0]     dup_hit_addr;   // address of the comp_q entry that matched
    logic [7:0]          dup_hit_bsel;
    logic [ROB_BITS-1:0] dup_hit_rid;
    logic [ROB_BITS-1:0] dup_hit_dist;   // rob_id - rob_head at the match (live-range input)
`endif

    // Full CAM scan: is the current MEM-stage store's rob_id already in comp_q?
    // More robust than last_enq check — handles cases where the store enqueued
    // earlier (not just the last one) and the pipeline is frozen with it at MEM.
    // IMPORTANT: only count entries in the CURRENT ROB generation (live range check)
    // to avoid ghost entries from previous generations (which wrap around and appear
    // to have large distances from head, causing false duplicate detections).
    always_comb begin
        already_in_comp_q = 1'b0;
`ifdef STDBG
        dup_hit_addr = '0; dup_hit_bsel = '0; dup_hit_rid = '0; dup_hit_dist = '0;
`endif
        for (int dk = 0; dk < DEPTH; dk++) begin
            if (comp_q[dk].valid && comp_q[dk].rob_id == st_rob_id_i &&
`ifdef STQ_ROBUST
                (comp_q[dk].rgen == st_rgen_i) &&
`endif
                ({1'b0, comp_q[dk].rob_id - rob_head_i} < rob_n_i)) begin
                already_in_comp_q = 1'b1;
`ifdef STDBG
                // capture the entry that matched, so a FALSE duplicate (different
                // address) can be distinguished from a genuine re-presentation, and so
                // the live-range term can be checked against what it actually saw.
                dup_hit_addr = comp_q[dk].addr;
                dup_hit_bsel = comp_q[dk].bsel;
                dup_hit_rid  = comp_q[dk].rob_id;
                dup_hit_dist = comp_q[dk].rob_id - rob_head_i;
`endif
            end
        end
    end

    // Use full CAM scan for is_duplicate (subsumes last_enq check)
    assign is_duplicate = already_in_comp_q;

    // st_ready: comp has space, OR the current MEM store is already in comp_q.
    // When comp_full=1 but the frozen MEM-stage store already enqueued (pipeline
    // frozen by icache_stall or similar), don't issue lsu_stall — let pipeline advance.
`ifdef STQ_ROBUST
    // A refused store must NOT be released. Previously st_ready_o reported only comp_full,
    // so 13 of the 14 conditions between MEM and the queue dropped the store while telling
    // MEM "accepted". Now MEM advances only when the store is captured, legitimately
    // discarded, or PROVABLY dead (its ROB slot was reallocated -- exact via the carried gen).
    // REVERTED to a commit-INDEPENDENT form (2026-09-18). Referencing do_enq here created a
    // real combinational loop, caught by Vivado DRC LUTLP-1 (33 LUTs):
    //   st_ready_o -> lsu_st_direct_valid (= ... && !st_ready) -> rob commit -> commit_valid_i
    //   -> bypass_direct -> do_enq -> st_ready_o
    // Everything on the right-hand side below is independent of commit, so no loop. This is
    // also sufficient: of the gates that block do_enq while comp_q is NOT full, is_duplicate
    // and bypass_direct mean the store is already captured, !st_alive means it is dead, and
    // (comp_empty & do_commit_move) measured ZERO orphans on silicon. The premature pop --
    // not the backpressure -- is what loses the store, and the commit-CAM generation gate
    // is what prevents that.
    // DRC LUTLP-1 (2026-09-19): flush_no_trap and trap_i were REMOVED from this expression.
    // They closed a 22-27 LUT combinational loop:
    //   st_ready_o -> lsu_stall_o -> pipeline enables (if_id_reg_en) -> trap evaluation
    //   (mstatus, priv_lvl, flush_prev) -> trap_i / flush_no_trap -> st_ready_o
    // out_fix3 did NOT show this loop only because its liveness interface was disconnected,
    // pinning st_alive_i at 0 so `| !st_alive_i` made the whole expression a constant 1 and
    // synthesis folded it away. With the fix actually wired, the loop is real.
    // Dropping them is safe because !st_alive_i already covers the case: a trapped or flushed
    // store has its ROB entry invalidated, so rb_live_o goes false and the store is released.
    // Worst case is one extra stall cycle between the trap and the entry clearing -- never a
    // deadlock, because the ROB entry cannot stay valid across a flush.
    assign st_ready_o = !comp_full | already_in_comp_q
                      | !st_alive_i;
`else
    assign st_ready_o = !comp_full || already_in_comp_q;
`endif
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
`ifdef STQ_ROBUST
                // THE fix: a STALE entry carries an OLDER instance's generation, so it can no
                // longer satisfy the commit of a recycled rob_id. Without this the ROB pops on
                // someone else's entry and the real store dies at MEM.
                && (comp_q[ck].rgen == commit_rgen_i)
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
`ifdef STQ_ROBUST
    wire st_in_rob = st_alive_i;      // exact: slot still holds THIS instance
`else
    wire st_in_rob = (rob_n_i > 0) && ({1'b0, st_rob_dist} < rob_n_i);
`endif

    // Gate enqueue with ~flush_i to prevent orphaned entries from flushed instructions.
    // Also gate with ~trap_i, ~bypass_direct, and st_in_rob (no ghost stores).
    wire inj_orphan_kill = 1'b0;
    assign do_enq = (!inj_orphan_kill) &&
                   ((st_valid_i && !comp_full && !(comp_empty & do_commit_move) && !is_duplicate && !flush_no_trap && !trap_i && !bypass_direct && st_in_rob) ||
                    (amo_st_valid_i && !comp_full && !flush_no_trap && !trap_i));

`ifdef STDBG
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
    logic do_issue;
    logic                cxl_pend_q;
    logic [ROB_BITS-1:0] cxl_pend_id_q;
    wire                 cxl_act  = st_cancel_i | cxl_pend_q;
    wire [ROB_BITS-1:0]  cxl_id   = st_cancel_i ? st_cancel_rob_id_i : cxl_pend_id_q;
    wire [$clog2(DEPTH)-1:0] comm_tail_last = comm_tail_ptr - 1'b1;
`ifdef STQ_ROBUST
    // (rob_id, rgen) identifies the INSTANCE. Matching on rob_id alone let a latched cancel
    // delete an innocent committed store that reused the id -- measured on silicon as
    // copy_to_user losing the tail of the first cache line of every newly faulted page.
    logic [`ROB_GEN_W-1:0] cxl_pend_gen_q;
    wire [`ROB_GEN_W-1:0]  cxl_gen = st_cancel_i ? st_cancel_rgen_i : cxl_pend_gen_q;
    wire                 cxl_push = cxl_act && do_commit_move && (comm_q_in.rob_id == cxl_id)
                                    && (comm_q_in.rgen == cxl_gen);
    wire                 cxl_tail = cxl_act && !do_commit_move && !comm_empty
                                    && comm_q[comm_tail_last].valid && (comm_q[comm_tail_last].rob_id == cxl_id)
                                    && (comm_q[comm_tail_last].rgen == cxl_gen)
                                    && !((comm_tail_last == comm_head_ptr) && (st_head_busy_i || do_issue));
`else
    wire                 cxl_push = cxl_act && do_commit_move && (comm_q_in.rob_id == cxl_id);
    wire                 cxl_tail = cxl_act && !do_commit_move && !comm_empty
                                    && comm_q[comm_tail_last].valid && (comm_q[comm_tail_last].rob_id == cxl_id)
                                    && !((comm_tail_last == comm_head_ptr) && (st_head_busy_i || do_issue));
`endif
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)                  begin cxl_pend_q <= 1'b0; cxl_pend_id_q <= '0;
`ifdef STQ_ROBUST
                                           cxl_pend_gen_q <= '0;
`endif
                                     end
        else if (cxl_push || cxl_tail) cxl_pend_q <= 1'b0;              // done
        else if (trap_i)               cxl_pend_q <= 1'b0;              // the store commits before its trap; give up
        else if (st_cancel_i)        begin cxl_pend_q <= 1'b1; cxl_pend_id_q <= st_cancel_rob_id_i;
`ifdef STQ_ROBUST
                                           cxl_pend_gen_q <= st_cancel_rgen_i;
`endif
                                     end
    end

`ifdef STQACC
    // push  : this store entered comm_q            (do_commit_move with matching addr)
    // issue : this store left comm_q to the cache  (do_issue  with matching addr)
    // cxl   : this store was DELETED from comm_q by the fault-cancel logic
    // fullstall: comm_q refused a commit this cycle (any address)
    logic [15:0] sa_push_q, sa_iss_q, sa_cxl_q, sa_fs_q;
    logic [63:0] sa_prev_q;
    wire         sa_armed  = (stqa_addr_i != 64'd0);
    wire         sa_rearm  = (stqa_addr_i != sa_prev_q);
    wire         sa_push_h = sa_armed && do_commit_move && (comm_q_in.addr == stqa_addr_i);
    wire         sa_iss_h  = sa_armed && do_issue && comm_q[comm_head_ptr].valid
                             && (comm_q[comm_head_ptr].addr == stqa_addr_i);
`ifdef STORE_FAULT_CANCEL
    wire         sa_cxl_h  = sa_armed && ((cxl_push && (comm_q_in.addr == stqa_addr_i))
                             || (cxl_tail && comm_q[comm_tail_last].valid
                                 && (comm_q[comm_tail_last].addr == stqa_addr_i)));
`else
    wire         sa_cxl_h  = 1'b0;
`endif
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sa_push_q<='0; sa_iss_q<='0; sa_cxl_q<='0; sa_fs_q<='0; sa_prev_q<='0;
        end else if (sa_rearm) begin
            sa_prev_q <= stqa_addr_i;
            sa_push_q <= {15'd0, sa_push_h}; sa_iss_q <= {15'd0, sa_iss_h};
            sa_cxl_q  <= {15'd0, sa_cxl_h};  sa_fs_q  <= '0;
        end else begin
            if (sa_push_h)                    sa_push_q <= sa_push_q + 16'd1;
            if (sa_iss_h)                     sa_iss_q  <= sa_iss_q  + 16'd1;
            if (sa_cxl_h)                     sa_cxl_q  <= sa_cxl_q  + 16'd1;
            if (commit_valid_i && comm_full)  sa_fs_q   <= sa_fs_q   + 16'd1;
        end
    end
    assign stqa_cnt_o = {sa_push_q, sa_iss_q, sa_cxl_q, sa_fs_q};
`endif

`ifdef STDBG
    // GLOBAL store accounting (synthesisable, readable as CSRs / over JTAG).
    // No address arming: catches EVERY lost store, not only a guessed address.
    //   presented : a valid store at MEM (rising edge of a new rob_id)
    //   enqueued  : it entered comp_q, or took the direct bypass
    //   issued    : it left comm_q toward the D-cache
    //   orphan    : it left MEM having NEVER enqueued  <-- the lost-store event
    // presented > enqueued  -> lost at do_enq  (blk_why names the gate)
    // enqueued  > issued    -> lost inside the store queue
    logic [31:0] acct_pres_q, acct_enq_q, acct_iss_q, acct_orph_q;
    logic [31:0] acct_byp_q;   // comm_q pushes that BYPASSED comp_q (counted separately)
`ifdef STDBG
    logic [31:0] orph_gate_q [0:6];   // orphans attributed per do_enq gate
    logic [31:0] orph_nogate_q;       // orphans with NO recorded reason
    logic [6:0]  orph_why_last_q;     // last orphan's reason bits
    logic [ROB_BITS-1:0] orph_rid_last_q;
    logic [31:0] dupfalse_q;          // duplicate matches with a DIFFERENT address
    logic [31:0] dup_all_q;           // all duplicate matches
    logic [XLEN-1:0] dupf_inaddr_q, dupf_hitaddr_q;
    logic [63:0] dupf_meta_q;
`endif
    logic        acct_vd_q, acct_seen_q;
    logic [ROB_BITS-1:0] acct_id_q;
    logic [6:0]  acct_why_q;
    wire         acct_new = st_valid_i && (!acct_vd_q || acct_id_q != st_rob_id_i);
    wire         acct_gone= acct_vd_q && (!st_valid_i || acct_id_q != st_rob_id_i);
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acct_pres_q<='0; acct_enq_q<='0; acct_iss_q<='0; acct_orph_q<='0; acct_byp_q<='0;
`ifdef STDBG
                for (int g = 0; g < 7; g++) orph_gate_q[g] <= '0;
                orph_nogate_q<='0; orph_why_last_q<='0; orph_rid_last_q<='0;
                dupfalse_q<='0; dup_all_q<='0;
                dupf_inaddr_q<='0; dupf_hitaddr_q<='0; dupf_meta_q<='0;
`endif
            acct_vd_q<=1'b0; acct_seen_q<=1'b0; acct_id_q<='0; acct_why_q<='0;
        end else begin
            acct_vd_q <= st_valid_i; acct_id_q <= st_rob_id_i;
            if (acct_new)                       acct_pres_q <= acct_pres_q + 32'd1;
            // FIX 2026-09-18: count the REAL comp_q push only. `comp_q[enq_slot] <= ...`
            // happens solely in the do_enq arms (2'b01 / 2'b11); the 2'b10 bypass arm leaves
            // comp_q untouched and pushes comm_q instead. Counting `do_enq || bypass_direct`
            // conflated two different destinations and inflated "enqueued" vs "presented".
            if (do_enq)                         acct_enq_q  <= acct_enq_q  + 32'd1;
            if (bypass_direct)                  acct_byp_q  <= acct_byp_q  + 32'd1;
            if (do_issue)                       acct_iss_q  <= acct_iss_q  + 32'd1;
            if (acct_new)                       acct_seen_q <= (do_enq | bypass_direct);
            else if (st_valid_i && (do_enq | bypass_direct)) acct_seen_q <= 1'b1;
            if (st_valid_i && !do_enq && !bypass_direct)
                acct_why_q <= {~st_in_rob, bypass_direct, trap_i, flush_no_trap,
                               is_duplicate, (comp_empty & do_commit_move), comp_full};
            if (acct_gone && !acct_seen_q)      acct_orph_q <= acct_orph_q + 32'd1;
`ifdef STDBG
            // PER-GATE ORPHAN ATTRIBUTION. blk_why_q is direct-mapped by rob_id, so
            // blk_why_q[acct_id_q] is the reason recorded for THIS store, not a global
            // last-value. Counting only on the orphan event gives the true distribution.
            if (acct_gone && !acct_seen_q) begin
                for (int g = 0; g < 7; g++)
                    if (blk_why_q[acct_id_q][g]) orph_gate_q[g] <= orph_gate_q[g] + 32'd1;
                if (blk_why_q[acct_id_q] == 7'd0) orph_nogate_q <= orph_nogate_q + 32'd1;
                orph_why_last_q <= blk_why_q[acct_id_q];
                orph_rid_last_q <= acct_id_q;
            end
            // FALSE-DUPLICATE COUNTER: a duplicate match whose ADDRESS DIFFERS cannot be a
            // genuine re-presentation of the same store. Counted on the CURRENT design, so
            // it tests the mechanism directly instead of via the fix.
            if (st_valid_i && already_in_comp_q) begin
                dup_all_q <= dup_all_q + 32'd1;
                if (dup_hit_addr != st_addr_i) begin
                    dupfalse_q     <= dupfalse_q + 32'd1;
                    dupf_inaddr_q  <= st_addr_i;
                    dupf_hitaddr_q <= dup_hit_addr;
                    // width-exact 64: 8 pad + 8 + 8 + 4x8 + 8
                    dupf_meta_q    <= {8'd0, st_bsel_i, dup_hit_bsel,
                                       {(8-ROB_BITS){1'b0}}, st_rob_id_i,
                                       {(8-ROB_BITS){1'b0}}, dup_hit_rid,
                                       {(8-ROB_BITS){1'b0}}, dup_hit_dist,
                                       {(8-ROB_BITS){1'b0}}, rob_head_i,
                                       {(8-(ROB_BITS+1)){1'b0}}, rob_n_i};
                end
            end
`endif
        end
    end
`ifdef STDBG_SIM
    // Print the raw counters at end of sim: does the comm_q pop count match the number
    // of stores the program executed?  presented / enqueued / issued must all agree.
    final $display("[STQ_ACCT] presented=%0d enqueued=%0d issued=%0d orphans=%0d",
                   acct_pres_q, acct_enq_q, acct_iss_q, acct_orph_q);
    final $display("[STQ_ACCT] bypass_direct(comm_q, not comp_q)=%0d", acct_byp_q);
`endif
    assign stq_acct_a_o = {acct_pres_q, acct_enq_q};    // CSR 0xdc8
    assign stq_acct_b_o = {acct_iss_q, acct_orph_q};    // CSR 0xdc9  <- orphans in low half
    assign stq_acct_w_o = {acct_byp_q, 25'd0, acct_why_q};   // {bypass count, --, last why}          // CSR 0xdca  <- last refusal reason
`ifdef STDBG
    assign orph_a_o = {orph_gate_q[0], orph_gate_q[1]};
    assign orph_b_o = {orph_gate_q[2], orph_gate_q[3]};
    assign orph_c_o = {orph_gate_q[4], orph_gate_q[5]};
    assign orph_d_o = {orph_gate_q[6], orph_nogate_q};
    assign orph_e_o = {dup_all_q,      dupfalse_q};
    assign orph_f_o = dupf_inaddr_q;
    assign orph_g_o = dupf_hitaddr_q;
    // width-exact 64: 32 + 17 + 7 + (8-ROB_BITS) + ROB_BITS = 64
    assign orph_h_o = {dupf_meta_q[31:0], 17'd0, orph_why_last_q, {(8-ROB_BITS){1'b0}}, orph_rid_last_q};
`endif
`endif

`ifdef STQ_HOLE_PROBE
    // SIM-ONLY reachability probe. Asks ONLY: is the drop window ever entered?
    // A store commits from the ROB before it leaves MEM. If it is still waiting at MEM
    // (st_valid_i) when its commit arrives, it is not yet in comp_q (commit_slot_found=0).
    // bypass_direct only rescues that case when comp_q is FULL, so with space available
    // NEITHER path takes the store and it is silently lost. Count every entry into that
    // window; also count how often do_enq refuses a valid store for each gate.
    integer hole_cnt, hole_shown, refuse_dup, refuse_inrob, refuse_full, refuse_cmove;
    initial begin hole_cnt=0; hole_shown=0; refuse_dup=0; refuse_inrob=0; refuse_full=0; refuse_cmove=0; end
    wire stq_hole = commit_valid_i && st_valid_i && (st_rob_id_i == commit_rob_id_i)
                    && !commit_slot_found && !comp_full && !comm_full;
    always_ff @(posedge clk) if (rst_n) begin
        if (stq_hole) begin
            hole_cnt <= hole_cnt + 1;
            if (hole_shown < 8) begin
                hole_shown <= hole_shown + 1;
                $display("[STQ_HOLE] t=%0t rob_id=%0d addr=%h do_enq=%b st_in_rob=%b dup=%b comp_cnt=%0d",
                         $time, st_rob_id_i, st_addr_i, do_enq, st_in_rob, is_duplicate, comp_count);
            end
        end
        if (st_valid_i && !do_enq && !bypass_direct) begin
            if (is_duplicate) refuse_dup   <= refuse_dup   + 1;
            if (!st_in_rob)   refuse_inrob <= refuse_inrob + 1;
            if (comp_full)    refuse_full  <= refuse_full  + 1;
            if (comp_empty && do_commit_move) refuse_cmove <= refuse_cmove + 1;
        end
    end
    // THE REAL EVENT: a store that leaves MEM having NEVER enqueued. A refusal that lasts
    // one cycle is self-healing (the store re-presents); only a refusal that persists for the
    // store's ENTIRE MEM residence loses it. Track per-store: did do_enq/bypass ever fire
    // while this rob_id was at MEM? On the falling edge of st_valid_i, if not -> ORPHAN.
    logic st_val_d; logic [ROB_BITS-1:0] st_id_d; logic enq_seen_q;
    logic [6:0] last_why_q;
    integer orphan_cnt;
    initial orphan_cnt = 0;
    always_ff @(posedge clk) if (rst_n) begin
        st_val_d <= st_valid_i; st_id_d <= st_rob_id_i;
        if (st_valid_i && (!st_val_d || st_id_d != st_rob_id_i)) begin
            enq_seen_q <= (do_enq | bypass_direct);            // new store arriving at MEM
            last_why_q <= {~st_in_rob, bypass_direct, trap_i, flush_no_trap, is_duplicate,
                           (comp_empty & do_commit_move), comp_full};
        end else if (st_valid_i) begin
            if (do_enq | bypass_direct) enq_seen_q <= 1'b1;
            if (!do_enq && !bypass_direct)
                last_why_q <= {~st_in_rob, bypass_direct, trap_i, flush_no_trap, is_duplicate,
                               (comp_empty & do_commit_move), comp_full};
        end
        // store just left MEM
        if (st_val_d && (!st_valid_i || st_id_d != st_rob_id_i) && !enq_seen_q) begin
            orphan_cnt <= orphan_cnt + 1;
            if (orphan_cnt < 10)
                $display("[STQ_ORPHAN] t=%0t rob_id=%0d LEFT MEM WITHOUT ENQUEUE why={!in_rob=%b byp=%b trap=%b flush=%b dup=%b cmove=%b full=%b}",
                         $time, st_id_d, last_why_q[6], last_why_q[5], last_why_q[4],
                         last_why_q[3], last_why_q[2], last_why_q[1], last_why_q[0]);
        end
    end
    final $display("[STQ_HOLE] SUMMARY window=%0d ORPHANS=%0d | refuse: dup=%0d !in_rob=%0d comp_full=%0d cmove=%0d",
                   hole_cnt, orphan_cnt, refuse_dup, refuse_inrob, refuse_full, refuse_cmove);
`endif

`ifdef SFC_COV
    // SIM-ONLY coverage for the STORE_FAULT_CANCEL hazard investigation.
    // cxl_pend_q is sticky: set by st_cancel_i, cleared only by a match or by trap_i.
    // If it is ever set WITHOUT a trap following, it survives to match a LATER store
    // that merely reuses the same rob_id (ROB_BITS=5 -> ids wrap every 32) and deletes
    // that innocent store from comm_q. Count each stage of that sequence.
    int sfc_cancel_n, sfc_push_n, sfc_tail_n, sfc_trapclr_n, sfc_pend_max, sfc_pend_len;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sfc_cancel_n<=0; sfc_push_n<=0; sfc_tail_n<=0; sfc_trapclr_n<=0;
            sfc_pend_max<=0; sfc_pend_len<=0;
        end else begin
            if (st_cancel_i) begin
                sfc_cancel_n <= sfc_cancel_n + 1;
                $display("[SFC] t=%0t st_cancel_i rob_id=%0d comm_count=%0d comm_empty=%0b",
                         $time, st_cancel_rob_id_i, comm_count, comm_empty);
            end
            if (cxl_push) begin
                sfc_push_n <= sfc_push_n + 1;
                $display("[SFC] t=%0t cxl_push  id=%0d (dropped at commit)", $time, cxl_id);
            end
            if (cxl_tail) begin
                sfc_tail_n <= sfc_tail_n + 1;
                $display("[SFC] t=%0t cxl_TAIL  id=%0d addr=%h data=%h pend_age=%0d comm_count=%0d",
                         $time, cxl_id, comm_q[comm_tail_last].addr,
                         comm_q[comm_tail_last].data, sfc_pend_len, comm_count);
            end
            if (trap_i && cxl_pend_q) begin
                sfc_trapclr_n <= sfc_trapclr_n + 1;
            end
            // how long a pending cancel survives -- a long-lived one is the hazard
            if (cxl_pend_q && !(cxl_push || cxl_tail || trap_i)) begin
                sfc_pend_len <= sfc_pend_len + 1;
                if (sfc_pend_len + 1 > sfc_pend_max) sfc_pend_max <= sfc_pend_len + 1;
            end else if (cxl_push || cxl_tail || trap_i) begin
                sfc_pend_len <= 0;
            end
        end
    end
    final $display("[SFC] SUMMARY cancels=%0d cxl_push=%0d cxl_TAIL=%0d trap_cleared=%0d longest_pending=%0d cycles",
                   sfc_cancel_n, sfc_push_n, sfc_tail_n, sfc_trapclr_n, sfc_pend_max);
`endif
`endif

    // Move a comp_q entry (by CAM match) or bypass via direct commit
    assign do_commit_move = commit_valid_i && !comm_full
                            && (commit_slot_found || bypass_direct);
    assign st_rob_stall_o = commit_valid_i && comm_full;
    // Issue (pop) from committed_q
    assign do_issue = st_unqueue_i && !comm_empty;


    // Use CAM-found slot data when available; otherwise use the incoming store
    // (bypass_direct path: comp_q is full/mismatched, store goes directly from MEM).
    assign comm_q_in.rob_id = commit_slot_found ? comp_q[commit_slot].rob_id : enq_rob_id;
    assign comm_q_in.addr   = commit_slot_found ? comp_q[commit_slot].addr   : enq_addr  ;
    assign comm_q_in.data   = commit_slot_found ? comp_q[commit_slot].data   : enq_data  ;
    assign comm_q_in.bsel   = commit_slot_found ? comp_q[commit_slot].bsel   : enq_bsel  ;
`ifdef STQ_ROBUST
    assign comm_q_in.rgen   = commit_slot_found ? comp_q[commit_slot].rgen   : st_rgen_i ;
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
`ifdef STQ_ROBUST
                    rgen  : '0,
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
`ifdef STQ_ROBUST
                    rgen  : '0,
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
`ifdef STQ_ROBUST
                rgen  : st_rgen_i,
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
`ifdef STQ_ROBUST
                rgen  : st_rgen_i,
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
        



`ifdef STDBG
    // Positive evidence that the aliasing condition is REAL and tracks the defect, so a
    // clean run is not merely "the bug went away". Counted regardless of the fix.
    wire cv_alias = commit_valid_i && !commit_slot_found && !comp_empty
                    && (commit_rob_id_i == {ROB_BITS{1'b1}});
    // ...and the subset where a store is actually sitting at MEM with that rob_id --
    // the case that loses data.
    wire cv_alias_live = cv_alias && st_valid_i && (st_rob_id_i == commit_rob_id_i);
    logic [31:0] cv_alias_q, cv_live_q;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin cv_alias_q<='0; cv_live_q<='0; end
        else begin
            if (cv_alias)      cv_alias_q <= cv_alias_q + 32'd1;
            if (cv_alias_live) cv_live_q  <= cv_live_q  + 32'd1;
        end
    end
    assign rpd_y_o = {cv_alias_q, cv_live_q};
`ifdef ROBLIVEDBG
    // Every cycle a store is at MEM: what did each gate say?  The orphan is st_valid_i
    // leaving without do_enq, so this shows exactly which term refused it.
    integer su_n = 0;
    always @(posedge clk) if (rst_n && st_valid_i && su_n < 200) begin
        su_n <= su_n + 1;
        $display("[STGATE] t=%0t rid=%0d rgen=%0d alive=%b | doenq=%b dup=%b full=%b byp=%b flush=%b trap=%b | head=%0d n=%0d rdy=%b",
                 $time, st_rob_id_i, st_rgen_i, st_alive_i, do_enq, is_duplicate, comp_full,
                 bypass_direct, flush_no_trap, trap_i, rob_head_i, rob_n_i, st_ready_o);
    end
`endif
`endif


`ifdef STDBG
    // (1) STALE comp_q ENTRY: an entry still valid but whose rob_id is OUTSIDE the live ROB
    //     window. Precondition for the stale-entry theory; costs 4 comparators.
    // (2) COMMIT-CAM ADDRESS MISMATCH: the ROB is committing on a comp_q entry carrying our
    //     rob_id while a store with that SAME rob_id sits at MEM with a DIFFERENT address.
    //     The entry provably is not that store's. comp_q already stores addr, so no new state
    //     and no generation tag needed -- this is a direct yes/no on the mechanism.
    logic [DEPTH-1:0] stale_vec;
    always_comb for (int sk = 0; sk < DEPTH; sk++)
        stale_vec[sk] = comp_q[sk].valid &&
                        !({1'b0, comp_q[sk].rob_id - rob_head_i} < rob_n_i);
    wire stale_any = |stale_vec;
    wire commit_stale_hit = commit_slot_found && st_valid_i
                         && (st_rob_id_i == commit_rob_id_i)
                         && (comp_q[commit_slot].addr != st_addr_i);
    // (3) RAW rob_id match, WITHOUT the liveness term. `already_in_comp_q` (and therefore
    //     dup_all_q) requires liveness, so a match against a STALE entry is invisible today.
    //     raw_stale = the store at MEM shares a rob_id with a comp_q entry that is OUTSIDE
    //     the live ROB window -- the exact case the stale-entry theory needs.
    logic raw_any, raw_stale;
    always_comb begin
        raw_any = 1'b0; raw_stale = 1'b0;
        for (int rk = 0; rk < DEPTH; rk++)
            if (comp_q[rk].valid && (comp_q[rk].rob_id == st_rob_id_i)) begin
                raw_any = 1'b1;
                if (!({1'b0, comp_q[rk].rob_id - rob_head_i} < rob_n_i)) raw_stale = 1'b1;
            end
    end
    // (4) THE FATAL CONDITION ITSELF: a store is refused AND released in the same cycle.
    //     st_ready_o backpressures only on comp_full, so any other refusal lets MEM advance
    //     and the store is gone. This counts exactly that event.
    wire released_while_refused = st_valid_i && !do_enq && st_ready_o;
    // (5) MEM RESIDENCY: how many cycles this store has sat at MEM. Sim refuses 56k times and
    //     loses none; silicon loses 0.8%. If orphans are exclusively 1-cycle residents while
    //     survivors linger, "left before it could retry" is the discriminator.
    // ---- EVERY WAY presented / enqueued / committed CAN DIVERGE ----
    // (a) presented UNDERCOUNTS: acct_new edge-detects on rob_id, so two consecutive stores
    //     sharing a recycled rob_id merge into one. Detect via a CHANGED ADDRESS under an
    //     unchanged rob_id -- provably a different store.
    logic [XLEN-1:0] last_st_addr_q;
    wire same_id_new_addr = st_valid_i && acct_vd_q && (acct_id_q == st_rob_id_i)
                            && (last_st_addr_q != st_addr_i);
    // (b) enqueued OVERCOUNTS vs presented: the AMO producer enqueues without st_valid_i.
    wire do_enq_amo = amo_st_valid_i && !comp_full && !flush_no_trap && !trap_i;
    // (c) DOUBLE ENQUEUE: pushing a store whose rob_id is already present in comp_q.
    wire double_enq = do_enq && raw_any;
    // (d) enqueued but NEVER committed: comp_q entries destroyed by the selective flush.
    wire [$clog2(DEPTH):0] flush_kill_n = (flush_no_trap && |comp_flush_count) ? comp_flush_count : '0;
    logic [31:0] samid_q, enqamo_q, dblenq_q, flkill_q;
    logic [3:0]  mem_age_q;
    logic [ROB_BITS-1:0] mem_age_id_q;
    logic [31:0] rel_ref_q, orph_age0_q, orph_age1_q, orph_age2p_q;
    // (6) ORPHAN-QUALIFIED SNAPSHOT. G6firstSnap triggers on the first g6 REFUSAL, but there
    //     are ~123k refusals and only ~1.5k orphans -- so it almost certainly captured a
    //     BENIGN one. This triggers on the orphan event itself.
    logic [63:0] orph_snap_q;
    logic        orph_snap_seen_q;
    logic [31:0] raw_any_q, raw_stale_q, cmt_match_q;
    logic [31:0] stale_cyc_q, stale_hit_q;
    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n) begin stale_cyc_q<='0; stale_hit_q<='0; raw_any_q<='0; raw_stale_q<='0; cmt_match_q<='0;
                          rel_ref_q<='0; mem_age_q<='0; mem_age_id_q<='0;
                          orph_age0_q<='0; orph_age1_q<='0; orph_age2p_q<='0;
                          orph_snap_q<='0; orph_snap_seen_q<=1'b0;
                          last_st_addr_q<='0; samid_q<='0; enqamo_q<='0; dblenq_q<='0; flkill_q<='0; end
        else begin
            if (stale_any)        stale_cyc_q <= stale_cyc_q + 32'd1;
            if (commit_stale_hit) stale_hit_q <= stale_hit_q + 32'd1;
            if (released_while_refused) rel_ref_q <= rel_ref_q + 32'd1;
            last_st_addr_q <= st_addr_i;
            if (same_id_new_addr) samid_q  <= samid_q  + 32'd1;
            if (do_enq_amo)       enqamo_q <= enqamo_q + 32'd1;
            if (double_enq)       dblenq_q <= dblenq_q + 32'd1;
            if (|flush_kill_n)    flkill_q <= flkill_q + {{(32-($clog2(DEPTH)+1)){1'b0}}, flush_kill_n};
            // MEM residency tracker
            if (!st_valid_i)                          mem_age_q <= 4'd0;
            else if (mem_age_id_q != st_rob_id_i) begin
                mem_age_id_q <= st_rob_id_i;          mem_age_q <= 4'd0;
            end else if (mem_age_q != 4'hf)           mem_age_q <= mem_age_q + 4'd1;
            // orphan-qualified: age buckets + first-orphan snapshot
            if (acct_gone && !acct_seen_q) begin
                if      (mem_age_q == 4'd0) orph_age0_q  <= orph_age0_q  + 32'd1;
                else if (mem_age_q == 4'd1) orph_age1_q  <= orph_age1_q  + 32'd1;
                else                        orph_age2p_q <= orph_age2p_q + 32'd1;
                if (!orph_snap_seen_q) begin
                    orph_snap_seen_q <= 1'b1;
                    // 8+8+8+8+4+4+8+8+8 = 64
                    orph_snap_q <= { {(8-ROB_BITS){1'b0}},     rob_head_i,
                                     {(8-(ROB_BITS+1)){1'b0}}, rob_n_i,
                                     {(8-ROB_BITS){1'b0}},     acct_id_q,
                                     {(8-($clog2(DEPTH)+1)){1'b0}}, comp_count,
                                     mem_age_q, 3'd0, stale_any,
                                     7'd0, st_ready_o,
                                     7'd0, commit_slot_found,
                                     7'd0, commit_valid_i };
                end
            end
            if (st_valid_i && raw_any)   raw_any_q   <= raw_any_q   + 32'd1;
            if (st_valid_i && raw_stale) raw_stale_q <= raw_stale_q + 32'd1;
            if (commit_slot_found)       cmt_match_q <= cmt_match_q + 32'd1;
        end
`ifdef STDBG_SIM
    final $display("[STALEDBG] stale_entry_cycles=%0d commit_addr_mismatch=%0d rawIDmatch=%0d rawIDmatch_STALE=%0d commitCAMhits=%0d",
                   stale_cyc_q, stale_hit_q, raw_any_q, raw_stale_q, cmt_match_q);
    final $display("[STALEDBG] released_while_refused=%0d orphan_age0=%0d age1=%0d age2plus=%0d orphanSnap=%h",
                   rel_ref_q, orph_age0_q, orph_age1_q, orph_age2p_q, orph_snap_q);
    final $display("[STDIVERGE] sameID_newADDR=%0d enq_via_AMO=%0d DOUBLE_enq=%0d compq_killed_by_flush=%0d",
                   samid_q, enqamo_q, dblenq_q, flkill_q);
`endif
    // Outputs assigned AFTER their source registers are declared. Vivado rejects a
    // forward reference here that the sim tool silently hoists (cost a bitstream 2026-09-18).
    assign stv_b2_o = {stale_cyc_q, stale_hit_q};
    assign stv_c2_o = {raw_any_q,   raw_stale_q};
    assign stv_d2_o = {cmt_match_q, rel_ref_q};
    assign stv_e2_o = {orph_age0_q, orph_age1_q};
    assign stv_f2_o = {orph_age2p_q, samid_q};
    assign stv_h2_o = {enqamo_q,  dblenq_q};
    assign stv_i2_o = {flkill_q,  32'd0};
    assign stv_g2_o = orph_snap_q;
`endif

endmodule
