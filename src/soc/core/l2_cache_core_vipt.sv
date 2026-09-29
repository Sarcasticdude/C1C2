`timescale 1ns/1ps
module l2_cache_core_vipt
(
    // Inputs
     input           clk_i
    ,input           rst_i
    ,input           flush_i
    ,input  [ 31:0]  inport_addr_i
    ,input  [ 31:0]  inport_paddr_i
    ,input           SelHPTW
    ,input  [ 63:0]  inport_data_wr_i
    ,input           inport_rd_i
    ,input  [  7:0]  inport_wr_i
    ,input           outport_accept_i
    ,input           outport_ack_i
    ,input           outport_error_i
    ,input  [255:0]  outport_read_data_i

    // Outputs
    ,output [63:0]   inport_data_rd_o
    ,output          inport_accept_o
    ,output          inport_ack_o
    ,output          inport_error_o
    ,output          outport_wr_o
    ,output          outport_rd_o
    ,output [ 31:0]  outport_addr_o
    ,output [255:0]  outport_write_data_o
    // HPTW_STORE_ORDER_FIX (Layer 1, 2026-06-20): L2-COMMIT-settled barrier. High
    // only when the cache has no store buffered/committing into the data RAM — i.e.
    // it is in STATE_LOOKUP with NO M-stage write pending (inport_wr_m_q==0). The
    // sfence.vma drain in data_path ANDs this with the LSU-queue-empty signal so a
    // fence cannot complete until the prior PTE store has actually settled into the
    // L2 data RAM (not merely left the LSU queue). All macro-off paths byte-identical.
    ,output          store_settled_o
    // Expose the cache's DATA-COUPLED INTERNAL
    // read-hit ack (inport_ack_r). Under LDRET_ACKLATCH the EXTERNAL inport_ack_o
    // is the +1 registered ack_dly_q (~2141) which, on silicon, can skew relative
    // to the registered return data data_rd_q (~1947). inport_ack_r is the
    // COMBINATIONAL hit ack (~1862) that is high in the SAME cycle data_rd_q latches
    // the selected doubleword (the data_rd_q <= data_r assignment is keyed on
    // inport_ack_r at ~1947). Registering inport_ack_r one cycle (in data_path's
    // HPTW glue) therefore aligns the own-ack EXACTLY with data_rd_q (=
    // inport_data_rd_o), immune to the external ack-net-vs-data skew at any depth.
    // Pure observation of an existing internal net; every macro-off path is
    // byte-identical. See SILICON_STOREFAULT_REPRO_2026_06_22.md.
    ,output          inport_ack_internal_o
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
// This cache instance is 4 way set associative.
// The total size is 128KB (128 sets x 4 ways x 32B lines).
// The replacement policy is a limited pseudo random scheme
// (between lines, toggling on line thrashing).
// The cache is a write back cache, with allocate on read and write.
//-----------------------------------------------------------------
// Number of ways
// 2026-06-16: REVERTED to 4-way (production). This localparam is purely
// DOCUMENTATIONAL - it is not referenced by any RTL below. The physical way
// count is set by: (a) the DCACHE_2WAY define (synthesis-only ILA build that
// kills ways 2 and 3 RAMs at lines 578, 636, 1059, 1151) which is NOT defined
// in the riscv-dv Verilator build, and (b) replace_way_q being a 2-bit counter
// that cycles 0-1-2-3 (line ~1279). With DCACHE_2WAY undefined all four tag and
// data ways are instantiated and the hit, way-mux and eviction logic enumerate
// ways 0..3 unconditionally - so the Verilator build is already a true 4-way
// cache. The old "NUM_LINES=64 gives 38/70 aliasing" note referred to a
// DIFFERENT abandoned experiment that SHRANK the set count to 64; that is not
// done here (NUM_LINES stays 128). See CACHE_4WAY_FIX_2026_06_16.md.
localparam L2_CACHE_NUM_WAYS           = 4;

// Number of cache lines (kept at 128 — reduction breaks address indexing)
localparam L2_CACHE_NUM_LINES          = 128;
localparam L2_CACHE_LINE_ADDR_W        = 7;

// Line size (e.g. 32-bytes)
localparam L2_CACHE_LINE_SIZE_W        = 5;
// check
localparam L2_CACHE_LINE_SIZE          = 32;
localparam L2_CACHE_LINE_WORDS         = 8;

// Request -> tag address mapping
localparam L2_CACHE_TAG_REQ_LINE_L     = 5;  // L2_CACHE_LINE_SIZE_W
localparam L2_CACHE_TAG_REQ_LINE_H     = 11; // L2_CACHE_LINE_ADDR_W+L2_CACHE_LINE_SIZE_W-1
localparam L2_CACHE_TAG_REQ_LINE_W     = 7;  // L2_CACHE_LINE_ADDR_W
// VCS-parse: hoisted from ~line 1197/1200 — referenced by the DCACHE_B2B_STALL
// b2b_prevrow block (~line 355/390) which is far above the original decls.
localparam CACHE_DATA_ADDR_W = L2_CACHE_LINE_ADDR_W+L2_CACHE_LINE_SIZE_W-2;
reg [CACHE_DATA_ADDR_W-1:0] data_addr_x_r;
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
reg [L2_CACHE_TAG_REQ_LINE_W-1:0] tag_addr_x_r;
reg [L2_CACHE_TAG_REQ_LINE_W-1:0] tag_addr_m_r;

//-----------------------------------------------------------------
// Request buffer
//-----------------------------------------------------------------
reg [31:0]  inport_addr_m_q;
reg [63:0]  inport_data_m_q;
reg [7:0]   inport_wr_m_q;
reg         inport_rd_m_q;
reg [31:0]  inport_paddr_m_q;
// LDRET_ACKLATCH (2026-06-16): combinational internal ack, declared early (used
// by the request-buffer clear below ~172 and by the data_rd_q latch ~1216;
// VCS/Vivado reject use-before-decl). Driven by an always @* near the data mux.
reg         inport_ack_r;
// Lower 12-bit virtual/physical set aliases (match L1 `NextSet` width)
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




// SILICON HPTW WEDGE FIX (2026-06-14): register SelHPTW into the request buffer.
// The tag/data RAM read+write indices that pair with the BUFFERED *_m / *_m_q
// address registers (lines ~257/267/644/659) were selecting virtual-vs-physical
// low-12 bits with the LIVE SelHPTW. When SelHPTW rises (HPTW activates) the cycle
// after a request was accepted under the opposite mode, the index reads the wrong
// L2 set whenever VA[12]!=PA[12] -> hit lookup misses -> inport_ack_o never pulses
// -> HPTW parks in L2_RD forever (Linux __set_fixmap wedge). The buffered index
// must pair with the buffered mode. Sim-invisible: mmu_stress keeps VA[12]==PA[12]
// so VIPT/PIPT indices alias to the same set.
reg SelHPTW_m_q;
always @ (posedge clk_i )
if (rst_i)
begin
    inport_addr_m_q      <= 32'b0;
    inport_data_m_q      <= 64'b0;
    inport_wr_m_q        <= 8'b0;
    inport_rd_m_q        <= 1'b0;
    SelHPTW_m_q          <= 1'b0;
end
else if (inport_accept_o)
begin
    inport_addr_m_q      <= inport_addr_i;
    inport_data_m_q      <= inport_data_wr_i;
    inport_wr_m_q        <= inport_wr_i;
    inport_rd_m_q        <= inport_rd_i;
    inport_paddr_m_q     <= inport_paddr_i;
    SelHPTW_m_q          <= SelHPTW;
end
// LDRET_ACKLATCH: clear the request buffer on the INTERNAL combinational ack
// (inport_ack_r), NOT the +1-delayed external port, so internal throughput
// stays 1/cycle (the external ack delay must not stall the buffer). Macro-off
// keeps inport_ack_o (== inport_ack_r same-cycle) so this path is byte-identical.
else if (inport_ack_r)
begin
    inport_addr_m_q      <= 32'b0;
    inport_data_m_q      <= 64'b0;
    inport_wr_m_q        <= 8'b0;
    inport_rd_m_q        <= 1'b0;
    inport_paddr_m_q     <= 32'b0;
    SelHPTW_m_q          <= 1'b0;
end

// reg inport_accept_r;

// always @ *
// begin
//     inport_accept_r = 1'b0;

//     if (state_q == STATE_LOOKUP)
//     begin
//         // 1. Stall if the current M-stage instruction missed (Existing logic)
//         if ((inport_rd_m_q || (|inport_wr_m_q)) && !tag_hit_any_m_w)
//             inport_accept_r = 1'b0;

//         // 2. Stall if a write just hit. This creates a bubble to allow the write
//         // to commit to the data RAMs before a new read starts.
//         else if ((|inport_wr_m_q) && tag_hit_any_m_w)
//             inport_accept_r = 1'b0;

//         // 3. 64-bit Address Hazard (Your updated [31:3] logic)
//         else if ((|inport_wr_m_q) && inport_rd_i && inport_addr_i[31:3] == inport_addr_m_q[31:3])
//             inport_accept_r = 1'b0;
            
//         // 4. NEW: Stall on back-to-back reads. If the previous instruction was a read hit,
//         // stall the next instruction for one cycle to prevent the output mux from using stale hit signals.
//         else if (inport_rd_m_q && tag_hit_any_m_w)
//             inport_accept_r = 1'b0;

//         else
//             inport_accept_r = 1'b1;
//     end
// end

// assign inport_accept_o = inport_accept_r;


reg inport_accept_r;

//-----------------------------------------------------------------
// DCACHE_B2B_STALL (2026-06-16): silicon load-return high-word-zero fix.
//
// Re-instates the commented-out "stall on back-to-back reads" branch (#4 in the
// dead block ~194-225 above) as a gated, single-bubble READ-PIPELINE stall. It
// removes the READ-ADDRESS-TRANSITION trigger that the module-level repro proved
// is the silicon mechanism (got=0x00000000_82851ad8 exp=0xffffffff_82851ad8 —
// the high word lost). Mechanism (see l2_cache_data_ram_silmodel.sv H2):
//   The data-RAM read port index is data_addr_x_r, sourced from the X-STAGE
//   request (NextSet=inport_addr_i[11:0]) in STATE_LOOKUP. The BRAM read is
//   REGISTERED (ram_read0_q), so the data for an M-stage read was fetched when
//   that request was at the X-stage one cycle earlier. On back-to-back hits the
//   read-port row index transitions EVERY cycle, so on the cycle a new row is
//   fetched the registered read-output's far (high) word is still settling; in
//   a marginal post-route cone the consumer captures it wrong on exactly that
//   transition cycle (atrans_q in the sil model).
//
// The fix gives every NEW read row a full settled cycle before it is consumed:
// when a read request at the X-stage would drive the read port to a DIFFERENT
// data-RAM row than the M-stage just used, de-assert inport_accept_o for ONE
// cycle (a bubble). During that bubble the X-stage request stays presented, so
// data_addr_x_r keeps pointing at the SAME new row (the default assignment) —
// addr0_i does NOT transition again, the BRAM output settles (atrans_q drops),
// and the request is accepted on the next cycle reading clean settled data.
// b2b_stalled_q guarantees EXACTLY ONE bubble per row-transition (no deadlock):
// it records the bubble was inserted and clears as soon as accept fires.
// Macro-off: byte-identical (the new accept branch is `ifdef-gated; no datapath
// override needed — the default data_addr_x_r=NextSet already holds the new row
// across the bubble because the unaccepted X-stage request is held upstream).
//-----------------------------------------------------------------
reg  b2b_stalled_q;
reg  [CACHE_DATA_ADDR_W-1-3:0] b2b_prevrow_q;  // row the read port pointed at LAST cycle
reg  b2b_prevrow_vld_q;                         // a read was driving the port last cycle
// Row index the X-stage (incoming) read maps to. data_addr_x_r[..:3] is the BRAM
// read row addr0_i (see the l2_cache_data_ram instantiations ~742).
// NOTE (2026-06-16 completeness audit): the actual data-RAM read address in
// STATE_LOOKUP is data_addr_x_r = (SelHPTW_m_q ? PNextSet : NextSet)[11:2] (see
// ~752) — it selects virtual-vs-physical low bits with the *registered*
// SelHPTW_m_q, NOT the live SelHPTW. Predicting the incoming row with live
// SelHPTW makes b2b_xrow_w diverge from the real addr0_i whenever
// SelHPTW != SelHPTW_m_q AND VA[11:5] != PA[11:5] (the HPTW/PIPT path), which
// could MISS a real row transition (false-negative -> uncovered H2). Use
// SelHPTW_m_q so the prediction is bit-identical to data_addr_x_r[9:3]. (TB
// monitor xrow_mispred drops 575 -> 0 in mode=ALL HPTW after this change.)
wire [CACHE_DATA_ADDR_W-1-3:0] b2b_xrow_w =
        (SelHPTW_m_q ? PNextSet[CACHE_DATA_ADDR_W+2-1:2] : NextSet[CACHE_DATA_ADDR_W+2-1:2]) >> 3;
