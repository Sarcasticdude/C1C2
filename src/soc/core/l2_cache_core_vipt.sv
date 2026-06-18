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
`ifdef STWCAP
    // STWCAP (2026-06-16): D-cache data-RAM WRITE-PORT shadow taps. Pure
    // combinational views of the data0..3 RAM write port; captured (last-2 +
    // counters) in soc_top. All macro-off paths byte-identical. See soc_top.sv
    // STWCAP block for the DM sel map.
    ,output          dbg_dw_we_o      // any-way any-byte data-RAM write THIS cycle
    ,output [31:0]   dbg_dw_strb_o    // OR of all ways' 32-bit write strobes ({lane3,lane2,lane1,lane0} x 8B); the corruption tell
    ,output [15:0]   dbg_dw_addr_o    // data_addr_m_r (data-RAM write index)
    ,output [ 3:0]   dbg_dw_state_o   // state_q (5=STATE_WRITE,3=STATE_LOOKUP,6=STATE_REFILL...)
    ,output [ 1:0]   dbg_dw_lane_o    // active 64-bit lane = (SelHPTW?paddr:addr)[4:3]
    ,output [63:0]   dbg_dw_data_o    // store data being written (inport_data_m_q; line-fill data on REFILL)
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
`ifdef LDRET_ACKLATCH
else if (inport_ack_r)
`else
else if (inport_ack_o)
`endif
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
`ifdef DCACHE_B2B_STALL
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
    b2b_stalled_q     <= b2b_read_haz_w ? 1'b1 : (inport_accept_r ? 1'b0 : b2b_stalled_q);
end
`endif

`ifdef L2RD_SETTLE_STALL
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
    settle1_stalled_q <= settle1_haz_w ? 1'b1 : (inport_accept_r ? 1'b0 : settle1_stalled_q);
end
`endif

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
`ifdef DCACHE_B2B_STALL
        // Back-to-back read hit: insert exactly one bubble so the read-port index
        // is held (below) and does not transition on the consume cycle.
        else if (b2b_read_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_SETTLE_STALL
        // Unconditional read-row settling bubble (the robust generalisation of
        // the DCACHE_B2B_STALL hit-only/predicted-row trigger). De-assert accept
        // for exactly one cycle on any LOOKUP read whose real data-RAM row
        // transitions, so the new row settles in the BRAM tiles before consume.
        else if (settle1_haz_w)
            inport_accept_r = 1'b0;
`endif
        else
            inport_accept_r = 1'b1;
    end
end

assign inport_accept_o = inport_accept_r;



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
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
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
    // Write - hit, mark as dirty
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q))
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
  .addr0_i(tag_addr_x_r),
  .data0_o(tag0_data_out_m_w),

  // Write
  .addr1_i(tag_addr_m_r),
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
  .addr0_i(tag_addr_x_r),
  .data0_o(tag1_data_out_m_w),

  // Write
  .addr1_i(tag_addr_m_r),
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

`ifndef DCACHE_2WAY
l2_cache_tag_ram
u_tag2
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i(tag_addr_x_r),
  .data0_o(tag2_data_out_m_w),

  // Write
  .addr1_i(tag_addr_m_r),
  .data1_i(tag_data_in_m_r),
  .wr1_i(tag2_write_m_r)
);
`else
assign tag2_data_out_m_w = '0;  // DCACHE_2WAY: way2 dead (valid=0 -> never hits)
`endif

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

`ifndef DCACHE_2WAY
l2_cache_tag_ram
u_tag3
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i(tag_addr_x_r),
  .data0_o(tag3_data_out_m_w),

  // Write
  .addr1_i(tag_addr_m_r),
  .data1_i(tag_data_in_m_r),
  .wr1_i(tag3_write_m_r)
);
`else
assign tag3_data_out_m_w = '0;  // DCACHE_2WAY: way3 dead
`endif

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
localparam CACHE_DATA_ADDR_W = L2_CACHE_LINE_ADDR_W+L2_CACHE_LINE_SIZE_W-2;


reg [CACHE_DATA_ADDR_W-1:0] data_addr_x_r;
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
end


// Data RAM write enable (way 0)
reg [31:0] data0_write_m_r;
always @ *
begin
data0_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data0_write_m_r = (pmem_ack_w && replace_way_q == 0) ? 32'hFFFFFFFF : 32'b0;

else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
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

wire [255:0] data0_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{inport_data_m_q}};

l2_cache_data_ram
u_data0_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[63:0]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[127:64]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[191:128]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data0_data_out_m_w[255:192]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
    data1_write_m_r = (pmem_ack_w && replace_way_q == 1) ? 32'hFFFFFFFF : 32'b0;

else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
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


wire [255:0] data1_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{inport_data_m_q}};


//check this 
l2_cache_data_ram
u_data1_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),

  // Read
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[63:0]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[127:64]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[191:128]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data1_data_out_m_w[255:192]),

  // Write
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
    data2_write_m_r = (pmem_ack_w && replace_way_q == 2'd2) ? 32'hFFFFFFFF : 32'b0;

else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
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

wire [255:0] data2_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{inport_data_m_q}};

