module lsu_controller (

    input logic clk,
    input logic reset_n,
    input logic flush_i,          // pipeline flush (used to detect when AMO was flushed)
`ifdef AMO_TRAP_KILL
    input logic trap_i,           // trap: every uncommitted instruction, incl. an in-flight AMO, is cancelled
`endif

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
`ifdef STFWD_DISABLE
    input  logic fwd_hold_i,     // a queued store still matches this load's address
`endif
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
`ifdef STLD_SAMELINE_STALL
    //-----------------------------------------------------------------
    // STLD_SAMELINE_STALL (2026-07-25): same-cache-line store->load ordering
    // interlock. Asserted by lsu.sv when the load queue HEAD targets the same
    // cache line as a store that recently ack'd to the L2 (settle window still
    // open). Gates the load-issue select below so the load does not read the
    // L2 line until the store's write (+ any store-triggered refill) has had a
    // full settle window to become coherently latched in the BRAM. Bounded
    // countdown in lsu.sv -> cannot deadlock. Macro-off: port absent, byte-
    // identical.
    //-----------------------------------------------------------------
    , input logic stld_load_hold_i
`endif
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
        sel_ld_trans_o = (ld_has_entry_i & ~st_fwd_hit & ~amo_active_o & ~amo_at_head_i) & !store_in_progress
`ifdef STFWD_DISABLE
                         & ~fwd_hold_i        // wait for the matching store to drain
`endif
`ifdef STLD_SAMELINE_STALL
                         & ~stld_load_hold_i
`endif
                         ;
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

`ifdef AMO_TRAP_KILL
    // AMO_TRAP_KILL (2026-09-14): a trap must cancel an in-flight AMO's WRITE.
    // An AMO enqueues its read while the MEM-stage page walk is still running, before any
    // fault is known. When the trap fires, the LSU flush id is rob_id_mem = the AMO itself,
    // and the load queue only flushes entries strictly YOUNGER than that id, so the AMO stays
    // at the head; the abort above also requires the head to no longer be an AMO. The FSM then
    // ran LOAD -> COMPUTE -> STORE_WRITE after the trap and wrote the AMO result anyway
    // (ACT sv39_exceptions_Zaamo_Smode: amoadd.w @0x1c00025ac page-faults, trap to S, then the
    // LSU re-walks VA 0x180009000 and writes 0xbeef01ac to PA 0x80009000). Every AMO in the LSU
    // is uncommitted, so any trap while one is active/at the head kills it: a read already on
    // the bus finishes its handshake, the store is never issued, and the AMO completes and
    // dequeues as before (the same path a killed AMO whose write hit unmapped PA already took).
    logic amo_killed_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                                             amo_killed_q <= 1'b0;
        else if (trap_i && (amo_state != IDLE || amo_at_head_i))  amo_killed_q <= 1'b1;
        else if (amo_state == AMO_COMPLETE || (amo_state == IDLE && !amo_at_head_i))
                                                                  amo_killed_q <= 1'b0;
    end
    wire amo_killed = amo_killed_q | (trap_i && (amo_state != IDLE || amo_at_head_i));
`endif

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
`ifdef AMO_TRAP_KILL
                    end else if (amo_killed) begin
                        amo_state_next = AMO_COMPLETE;   // cancelled by a trap: never issue the write
`endif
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

`ifdef TRACE_RTL
    //-----------------------------------------------------------------
    // TRACE_RTL (instrumentation, gated): LSU controller stall-cause + AMO
    // FSM + progress trace. Tag = LSU. Prints lsu_stall edges WITH the reason
    // breakdown (mem_read&!ld_ready / mem_write&!st_ready / amo_active /
    // amo_at_head), AMO FSM transitions, and load/store-in-progress edges.
    // Macro-off folds away -> byte-identical.
    //-----------------------------------------------------------------
    function [63:0] lsu_amo_sname;
        input amo_state_t s;
        begin
            case (s)
                IDLE:            lsu_amo_sname = "IDLE";
                AMO_DRAIN:       lsu_amo_sname = "DRAIN";
                AMO_LOAD:        lsu_amo_sname = "LOAD";
                AMO_COMPUTE:     lsu_amo_sname = "COMPUTE";
                AMO_STORE_WRITE: lsu_amo_sname = "STORE_WR";
                AMO_COMPLETE:    lsu_amo_sname = "COMPLETE";
                default:         lsu_amo_sname = "?";
            endcase
        end
    endfunction

    logic       trc_lsu_stall_q;
    logic       trc_ld_inprog_q;
    logic       trc_st_inprog_q;
    amo_state_t trc_amo_state_q;
    always_ff @(posedge clk or negedge reset_n)
    if (!reset_n)
    begin
        trc_lsu_stall_q <= 1'b0;
        trc_ld_inprog_q <= 1'b0;
        trc_st_inprog_q <= 1'b0;
        trc_amo_state_q <= IDLE;
    end
    else
    begin
        trc_lsu_stall_q <= lsu_stall_o;
        trc_ld_inprog_q <= load_in_progress;
        trc_st_inprog_q <= store_in_progress;
        trc_amo_state_q <= amo_state;
        if (lsu_stall_o != trc_lsu_stall_q)
            $display("[%0t] LSU STALL %0d->%0d  why: rd&!ldrdy=%0d wr&!strdy=%0d amo_active=%0d amo_head&ld=%0d (mem_rd=%0d mem_wr=%0d ld_rdy=%0d st_rdy=%0d)",
                     $time, trc_lsu_stall_q, lsu_stall_o,
                     (mem_read_i && !ld_ready_i), (mem_write_i && !st_ready_i),
                     amo_active_o, (amo_at_head_i && ld_has_entry_i),
                     mem_read_i, mem_write_i, ld_ready_i, st_ready_i);
        if (amo_state != trc_amo_state_q)
            $display("[%0t] LSU AMO-FSM %0s->%0s  amo_at_head=%0d unit_done=%0d mem_ack=%0d mem_err=%0d",
                     $time, lsu_amo_sname(trc_amo_state_q), lsu_amo_sname(amo_state),
                     amo_at_head_i, amo_unit_done_i, mem_ack_i, mem_err_i);
        // Transaction launch (head selected to memory) — addr/data live in lsu.sv mux
        if (~transaction_in_progress && ~mem_hold_i && (sel_ld_trans_o || sel_st_trans_o))
            $display("[%0t] LSU TXN-LAUNCH sel_ld=%0d sel_st=%0d st_fwd_hit=%0d",
                     $time, sel_ld_trans_o, sel_st_trans_o, st_fwd_hit);
        if (load_in_progress != trc_ld_inprog_q)
            $display("[%0t] LSU LD-INPROG %0d->%0d mem_ack=%0d mem_err=%0d",
                     $time, trc_ld_inprog_q, load_in_progress, mem_ack_i, mem_err_i);
        if (store_in_progress != trc_st_inprog_q)
            $display("[%0t] LSU ST-INPROG %0d->%0d mem_ack=%0d mem_err=%0d",
                     $time, trc_st_inprog_q, store_in_progress, mem_ack_i, mem_err_i);
    end
`endif

`ifdef LSU_STALE_ASSERT
  // OVERLAP-WITNESS for the LSU stale-completion RED gate: a pipeline flush occurring
  // while a (non-AMO) load is still in-flight (load_in_progress) is the NECESSARY precondition
  // for an orphaned load to later complete into a recycled ROB slot. If this stays 0 even with
  // injected read latency, the mechanism cannot fire in sim (=> a bare GREEN is meaningful).
  integer lsu_flush_overlap_cnt;
  always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) lsu_flush_overlap_cnt <= 0;
    else if (load_in_progress && flush_i) begin
      lsu_flush_overlap_cnt <= lsu_flush_overlap_cnt + 1;
      $display("[LSU_OVERLAP] t=%0t FLUSH while load in-flight (overlap #%0d)", $time, lsu_flush_overlap_cnt+1);
    end
  end
  final $display("[LSU_OVERLAP] TOTAL flush-while-load-in-flight = %0d", lsu_flush_overlap_cnt);
`endif

endmodule