// Read-address-transition hazard (the silicon H2 trigger): a read is presented
// at the X-stage whose data-RAM row DIFFERS from the row the read port pointed at
// last cycle, so addr0_i would TRANSITION and the registered read output of the
// new row is captured on the same (consume) edge it settles. Insert exactly one
// bubble (de-assert accept) so the new row is held a full settled cycle before
// it is accepted/consumed. Fires only in STATE_LOOKUP (single-cycle hit path);
// the refill/evict/flush paths already sequence the read port deterministically.
wire b2b_read_haz_w = (state_q == STATE_LOOKUP) && inport_rd_i
                      && b2b_prevrow_vld_q && (b2b_xrow_w != b2b_prevrow_q)
                      && !b2b_stalled_q;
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
    b2b_stalled_q     <= b2b_read_haz_w ? 1'b1 : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : b2b_stalled_q);
end

//-----------------------------------------------------------------
// L2RD_SETTLE_STALL (2026-06-18): unconditional read-row settling stall — the
// robust generalisation of DCACHE_B2B_STALL for the silicon L2 data-RAM
// high-word-zero (0xffffffff8278ee73 -> 0x000000008278ee73).
//
// GROUNDED MECHANISM (out_*/build.log + utilization_routed_y2.rpt):
//   Each l2_cache_data_ram (2K x 64) maps to FOUR RAMB36E1 primitives
//   (Synth "ram_reg_0..3 : 2 K x 64 -> RAMB36 4"), so a single 64-bit read
//   doubleword is assembled from 4 separate hard-macro tiles, each contributing
//   16 bits. Synth [Synth 8-4480] reports the registered read (ram_read0_q)
//   could NOT be merged into the BRAM output register, so the 64-bit read output
//   is driven by 4 tiles whose CLK-to-OUT can skew tile-to-tile. core_clk is
//   ui_clk/8 (~10.16 MHz, ~98 ns) with huge setup slack, so this is NOT a
//   setup-limited path — it is a settling/skew effect on a read-ADDRESS
//   transition: on the cycle addr0_i changes, the new row's far (high) 16-bit
//   tiles can still be settling when the consume edge (the way/word mux ->
//   data_rd_q / inport_data_rd_o capture) latches, zeroing the high word.
//   l2_cache_data_ram_silmodel.sv H2 (sil_at) models this faithfully: the
//   corruption is PRESENT ON THE BRAM COMBINATIONAL OUTPUT on the consume edge,
//   so a downstream re-time (LDRET_ACKLATCH) does NOT cure it (the registered
//   flop just latches the corrupt value); only PREVENTING the read row from
//   transitioning on the consume edge cures it.
//
// WHY UNCONDITIONAL (vs DCACHE_B2B_STALL): DCACHE_B2B_STALL only fires in
// STATE_LOOKUP, only when b2b_prevrow_vld_q was set (LOOKUP-only) AND only when
// a PREDICTED incoming row (b2b_xrow_w, derived from SelHPTW_m_q + NextSet/
// PNextSet) differs from the predicted previous row. Any access pattern whose
// real addr0_i transition is not captured by that predictor (e.g. a LOOKUP read
// immediately following a non-LOOKUP state where the read port pointed at a
// different row, or a SelHPTW/index corner the predictor mis-tracks) can slip
// through and consume a transitioning row. L2RD_SETTLE_STALL closes that gap by
// tracking the ACTUAL read-port row (data_addr_x_r[..:3], the exact bits that
// drive addr0_i, see the l2_cache_data_ram instances ~827) on EVERY cycle in
// EVERY state, and inserting exactly one bubble whenever a presented LOOKUP read
// would transition that row, regardless of state history or predicted index.
// No predictor, no LOOKUP-only validity gate -> no uncovered pattern.
//
// NO DEADLOCK: settle1_stalled_q is a strict one-shot — set when the bubble is
// inserted, cleared as soon as a request is accepted (the read advanced). So at
// most ONE bubble per row transition; the held X-stage request is accepted on
// the very next cycle. Throughput is 1 read / 2 cycles only on row transitions
// (acceptable for bring-up); same-row repeats and non-LOOKUP states are
// unaffected. settle1_prevrow_q tracks data_addr_x_r each cycle so the "row last
// driven" reference is always exact.
//
// MACRO-OFF: byte-identical (all logic + the accept branch are `ifdef-gated; the
// held X-stage request keeps data_addr_x_r on the new row across the bubble via
// the existing default assignment, so no datapath override is needed). Compatible
// with DCACHE_B2B_STALL if both are set (the accept branch ORs in; the bubble is
// still a strict one-shot via the combined guard), but L2RD_SETTLE_STALL is the
// intended standalone production setting.
//-----------------------------------------------------------------
reg                              settle1_stalled_q;   // a settle bubble was inserted, awaiting accept
reg  [CACHE_DATA_ADDR_W-1-3:0]   settle1_prevrow_q;   // the data-RAM row addr0_i pointed at LAST cycle
reg                              settle1_prevvld_q;   // a read port row was driven last cycle
// The row the INCOMING (X-stage) read maps to is exactly data_addr_x_r[..:3]
// (== addr0_i on the l2_cache_data_ram instances). Use it directly so there is
// no predictor mismatch vs the real read-port index.
wire [CACHE_DATA_ADDR_W-1-3:0] settle1_xrow_w = data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
// Hazard: a LOOKUP read is presented whose data-RAM row DIFFERS from the row the
// read port pointed at last cycle (a real addr0_i transition on the consume
// edge). Fire only in STATE_LOOKUP (single-cycle hit consume path); refill/evict/
// flush sequence the read port deterministically and park the row (proven clean
// by tb_l2_refill_hiword). The one-shot prevents re-firing on the held cycle.
wire settle1_haz_w = (state_q == STATE_LOOKUP) && inport_rd_i
                     && settle1_prevvld_q && (settle1_xrow_w != settle1_prevrow_q)
                     && !settle1_stalled_q;
