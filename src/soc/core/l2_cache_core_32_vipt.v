`timescale 1ns/1ps
module l2_cache_core_32_vipt
(
    // Inputs
     input           clk_i
    ,input           rst_i
    ,input           flush_i
    ,input  [ 31:0]  inport_addr_i
    ,input  [ 31:0]  inport_paddr_i
    ,input           SelHPTW
    ,input  [ 31:0]  inport_data_wr_i
    ,input           inport_rd_i
    ,input  [  3:0]  inport_wr_i
    ,input           outport_accept_i
    ,input           outport_ack_i
    ,input           outport_error_i
    ,input  [255:0]  outport_read_data_i

    // Outputs
    ,output [31:0]   inport_data_rd_o
    ,output          inport_accept_o
    ,output          inport_ack_o
    ,output          inport_error_o
    ,output          outport_wr_o
    ,output          outport_rd_o
    ,output [ 31:0]  outport_addr_o
    ,output [255:0]  outport_write_data_o
`ifdef ICACHE_CAP
    // ---- Internal I-cache lookup observability (2026-06-16 fetch-corruption diag) ----
    // All ICACHE_CAP-gated; macro-off path is byte-identical.
    ,output [31:0]   dbg_ic_idx_o       // inport_addr_m_q (registered request addr the lookup uses)
    ,output [31:0]   dbg_ic_dramaddr_o  // data_addr_m_r zero-extended (data-RAM read index)
    ,output [31:0]   dbg_ic_tag_o       // req_addr_tag_cmp_m_w zero-extended (tag compared this lookup)
    ,output [31:0]   dbg_ic_hitway_o    // {.., tag3..0_hit, replace_way_q, tag_hit_any}
`endif
);
wire [255:0] data0_data_out_m_w;
wire [255:0] data1_data_out_m_w;
wire [255:0] data2_data_out_m_w;
wire [255:0] data3_data_out_m_w;
wire tag_hit_any_m_w;
wire tag0_hit_m_w;
wire tag1_hit_m_w;
wire tag2_hit_m_w;
wire tag3_hit_m_w;
//-----------------------------------------------------------------
// This cache instance is 2 way set associative.
// The total size is 128KB.
// The replacement policy is a limited pseudo random scheme
// (between lines, toggling on line thrashing).
// The cache is a write back cache, with allocate on read and write.
//-----------------------------------------------------------------
// Number of ways
localparam L2_CACHE_NUM_WAYS           = 4;

// Number of cache lines
localparam L2_CACHE_NUM_LINES          = 128;
localparam L2_CACHE_LINE_ADDR_W        = 7;

// Line size (e.g. 32-bytes)
localparam L2_CACHE_LINE_SIZE_W        = 5;
// VCS-parse: hoisted from ~line 772/775 (used by DCACHE_B2B_STALL b2b block ~256/342).
localparam CACHE_DATA_ADDR_W = L2_CACHE_LINE_ADDR_W+L2_CACHE_LINE_SIZE_W-2;
reg [CACHE_DATA_ADDR_W-1:0] data_addr_x_r;
// check
localparam L2_CACHE_LINE_SIZE          = 32;
localparam L2_CACHE_LINE_WORDS         = 8;

// Request -> tag address mapping
localparam L2_CACHE_TAG_REQ_LINE_L     = 5;  // L2_CACHE_LINE_SIZE_W
localparam L2_CACHE_TAG_REQ_LINE_H     = 11; // L2_CACHE_LINE_ADDR_W+L2_CACHE_LINE_SIZE_W-1
localparam L2_CACHE_TAG_REQ_LINE_W     = 7;  // L2_CACHE_LINE_ADDR_W
`define L2_CACHE_TAG_REQ_RNG          L2_CACHE_TAG_REQ_LINE_H:L2_CACHE_TAG_REQ_LINE_L

// Tag fields
`define L2_CACHE_TAG_ADDR_RNG          19:0
localparam L2_CACHE_TAG_ADDR_BITS      = 20;
localparam L2_CACHE_TAG_DIRTY_BIT      = L2_CACHE_TAG_ADDR_BITS + 0;
localparam L2_CACHE_TAG_VALID_BIT      = L2_CACHE_TAG_ADDR_BITS + 1;
localparam L2_CACHE_TAG_DATA_W         = L2_CACHE_TAG_ADDR_BITS + 2;

// Tag compare bits
localparam L2_CACHE_TAG_CMP_ADDR_L     = L2_CACHE_TAG_REQ_LINE_H + 1;
localparam L2_CACHE_TAG_CMP_ADDR_H     = 32-1;
localparam L2_CACHE_TAG_CMP_ADDR_W     = L2_CACHE_TAG_CMP_ADDR_H - L2_CACHE_TAG_CMP_ADDR_L + 1;
`define   L2_CACHE_TAG_CMP_ADDR_RNG   31:12
reg [L2_CACHE_TAG_REQ_LINE_W-1:0] flush_addr_q;
reg            flush_pend_q;   // VCS-parse: hoisted (used at next_state_r block ~303 before its old decl at ~374)
reg [L2_CACHE_TAG_REQ_LINE_W-1:0] tag_addr_x_r;
reg [L2_CACHE_TAG_REQ_LINE_W-1:0] tag_addr_m_r;

//-----------------------------------------------------------------
// Request buffer
//-----------------------------------------------------------------
reg [31:0]  inport_addr_m_q;
reg [31:0]  inport_data_m_q;
reg [3:0]   inport_wr_m_q;
reg         inport_rd_m_q;
reg [31:0]  inport_paddr_m_q;
// Low bits for virtual/physical indexing
wire [11:0] NextSet    = inport_addr_i[11:0];
wire [11:0] PNextSet   = inport_paddr_i[11:0];
wire [11:0] NextSet_m  = inport_addr_m_q[11:0];
wire [11:0] PNextSet_m = inport_paddr_m_q[11:0];
// Address mapping example:
//  31          16 15 14 13 12 11 10 09 08 07 06 05 04 03 02 01 00
// |--------------|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
//  +--------------------+  +--------------------+   +------------+
//  |  Tag address.      |  |   Line address     |      Address 
//  |                    |  |                    |      within line
//  |                    |  |                    |
//  |                    |  |                    |- L2_CACHE_TAG_REQ_LINE_L
//  |                    |  |- L2_CACHE_TAG_REQ_LINE_H
//  |                    |- L2_CACHE_TAG_CMP_ADDR_L
//  |- L2_CACHE_TAG_CMP_ADDR_H

//-----------------------------------------------------------------
// States
//-----------------------------------------------------------------
localparam STATE_W           = 4;
localparam STATE_RESET       = 4'd0;
localparam STATE_FLUSH_ADDR  = 4'd1;
localparam STATE_FLUSH       = 4'd2;
localparam STATE_LOOKUP      = 4'd3;
localparam STATE_READ        = 4'd4;
localparam STATE_WRITE       = 4'd5;
localparam STATE_REFILL      = 4'd6;
localparam STATE_EVICT       = 4'd7;
localparam STATE_EVICT_WAIT  = 4'd8;

// States
reg [STATE_W-1:0]           next_state_r;
reg [STATE_W-1:0]           state_q;




//chunk - data*_write_m_r declared near their always blocks

always @ (posedge clk_i )
if (rst_i)
begin
    inport_addr_m_q      <= 32'b0;
    inport_data_m_q      <= 32'b0;
    inport_wr_m_q        <= 4'b0;
    inport_rd_m_q        <= 1'b0;
    inport_paddr_m_q     <= 32'b0;
end
else if (inport_accept_o)
begin
    inport_addr_m_q      <= inport_addr_i;
    inport_data_m_q      <= inport_data_wr_i;
    inport_wr_m_q        <= inport_wr_i;
    inport_rd_m_q        <= inport_rd_i;
    inport_paddr_m_q     <= inport_paddr_i;
end
else if (inport_ack_o)
begin
    inport_addr_m_q      <= 32'b0;
    inport_data_m_q      <= 32'b0;
    inport_wr_m_q        <= 4'b0;
    inport_rd_m_q        <= 1'b0;
    inport_paddr_m_q     <= 32'b0;
end

