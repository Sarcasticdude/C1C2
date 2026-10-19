///////////////////////////////////////////////////////////////////////////////
// lsudq.sv — lsu_ql + SEPARATE load (LQ) and store (SQ) request queues, no forwarding
//
// Selected in data_path.sv by +define+LSUDQ (requires LSULQ; LSULQ_SV39 optional). Same
// ports as lsulq; uses the same data_path hooks (see lsulq.sv for eligibility, the D$ port
// handshake, the kill rules, store_drained/interrupts and the exception hold).
//
//   QUEUES   LQ (LOAD_QUEUE_DEPTH) and SQ (STORE_QUEUE_DEPTH) FIFOs. An eligible access
//            (plain, cacheable, fault-free; satp=Bare or a clean Sv39 pre-check) is pushed
//            with its PHYSICAL address in its first MEM cycle and MEM moves on. A store
//            entry also carries its byte strobe and lane-aligned data, captured at the push.
//   STORES   issue only when they are the ROB head (rob_head_i == rob_id): never ahead of
//            an older instruction's exception. Their ROB entry completes on the D$ ack and
//            the ROB retires a store only when complete, so the head waits for the ack.
//            A ready store wins the D$ port (it is the oldest instruction).
//   LOADS    issue in order among themselves and MAY BYPASS older queued stores, except
//            an overlapping one: at the push a load records which queued stores overlap it
//            (same 8-byte word and intersecting byte masks; misaligned accesses always trap,
//            ZICCLSM_SUPPORTED=0, so every access is inside one word). Each store ack clears
//            its bit; the load issues only with no bits left. NO store-to-load forwarding:
//            an overlapping load waits for the store to be written and then reads the D$.
//   ORDER    RAW: the dependency mask. WAR: a younger store issues only as ROB head, i.e.
//            after every older load completed. WAW: stores issue in order.
//   BLOCKING uncached/MMIO accesses, AMO/LR/SC and any access with translation on while
//            LSULQ_SV39 is off take the lsu_ql path once BOTH queues are empty.
//   LSUDQ_FWD (optional, 2026-10-08) adds forwarding from queued stores:
//            - a load whose YOUNGEST overlapping older store covers all its bytes takes that
//              store's data at the push and completes without the D$ (one cycle, in LQ order);
//              a partial overlap still waits (dependency mask);
//            - an AMO/LR/SC no longer waits for the store queue to drain: its read takes the
//              covering store's data (or reads the D$ if nothing overlaps; a partial overlap
//              waits for the SQ to drain), and its write waits in A_WAITST until every older
//              overlapping store is written (WAW). It still needs the LQ empty (WAR).
//              AMO .aq/.rl are not visible here; with one hart and blocking MMIO this is safe.
//   LSUDQ_AMOQ (optional, needs LSUDQ_FWD) queues AMO/LR/SC in the STORE queue with their
//            operand, like stores: MEM no longer blocks on them. A queued AMO executes at the
//            ROB head (read -> compute -> write, holding the D$ port); once computed its entry
//            carries the new value with dvalid=1, so younger loads forward from it exactly as
//            from a store (an uncomputed AMO entry only makes them wait). Its ROB completion
//            (the old value / SC result) comes after the write ack, or right after compute for
//            LR and a failed SC. The LR reservation is cleared on traps only (a younger branch
//            can now reach MEM between a queued LR and SC). Uncached AMOs, or ones whose PA is
//            not known yet, keep the blocking path.
//   LSUDQ_CQ (optional, 2026-10-09; not with LSUDQ_AMOQ) adds a COMMITTED store queue: the SQ
//            becomes one 2*STORE_QUEUE_DEPTH buffer split by a commit pointer. When the oldest
//            SPECULATIVE store is the ROB head it moves into the committed region and completes
//            at once, so the ROB retires it without waiting for the D$. Committed stores drain
//            to the D$ in order on their own, survive traps, and are never forwarding sources: a
//            load overlapping one waits for its write (dependency mask); forwarding (LSUDQ_FWD)
//            uses the speculative region only. store_drained_o (fence.i, sfence/satp, blocking
//            MMIO/AMO path) covers both regions; interrupts use spec_drained_o; CSRs also wait
//            for cq_busy_o. Uncached stores keep retire-on-ack (blocking path).
///////////////////////////////////////////////////////////////////////////////

module lsudq #(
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
`ifdef LSUDQ_CQ
    , output logic                spec_drained_o   // LQ + speculative stores empty (interrupt boundary)
    , output logic                cq_busy_o        // committed stores not yet written (CSR ordering)
`endif
`ifdef LSUDQ_HEAD_Q
    , output logic [ADDR_WIDTH-1:0] lsu_req_addr_o // address of the access on the port, registered
`endif
`ifdef LSUDQ_BUSY_Q
    , output logic                lsu_txn_busy_q_o // registered copy of lsu_txn_busy_o (from next state)
`endif
);

`ifdef LSUDQ_AMOQ
`ifndef LSUDQ_FWD
    `error "LSUDQ_AMOQ needs LSUDQ_FWD"
`endif
`ifdef LSUDQ_CQ
    `error "LSUDQ_CQ does not support LSUDQ_AMOQ yet"
`endif
`endif
    localparam int LQD = LOAD_QUEUE_DEPTH;
    localparam int LQW = $clog2(LOAD_QUEUE_DEPTH);
`ifdef LSUDQ_CQ
    // one store buffer holding both regions (committed + speculative)
    localparam int SQD = 2 * STORE_QUEUE_DEPTH;
    localparam int SQW = $clog2(2 * STORE_QUEUE_DEPTH);
`else
    localparam int SQD = STORE_QUEUE_DEPTH;
    localparam int SQW = $clog2(STORE_QUEUE_DEPTH);
`endif

    // =====================================================================
    // Request classification
    // =====================================================================
    wire req_ld_raw  = mem_read_i  & ~is_amo_mem_i;
    wire req_st_raw  = mem_write_i & ~is_amo_mem_i;
    wire req_amo_raw = is_amo_mem_i & mem_read_i;   // §3c-ter: inherit the fault gate

    wire q_ok    = lq_en_i & mem_cacheable_i;
    wire ld_elig = req_ld_raw & q_ok;               // goes to LQ
    wire st_elig = req_st_raw & q_ok;               // goes to SQ

`ifdef LSULQ_SV39
    wire [ADDR_WIDTH-1:0] push_pa = lq_pa_i;        // Sv39: PA from the MEM pre-check
