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
    // Trap-only flush: clears comp_q (ghost stores after exception)
    input  logic                 trap_i,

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
    assign st_ready_o = !comp_full;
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

    always_comb begin
        st_rob_id_o    = comp_q[comp_head_ptr].rob_id; // changed to comp_q head, comm_q head is not needed for stores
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

    assign is_duplicate = last_enq_valid && (st_rob_id_i == last_enq_rob_id);
    // Gate enqueue with ~flush_i to prevent orphaned entries from flushed instructions.
    // Also gate with ~trap_i: a trap's NBA (comp_count<=0) would be overwritten by
    // the enqueue's NBA (comp_count<=comp_count+1) since the case statement runs after
    // the trap_i block in the always_ff — last-write-wins makes the enqueue "win".
    wire flush_no_trap = flush_i & ~trap_i;
    assign do_enq = (st_valid_i && !comp_full && !(comp_empty & do_commit_move) && !is_duplicate && !flush_no_trap && !trap_i) ||
                    (amo_st_valid_i && !comp_full && !flush_no_trap && !trap_i);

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


    // Move from completed_q head -> committed_q tail on commit
    // NOTE: We assume:
    //   commit_valid_i only when the ROB commits a store that
    //   corresponds to completed_q[comp_head_ptr].
    assign do_commit_move = commit_valid_i && (!comp_empty | st_valid_i) && !comm_full;
    assign st_rob_stall_o = commit_valid_i && comm_full;
    // Issue (pop) from committed_q
    logic do_issue;
    assign do_issue = st_unqueue_i && !comm_empty;


    assign comm_q_in.rob_id = comp_empty ? enq_rob_id : comp_q[comp_head_ptr].rob_id;
    assign comm_q_in.addr   = comp_empty ? enq_addr   : comp_q[comp_head_ptr].addr  ;
    assign comm_q_in.data   = comp_empty ? enq_data   : comp_q[comp_head_ptr].data  ;
    assign comm_q_in.bsel   = comp_empty ? enq_bsel   : comp_q[comp_head_ptr].bsel  ;
    assign comm_q_in.funct3 = comp_empty ? enq_funct3 : comp_q[comp_head_ptr].funct3;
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
    logic [5:0] comp_q_head_rob_id;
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
                    valid : '0
                
                };
                comm_q[i] <= '{
                    rob_id: '0,
                    addr  : '0,
                    data  : '0,
                    bsel  : '0,
                    funct3: '0,
                    // is_atomic: '0,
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
            end else if (do_enq || (do_commit_move && comp_empty && st_valid_i)) begin
                // Store enqueued to comp_q, OR bypassed comp_q via commit move.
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
                comp_q[comp_tail_ptr] <= '{
                rob_id: enq_rob_id,
                addr  : enq_addr,
                data  : enq_data,
                bsel  : enq_bsel,
                funct3: enq_funct3,
                valid : 1'b1
                };
                comp_tail_ptr <= comp_tail_ptr + 1'b1;
                comp_count    <= comp_count + 1'b1;
            end

            // 10: only move head (pop) on commit
            2'b10: begin
                if(!comp_empty) begin
                    comp_head_ptr               <= comp_head_ptr + 1'b1;
                    comp_count                  <= comp_count - 1'b1;
                    comp_q[comp_head_ptr].valid <= 1'b0;
                end
            end

            // 11: enqueue + pop in same cycle  -> depth unchanged
            2'b11: begin
                // enqueue new completed entry
                comp_q[comp_tail_ptr] <= '{
                rob_id: enq_rob_id,
                addr  : enq_addr,
                data  : enq_data,
                bsel  : enq_bsel,
                funct3: enq_funct3,
                valid : 1'b1
                };
                comp_tail_ptr <= comp_tail_ptr + 1'b1;

                // pop old head
                comp_head_ptr               <= comp_head_ptr + 1'b1;
                comp_q[comp_head_ptr].valid <= 1'b0;
                // comp_count unchanged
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
                    // Assert ROB id matches completed_q head
                    assert(commit_rob_id_i == comp_q[comp_head_ptr].rob_id) 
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
                // Commit (2'b10 case) may have decremented comp_count by 1 and
                // advanced comp_head_ptr — that's fine, it operates on the head.
                // We adjust tail and count for the flushed orphans at the tail.
                if (do_commit_move && !comp_empty) begin
                    // Both commit-pop (head) and flush-trim (tail) in same cycle
                    comp_tail_ptr <= comp_tail_ptr - comp_flush_count[$clog2(DEPTH)-1:0];
                    comp_count    <= comp_count - comp_flush_count - 1;
                end else begin
                    comp_tail_ptr <= comp_tail_ptr - comp_flush_count[$clog2(DEPTH)-1:0];
                    comp_count    <= comp_count - comp_flush_count;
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
    genvar k;
    generate
        for (k = 0; k < 8; k = k + 1) begin : GEN_FWD_BSEL
            // completed_q byte select for forwarding
            assign fwd_data_comp[k*8+7: k*8]   = comp_addr_match[(comp_tail_ptr-1) % DEPTH] & comp_q[(comp_tail_ptr-1) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-1) % DEPTH].data[k*8+7: k*8] :
                                                 comp_addr_match[(comp_tail_ptr-2) % DEPTH] & comp_q[(comp_tail_ptr-2) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-2) % DEPTH].data[k*8+7: k*8] :
                                                 comp_addr_match[(comp_tail_ptr-3) % DEPTH] & comp_q[(comp_tail_ptr-3) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-3) % DEPTH].data[k*8+7: k*8] :
                                                 comp_addr_match[(comp_tail_ptr-4) % DEPTH] & comp_q[(comp_tail_ptr-4) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-4) % DEPTH].data[k*8+7: k*8] :
                                                 comp_addr_match[(comp_tail_ptr-5) % DEPTH] & comp_q[(comp_tail_ptr-5) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-5) % DEPTH].data[k*8+7: k*8] :
                                                 comp_addr_match[(comp_tail_ptr-6) % DEPTH] & comp_q[(comp_tail_ptr-6) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-6) % DEPTH].data[k*8+7: k*8] :
                                                 comp_addr_match[(comp_tail_ptr-7) % DEPTH] & comp_q[(comp_tail_ptr-7) % DEPTH].bsel[k] ? comp_q[(comp_tail_ptr-7) % DEPTH].data[k*8+7: k*8] : 
                                                                                                                                          comp_q[(comp_tail_ptr)].data[k*8+7: k*8] ;
            // committed_q byte select for forwarding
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


    // Byte select signals
    assign fwd_bsel_comp     =  {8{comp_addr_match[0]}} & comp_q[0].bsel |
                                {8{comp_addr_match[1]}} & comp_q[1].bsel |
                                {8{comp_addr_match[2]}} & comp_q[2].bsel |
                                {8{comp_addr_match[3]}} & comp_q[3].bsel |
                                {8{comp_addr_match[4]}} & comp_q[4].bsel |
                                {8{comp_addr_match[5]}} & comp_q[5].bsel |
                                {8{comp_addr_match[6]}} & comp_q[6].bsel |
                                {8{comp_addr_match[7]}} & comp_q[7].bsel ;

    assign fwd_bsel_comm     =  {8{comm_addr_match[0]}} & comm_q[0].bsel |
                                {8{comm_addr_match[1]}} & comm_q[1].bsel |
                                {8{comm_addr_match[2]}} & comm_q[2].bsel |
                                {8{comm_addr_match[3]}} & comm_q[3].bsel |
                                {8{comm_addr_match[4]}} & comm_q[4].bsel |
                                {8{comm_addr_match[5]}} & comm_q[5].bsel |
                                {8{comm_addr_match[6]}} & comm_q[6].bsel |
                                {8{comm_addr_match[7]}} & comm_q[7].bsel ;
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
        

endmodule


