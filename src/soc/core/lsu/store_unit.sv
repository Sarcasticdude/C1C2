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

    // =================================================
    // 1) Enqueue interface (from MEM stage)
    // =================================================
    input  logic                 st_valid_i,     // new store to enqueue to completed_q
    output logic                 st_ready_o,     // completed_q can accept (not full)

    input  logic [ROB_BITS-1:0]  st_rob_id_i,
    input  logic [XLEN-1:0]      st_addr_i,
    input  logic [XLEN-1:0]      st_data_i,
    input  logic [2:0]           st_funct3_i,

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
    output logic [XLEN-1:0]      st_addr_o,
    output logic [XLEN-1:0]      st_data_o,
    output logic [2:0]           st_funct3_o,
    output logic                 st_has_entry_o, // committed_q not empty

    // =================================================
    // 4) Status flags
    // =================================================
    output logic                 empty_o,   // both queues empty
    output logic                 full_o,     // completed_q full (cannot accept more)

    // =================================================
    // 5) Load-store forwarding interface
    // =================================================
    input  logic                 fwd_check_i,      // 1 => check for forwarding this cycle
    input  logic [XLEN-1:0]      fwd_addr_i,       // load address
    // (optional) input  logic [ROB_BITS-1:0] fwd_rob_id_i; // if you want ROB-based age filtering

    output logic                 fwd_hit_o,        // 1 => we found a matching store
    output logic [XLEN-1:0]      fwd_data_o        // forwarded data

);

    // -----------------------------
    // Store entry type
    // -----------------------------
    typedef struct packed {
        logic [ROB_BITS-1:0] rob_id;
        logic [XLEN-1:0]     addr;
        logic [XLEN-1:0]     data;
        logic [2:0]          funct3;
    } st_entry_t;

    // =================================================
    // completed_q : MEM-done, waiting for ROB commit
    // =================================================
    st_entry_t                   comp_q   [DEPTH];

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

    // -----------------------------
    // Issue interface (from committed_q head)
    // -----------------------------
    assign st_rob_id_o    = comm_q[comm_head_ptr].rob_id;
    assign st_addr_o      = comm_q[comm_head_ptr].addr;
    assign st_data_o      = comm_q[comm_head_ptr].data;
    assign st_funct3_o    = comm_q[comm_head_ptr].funct3;
    assign st_has_entry_o = !comm_empty;

    // -----------------------------
    // Control conditions
    // -----------------------------
    // Enqueue to completed_q
    logic do_enq;
    assign do_enq = st_valid_i && !comp_full;

    // Move from completed_q head -> committed_q tail on commit
    // NOTE: We assume:
    //   commit_valid_i only when the ROB commits a store that
    //   corresponds to completed_q[comp_head_ptr].
    logic do_commit_move;
    assign do_commit_move = commit_valid_i && !comp_empty && !comm_full;

    // Issue (pop) from committed_q
    logic do_issue;
    assign do_issue = st_unqueue_i && !comm_empty;

    // -----------------------------
    // Sequential logic
    // -----------------------------
    integer i;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset pointers and counts
            comp_head_ptr <= '0;
            comp_tail_ptr <= '0;
            comp_count    <= '0;

            comm_head_ptr <= '0;
            comm_tail_ptr <= '0;
            comm_count    <= '0;

            // Optional: clear contents for debug sanity
            for (i = 0; i < DEPTH; i++) begin
                comp_q[i] <= '{
                    rob_id: '0,
                    addr  : '0,
                    data  : '0,
                    funct3: '0
                };
                comm_q[i] <= '{
                    rob_id: '0,
                    addr  : '0,
                    data  : '0,
                    funct3: '0
                };
            end
        // end else if (flush_i) begin // TODO
        //     // // Flush clears both queues
        //     // comp_head_ptr <= '0;
        //     // comp_tail_ptr <= '0;
        //     // comp_count    <= '0;

        //     // comm_head_ptr <= '0;
        //     // comm_tail_ptr <= '0;
        //     // comm_count    <= '0;
        end else begin
            // =========================================
            // 1) Enqueue into completed_q
            // =========================================
            if (do_enq) begin
                comp_q[comp_tail_ptr] <= '{
                    rob_id: st_rob_id_i,
                    addr  : st_addr_i,
                    data  : st_data_i,
                    funct3: st_funct3_i
                };
                comp_tail_ptr <= comp_tail_ptr + 1'b1;
                comp_count    <= comp_count + 1'b1;
            end

            // =========================================
            // 2) Move completed_q head -> committed_q tail on commit
            // =========================================
            if (do_commit_move) begin
                // (Optional) assertion: ROB id matches head
                // assert(commit_rob_id_i == comp_q[comp_head_ptr].rob_id);

                // Copy from completed_q head to committed_q tail
                comm_q[comm_tail_ptr] <= comp_q[comp_head_ptr];
                comm_tail_ptr         <= comm_tail_ptr + 1'b1;
                comm_count            <= comm_count + 1'b1;

                // Pop completed_q head
                comp_head_ptr         <= comp_head_ptr + 1'b1;
                comp_count            <= comp_count - 1'b1;
            end

            // =========================================
            // 3) Issue from committed_q head
            // =========================================
            if (do_issue) begin
                // We consider the committed_q head issued to memory
                comm_head_ptr <= comm_head_ptr + 1'b1;
                comm_count    <= comm_count - 1'b1;
            end
        end
    end

    // =================================================
    // Forwarding logic: search comp_q and comm_q
    // =================================================
    logic        comp_hit;
    logic [XLEN-1:0] comp_data;

    logic        comm_hit;
    logic [XLEN-1:0] comm_data;

    // Search completed_q from newest to oldest
    always_comb begin
        comp_hit  = 1'b0;
        comp_data = '0;

        if (fwd_check_i && (comp_count != 0)) begin
            // Start from the newest entry: comp_tail_ptr - 1
            logic [$clog2(DEPTH)-1:0] idx;
            idx = (comp_tail_ptr == '0) ? DEPTH-1 : (comp_tail_ptr - 1'b1);

            // Scan at most comp_count entries
            for (int k = 0; k < DEPTH; k++) begin
                if (k == comp_count) begin
                    // scanned all valid entries
                    break;
                end

                if (comp_q[idx].addr == fwd_addr_i) begin
                    comp_hit  = 1'b1;
                    comp_data = comp_q[idx].data;
                    break;   // first match from newest side = youngest store
                end

                // circular decrement
                idx = (idx == '0) ? DEPTH-1 : (idx - 1'b1);
            end
        end
    end

    // Search committed_q from newest to oldest
    always_comb begin
        comm_hit  = 1'b0;
        comm_data = '0;

        if (fwd_check_i && (comm_count != 0)) begin
            logic [$clog2(DEPTH)-1:0] idx;
            idx = (comm_tail_ptr == '0) ? DEPTH-1 : (comm_tail_ptr - 1'b1);

            for (int k = 0; k < DEPTH; k++) begin
                if (k == comm_count) begin
                    break;
                end

                if (comm_q[idx].addr == fwd_addr_i) begin
                    comm_hit  = 1'b1;
                    comm_data = comm_q[idx].data;
                    break;
                end

                idx = (idx == '0) ? DEPTH-1 : (idx - 1'b1);
            end
        end
    end

    // Final forwarding decision:
    assign fwd_hit_o  = comp_hit | comm_hit;
    assign fwd_data_o = comp_hit ? comp_data : comm_data;

endmodule