`else
    wire [ADDR_WIDTH-1:0] push_pa = mem_addr_mem_i; // Bare: PA == VA
`endif

    // =====================================================================
    // Alignment / byte-select from MEM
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
    logic [7:0]  ld_bsel;                           // bytes the MEM load reads
    load_bsel_decoder u_ld_bsel (
        .addr  (mem_addr_mem_i[2:0]),
        .funct3(mem_fun3_mem_i),
        .bsel  (ld_bsel)
    );

    // =====================================================================
    // Blocking-path context (lsu_ql, LSU_QL_TRAPSAFE built in)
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
    // Store queue
    // =====================================================================
    typedef struct packed {
        logic [ADDR_WIDTH-1:0] addr;    // physical
        logic [2:0]            fun3;
        logic [ROB_BITS-1:0]   rob_id;
        logic [7:0]            wsel;
        logic [63:0]           wdata;   // lane-aligned (AMO: rs2 operand until computed)
`ifdef LSUDQ_AMOQ
        logic                  is_amo;  // AMO/LR/SC entry
        logic [4:0]            amo_op;
        logic                  dvalid;  // wdata/wsel are the memory image (stores; computed AMOs)
`endif
    } sq_ent_t;
    sq_ent_t        sq_mem [SQD];
    logic [SQD-1:0] sq_valid_q;
    logic [SQW-1:0] sq_head_q, sq_tail_q;
    logic [SQW:0]   sq_cnt_q;
    wire     sq_empty = (sq_cnt_q == '0);
    wire     sq_full  = (sq_cnt_q == SQD[SQW:0]);
    sq_ent_t sq_head;
    assign   sq_head  = sq_mem[sq_head_q];
`ifdef LSUDQ_CQ
    // [sq_head_q, sq_cm_q) = COMMITTED stores (retired; still to be written, in order);
    // [sq_cm_q, sq_tail_q) = SPECULATIVE stores (not retired; dropped by a trap). sq_cnt_q counts
    // both, sp_cnt_q the speculative part. A store keeps its slot from push to write, so the
    // load dependency masks stay slot-indexed.
    logic [SQW-1:0] sq_cm_q;
    logic [SQW:0]   sp_cnt_q;
    wire     sp_empty = (sp_cnt_q == '0);
    wire     cq_empty = (sq_cnt_q == sp_cnt_q);
    sq_ent_t sq_cmh;                       // oldest speculative store
    assign   sq_cmh   = sq_mem[sq_cm_q];
    logic [SQD-1:0] cq_mask;               // slots of the committed region
    always_comb begin
        cq_mask = '0;
        for (int k = 0; k < SQD; k++)
            if (k < int'(sq_cnt_q) - int'(sp_cnt_q)) cq_mask[SQW'(sq_head_q + SQW'(k))] = 1'b1;
    end
    logic cq_move;                         // the ROB-head store joins the committed region
`endif

    // =====================================================================
    // Load queue
    // =====================================================================
    typedef struct packed {
        logic [ADDR_WIDTH-1:0] addr;    // physical
        logic [2:0]            fun3;
        logic [ROB_BITS-1:0]   rob_id;
        logic [SQD-1:0]        dep;     // older SQ slots this load overlaps (must be written first)
`ifdef LSUDQ_FWD
        logic                  fwd;      // data forwarded from a queued store at the push
        logic [63:0]           fwd_data; // that store's lane-aligned data (covers every byte read)
`endif
    } lq_ent_t;
    lq_ent_t        lq_mem [LQD];
    logic [LQW-1:0] lq_head_q, lq_tail_q;
    logic [LQW:0]   lq_cnt_q;
    wire     lq_empty = (lq_cnt_q == '0);
    wire     lq_full  = (lq_cnt_q == LQD[LQW:0]);
    lq_ent_t lq_head;
    assign   lq_head  = lq_mem[lq_head_q];

    wire q_empty = lq_empty & sq_empty;

    // The queue access on the D$ port (one at a time, like every other path)
    logic iss_q;          // an LQ/SQ head is on the port, waiting for its ack
    logic iss_st_q;       // ...and it is the SQ head (else the LQ head)
    logic iss_killed_q;   // ...and a trap killed it: finish the handshake, drop the completion
`ifdef LSUDQ_AMOQ
    // Queued AMO execution at the SQ head (holds the D$ port from read to write).
    typedef enum logic [2:0] { QA_IDLE, QA_RD, QA_CMP, QA_FIN, QA_WRW, QA_WR } qa_t;
    qa_t         qa_q;
    logic [63:0] qa_rdata_q;   // memory dword read by the AMO
    logic [63:0] qa_result_q;  // old value / SC result, completed into the ROB after the write
    wire  amo_qelig = req_amo_raw & lq_en_i & mem_cacheable_i;   // MEM AMO goes to the SQ
    logic sq_amo_any;          // an AMO entry is queued (the blocking AMO path must wait)
    always_comb begin
        sq_amo_any = 1'b0;
        for (int i = 0; i < SQD; i++) if (sq_valid_q[i] && sq_mem[i].is_amo) sq_amo_any = 1'b1;
    end
    wire qa_head_lr = (sq_head.amo_op == 5'b00010);
    logic amo_u_done_w, amo_u_wreq_w;     // amo_unit outputs, forward-declared
    wire  qa_cmp_done = (qa_q == QA_CMP) & amo_u_done_w;
    wire  qa_cmp_wr   = qa_cmp_done & ~(qa_head_lr | ~amo_u_wreq_w);
    // amo_unit.result_o is REGISTERED: LR/SC finish (done_o) in the cycle they start, so their
    // result is valid only the cycle after done -- complete then (QA_FIN), exactly like the
    // blocking path's A_DONE. LR / failed SC: no write.
    wire  qa_nowr_pop = (qa_q == QA_FIN);
`endif

    // =====================================================================
    // Blocking transaction FSM (lsu_ql) + re-trigger guard
    // =====================================================================
    typedef enum logic [1:0] { T_IDLE, T_BUSY, T_DONE } tstate_t;
    tstate_t txn_q;

    // Applies only while MEM still holds THAT instruction (see lsulq.sv for why the
    // rob_id compare is needed).
    logic                ld_done_q;
    logic [ROB_BITS-1:0] done_rob_id_q;
    wire                 ld_done = ld_done_q & (mem_rob_id_mem_i == done_rob_id_q);

    logic amo_active;     // forward-declared (driven in the AMO section)

    wire kill_now    = trap_i | rob_flush_i;
    wire txn_resolve = mem_ack_mem_i | mem_err_mem_i;

    // Blocking start: only for accesses no queue takes, and only once BOTH queues are empty.
    wire start_plain = (txn_q == T_IDLE) & ~mem_hold_i & ~ld_done
                     & (req_ld_raw | req_st_raw) & ~(ld_elig | st_elig)
                     & q_empty & ~amo_active & ~kill_now;
    logic ctx_killed_q;

    // Push: the MEM access is accepted and MEM may advance this cycle. No trap term in
    // q_can_take, so lsu_stall_o does not depend on trap_i.
`ifdef LSUDQ_AMOQ
    wire q_can_take = ((ld_elig & ~lq_full) | ((st_elig | amo_qelig) & ~sq_full))
                    & (txn_q == T_IDLE) & ~amo_active;
    wire q_push     = q_can_take & ~ld_done & ~kill_now;
    wire lq_push    = q_push & ld_elig;
    wire sq_push    = q_push & (st_elig | amo_qelig);
`else
    wire q_can_take = ((ld_elig & ~lq_full) | (st_elig & ~sq_full))
                    & (txn_q == T_IDLE) & ~amo_active;
    wire q_push     = q_can_take & ~ld_done & ~kill_now;
    wire lq_push    = q_push & ld_elig;
    wire sq_push    = q_push & st_elig;
`endif

    // Issue (registered: the request goes out the cycle after the start, never in the cycle
    // after an ack -- data_path's dummy_ack FSM leaves REQ_DONE on a request-free cycle).
    wire q_ack    = iss_q & txn_resolve;
    wire ld_ack   = q_ack & ~iss_st_q;
`ifdef LSUDQ_AMOQ
    // st_ack = the SQ head POPS: a store's ack, a queued AMO's write ack, or its no-write end.
    // A queued AMO's READ ack (qa_rd_ack) does not pop.
    wire qa_rd_ack = q_ack & iss_st_q & (qa_q == QA_RD);
    wire st_ack    = (q_ack & iss_st_q & ~(qa_q == QA_RD)) | qa_nowr_pop;
`else
    wire st_ack   = q_ack &  iss_st_q;
`endif
`ifdef LSUDQ_CQ
    // The SQ head on the port is always a COMMITTED store: it drains whenever the port is free
    // (ahead of queued loads, like the head store before). Speculative stores never issue.
    wire sq_ready = ~cq_empty;
`else
    wire sq_ready = ~sq_empty & (sq_head.rob_id == rob_head_i);
`endif
`ifdef LSUDQ_FWD
    // A forwarded head never uses the port (it completes through lq_fwd_go below).
    wire lq_ready = ~lq_empty & ~lq_head.fwd & (lq_head.dep == '0);
    // An AMO parked in A_WAITST lets older stores use the port (they are what it waits for).
    wire amo_waitst;
`ifdef LSUDQ_AMOQ
    // A queued AMO in execution owns the port until its write (qa_wr_start).
    wire port_free = ~iss_q & (txn_q == T_IDLE) & (~amo_active | amo_waitst) & ~mem_hold_i & ~trap_i
                   & (qa_q == QA_IDLE);
    wire qa_wr_start = (qa_q == QA_WRW) & ~iss_q & (txn_q == T_IDLE) & ~mem_hold_i & ~trap_i;
`else
    wire port_free = ~iss_q & (txn_q == T_IDLE) & (~amo_active | amo_waitst) & ~mem_hold_i & ~trap_i;
`endif
`else
    wire lq_ready = ~lq_empty & (lq_head.dep == '0);
    wire port_free = ~iss_q & (txn_q == T_IDLE) & ~amo_active & ~mem_hold_i & ~trap_i;
`endif
    wire start_st  = port_free & sq_ready;
    wire start_ld  = port_free & ~sq_ready & lq_ready;

    // Dependency of the MEM load on queued (older) stores. A slot whose store acks this very
    // cycle is excluded: its bit would be cleared in the same edge.
    logic [SQD-1:0] ld_dep_new;
    always_comb begin
        for (int i = 0; i < SQD; i++)
            ld_dep_new[i] = sq_valid_q[i]
                          & (sq_mem[i].addr[ADDR_WIDTH-1:3] == push_pa[ADDR_WIDTH-1:3])
                          & (|(sq_mem[i].wsel & ld_bsel))
                          & ~(st_ack & (sq_head_q == SQW'(i)));
    end

`ifdef LSUDQ_FWD
    // Youngest queued (= older) store overlapping the MEM access, and whether it covers every
    // byte the access reads. Walk oldest -> youngest from sq_head_q; the last match wins.
    // amo_bsel is the MEM AMO's byte mask (AMO is .w or .d, aligned).
    logic [7:0]  mem_rd_bsel;            // bytes the MEM load/AMO reads
    assign mem_rd_bsel = ld_bsel;        // load_bsel_decoder covers .w/.d AMO sizes too
    logic        fwd_hit, fwd_cover;
    logic [63:0] fwd_src_data;
    logic [SQD-1:0] mem_ovl;             // every overlapping queued store (any age = older)
    always_comb begin
        fwd_hit = 1'b0; fwd_cover = 1'b0; fwd_src_data = '0; mem_ovl = '0;
        for (int k = 0; k < SQD; k++) begin
`ifdef LSUDQ_CQ
            // forwarding sources: the SPECULATIVE region only. An overlap with a committed
            // store alone gives fwd_hit = 0, so the load waits for that store's write (ld_dep_new).
            automatic logic [SQW-1:0] sl = sq_cm_q + SQW'(k);
            if (k < int'(sp_cnt_q) && sq_valid_q[sl]
`else
            automatic logic [SQW-1:0] sl = sq_head_q + SQW'(k);
            if (k < int'(sq_cnt_q) && sq_valid_q[sl]
`endif
                && (sq_mem[sl].addr[ADDR_WIDTH-1:3] == push_pa[ADDR_WIDTH-1:3])
                && (|(sq_mem[sl].wsel & mem_rd_bsel))) begin
                mem_ovl[sl]  = 1'b1;
                fwd_hit      = 1'b1;
`ifdef LSUDQ_AMOQ
                // an AMO entry not yet computed has no data: it is never a forwarding source
                fwd_cover    = sq_mem[sl].dvalid & ((sq_mem[sl].wsel & mem_rd_bsel) == mem_rd_bsel);
`else
                fwd_cover    = ((sq_mem[sl].wsel & mem_rd_bsel) == mem_rd_bsel);
`endif
                fwd_src_data = sq_mem[sl].wdata;
            end
        end
    end
    wire ld_fwd_new = fwd_hit & fwd_cover;   // the pushed load forwards
    // A forwarded LQ head completes without the port, when the single completion port is free.
    wire lq_fwd_go;
`endif

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            txn_q          <= T_IDLE;
            ctx_q          <= '0;
            ld_done_q      <= 1'b0;
            done_rob_id_q  <= '0;
            ctx_killed_q   <= 1'b0;
        end else begin
            if (txn_q == T_IDLE)                  ctx_killed_q <= 1'b0;
            else if (txn_q == T_BUSY && kill_now) ctx_killed_q <= 1'b1;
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
            // Clear before set (last nonblocking assignment wins).
            if (ld_done_q && (mem_rob_id_mem_i != done_rob_id_q))
                ld_done_q <= 1'b0;
            if (q_push) begin
                ld_done_q     <= 1'b1;
                done_rob_id_q <= mem_rob_id_mem_i;
            end
            if (rob_flush_i || trap_i)
                ld_done_q <= 1'b0;
        end
    end

    // ---- queue state ----
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            lq_head_q <= '0; lq_tail_q <= '0; lq_cnt_q <= '0;
            sq_head_q <= '0; sq_tail_q <= '0; sq_cnt_q <= '0; sq_valid_q <= '0;
            iss_q <= 1'b0; iss_st_q <= 1'b0; iss_killed_q <= 1'b0;
            for (int i = 0; i < LQD; i++) lq_mem[i] <= '0;
            for (int i = 0; i < SQD; i++) sq_mem[i] <= '0;
`ifdef LSUDQ_CQ
            sq_cm_q <= '0; sp_cnt_q <= '0;
`endif
`ifdef LSUDQ_CQ
        end else if (trap_i) begin
            // Committed stores are OLDER than the trap: they stay, and a drain already on the
            // port finishes normally -- it pops on its ack, even in this cycle. Only the
            // speculative region and the LQ are dropped; a load on the port finishes killed.
            sq_tail_q <= sq_cm_q;
            sp_cnt_q  <= '0;
            for (int i = 0; i < LQD; i++) lq_mem[i].dep <= '0;
            if (iss_q && iss_st_q) begin                        // committed drain on the port
                lq_head_q <= lq_tail_q; lq_cnt_q <= '0;
                if (txn_resolve) begin
                    iss_q      <= 1'b0;
                    sq_head_q  <= sq_head_q + 1'b1;
                    sq_cnt_q   <= sq_cnt_q - sp_cnt_q - 1'b1;
                    sq_valid_q <= cq_mask & ~(SQD'(1) << sq_head_q);
                end else begin
                    sq_cnt_q   <= sq_cnt_q - sp_cnt_q;
                    sq_valid_q <= cq_mask;
                end
            end else begin
                sq_cnt_q   <= sq_cnt_q - sp_cnt_q;
                sq_valid_q <= cq_mask;
                if (iss_q && !txn_resolve) begin                // load on the port: finish killed
                    iss_killed_q <= 1'b1;
                    lq_tail_q <= lq_head_q + 1'b1; lq_cnt_q <= {{LQW{1'b0}}, 1'b1};
                end else begin
                    lq_head_q <= lq_tail_q; lq_cnt_q <= '0;
                    iss_q <= 1'b0; iss_killed_q <= 1'b0;
                end
            end
`else
        end else if (trap_i) begin
            // Every queued entry is younger than the trap (stores only issue as ROB head, an
            // exception traps only from the head, interrupts wait for empty queues): drop
            // them all. An access already on the port finishes its handshake, killed.
            if (iss_q && !txn_resolve) begin
                iss_killed_q <= 1'b1;
                if (iss_st_q) begin
                    sq_tail_q <= sq_head_q + 1'b1; sq_cnt_q <= {{SQW{1'b0}}, 1'b1};
                    sq_valid_q <= sq_valid_q & (SQD'(1) << sq_head_q);
                    lq_head_q <= lq_tail_q;        lq_cnt_q <= '0;
                end else begin
                    lq_tail_q <= lq_head_q + 1'b1; lq_cnt_q <= {{LQW{1'b0}}, 1'b1};
                    for (int i = 0; i < LQD; i++) lq_mem[i].dep <= '0;
                    sq_head_q <= sq_tail_q;        sq_cnt_q <= '0; sq_valid_q <= '0;
                end
            end else begin
                lq_head_q <= lq_tail_q; lq_cnt_q <= '0;
                sq_head_q <= sq_tail_q; sq_cnt_q <= '0; sq_valid_q <= '0;
                iss_q <= 1'b0; iss_killed_q <= 1'b0;
            end
`endif
        end else begin
            // push
            if (lq_push) begin
`ifdef LSUDQ_FWD
                lq_mem[lq_tail_q] <= '{addr: push_pa, fun3: mem_fun3_mem_i,
                                       rob_id: mem_rob_id_mem_i,
                                       dep: ld_fwd_new ? '0 : ld_dep_new,
                                       fwd: ld_fwd_new, fwd_data: fwd_src_data};
`else
                lq_mem[lq_tail_q] <= '{addr: push_pa, fun3: mem_fun3_mem_i,
                                       rob_id: mem_rob_id_mem_i, dep: ld_dep_new};
`endif
                lq_tail_q <= lq_tail_q + 1'b1;
            end
            if (sq_push) begin
`ifdef LSUDQ_AMOQ
                // AMO: wsel = the bytes it reads/writes (so overlapping loads wait), wdata =
                // rs2 operand, dvalid = 0 until computed. (mem_write_i is 0 for atomics.)
                sq_mem[sq_tail_q] <= '{addr: push_pa, fun3: mem_fun3_mem_i,
                                       rob_id: mem_rob_id_mem_i,
                                       wsel: amo_qelig ? ld_bsel : st_bsel,
                                       wdata: amo_qelig ? rs2_data_mem_i : st_wdata_aligned,
                                       is_amo: amo_qelig, amo_op: amo_op_mem_i,
                                       dvalid: ~amo_qelig};
`else
                sq_mem[sq_tail_q] <= '{addr: push_pa, fun3: mem_fun3_mem_i,
                                       rob_id: mem_rob_id_mem_i, wsel: st_bsel,
                                       wdata: st_wdata_aligned};
`endif
                sq_tail_q <= sq_tail_q + 1'b1;
            end
`ifdef LSUDQ_AMOQ
            // computed AMO: its entry becomes the memory image (write data + strobe) so younger
            // loads (and the write itself) use it exactly like a store entry
            if (qa_cmp_wr) begin
                sq_mem[sq_head_q].wdata  <= qa_wdata_aligned;
                sq_mem[sq_head_q].wsel   <= qa_bsel;
                sq_mem[sq_head_q].dvalid <= 1'b1;
            end
`endif
            // a store ack clears its slot in every queued load's dependency mask (the load
            // pushed this cycle already excludes it, see ld_dep_new)
            if (st_ack)
                for (int i = 0; i < LQD; i++) lq_mem[i].dep[sq_head_q] <= 1'b0;
            // issue / complete
`ifdef LSUDQ_AMOQ
            if (q_ack) begin
                iss_q <= 1'b0; iss_killed_q <= 1'b0;
                if (iss_st_q) begin if (!qa_rd_ack) sq_head_q <= sq_head_q + 1'b1; end
                else          lq_head_q <= lq_head_q + 1'b1;
            end else if (start_st | start_ld | qa_wr_start) begin
                iss_q    <= 1'b1;
                iss_st_q <= start_st | qa_wr_start;
            end
            if (qa_nowr_pop) sq_head_q <= sq_head_q + 1'b1;   // LR / failed SC: done, no write
`else
            if (q_ack) begin
                iss_q <= 1'b0; iss_killed_q <= 1'b0;
                if (iss_st_q) sq_head_q <= sq_head_q + 1'b1;
                else          lq_head_q <= lq_head_q + 1'b1;
            end else if (start_st | start_ld) begin
                iss_q    <= 1'b1;
                iss_st_q <= start_st;
            end
`endif
`ifdef LSUDQ_FWD
            if (lq_fwd_go) lq_head_q <= lq_head_q + 1'b1;   // never with a load q_ack (see lq_fwd_go)
`endif
            sq_valid_q <= (sq_valid_q | ({SQD{sq_push}} & (SQD'(1) << sq_tail_q)))
                                      & ~({SQD{st_ack}} & (SQD'(1) << sq_head_q));
`ifdef LSUDQ_FWD
            lq_cnt_q <= lq_cnt_q + {{LQW{1'b0}}, lq_push} - {{LQW{1'b0}}, ld_ack | lq_fwd_go};
`else
            lq_cnt_q <= lq_cnt_q + {{LQW{1'b0}}, lq_push} - {{LQW{1'b0}}, ld_ack};
`endif
            sq_cnt_q <= sq_cnt_q + {{SQW{1'b0}}, sq_push} - {{SQW{1'b0}}, st_ack};
`ifdef LSUDQ_CQ
            // commit move: the oldest speculative store crosses into the committed region
            if (cq_move) sq_cm_q <= sq_cm_q + 1'b1;
            sp_cnt_q <= sp_cnt_q + {{SQW{1'b0}}, sq_push} - {{SQW{1'b0}}, cq_move};
`endif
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
`ifdef LSUDQ_FWD
        , A_WAITST    // write computed; waiting for older overlapping stores to be written
`endif
    } astate_t;
    astate_t amo_q;

    logic [DATA_WIDTH-1:0] amo_rdata_q;
    logic                  amo_killed_q;
    // amo_unit.wdata_o is COMBINATIONAL and defaults to '0 (amo_unit.sv:183);
    // it is only valid while the unit is in EXECUTE (or IDLE+enable for SC).
    // By A_STORE the unit is back in IDLE, so the store-back MUST use a latched
    // copy or every AMO writes zero.
    logic [DATA_WIDTH-1:0] amo_wdata_q;

`ifdef LSUDQ_FWD
    // AMO with forwarding: older loads must be done (WAR); older stores may still be queued.
    // Its read forwards from a covering store, reads the D$ if nothing overlaps, and waits for
    // the SQ to drain on a partial overlap. It takes the port only when no queue access is on
    // it or starting this cycle (stores win the port).
    logic [SQD-1:0] amo_dep_q;           // older overlapping stores its WRITE must follow
    // The compare needs the AMO's PHYSICAL address (push_pa): valid when lq_en_i (Bare, or a
    // passed Sv39 pre-check). Uncached AMOs, or an unknown PA, keep the old rule (SQ empty) so
    // device ordering against older queued stores is unchanged.
    wire amo_src_ok = sq_empty | (lq_en_i & mem_cacheable_i & (~fwd_hit | fwd_cover));
`ifdef LSUDQ_AMOQ
    // blocking path only for AMOs the SQ does not take, never alongside a queued AMO
    // (they share amo_unit and its reservation)
    // F14 (perf/fetch-pipeline, merged 2026-10-13): never start in a trap cycle -- the A_IDLE
    // arm clears amo_killed_q, so an AMO started then would read-modify-write for a flushed op.
    wire amo_start = (amo_q == A_IDLE) & req_amo_raw & ~amo_done_here & ~trap_i & ~amo_qelig & ~sq_amo_any
                   & (qa_q == QA_IDLE)
                   & ~mem_hold_i & (txn_q == T_IDLE) & lq_empty
                   & ~iss_q & ~start_st & amo_src_ok;
`elsif LSUDQ_CQ
    // committed stores are not forwarding sources: the AMO also waits until none is pending
    wire amo_start = (amo_q == A_IDLE) & req_amo_raw & ~amo_done_here & ~trap_i
                   & ~mem_hold_i & (txn_q == T_IDLE) & lq_empty & cq_empty
                   & ~iss_q & ~start_st & amo_src_ok;
`else
    wire amo_start = (amo_q == A_IDLE) & req_amo_raw & ~amo_done_here & ~trap_i
                   & ~mem_hold_i & (txn_q == T_IDLE) & lq_empty
                   & ~iss_q & ~start_st & amo_src_ok;
`endif
    wire amo_fwd   = fwd_hit & fwd_cover;
    assign amo_waitst = (amo_q == A_WAITST);
    wire amo_store_go = amo_waitst & (amo_dep_q == '0) & ~iss_q & ~start_st;
`else
    // An AMO also waits for both queues to drain (program order).
    wire amo_start = (amo_q == A_IDLE) & req_amo_raw & ~amo_done_here & ~trap_i
                   & ~mem_hold_i & (txn_q == T_IDLE) & q_empty;
`endif

    assign amo_active = (amo_q != A_IDLE);

    // amo_unit interface
    logic                  amo_u_done, amo_u_wreq, amo_u_isword;
    logic [DATA_WIDTH-1:0] amo_u_wdata, amo_u_result, amo_u_addr;
    wire                   amo_compute_en = (amo_q == A_COMPUTE);
    wire                   amo_is_lr = (amo_op_q == 5'b00010);

`ifdef LSUDQ_AMOQ
    // ONE amo_unit for both paths (one LR reservation). The queued path feeds it from the SQ
    // head while computing. Reservation cleared on traps only: with AMOs queued, a younger
    // branch/jump reaches MEM between a queued LR and SC, and flush_rst would fail every SC.
    wire qa_cmp = (qa_q == QA_CMP);
    amo_unit #(.DATA_WIDTH(DATA_WIDTH)) u_amo (
        .clk            (clk),
        .rst_n          (reset_n),
        .enable_i       (amo_compute_en | qa_cmp),
        .amo_op_i       (qa_cmp ? sq_head.amo_op : amo_op_q),
        .amo_funct3_i   (qa_cmp ? sq_head.fun3   : amo_ctx.fun3),
        .rdata_i        (qa_cmp ? qa_rdata_q     : amo_rdata_q),
        .rs2_data_i     (qa_cmp ? sq_head.wdata  : amo_rs2_q),
        .addr_i         (qa_cmp ? sq_head.addr   : amo_ctx.addr),
        .flush_i        (trap_i),
`else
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
`endif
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
`ifdef LSUDQ_AMOQ
    assign amo_u_done_w = amo_u_done;
    assign amo_u_wreq_w = amo_u_wreq;
    // Queued AMO write image, from amo_unit.wdata_o in the compute-done cycle (it is only valid
    // while the unit executes; captured into the SQ entry right then).
    logic [7:0]  qa_bsel;
    logic [63:0] qa_wdata_aligned;
    load_bsel_decoder u_qa_bsel (
        .addr  (sq_head.addr[2:0]),
        .funct3(sq_head.fun3),
        .bsel  (qa_bsel)
    );
    store_aligner u_qa_store_align (
        .wdata       (amo_u_wdata),
        .store_type  (store_t'(sq_head.fun3[1:0])),
        .addr        (sq_head.addr[2:0]),
        .mem_write   (1'b1),
        .wsel        (),
        .aligned_data(qa_wdata_aligned)
    );
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            qa_q <= QA_IDLE; qa_rdata_q <= '0; qa_result_q <= '0;
        end else if (trap_i) begin
            qa_q <= QA_IDLE;      // (cannot happen at the ROB head; the SQ is dropped anyway)
        end else begin
            case (qa_q)
                QA_IDLE: if (start_st && sq_head.is_amo) qa_q <= QA_RD;
                QA_RD:   if (qa_rd_ack) begin qa_rdata_q <= mem_rdata_mem_i; qa_q <= QA_CMP; end
                QA_CMP:  if (qa_cmp_done) qa_q <= qa_cmp_wr ? QA_WRW : QA_FIN;
                QA_FIN:  qa_q <= QA_IDLE;            // completes + pops (qa_nowr_pop)
                QA_WRW:  begin
                             qa_result_q <= amo_u_result;   // registered result, valid after done
                             if (qa_wr_start) qa_q <= QA_WR;
                         end
                QA_WR:   if (q_ack) qa_q <= QA_IDLE;
                default: qa_q <= QA_IDLE;
            endcase
        end
    end
`endif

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
`ifdef LSUDQ_FWD
            amo_dep_q     <= '0;
`endif
        end else begin
            // Trap mid-AMO: suppress the write but still walk to A_DONE so the
            // ROB entry retires. Abandoning it wedges the head (rob.sv:343).
            if (trap_i && amo_active) amo_killed_q <= 1'b1;

            case (amo_q)
                A_IDLE: if (amo_start) begin
`ifdef LSUDQ_FWD
                    amo_q          <= amo_fwd ? A_COMPUTE : A_LOAD;
                    if (amo_fwd) amo_rdata_q <= fwd_src_data;   // forwarded read
                    amo_dep_q      <= mem_ovl & ~({SQD{st_ack}} & (SQD'(1) << sq_head_q));
`else
                    amo_q          <= A_LOAD;
`endif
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
`ifdef LSUDQ_FWD
                    else                                          amo_q <= A_WAITST;
`else
                    else                                          amo_q <= A_STORE;
`endif
                end
`ifdef LSUDQ_FWD
                A_WAITST: if (amo_killed_q || trap_i) amo_q <= A_DONE;   // trap: no write
                          else if (amo_store_go)      amo_q <= A_STORE;
`endif
                A_STORE: if (mem_ack_mem_i | mem_err_mem_i) amo_q <= A_DONE;
                A_DONE: begin
                    amo_q         <= A_IDLE;
                    amo_done_q    <= 1'b1;
                    amo_done_id_q <= amo_ctx.rob_id;
                end
                default: amo_q <= A_IDLE;
            endcase

`ifdef LSUDQ_FWD
            // older overlapping stores drain from the SQ (st_ack pops sq_head_q)
            if (st_ack) amo_dep_q[sq_head_q] <= 1'b0;
            if (trap_i) amo_dep_q <= '0;
`endif
            if (amo_done_q && (mem_rob_id_mem_i != amo_done_id_q))
                amo_done_q <= 1'b0;
            if (rob_flush_i || trap_i)
                amo_done_q <= 1'b0;
        end
    end

    // =====================================================================
    // Memory request mux (AMO, queued access and blocking access are exclusive)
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
`ifdef LSUDQ_AMOQ
        end else if (iss_q && iss_st_q && qa_q == QA_RD) begin   // queued AMO: read phase
            mem_addr_mem_o  = sq_head.addr;
            mem_wdata_mem_o = '0;
            mem_fun3_mem_o  = sq_head.fun3;
            mem_read_mem_o  = 1'b1;
            mem_write_mem_o = 1'b0;
`endif
        end else if (iss_q && iss_st_q) begin                     // store, or queued AMO write
            mem_addr_mem_o  = sq_head.addr;
            mem_wdata_mem_o = sq_head.wdata;
            mem_fun3_mem_o  = sq_head.fun3;
            mem_read_mem_o  = 1'b0;
            mem_write_mem_o = 1'b1;
        end else if (iss_q) begin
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

    assign mem_wsel_mem_o = amo_store_issue      ? amo_st_bsel
`ifdef LSUDQ_AMOQ
                          : (iss_q && iss_st_q && qa_q == QA_RD) ? 8'h00
`endif
                          : (iss_q &&  iss_st_q) ? sq_head.wsel
                          : iss_q                ? 8'h00
                          : ((txn_q == T_BUSY && ctx_killed_q && ctx_q.is_st) ? ctx_q.wsel : st_bsel);

`ifdef LSUDQ_BUSY_Q
`ifndef LSUDQ_CQ
    `error "LSUDQ_BUSY_Q: next-state derived for the LSUDQ_CQ trap arm only"
`endif
`ifdef LSUDQ_AMOQ
    `error "LSUDQ_BUSY_Q is proven only without LSUDQ_AMOQ"
`endif
`ifndef LSULQ_SV39
    `error "LSUDQ_BUSY_Q mirrors the LSULQ_SV39 form of lsu_txn_busy_o"
`endif
    // LSUDQ_BUSY_Q (200 MHz plan, 2026-10-15): lsu_txn_busy as a FLOP, computed from the next state
    // of its three terms, for the D-MMU VA select in data_path. The live decode
    // (FSM_onehot amo_q / txn_q / iss_q, fo 111) headed the 150 MHz r1 front:
    // -> dmmu VA -> D-TLB -> PMA/PMP -> D$ adapter / precheck. Next states (same arms as the
    // always_ff blocks above): txn T_IDLE->T_BUSY on start_plain, T_BUSY->T_IDLE on txn_resolve;
    // amo leaves A_IDLE on amo_start and returns from A_DONE; iss_q (CQ): a trap keeps only an
    // unresolved access on the port, otherwise q_ack clears and start_st/start_ld set.
    // a_busy_q checks busy_q == lsu_txn_busy_o every cycle.
    wire txn_busy_n = ((txn_q == T_IDLE) & start_plain) | ((txn_q == T_BUSY) & ~txn_resolve);
    wire amo_busy_n = ((amo_q == A_IDLE) & amo_start)
                    | (amo_q == A_LOAD) | (amo_q == A_COMPUTE) | (amo_q == A_STORE)
`ifdef LSUDQ_FWD
                    | (amo_q == A_WAITST)
`endif
                    ;
    wire iss_busy_n = trap_i ? (iss_q & ~txn_resolve) : (~q_ack & (iss_q | start_st | start_ld));
    (* max_fanout = 24 *) logic busy_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) busy_q <= 1'b0;
        else          busy_q <= txn_busy_n | amo_busy_n | iss_busy_n;
    assign lsu_txn_busy_q_o = busy_q;