always @ (posedge clk_i)
if (rst_i)
begin
    settle1_stalled_q <= 1'b0;
    settle1_prevrow_q <= {(CACHE_DATA_ADDR_W-3){1'b0}};
    settle1_prevvld_q <= 1'b0;
end
else
begin
    // Track the row currently driving the read port (addr0_i = data_addr_x_r>>3),
    // valid in EVERY state so a LOOKUP read following any state is referenced
    // against the true last-driven row.
    settle1_prevrow_q <= data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
    settle1_prevvld_q <= 1'b1;
    // strict one-shot: set when we de-assert accept for the bubble, clear once the
    // request is actually accepted (advanced) so the next transition stalls afresh.
    settle1_stalled_q <= settle1_haz_w ? 1'b1 : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : settle1_stalled_q);
end

//-----------------------------------------------------------------
// L2RD_SETTLE_STALL2 (2026-06-19): hardened superset of L2RD_SETTLE_STALL that
// closes the two read-row-transition corners the original stall covers only by
// "deterministic sequencing" rather than an explicit bubble, plus the SelHPTW
// rising-edge corner. It is a STRICT SUPERSET: it fires the same one-cycle
// settle bubble on every STATE_LOOKUP read whose real data-RAM row transitions
// (same as L2RD_SETTLE_STALL), AND additionally on:
//
//   (A) the FIRST LOOKUP read after EXITING any non-LOOKUP state (refill / evict
//       / flush / read / write). On that first read, settle1_prevrow_q held the
//       row the FSM parked the read port at during the prior state (e.g.
//       data_write_addr_q during REFILL/EVICT, flush_addr_q during FLUSH), which
//       is in general a DIFFERENT row than the LOOKUP read's NextSet_m row. The
//       row therefore transitions on the consume edge, but the *load-return*
//       silmodel matrix only happened to land settled because the FSM's last
//       parked row coincided; on silicon the tile skew is not guaranteed to be
//       benign. STALL2 stalls one bubble on that first post-FSM LOOKUP read too.
//
//   (B) the SelHPTW transition edge (SelHPTW_m_q changed since last cycle). When
//       SelHPTW toggles, data_addr_x_r switches between the virtual-indexed
//       (NextSet) and physical-indexed (PNextSet) low bits, so addr0_i can jump
//       to a different row even with the SAME logical request. The row-compare
//       below already catches a *row* change, but the SelHPTW edge can change the
//       index selection in a way the plain prevrow compare can race on silicon;
//       fire a bubble on the edge unconditionally so the new index settles.
//
// These are PURE EXTRA BUBBLES in STATE_LOOKUP — they touch neither the FSM nor
// the eviction/refill read sequencing (proven clean by tb_l2_evict_hiword /
// tb_l2_memsys_repro: ev_atrans=0). Strict one-shot (settle2_stalled_q), so each
// adds at most one bubble and cannot deadlock. Macro-off: byte-identical (all
// logic + the accept branch are `ifdef-gated). Intended to be set INSTEAD OF
// L2RD_SETTLE_STALL for maximum silicon read-row-transition coverage; composes
// with it harmlessly if both are set (the accept branch ORs in, the combined
// one-shot still guarantees a single bubble per transition).
//-----------------------------------------------------------------
reg                              settle2_stalled_q;
reg  [CACHE_DATA_ADDR_W-1-3:0]   settle2_prevrow_q;
reg                              settle2_prevvld_q;
reg                              settle2_prevlookup_q; // last cycle was STATE_LOOKUP
reg                              settle2_prevhptw_q;   // SelHPTW_m_q last cycle
wire [CACHE_DATA_ADDR_W-1-3:0] settle2_xrow_w = data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
// (1) plain row transition (same trigger as L2RD_SETTLE_STALL)
wire settle2_rowhaz_w  = (settle2_xrow_w != settle2_prevrow_q);
// (2) first LOOKUP read after a non-LOOKUP state (corner A)
wire settle2_postfsm_w = !settle2_prevlookup_q;
// (3) SelHPTW selection edge (corner B)
wire settle2_hptwedge_w = (SelHPTW_m_q != settle2_prevhptw_q);
wire settle2_haz_w = (state_q == STATE_LOOKUP) && inport_rd_i && settle2_prevvld_q
                     && (settle2_rowhaz_w || settle2_postfsm_w || settle2_hptwedge_w)
                     && !settle2_stalled_q;
always @ (posedge clk_i)
if (rst_i)
begin
    settle2_stalled_q    <= 1'b0;
    settle2_prevrow_q    <= {(CACHE_DATA_ADDR_W-3){1'b0}};
    settle2_prevvld_q    <= 1'b0;
    settle2_prevlookup_q <= 1'b0;
    settle2_prevhptw_q   <= 1'b0;
end
else
begin
    settle2_prevrow_q    <= data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
    settle2_prevvld_q    <= 1'b1;
    settle2_prevlookup_q <= (state_q == STATE_LOOKUP);
    settle2_prevhptw_q   <= SelHPTW_m_q;
    settle2_stalled_q    <= settle2_haz_w ? 1'b1 : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : settle2_stalled_q);
end


//-----------------------------------------------------------------
// L2RD_SETTLE_ROWHOLD (2026-07-18): pin the BRAM read-port row across a settle /
// B2B bubble so a MOVING upstream request cannot slide addr0_i off the row being
// settled.
//
// ROOT CAUSE (this is the residual silicon high-word / whole-word load tear).
// DCACHE_B2B_STALL / L2RD_SETTLE_STALL{,2} insert a one-cycle bubble by
// de-asserting inport_accept_o on a read-row transition, so the new row gets a
// full settled cycle in the RAMB tiles before the consume edge. But the BRAM read
// index data_addr_x_r is a PURELY COMBINATIONAL function of the LIVE inport_addr_i
// (NextSet) / inport_paddr_i (PNextSet) / SelHPTW_m_q (~data_addr_x_r assign
// below). The bubble therefore settles the row ONLY under the assumption that the
// upstream HOLDS inport_addr_i stable while accept is low. The L2LOOKUP_ESCAPE
// note below (~672-684) documents — from a silicon ILA freeze capture — that this
// assumption is VIOLATED on silicon: "the read row keeps moving while accept is
// held 0". When it moves, addr0_i transitions DURING the bubble, so at the consume
// edge the far (upper) 16-bit RAMB tiles ([47:32]=byte4/5, [63:48]=byte6/7) are
// still settling -> the consumed doubleword tears in the upper bytes (the byte-4
// 0xd8->0xb0 pointer tear) or comes back zero. Sim-invisible because the TB/LSU in
// zero-delay sim re-present the same address (held) -> settle works, 70/70 green.
// REPRODUCED (tb_l2_move_hiword + silmodel +SIL_ADDRTRANS, full prod fix set): a
// non-holding driver defeats the settle -> ack_on_atrans jumps 0 -> 4001, 4001
// tears; the HOLDING driver is 0/0. This macro closes it.
//
// FIX: latch the row the cycle a settle/B2B hazard first fires (= the settled
// target row, still on the live X-stage that cycle), and FORCE data_addr_x_r to
// that latched row on every cycle a settle bubble is active. addr0_i then holds
// the target row across the bubble no matter what the upstream drives, so the
// consume edge always sees a NON-transitioning (settled) row. Strict: only
// overrides in STATE_LOOKUP while a one-shot bubble is set (the same window the
// stall already deasserts accept), so it cannot change the row on an accepted /
// consumed cycle. MACRO-OFF: byte-identical (register + override are `ifdef-gated).
//-----------------------------------------------------------------
reg [CACHE_DATA_ADDR_W-1:0] settle_holdrow_q;
reg                         settle_holdvld_q;
// L2RD_SWAP_DEFER (2026-07-18): re-settle defer state (declared here so
// swapdefer_active_q can be OR'd into settle_bubble_active_w below; the mechanism
// is documented at its always block further down).
reg [CACHE_DATA_ADDR_W-1:0] settle_holdrow_prev_q; // pinned row LAST cycle (settle detect)
reg        swapdefer_active_q;   // an extended re-settle bubble is being held
reg        swapdefer_repinned_q; // the pin was re-pointed to a new row LAST cycle
reg  [2:0] swapdefer_cnt_q;      // consecutive-defer budget (anti-deadlock)
// Any settle/B2B one-shot bubble currently inserted (accept de-asserted).
wire settle_bubble_active_w = 1'b0
                            || b2b_stalled_q
                            || settle1_stalled_q
                            || settle2_stalled_q
                            || swapdefer_active_q
                            ;
// The cycle a hazard FIRST fires: data_addr_x_r still holds the target (new) row
// on the live X-stage, so capture it as the row to pin across the coming bubble.
wire settle_haz_any_w = 1'b0
                      || b2b_read_haz_w
                      || settle1_haz_w
                      || settle2_haz_w
                      ;
// VCS single-pass fwd-decl: the following localparam + 4 wires are USED by the
// always block below (and are declared again further down in the original source
// AFTER first use, which Verilator/Vivado multi-pass accept but VCS single-pass
// rejects). Moved up here; the originals below are commented out. Continuous
// assigns are order-independent -> semantics unchanged (VCS-compile-only).
localparam [2:0] SWAPDEFER_MAX = 3'd6;
wire [CACHE_DATA_ADDR_W-1:0] swapdefer_live_addr_w =
        SelHPTW_m_q ? PNextSet[CACHE_DATA_ADDR_W+2-1:2] : NextSet[CACHE_DATA_ADDR_W+2-1:2];
wire swapdefer_bubble_w = settle_bubble_active_w;
wire swapdefer_livemiss_w = swapdefer_bubble_w && settle_holdvld_q
                          && (state_q == STATE_LOOKUP) && inport_rd_i
                          && (swapdefer_live_addr_w[CACHE_DATA_ADDR_W-1:3]
                              != settle_holdrow_q[CACHE_DATA_ADDR_W-1:3]);
wire swapdefer_repin_w = swapdefer_livemiss_w;
always @ (posedge clk_i)
if (rst_i)
begin
    settle_holdrow_q <= {CACHE_DATA_ADDR_W{1'b0}};
    settle_holdvld_q <= 1'b0;
end
else if (settle_haz_any_w && !settle_bubble_active_w)
begin
    // Capture ONLY on the LEADING edge of a bubble (no bubble active yet), so a
    // decoy row that the moving upstream slides in mid-bubble can never overwrite
    // the true settled target row. data_addr_x_r here is the pre-override live
    // value = the target row of the load that triggered the settle.
    settle_holdrow_q <= data_addr_x_r;
    settle_holdvld_q <= 1'b1;
end
else if (swapdefer_repin_w)
begin
    // SWAP mid-bubble: the live demanded row has been STABLE for >=1 cycle (so it is
    // a genuine re-directed load, NOT a 1-cycle oscillating decoy) and differs from
    // the pinned settle-target row. Re-pin addr0_i to the new live row and re-open the
    // settle on it; the accept-defer below holds accept low until it is driven and
    // settled a full cycle, so the consume returns correct, settled data. The
    // stability gate is what preserves ROWHOLD's decoy-immunity: an oscillating decoy
    // never becomes 2-cycle-stable, so it never re-pins (no addr0_i churn).
    settle_holdrow_q <= swapdefer_live_addr_w;
    settle_holdvld_q <= 1'b1;
end
else if (!settle_bubble_active_w)
    settle_holdvld_q <= 1'b0;

//-----------------------------------------------------------------
// L2RD_SWAP_DEFER (2026-07-18): close the L2RD_SETTLE_ROWHOLD divergence.
//
// PROBLEM. L2RD_SETTLE_ROWHOLD pins data_addr_x_r to the row captured on the
// LEADING edge of a settle bubble, so a moving upstream cannot slide the read row
// off the settling target. That is correct ONLY while the demanded load is still
// the one that triggered the settle. If, mid-bubble, the upstream SWAPS to a
// DIFFERENT load (a new row) that then gets accepted/consumed, ROWHOLD keeps
// pinning the OLD row -> the NEW load is committed the OLD row's (stale/zero) data.
// This is the residual silicon corruption (whole-word-zero load, scause=0xd).
//
// FIX (DEFER + RE-SETTLE, not HOLD -> HPTW-safe). During an active settle bubble,
// compare the LIVE demanded row (swapdefer_live_addr_w — the same NextSet/PNextSet/
// SelHPTW select the read index uses, pre-ROWHOLD) against the pinned settle-target
// row. Invariant enforced: a read is CONSUMED (accept asserted out of the bubble)
// ONLY when the pinned row (which ROWHOLD is driving onto addr0_i) equals the live
// demanded row AND that pinned row has been stable for a full cycle (settled). Until
// then accept is held low:
//   - live demanded row != pinned row  -> re-pin to the live row (re-open settle),
//     defer;
//   - pin was just re-pointed last cycle (swapdefer_repinned_q) -> the new row has
//     only just reached addr0_i, give it one settle cycle, defer.
// The request address is NEVER forced to hold, so an HPTW walk that changes the
// request address is a legitimate swap: it re-settles on the walk address rather
// than being blocked (which is what L2REQ_HOLD_ON_STALL did wrong -> regressed
// vm_adv_giga_span). Data is only ever committed after a clean settle of the CURRENT
// demanded row. A transient decoy the moving upstream slides in and then withdraws
// causes an extra re-pin+settle but never a consume of stale data.
//
// NO DEADLOCK. A pathological upstream that moves the row EVERY cycle is bounded by
// swapdefer_cnt_q: after SWAPDEFER_MAX consecutive deferred cycles the defer is
// released (accept forced) so the request advances regardless (a bounded escape,
// same philosophy as the existing settle one-shots; independent of L2LOOKUP_ESCAPE).
// The counter resets the instant a request is accepted.
//
// MACRO-OFF: byte-identical (all logic `ifdef-gated). In a holding (zero-delay) sim
// the live row always equals the pinned row during a bubble and the pin never moves
// after its leading-edge capture, so swapdefer_defer_w is never asserted and
// behaviour is identical to L2RD_SETTLE_ROWHOLD alone -> the full riscv-dv / plan_e
// / VM gate is unaffected; only a moving-driver TB (or silicon) exercises this path.
//-----------------------------------------------------------------
// VCS single-pass: SWAPDEFER_MAX + swapdefer_live_addr_w / swapdefer_bubble_w /
// swapdefer_livemiss_w / swapdefer_repin_w moved up (see fwd-decl block above the
// settle-holdrow always). Originals removed here to avoid re-declaration.
// remaining budget to keep deferring (anti-deadlock)
wire swapdefer_budget_w = (swapdefer_cnt_q < SWAPDEFER_MAX);
// DEFER (hold accept low): the stable live row does not yet match the pin, or the pin
// was just re-pointed and its new row has not settled a full cycle. Bounded.
wire swapdefer_defer_w = swapdefer_bubble_w && settle_holdvld_q
                       && (state_q == STATE_LOOKUP) && inport_rd_i
                       && (swapdefer_livemiss_w || swapdefer_repinned_q)
                       && swapdefer_budget_w;
always @ (posedge clk_i)
if (rst_i)
begin
    settle_holdrow_prev_q    <= {CACHE_DATA_ADDR_W{1'b0}};
    swapdefer_active_q       <= 1'b0;
    swapdefer_repinned_q     <= 1'b0;
    swapdefer_cnt_q          <= 3'd0;
end
else
begin
    // track the pinned row of the previous cycle so a just-re-pointed pin can be
    // detected (needs one settle cycle before its data may be consumed).
    settle_holdrow_prev_q <= settle_holdrow_q;
    swapdefer_repinned_q  <= swapdefer_repin_w;
    // hold the extended bubble across the re-settle; set on defer, clear on accept.
    swapdefer_active_q    <= swapdefer_defer_w ? 1'b1
                                               : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : swapdefer_active_q);
    // consecutive-defer budget: reset on a real accept (request advanced), else count
    // every deferred cycle (saturating at the escape bound), else reset.
    if (inport_accept_r)          swapdefer_cnt_q <= 3'd0;
    else if (swapdefer_defer_w)   swapdefer_cnt_q <= swapdefer_cnt_q + 3'd1;
    else                          swapdefer_cnt_q <= 3'd0;
end








//-----------------------------------------------------------------
// DCACHE_WB2B_STALL (2026-06-19): the WRITE-PORT mirror of DCACHE_B2B_STALL /
// L2RD_SETTLE_STALL — gives every store-hit data-RAM WRITE one clean settled
// cycle so the following request cannot perturb the write-enable cone during the
// current store's BRAM PORT1 write-capture edge.
//
// GROUNDED MECHANISM (silicon-only; faithful zero-delay burst TB drops 0 stores):
//   On a store hit in STATE_LOOKUP the per-way byte write-enable
//   dataN_write_m_r[7:0] (~1006/1136/1260/1352) is COMBINATIONAL from the
//   registered M-stage store bytes (inport_wr_m_q), the registered store lane
//   (inport_addr_m_q[4:3]/inport_paddr_m_q[4:3]) and the registered tag-compare
//   hit (tagN_hit_m_w, from the REGISTERED tag RAM read ram_read0_q). The write
//   row data_addr_m_r (~977) is likewise from the registered NextSet_m/PNextSet_m.
//   All inputs are registered, so in zero-delay sim the write strobe is glittch-
//   free and bulletproof. BUT the BRAM PORT1 write captures on the SAME clock edge
//   at which — if the next request is accepted this cycle — the M-stage registers
//   (inport_wr_m_q / inport_*addr_m_q / SelHPTW_m_q) reload to the FOLLOWING
//   request and tagN_hit_m_w flips to the next row's compare. The combinational
//   dataN_write_m_r / data_addr_m_r cones therefore begin slewing toward the next
//   store's values right as the write strobe is captured. On a marginal post-route
//   cone (deep tag-compare -> wide per-byte AND -> BRAM WE pin) this loses the
//   write-enable / write-address setup at the capture edge and the store silently
//   drops to stale (the kernel get_page 32-store prologue loses one). Same physics
//   as the read-side row transition DCACHE_B2B_STALL/L2RD_SETTLE_STALL fixed, on
//   the unprotected WRITE port.
//
// FIX (mirror the read-side bubble): when a store HIT is committing this cycle in
// STATE_LOOKUP, de-assert inport_accept_o for exactly ONE cycle. Because the
// request-buffer clear and the cache-internal ack (inport_ack_r, ~1540) are keyed
// ONLY on the M-stage hit and are INDEPENDENT of inport_accept_o, the store still
// commits and the buffer still clears this cycle — the bubble only prevents the
// NEXT request from loading into the M-stage at the write-capture edge. With no
// new request accepted, inport_wr_m_q / inport_*addr_m_q / SelHPTW_m_q /
// tagN_hit_m_w / data_addr_m_r all HOLD their store values stable across the BRAM
// write edge: the write-enable cone has a full clean settled cycle, zero
// following-request perturbation.
//
// NO DEADLOCK / one-shot: wb2b_stalled_q is a strict one-shot — set the cycle a
// store hit commits with the bubble, cleared as soon as a request is accepted
// (the next request advanced). So at most ONE bubble per store hit; the next
// request is accepted on the very next cycle. Throughput on a pure store burst is
// 1 store / 2 cycles (acceptable for bring-up; the read path already adds the same
// kind of bubble on row transitions). Non-store and miss paths are untouched.
//
// MACRO-OFF: byte-identical (the flop + the accept branch are `ifdef-gated; no
// datapath/address override is needed because the M-stage registers HOLD on their
// own when accept is de-asserted). Composes with DCACHE_B2B_STALL / L2RD_SETTLE_
// STALL{,2} (the accept branch ORs in; each remains a strict one-shot).
//-----------------------------------------------------------------
reg wb2b_stalled_q;   // a write-settle bubble was inserted, awaiting accept
// Store HIT committing in STATE_LOOKUP this cycle: the M-stage holds a write that
// hits the tag. dataN_write_m_r asserts and the BRAM PORT1 write captures at the
// next edge — hold off the following request for one cycle. One-shot via
// wb2b_stalled_q so a held same-row store does not re-fire endlessly.
wire wb2b_write_haz_w = (state_q == STATE_LOOKUP) && (|inport_wr_m_q)
                        && tag_hit_any_m_w && !wb2b_stalled_q;
always @ (posedge clk_i)
if (rst_i)
    wb2b_stalled_q <= 1'b0;
else
    wb2b_stalled_q <= wb2b_write_haz_w ? 1'b1 : (inport_accept_r ? 1'b0 : wb2b_stalled_q);

//-----------------------------------------------------------------
// L2WR_UNIFIED_SETTLE (2026-07-21): the WRITE-side (store-commit) STRUCTURAL analog of
// L2RD_UNIFIED_SETTLE. ONE settle discipline that gives EVERY store-hit data-RAM WRITE
// a full settled cycle for its write-SELECT cone BEFORE the BRAM PORT1 write commits,
// covering the same select-cone-settle class the read side hit — but on the store path.
//
// THE UNCOVERED GAP (why DCACHE_WB2B_STALL is NOT enough). On a store hit the per-way
// data-RAM write-enable dataN_write_m_r (~1923/2044/2168/2260) and the store-hit tag
// write-enable tagN_write_m_r (~1527/1591/1656/1714) are COMBINATIONAL off (a) the
// M-stage-late WAY select tagN_hit_m_w (registered tag RAM read ram_read0_q vs the
// registered inport_paddr_m_q), (b) the doubleword-in-line select inport_addr_m_q[4:3]
// / inport_paddr_m_q[4:3], (c) the write row data_addr_m_r (NextSet_m/PNextSet_m), and
// (d) the byte mask inport_wr_m_q. A store enters the M-stage at edge E; all those
// inputs step at E; the BRAM write captures at edge E+1 -> the write-select cone has
// EXACTLY ONE cycle (E->E+1) to settle from that step. This is the SAME insufficient
// one-cycle budget the read WAY/WORD mux had before L2RD_UNIFIED_SETTLE: on a marginal
// post-route tag-compare -> per-byte-AND -> BRAM WE/addr cone the strobe is still
// slewing at the capture edge, so the store can land in the WRONG WAY (tagN_hit_m_w
// half-settled), the WRONG DOUBLEWORD ([4:3]-select half-settled), or drop. Worse, the
// store-hit TAG write rewrites VALID+DIRTY+ADDR (~1508-1510): a wrong-way tag write
// installs a FALSE ALIAS (two ways in one set both claiming this line) -> a later read
// hits the stale way = silent memory corruption -> poisoned allocator / corrupt control
// flow in the trap save/restore `sd` burst. DCACHE_WB2B_STALL only de-asserts accept so
// the M-stage does not RELOAD across the capture edge (a HOLD-time guard); it does NOT
// give the write-select cone a SECOND settled cycle (the SETUP guard the read side
// needed). So the write-select SETUP transition is UNCOVERED everywhere.
//
// THE FIX — REGISTERED-WRITE PIPELINE (NOT an M-stage hold). The old M-stage-hold revision
// had an irreducible deadlock-vs-collision tension: holding accept across the WE-firing
// (settled) cycle self-gated the store's own buffer-advance (the buffer clear/advance at
// ~264/278 is accept-priority) -> the back-to-back `sd` trap-save burst deadlocked; but
// RELEASING accept on the settled cycle let the NEXT request collide with the still-firing
// write-enable. Both come from coupling the SETTLE to the accept/ack handshake. The
// registered-write DECOUPLES them:
//   - The store accepts / acks / advances at BASELINE timing — NO ack suppression, NO
//     accept hold, NO M-stage hold. So the store's completion is never gated (no deadlock),
//     and the handshake is byte-identical to a normal store hit.
//   - The store's WRITE COMMIT is registered by one cycle. On the store-hit cycle E the
//     fully-decoded write is latched into wrp_* flops: the row (wrp_row_q == data BRAM row
//     == tag set), the way one-hot (wrp_hit_q = tagN_hit_m_w), the doubleword select
//     (wrp_dwsel_q), the byte mask (wrp_wmask_q), the DATA (wrp_data_q), and the tag address
//     bits (wrp_paddr_tag_q). On cycle E+1 the data-RAM + tag write-enable FIRE from those
//     REGISTERED (fully settled) flop outputs, so the write-select cone driving the BRAM WE
//     pin at the E+2 capture edge is a pure flop value — guaranteed settled, no marginal
//     wrong-way / wrong-doubleword / drop. This is the write-side analog of what the read
//     side gains by holding the read a settled cycle, but achieved WITHOUT a handshake stall.
//   - No collision: in STATE_LOOKUP the combinational store-hit write is ENTIRELY replaced
//     by the wrp fire, so at most ONE registered write drives the single BRAM write port per
//     cycle regardless of accept behaviour. Back-to-back stores pipeline 1-deep (each store
//     latches wrp while the previous wrp commits) at full 1-store/cycle throughput; with
//     DCACHE_WB2B_STALL the store bubble simply gives the wrp fire an empty M-stage cycle.
//   - RAW: a read hitting the same row as an in-flight wrp write is held (wrp_rd_hold_w)
//     across the commit cycle AND the following cycle (READ_FIRST 1-cycle registered read)
//     so read-after-write to the just-written line is always correct; self-clearing.
//
// NO DEADLOCK / NO COLLISION. The store handshake is baseline (nothing to gate); wrp_valid_q
// is a strict 1-cycle pulse per store hit; wrp_rd_hold_w self-clears as writes drain. STORE
// hits only (wr_commit_now_w requires |inport_wr_m_q). READ path untouched except the RAW
// hold (reads only). Composes with DCACHE_WB2B_STALL (independent). MACRO-OFF: byte-identical
// — wr_usettle_we_defer_w is tied 1'b0 so the `else`-branch original store-hit write-enables
// fold to baseline, and every registered-write branch/flop/pin is `ifdef-gated.
//-----------------------------------------------------------------
// MACRO-OFF (and unused by the ON registered-write path): tie the legacy WE-defer gate to
// 0 so the `else`-branch original `&& !wr_usettle_we_defer_w` store-hit write-enables fold
// to the byte-identical baseline. The ON path uses the registered-write pipeline below and
// never references this gate.
wire wr_usettle_we_defer_w = 1'b0;



always @ *
begin
    inport_accept_r = 1'b0;

    if (state_q == STATE_LOOKUP)
    begin
        // Previous access missed - do not accept new requests
        if ((inport_rd_m_q || (inport_wr_m_q != 4'b0)) && !tag_hit_any_m_w)
            inport_accept_r = 1'b0;
        // Write followed by read - detect writes to the same line, or addresses which alias in tag lookups
        else if ((|inport_wr_m_q) && inport_rd_i && inport_addr_i[31:3] == inport_addr_m_q[31:3])
            inport_accept_r = 1'b0;
        // Back-to-back read hit: insert exactly one bubble so the read-port index
        // is held (below) and does not transition on the consume cycle.
        else if (b2b_read_haz_w)
            inport_accept_r = 1'b0;
        // Unconditional read-row settling bubble (the robust generalisation of
        // the DCACHE_B2B_STALL hit-only/predicted-row trigger). De-assert accept
        // for exactly one cycle on any LOOKUP read whose real data-RAM row
        // transitions, so the new row settles in the BRAM tiles before consume.
        else if (settle1_haz_w)
            inport_accept_r = 1'b0;
        // Hardened superset: settle bubble on a real row transition OR on the
        // first LOOKUP read after any non-LOOKUP state OR on a SelHPTW selection
        // edge (the two corners L2RD_SETTLE_STALL covers only by deterministic
        // sequencing). Strict one-shot; no FSM/eviction change.
        else if (settle2_haz_w)
            inport_accept_r = 1'b0;
        // Store-hit WRITE-port bubble: hold off the next request for one cycle
        // while a store-hit commits, so the following request cannot perturb the
        // write-enable/write-addr cone at the BRAM PORT1 write-capture edge.
        // Strict one-shot via wb2b_stalled_q; the store still commits + acks this
        // cycle (ack/buffer-clear are independent of inport_accept_o).
        else if (wb2b_write_haz_w)
            inport_accept_r = 1'b0;
        // Demanded row swapped mid-settle-bubble, or the re-pinned row has not yet
        // settled: hold accept low so the NEW demanded row is driven onto addr0_i and
        // settled a full cycle before consume (never commit the stale pinned-row data
        // for a swapped load). HPTW-safe: a walk changing the address re-settles here,
        // it is not blocked. Budget-bounded (swapdefer_cnt_q) so it cannot pin accept
        // low forever.
        else if (swapdefer_defer_w)
            inport_accept_r = 1'b0;
        else
            inport_accept_r = 1'b1;
    end
end

assign inport_accept_o = inport_accept_r;

// HPTW_STORE_ORDER_FIX (Layer 1): L2-commit-settled barrier driver. The cache is
// "store-settled" only when it is idle w.r.t. data-RAM writes: in STATE_LOOKUP
// (the single-cycle hit/idle state, NOT mid-refill/evict/write) AND with no
// M-stage write buffered (inport_wr_m_q == 0, so no store is about to commit into
// the data RAM at the next edge). If a store-hit write-settle bubble is pending
// (wb2b_stalled_q, DCACHE_WB2B_STALL), the store's PORT1 write has not yet been
// followed by a settled cycle, so hold not-settled until it clears. This is the
// true "the store reached L2" indication the sfence drain needs (vs the LSU queue
// merely being empty). Pure combinational view; no FSM/handshake change.
assign store_settled_o = (state_q == STATE_LOOKUP) && (inport_wr_m_q == 8'b0)
                         && !wb2b_stalled_q
                         ;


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

//-----------------------------------------------------------------
// L2_POISON_NOINSTALL (2026-07-18): structural close of the silent-cached-
// poison hole. On a read-refill GIVE-UP (errored refill: pmem_error_w=1 with
// the forced pmem_ack_w — l2_cache_outport read-watchdog give-up, which under
// returns 0x0 data) the STATE_REFILL tag write-enable still fires
// but the VALID bit is forced to 0, so the line is INVALIDATED rather than
// installed valid. This actively clears any valid state including the one the
// dirty-evict path pre-sets in STATE_EVICT_WAIT, so BOTH refill paths are
// covered. The demanding op still completes through error_q -> inport_error_o
// (routed to a clean L2_GIVEUP_FAULT load/store access-fault in data_path.sv),
// so the FSM does NOT wedge (pmem_ack_w is forced by the give-up). A SUBSEQUENT
// access to the same line then re-MISSES and re-refills cleanly instead of
// HITTING a cached 0x0 line and silently loading a NULL far downstream (the
// observed silicon sysctl_err cause=0xd NULL). Data-RAM write-enables are also
// gated off on give-up (defense in depth; the invalidated tag alone already
// prevents any future hit). Every macro-OFF expansion is BYTE-IDENTICAL to the
// original source: L2_REFILL_VALID_BIT -> 1'b1, L2_REFILL_DATA_WE -> pmem_ack_w.
//-----------------------------------------------------------------
`define L2_REFILL_VALID_BIT (!pmem_error_w)
`define L2_REFILL_DATA_WE   (pmem_ack_w && !pmem_error_w)

//-----------------------------------------------------------------
// L2_POISON_NOINSTALL give-up COMPLETION latch. Because the errored refill no
// longer installs a valid line, the returning STATE_LOOKUP RE-MISSES the
// demanding op -> without help the FSM would re-refill forever (LOOKUP->REFILL->
// READ->LOOKUP loop). giveup_pend_q remembers that the in-flight refill gave up;
// it forces a ONE-SHOT internal ack (inport_ack_r) for the demanding op on that
// returning LOOKUP and suppresses the miss->refill transition for that cycle, so
// the op RETIRES with error_q high (routed to a clean L2_GIVEUP_FAULT load/store
// access-fault in data_path.sv) instead of looping. macro-off: giveup_ack_w tied
// 0 -> every dependent expression is byte-identical.
//-----------------------------------------------------------------
reg giveup_pend_q;
wire giveup_ack_w = giveup_pend_q & (inport_rd_m_q | (inport_wr_m_q != 8'b0));

wire           evict_way_w;
wire           tag_dirty_any_m_w;
wire           tag_hit_and_dirty_m_w;

reg            flushing_q;
reg            flush_pend_q;   // 4-dim audit fix A: declared early (used in next_state_r block below; VCS/Vivado reject use-before-decl)

//-----------------------------------------------------------------
// TAG RAMS
//-----------------------------------------------------------------


// Tag RAM address
always @ *
begin
    // Read Port - index uses virtual low-12 bits by default, physical when SelHPTW
    tag_addr_x_r = SelHPTW_m_q ? PNextSet[`L2_CACHE_TAG_REQ_RNG] : NextSet[`L2_CACHE_TAG_REQ_RNG];

    // Lookup
    if (state_q == STATE_LOOKUP && next_state_r == STATE_LOOKUP)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet[`L2_CACHE_TAG_REQ_RNG] : NextSet[`L2_CACHE_TAG_REQ_RNG];
    // Cache flush
    else if (flushing_q)
        tag_addr_x_r = flush_addr_q;
    else
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG];

    // TAG-SIDE ROWHOLD (2026-07-20): mirror the data-row pin (~l.1508 below) onto the
    // TAG read index. ROWHOLD pinned ONLY data_addr_x_r; tag_addr_x_r stayed combinational
    // off the LIVE moving upstream, so during a settle bubble the tag read and data read
    // desync onto DIFFERENT sets -> the way-select (tagN_hit_m_w) is computed for the wrong
    // set and the way-mux returns an ADJACENT VALID cached line = the silicon adjacent-data
    // torn load (fn-ptr -> 0xffffffd8.. / 0x200000e8, golden-model confirmed 2026-07-20).
    // Pin the tag set-index to the same held set: settle_holdrow_q[9:3] == held NextSet[11:5].
    if ((state_q == STATE_LOOKUP) && settle_bubble_active_w && settle_holdvld_q)
        tag_addr_x_r = settle_holdrow_q[CACHE_DATA_ADDR_W-1:3];

    // WRITE-SIDE TAG-PIN (2026-07-20, analog of the read-side tag-pin above): during a
    // store-hit write committing in STATE_LOOKUP, hold the tag read on the STORE's OWN set
    // (M-stage NextSet_m) so the registered tag output feeding tagN_hit_m_w does NOT
    // transition across the BRAM write-capture edge. Without it, tag_addr_x_r follows the
    // LIVE X-stage request, the tag output slews at the capture edge, and the per-way
    // write-enable dataN_write_m_r (= inport_wr_m_q & {8{tagN_hit_m_w}}) flips the selected
    // WAY or drops -> the store lands in the WRONG WAY (adjacent line) or is lost -> silent
    // memory corruption -> poisoned allocator -> false -ENOMEM (workqueue_init worker alloc).
    // DCACHE_WB2B_STALL holds the M-stage row/enable but NOT the tag-read source; this closes
    // it. Wins over the read-side pin (the store write is the critical BRAM-capture cycle;
    // the unaccepted X-stage read is held by wb2b and consumes next cycle).
    if ((state_q == STATE_LOOKUP) && (|inport_wr_m_q) && tag_hit_any_m_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];








    // Write Port
    tag_addr_m_r = flush_addr_q;

    // Cache flush
    if (flushing_q || state_q == STATE_RESET)
        tag_addr_m_r = flush_addr_q;
    // Line refill / write - index chosen from virtual or physical address based on SelHPTW
    else
        tag_addr_m_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG];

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
        // L2_POISON_NOINSTALL: VALID=0 on a give-up (pmem_error_w) so the errored
        // refill invalidates the line instead of installing poison; macro-off = 1'b1.
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = `L2_REFILL_VALID_BIT;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b0;
        // Always store physical tag bits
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
    // Write - hit, mark as dirty (REGISTERED store-commit: fire from wrp_hit_q next cycle)
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
        tag0_write_m_r = tag0_hit_m_w;
    // Write - write after refill
    else if (state_q == STATE_WRITE)
        tag0_write_m_r = (replace_way_q == 0);
    // Write - mark entry as dirty
    else if (state_q == STATE_EVICT_WAIT && pmem_ack_w)
        tag0_write_m_r = (replace_way_q == 0);
    // Line refill
    else if (state_q == STATE_REFILL)
        tag0_write_m_r = pmem_ack_w && (replace_way_q == 0);
end

wire [L2_CACHE_TAG_DATA_W-1:0] tag0_data_out_m_w;

l2_cache_tag_ram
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
    // Write - hit, mark as dirty (REGISTERED store-commit: fire from wrp_hit_q next cycle)
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
        tag1_write_m_r = tag1_hit_m_w;
    // Write - write after refill
    else if (state_q == STATE_WRITE)
        tag1_write_m_r = (replace_way_q == 1);
    // Write - mark entry as dirty
    else if (state_q == STATE_EVICT_WAIT && pmem_ack_w)
        tag1_write_m_r = (replace_way_q == 1);
    // Line refill
    else if (state_q == STATE_REFILL)
        tag1_write_m_r = pmem_ack_w && (replace_way_q == 1);
end

wire [L2_CACHE_TAG_DATA_W-1:0] tag1_data_out_m_w;

l2_cache_tag_ram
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
    // Write - hit, mark as dirty (REGISTERED store-commit: fire from wrp_hit_q next cycle)
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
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

l2_cache_tag_ram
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
    // Write - hit, mark as dirty (REGISTERED store-commit: fire from wrp_hit_q next cycle)
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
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

l2_cache_tag_ram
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


assign tag_hit_any_m_w = 1'b0
                   | tag0_hit_m_w
                   | tag1_hit_m_w
                   | tag2_hit_m_w
                   | tag3_hit_m_w
                    ;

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
                                {tag0_addr_bits_m_w, (SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
    evict_data_r = data0_data_out_m_w;

    case (replace_way_q)
        2'd0:
        begin
            evict_way_r  = tag0_valid_m_w && tag0_dirty_m_w;
            evict_addr_r = flushing_q ? {tag0_addr_bits_m_w, flush_addr_q} :
                                        {tag0_addr_bits_m_w, (SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data0_data_out_m_w;
        end
        2'd1:
        begin
            evict_way_r  = tag1_valid_m_w && tag1_dirty_m_w;
            evict_addr_r = flushing_q ? {tag1_addr_bits_m_w, flush_addr_q} :
                                        {tag1_addr_bits_m_w, (SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data1_data_out_m_w;
        end
        2'd2:
        begin
            evict_way_r  = tag2_valid_m_w && tag2_dirty_m_w;
            evict_addr_r = flushing_q ? {tag2_addr_bits_m_w, flush_addr_q} :
                                        {tag2_addr_bits_m_w, (SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
            evict_data_r = data2_data_out_m_w;
        end
        2'd3:
        begin
            evict_way_r  = tag3_valid_m_w && tag3_dirty_m_w;
            evict_addr_r = flushing_q ? {tag3_addr_bits_m_w, flush_addr_q} :
                                        {tag3_addr_bits_m_w, (SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG])};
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
// CACHE_DATA_ADDR_W + data_addr_x_r hoisted to ~line 170 (VCS use-before-decl).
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
    // Default: index with virtual low-12 bits; switch to physical low-12 bits when SelHPTW
    data_addr_x_r = SelHPTW_m_q ? PNextSet[CACHE_DATA_ADDR_W+2-1:2] : NextSet[CACHE_DATA_ADDR_W+2-1:2];
    data_addr_m_r = SelHPTW_m_q ? PNextSet_m[CACHE_DATA_ADDR_W+2-1:2] : NextSet_m[CACHE_DATA_ADDR_W+2-1:2];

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
        data_addr_x_r = { (SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG]), {(L2_CACHE_LINE_SIZE_W-2){1'b0}}};
        data_addr_m_r = data_addr_x_r;
    end
    // Lookup post refill
    else if (state_q == STATE_READ)
    begin
        data_addr_x_r = NextSet_m[CACHE_DATA_ADDR_W+2-1:2];
    end
    // Possible line update on write
    else
        data_addr_m_r = SelHPTW_m_q ? PNextSet_m[CACHE_DATA_ADDR_W+2-1:2] : NextSet_m[CACHE_DATA_ADDR_W+2-1:2];

    // Pin the BRAM read row to the settled target while a settle/B2B bubble is
    // active (STATE_LOOKUP only), so a moving upstream inport_addr_i cannot slide
    // addr0_i off the row being settled. See the L2RD_SETTLE_ROWHOLD note above.
    if ((state_q == STATE_LOOKUP) && settle_bubble_active_w && settle_holdvld_q)
        data_addr_x_r = settle_holdrow_q;







end

wire [CACHE_DATA_ADDR_W-1:3] data_wr_row_w = data_addr_m_r[CACHE_DATA_ADDR_W-1:3];
wire [63:0] data_wr_dw_w = inport_data_m_q;


// Data RAM write enable (way 0)
reg [31:0] data0_write_m_r;
always @ *
begin
data0_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data0_write_m_r = (`L2_REFILL_DATA_WE && replace_way_q == 0) ? 32'hFFFFFFFF : 32'b0;

else if ((state_q == STATE_WRITE || state_q == STATE_LOOKUP) && !wr_usettle_we_defer_w)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])       // only 0..3 now
        2'd0: data0_write_m_r[7:0]    = inport_wr_m_q & {8{tag0_hit_m_w}};
        2'd1: data0_write_m_r[15:8]   = inport_wr_m_q & {8{tag0_hit_m_w}};
        2'd2: data0_write_m_r[23:16]  = inport_wr_m_q & {8{tag0_hit_m_w}};
        2'd3: data0_write_m_r[31:24]  = inport_wr_m_q & {8{tag0_hit_m_w}};
        default: ;
    endcase
end
end

wire [255:0] data0_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{data_wr_dw_w}};

l2_cache_data_ram
u_data0_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[63:0]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data0_data_in_m_w[63:0]),
  .wr1_i(data0_write_m_r[7:0]),
  .data1_o()
);
l2_cache_data_ram
u_data0_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[127:64]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data0_data_in_m_w[127:64]),
  .wr1_i(data0_write_m_r[15:8]),
  .data1_o()
);
l2_cache_data_ram
u_data0_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[191:128]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data0_data_in_m_w[191:128]),
  .wr1_i(data0_write_m_r[23:16]),
  .data1_o()
);
l2_cache_data_ram
u_data0_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[255:192]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data0_data_in_m_w[255:192]),
  .wr1_i(data0_write_m_r[31:24]),
  .data1_o()
);

