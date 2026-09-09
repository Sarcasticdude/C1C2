// ----------------------------------------------
// Load Unit with Simple Queue
// ----------------------------------------------
// - Enqueue side: from MEM stage (load instruction)
// - Dequeue side: to LSU controller / memory request
// ----------------------------------------------
module load_unit #(
    parameter int XLEN      = 32,
    parameter int ROB_BITS  = 6,
    parameter int DEPTH     = 8                // entries in load queue
) (
    input  logic                 clk,
    input  logic                 rst_n,

    // Flush interface (from ROB/pipeline flush)
    input  logic                 flush_i,
    input  logic [ROB_BITS-1:0]  flush_rob_id_i,   // ROB id of the flush point (branch mispredict / trap)
    input  logic [ROB_BITS-1:0]  rob_head_i,       // current ROB head, for circular age comparison

    // -----------------------------
    // Enqueue interface (from MEM stage)
    // -----------------------------
        input  logic                 ld_valid_i,   // this cycle we have a load to enqueue
        output logic                 ld_ready_o,   // load_unit can accept it (not full)
    
        input  logic [ROB_BITS-1:0]  ld_rob_id_i,  // ROB id for this load
`ifdef ROB_GEN_TAG
        input  logic [2:0]           ld_gen_i,     // ROB generation tag of that rob_id (at enqueue)
        output logic [2:0]           ld_gen_o,     // tag of the queue head, returned on completion
`endif
        input  logic [XLEN-1:0]      ld_addr_i,    // effective address
        input  logic [2:0]           ld_funct3_i,  // size / sign info (funct3)
        input  logic [4:0]           ld_rd_i,      // destination register  
        input  logic [7:0]           st_fwd_bsel_i,    // byte select for this load
        input  logic [XLEN-1:0]      st_fwd_data_i,   // store data for load-store forwarding
        
        // AMO support
        input  logic                 is_amo_i,
        input  logic [4:0]           amo_op_i,
        input  logic [XLEN-1:0]      rs2_data_i,
    
        // -----------------------------
        // Dequeue / issue interface (to LSU controller)
        // -----------------------------
        // "I have something": queue not empty
        output logic                 ld_has_entry_o,
        
    
        // Controller asks us to unqueue one entry
        input  logic                 ld_unqueue_i,
    
        // Current head entry (combinational view)
        output logic [ROB_BITS-1:0]  ld_rob_id_o,
        output logic [XLEN-1:0]      ld_addr_o,
        output logic [2:0]           ld_funct3_o,
        output logic [7:0]           ld_bsel_o,
        output logic [XLEN-1:0]      fwd_data_o,
    
        // AMO head output
        output logic                 is_amo_o,
        output logic [4:0]           amo_op_o,
        output logic [XLEN-1:0]      amo_data_o,
    
        // Hazard detection forwarding interface
        input logic  [4:0]           ld_rs1_i,
        input logic  [4:0]           ld_rs2_i,
        output logic                 load_hazard_o,
        // -----------------------------
        // Status flags
        // -----------------------------
        output logic                 empty_o,      // queue is empty
        output logic                 full_o        // queue is full (busy)
    );
    
        // -----------------------------
        // Queue entry type
        // -----------------------------
        typedef struct packed {
            logic [ROB_BITS-1:0] rob_id;
`ifdef ROB_GEN_TAG
            logic [2:0]          gen;      // ROB generation tag captured at enqueue
`endif
            logic [4:0]          rd;
            logic [XLEN-1:0]     addr;
            logic [2:0]          funct3;
            logic [7:0]          bsel; // indicate which of the bytes are already forwarded if any
            logic [XLEN-1:0]     data; // data pre forwarded from store unit
            logic                valid;
            logic                is_amo;
            logic [4:0]          amo_op;
            logic [XLEN-1:0]     amo_data; // rs2 data for AMOs
        } ld_entry_t;
    
        // -----------------------------
        // Storage & pointers
        // -----------------------------
`ifdef ILA_COMMIT
        (* mark_debug = "true" *)
`endif
        ld_entry_t                ld_q [DEPTH];
    
        logic [$clog2(DEPTH)-1:0] head_ptr;
        logic [$clog2(DEPTH)-1:0] tail_ptr;
        logic [$clog2(DEPTH):0]   count;  // can count up to DEPTH
        
    
        logic [4:0]          ld_rd_o;
    
        // -----------------------------
        // Status
        // -----------------------------
        assign empty_o        = (count == 0);
        assign full_o         = (count == DEPTH);