`ifndef SYNTHESIS
    a_busy_q: assert property (@(posedge clk) disable iff (!reset_n) busy_q == lsu_txn_busy_o);
`endif
`endif
`ifndef SYNTHESIS
    // sim-only: cycles in which store data (mem_wdata_frw_mem / st_wdata_aligned) is sampled --
    // a store push, an AMO start (rs2), a blocking store on the port. data_path's
    // a_wdata_q_equiv (LSUDQ_WDATA_Q) checks the new store-data select against the old there.
    wire wdata_sample_st = sq_push | amo_start | ((txn_q == T_BUSY) & ~ctx_killed_q & ctx_q.is_st);
`endif
`ifdef LSUDQ_HEAD_Q
`ifdef LSUDQ_FWD
    `error "LSUDQ_HEAD_Q is proven only without LSUDQ_FWD (A_WAITST lets queued stores issue mid-AMO)"
`endif
`ifdef LSUDQ_AMOQ
    `error "LSUDQ_HEAD_Q is proven only without LSUDQ_AMOQ"
`endif
    // LSUDQ_HEAD_Q (200 MHz plan, cut Q, 2026-10-14): the address of the access on the port as ONE
    // register, so the D-MMU VA select in data_path reads a flop instead of
    // lq_head_q/sq_head_q (fo 52-78) -> lq_mem/sq_mem read -> request mux. Loaded on every start;
    // the starts are exclusive (start_plain needs both queues empty, amo_start needs q_empty and
    // no AMO is active while a queue access starts), and the source each start loads is the
    // value the request mux shows for the whole access:
    //   start_plain -> ctx_q.addr = mem_addr_mem_i;  amo_start -> amo_ctx.addr = mem_addr_mem_i;
    //   start_st -> sq_head.addr and start_ld -> lq_head.addr (the head does not move and its
    //   entry is not rewritten until the access acks; a trap keeps the issued entry).
    // In AMO A_COMPUTE/A_DONE the old mux showed 0 with no access; the D-MMU outputs are
    // access-gated there. a_req_addr_q checks every presented access.
    logic [ADDR_WIDTH-1:0] req_addr_q;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n)                     req_addr_q <= '0;
        else if (start_plain | amo_start) req_addr_q <= mem_addr_mem_i;
        else if (start_st)                req_addr_q <= sq_head.addr;
        else if (start_ld)                req_addr_q <= lq_head.addr;
    assign lsu_req_addr_o = req_addr_q;