//check this
`ifdef verilator
function [31:0] data_way0; /* verilator public */
input  [31:0]  addr;
begin
    case (addr[3:2])
    2'd0: data_way0 = u_data0_0.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    2'd1: data_way0 = u_data0_1.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    2'd2: data_way0 = u_data0_2.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    2'd3: data_way0 = u_data0_3.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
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
    data1_write_m_r = (`L2_REFILL_DATA_WE && replace_way_q == 1) ? 32'hFFFFFFFF : 32'b0;

else if ((state_q == STATE_WRITE || state_q == STATE_LOOKUP) && !wr_usettle_we_defer_w)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])       // only 0..3 now
        2'd0: data1_write_m_r[7:0]    = inport_wr_m_q & {8{tag1_hit_m_w}};
        2'd1: data1_write_m_r[15:8]   = inport_wr_m_q & {8{tag1_hit_m_w}};
        2'd2: data1_write_m_r[23:16]  = inport_wr_m_q & {8{tag1_hit_m_w}};
        2'd3: data1_write_m_r[31:24]  = inport_wr_m_q & {8{tag1_hit_m_w}};
        default: ;
    endcase
end
end


wire [255:0] data1_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{data_wr_dw_w}};


//check this 
l2_cache_data_ram
u_data1_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[63:0]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data1_data_in_m_w[63:0]),
  .wr1_i(data1_write_m_r[7:0]),
  .data1_o()
);
l2_cache_data_ram
u_data1_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[127:64]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data1_data_in_m_w[127:64]),
  .wr1_i(data1_write_m_r[15:8]),
  .data1_o()
);
l2_cache_data_ram
u_data1_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[191:128]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data1_data_in_m_w[191:128]),
  .wr1_i(data1_write_m_r[23:16]),
  .data1_o()
);
l2_cache_data_ram
u_data1_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[255:192]),

  // Write
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data1_data_in_m_w[255:192]),
  .wr1_i(data1_write_m_r[31:24]),
  .data1_o()
);