`ifdef IDX_FIX
//-----------------------------------------------------------------
// IDX_FIX (2026-06-15) — silicon fetch-corruption fix.
//
// ROOT CAUSE: the BRAM read port (addr0_i = tag_addr_x_r / data_addr_x_r) was
// driven combinationally in the LOOKUP fast path from the LIVE fetch address
// (NextSet = inport_addr_i[11:0] = current_pc). During a 2-byte-misaligned
// C-ext word-SPANNING fetch the upstream PC oscillates combinationally, so the
// live index is NOT settled at the BRAM clock edge on silicon -> the BRAM
// latches a TRANSIENT wrong index -> reads a foreign set/line -> the hit/data
// path returns another physical line's word (CAP5: PA 0x80bbea84 returned
// 0xe0a2715d, the word resident at 0x8001089c). Zero-delay sim always settles,
// so this is silicon-only.
//
// FIX: drive the BRAM read index from a CLEAN registered flop (idx_*_q) that
// only changes at a clock edge, so the BRAM never sees a transient index. The
// registered index is one cycle behind the request capture, so the BRAM output
// is valid one cycle later than before -> the hit decision / ack are deferred
// by one cycle in the LOOKUP fast path (lookup_armed_q), which the core's IC
// FSM tolerates (it waits for icache_ack). The registered index aligns with the
// registered compare address inport_paddr_m_q (which the compare already uses),
// so functional correctness is preserved. Macro-off path is byte-identical.
//
// Registered low-12 read index. Captured from the live address on the SAME
// edge that loads inport_addr_m_q, so idx_addr_q == inport_addr_m_q[11:0] and
// idx_paddr_q == inport_paddr_m_q[11:0] one cycle after capture, but as a
// glitch-free flop output rather than a live combinational net.
reg [11:0] idx_addr_q;
reg [11:0] idx_paddr_q;
always @ (posedge clk_i)
if (rst_i)
begin
    idx_addr_q  <= 12'b0;
    idx_paddr_q <= 12'b0;
end
else if (inport_accept_o)
begin
    idx_addr_q  <= inport_addr_i[11:0];
    idx_paddr_q <= inport_paddr_i[11:0];
end

wire [11:0] IdxSet  = idx_addr_q;
wire [11:0] PIdxSet = idx_paddr_q;

// One-cycle "armed" pipeline: a request was captured into the M-stage and the
// registered read index is now valid -> the BRAM output settles THIS cycle, so
// the hit decision / ack may fire. Cleared when the access is acked/accepted.
reg lookup_armed_q;
`endif

//-----------------------------------------------------------------
// ICACHE_B2B_STALL (2026-06-16): silicon FETCH-corruption high-PARCEL fix.
//
// The exact I-cache mirror of DCACHE_B2B_STALL (l2_cache_core_vipt.sv:260-312).
// Removes the READ-ADDRESS-TRANSITION trigger that the module-level repro
// (run_memsys_matrix_i.sh) proves is the silicon mechanism for the word-spanning
// fetch corruption (got=0x0000_3378 exp=0xAAAA_3378 — the high parcel lost;
// merged spanning insn span_got=0x3378_0000 vs span_exp=0x3378_AAAA — the high
// parcel becomes a foreign half-word, exactly the silicon 0x715d symptom).
//
// Mechanism (see tb/l2_cache_data_ram_32_silmodel.sv H2): the data-RAM read port
// index is data_addr_x_r[..:3], sourced from the X-STAGE fetch request
// (NextSet=inport_addr_i[11:0], or IdxSet under IDX_FIX). The BRAM read is
// REGISTERED (ram_read0_q), so the word for an M-stage fetch was read when that
// request was at the X-stage one cycle earlier. On a word-spanning 32-bit insn
// the second of two back-to-back fetches drives the read port to the NEXT
// consecutive word every cycle, so on the cycle a new row is fetched the
// registered read-output's far (high) parcel [31:16] is still settling; in a
// marginal post-route cone the consumer captures it wrong on exactly that
// transition cycle (atrans_q in the sil model). The high parcel [31:16] is the
// half-word the IADU pairs into o_inst = {i_inst[15:0], prev_inst[31:16]}.
//
// The fix gives every NEW read row a full settled cycle before it is consumed:
// when a fetch at the X-stage would drive the read port to a DIFFERENT data-RAM
// row than the M-stage just used, de-assert inport_accept_o for ONE cycle (a
// bubble). During that bubble the X-stage request stays presented, so
// data_addr_x_r keeps pointing at the SAME new row (the default assignment) —
// addr0_i does NOT transition again, the BRAM output settles (atrans_q drops),
// and the request is accepted on the next cycle reading clean settled data.
// b2b_stalled_q guarantees EXACTLY ONE bubble per row-transition (no deadlock):
// it records the bubble was inserted and clears as soon as accept fires.
// Macro-off: byte-identical (the new accept branch + tracker are `ifdef-gated;
// the default data_addr_x_r already holds the new row across the bubble because
// the unaccepted X-stage request is held upstream by the IF FSM).
//
// Independent of IDX_FIX: IDX_FIX stabilizes the read index against a TRANSIENT
// (mid-cycle oscillating) live PC at the BRAM edge; ICACHE_B2B_STALL stops a
// SETTLED-but-new row index from being CONSUMED on the same edge it transitions.
// They address two distinct silicon effects on the same read port; either alone
// can be built, and the production set runs both (see verilator.f / run_synth).
//-----------------------------------------------------------------
`ifdef ICACHE_B2B_STALL
reg  b2b_stalled_q;
reg  [CACHE_DATA_ADDR_W-1-3:0] b2b_prevrow_q;  // row the read port pointed at LAST cycle
reg  b2b_prevrow_vld_q;                         // a read was driving the port last cycle
// Row index the X-stage (INCOMING) fetch maps to. This must be the row of the
// request that would become the NEXT read on addr0_i — i.e. the LIVE incoming
// address (NextSet/PNextSet = inport_addr_i/inport_paddr_i), in BOTH the baseline
// and the IDX_FIX builds.
//
// IMPORTANT (discrimination finding 2026-06-16): under IDX_FIX the data-RAM read
// index data_addr_x_r is sourced from the REGISTERED IdxSet/PIdxSet, which holds
// the row of the request ALREADY resident on the read port THIS cycle (it was
// captured on the last accept) — that is exactly what b2b_prevrow_q tracks. If
// b2b_xrow_w were also taken from IdxSet it would equal b2b_prevrow_q every cycle
// and the hazard would never fire (the stall would be inert under IDX_FIX). The
// incoming row is always the live inport_addr_i, so compare the LIVE address row
// against the row currently driving addr0_i (b2b_prevrow_q = data_addr_x_r row).
wire [CACHE_DATA_ADDR_W-1-3:0] b2b_xrow_w =
        (SelHPTW ? PNextSet[CACHE_DATA_ADDR_W+2-1:2] : NextSet[CACHE_DATA_ADDR_W+2-1:2]) >> 3;
// Read-address-transition hazard (the silicon H2 trigger): a fetch is presented at
// the X-stage whose data-RAM row DIFFERS from the row the read port pointed at last
// cycle, so addr0_i would TRANSITION and the registered read output of the new row
// is captured on the same (consume) edge it settles. Insert exactly one bubble
// (de-assert accept) so the new row is held a full settled cycle before it is
// accepted/consumed. Fires only in STATE_LOOKUP (single-cycle hit path); the
// refill/evict/flush paths already sequence the read port deterministically.
wire b2b_read_haz_w = (state_q == STATE_LOOKUP) && inport_rd_i
                      && b2b_prevrow_vld_q && (b2b_xrow_w != b2b_prevrow_q)
                      && !b2b_stalled_q;
`endif

reg inport_accept_r;