`ifndef SYNTHESIS
    a_req_addr_q: assert property (@(posedge clk) disable iff (!reset_n)
        (mem_read_mem_o | mem_write_mem_o) |-> (req_addr_q == mem_addr_mem_o));
`endif
`endif

    // Observability aliases (tb_mig_top GUARDCNT probes these names).
    wire load_in_progress  = ((txn_q == T_BUSY) & ctx_q.is_ld) | (iss_q & ~iss_st_q);
    wire store_in_progress = ((txn_q == T_BUSY) & ctx_q.is_st) | (iss_q &  iss_st_q);

    // =====================================================================
    // Load return alignment (from the LQ head for a queued load)
    // =====================================================================
    logic [63:0] ld_aligned;
    wire         ld_from_q = iss_q & ~iss_st_q;
    load_aligner u_load_align (
        .addr        (ld_from_q ? lq_head.addr[2:0] : ctx_q.addr[2:0]),
        .fun3        (ld_from_q ? lq_head.fun3      : ctx_q.fun3),
        .rdata       (mem_rdata_mem_i),
        .aligned_data(ld_aligned)
    );

    // =====================================================================
    // ROB completion (single port; blocking / queued / AMO are exclusive). Registered.
    // A queued access killed by a trap, or acking in the trap cycle, completes nothing.
    // =====================================================================
    wire plain_done = (txn_q == T_BUSY) & txn_resolve;
`ifdef LSUDQ_AMOQ
    wire q_done     = q_ack & ~qa_rd_ack & ~iss_killed_q & ~trap_i;   // an AMO read ack is not the end