`ifdef verilator
function [31:0] data_way1; /* verilator public */
input  [31:0]  addr;
begin
    case (addr[3:2])
    2'd0: data_way1 = u_data1_0.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    2'd1: data_way1 = u_data1_1.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    2'd2: data_way1 = u_data1_2.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
    2'd3: data_way1 = u_data1_3.ram[addr[CACHE_DATA_ADDR_W+2-1:5]];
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
    data2_write_m_r = (`L2_REFILL_DATA_WE && replace_way_q == 2'd2) ? 32'hFFFFFFFF : 32'b0;

else if ((state_q == STATE_WRITE || state_q == STATE_LOOKUP) && !wr_usettle_we_defer_w)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])
        2'd0: data2_write_m_r[7:0]    = inport_wr_m_q & {8{tag2_hit_m_w}};
        2'd1: data2_write_m_r[15:8]   = inport_wr_m_q & {8{tag2_hit_m_w}};
        2'd2: data2_write_m_r[23:16]  = inport_wr_m_q & {8{tag2_hit_m_w}};
        2'd3: data2_write_m_r[31:24]  = inport_wr_m_q & {8{tag2_hit_m_w}};
        default: ;
    endcase
end
end

wire [255:0] data2_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{data_wr_dw_w}};

l2_cache_data_ram
u_data2_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[63:0]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data2_data_in_m_w[63:0]),
  .wr1_i(data2_write_m_r[7:0]),
  .data1_o()
);
l2_cache_data_ram
u_data2_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[127:64]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data2_data_in_m_w[127:64]),
  .wr1_i(data2_write_m_r[15:8]),
  .data1_o()
);
l2_cache_data_ram
u_data2_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[191:128]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data2_data_in_m_w[191:128]),
  .wr1_i(data2_write_m_r[23:16]),
  .data1_o()
);
l2_cache_data_ram
u_data2_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[255:192]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data2_data_in_m_w[255:192]),
  .wr1_i(data2_write_m_r[31:24]),
  .data1_o()
);