`ifndef STFWD_LD_SETTLE
        assign ld_ready_o     = !full_o;
`endif
        assign ld_has_entry_o = !empty_o;
    
        // TODO: need to check why vivado behave stupidly with assign and work with always_comb
        // assign ld_rob_id_o    = ld_q[head_ptr].rob_id;
        // assign ld_addr_o      = ld_q[head_ptr].addr;
        // assign ld_funct3_o    = ld_q[head_ptr].funct3;
        always_comb begin
            ld_rob_id_o  = ld_q[head_ptr].rob_id;
`ifdef ROB_GEN_TAG
            ld_gen_o     = ld_q[head_ptr].gen;
`endif
            ld_addr_o    = ld_q[head_ptr].addr;
            ld_funct3_o  = ld_q[head_ptr].funct3;
            ld_bsel_o    = ld_q[head_ptr].bsel;
            fwd_data_o   = ld_q[head_ptr].data;
            ld_rd_o      = ld_q[head_ptr].rd;
            is_amo_o     = ld_q[head_ptr].is_amo;
            amo_op_o     = ld_q[head_ptr].amo_op;
            amo_data_o   = ld_q[head_ptr].amo_data;
        end
    
    
            // -----------------------------
            // Enqueue + Dequeue conditions
            // -----------------------------
            // Enqueue when producer has a valid load and we are ready.
            logic do_enq;
            // Duplicate prevention: CAM-scan ld_q for the incoming rob_id (handles
            // mid-stall multi-cycle re-presentation), AND a 1-cycle "just-popped"
            // shadow latch (handles the race where the same instance is still in
            // exe_mem_reg the cycle after pop but before exe_mem advances).
            // CAM-based replaces the prior last_enq_* tracking so duplicate detection
            // self-corrects across ROB wrap-around (popped slot has valid=0, so a new
            // distinct instance with the same numeric rob_id is correctly admitted).
            logic is_duplicate_cam;
            logic [ROB_BITS-1:0] last_pop_rob_id;
            logic                last_pop_valid;
            always_comb begin
                is_duplicate_cam = 1'b0;
                for (int dk = 0; dk < DEPTH; dk++) begin
                    if (ld_q[dk].valid && ld_q[dk].rob_id == ld_rob_id_i)
                        is_duplicate_cam = 1'b1;
                end
            end
            wire is_duplicate = is_duplicate_cam ||
                                (last_pop_valid && (ld_rob_id_i == last_pop_rob_id));
            // Gate enqueue with ~flush_i: don't admit a load from the flushed
            // path. Mirrors store_unit.sv's `!flush_no_trap` gate at do_enq.
            assign do_enq = ld_valid_i && ld_ready_o && !is_duplicate && !flush_i;