`elsif LSUDQ_CQ
    wire q_done     = q_ack & ~iss_st_q & ~iss_killed_q & ~trap_i;   // a store drain completes nothing
`else
    wire q_done     = q_ack & ~iss_killed_q & ~trap_i;
`endif
    wire amo_done   = (amo_q == A_DONE);
`ifdef LSUDQ_CQ
    // Commit move: the oldest speculative store is the ROB head -> it joins the committed region
    // and completes now, so the ROB retires it without waiting for its D$ write. Takes the single
    // completion port only in a cycle no load ack, blocking access or AMO needs it.
    // Gated by trap_i only, NOT rob_flush_i: the ROB-head store is older than anything a
    // non-trap flush removes, and sfence.vma/fence.i hold flush_rst while they wait for
    // store_drained -- gating on it deadlocks them (found by L15).
    assign cq_move = ~sp_empty & (sq_cmh.rob_id == rob_head_i) & ~trap_i
                   & ~(q_ack & ~iss_st_q) & ~plain_done & ~amo_done;
`endif
`ifdef LSUDQ_FWD
    // Forwarded LQ head: completes when no other completion uses the port this cycle.
`ifdef LSUDQ_AMOQ
    assign lq_fwd_go = ~lq_empty & lq_head.fwd & ~q_ack & ~plain_done & ~amo_done & ~trap_i
                     & ~qa_nowr_pop;
`elsif LSUDQ_CQ
    assign lq_fwd_go = ~lq_empty & lq_head.fwd & ~q_ack & ~plain_done & ~amo_done & ~trap_i
                     & ~cq_move;