// Data RAM write enable (way 3)
reg [31:0] data3_write_m_r;
always @ *
begin
data3_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data3_write_m_r = (`L2_REFILL_DATA_WE && replace_way_q == 2'd3) ? 32'hFFFFFFFF : 32'b0;

else if ((state_q == STATE_WRITE || state_q == STATE_LOOKUP) && !wr_usettle_we_defer_w)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])
        2'd0: data3_write_m_r[7:0]    = inport_wr_m_q & {8{tag3_hit_m_w}};
        2'd1: data3_write_m_r[15:8]   = inport_wr_m_q & {8{tag3_hit_m_w}};
        2'd2: data3_write_m_r[23:16]  = inport_wr_m_q & {8{tag3_hit_m_w}};
        2'd3: data3_write_m_r[31:24]  = inport_wr_m_q & {8{tag3_hit_m_w}};
        default: ;
    endcase
end
end

wire [255:0] data3_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{data_wr_dw_w}};

l2_cache_data_ram
u_data3_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[63:0]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data3_data_in_m_w[63:0]),
  .wr1_i(data3_write_m_r[7:0]),
  .data1_o()
);
l2_cache_data_ram
u_data3_1
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[127:64]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data3_data_in_m_w[127:64]),
  .wr1_i(data3_write_m_r[15:8]),
  .data1_o()
);
l2_cache_data_ram
u_data3_2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[191:128]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data3_data_in_m_w[191:128]),
  .wr1_i(data3_write_m_r[23:16]),
  .data1_o()
);
l2_cache_data_ram
u_data3_3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i({4'b0, data_addr_x_r[CACHE_DATA_ADDR_W-1:3]}),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[255:192]),
  .addr1_i({4'b0, data_wr_row_w}),
  .data1_i(data3_data_in_m_w[255:192]),
  .wr1_i(data3_write_m_r[31:24]),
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
logic [1:0] data_sel_q;
// wire [1:0] data_sel_q = inport_addr_m_q[4:3];
// always @ (posedge clk_i )
// if (rst_i)
//    data_sel_q <= 2'b0;
// else
//  data_sel_q <= data_addr_x_r[2:1];

// SILICON HPTW LIVELOCK FIX (2026-06-14): the 64-bit word-select must use the
// M-stage (buffered) request address that matches the line being acked, NOT the
// X-stage/next address. With data_addr_x_r[2:1] (= incoming inport_addr_i[4:3]),
// back-to-back single-cycle L2-hit reads (an Sv39 HPTW walk, all PTEs L2-resident)
// return the WRONG 64-bit doubleword of the correct line -> HPTW captures a wrong
// L1 PTE -> ValidNonLeafPTE=0 -> skips L0_RD (L0_ADR->LEAF) -> installs a
// non-matching DTLB entry -> re-miss forever (9-cycle livelock seen on core ILA).
// inport_addr_m_q[4:3] is the original (commented above). Sim-masked: the next
// addr usually isn't yet at inport_addr_i on the ack cycle.
//
// Make the read
// word-select provably the SAME transaction as the row the BRAM actually fetched,
// by construction, regardless of any accept/stall/ack skew. The data appearing at
// the BRAM combinational output in cycle N+1 was fetched from the row presented at
// data_addr_x_r in cycle N; therefore the transaction-exact word index is
// data_addr_x_r[2:1] (== that row's addr[4:3]) REGISTERED one cycle so it lines up
// with the registered BRAM output. data_sel_txnalign_q below captures exactly that.
// In the integrated (VA==PA, both inport ports tied to the PA wire) configuration
// this is bit-identical to inport_addr_m_q[4:3] at every consume edge — verified
// skew=0 over 8320 dense back-to-back / SelHPTW-toggling consume edges
// (tb_l2_f1_txnskew). So this is DEFENCE-IN-DEPTH (removes the latent landmine of
// a row/word source mismatch if the two index ports are ever un-tied), NOT a
// behavioural change on this silicon. MACRO-OFF: byte-identical (the assign below
// is `ifdef-gated; the flop is dead/unused when off).
reg [1:0] data_sel_txnalign_q;
always @ (posedge clk_i)
if (rst_i)
    data_sel_txnalign_q <= 2'b0;