`ifdef STFWD_LD_SETTLE
            // ---------------------------------------------------------------
            // STFWD_LD_SETTLE (2026-06-20) — silicon store-to-LOAD-forward
            // high-word drop fix (the Linux ___slab_alloc boot blocker).
            //
            // PINNED BUG: a back-to-back `sd rX,off(s0); ld rY,off(s0)` (same
            // address) forwards the store's 64-bit value to the load. The
            // forwarded data st_fwd_data_i (= store_unit fwd_data_o, a wide
            // per-byte combinational cone scanning comp_q/comm_q ~store_unit.sv
            // 613-664) does NOT settle within the single cycle the load is
            // presented in MEM; capturing it into ld_q[*].data at the enqueue
            // edge (lines ~222/248) drops the high word on silicon
            // (0xffffffff_xxxxxxxx -> 0x00000000_xxxxxxxx), corrupting the
            // loaded pointer -> load-page-fault storm. The committed-cache read
            // (gapped store->reload) is correct; only the FORWARD cone is the
            // bug. Same physics as STFWD_STALL (*w->sd store-data forward), on
            // the uncovered store->load FORWARD path.
            //
            // FIX (1-cycle settle stall, mirrors STFWD_STALL): when a load that
            // takes forwarded bytes (st_fwd_bsel_i != 0) is presented and ready
            // to enqueue, deassert ld_ready_o for ONE cycle. lsu_controller.sv
            // (lsu_stall_o = mem_read_i && !ld_ready_i) then HOLDS the load in
            // MEM, keeping mem_addr_mem_i -> the forward cone stable a full
            // extra cycle so it SETTLES; the next cycle ld_ready_o re-asserts and
            // the load enqueues from the now-settled st_fwd_data_i. Strict
            // one-shot (stfwd_settle_stall_q): exactly one bubble per forwarding
            // load -> cannot deadlock; non-forwarding loads (bsel==0) and the
            // full/AMO/duplicate cases are untouched. INERT in zero-delay sim
            // (the cone settles instantly so the registered value is identical
            // one cycle later) -> Verilator 70/70 unaffected; the +1 cycle only
            // matters for silicon timing. Macro-off: byte-identical.
            // ---------------------------------------------------------------
            reg  stfwd_settle_stall_q;
            wire stfwd_is_fwd_w    = ld_valid_i && (st_fwd_bsel_i != 8'b0)
                                   && !full_o && !is_duplicate && !flush_i;
            wire stfwd_need_settle = stfwd_is_fwd_w && !stfwd_settle_stall_q;
            assign ld_ready_o      = !full_o && !stfwd_need_settle;
            always_ff @(posedge clk or negedge rst_n)
                if (!rst_n)                          stfwd_settle_stall_q <= 1'b0;
                else if (stfwd_need_settle)          stfwd_settle_stall_q <= 1'b1; // bubble this cycle
                else if (do_enq || !ld_valid_i)      stfwd_settle_stall_q <= 1'b0; // admitted or gone
`endif

            // ---------------------------------------------------------------
            // Selective flush mask: identify ld_q entries strictly younger than
            // the flush point (branch mispredict / trap). Same circular-distance
            // age comparison as store_unit.sv's comp_flush_mask. Entries are in
            // program order, so flushed entries are contiguous at the tail —
            // we can roll tail_ptr back by the flush count.
            // ---------------------------------------------------------------
            logic [DEPTH-1:0]      ld_flush_mask;
            logic [$clog2(DEPTH):0] ld_flush_count;
            always_comb begin
                ld_flush_count = '0;
                for (int f = 0; f < DEPTH; f++) begin
                    if (ld_q[f].valid &&
                        ((ld_q[f].rob_id - rob_head_i) > (flush_rob_id_i - rob_head_i))) begin
                        ld_flush_mask[f] = 1'b1;
                        ld_flush_count   = ld_flush_count + 1;
                    end else begin
                        ld_flush_mask[f] = 1'b0;
                    end
                end
            end
        // Dequeue when:
        //  - controller selected us (ld_unqueue_i)
        //  - we are not empty
        logic do_deq;
        assign do_deq = ld_unqueue_i && !empty_o;
    
        integer i;
    
        // -----------------------------
        // Pointers & count update
        // -----------------------------
        always_ff @(posedge clk or negedge rst_n) begin
            if (!rst_n) begin
                head_ptr <= '0;
                tail_ptr <= '0;
                count    <= '0;
                last_pop_rob_id <= '0;
                last_pop_valid  <= 1'b0;
                for (i = 0; i < DEPTH; i++) begin
                    ld_q[i] <= '0;
                end
            end else begin
                // Just-popped shadow latch: remember the rob_id of the entry popped
                // this cycle so the next cycle's CAM (which sees valid=0) doesn't admit
                // a re-enqueue of the same instance still sitting in exe_mem_reg.
                // Cleared when no load is presented (gap), or when a different rob_id
                // arrives in MEM (the prior instance has truly left).
                if (flush_i) begin
                    last_pop_rob_id <= '0;
                    last_pop_valid  <= 1'b0;
                end else if (do_deq) begin
                    last_pop_rob_id <= ld_q[head_ptr].rob_id;
                    last_pop_valid  <= 1'b1;
                end else if (!ld_valid_i || (ld_rob_id_i != last_pop_rob_id)) begin
                    last_pop_valid  <= 1'b0;
                end
                
                unique case ({do_enq, do_deq})
                    2'b10: begin
                        // Enqueue only
                        ld_q[tail_ptr] <= '{
                            rob_id : ld_rob_id_i,
`ifdef ROB_GEN_TAG
                            gen    : ld_gen_i,
`endif
                            rd     : ld_rd_i,
                            addr   : ld_addr_i,
                            funct3 : ld_funct3_i,
                            bsel   : st_fwd_bsel_i,
                            data   : st_fwd_data_i,
                            valid  : 1'b1,
                            is_amo : is_amo_i,
                            amo_op : amo_op_i,
                            amo_data : rs2_data_i
                        };
                        tail_ptr <= tail_ptr + 1'b1;
                        count    <= count + 1'b1;
                    end
    
                    2'b01: begin
                        // Dequeue only
                        head_ptr <= head_ptr + 1'b1;
                        count    <= count - 1'b1;
                        ld_q[head_ptr].valid <= 1'b0;
                    end
    
                    2'b11: begin
                        // Enqueue and dequeue in same cycle
                        // (queue depth unchanged)
                        ld_q[tail_ptr] <= '{
                            rob_id : ld_rob_id_i,