`else
    assign lq_fwd_go = ~lq_empty & lq_head.fwd & ~q_ack & ~plain_done & ~amo_done & ~trap_i;
`endif
    logic [63:0] fwd_aligned;
    load_aligner u_fwd_align (
        .addr        (lq_head.addr[2:0]),
        .fun3        (lq_head.fun3),
        .rdata       (lq_head.fwd_data),
        .aligned_data(fwd_aligned)
    );
`endif

    logic                  rob_cmpl_q;
    logic [ROB_BITS-1:0]   rob_id_q;
    logic [DATA_WIDTH-1:0] rob_data_q;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            rob_cmpl_q <= 1'b0;
            rob_id_q   <= '0;
            rob_data_q <= '0;
        end else begin
`ifdef LSUDQ_CQ
            // exclusive by construction: cq_move excludes load acks / plain / AMO completions,
            // lq_fwd_go excludes all of them and cq_move; a store drain (q_ack & iss_st_q)
            // completes nothing (q_done)
            rob_cmpl_q <= (plain_done & ~ctx_killed_q & ~kill_now) | q_done | amo_done | cq_move
`ifdef LSUDQ_FWD
                        | lq_fwd_go
`endif
                        ;
            rob_id_q   <= cq_move   ? sq_cmh.rob_id