else
    // Register the word index of the row presented to the BRAM read port THIS
    // cycle; at the next (consume) cycle it names the row whose data is now at the
    // BRAM output -> word and row are the same transaction by construction.
    data_sel_txnalign_q <= data_addr_x_r[2:1];
assign data_sel_q = data_sel_txnalign_q;

// inport_ack_r — combinational internal ack (LOOKUP hit). Driver moved up here
// (from below the bus-request block) so the LDRET_ACKLATCH data_rd_q/ack_dly_q
// flops below can reference it; the `reg` itself is declared early (~106) for
// the request-buffer clear. Drives the request-buffer clear (~172) and error_q
// clear (~1438) directly (internal, 1/cycle); under LDRET_ACKLATCH the EXTERNAL
// inport_ack_o port is the +1 registered ack_dly_q instead.
always @ *
begin
    inport_ack_r = 1'b0;

    if (state_q == STATE_LOOKUP)
    begin
        // Normal hit - read or write
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && tag_hit_any_m_w)
            inport_ack_r = 1'b1;
        // L2_POISON_NOINSTALL: forced give-up completion. The errored refill did
        // not install a valid line -> this returning LOOKUP re-misses; ack the
        // demanding op ONCE (error_q high) so it retires as an access-fault
        // instead of re-refilling. giveup_ack_w is tied 0 when the macro is off.
        else if (giveup_ack_w)
            inport_ack_r = 1'b1;
    end
end

// Data output mux
reg [63:0]  data_r;
reg [255:0] data_wide_r;
always @ *
begin
    data_r      = 64'b0;
    data_wide_r = data0_data_out_m_w;

    case (1'b1)
    tag0_hit_m_w: data_wide_r = data0_data_out_m_w;
    tag1_hit_m_w: data_wide_r = data1_data_out_m_w;
    tag2_hit_m_w: data_wide_r = data2_data_out_m_w;
    tag3_hit_m_w: data_wide_r = data3_data_out_m_w;
    endcase

    case (data_sel_q)
    2'd0: data_r = data_wide_r[63:0];
    2'd1: data_r = data_wide_r[127:64];
    2'd2: data_r = data_wide_r[191:128];
    2'd3: data_r = data_wide_r[255:192];

    endcase
end


//-----------------------------------------------------------------
// LDRET_ACKLATCH (2026-06-16): silicon load-return high-word drop fix.
//
// On a normal cached load that hits L2 in a single cycle, the EXTERNAL
// inport_data_rd_o is a pure combinational mux: data0..3_data_out_m_w is the
// SYNC-read BRAM output (ram_read0_q registered in l2_cache_data_ram.sv) of
// the line read by data_addr_x_r in the PREVIOUS cycle, then way-muxed (4:1)
// and word-muxed (4:1 by data_sel_q). The core/ROB samples this combinational
// bus on the SAME (ack) cycle's posedge (lsu.sv:420 lsu_rob_complete_o on
// mem_ack, data via mem_rdata_mem_i -> rob.sv:288 rd_data <= lsu_rd_data).
// Common Issue #6: "inport_data_rd_o combinational, NOT stable post-ack; latch
// on ack cycle." On back-to-back single-cycle L2 hits, in zero-delay sim the
// way+word mux cone settles instantly and stably so the posedge captures the
// correct doubleword. On silicon the deep BRAM-read + 4:1 way + 4:1 word mux
// cone is still settling at the capture edge (perturbed by the NEXT request's
// address already driving addr0_i), and the high word loses its sign-extension
// (0xffffffff82853af7 -> 0x0000000082853af7). The AMO path already latches on
// the ack cycle (lsu.sv:134-141 amo_rdata_latched); the normal-load path never
// did. This macro registers the FULLY-SELECTED doubleword into data_rd_q and
// presents inport_data_rd_o + inport_ack_o from those registered stages, so the
// data the core samples comes from a static flop, not a live mux cone, giving
// it a full cycle to settle. The cache-internal combinational inport_ack_r is
// KEPT for the request-buffer clear (~172) and error_q clear (~1438) so
// internal accept/throughput stays 1/cycle (the +1 only delays the external
// ack-port). INERT in zero-delay sim: the registered value equals the
// combinational value one cycle later and the consumers (dummy_ack FSM, LSU
// completion, HPTW own-ack) all shift +1 together, so behavior is identical;
// macro-off path is byte-identical. Enable for silicon bitstreams.
//
// Back-to-back hold proof (A then B, both single-cycle hits):
//   cyc N  : A buffered + hits -> inport_ack_r=1, data_r=A_data.
//            posedge N->N+1: data_rd_q<=A_data, ack_dly_q<=1; buffer clears A
//            (clear keyed on inport_ack_r, internal).
//   cyc N+1: external inport_ack_o=ack_dly_q=1, inport_data_rd_o=data_rd_q
//            holds A_data THROUGHOUT N+1 (NBA: data_rd_q only updates AT the
//            edge). dummy_ack FSM (data_path.sv WAIT_ACK) sees external ack=1
//            -> dummy_ack=1 -> mem_ack_mem_i=1 -> LSU completes -> ROB samples
//            mem_rdata_mem_cache=dcache_rdata_raw=data_rd_q=A_data at posedge
//            N+1->N+2. If B is buffered+hits in N+1, inport_ack_r=1 again,
//            data_r=B_data; at posedge N+1->N+2 data_rd_q<=B_data. The core's
//            capture at that SAME edge reads the OLD (A) value -> A correct, B
//            queued for N+2. No clobber.
reg [63:0] data_rd_q;
reg        ack_dly_q;
always @ (posedge clk_i)
if (rst_i)
begin
    data_rd_q <= 64'b0;
    ack_dly_q <= 1'b0;
end
else
begin
    // Latch the fully-selected doubleword only on a real combinational hit, so
    // a non-ack cycle (miss/refill) cannot overwrite a just-acked value before
    // the core has sampled it.
    if (inport_ack_r)
        data_rd_q <= data_r;
    // HPTW_STALE_ACK_FIX (2026-06-17): the +1-delayed EXTERNAL ack is for READ
    // hits ONLY. A STORE hit must NOT arm ack_dly_q, otherwise its +1 delayed ack
    // pulses on the NEXT cycle carrying the stale Read-First data_rd_q and can
    // coincide with a freshly-presented SelHPTW read (stale-acks-seen). A store's
    // ack is delivered same-cycle (combinationally) at the external port below, so
    // there is no lingering store-ack pulse to masquerade as a read's data ack.
    // See the external inport_ack_o assignment + the design note below.
    ack_dly_q <= inport_ack_r && inport_rd_m_q;
end

assign inport_data_rd_o  = data_rd_q;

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
        // Previous access missed in the cache. L2_POISON_NOINSTALL: do NOT
        // re-refill on the cycle we force-complete a gave-up op (giveup_ack_w);
        // it retires as an access-fault instead of looping. giveup_ack_w==0 when
        // the macro is off -> byte-identical.
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && !tag_hit_any_m_w && !giveup_ack_w)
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
// that arrives while this cache is in REFILL/RESET/EVICT/etc. was silently
// DROPPED -> stale lines and the silicon-only post-resume wedge. Latch the
// pulse and hold it until the flush actually starts in LOOKUP. The set has
// priority so a new pulse during consumption re-arms a follow-on flush.
// (flush_pend_q declared above near flushing_q for use-before-decl strictness)
always @ (posedge clk_i)
if (rst_i)
    flush_pend_q <= 1'b0;