always @ *
begin
    inport_accept_r = 1'b0;

    if (state_q == STATE_LOOKUP)
    begin
        // Previous access missed - do not accept new requests
        if ((inport_rd_m_q || (inport_wr_m_q != 4'b0)) && !tag_hit_any_m_w)
            inport_accept_r = 1'b0;
        // Write followed by read - detect writes to the same line, or addresses which alias in tag lookups
        else if ((|inport_wr_m_q) && inport_rd_i && inport_addr_i[31:2] == inport_addr_m_q[31:2])
            inport_accept_r = 1'b0;
        // FIX 2026-06-15: ACTUALLY hold off new accesses while a resume-flush is requested or
        // pending (the 2026-06-12 comment claimed this but the code unconditionally accepted).
        // Without it a fetch is accepted in the LOOKUP cycle just before the FLUSH walk starts
        // and can be served a stale (pre-DM-load) hit. flush_pend_q clears when the walk begins
        // (no deadlock). flushing_q states already force accept=0 via the default.
        else if (flush_i || flush_pend_q)
            inport_accept_r = 1'b0;
`ifdef IDX_FIX
        // IDX_FIX: with the registered read index, the BRAM output for a just-
        // captured request is not valid until the NEXT cycle. Hold off accepting
        // a new request until the current one has been served (armed -> acked),
        // so the registered index is not overwritten before its data is read.
        else if (inport_rd_m_q && !lookup_armed_q)
            inport_accept_r = 1'b0;
`endif
`ifdef ICACHE_B2B_STALL
        // Back-to-back consecutive-word fetch: insert exactly one bubble so the
        // read-port row index is held (tracker below) and does not transition on
        // the consume cycle -> the new word's high parcel settles before capture.
        else if (b2b_read_haz_w)
            inport_accept_r = 1'b0;
`endif
        else
            inport_accept_r = 1'b1;
    end
end

assign inport_accept_o = inport_accept_r;

`ifdef ICACHE_B2B_STALL
// Tracker for the back-to-back read-row-transition hazard. Records the data-RAM
// row that drove the read port last cycle, and a one-shot stall flag so exactly
// one bubble is inserted per row transition (clears once the request is accepted).
always @ (posedge clk_i)
if (rst_i)
begin
    b2b_stalled_q     <= 1'b0;
    b2b_prevrow_q     <= {(CACHE_DATA_ADDR_W-3){1'b0}};
    b2b_prevrow_vld_q <= 1'b0;
end
else
begin
    // Track the row currently driving the read port (addr0_i = data_addr_x_r>>3).
    b2b_prevrow_q     <= data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
    b2b_prevrow_vld_q <= (state_q == STATE_LOOKUP);
    // set when we de-assert accept for the bubble; clear once the request is
    // actually accepted (it advanced) so the next transition can stall afresh.
    b2b_stalled_q     <= b2b_read_haz_w ? 1'b1 : (inport_accept_r ? 1'b0 : b2b_stalled_q);
end
`endif



// Tag comparison address (use physical tag bits)
wire [L2_CACHE_TAG_CMP_ADDR_W-1:0] req_addr_tag_cmp_m_w = inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];

//-----------------------------------------------------------------
// Registers / Wires
//-----------------------------------------------------------------
reg [1:0]  replace_way_q;

wire           pmem_wr_w;
wire           pmem_rd_w;
wire  [  7:0]  pmem_len_w;
wire  [ 31:0]  pmem_addr_w;
wire  [255:0]  pmem_write_data_w;
wire           pmem_accept_w;
wire           pmem_ack_w;
wire           pmem_error_w;
wire  [255:0]  pmem_read_data_w;

wire           evict_way_w;
wire           tag_dirty_any_m_w;
wire           tag_hit_and_dirty_m_w;

reg            flushing_q;
// flush_pend_q hoisted to ~line 85 (VCS use-before-decl); see note there.

//-----------------------------------------------------------------
// TAG RAMS
//-----------------------------------------------------------------


// Tag RAM address
always @ *
begin
`ifdef IDX_FIX
    // IDX_FIX: read index sourced from the GLITCH-FREE registered index (IdxSet /
    // PIdxSet, flop output) instead of the live combinational NextSet, so the BRAM
    // never latches a transient index during a spanning fetch. IdxSet tracks
    // inport_addr_m_q[11:0] (same load/clock) so it aligns with the M-stage compare.
    // Read Port - index uses virtual low-12 bits by default, physical when SelHPTW
    tag_addr_x_r = SelHPTW ? PIdxSet[`L2_CACHE_TAG_REQ_RNG] : IdxSet[`L2_CACHE_TAG_REQ_RNG];

    // Lookup
    if (state_q == STATE_LOOKUP && next_state_r == STATE_LOOKUP)
        tag_addr_x_r = SelHPTW ? PIdxSet[`L2_CACHE_TAG_REQ_RNG] : IdxSet[`L2_CACHE_TAG_REQ_RNG];
    // Cache flush
    else if (flushing_q)
        tag_addr_x_r = flush_addr_q;
    else
        tag_addr_x_r = SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`else
    // Read Port - index uses virtual low-12 bits by default, physical when SelHPTW
    tag_addr_x_r = SelHPTW ? PNextSet[`L2_CACHE_TAG_REQ_RNG] : NextSet[`L2_CACHE_TAG_REQ_RNG];

    // Lookup
    if (state_q == STATE_LOOKUP && next_state_r == STATE_LOOKUP)
        tag_addr_x_r = SelHPTW ? PNextSet[`L2_CACHE_TAG_REQ_RNG] : NextSet[`L2_CACHE_TAG_REQ_RNG];
    // Cache flush
    else if (flushing_q)
        tag_addr_x_r = flush_addr_q;
    else
        tag_addr_x_r = SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

    // Write Port
    tag_addr_m_r = flush_addr_q;

    // Cache flush
    if (flushing_q || state_q == STATE_RESET)
        tag_addr_m_r = flush_addr_q;
    // Line refill / write
    else
        tag_addr_m_r = SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
end

// Tag RAM write data
reg [L2_CACHE_TAG_DATA_W-1:0] tag_data_in_m_r;
always @ *
begin
    tag_data_in_m_r = {(L2_CACHE_TAG_DATA_W){1'b0}};

    // Cache flush
    if (state_q == STATE_FLUSH || state_q == STATE_RESET || flushing_q)
        tag_data_in_m_r = {(L2_CACHE_TAG_DATA_W){1'b0}};
    // Line refill
    else if (state_q == STATE_REFILL)
    begin
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b0;
        tag_data_in_m_r[`L2_CACHE_TAG_ADDR_RNG] = inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
    // Evict completion
    else if (state_q == STATE_EVICT_WAIT)
    begin
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b0;
        tag_data_in_m_r[`L2_CACHE_TAG_ADDR_RNG] = inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
    // Write - mark entry as dirty
    else if (state_q == STATE_WRITE || (state_q == STATE_LOOKUP && (|inport_wr_m_q)))
    begin
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b1;
        tag_data_in_m_r[`L2_CACHE_TAG_ADDR_RNG] = inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
end

// Tag RAM write enable (way 0)
reg tag0_write_m_r;
always @ *
begin
    tag0_write_m_r = 1'b0;

    // Cache flush (reset)
    if (state_q == STATE_RESET)
        tag0_write_m_r = 1'b1;
    // Cache flush
    else if (state_q == STATE_FLUSH)
        tag0_write_m_r = !tag_dirty_any_m_w;
    // Write - hit, mark as dirty
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q))
        tag0_write_m_r = tag0_hit_m_w;
    // Write - write after refill
    else if (state_q == STATE_WRITE)
        tag0_write_m_r = (replace_way_q == 2'd0);
    // Write - mark entry as dirty
    else if (state_q == STATE_EVICT_WAIT && pmem_ack_w)
        tag0_write_m_r = (replace_way_q == 2'd0);
    // Line refill
    else if (state_q == STATE_REFILL)
        tag0_write_m_r = pmem_ack_w && (replace_way_q == 2'd0);
end

wire [L2_CACHE_TAG_DATA_W-1:0] tag0_data_out_m_w;

l2_cache_tag_ram_32
u_tag0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, tag_addr_x_r}),
  .data0_o(tag0_data_out_m_w),

  // Write
  .addr1_i({4'b0, tag_addr_m_r}),
  .data1_i(tag_data_in_m_r),
  .wr1_i(tag0_write_m_r)
);

`ifdef verilator
function addr_hit_way0; /* verilator public */
input  [31:0]  addr;
reg [L2_CACHE_TAG_DATA_W-1:0] tag_data;
begin
    tag_data = u_tag0.ram[addr[`L2_CACHE_TAG_REQ_RNG]];
    addr_hit_way0 = tag_data[L2_CACHE_TAG_VALID_BIT] && (tag_data[`L2_CACHE_TAG_ADDR_RNG] == addr[`L2_CACHE_TAG_CMP_ADDR_RNG]);
end
endfunction
`endif

wire                              tag0_valid_m_w     = tag0_data_out_m_w[L2_CACHE_TAG_VALID_BIT];
wire                              tag0_dirty_m_w     = tag0_data_out_m_w[L2_CACHE_TAG_DIRTY_BIT];
wire [L2_CACHE_TAG_ADDR_BITS-1:0] tag0_addr_bits_m_w = tag0_data_out_m_w[`L2_CACHE_TAG_ADDR_RNG];

// Tag hit?
assign                           tag0_hit_m_w = tag0_valid_m_w ? (tag0_addr_bits_m_w == req_addr_tag_cmp_m_w) : 1'b0;

// Tag RAM write enable (way 1)
reg tag1_write_m_r;
always @ *
begin
    tag1_write_m_r = 1'b0;

    // Cache flush (reset)
    if (state_q == STATE_RESET)
        tag1_write_m_r = 1'b1;
    // Cache flush
    else if (state_q == STATE_FLUSH)
        tag1_write_m_r = !tag_dirty_any_m_w;
    // Write - hit, mark as dirty
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q))
        tag1_write_m_r = tag1_hit_m_w;
    // Write - write after refill
    else if (state_q == STATE_WRITE)
        tag1_write_m_r = (replace_way_q == 2'd1);
    // Write - mark entry as dirty
    else if (state_q == STATE_EVICT_WAIT && pmem_ack_w)
        tag1_write_m_r = (replace_way_q == 2'd1);
    // Line refill
    else if (state_q == STATE_REFILL)
        tag1_write_m_r = pmem_ack_w && (replace_way_q == 2'd1);
end

wire [L2_CACHE_TAG_DATA_W-1:0] tag1_data_out_m_w;

l2_cache_tag_ram_32
u_tag1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, tag_addr_x_r}),
  .data0_o(tag1_data_out_m_w),

  // Write
  .addr1_i({4'b0, tag_addr_m_r}),
  .data1_i(tag_data_in_m_r),
  .wr1_i(tag1_write_m_r)
);

`ifdef verilator
function addr_hit_way1; /* verilator public */
input  [31:0]  addr;
reg [L2_CACHE_TAG_DATA_W-1:0] tag_data;
begin
    tag_data = u_tag1.ram[addr[`L2_CACHE_TAG_REQ_RNG]];
    addr_hit_way1 = tag_data[L2_CACHE_TAG_VALID_BIT] && (tag_data[`L2_CACHE_TAG_ADDR_RNG] == addr[`L2_CACHE_TAG_CMP_ADDR_RNG]);
end
endfunction
`endif

wire                              tag1_valid_m_w     = tag1_data_out_m_w[L2_CACHE_TAG_VALID_BIT];
wire                              tag1_dirty_m_w     = tag1_data_out_m_w[L2_CACHE_TAG_DIRTY_BIT];
wire [L2_CACHE_TAG_ADDR_BITS-1:0] tag1_addr_bits_m_w = tag1_data_out_m_w[`L2_CACHE_TAG_ADDR_RNG];

// Tag hit?
assign                           tag1_hit_m_w = tag1_valid_m_w ? (tag1_addr_bits_m_w == req_addr_tag_cmp_m_w) : 1'b0;


// Tag RAM write enable (way 2)
reg tag2_write_m_r;
always @ *
begin
    tag2_write_m_r = 1'b0;

    // Cache flush (reset)
    if (state_q == STATE_RESET)
        tag2_write_m_r = 1'b1;
    // Cache flush
    else if (state_q == STATE_FLUSH)
        tag2_write_m_r = !tag_dirty_any_m_w;
    // Write - hit, mark as dirty
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q))
        tag2_write_m_r = tag2_hit_m_w;
    // Write - write after refill
    else if (state_q == STATE_WRITE)
        tag2_write_m_r = (replace_way_q == 2'd2);
    // Write - mark entry as dirty
    else if (state_q == STATE_EVICT_WAIT && pmem_ack_w)
        tag2_write_m_r = (replace_way_q == 2'd2);
    // Line refill
    else if (state_q == STATE_REFILL)
        tag2_write_m_r = pmem_ack_w && (replace_way_q == 2'd2);
end

wire [L2_CACHE_TAG_DATA_W-1:0] tag2_data_out_m_w;

l2_cache_tag_ram_32
u_tag2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, tag_addr_x_r}),
  .data0_o(tag2_data_out_m_w),

  // Write
  .addr1_i({4'b0, tag_addr_m_r}),
  .data1_i(tag_data_in_m_r),
  .wr1_i(tag2_write_m_r)
);

wire                              tag2_valid_m_w     = tag2_data_out_m_w[L2_CACHE_TAG_VALID_BIT];
wire                              tag2_dirty_m_w     = tag2_data_out_m_w[L2_CACHE_TAG_DIRTY_BIT];
wire [L2_CACHE_TAG_ADDR_BITS-1:0] tag2_addr_bits_m_w = tag2_data_out_m_w[`L2_CACHE_TAG_ADDR_RNG];

// Tag hit?
assign                           tag2_hit_m_w = tag2_valid_m_w ? (tag2_addr_bits_m_w == req_addr_tag_cmp_m_w) : 1'b0;


// Tag RAM write enable (way 3)
reg tag3_write_m_r;
always @ *
begin
    tag3_write_m_r = 1'b0;

    // Cache flush (reset)
    if (state_q == STATE_RESET)
        tag3_write_m_r = 1'b1;
    // Cache flush
    else if (state_q == STATE_FLUSH)
        tag3_write_m_r = !tag_dirty_any_m_w;
    // Write - hit, mark as dirty
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q))
        tag3_write_m_r = tag3_hit_m_w;
    // Write - write after refill
    else if (state_q == STATE_WRITE)
        tag3_write_m_r = (replace_way_q == 2'd3);
    // Write - mark entry as dirty
    else if (state_q == STATE_EVICT_WAIT && pmem_ack_w)
        tag3_write_m_r = (replace_way_q == 2'd3);
    // Line refill
    else if (state_q == STATE_REFILL)
        tag3_write_m_r = pmem_ack_w && (replace_way_q == 2'd3);
end

wire [L2_CACHE_TAG_DATA_W-1:0] tag3_data_out_m_w;

l2_cache_tag_ram_32
u_tag3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, tag_addr_x_r}),
  .data0_o(tag3_data_out_m_w),

  // Write
  .addr1_i({4'b0, tag_addr_m_r}),
  .data1_i(tag_data_in_m_r),
  .wr1_i(tag3_write_m_r)
);

wire                              tag3_valid_m_w     = tag3_data_out_m_w[L2_CACHE_TAG_VALID_BIT];
wire                              tag3_dirty_m_w     = tag3_data_out_m_w[L2_CACHE_TAG_DIRTY_BIT];
wire [L2_CACHE_TAG_ADDR_BITS-1:0] tag3_addr_bits_m_w = tag3_data_out_m_w[`L2_CACHE_TAG_ADDR_RNG];

// Tag hit?
assign                           tag3_hit_m_w = tag3_valid_m_w ? (tag3_addr_bits_m_w == req_addr_tag_cmp_m_w) : 1'b0;


`ifdef ICACHE_NOHIT
// bug#4 bring-up: force the icache to ALWAYS MISS -> every fetch refills from
// DRAM (no caching). Tests false-hit hypothesis + validates the fetch path.
assign tag_hit_any_m_w = 1'b0;
`else
assign tag_hit_any_m_w = 1'b0
                   | tag0_hit_m_w
                   | tag1_hit_m_w
                   | tag2_hit_m_w
                   | tag3_hit_m_w
                    ;
`endif

assign tag_hit_and_dirty_m_w = 1'b0
                   | (tag0_hit_m_w & tag0_dirty_m_w)
                   | (tag1_hit_m_w & tag1_dirty_m_w)
                   | (tag2_hit_m_w & tag2_dirty_m_w)
                   | (tag3_hit_m_w & tag3_dirty_m_w)
                    ;

assign tag_dirty_any_m_w = 1'b0
                   | (tag0_valid_m_w & tag0_dirty_m_w)
                   | (tag1_valid_m_w & tag1_dirty_m_w)
                   | (tag2_valid_m_w & tag2_dirty_m_w)
                   | (tag3_valid_m_w & tag3_dirty_m_w)
                    ;

localparam EVICT_ADDR_W = 32 - L2_CACHE_LINE_SIZE_W;
reg         evict_way_r;
reg [255:0] evict_data_r;
reg [EVICT_ADDR_W-1:0] evict_addr_r;
always @ *
begin
    evict_way_r  = 1'b0;
    evict_addr_r = flushing_q ? {tag0_addr_bits_m_w, flush_addr_q} :
                                {tag0_addr_bits_m_w, (SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
    evict_data_r = data0_data_out_m_w;

    case (replace_way_q)
        2'd0:
        begin
            evict_way_r  = tag0_valid_m_w && tag0_dirty_m_w;
            evict_addr_r = flushing_q ? {tag0_addr_bits_m_w, flush_addr_q} :
                                        {tag0_addr_bits_m_w, (SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data0_data_out_m_w;
        end
        2'd1:
        begin
            evict_way_r  = tag1_valid_m_w && tag1_dirty_m_w;
            evict_addr_r = flushing_q ? {tag1_addr_bits_m_w, flush_addr_q} :
                                        {tag1_addr_bits_m_w, (SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data1_data_out_m_w;
        end
        2'd2:
        begin
            evict_way_r  = tag2_valid_m_w && tag2_dirty_m_w;
            evict_addr_r = flushing_q ? {tag2_addr_bits_m_w, flush_addr_q} :
                                        {tag2_addr_bits_m_w, (SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data2_data_out_m_w;
        end
        2'd3:
        begin
            evict_way_r  = tag3_valid_m_w && tag3_dirty_m_w;
            evict_addr_r = flushing_q ? {tag3_addr_bits_m_w, flush_addr_q} :
                                        {tag3_addr_bits_m_w, (SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data3_data_out_m_w;
        end
    endcase
end
assign                  evict_way_w  = (flushing_q || !tag_hit_any_m_w) && evict_way_r;
wire [EVICT_ADDR_W-1:0] evict_addr_w = evict_addr_r;
wire [255:0]            evict_data_w = evict_data_r;

//-----------------------------------------------------------------
// DATA RAMS
//-----------------------------------------------------------------
// Data addressing
// CACHE_DATA_ADDR_W + data_addr_x_r hoisted to ~line 62 (VCS use-before-decl).
reg [CACHE_DATA_ADDR_W-1:0] data_addr_m_r;
reg [CACHE_DATA_ADDR_W-1:0] data_write_addr_q;

// Data RAM refill write address
always @ (posedge clk_i )
if (rst_i)
    data_write_addr_q <= {(CACHE_DATA_ADDR_W){1'b0}};
else if (state_q != STATE_REFILL && next_state_r == STATE_REFILL)
    data_write_addr_q <= pmem_addr_w[CACHE_DATA_ADDR_W+2-1:2];
else if (state_q != STATE_EVICT && next_state_r == STATE_EVICT)
    data_write_addr_q <= data_addr_m_r + 1;
else if (state_q == STATE_REFILL && pmem_ack_w)
    data_write_addr_q <= data_write_addr_q + 1;
else if (state_q == STATE_EVICT && pmem_accept_w)
    data_write_addr_q <= data_write_addr_q + 1;

// Data RAM address
always @ *
begin
`ifdef IDX_FIX
    // IDX_FIX: data read index from the glitch-free registered IdxSet/PIdxSet.
    data_addr_x_r = SelHPTW ? PIdxSet[CACHE_DATA_ADDR_W+2-1:2] : IdxSet[CACHE_DATA_ADDR_W+2-1:2];
`else
    data_addr_x_r = SelHPTW ? PNextSet[CACHE_DATA_ADDR_W+2-1:2] : NextSet[CACHE_DATA_ADDR_W+2-1:2];
`endif
    data_addr_m_r = SelHPTW ? PNextSet_m[CACHE_DATA_ADDR_W+2-1:2] : NextSet_m[CACHE_DATA_ADDR_W+2-1:2];

    // Line refill / evict
    if (state_q == STATE_REFILL || state_q == STATE_EVICT)
    begin
        data_addr_x_r = data_write_addr_q;
        data_addr_m_r = data_addr_x_r;
    end
    else if (state_q == STATE_FLUSH || state_q == STATE_RESET)
    begin
        data_addr_x_r = {flush_addr_q, {(L2_CACHE_LINE_SIZE_W-2){1'b0}}};
        data_addr_m_r = data_addr_x_r;
    end
    else if (state_q != STATE_EVICT && next_state_r == STATE_EVICT)
    begin
        data_addr_x_r = {(SelHPTW ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG]), {(L2_CACHE_LINE_SIZE_W-2){1'b0}}};
        data_addr_m_r = data_addr_x_r;
    end
    // Lookup post refill
    else if (state_q == STATE_READ)
    begin
        data_addr_x_r = SelHPTW ? PNextSet_m[CACHE_DATA_ADDR_W+2-1:2] : NextSet_m[CACHE_DATA_ADDR_W+2-1:2];
    end
    // Possible line update on write
    else
        data_addr_m_r = SelHPTW ? PNextSet_m[CACHE_DATA_ADDR_W+2-1:2] : NextSet_m[CACHE_DATA_ADDR_W+2-1:2];
end


// Data RAM write enable (way 0)
reg [31:0] data0_write_m_r;
always @ *
begin
data0_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data0_write_m_r = (pmem_ack_w && replace_way_q == 2'd0) ? 32'hFFFFFFFF : 32'b0;

else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
begin
    case (SelHPTW ? inport_paddr_m_q[4:2] : inport_addr_m_q[4:2])
        3'd0: data0_write_m_r[3:0]    = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd1: data0_write_m_r[7:4]    = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd2: data0_write_m_r[11:8]   = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd3: data0_write_m_r[15:12]  = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd4: data0_write_m_r[19:16]  = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd5: data0_write_m_r[23:20]  = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd6: data0_write_m_r[27:24]  = inport_wr_m_q & {4{tag0_hit_m_w}};
        3'd7: data0_write_m_r[31:28]  = inport_wr_m_q & {4{tag0_hit_m_w}};
        default: ;
    endcase
end
end

wire [255:0] data0_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {8{inport_data_m_q}};

l2_cache_data_ram_32
u_data0_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data0_data_out_m_w[31:0]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data0_data_in_m_w[31:0]),
    .wr1_i(data0_write_m_r[3:0]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data0_data_out_m_w[63:32]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data0_data_in_m_w[63:32]),
    .wr1_i(data0_write_m_r[7:4]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data0_data_out_m_w[95:64]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data0_data_in_m_w[95:64]),
    .wr1_i(data0_write_m_r[11:8]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data0_data_out_m_w[127:96]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data0_data_in_m_w[127:96]),
    .wr1_i(data0_write_m_r[15:12]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_4
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data0_data_out_m_w[159:128]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data0_data_in_m_w[159:128]),
  .wr1_i(data0_write_m_r[19:16]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_5
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data0_data_out_m_w[191:160]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data0_data_in_m_w[191:160]),
  .wr1_i(data0_write_m_r[23:20]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_6
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data0_data_out_m_w[223:192]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data0_data_in_m_w[223:192]),
  .wr1_i(data0_write_m_r[27:24]),
  .data1_o()
);
l2_cache_data_ram_32
u_data0_7
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data0_data_out_m_w[255:224]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data0_data_in_m_w[255:224]),
  .wr1_i(data0_write_m_r[31:28]),
  .data1_o()
);
//check this
`ifdef verilator
function [31:0] data_way0; /* verilator public */
input  [31:0]  addr;
begin
    case (addr[4:2])
    3'd0: data_way0 = u_data0_0.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd1: data_way0 = u_data0_1.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd2: data_way0 = u_data0_2.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd3: data_way0 = u_data0_3.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd4: data_way0 = u_data0_4.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd5: data_way0 = u_data0_5.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd6: data_way0 = u_data0_6.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd7: data_way0 = u_data0_7.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    default: ;
    endcase
end
endfunction
`endif


// Data RAM write enable (way 1)

reg [31:0] data1_write_m_r;
always @ *
begin
    data1_write_m_r = 32'b0;

    if (state_q == STATE_REFILL)
        data1_write_m_r = (pmem_ack_w && replace_way_q == 2'd1) ? 32'hFFFFFFFF : 32'b0;
    else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
    begin
        case (SelHPTW ? inport_paddr_m_q[4:2] : inport_addr_m_q[4:2])
        3'd0: data1_write_m_r[3:0] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd1: data1_write_m_r[7:4] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd2: data1_write_m_r[11:8] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd3: data1_write_m_r[15:12] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd4: data1_write_m_r[19:16] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd5: data1_write_m_r[23:20] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd6: data1_write_m_r[27:24] = inport_wr_m_q & {4{tag1_hit_m_w}};
        3'd7: data1_write_m_r[31:28] = inport_wr_m_q & {4{tag1_hit_m_w}};
        default: ;
        endcase
    end
end


wire [255:0] data1_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {8{inport_data_m_q}};


l2_cache_data_ram_32
u_data1_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data1_data_out_m_w[31:0]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data1_data_in_m_w[31:0]),
    .wr1_i(data1_write_m_r[3:0]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data1_data_out_m_w[63:32]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data1_data_in_m_w[63:32]),
    .wr1_i(data1_write_m_r[7:4]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data1_data_out_m_w[95:64]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data1_data_in_m_w[95:64]),
    .wr1_i(data1_write_m_r[11:8]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data1_data_out_m_w[127:96]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data1_data_in_m_w[127:96]),
    .wr1_i(data1_write_m_r[15:12]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_4
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data1_data_out_m_w[159:128]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data1_data_in_m_w[159:128]),
  .wr1_i(data1_write_m_r[19:16]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_5
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data1_data_out_m_w[191:160]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data1_data_in_m_w[191:160]),
  .wr1_i(data1_write_m_r[23:20]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_6
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data1_data_out_m_w[223:192]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data1_data_in_m_w[223:192]),
  .wr1_i(data1_write_m_r[27:24]),
  .data1_o()
);
l2_cache_data_ram_32
u_data1_7
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data1_data_out_m_w[255:224]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data1_data_in_m_w[255:224]),
  .wr1_i(data1_write_m_r[31:28]),
  .data1_o()
);

`ifdef verilator
function [31:0] data_way1; /* verilator public */
input  [31:0]  addr;
begin
    case (addr[4:2])
    3'd0: data_way1 = u_data1_0.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd1: data_way1 = u_data1_1.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd2: data_way1 = u_data1_2.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd3: data_way1 = u_data1_3.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd4: data_way1 = u_data1_4.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd5: data_way1 = u_data1_5.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd6: data_way1 = u_data1_6.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    3'd7: data_way1 = u_data1_7.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    default: ;
    endcase
end
endfunction
`endif



// Data RAM write enable (way 2)
reg [31:0] data2_write_m_r;
always @ *
begin
    data2_write_m_r = 32'b0;

    if (state_q == STATE_REFILL)
        data2_write_m_r = (pmem_ack_w && replace_way_q == 2'd2) ? 32'hFFFFFFFF : 32'b0;
    else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
    begin
        case (SelHPTW ? inport_paddr_m_q[4:2] : inport_addr_m_q[4:2])
        3'd0: data2_write_m_r[3:0] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd1: data2_write_m_r[7:4] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd2: data2_write_m_r[11:8] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd3: data2_write_m_r[15:12] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd4: data2_write_m_r[19:16] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd5: data2_write_m_r[23:20] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd6: data2_write_m_r[27:24] = inport_wr_m_q & {4{tag2_hit_m_w}};
        3'd7: data2_write_m_r[31:28] = inport_wr_m_q & {4{tag2_hit_m_w}};
        default: ;
        endcase
    end
end

wire [255:0] data2_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {8{inport_data_m_q}};

l2_cache_data_ram_32
u_data2_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data2_data_out_m_w[31:0]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data2_data_in_m_w[31:0]),
    .wr1_i(data2_write_m_r[3:0]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data2_data_out_m_w[63:32]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data2_data_in_m_w[63:32]),
    .wr1_i(data2_write_m_r[7:4]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data2_data_out_m_w[95:64]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data2_data_in_m_w[95:64]),
    .wr1_i(data2_write_m_r[11:8]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data2_data_out_m_w[127:96]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data2_data_in_m_w[127:96]),
    .wr1_i(data2_write_m_r[15:12]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_4
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data2_data_out_m_w[159:128]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data2_data_in_m_w[159:128]),
  .wr1_i(data2_write_m_r[19:16]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_5
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data2_data_out_m_w[191:160]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data2_data_in_m_w[191:160]),
  .wr1_i(data2_write_m_r[23:20]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_6
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data2_data_out_m_w[223:192]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data2_data_in_m_w[223:192]),
  .wr1_i(data2_write_m_r[27:24]),
  .data1_o()
);
l2_cache_data_ram_32
u_data2_7
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data2_data_out_m_w[255:224]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data2_data_in_m_w[255:224]),
  .wr1_i(data2_write_m_r[31:28]),
  .data1_o()
);

// Data RAM write enable (way 3)
reg [31:0] data3_write_m_r;


always @ *
begin
    data3_write_m_r = 32'b0;

    if (state_q == STATE_REFILL)
        data3_write_m_r = (pmem_ack_w && replace_way_q == 2'd3) ? 32'hFFFFFFFF : 32'b0;
    else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
    begin
        case (SelHPTW ? inport_paddr_m_q[4:2] : inport_addr_m_q[4:2])
        3'd0: data3_write_m_r[3:0] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd1: data3_write_m_r[7:4] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd2: data3_write_m_r[11:8] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd3: data3_write_m_r[15:12] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd4: data3_write_m_r[19:16] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd5: data3_write_m_r[23:20] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd6: data3_write_m_r[27:24] = inport_wr_m_q & {4{tag3_hit_m_w}};
        3'd7: data3_write_m_r[31:28] = inport_wr_m_q & {4{tag3_hit_m_w}};
        default: ;
        endcase
    end
end

wire [255:0] data3_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {8{inport_data_m_q}};


l2_cache_data_ram_32
u_data3_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data3_data_out_m_w[31:0]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data3_data_in_m_w[31:0]),
    .wr1_i(data3_write_m_r[3:0]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data3_data_out_m_w[63:32]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data3_data_in_m_w[63:32]),
    .wr1_i(data3_write_m_r[7:4]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data3_data_out_m_w[95:64]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data3_data_in_m_w[95:64]),
    .wr1_i(data3_write_m_r[11:8]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
    .data0_i(32'b0),
    .wr0_i(4'b0),
    .data0_o(data3_data_out_m_w[127:96]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
    .data1_i(data3_data_in_m_w[127:96]),
    .wr1_i(data3_write_m_r[15:12]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_4
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data3_data_out_m_w[159:128]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data3_data_in_m_w[159:128]),
  .wr1_i(data3_write_m_r[19:16]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_5
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data3_data_out_m_w[191:160]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data3_data_in_m_w[191:160]),
  .wr1_i(data3_write_m_r[23:20]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_6
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data3_data_out_m_w[223:192]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data3_data_in_m_w[223:192]),
  .wr1_i(data3_write_m_r[27:24]),
  .data1_o()
);
l2_cache_data_ram_32
u_data3_7
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(32'b0),
  .wr0_i(4'b0),
  .data0_o(data3_data_out_m_w[255:224]),

  // Write
  .addr1_i({4'b0, data_addr_m_r[CACHE_DATA_ADDR_W-1:3]}),
  .data1_i(data3_data_in_m_w[255:224]),
  .wr1_i(data3_write_m_r[31:28]),
  .data1_o()
);
//-----------------------------------------------------------------
// Flush counter
//-----------------------------------------------------------------


always @ (posedge clk_i )
if (rst_i)
    flush_addr_q <= {(L2_CACHE_TAG_REQ_LINE_W){1'b0}};
else if ((state_q == STATE_RESET) || (state_q == STATE_FLUSH && next_state_r == STATE_FLUSH_ADDR))
    flush_addr_q <= flush_addr_q + 1;
else if (state_q == STATE_LOOKUP)
    flush_addr_q <= {(L2_CACHE_TAG_REQ_LINE_W){1'b0}};

always @ (posedge clk_i )
if (rst_i)
    flushing_q <= 1'b0;
else if (state_q == STATE_LOOKUP && next_state_r == STATE_FLUSH_ADDR)
    flushing_q <= 1'b1;
else if (state_q == STATE_FLUSH && next_state_r == STATE_LOOKUP)
    flushing_q <= 1'b0;

reg flush_last_q;
always @ (posedge clk_i )
if (rst_i)
    flush_last_q <= 1'b0;
else if (state_q == STATE_LOOKUP)
    flush_last_q <= 1'b0;
else if (flush_addr_q == {(L2_CACHE_TAG_REQ_LINE_W){1'b1}})
    flush_last_q <= 1'b1;

//-----------------------------------------------------------------
// Replacement Policy
//----------------------------------------------------------------- 
// Using random replacement policy - this way we cycle through the ways
// when needing to replace a line.
always @ (posedge clk_i )
if (rst_i)
    replace_way_q <= 0;
else if (state_q == STATE_WRITE || state_q == STATE_READ)
    replace_way_q <= replace_way_q + 1;
else if (flushing_q && tag_dirty_any_m_w && !evict_way_w && state_q != STATE_FLUSH_ADDR)
    replace_way_q <= replace_way_q + 1;
else if (state_q == STATE_EVICT_WAIT && next_state_r == STATE_FLUSH_ADDR)
    replace_way_q <= 0;
else if (state_q == STATE_FLUSH && next_state_r == STATE_LOOKUP)
    replace_way_q <= 0;
else if (state_q == STATE_LOOKUP && next_state_r == STATE_FLUSH_ADDR)
    replace_way_q <= 0;

//-----------------------------------------------------------------
// Output Result
//-----------------------------------------------------------------
// SILICON FETCH-CORRUPTION FIX (2026-06-15): ported from D-cache l2_cache_core_vipt.sv:1184
// (2026-06-14 HPTW-livelock fix). The 32-bit word-select MUST use the M-stage (buffered)
// request address matching the line being acked, NOT the live X-stage/next address.
// data_addr_x_r[2:0] (= incoming inport_addr_i[4:2]) returns the WRONG 32-bit word of the
// correct line when the fetch PC oscillates during a 2-byte-misaligned C-ext spanning fetch
// -> wrong-line instruction on silicon (CAP5: PA 0x80bbea84 returned 0xe0a2715d = the word at
// 0x8001089c). Sim-masked: next addr not yet at inport_addr_i on the ack cycle in zero-delay
// sim. inport_addr_m_q[4:2] == inport_paddr_m_q[4:2] (page-offset bits, VA==PA).
wire [2:0] data_sel_q;
assign data_sel_q = inport_addr_m_q[4:2];

    // data output mux
reg [31:0]  data_r;
reg [255:0] data_wide_r;
always @ *
begin
    data_r      = 32'b0;
    data_wide_r = data0_data_out_m_w;

    case (1'b1)
    tag0_hit_m_w: data_wide_r = data0_data_out_m_w;
    tag1_hit_m_w: data_wide_r = data1_data_out_m_w;
    tag2_hit_m_w: data_wide_r = data2_data_out_m_w;
    tag3_hit_m_w: data_wide_r = data3_data_out_m_w;
    endcase

    case (data_sel_q)
    3'd0: data_r = data_wide_r[31:0];
    3'd1: data_r = data_wide_r[63:32];
    3'd2: data_r = data_wide_r[95:64];
    3'd3: data_r = data_wide_r[127:96];
    3'd4: data_r = data_wide_r[159:128];
    3'd5: data_r = data_wide_r[191:160];
    3'd6: data_r = data_wide_r[223:192];
    3'd7: data_r = data_wide_r[255:224];
    endcase
end

// VCS single-pass fwd-decl (moved up from below; combinationally assigned later —
// semantics unchanged, VCS-compile-only reorder for ICLDRET_ACKLATCH use above).
reg inport_ack_r;

`ifdef ICLDRET_ACKLATCH
// ICLDRET_ACKLATCH (2026-07-20): the icache read-return is a combinational 4:1 way x
// 8:1 word mux (data_r above) with NO ack-cycle latch — the icache analog of the
// dcache LDRET_ACKLATCH / Common Issue #6. On silicon the deep mux cone is still
// settling at the fetch-unit capture edge -> the high parcel of the fetched doubleword
// tears -> a valid-but-WRONG instruction executes -> SILENT wrong control-flow / hang
// (no fault, layout-dependent, worse with a larger code working set). Latch the
// fully-selected word on the internal armed-hit ack and delay the EXTERNAL ack +1;
// internal inport_ack_r is unchanged so request-buffer clear / lookup_armed_q disarm /
// 1-per-cycle throughput are intact (same shape as the dcache fix).
reg [31:0] ic_data_rd_q;
reg        ic_ack_dly_q;
always @(posedge clk_i)
begin
    if (rst_i) begin ic_data_rd_q <= 32'b0; ic_ack_dly_q <= 1'b0; end
    else begin
        if (inport_ack_r) ic_data_rd_q <= data_r;
        ic_ack_dly_q <= inport_ack_r;
    end
end
assign inport_data_rd_o  = ic_data_rd_q;
`else
assign inport_data_rd_o  = data_r;
`endif

//-----------------------------------------------------------------
// Next State Logic
//-----------------------------------------------------------------
always @ *
begin
    next_state_r = state_q;

    case (state_q)
    //-----------------------------------------
    // STATE_RESET
    //-----------------------------------------
    STATE_RESET :
    begin
        // Final line checked
        if (flush_last_q)
            next_state_r = STATE_LOOKUP;
    end
    //-----------------------------------------
    // STATE_FLUSH_ADDR
    //-----------------------------------------
    STATE_FLUSH_ADDR : next_state_r = STATE_FLUSH;
    //-----------------------------------------
    // STATE_FLUSH
    //-----------------------------------------
    STATE_FLUSH :
    begin
        // Dirty line detected - evict unless initial cache reset cycle
        if (tag_dirty_any_m_w)
        begin
            // Evict dirty line - else wait for dirty way to be selected
            if (evict_way_w)
                next_state_r = STATE_EVICT;
        end
        // Final line checked, nothing dirty
        else if (flush_last_q)
            next_state_r = STATE_LOOKUP;
        else
            next_state_r = STATE_FLUSH_ADDR;
    end
    //-----------------------------------------
    // STATE_LOOKUP
    //-----------------------------------------
    STATE_LOOKUP :
    begin
`ifdef IDX_FIX
        // IDX_FIX: the registered-index BRAM read for a just-captured READ request
        // is not valid until lookup_armed_q, so the hit/miss decision for reads
        // must wait for arming. Without this gate, tag_hit_any_m_w from the STALE
        // (previous-index) BRAM output could declare a spurious miss -> wrong REFILL.
        // Writes are decided immediately (icache RO; data uses registered M index).
        if ((inport_wr_m_q != 8'b0) && !tag_hit_any_m_w)
        begin
            if (evict_way_w)
                next_state_r = STATE_EVICT;
            else
                next_state_r = STATE_REFILL;
        end
        else if (inport_rd_m_q && lookup_armed_q && !tag_hit_any_m_w)
        begin
            // Evict dirty line first
            if (evict_way_w)
                next_state_r = STATE_EVICT;
            // Allocate line and fill
            else
                next_state_r = STATE_REFILL;
        end
        // Flush whole cache (flush_i pulse OR a latched-pending flush request)
        else if (flush_i || flush_pend_q)
            next_state_r = STATE_FLUSH_ADDR;
`else
        // Previous access missed in the cache
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && !tag_hit_any_m_w)
        begin
            // Evict dirty line first
            if (evict_way_w)
                next_state_r = STATE_EVICT;
            // Allocate line and fill
            else
                next_state_r = STATE_REFILL;
        end
        // Flush whole cache (flush_i pulse OR a latched-pending flush request)
        else if (flush_i || flush_pend_q)
            next_state_r = STATE_FLUSH_ADDR;
`endif
    end
    //-----------------------------------------
    // STATE_REFILL
    //-----------------------------------------
    STATE_REFILL :
    begin
        // End of refill
        if (pmem_ack_w)
        begin
            // Refill reason was write
            if (inport_wr_m_q != 8'b0)
                next_state_r = STATE_WRITE;
            // Refill reason was read
            else
                next_state_r = STATE_READ;
        end
    end
    //-----------------------------------------
    // STATE_WRITE/READ
    //-----------------------------------------
    STATE_WRITE, STATE_READ :
    begin
        next_state_r = STATE_LOOKUP;
    end
    //-----------------------------------------
    // STATE_EVICT
    //-----------------------------------------
    STATE_EVICT :
    begin
        // End of evict, wait for write completion
        if (pmem_accept_w)
            next_state_r = STATE_EVICT_WAIT;
    end
    //-----------------------------------------
    // STATE_EVICT_WAIT
    //-----------------------------------------
    STATE_EVICT_WAIT :
    begin
        // Evict due to flush
        if (pmem_ack_w && flushing_q)
            next_state_r = STATE_FLUSH_ADDR;
        // Write ack, start re-fill now
        else if (pmem_ack_w)
            next_state_r = STATE_REFILL;
    end
    default:
        ;
   endcase
end

// Update state
always @ (posedge clk_i )
if (rst_i)
    state_q   <= STATE_RESET;
else
    state_q   <= next_state_r;

// 2026-06-12 (4-dim audit fix A): flush_i is a 1-cycle pulse (resume flush =
// !dbg_mode_i & dbg_mode_q) but was consumed ONLY in STATE_LOOKUP, so a pulse
// arriving while this icache is in REFILL/RESET/etc. was silently DROPPED ->
// stale lines and the silicon-only post-resume / fence.i wedge. Latch and hold
// the pulse until the flush actually starts in LOOKUP.
// (flush_pend_q declared above near flushing_q for use-before-decl strictness)
always @ (posedge clk_i)
if (rst_i)
    flush_pend_q <= 1'b0;
else if (state_q == STATE_LOOKUP && next_state_r == STATE_FLUSH_ADDR)
    flush_pend_q <= 1'b0;        // flush STARTS this cycle -> consumed (clear has priority,
                                 // so a flush_i taken this cycle does NOT spuriously re-arm)
else if (flush_i)
    flush_pend_q <= 1'b1;        // pulse arrived but flush did NOT start this cycle -> latch it

`ifdef IDX_FIX
// IDX_FIX arming flop. The registered read index (IdxSet) is loaded the cycle a
// request is captured into the M-stage; the BRAM (synchronous read) then latches
// it and presents valid data the FOLLOWING cycle. lookup_armed_q marks that the
// registered-index BRAM read for the resident M-stage request has completed, so
// the hit/ack may fire. It is set one cycle after the M-stage loads a read
// request and cleared when that request is acked (or the M-stage is cleared).
always @ (posedge clk_i)
if (rst_i)
    lookup_armed_q <= 1'b0;
else if (inport_ack_o)
    lookup_armed_q <= 1'b0;                 // request served -> disarm
`ifdef ICACHE_B2B_STALL
// COMPOSE IDX_FIX + ICACHE_B2B_STALL (2026-06-16 discrimination finding): when
// both fixes are active, do NOT arm on the cycle a b2b bubble is being inserted
// for an INCOMING request that maps to a NEW (transitioning) data-RAM row. The
// IDX_FIX `!inport_accept_o` arm condition is also true during the b2b bubble
// (accept is forced low), so without this guard the arm would fire on the
// transition cycle and the ack would consume the still-settling new-row read —
// exactly the silmodel atrans+ack coincidence that left IDX_FIX+B2B CORRUPT.
// Holding the arm one extra cycle (the bubble) lets the new row settle before
// the registered-index read is declared valid -> ack lands on the settled cycle.
// No deadlock: b2b_read_haz_w self-clears after one bubble (b2b_stalled_q), so
// the arm proceeds the next cycle. Inert when only ICACHE_B2B_STALL is built
// (no IDX_FIX -> this lookup_armed_q flop is not compiled).
`ifdef IDX_FIX
else if (inport_rd_m_q && !inport_accept_o && !b2b_read_haz_w)
    lookup_armed_q <= 1'b1;
`else
else if (inport_rd_m_q && !inport_accept_o)
    lookup_armed_q <= 1'b1;
`endif
`else
else if (inport_rd_m_q && !inport_accept_o) // M-stage holds a read & not taking a new one
    lookup_armed_q <= 1'b1;                 // registered-index read has settled this cycle
`endif
else if (!inport_rd_m_q)
    lookup_armed_q <= 1'b0;
`endif

// reg inport_ack_r; moved up (VCS single-pass fwd-decl)

always @ *
begin
    inport_ack_r = 1'b0;

    if (state_q == STATE_LOOKUP)
    begin
`ifdef IDX_FIX
        // Read hit may only ack once the glitch-free registered-index BRAM read
        // has settled (lookup_armed_q). Writes are unaffected (icache is RO).
        if (inport_rd_m_q && tag_hit_any_m_w && lookup_armed_q)
            inport_ack_r = 1'b1;
        else if ((inport_wr_m_q != 8'b0) && tag_hit_any_m_w)
            inport_ack_r = 1'b1;
`else
        // Normal hit - read or write
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && tag_hit_any_m_w)
            inport_ack_r = 1'b1;
`endif
    end
end

`ifdef ICLDRET_ACKLATCH
assign inport_ack_o = ic_ack_dly_q;
`else
assign inport_ack_o = inport_ack_r;
`endif

//-----------------------------------------------------------------
// Bus Request
//-----------------------------------------------------------------
reg pmem_rd_q;
reg pmem_wr0_q;

always @ (posedge clk_i )
if (rst_i)
    pmem_rd_q   <= 1'b0;
else if (pmem_rd_w)
    pmem_rd_q   <= ~pmem_accept_w;

always @ (posedge clk_i )
if (rst_i)
    pmem_wr0_q   <= 1'b0;
else if (state_q != STATE_EVICT && next_state_r == STATE_EVICT)
    pmem_wr0_q   <= 1'b1;
else if (pmem_accept_w)
    pmem_wr0_q   <= 1'b0;

//-----------------------------------------------------------------
// Skid buffer for write data
//-----------------------------------------------------------------
reg         pmem_wr_q;
reg [255:0] pmem_write_data_q;

always @ (posedge clk_i )
if (rst_i)
    pmem_wr_q <= 1'b0;
else if (pmem_wr_w && !pmem_accept_w)
    pmem_wr_q <= pmem_wr_w;
else if (pmem_accept_w)
    pmem_wr_q <= 1'b0;

always @ (posedge clk_i )
if (rst_i)
    pmem_write_data_q <= 256'b0;
else if (!pmem_accept_w)
    pmem_write_data_q <= pmem_write_data_w;

//-----------------------------------------------------------------
// AXI Error Handling
//-----------------------------------------------------------------
reg error_q;
always @ (posedge clk_i )
if (rst_i)
    error_q   <= 1'b0;
else if (pmem_ack_w && pmem_error_w)
    error_q   <= 1'b1;
else if (inport_ack_o)
    error_q   <= 1'b0;

assign inport_error_o = error_q;

//-----------------------------------------------------------------
// Outport
//-----------------------------------------------------------------
wire refill_request_w   = (state_q != STATE_REFILL && next_state_r == STATE_REFILL);
wire evict_request_w    = (state_q == STATE_EVICT) && evict_way_w;

// AXI Read channel
assign pmem_rd_w         = (refill_request_w || pmem_rd_q);
assign pmem_wr_w         = (evict_request_w || pmem_wr_q) ? 1'b1 : 1'b0;
//check this
assign pmem_addr_w       = pmem_rd_w ? {inport_addr_m_q[31:L2_CACHE_LINE_SIZE_W], {(L2_CACHE_LINE_SIZE_W){1'b0}}} :
                           {evict_addr_w, {(L2_CACHE_LINE_SIZE_W){1'b0}}};

assign pmem_len_w        = (refill_request_w || pmem_rd_q || (state_q == STATE_EVICT && pmem_wr0_q)) ? 8'd7 : 8'd0;
assign pmem_write_data_w = pmem_wr_q ? pmem_write_data_q : evict_data_w;

assign outport_wr_o         = pmem_wr_w;
assign outport_rd_o         = pmem_rd_w;
assign outport_addr_o       = pmem_addr_w;
assign outport_write_data_o = pmem_write_data_w;

assign pmem_accept_w        = outport_accept_i;
assign pmem_ack_w           = outport_ack_i;
assign pmem_error_w         = outport_error_i;
assign pmem_read_data_w     = outport_read_data_i;

//-------------------------------------------------------------------
// Debug
//-------------------------------------------------------------------
`ifdef verilator
/* verilator lint_off WIDTH */
reg [79:0] dbg_state;
always @ *
begin
    dbg_state = "-";

    case (state_q)
    STATE_RESET:
        dbg_state = "RESET";
    STATE_FLUSH_ADDR:
        dbg_state = "FLUSH_ADDR";
    STATE_FLUSH:
        dbg_state = "FLUSH";
    STATE_LOOKUP:
        dbg_state = "LOOKUP";
    STATE_READ:
        dbg_state = "READ";
    STATE_WRITE:
        dbg_state = "WRITE";
    STATE_REFILL:
        dbg_state = "REFILL";
    STATE_EVICT:
        dbg_state = "EVICT";
    STATE_EVICT_WAIT:
        dbg_state = "EVICT_WAIT";
    default:
        ;
    endcase
end
/* verilator lint_on WIDTH */


reg [31:0] stats_read_q;
reg [31:0] stats_write_q;
reg [31:0] stats_hit_q;
reg [31:0] stats_miss_q;
reg [31:0] stats_evict_q;
reg [31:0] stats_stalls_q;

always @ (posedge clk_i )
if (rst_i)
    stats_read_q   <= 32'b0;
else if (inport_rd_i && inport_accept_o)
    stats_read_q   <= stats_read_q + 32'd1;

always @ (posedge clk_i )
if (rst_i)
    stats_write_q   <= 32'b0;
else if ((|inport_wr_i) && inport_accept_o)
    stats_write_q   <= stats_write_q + 32'd1;

// Note: A miss will also count as a hit when the refill occurs
always @ (posedge clk_i )
if (rst_i)
    stats_hit_q   <= 32'b0;
else if (state_q == STATE_LOOKUP && (inport_rd_m_q || (inport_wr_m_q != 8'b0)) && tag_hit_any_m_w)
    stats_hit_q   <= stats_hit_q + 32'd1;

always @ (posedge clk_i )
if (rst_i)
    stats_miss_q   <= 32'b0;
else if ((outport_rd_o || (|outport_wr_o)) && outport_accept_i)
    stats_miss_q   <= stats_miss_q + 32'd1;

always @ (posedge clk_i )
if (rst_i)
    stats_evict_q   <= 32'b0;
else if (state_q == STATE_EVICT && next_state_r == STATE_EVICT_WAIT)
    stats_evict_q   <= stats_evict_q + 32'd1;

always @ (posedge clk_i )
if (rst_i)
    stats_stalls_q   <= 32'b0;
else if (state_q != STATE_LOOKUP)
    stats_stalls_q   <= stats_stalls_q + 32'd1;

`endif

`ifdef ICACHE_CAP
    // ---- Internal I-cache lookup observability drives (2026-06-16) ----
    // dbg_ic_idx      : registered request address driving the lookup (full 32b).
    // dbg_ic_dramaddr : data-RAM read index actually presented to the data BRAM.
    //                   data_addr_m_r is CACHE_DATA_ADDR_W (=10) bits; zero-extend.
    // dbg_ic_tag      : tag value being compared this lookup. req_addr_tag_cmp_m_w
    //                   is L2_CACHE_TAG_CMP_ADDR_W (=20) bits ([31:12] of paddr);
    //                   zero-extend to 32b.
    // dbg_ic_hitway   : bit0=tag_hit_any, bits[2:1]=replace_way_q, bits[6:3]=per-way
    //                   one-hot {tag3,tag2,tag1,tag0}_hit_m_w. (Per-way hits ARE
    //                   available, so they are packed in addition to replace_way_q.)
    assign dbg_ic_idx_o      = inport_addr_m_q;
    assign dbg_ic_dramaddr_o = {{(32-CACHE_DATA_ADDR_W){1'b0}}, data_addr_m_r};
    assign dbg_ic_tag_o      = {{(32-L2_CACHE_TAG_CMP_ADDR_W){1'b0}}, req_addr_tag_cmp_m_w};
    assign dbg_ic_hitway_o   = {25'b0,
                                tag3_hit_m_w, tag2_hit_m_w, tag1_hit_m_w, tag0_hit_m_w,
                                replace_way_q,
                                tag_hit_any_m_w};
`endif

endmodule