`ifdef LSUDQ_FWD
                        : lq_fwd_go ? lq_head.rob_id
`endif
                        : amo_done  ? amo_ctx.rob_id
                        : q_ack     ? lq_head.rob_id
                        :             ctx_q.rob_id;
            rob_data_q <= cq_move   ? '0
`ifdef LSUDQ_FWD
                        : lq_fwd_go ? fwd_aligned
`endif
                        : amo_done  ? amo_u_result
                        : q_ack     ? ld_aligned
                        : (ctx_q.is_ld ? ld_aligned : '0);
`else
`ifdef LSUDQ_FWD
`ifdef LSUDQ_AMOQ
            rob_cmpl_q <= (plain_done & ~ctx_killed_q & ~kill_now) | q_done | amo_done | lq_fwd_go
                        | qa_nowr_pop;
            rob_id_q   <= qa_nowr_pop       ? sq_head.rob_id
                        : lq_fwd_go         ? lq_head.rob_id
`else
            rob_cmpl_q <= (plain_done & ~ctx_killed_q & ~kill_now) | q_done | amo_done | lq_fwd_go;
            rob_id_q   <= lq_fwd_go         ? lq_head.rob_id
`endif
                        : amo_done          ? amo_ctx.rob_id
`else
            rob_cmpl_q <= (plain_done & ~ctx_killed_q & ~kill_now) | q_done | amo_done;
            rob_id_q   <= amo_done          ? amo_ctx.rob_id
`endif
                        : (q_ack & iss_st_q) ? sq_head.rob_id
                        : q_ack              ? lq_head.rob_id
                        :                      ctx_q.rob_id;
`ifdef LSUDQ_FWD
`ifdef LSUDQ_AMOQ
            rob_data_q <= qa_nowr_pop ? amo_u_result
                        : (q_ack & iss_st_q & sq_head.is_amo) ? qa_result_q
                        : lq_fwd_go ? fwd_aligned
                        : amo_done ? amo_u_result
`else
            rob_data_q <= lq_fwd_go ? fwd_aligned
                        : amo_done ? amo_u_result
`endif
`else
            rob_data_q <= amo_done ? amo_u_result
`endif
                        : q_ack    ? (iss_st_q ? '0 : ld_aligned)
                        : (ctx_q.is_ld ? ld_aligned : '0);
`endif
        end
    end
    assign lsu_rob_complete_o = rob_cmpl_q;
    assign lsu_rob_id_o       = rob_id_q;
    assign lsu_rob_data_o     = rob_data_q;

    // =====================================================================
    // Pipeline stall: a queueable access stalls only while its queue is full.
    // =====================================================================
`ifdef LSUDQ_AMOQ
    assign lsu_stall_o = ((req_ld_raw | req_st_raw | (req_amo_raw & amo_qelig)) & ~ld_done & ~q_can_take)
                       | (txn_q == T_BUSY)
                       | amo_active
                       | (req_amo_raw & ~amo_qelig & ~amo_done_here);
`else
    assign lsu_stall_o = ((req_ld_raw | req_st_raw) & ~ld_done & ~q_can_take)
                       | (txn_q == T_BUSY)
                       | amo_active
                       | (req_amo_raw & ~amo_done_here);
`endif

`ifdef LSULQ_SV39
    // Only an access ON the port counts (the Sv39 pre-check may borrow the D-MMU otherwise).
    assign lsu_txn_busy_o = (txn_q != T_IDLE) | amo_active | iss_q;
`else
    assign lsu_txn_busy_o = (txn_q != T_IDLE) | amo_active | ~q_empty;
`endif

    assign lq_bg_req_o = iss_q;
`ifdef LSUDQ_CQ
    // entries that still hold a ROB id (the exception hold and the CSR wait use this);
    // committed stores are reported separately (cq_busy_o) and survive traps
    assign lq_busy_o      = ~(lq_empty & sp_empty);
    assign spec_drained_o = lq_empty & sp_empty;
    assign cq_busy_o      = ~cq_empty;
`else
    assign lq_busy_o   = ~q_empty;
`endif

    // Load-use hazard for a load in MEM (queued loads: the ROB read path holds consumers).
    assign load_hazard_o = req_ld_raw &
                           ((rd_mem_i != 5'd0) &&
                            ((rd_mem_i == rs1_id_i) || (rd_mem_i == rs2_id_i)));

    // =====================================================================
    // Tie-offs for the queue-era ROB/store handshake: a store retires on `complete` only.
    // =====================================================================
    assign lsu_st_comp_valid_o   = 1'b0;
    assign lsu_st_direct_valid_o = 1'b0;
    assign lsu_st_rob_id_o       = '0;
    assign lsu_comm_rob_id_o     = '0;
    assign lsu_rob_stall_o       = 1'b0;
    assign lsu_amo_set_store_o   = 1'b0;
    assign lsu_amo_rob_id_o      = '0;
    // "LSU holds no buffered access": fence.i's D$ drain, sfence.vma and the interrupt
    // boundary wait for both queues to be empty.
    assign store_drained_o = q_empty;

    wire _unused = &{1'b0, rob_commit_valid_i, rob_commit_rob_id_i,
                     rob_head_is_store_i, rob_n_i, rob_flush_rob_id_i,
                     mem_rd_mem_i, st_cancel_i, st_cancel_rob_id_i};

`ifdef VERILATOR
    // Sim-only checks.
    always_ff @(posedge clk) if (reset_n) begin
        // an access is never queued twice
        if (q_push)
            for (int i = 0; i < LQD + SQD; i++) begin
                if (i < LQD) begin
                    if (i < int'(lq_cnt_q) && !(i == 0 && iss_killed_q && !iss_st_q)
                        && lq_mem[LQW'(lq_head_q + LQW'(i))].rob_id == mem_rob_id_mem_i)
                        $error("lsudq: rob_id %0d queued twice (LQ)", mem_rob_id_mem_i);