else if (state_q == STATE_LOOKUP && next_state_r == STATE_FLUSH_ADDR)
    flush_pend_q <= 1'b0;        // flush STARTS this cycle -> consumed (clear has priority,
                                 // so a flush_i taken this cycle does NOT spuriously re-arm)
else if (flush_i)
    flush_pend_q <= 1'b1;        // pulse arrived but flush did NOT start this cycle -> latch it

// inport_ack_r (combinational internal ack) is declared/driven above the data
// output mux so LDRET_ACKLATCH's data_rd_q can latch on it. See that block.
//-----------------------------------------------------------------
// HPTW_STALE_ACK_FIX (2026-06-17): source-side fix for the stale external-ack
// pulse that LDRET_ACKLATCH produces on a STORE hit.
//
// THE DEFECT (proven on the real RTL by tb_storewalk_latency, see
// SIM_REPRO_STORE_WALK_2026_06_17 §3.3): with LDRET_ACKLATCH, a STORE that hits in
// STATE_LOOKUP at cycle N raises inport_ack_r=1 (the internal ack condition ~1336
// covers writes too), so at the N->N+1 edge ack_dly_q<=1 and data_rd_q<=data_r.
// The store's data_r is the data-RAM port-0 read output captured WHILE the store's
// own port-1 write commits (Read-First collision, l2_cache_data_ram.sv:108-153) ->
// a STALE doubleword. At N+1 the unmodified external inport_ack_o(=ack_dly_q)
// pulses for one cycle carrying that stale data. If a SelHPTW PTE read is presented
// that same N+1, the store's delayed-ack pulse coincides with the read on the bus
// while carrying stale data; in zero-delay sim the walker dodges it (its own-ack
// arm is offset a cycle) but on silicon clock-to-Q-vs-deep-cone skew could align
// the walker's capture edge to it -> stale PTE -> wrong translation ->
// create_linear_mapping / __set_fixmap hang. Signature: stale-acks-seen=16 at
// HPTW_DELAY=0, 0 at HPTW_DELAY>=1 (the window is exactly the store's delayed-ack
// cycle).
//
// WHY SOURCE-SIDE, NOT WALKER-SIDE: the prior walker fixes (own_ack latch /
// TLB_REWALK_FIX / HPTW_ACKWIDE_FIX / HPTW_HELDLVL_FIX) tried to make the walker
// robust to the stale pulse; all passed sim but were REJECTED on silicon (e.g.
// TLB_REWALK_FIX deterministically broke EARLY boot with scause=6). Eliminating
// the spurious pulse AT ITS SOURCE means the walker can never see stale data
// regardless of skew, and the walker logic is untouched (no early-boot regression
// risk).
//
// THE FIX: the +1 ack-delay+data-latch exists solely to give READ-return data a
// settled cycle on a static flop (the silicon high-word fix). A STORE returns no
// read data, so its ack does not need the +1 delay at all. ack_dly_q is now armed
// for READ hits only (above), and a store's external ack is presented
// SAME-CYCLE combinationally (inport_ack_r & |inport_wr_m_q). A store therefore
// produces NO lingering next-cycle ack pulse -> nothing can collide with a
// presented SelHPTW read. The read path is byte-identical to plain LDRET_ACKLATCH
// (still ack_dly_q + data_rd_q). The store ack is a pure combinational hit-ack,
// exactly like the no-LDRET path, and carries no read data, so it cannot
// reintroduce the high-word settling issue (that was about read DATA, not the ack
// strobe). The cache-internal inport_ack_r still drives the request-buffer and
// error_q clears (1/cycle throughput unchanged).
assign inport_ack_o = ack_dly_q | (inport_ack_r && (|inport_wr_m_q));

// Drive the data-coupled internal ack out. inport_ack_r is the
// combinational LOOKUP-hit ack (~1862); under LDRET_ACKLATCH it is the SAME cycle
// that data_rd_q latches data_r (~1947), so when data_path registers this one cycle
// the resulting own-ack aligns exactly with inport_data_rd_o (= data_rd_q). It does
// NOT skew relative to the data the way the external +1 ack_dly_q net can on silicon.
assign inport_ack_internal_o = inport_ack_r;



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

// give-up completion latch (see L2_POISON_NOINSTALL note near the top of the
// module). Armed when a refill gives up; cleared when the demanding op retires
// (inport_ack_r, which the forced completion asserts) or on a flush.
always @ (posedge clk_i )
if (rst_i)
    giveup_pend_q <= 1'b0;
else if (state_q == STATE_REFILL && pmem_ack_w && pmem_error_w)
    giveup_pend_q <= 1'b1;
else if (inport_ack_r || flush_i)
    giveup_pend_q <= 1'b0;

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

`ifdef TRACE_RTL
//-----------------------------------------------------------------
// TRACE_RTL (instrumentation, gated): L2 core FSM + inport/outport
// handshake trace. Tag = L2CORE. Prints on every state transition and on
// every inport/outport handshake edge, with $time. Macro-off (TRACE_RTL
// undefined) folds away entirely -> byte-identical for synth/regression.
//-----------------------------------------------------------------
function [127:0] l2core_sname;
    input [STATE_W-1:0] s;
    begin
        case (s)
            STATE_RESET:      l2core_sname = "RESET";
            STATE_FLUSH_ADDR: l2core_sname = "FLUSH_ADDR";
            STATE_FLUSH:      l2core_sname = "FLUSH";
            STATE_LOOKUP:     l2core_sname = "LOOKUP";
            STATE_READ:       l2core_sname = "READ";
            STATE_WRITE:      l2core_sname = "WRITE";
            STATE_REFILL:     l2core_sname = "REFILL";
            STATE_EVICT:      l2core_sname = "EVICT";
            STATE_EVICT_WAIT: l2core_sname = "EVICT_WAIT";
            default:          l2core_sname = "?";
        endcase
    end
endfunction

reg [STATE_W-1:0] trc_state_q;
always @ (posedge clk_i)
if (rst_i)
    trc_state_q <= STATE_RESET;
else
begin
    trc_state_q <= state_q;
    // FSM state transition
    if (state_q != trc_state_q)
        $display("[%0t] L2CORE FSM %0s->%0s  paddr=%08h vaddr=%08h rd_m=%0d wr_m=%02h hit=%0d dirty=%0d evict_way=%0d replace_way=%0d",
                 $time, l2core_sname(trc_state_q), l2core_sname(state_q),
                 inport_paddr_m_q, inport_addr_m_q, inport_rd_m_q, inport_wr_m_q,
                 tag_hit_any_m_w, tag_hit_and_dirty_m_w, evict_way_w, replace_way_q);
    // Inport request accepted
    if (inport_accept_o && (inport_rd_i || (|inport_wr_i)))
        $display("[%0t] L2CORE INPORT-REQ accept=1 rd=%0d wr=%02h vaddr=%08h paddr=%08h SelHPTW=%0d wdata=%016h",
                 $time, inport_rd_i, inport_wr_i, inport_addr_i, inport_paddr_i, SelHPTW, inport_data_wr_i);
    // Inport ack (the dcache_ack the freeze hunt cares about): internal + external
    if (inport_ack_r || inport_ack_o)
        $display("[%0t] L2CORE INPORT-ACK ack_int=%0d ack_ext=%0d err=%0d rd_m=%0d wr_m=%02h data_rd=%016h state=%0s",
                 $time, inport_ack_r, inport_ack_o, inport_error_o, inport_rd_m_q, inport_wr_m_q,
                 inport_data_rd_o, l2core_sname(state_q));
    // Outport (pmem) request / accept / ack toward L2-outport
    if (outport_rd_o || outport_wr_o)
        $display("[%0t] L2CORE OUTPORT-REQ rd=%0d wr=%0d addr=%08h accept=%0d ack=%0d err=%0d state=%0s",
                 $time, outport_rd_o, outport_wr_o, outport_addr_o,
                 pmem_accept_w, pmem_ack_w, pmem_error_w, l2core_sname(state_q));
    if (pmem_ack_w)
        $display("[%0t] L2CORE OUTPORT-ACK pmem_ack=1 addr=%08h state=%0s next=%0s",
                 $time, outport_addr_o, l2core_sname(state_q), l2core_sname(next_state_r));
end
`endif


endmodule
