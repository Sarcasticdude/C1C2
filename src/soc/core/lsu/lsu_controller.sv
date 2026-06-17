module lsu_controller (

    input logic clk,
    input logic reset_n,
    input logic flush_i,          // pipeline flush (used to detect when AMO was flushed)

    // from load unit
    input logic ld_has_entry_i,
    input logic ld_ready_i,

    // from store unit
    input logic st_has_entry_i,
    input logic st_ready_i,

    // from mem stage
    input logic mem_read_i,
    input logic mem_write_i,

    // from the memory system
    input logic mem_ack_i,
    input logic mem_err_i,

    // Hold signal: prevents latching load/store_in_progress when the
    // D-cache request will be suppressed (e.g. DTLB miss / HPTW walk)
    input logic mem_hold_i,

    // control signals to load/store units & pipeline controller
    output logic ld_unqueue_o,
    output logic st_unqueue_o,
    output logic lsu_stall_o,

    // control signal to the mux
    output logic sel_ld_trans_o,
    output logic sel_st_trans_o,

    // registered signals for completion tracking
    output logic load_in_progress_o,
    output logic store_in_progress_o,

    input logic st_fwd_hit,

    // AMO interface
    input  logic amo_at_head_i,       // load queue head is an AMO
    input  logic amo_unit_done_i,     // amo_unit computation complete
    input  logic amo_is_lr_i,         // current AMO is LR
    input  logic amo_sc_fail_i,       // SC reservation check failed
    input  logic amo_mem_write_req_i, // amo_unit requests memory write (SC success or AMO)
    input  logic comm_empty_i,        // committed store queue is empty (for drain)

    output logic amo_active_o,        // blocks all enqueues and normal issue
    output logic amo_load_issue_o,    // issue memory read for AMO address
    output logic amo_compute_en_o,    // trigger amo_unit enable
    output logic amo_store_issue_o,   // issue memory write for AMO store (direct to memory)
    output logic amo_complete_o       // signal ROB completion + dequeue load
);

    // AMO FSM states
    typedef enum logic [2:0] {
        IDLE,
        AMO_DRAIN,
        AMO_LOAD,
        AMO_COMPUTE,
        AMO_STORE_WRITE,
        AMO_COMPLETE
    } amo_state_t;

    amo_state_t amo_state;
    amo_state_t amo_state_next;

    logic transaction_in_progress;
    logic store_in_progress;
    logic load_in_progress;

    // Track flush to detect when AMO is orphaned after a pipeline redirect
    logic flush_prev;

    // AMO active when in any AMO state except IDLE
    assign amo_active_o = (amo_state != IDLE);

    // Mux select logic — blocked during AMO and when AMO is at load queue head
    // Exception: during AMO_DRAIN, allow committed stores to drain to memory
    always_comb begin
        sel_ld_trans_o = (ld_has_entry_i & ~st_fwd_hit & ~amo_active_o & ~amo_at_head_i) & !store_in_progress;
        sel_st_trans_o = (st_has_entry_i & ~st_fwd_hit & (~amo_active_o | (amo_state == AMO_DRAIN))) & !load_in_progress;
    end

    // FSM to track load/store transaction in progress
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            store_in_progress       <= 1'b0;
            load_in_progress        <= 1'b0;
        end else if (flush_prev && !amo_at_head_i && amo_state != IDLE) begin
            // AMO was flushed; clear any in-progress tracking from the AMO load
            store_in_progress       <= 1'b0;
            load_in_progress        <= 1'b0;
        end else begin
            if(~transaction_in_progress && ~mem_hold_i) begin
                if(sel_ld_trans_o)
                    load_in_progress        <= 1'b1;
                else if (sel_st_trans_o)
                    store_in_progress       <= 1'b1;
            end else if(mem_ack_i || mem_err_i) begin
                store_in_progress       <= 1'b0;
                load_in_progress        <= 1'b0;
            end
        end
    end

    assign transaction_in_progress = load_in_progress | store_in_progress;

    // Expose registered progress signals for completion tracking
    assign load_in_progress_o  = load_in_progress;
    assign store_in_progress_o = store_in_progress;

    // Logic to unqueue load/store operations (normal path only)
    always_comb begin
        if(store_in_progress) begin
            ld_unqueue_o    = 1'b0;
            st_unqueue_o    = mem_ack_i | mem_err_i;
        end else if (load_in_progress) begin
            ld_unqueue_o    = mem_ack_i | mem_err_i;
            st_unqueue_o    = 1'b0;
        end else begin
            ld_unqueue_o    = amo_complete_o;  // AMO dequeues load on completion
            st_unqueue_o    = 1'b0;
        end
    end

    // Stall LSU if:
    // 1) Normal: valid memory op but unit not ready
    // 2) AMO active: stall pipeline entirely
    // 3) AMO at head: stall to drain in-flight transactions before AMO FSM starts
    assign lsu_stall_o = (mem_read_i  && !ld_ready_i) ||
                         (mem_write_i && !st_ready_i) ||
                         amo_active_o ||
                         (amo_at_head_i && ld_has_entry_i);

    // =========================================
    // AMO FSM
    // =========================================
    // Track whether a flush just happened to detect stale AMO state
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) flush_prev <= 1'b0;
        else          flush_prev <= flush_i;
    end

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            amo_state <= IDLE;
        else if (flush_prev && !amo_at_head_i && amo_state != IDLE)
            // The AMO was flushed away: a pipeline flush fired last cycle
            // AND this cycle the load queue head is no longer an AMO.
            // Abort the in-progress AMO to avoid phantom D-cache transactions.
            amo_state <= IDLE;
        else
            amo_state <= amo_state_next;
    end

    always_comb begin
        amo_state_next   = amo_state;
        amo_load_issue_o  = 1'b0;
        amo_compute_en_o  = 1'b0;
        amo_store_issue_o = 1'b0;
        amo_complete_o    = 1'b0;

        case (amo_state)
            IDLE: begin
                // Start AMO when head of load queue is AMO and no transaction in progress
                if (amo_at_head_i && ld_has_entry_i && !transaction_in_progress)
                    amo_state_next = AMO_DRAIN;
            end

            AMO_DRAIN: begin
                // Wait until committed store queue is empty and no store write in flight.
                // Pipeline is stalled (amo_active), so no new stores enter.
                // Pre-AMO stores still commit via ROB and drain via sel_st_trans_o.
                if (comm_empty_i && !transaction_in_progress)
                    amo_state_next = AMO_LOAD;
            end

            AMO_LOAD: begin
                // Issue memory read for AMO address
                amo_load_issue_o = 1'b1;
                if (mem_ack_i)
                    amo_state_next = AMO_COMPUTE;
                else if (mem_err_i)
                    amo_state_next = AMO_COMPLETE; // Memory error — complete without store
            end

            AMO_COMPUTE: begin
                // Trigger amo_unit computation
                amo_compute_en_o = 1'b1;
                if (amo_unit_done_i) begin
                    if (amo_is_lr_i || amo_sc_fail_i) begin
                        // LR: no store needed, just complete
                        // SC fail: no store needed, rd=1
                        amo_state_next = AMO_COMPLETE;
                    end else if (amo_mem_write_req_i) begin
                        // AMO or SC success: write result directly to memory
                        amo_state_next = AMO_STORE_WRITE;
                    end else begin
                        amo_state_next = AMO_COMPLETE;
                    end
                end
            end

            AMO_STORE_WRITE: begin
                // Issue memory write directly (bypass store queue)
                amo_store_issue_o = 1'b1;
                if (mem_ack_i)
                    amo_state_next = AMO_COMPLETE;
                else if (mem_err_i)
                    amo_state_next = AMO_COMPLETE; // Memory error — complete to unstick FSM
            end

            AMO_COMPLETE: begin
                // Signal ROB completion, dequeue from load queue
                amo_complete_o = 1'b1;
                amo_state_next = IDLE;
            end

            default: begin
                amo_state_next = IDLE;
            end
        endcase
    end

endmodule