`ifdef LSUDQ_CQ
                // committed stores have retired: their (stale) rob_ids may be reused
                end else if ((i - LQD) < int'(sp_cnt_q)
                        && sq_mem[SQW'(sq_cm_q + SQW'(i - LQD))].rob_id == mem_rob_id_mem_i)
                        $error("lsudq: rob_id %0d queued twice (SQ)", mem_rob_id_mem_i);
`else
                end else if ((i - LQD) < int'(sq_cnt_q) && !((i - LQD) == 0 && iss_killed_q && iss_st_q)
                        && sq_mem[SQW'(sq_head_q + SQW'(i - LQD))].rob_id == mem_rob_id_mem_i)
                        $error("lsudq: rob_id %0d queued twice (SQ)", mem_rob_id_mem_i);
`endif
            end
        // a queued load never issues while an overlapping older store is still queued
        if (start_ld)
            for (int i = 0; i < SQD; i++)
                if (sq_valid_q[i] && lq_head.dep[i])
                    $error("lsudq: load rob_id %0d issued ahead of overlapping store slot %0d",
                           lq_head.rob_id, i);
    end
`ifdef LSUDQ_CQ
    // Committed-store scoreboard: every store that commits is written exactly once, in commit
    // order, with the address/strobe/data it committed with; a trap never touches the committed
    // region; nothing is lost at the end.
    typedef struct packed { logic [ADDR_WIDTH-1:0] addr; logic [7:0] wsel; logic [63:0] wdata; } cq_sb_t;
    cq_sb_t cq_sb[$];
    longint cq_moved = 0, cq_written = 0;
    always_ff @(posedge clk) if (reset_n) begin
        if (cq_move) begin
            automatic cq_sb_t e;
            e.addr = sq_cmh.addr; e.wsel = sq_cmh.wsel; e.wdata = sq_cmh.wdata;
            cq_sb.push_back(e);
            cq_moved++;
        end
        if (q_ack && iss_st_q) begin
            if (cq_sb.size() == 0)
                $error("lsudq-cq: store written with no committed store pending");
            else begin
                if (cq_sb[0].addr != sq_head.addr || cq_sb[0].wsel != sq_head.wsel
                    || cq_sb[0].wdata != sq_head.wdata)
                    $error("lsudq-cq: written store %h/%h/%h != next committed %h/%h/%h",
                           sq_head.addr, sq_head.wsel, sq_head.wdata,
                           cq_sb[0].addr, cq_sb[0].wsel, cq_sb[0].wdata);
                void'(cq_sb.pop_front());
            end
            cq_written++;
        end
        if (int'(sq_cnt_q) - int'(sp_cnt_q) != cq_sb.size() + ((q_ack && iss_st_q) ? 1 : 0) - (cq_move ? 1 : 0))
            $error("lsudq-cq: committed region holds %0d stores, scoreboard %0d",
                   sq_cnt_q - sp_cnt_q, cq_sb.size());
        if (start_st && !cq_mask[sq_head_q])
            $error("lsudq-cq: a speculative store reached the D$ port");
`ifdef LSUDQ_FWD
        // forwarding source = the youngest overlapping store over the WHOLE buffer, and it is
        // speculative (an overlap with a committed store must make the load wait instead)
        if (lq_push && ld_fwd_new) begin
            automatic int y = -1;
            for (int k = 0; k < int'(sq_cnt_q); k++) begin
                automatic logic [SQW-1:0] s2 = sq_head_q + SQW'(k);
                if (sq_valid_q[s2] && (sq_mem[s2].addr[ADDR_WIDTH-1:3] == push_pa[ADDR_WIDTH-1:3])
                    && (|(sq_mem[s2].wsel & mem_rd_bsel))) y = int'(s2);
            end
            if (y < 0 || cq_mask[SQW'(y)] || sq_mem[SQW'(y)].wdata != fwd_src_data)
                $error("lsudq-cq: load rob_id %0d forwarded from a wrong/committed store (slot %0d)",
                       mem_rob_id_mem_i, y);
        end
`endif
    end
    final if (cq_moved != cq_written + longint'(cq_sb.size()))
        $error("lsudq-cq: %0d stores committed, %0d written, %0d pending", cq_moved, cq_written, cq_sb.size());
    final $display("LSUDQ_CQ: %0d stores committed early, %0d written, %0d pending at end",
                   cq_moved, cq_written, cq_sb.size());
`endif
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
    (* mark_debug = "true" *) wire [2:0] ila_sq_cnt      = sq_cnt_q[2:0];
    (* mark_debug = "true" *) wire       ila_lq_issue    = iss_q;
    (* mark_debug = "true" *) wire       ila_lq_killed   = iss_killed_q;
`endif

endmodule