`ifdef ROB_GEN_TAG
                            gen    : ld_gen_i,
`endif
                            rd     : ld_rd_i,
                            addr   : ld_addr_i,
                            funct3 : ld_funct3_i,
                            bsel   : st_fwd_bsel_i,
                            data   : st_fwd_data_i,
                            valid  : 1'b1,
                            is_amo : is_amo_i,
                            amo_op : amo_op_i,
                            amo_data : rs2_data_i
                        };
                        tail_ptr <= tail_ptr + 1'b1;
                        head_ptr <= head_ptr + 1'b1;
                        ld_q[head_ptr].valid <= 1'b0;
                        // count unchanged
    
                    end
    
                    default: begin
                        // 2'b00 -> no change
                    end
                endcase

                // ---------------------------------------------------------
                // Selective flush on branch-mispredict / trap.
                // Runs AFTER the case statement so its NBA wins on
                // count/tail_ptr (mirrors store_unit's pattern). do_enq is
                // already gated with ~flush_i, so the only conflict is
                // count/tail_ptr from a simultaneous do_deq (which is fine —
                // the dequeue is for a still-valid entry at the head, and
                // the flush only touches the tail).
                // ---------------------------------------------------------
                if (flush_i && |ld_flush_count) begin
                    for (i = 0; i < DEPTH; i++)
                        if (ld_flush_mask[i])
                            ld_q[i].valid <= 1'b0;
                    // Combine with a simultaneous do_deq (which would have
                    // decremented count by 1 in 2'b01 path).
                    if (do_deq) begin
                        count    <= count    - ld_flush_count - 1;
                        tail_ptr <= tail_ptr - ld_flush_count[$clog2(DEPTH)-1:0];
                    end else begin
                        count    <= count    - ld_flush_count;
                        tail_ptr <= tail_ptr - ld_flush_count[$clog2(DEPTH)-1:0];
                    end
                end
            end
        end


    // logic to detect load-use hazard

    // check for rs1 or rs2 match for all entries in the load queue from the head all the way till tail -1 pointer
    logic rs1_exe_zero;
    logic rs2_exe_zero;

    assign rs1_exe_zero = (ld_rs1_i == 5'd0);
    assign rs2_exe_zero = (ld_rs2_i == 5'd0);

    // Parameterized load-use hazard check — works for any DEPTH.
    // Previously this was hardcoded to 8 entries; when DEPTH was reduced to 4
    // the accesses to ld_q[4..7] were out-of-bounds and returned X in simulation.
    wire [DEPTH-1:0] ld_hazard_rs1, ld_hazard_rs2;
    genvar j;
    generate
        for (j = 0; j < DEPTH; j++) begin : GEN_LD_HAZARD
            assign ld_hazard_rs1[j] = (ld_q[j].rd == ld_rs1_i) & !rs1_exe_zero & ld_q[j].valid;
            assign ld_hazard_rs2[j] = (ld_q[j].rd == ld_rs2_i) & !rs2_exe_zero & ld_q[j].valid;
        end
    endgenerate

    assign load_hazard_o = |ld_hazard_rs1 | |ld_hazard_rs2 |
                           (ld_rd_i == ld_rs1_i && !rs1_exe_zero & do_enq) |
                           (ld_rd_i == ld_rs2_i && !rs2_exe_zero & do_enq);


                        
    // dumping for debugging 
    genvar n;
    generate 
        for(n = 0; n < DEPTH; n = n + 1) begin : GEN_DUMP_LOAD
           logic [ROB_BITS-1:0] ld_q_rob_id;
           logic [XLEN-1:0]     ld_q_addr;
           logic [2:0]          ld_q_funct3;
           logic [7:0]          ld_q_bsel;
           logic [XLEN-1:0]     ld_q_data;
           logic                ld_q_valid;
           logic                ld_q_is_amo;
           logic [4:0]          ld_q_amo_op;
           logic [XLEN-1:0]     ld_q_amo_data;

           assign ld_q_rob_id  = ld_q[n].rob_id;
           assign ld_q_addr    = ld_q[n].addr;
           assign ld_q_funct3  = ld_q[n].funct3;
           assign ld_q_bsel    = ld_q[n].bsel;
           assign ld_q_data    = ld_q[n].data;
           assign ld_q_valid   = ld_q[n].valid;
           assign ld_q_is_amo  = ld_q[n].is_amo;
           assign ld_q_amo_op  = ld_q[n].amo_op;
           assign ld_q_amo_data= ld_q[n].amo_data;
        end
    endgenerate
endmodule