`ifndef DCACHE_2WAY
l2_cache_data_ram
u_data2_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[63:0]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[127:64]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[191:128]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data2_data_out_m_w[255:192]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
  .data1_i(data2_data_in_m_w[255:192]),
  .wr1_i(data2_write_m_r[31:24]),
  .data1_o()
);
`else
assign data2_data_out_m_w = '0;  // DCACHE_2WAY: way2 data RAM removed
`endif

// Data RAM write enable (way 3)
reg [31:0] data3_write_m_r;
always @ *
begin
data3_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data3_write_m_r = (pmem_ack_w && replace_way_q == 2'd3) ? 32'hFFFFFFFF : 32'b0;

else if (state_q == STATE_WRITE || state_q == STATE_LOOKUP)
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

wire [255:0] data3_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{inport_data_m_q}};

`ifndef DCACHE_2WAY
l2_cache_data_ram
u_data3_0
(
  .clk0_i(clk_i),
  .rst0_i(rst_i),
  .clk1_i(clk_i),
  .rst1_i(rst_i),
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[63:0]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[127:64]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[191:128]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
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
  .addr0_i(data_addr_x_r[CACHE_DATA_ADDR_W-1:3]),
  .data0_i(64'b0),
  .wr0_i(8'b0),
  .data0_o(data3_data_out_m_w[255:192]),
  .addr1_i(data_addr_m_r[CACHE_DATA_ADDR_W-1:3]),
  .data1_i(data3_data_in_m_w[255:192]),
  .wr1_i(data3_write_m_r[31:24]),
  .data1_o()
);
`else
assign data3_data_out_m_w = '0;  // DCACHE_2WAY: way3 data RAM removed
`endif

`ifdef STWCAP
    // STWCAP data-RAM write-port taps (pure combinational; capture in soc_top).
    // OR the 32-bit per-way write strobes so a write in ANY way is visible.
    // For a store hit, exactly one way's strobe is non-zero; for a refill the
    // replace-way's strobe is 0xFFFFFFFF. The byte-strobe pattern (which 2/4
    // bytes within the active 64-bit lane are enabled) is the silicon
    // store-corruption fingerprint: a duplicated/2-byte-shifted tail shows here.
    wire [31:0] stwcap_strb_or = data0_write_m_r | data1_write_m_r
                               | data2_write_m_r | data3_write_m_r;
    assign dbg_dw_we_o    = |stwcap_strb_or;
    assign dbg_dw_strb_o  = stwcap_strb_or;
    assign dbg_dw_addr_o  = {{(16-CACHE_DATA_ADDR_W){1'b0}}, data_addr_m_r};
    assign dbg_dw_state_o = state_q;
    assign dbg_dw_lane_o  = SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3];
    // Store data (low 64b lane). On a store this is inport_data_m_q replicated;
    // on a refill it is the line-fill data — distinguish via dbg_dw_state_o.
    assign dbg_dw_data_o  = (state_q == STATE_REFILL) ? pmem_read_data_w[63:0]
                                                      : inport_data_m_q;
`endif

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
`ifdef DCACHE_2WAY
    replace_way_q <= {1'b0, ~replace_way_q[0]};   // DCACHE_2WAY clean 2-way: cycle ways 0,1 only (NEVER dead 2,3 -> no dead-way fill/store wedge)
`else
    replace_way_q <= replace_way_q + 1;
`endif
else if (flushing_q && tag_dirty_any_m_w && !evict_way_w && state_q != STATE_FLUSH_ADDR)
`ifdef DCACHE_2WAY
    replace_way_q <= {1'b0, ~replace_way_q[0]};
`else
    replace_way_q <= replace_way_q + 1;
`endif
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
assign data_sel_q = inport_addr_m_q[4:3];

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

`ifdef LDRET_ACKLATCH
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
`ifdef HPTW_STALE_ACK_FIX
    // HPTW_STALE_ACK_FIX (2026-06-17): the +1-delayed EXTERNAL ack is for READ
    // hits ONLY. A STORE hit must NOT arm ack_dly_q, otherwise its +1 delayed ack
    // pulses on the NEXT cycle carrying the stale Read-First data_rd_q and can
    // coincide with a freshly-presented SelHPTW read (stale-acks-seen). A store's
    // ack is delivered same-cycle (combinationally) at the external port below, so
    // there is no lingering store-ack pulse to masquerade as a read's data ack.
    // See the external inport_ack_o assignment + the design note below.
    ack_dly_q <= inport_ack_r && inport_rd_m_q;
`else
    ack_dly_q <= inport_ack_r;
`endif
end

assign inport_data_rd_o  = data_rd_q;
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
`ifdef LDRET_ACKLATCH
`ifdef HPTW_STALE_ACK_FIX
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
`else
// External ack port is the +1 registered version (paired with data_rd_q). The
// internal combinational inport_ack_r is still used for the request-buffer and
// error_q clears so internal throughput stays 1/cycle. See LDRET_ACKLATCH block.
assign inport_ack_o = ack_dly_q;
`endif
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


endmodule
