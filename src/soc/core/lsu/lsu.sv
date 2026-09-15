module lsu #(
    parameter ADDR_WIDTH = 64,
    parameter DATA_WIDTH = 64,
    parameter ROB_BITS    = 5,
    parameter LOAD_QUEUE_DEPTH  = 4,
    parameter STORE_QUEUE_DEPTH = 4

) (
    input logic clk,
    input logic reset_n,

    // interface to MEM stage for loads/stores
    input logic [ADDR_WIDTH-1:0] mem_addr_mem_i,
    input logic [DATA_WIDTH-1:0] mem_wdata_mem_i,
    input logic [2:0]            mem_fun3_mem_i,
    input logic [4:0]            mem_rd_mem_i,
    input logic                  mem_read_i,
    input logic                  mem_write_i,
    input logic [ROB_BITS-1:0]   mem_rob_id_mem_i,

    // AMO support from MEM stage
    input logic                  is_amo_mem_i,
    input logic [4:0]            amo_op_mem_i,
    input logic [DATA_WIDTH-1:0] rs2_data_mem_i,

    // interface to memory system
    output logic [ADDR_WIDTH-1:0] mem_addr_mem_o,
    output logic [DATA_WIDTH-1:0] mem_wdata_mem_o,
    output logic [2:0]            mem_fun3_mem_o,
    output logic                  mem_read_mem_o,
    output logic                  mem_write_mem_o,
    output logic [7:0]            mem_wsel_mem_o,
    input  logic                  mem_ack_mem_i,
    input  logic                  mem_err_mem_i,

    // Hold: prevents starting a memory transaction when D-cache will suppress it
    input  logic                  mem_hold_i,


    // hazard detection interface
    input  logic [4:0]            rd_mem_i,
    input  logic [4:0]            rs1_id_i,
    input  logic [4:0]            rs2_id_i,
    output logic                  load_hazard_o,


    input  logic [DATA_WIDTH-1:0]    mem_rdata_mem_i,

    // interface to ROB for completion
    output logic                  lsu_rob_complete_o,
`ifdef ROB_GEN_TAG
    input  logic [2:0]            rob_gen_query_val_i,  // tag of the rob_id being enqueued
`ifdef STQ_GEN_TAG
    input  logic [2:0]            rob_head_gen_i,       // gen of the ROB head (commit side)
`endif
    output logic [ROB_BITS-1:0]   rob_gen_query_id_o,   // ...which rob_id we are asking about
    output logic [2:0]            lsu_rob_gen_o,        // tag returned with the completion
`endif
    output logic [ROB_BITS-1:0]   lsu_rob_id_o,
    output logic [ROB_BITS-1:0]   lsu_comm_rob_id_o,
    output logic [ROB_BITS-1:0]   lsu_st_rob_id_o,   // always comp_q head rob_id (for store commit check)
`ifdef DPRECHECK_FIX
    output logic                  lsu_txn_busy_o,
`endif
    output logic [DATA_WIDTH-1:0] lsu_rob_data_o,

    // AMO → ROB: signal to flip is_store bit (no longer used, kept for interface compat)
    output logic                  lsu_amo_set_store_o,
    output logic [ROB_BITS-1:0]   lsu_amo_rob_id_o,

    // interface from ROB for commit
    input logic                  rob_commit_valid_i,
    input logic [ROB_BITS-1:0]   rob_commit_rob_id_i,

    // inteface from ROB for flush
    input logic                  rob_flush_i,
    input logic [ROB_BITS-1:0]   rob_flush_rob_id_i,
    input logic [ROB_BITS-1:0]   rob_head_i,          // ROB head pointer for selective comp_q flush
    input logic                  trap_i,   // trap-only flush for comp_q
`ifdef STORE_FAULT_CANCEL
    input logic                  st_cancel_i,         // MEM store's pre-check faulted: drop its committed entry
    input logic [ROB_BITS-1:0]   st_cancel_rob_id_i,
`endif
    // output to the pipeline controller to stall
    output logic                 lsu_stall_o,
    output logic                 lsu_rob_stall_o,
    output logic                 lsu_st_comp_valid_o,
    // Direct commit valid: store at MEM matches ROB head and can bypass comp_q
    output logic                 lsu_st_direct_valid_o,
`ifdef ROBSTALL_WHY
    input  logic [ROB_BITS-1:0]  why_query_id_i,
    output logic [6:0]           st_blk_why_o
`ifdef STQOUT
    // STQOUT (2026-08-08, cycle 43) — OBSERVABILITY ONLY, no functional change.
    // Justified by cycle 42: the store presents the CORRECT address 3 times with data 0
    // (npres=3 is a real positive control) and the load still reads back -1, so the write is
    // lost AFTER the memory port. Everything needed to see the far side already exists inside
    // lsu.sv but is not exposed upward, and sampling the queue-head pointer at data_path scope
    // WITHOUT a valid qualifier is exactly the ambiguity that voided cycle 40. So export the
    // committed-queue view with its own validity:
    //   dbg_stq_has_entry_o : committed_q not empty — the qualifier stores actually drain under
    //                         ("sel_st_trans_o is gated on st_has_entry_i", data_path.sv:5809)
    //   dbg_stq_bsel_o      : BYTE SELECT leaving the queue. bsel==0 => the store writes ZERO
    //                         BYTES and lands nothing while looking healthy at every address
    //                         stage — the leading (but still UNMEASURED) hypothesis.
    ,output logic                dbg_stq_has_entry_o
    ,output logic [7:0]          dbg_stq_bsel_o
    ,output logic [63:0]         dbg_stq_addr_o
    ,output logic [63:0]         dbg_stq_data_o
`endif
`ifdef STQTRACE
    ,input  logic                stq_pcm_i
    ,output logic [63:0]         stq_info_o
    ,output logic [63:0]         stq_enq_addr_o
    ,output logic [63:0]         stq_iss_addr_o
`endif,
`endif
    input  logic                 rob_head_is_store_i,
    input  logic [ROB_BITS:0]    rob_n_i
`ifdef HPTW_STORE_ORDER_FIX
    // HPTW_STORE_ORDER_FIX (Layer 1): same "store queue fully drained" output as
    // SFENCE_DRAIN_FIX (ANDed with the L2-commit-settled signal in data_path).
    , output logic               store_drained_o
`elsif SFENCE_DRAIN_FIX
    // SFENCE_DRAIN_FIX (2026-06-17): expose "store queue fully drained" (both the
    // completed_q and committed_q empty) so data_path can stall sfence.vma in MEM
    // until all prior committed stores are globally visible (page-table PTE writes
    // must be visible before the post-sfence implicit HPTW walk reads them).
    , output logic               store_drained_o
`endif
`ifdef AMOCAP
    // AMOCAP (2026-06-23, TEMPORARY — PROD14 Candidate #1 ILA): observation taps on
    // the AMO RMW datapath. These expose the load-return doubleword captured for the
    // RMW (latched vs the AMO_RMW_STALE_FIX settled flop), the compute-enable (live
    // vs the one-cycle-delayed gate), the RMW inputs/outputs, and the opcode/width/
    // addr. Pure observation (combinational pass-through of internal wires); no
    // functional effect. Bound up to soc_top via .* through data_path/rv64imac_top.
    , output logic [DATA_WIDTH-1:0] dbg_amo_rdata_latched_o   // mem_rdata captured on AMO_LOAD ack (Read-First read consumed by RMW)
    , output logic [DATA_WIDTH-1:0] dbg_amo_rdata_settled_o   // AMO_RMW_STALE_FIX re-registered flop fed to the unit (==latched off)
    , output logic                  dbg_amo_compute_en_o      // live AMO compute-enable
    , output logic                  dbg_amo_compute_en_dly_o  // one-cycle-delayed enable (AMO_RMW_STALE_FIX rise gate)
    , output logic                  dbg_amo_load_issue_o      // AMO_LOAD FSM phase (the ack edge that captures rdata)
    , output logic                  dbg_amo_store_issue_o     // AMO_STORE_WRITE FSM phase (RMW result issued to mem)
    , output logic                  dbg_amo_unit_done_o       // amo_unit EXECUTE complete
    , output logic [DATA_WIDTH-1:0] dbg_amo_wdata_o           // amo_unit.wdata_o (RMW result written back)
    , output logic [DATA_WIDTH-1:0] dbg_amo_result_o          // amo_unit.result_o (original value returned to ROB)
    , output logic [DATA_WIDTH-1:0] dbg_amo_addr_o            // AMO address (counter line)
    , output logic [4:0]            dbg_amo_op_o              // AMO opcode (amoadd/lr/sc/...)
    , output logic [2:0]            dbg_amo_funct3_o          // AMO width (010=.w, 011=.d)
    , output logic                  dbg_amo_is_word_o         // amo_unit width flag
`endif
`ifdef FWDWITNESS
    // FWDWITNESS (2026-08-07, staged for cycle 31): `st_fwd_hit` is an internal wire, so the
    // core cannot observe WHICH SOURCE fed a load — a forwarded store, or a cache-line read.
    // Cycle 29 proved the failing load's ADDRESS is correct and its DATA is wrong; if cycle 30
    // pins that on the memory system, this is the next subdivision. Output-only, inert unless
    // FWDWITNESS is defined.
    , output logic                  st_fwd_hit_o
    , output logic [7:0]            st_fwd_bsel_o_dbg
    // head_ld_bsel is the bytes the LOAD needs. `st_fwd_hit` is TRIVIALLY TRUE when this is 0
    // (x & 0 == 0) — the hazard STFWD_BSEL_NONZERO had to harden — and a zero-byte-select
    // forward is exactly the shape that yields an all-ones / garbage merge.
    , output logic [7:0]            head_ld_bsel_o
    , output logic                  fwd_hit_any_o    // store still queued for this addr
    , output logic                  fwd_comp_all_o   // all requested bytes available
`endif
);

`ifdef ROB_GEN_TAG
    assign rob_gen_query_id_o = mem_rob_id_mem_i;   // the load being enqueued this cycle
`ifdef DPRECHECK_FIX
    assign lsu_txn_busy_o = load_in_progress | store_in_progress | amo_active;
`endif
    logic [2:0] ld_gen_head;                        // tag of the load-queue head
`endif
    logic ld_has_entry;
    logic ld_ready;
    logic ld_unqueue;
    logic [ROB_BITS-1:0]  ld_rob_id_o;
    logic [ADDR_WIDTH-1:0] ld_addr_o;
    logic [2:0]            ld_funct3_o;

    logic st_has_entry;
    logic st_ready;
    logic st_unqueue;
    logic [ROB_BITS-1:0]  st_rob_id_o;
    logic [ROB_BITS-1:0]  st_comm_rob_id_o;
    logic [ADDR_WIDTH-1:0] st_addr_o;
    logic [ADDR_WIDTH-1:0] st_data_o;
    logic [2:0]            st_funct3_o;

    logic sel_ld_o;
    logic sel_st_o;
    logic load_in_progress;
    logic store_in_progress;

    // Forwarding from store_unit
    wire                  st_fwd_hit;
    wire [DATA_WIDTH-1:0] st_fwd_data, st_fwd_data_o;
    logic [7:0] fwd_bsel, st_fwd_bsel_o;


    wire  [7:0]  ld_bsel;
    wire  [7:0]  st_bsel;
    logic [63:0] mem_wdata_aligned;
    logic [63:0] lsu_rob_data;

    // AMO signals from load queue head
    logic        ld_is_amo;
    logic [4:0]  ld_amo_op;
    logic [DATA_WIDTH-1:0] ld_amo_data; // rs2 data

    // AMO controller signals
    logic amo_active;
    logic amo_load_issue;
    logic amo_compute_en;
    logic amo_store_issue;
    logic amo_complete;

    // AMO unit signals
    logic        amo_unit_done;
    logic        amo_mem_write_req;
    logic [DATA_WIDTH-1:0] amo_wdata;
    logic [DATA_WIDTH-1:0] amo_result;
    logic        amo_is_word;
    logic [DATA_WIDTH-1:0] amo_addr_out;

    // Store unit queue empty signals
    logic comm_empty;

    // Latched memory read data for AMO — mem_rdata_mem_i is only valid on mem_ack cycle,
    // but amo_unit needs it one cycle later in AMO_COMPUTE
    logic [DATA_WIDTH-1:0] amo_rdata_latched;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            amo_rdata_latched <= '0;
        else if (mem_ack_mem_i && amo_load_issue)
            amo_rdata_latched <= mem_rdata_mem_i;
    end

`ifdef AMO_RMW_STALE_FIX
    //-----------------------------------------------------------------
    // AMO_RMW_STALE_FIX (2026-06-23): settle the AMO load-return doubleword by
    // one extra cycle before the RMW computes on it. PROD14 Candidate #1.
    //
    // The AMO load → compute → store path is the residual UNCOVERED surface of
    // the prod14 read-side fix family (LDRET_ACKLATCH @ l2_cache_core_vipt.sv
    // :1904, HPTW_STALE_ACK_FIX @ :2113, LDALIGN_LATCH @ lsu.sv:470). Those all
    // protect a READ/return consumer; none protects the AMO RMW *result* that is
    // COMPUTED from a Read-First L2 port-0 read. `amo_rdata_latched` above
    // captures mem_rdata_mem_i on the AMO_LOAD ack edge — the SAME edge a
    // colliding same-line store-hit write can commit (l2_cache_core_vipt.sv
    // :1260-1272, Read-First collision, l2_cache_data_ram.sv:108-153) — so the
    // captured doubleword can be a STALE / half-settled value on silicon. The
    // amo_unit then computes the new count from this stale value and writes back
    // a wrong count (refcount/lockref corruption signature, width-agnostic).
    //
    // Fix (mirror of LDRET_ACKLATCH on the AMO-RMW-result side): re-register
    // amo_rdata_latched into amo_rdata_settled one cycle later, feed the amo_unit
    // from the SETTLED flop, and delay the RISING edge of the amo_unit's enable
    // (amo_compute_en) by one cycle so the RMW consumes the static, fully-settled
    // value — never the live Read-First port-0 output captured in the same cycle
    // as a colliding write. The lsu_controller AMO FSM holds AMO_COMPUTE until
    // amo_unit_done_i, so the +1-cycle rise delay is naturally absorbed (the unit
    // simply starts one cycle later) with no FSM change.
    //
    // The enable presented to the unit is (amo_compute_en & amo_compute_en_dly):
    // this delays the RISE by one cycle (settle window) while keeping the FALL
    // tied to the live amo_compute_en, so the lingering delayed pulse can NEVER
    // re-trigger a second EXECUTE pass after the FSM has left AMO_COMPUTE.
    //
    // INERT in zero-delay sim: amo_rdata_settled equals amo_rdata_latched one
    // cycle later (and amo_rdata_latched is held stable through the whole AMO),
    // and the gated enable just shifts the single EXECUTE pass one cycle later
    // inside the held AMO_COMPUTE state — identical result, +1 cycle latency.
    // Macro-off path is byte-identical to prod14.
    //-----------------------------------------------------------------
    logic [DATA_WIDTH-1:0] amo_rdata_settled;
    logic                  amo_compute_en_dly;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            amo_rdata_settled  <= '0;
            amo_compute_en_dly <= 1'b0;
        end else begin
            amo_rdata_settled  <= amo_rdata_latched;
            amo_compute_en_dly <= amo_compute_en;
        end
    end
    wire [DATA_WIDTH-1:0] amo_rdata_to_unit = amo_rdata_settled;
    wire                  amo_compute_en_to_unit = amo_compute_en & amo_compute_en_dly;
`else
    wire [DATA_WIDTH-1:0] amo_rdata_to_unit = amo_rdata_latched;
    wire                  amo_compute_en_to_unit = amo_compute_en;
`endif

    // Latched AMO write data — amo_unit's wdata_o is only valid on the done cycle,
    // but we need it in AMO_STORE_WRITE (one cycle later)
    logic [DATA_WIDTH-1:0] amo_wdata_latched;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            amo_wdata_latched <= '0;
        else if (amo_unit_done)
            amo_wdata_latched <= amo_wdata;
    end

    // AMO byte select and aligned data for store
    wire [7:0]  amo_st_bsel;
    logic [63:0] amo_st_aligned_data;

    // AMO LR/SC detection from load queue head
    localparam AMO_LR = 5'b00010;
    localparam AMO_SC = 5'b00011;
    wire amo_is_lr = (ld_amo_op == AMO_LR);
    // SC fails when amo_unit says no memory write needed (mem_write_req=0 for SC fail)
    wire amo_sc_fail = (ld_amo_op == AMO_SC) && !amo_mem_write_req;

    // Store byte select from store_unit (used for normal stores)
    logic [7:0] st_bsel_out;

    load_bsel_decoder load_decoder_inst (
        .funct3(mem_fun3_mem_i),
        .addr(mem_addr_mem_i[2:0]),
        .bsel(ld_bsel)
    );
      // Byte select for load queue HEAD (for forwarding hit detection)
    wire [7:0] head_ld_bsel_raw;
`ifdef FWDWITNESS
    wire fwd_hit_any_w, fwd_comp_all_w;
`endif
`ifdef STFWD_BSEL_INJECT
    // SIM-ONLY RED-GATE INJECTION (2026-08-04): force `head_ld_bsel` to ZERO after N load-queue
    // entries have appeared, to exercise the degenerate case where
    // `(st_fwd_bsel_o & head_ld_bsel) == head_ld_bsel` is TRIVIALLY TRUE. That pins `st_fwd_hit`,
    // which gates BOTH `sel_ld_trans_o` and `sel_st_trans_o` (lsu_controller:96,101), so neither
    // loads nor stores can issue and the ROB head (a load) waits forever.
    // WITHOUT `STFWD_BSEL_NONZERO` this must DEADLOCK (RED). WITH it, it must complete (GREEN).
    integer inj_cnt;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)          inj_cnt <= 0;
        else if (ld_has_entry) inj_cnt <= inj_cnt + 1;
    end
    wire [7:0] head_ld_bsel = (inj_cnt > 200) ? 8'h00 : head_ld_bsel_raw;
`else
    wire [7:0] head_ld_bsel = head_ld_bsel_raw;
`endif

    load_bsel_decoder head_bsel_decoder_inst (
        .funct3(ld_funct3_o),    // from load queue head
        .addr(ld_addr_o[2:0]),   // from load queue head
        .bsel(head_ld_bsel_raw)
    );

    // Byte select decoder for AMO store (uses load queue head funct3/addr)
    load_bsel_decoder amo_st_bsel_decoder_inst (
        .funct3(ld_funct3_o),
        .addr(ld_addr_o[2:0]),
        .bsel(amo_st_bsel)
    );

    // AMO store data alignment (use latched data, stable during AMO_STORE_WRITE)
    store_aligner amo_store_alignment_unit(
        .wdata(amo_wdata_latched),
        .store_type(store_t'(ld_funct3_o)),
        .addr(ld_addr_o[2:0]),
        .mem_write(1'b1),
        .wsel(),  // we use amo_st_bsel from decoder above
        .aligned_data(amo_st_aligned_data)
    );

    store_aligner store_alignment_unit(
        .wdata(mem_wdata_mem_i),
        .store_type(store_t'(mem_fun3_mem_i)),
        .addr(mem_addr_mem_i[2:0]),
        .mem_write(mem_write_i),
        .wsel(st_bsel),
        .aligned_data(mem_wdata_aligned)
    );


    // Instantiate load unit — gate enqueue with amo_active
    load_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(LOAD_QUEUE_DEPTH)
    ) load_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .flush_i(rob_flush_i),
        .flush_rob_id_i(rob_flush_rob_id_i),
        .rob_head_i(rob_head_i),
        .ld_valid_i(mem_read_i & ~amo_active),
        .ld_ready_o(ld_ready),
        .ld_rob_id_i(mem_rob_id_mem_i),
`ifdef ROB_GEN_TAG
        .ld_gen_i(rob_gen_query_val_i),   // tag of that rob_id, looked up in the ROB this cycle
        .ld_gen_o(ld_gen_head),
`endif
        .ld_addr_i(mem_addr_mem_i),
        .ld_funct3_i(mem_fun3_mem_i),
        .st_fwd_bsel_i(fwd_bsel),
        .st_fwd_data_i(st_fwd_data),
        // AMO metadata
        .is_amo_i(is_amo_mem_i),
        .amo_op_i(amo_op_mem_i),
        .rs2_data_i(rs2_data_mem_i),
        // AMO head outputs
        .is_amo_o(ld_is_amo),
        .amo_op_o(ld_amo_op),
        .amo_data_o(ld_amo_data),

        .ld_has_entry_o(ld_has_entry),
        .ld_unqueue_i(ld_unqueue | (st_fwd_hit & ~amo_active)), // unqueue on load ack or store forward hit (not during AMO)
        .ld_rob_id_o(ld_rob_id_o),
        .ld_addr_o(ld_addr_o),
        .ld_funct3_o(ld_funct3_o),
        .ld_rd_i(rd_mem_i),
        .ld_rs1_i(rs1_id_i),
        .ld_rs2_i(rs2_id_i),
        .load_hazard_o(load_hazard_o),
        .empty_o(),
        .full_o(),
        .ld_bsel_o(st_fwd_bsel_o),
        .fwd_data_o(st_fwd_data_o)
    );


    // Instantiate store unit — gate enqueue with amo_active
    // AMO stores bypass the store queue entirely (written directly to memory by FSM)
    store_unit #(
        .XLEN(ADDR_WIDTH),
        .ROB_BITS(ROB_BITS),
        .DEPTH(STORE_QUEUE_DEPTH)
    ) store_unit_inst (
        .clk(clk),
        .rst_n(reset_n),

        .flush_i(rob_flush_i),
        .flush_rob_id_i(rob_flush_rob_id_i),
        .rob_head_i(rob_head_i),
        .rob_n_i(rob_n_i),
        .rob_head_is_store_i(rob_head_is_store_i),
        .trap_i(trap_i),
`ifdef STORE_FAULT_CANCEL
        .st_cancel_i(st_cancel_i),
        .st_cancel_rob_id_i(st_cancel_rob_id_i),
        .st_head_busy_i(store_in_progress),
`endif

        .st_valid_i(mem_write_i & ~amo_active),
        .st_ready_o(st_ready),

        .st_funct3_i(mem_fun3_mem_i),
        .st_rob_id_i(mem_rob_id_mem_i),
        .st_addr_i(mem_addr_mem_i),
`ifdef STQ_GEN_TAG
        .st_gen_i(rob_gen_query_val_i),      // query already indexed by mem_rob_id_mem_i
        .commit_gen_i(rob_head_gen_i),
`endif
        .st_data_i(mem_wdata_aligned),
        .st_bsel_i(st_bsel),

        .commit_valid_i(rob_commit_valid_i),
        .commit_rob_id_i(rob_commit_rob_id_i),

        .st_funct3_o(st_funct3_o),
        .st_has_entry_o(st_has_entry),
        .st_comm_rob_id_o(st_comm_rob_id_o),
        .st_rob_id_o(st_rob_id_o),
        .st_addr_o(st_addr_o),
        .st_data_o(st_data_o),
        .st_bsel_o(st_bsel_out),
        .st_unqueue_i(st_unqueue),
`ifdef HPTW_STORE_ORDER_FIX
        .empty_o(store_drained_o),  // both comp_q + comm_q empty == all stores drained
`elsif SFENCE_DRAIN_FIX
        .empty_o(store_drained_o),  // both comp_q + comm_q empty == all stores drained
`else
        .empty_o(),
`endif
        .full_o(),

        // forwarding logic
        .fwd_check_i    (mem_read_i),     // check for forwrding when a load enters the lsu
        .fwd_addr_i     (mem_addr_mem_i),
        .fwd_ld_bsel_i  (ld_bsel),
        .fwd_rob_id_i   (mem_rob_id_mem_i),   // load's ROB ID — for store-age ordering check
        .fwd_data_o     (st_fwd_data),
        .fwd_bsel_o     (fwd_bsel),
`ifdef FWDWITNESS
        // ⭐ These two are store_unit's AUTHORITATIVE forward status and the LSU normally
        // DISCARDS them, recomputing the hit from (st_fwd_bsel & head_ld_bsel)==head_ld_bsel.
        // fwd_hit_any = "the address CAM matched at least one byte" = THE STORE IS STILL
        // QUEUED for this address. Combined with st_fwd_hit it separates the two cases that
        // matter:  queued-but-not-forwarded (stale read!)  vs  fully drained.
        .fwd_comp_o     (fwd_comp_all_w),
        .fwd_hit_o      (fwd_hit_any_w),
`else
        .fwd_comp_o     (), // unused at LSU level
        .fwd_hit_o      (), // unused at LSU level
`endif
        .st_rob_stall_o (lsu_rob_stall_o),
        .st_comp_has_entry_o(lsu_st_comp_valid_o),

        // AMO store enqueue — disabled, AMO stores go directly to memory
        .amo_st_valid_i  (1'b0),
        .amo_st_rob_id_i ('0),
        .amo_st_addr_i   ('0),
        .amo_st_data_i   ('0),
        .amo_st_bsel_i   ('0),
        .amo_st_funct3_i ('0),

        .comm_empty_o    (comm_empty)
`ifdef ROBSTALL_WHY
        ,.why_query_id_i (why_query_id_i)
        ,.st_blk_why_o   (st_blk_why_o)
`ifdef STQTRACE
        ,.stq_pcm_i      (stq_pcm_i)
        ,.stq_info_o     (stq_info_o)
        ,.stq_enq_addr_o (stq_enq_addr_o)
        ,.stq_iss_addr_o (stq_iss_addr_o)
`endif
`endif
    );

`ifdef STQOUT
    // STQOUT drive (cycle 43) — pure observability, placed AFTER the store_unit instantiation
    // closes. st_has_entry is "committed_q not empty": the exact qualifier the bus-issue path
    // uses (sel_st_trans_o is gated on st_has_entry_i, per data_path.sv:5809), so it tells us
    // whether a store is actually presented to the bus rather than merely sitting in comp_q.
    assign dbg_stq_has_entry_o = st_has_entry;
    assign dbg_stq_bsel_o      = st_bsel_out;
    assign dbg_stq_addr_o      = st_addr_o;
    assign dbg_stq_data_o      = st_data_o;
`endif



    // Instantiate amo_unit
    amo_unit #(
        .DATA_WIDTH(DATA_WIDTH)
    ) amo_unit_inst (
        .clk(clk),
        .rst_n(reset_n),
        .enable_i(amo_compute_en_to_unit),
        .amo_op_i(ld_amo_op),
        .amo_funct3_i(ld_funct3_o),
        .rdata_i(amo_rdata_to_unit),
        .rs2_data_i(ld_amo_data),
        .addr_i(ld_addr_o),
        // F-A3 (2026-06-06): invalidate LR/SC reservation on any ROB flush or trap.
        .flush_i(rob_flush_i | trap_i),
        .is_word_o(amo_is_word),
        .addr_o(amo_addr_out),
        .mem_write_req_o(amo_mem_write_req),
        .wdata_o(amo_wdata),
        .result_o(amo_result),
        .done_o(amo_unit_done)
    );

`ifdef AMOCAP
    // AMOCAP observation taps (TEMPORARY, PROD14 Candidate #1). Pure combinational
    // pass-through of the AMO RMW datapath wires — no functional effect.
    assign dbg_amo_rdata_latched_o  = amo_rdata_latched;
    assign dbg_amo_compute_en_o     = amo_compute_en;
    assign dbg_amo_load_issue_o     = amo_load_issue;
    assign dbg_amo_store_issue_o    = amo_store_issue;
    assign dbg_amo_unit_done_o      = amo_unit_done;
    assign dbg_amo_wdata_o          = amo_wdata;
    assign dbg_amo_result_o         = amo_result;
    assign dbg_amo_addr_o           = amo_addr_out;
    assign dbg_amo_op_o             = ld_amo_op;
    assign dbg_amo_funct3_o         = ld_funct3_o;
    assign dbg_amo_is_word_o        = amo_is_word;
  `ifdef AMO_RMW_STALE_FIX
    assign dbg_amo_rdata_settled_o  = amo_rdata_settled;
    assign dbg_amo_compute_en_dly_o = amo_compute_en_dly;
  `else
    assign dbg_amo_rdata_settled_o  = amo_rdata_latched; // no settled flop without the fix
    assign dbg_amo_compute_en_dly_o = amo_compute_en;
  `endif
`endif


`ifdef STLD_SAMELINE_STALL
    //-----------------------------------------------------------------
    // STLD_SAMELINE_STALL (2026-07-25) — same-cache-line store->load serialize.
    //
    // PROVEN BUG (Spike-vs-silicon commit trace): a 64-bit `ld` during the
    // register-RESTORE burst of ret_from_exception returns a whole-doubleword
    // 0x0 from a JUST-WRITTEN stack line under IRQ concurrency (adjacent loads
    // from the same sp are correct, sp itself is correct -> a load-VALUE data
    // tear, not address corruption). Signature = store->load-on-fresh-line race:
    // the trap-entry save-burst `sd`s commit + drain to the L2, then the restore
    // `ld`s read the same line before the store's write (+ any store-triggered
    // write-allocate refill) has coherently settled into the BRAM tiles on
    // silicon. Store-forwarding (comp_q/comm_q) only covers stores still
    // RESIDENT in the store queues; once a store DRAINS to the L2 it leaves the
    // forward set, so a same-line load that issues in the settle shadow of that
    // drained store can capture stale/zero data. LDRET_ACKLATCH latches the
    // read-return but does not order the load AFTER the colliding store's
    // settle -> uncovered.
    //
    // FIX (issue-ordering interlock): every time a STORE ack's to the L2, latch
    // its cache-line address and open a settle countdown. While the countdown
    // is non-zero, if the load-queue HEAD targets that same cache line, hold its
    // memory issue (stld_load_hold -> lsu_controller gates sel_ld_trans_o). The
    // load waits until the store's write/refill has had STLD_SETTLE_N settled
    // cycles, then issues and reads the now-coherent line. Covers BOTH the store
    // write-settle and the store-triggered refill-settle (the ack fires only
    // after the L2 completes the refill+write for a missing store).
    //
    // BOUNDED / NO DEADLOCK: stld_cnt_q only (re)loads on an actual store ack to
    // the head-load's line and otherwise decrements to 0; older same-line stores
    // are finite (in-order commit -> younger same-line stores cannot drain
    // before the held load retires), so the hold always clears. Only the head
    // load is gated (loads issue in order), and store draining is unaffected
    // (sel_st_trans_o only requires ~load_in_progress). INERT in zero-delay sim:
    // after a store ack the functional L2 is already coherent, so the extra
    // wait only adds latency -> value-identical -> riscv-dv 70/70 unaffected.
    // Macro-off: this whole block + the port are absent -> byte-identical.
    //-----------------------------------------------------------------
    // Value-guarded settle depth (define VALUE = cycles). The wrapper always
    // passes a numeric value (e.g. =4); clamp <2 up to 4 so a bare "=1" is not
    // too shallow for the far BRAM tile settle on silicon.
    localparam int STLD_SETTLE_N_RAW = `STLD_SAMELINE_STALL;
    localparam int STLD_SETTLE_N     = (STLD_SETTLE_N_RAW < 2) ? 4 : STLD_SETTLE_N_RAW;
    localparam int STLD_LINE_L   = 5;   // cache line = 32 B (L2_CACHE_LINE_SIZE)
    localparam int STLD_LINE_H   = 31;  // compare VA[31:5]; extra bits only add
                                        // conservative (never wrong) stalls.
    logic [STLD_LINE_H:STLD_LINE_L] stld_line_q;
    logic [7:0]                     stld_cnt_q;
    // A store (normal or AMO-store) acknowledged by the L2 this cycle. On the
    // ack cycle mem_addr_mem_o still carries the store address and mem_write_mem_o
    // is still asserted (the mux holds until st_unqueue advances next cycle).
    wire stld_store_ack_w = mem_write_mem_o & (mem_ack_mem_i | mem_err_mem_i);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            stld_line_q <= '0;
            stld_cnt_q  <= 8'd0;
        end else if (stld_store_ack_w) begin
            stld_line_q <= mem_addr_mem_o[STLD_LINE_H:STLD_LINE_L];
            stld_cnt_q  <= STLD_SETTLE_N[7:0];
        end else if (stld_cnt_q != 8'd0) begin
            stld_cnt_q  <= stld_cnt_q - 8'd1;
        end
    end
    // Hold the head load's memory issue while its line matches the settling
    // store line. Head-only (loads issue in order); never blocks store-forward
    // hits (those take data from the queue, not memory) or AMO.
    wire stld_load_hold = (stld_cnt_q != 8'd0)
                        & ld_has_entry & ~amo_active
                        & (ld_addr_o[STLD_LINE_H:STLD_LINE_L] == stld_line_q);
`endif

    // Instantiate LSU controller
    lsu_controller lsu_controller_inst (
        .clk(clk),
        .reset_n(reset_n),
        .flush_i(rob_flush_i),
`ifdef AMO_TRAP_KILL
        .trap_i(trap_i),
`endif
        .ld_has_entry_i(ld_has_entry),
        .ld_ready_i(ld_ready),
        .st_has_entry_i(st_has_entry),
        .st_ready_i(st_ready),
        .mem_read_i(mem_read_i),
        .mem_write_i(mem_write_i),
        .mem_ack_i(mem_ack_mem_i),
        .mem_err_i(mem_err_mem_i),
        .mem_hold_i(mem_hold_i),
        .ld_unqueue_o(ld_unqueue),
        .st_unqueue_o(st_unqueue),
        .lsu_stall_o(lsu_stall_o),
        .sel_ld_trans_o(sel_ld_o),
        .sel_st_trans_o(sel_st_o),
        .load_in_progress_o(load_in_progress),
        .store_in_progress_o(store_in_progress),
        .st_fwd_hit(st_fwd_hit),
        // AMO interface
        .amo_at_head_i(ld_is_amo),
        .amo_unit_done_i(amo_unit_done),
        .amo_is_lr_i(amo_is_lr),
        .amo_sc_fail_i(amo_sc_fail),
        .amo_mem_write_req_i(amo_mem_write_req),
        .comm_empty_i(comm_empty),
        .amo_active_o(amo_active),
        .amo_load_issue_o(amo_load_issue),
        .amo_compute_en_o(amo_compute_en),
        .amo_store_issue_o(amo_store_issue),
        .amo_complete_o(amo_complete)
`ifdef STLD_SAMELINE_STALL
        , .stld_load_hold_i(stld_load_hold)
`endif
    );


    // Mux load/store/AMO signals to memory system
    always_comb begin
        if (amo_load_issue) begin
            // AMO load phase: read from load queue head address
            mem_addr_mem_o   = ld_addr_o;
            mem_wdata_mem_o  = '0;
            mem_fun3_mem_o   = ld_funct3_o;
            mem_read_mem_o   = 1'b1;
            mem_write_mem_o  = 1'b0;
        end else if (amo_store_issue) begin
            // AMO store phase: write result directly to memory
            mem_addr_mem_o   = ld_addr_o;
            mem_wdata_mem_o  = amo_st_aligned_data;
            mem_fun3_mem_o   = ld_funct3_o;
            mem_read_mem_o   = 1'b0;
            mem_write_mem_o  = 1'b1;
        end else if (sel_ld_o) begin
            mem_addr_mem_o   = ld_addr_o;
            mem_wdata_mem_o  = '0; // loads do not write data
            mem_fun3_mem_o   = ld_funct3_o;
            mem_read_mem_o   = 1'b1;
            mem_write_mem_o  = 1'b0;
        end else if (sel_st_o) begin
            mem_addr_mem_o   = st_addr_o;
            mem_wdata_mem_o  = st_data_o;
            mem_fun3_mem_o   = st_funct3_o;
            mem_read_mem_o   = 1'b0;
            mem_write_mem_o  = 1'b1;
        end else begin
            mem_addr_mem_o   = '0;
            mem_wdata_mem_o  = '0;
            mem_fun3_mem_o   = 3'b000;
            mem_read_mem_o   = 1'b0;
            mem_write_mem_o  = 1'b0;
        end
    end

    // Mux byte select: AMO store uses amo_st_bsel, normal stores use store_unit's bsel
    assign mem_wsel_mem_o = amo_store_issue ? amo_st_bsel : st_bsel_out;

    // fwd — disable store-forwarding during AMO and for AMO entries
`ifdef STFWD_BSEL_NONZERO
    // ⭐ HARDENING (2026-08-04): `(st_fwd_bsel_o & head_ld_bsel) == head_ld_bsel` is TRIVIALLY
    // TRUE when `head_ld_bsel == 0` (x & 0 == 0). A load-queue entry with a ZERO byte-select
    // therefore asserts store-forwarding UNCONDITIONALLY. That is load-bearing because
    // `sel_st_trans_o` (lsu_controller:101) is gated by `~st_fwd_hit`: a stuck `st_fwd_hit`
    // blocks store issue forever -> `store_in_progress` never sets -> `st_unqueue_o` stays 0 ->
    // `comm_q` never drains -> `comm_full` -> `st_rob_stall_o` (store_unit:311) ->
    // `lsu_rob_stall` -> `commit` (rob.sv:228) is gated off => EVERY COMMIT STOPS, silently.
    // Requiring a non-zero byte-select is correct on its own terms: forwarding zero bytes is
    // meaningless, and it cannot be a real hit.
    assign st_fwd_hit = (|head_ld_bsel) & ((st_fwd_bsel_o & head_ld_bsel) == head_ld_bsel)
                        & ld_has_entry & ~amo_active & ~ld_is_amo;
`else
    assign st_fwd_hit = ((st_fwd_bsel_o & head_ld_bsel) == head_ld_bsel) & ld_has_entry & ~amo_active & ~ld_is_amo;
`endif

`ifdef FWDWITNESS
    assign st_fwd_hit_o      = st_fwd_hit;
    assign st_fwd_bsel_o_dbg = st_fwd_bsel_o;
    assign head_ld_bsel_o    = head_ld_bsel;
    assign fwd_hit_any_o     = fwd_hit_any_w;
    assign fwd_comp_all_o    = fwd_comp_all_w;
`endif

`ifdef COMMQ_ASSERT
    // WITNESSES for the two surviving hang candidates. A max that grows without bound == live bug.
    integer sfh_run, sfh_max, sfh_zero_bsel_cnt;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            sfh_run <= 0; sfh_max <= 0; sfh_zero_bsel_cnt <= 0;
        end else begin
            if (st_fwd_hit & ~(|head_ld_bsel)) sfh_zero_bsel_cnt <= sfh_zero_bsel_cnt + 1;
            if (st_fwd_hit) begin
                sfh_run <= sfh_run + 1;
                if (sfh_run + 1 > sfh_max) sfh_max <= sfh_run + 1;
            end else sfh_run <= 0;
        end
    end
    final $display("[COMMQ] st_fwd_hit max_consecutive=%0d  zero_bsel_forward_events=%0d",
                   sfh_max, sfh_zero_bsel_cnt);
`endif

    // ROB completion: normal loads OR AMO completion
    // (combinational producers; under LDALIGN_LATCH the load/AMO/store-fwd
    //  completion bundle {complete, rob_id, data} is registered one cycle so the
    //  ROB samples a SETTLED value instead of the live aligner sign-extension cone.)
    logic                  lsu_rob_complete_comb;
    logic [ROB_BITS-1:0]   lsu_rob_id_comb;
    // STALE-COMPLETION FIX (2026-07-31): an in-flight (multi-cycle: miss/HPTW/uncached-MMIO) load
    // orphaned by a flush (trap / interrupt / branch mispredict) must NOT complete into the ROB --
    // its LATE mem_ack could land on a rob_id that the flush freed and the handler recycled, and
    // clobber a live instruction's register with the stale load's data (the boot-tear signature:
    // Board2 ra=wrong-pointer, Board1 a5=0). Suppress the completion iff the outstanding load is
    // YOUNGER than the flush point (older correct-path loads still complete). The LSU is single-
    // outstanding, so the orphaned ack always precedes any new load => the flag scopes to exactly
    // this transaction. Age uses the same circular head-relative compare as load_unit ld_flush_mask
    // and the ROB flush (rob.sv: entry flushed iff (id-head) > (flush_id-head)).
    logic                  load_orphaned_q;
    wire [ROB_BITS-1:0]    ld_age_frm_head    = ld_rob_id_o        - rob_head_i;
    wire [ROB_BITS-1:0]    flush_age_frm_head = rob_flush_rob_id_i - rob_head_i;
    wire                   ld_flushed_now     = rob_flush_i & load_in_progress & (ld_age_frm_head > flush_age_frm_head);
`ifdef LDORPHAN_ROBID_SCOPE
    // ⭐ HANG FIX (2026-08-04) — `load_orphaned_q` COULD LATCH FOREVER AND WEDGE THE CORE.
    // The original comment above assumes "the orphaned ack ALWAYS precedes any new load, so the
    // flag scopes to exactly this transaction". That assumption FAILS when the flush CANCELS the
    // outstanding request upstream: no `mem_ack_mem_i`/`mem_err_mem_i` ever arrives, so the only
    // clear condition never fires. `load_orphaned_q` sticks at 1 and then suppresses the
    // completion of EVERY SUBSEQUENT CACHE LOAD -- the data returns from the cache correctly but
    // never reaches the ROB, the ROB head sticks, and the core silently stops retiring.
    // MEASURED ON SILICON 2026-08-04 (dump ctw_dump_p2_0804_1115): boot dies at the FIRST load
    // after a trap -- `ld sp,16(tp)` @0xffffffff80c180b0 in the trap-entry save -- with the cache
    // READ-OUT record present and CORRECT (0xffffffd806c97ca0) but no commit ever following.
    // FIX: scope the suppression to the ORPHANED transaction by rob_id, and self-clear the flag as
    // soon as a DIFFERENT load is in flight. The stale-completion protection is fully preserved
    // (the orphaned load's own late ack is still suppressed) while a new load can ALWAYS complete.
    logic [ROB_BITS-1:0]   orphan_rob_id_q;
    wire                   orphan_match = load_orphaned_q & (ld_rob_id_o == orphan_rob_id_q);
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            load_orphaned_q <= 1'b0;
            orphan_rob_id_q <= '0;
        end else if (mem_ack_mem_i | mem_err_mem_i) begin
            load_orphaned_q <= 1'b0;                      // transaction resolved -> clear
        end else if (ld_flushed_now) begin
            load_orphaned_q <= 1'b1;                      // this in-flight load was flushed
            orphan_rob_id_q <= ld_rob_id_o;               // remember WHICH one
        end else if (load_orphaned_q & load_in_progress & (ld_rob_id_o != orphan_rob_id_q)) begin
            load_orphaned_q <= 1'b0;                      // a DIFFERENT load is in flight now:
                                                          // the orphan is gone, never gate the new one
        end
    end
    assign lsu_rob_complete_comb = (mem_ack_mem_i & load_in_progress & ~orphan_match) | (st_fwd_hit & ~amo_active) | amo_complete;
`else
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)                             load_orphaned_q <= 1'b0;
        else if (mem_ack_mem_i | mem_err_mem_i)   load_orphaned_q <= 1'b0;  // transaction resolved -> clear
        else if (ld_flushed_now)                  load_orphaned_q <= 1'b1;  // this in-flight load was flushed
    end
    assign lsu_rob_complete_comb = (mem_ack_mem_i & load_in_progress & ~load_orphaned_q) | (st_fwd_hit & ~amo_active) | amo_complete;
`endif
`ifdef LDORPHAN_ASSERT
    // RED-GATE WITNESS (2026-08-04): measure how long `load_orphaned_q` stays high. The hang
    // signature is the flag latching and NEVER clearing (the flush cancelled the outstanding
    // request, so its ack never arrives). A max that grows without bound == the bug is live.
    integer orphan_run_cnt, orphan_run_max, orphan_set_cnt;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            orphan_run_cnt <= 0; orphan_run_max <= 0; orphan_set_cnt <= 0;
        end else begin
            if (ld_flushed_now) orphan_set_cnt <= orphan_set_cnt + 1;
            if (load_orphaned_q) begin
                orphan_run_cnt <= orphan_run_cnt + 1;
                if (orphan_run_cnt + 1 > orphan_run_max) orphan_run_max <= orphan_run_cnt + 1;
            end else begin
                orphan_run_cnt <= 0;
            end
        end
    end
    final $display("[LDORPHAN] set_events=%0d  max_consecutive_cycles_high=%0d",
                   orphan_set_cnt, orphan_run_max);
`endif
    assign lsu_comm_rob_id_o  = (load_in_progress | st_fwd_hit | amo_complete) ? ld_rob_id_o : st_comm_rob_id_o;
    assign lsu_rob_id_comb    = (load_in_progress | st_fwd_hit | amo_complete) ? ld_rob_id_o : st_rob_id_o;
    assign lsu_st_rob_id_o    = st_rob_id_o;  // always comp_q head; not overridden by in-progress load

    // ROB data: normal load path or AMO result
    assign lsu_rob_data[7:0]       =  st_fwd_bsel_o[0] ? st_fwd_data_o[7:0]   : mem_rdata_mem_i[7:0]  ;
    assign lsu_rob_data[15:8]      =  st_fwd_bsel_o[1] ? st_fwd_data_o[15:8]  : mem_rdata_mem_i[15:8] ;
    assign lsu_rob_data[23:16]     =  st_fwd_bsel_o[2] ? st_fwd_data_o[23:16] : mem_rdata_mem_i[23:16];
    assign lsu_rob_data[31:24]     =  st_fwd_bsel_o[3] ? st_fwd_data_o[31:24] : mem_rdata_mem_i[31:24];
    assign lsu_rob_data[39:32]     =  st_fwd_bsel_o[4] ? st_fwd_data_o[39:32] : mem_rdata_mem_i[39:32];
    assign lsu_rob_data[47:40]     =  st_fwd_bsel_o[5] ? st_fwd_data_o[47:40] : mem_rdata_mem_i[47:40];
    assign lsu_rob_data[55:48]     =  st_fwd_bsel_o[6] ? st_fwd_data_o[55:48] : mem_rdata_mem_i[55:48];
    assign lsu_rob_data[63:56]     =  st_fwd_bsel_o[7] ? st_fwd_data_o[63:56] : mem_rdata_mem_i[63:56];

    // Normal load alignment
    logic [DATA_WIDTH-1:0] lsu_rob_data_normal;
    load_aligner load_alignment_unit (
        .addr(ld_addr_o[2:0]),
        .fun3(ld_funct3_o),
        .rdata(lsu_rob_data),
        .aligned_data(lsu_rob_data_normal)
    );

    // Select between normal load result and AMO result
    logic [DATA_WIDTH-1:0] lsu_rob_data_comb;
    assign lsu_rob_data_comb = amo_complete ? amo_result : lsu_rob_data_normal;

`ifdef LDALIGN_LATCH
    //-----------------------------------------------------------------
    // LDALIGN_LATCH (2026-06-19): silicon load-ALIGNER sign-extension high-word
    // drop — the current Linux login blocker. LDRET_ACKLATCH already registers
    // the raw cache doubleword inside the L2 (data_rd_q), but the load_aligner
    // RE-DERIVES the lb/lh/lw sign-extension high word ({32{word[31]}} etc.,
    // alignment_units.sv:147-198) COMBINATIONALLY DOWNSTREAM of that flop, into
    // the ROB capture edge. That fresh 1-bit -> N replicate is the ONE uncovered
    // sign-bit fan-out on the load path; on silicon it drops to 0
    // (0xffffffff_fffff023 -> 0x00000000_fffff023). The placement-only
    // LDALIGN_HIWORD_FIX was INSUFFICIENT (mirrors STFWD_HIWORD_FIX being
    // superseded by STFWD_STALL) because it only re-routes the same single-cycle
    // combinational replicate; it does not give the high word a SETTLED cycle.
    //
    // THE FIX (mirrors LDRET_ACKLATCH's "shift the whole bundle +1 together"):
    // register the load/AMO/store-fwd completion bundle {complete, rob_id, data}
    // exactly one cycle, so the ROB samples lsu_rob_data_o from a STATIC flop, not
    // the live aligner mux+replicate cone. Macro-OFF path is byte-identical (the
    // outputs are the combinational producers directly).
    //
    // Why this is value-exact / +1-latency only: the ROB writes by rob_id into an
    // out-of-order entry array (rob.sv:289-291: an idempotent `complete<=1` +
    // `rd_data<=lsu_rd_data`). Marking the entry complete one cycle later with the
    // SAME (now settled) value is invisible to correctness — commit waits on the
    // complete bit. The LSU's own advance (ld_unqueue / load_in_progress clear in
    // lsu_controller.sv) is driven by mem_ack/st_fwd_hit, NOT by this registered
    // completion, so registering it cannot stall or deadlock the LSU.
    //
    // Back-to-back safety: a normal-load completion (mem_ack & load_in_progress)
    // has a guaranteed >=1 idle cycle between assertions (load_in_progress clears
    // on ack, a new load cannot start until ~transaction_in_progress, so the next
    // ack is >=2 cycles later). A store-fwd hit CAN be back-to-back, but the
    // 1-deep register presents the OLD value for exactly the cycle it loads the
    // NEW value (NBA): the ROB captures the presented (old) value at that same
    // edge while the new value loads in -> no completion is ever dropped. This is
    // identical to the LDRET_ACKLATCH data_rd_q back-to-back proof.
    //
    // STORE completion is UNAFFECTED: it uses lsu_st_rob_id_o + lsu_st_comp_valid_o
    // (NOT this bundle), both left combinational, so store commit timing is
    // unchanged. lsu_comm_rob_id_o is also left combinational (it feeds the
    // store comp_q head and the data_path dummy_ack FSM).
    logic                  lsu_rob_complete_q;
    logic [ROB_BITS-1:0]   lsu_rob_id_q;
    logic [DATA_WIDTH-1:0] lsu_rob_data_q;
`ifdef ROB_GEN_TAG
    logic [2:0]            lsu_rob_gen_q;
    assign lsu_rob_gen_o = lsu_rob_gen_q;
`endif
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            lsu_rob_complete_q <= 1'b0;
            lsu_rob_id_q       <= '0;
            lsu_rob_data_q     <= '0;
        end else begin
            // Single-cycle strobe: only update data/id on a real completion, so a
            // non-completion cycle cannot clobber a just-captured value before the
            // ROB samples it. complete is a 1-cycle pulse regardless.
            lsu_rob_complete_q <= lsu_rob_complete_comb;
            if (lsu_rob_complete_comb) begin
                lsu_rob_id_q   <= lsu_rob_id_comb;
                lsu_rob_data_q <= lsu_rob_data_comb;
`ifdef ROB_GEN_TAG
                lsu_rob_gen_q  <= ld_gen_head;
`endif
            end
        end
    end
    assign lsu_rob_complete_o = lsu_rob_complete_q;
    assign lsu_rob_id_o       = lsu_rob_id_q;
    assign lsu_rob_data_o     = lsu_rob_data_q;
`else
    assign lsu_rob_complete_o = lsu_rob_complete_comb;
    assign lsu_rob_id_o       = lsu_rob_id_comb;
    assign lsu_rob_data_o     = lsu_rob_data_comb;
`endif

    // AMO → ROB: no longer used (AMO stores bypass store queue)
    assign lsu_amo_set_store_o = 1'b0;
    assign lsu_amo_rob_id_o    = '0;

    // Direct commit: store is at MEM stage, comp_q is FULL (deadlock scenario).
    // Only fire when comp_q is full (!st_ready) AND the store isn't already in comp_q.
    // This allows the older store to bypass comp_q and go straight to comm_q.
    // Must NOT fire when comp_q has space — let the store enqueue normally.
    assign lsu_st_direct_valid_o = mem_write_i && !amo_active && !st_ready
                                   && (mem_rob_id_mem_i == rob_head_i);

`ifdef TRACE_RTL
    //-----------------------------------------------------------------
    // TRACE_RTL (instrumentation, gated): LSU memory-interface trace. Tag = LSU.
    // Prints the ACTUAL address / store data / control the LSU issues to the
    // memory system each cycle it drives a read or write, plus the ack/err that
    // comes back, and the access queue head info. Macro-off folds away.
    //-----------------------------------------------------------------
    always_ff @(posedge clk)
    if (reset_n)
    begin
        // A memory access is being issued to the cache this cycle
        if (mem_read_mem_o || mem_write_mem_o)
            $display("[%0t] LSU MEM-ISSUE rd=%0d wr=%0d addr=%016h wdata=%016h wsel=%0h fun3=%0h hold=%0d",
                     $time, mem_read_mem_o, mem_write_mem_o, mem_addr_mem_o,
                     mem_wdata_mem_o, mem_wsel_mem_o, mem_fun3_mem_o, mem_hold_i);
        // Memory ack / err returned this cycle
        if (mem_ack_mem_i || mem_err_mem_i)
            $display("[%0t] LSU MEM-ACK   ack=%0d err=%0d rdata=%016h ld_inprog=%0d st_inprog=%0d",
                     $time, mem_ack_mem_i, mem_err_mem_i, mem_rdata_mem_i,
                     load_in_progress, store_in_progress);
    end
`endif


`ifdef LSU_STUCK_PROBE
    // Additive, ifdef-gated, default-OFF: report the LSU handshake when a load has
    // been in progress far longer than any legitimate miss, i.e. the wedge.
    integer lsp_cnt;
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) lsp_cnt <= 0;
        else if (load_in_progress) begin
            lsp_cnt <= lsp_cnt + 1;
            if (lsp_cnt == 300 || lsp_cnt == 20000)
                $display("[LSUSTUCK] t=%0t cnt=%0d ld_rob_id=%0d orphaned=%b | req: rd=%b wr=%b addr=%h | rsp: ack=%b err=%b | flush=%b flush_id=%0d rob_head=%0d | fwd_hit=%b amo=%b",
                         $time, lsp_cnt, ld_rob_id_o, load_orphaned_q,
                         mem_read_mem_o, mem_write_mem_o, mem_addr_mem_o,
                         mem_ack_mem_i, mem_err_mem_i,
                         rob_flush_i, rob_flush_rob_id_i, rob_head_i,
                         st_fwd_hit, amo_active);
        end else lsp_cnt <= 0;
    end
`endif

endmodule
