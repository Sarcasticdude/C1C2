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
`ifdef HPTW_STORE_ORDER_FIX
    // HPTW_STORE_ORDER_FIX (Layer 1, 2026-06-20): L2-COMMIT-settled barrier. High
    // only when the cache has no store buffered/committing into the data RAM — i.e.
    // it is in STATE_LOOKUP with NO M-stage write pending (inport_wr_m_q==0). The
    // sfence.vma drain in data_path ANDs this with the LSU-queue-empty signal so a
    // fence cannot complete until the prior PTE store has actually settled into the
    // L2 data RAM (not merely left the LSU queue). All macro-off paths byte-identical.
    ,output          store_settled_o
`endif
`ifdef HPTW_NATIVE_INTACK
    // HPTW_NATIVE_INTACK (2026-06-22): expose the cache's DATA-COUPLED INTERNAL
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
`endif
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
`ifdef L2LKDBG
    // L2LKDBG (2026-06-21): STATE_LOOKUP accept/escape root-cause taps for the
    // SECOND silicon freeze ILA. The FIRST ILA proved state_q stuck at LOOKUP with
    // ack=0/read_active=0/selhptw=0 forever; it LACKED the accept + M-stage + escape-
    // arm signals, so it could not say WHY accept is pinned 0 and WHY L2LOOKUP_ESCAPE
    // never fired. These 11 bits are the exact stuck-gate observation. Pure
    // combinational views of existing nets — NO logic change; every macro-off path is
    // byte-identical. Packed into one bus to minimise port-threading churn; soc_top
    // feeds it straight to the ILA (plus dbg_dw_state for the 4-bit FSM state).
    //   [0]  inport_accept_o   — IS accept stuck 0?
    //   [1]  inport_rd_i       — core presenting a read request? (escape arm cond)
    //   [2]  |inport_wr_i      — core presenting a write request? (escape arm cond)
    //   [3]  inport_rd_m_q     — M-stage occupied by a read
    //   [4]  |inport_wr_m_q    — M-stage occupied by a write (WAR branch)
    //   [5]  tag_hit_any_m_w   — M-stage access HIT? (hit->ack, miss->refill, neither=puzzle)
    //   [6]  lookup_escape_w   — escape counter TRIPPED (forces accept=1)
    //   [7]  lookup_escape_cnt_q[4] — no-progress timer >=16 (armed/climbing; concrete FF
    //        bit, not (cnt!=0) which opt-folds to a driverless net)
    //   [8]  b2b_read_haz_w    — back-to-back read settle hazard
    //   [9]  settle1_haz_w     — row-transition settle bubble
    //   [10] settle2_haz_w     — hardened settle bubble
    ,output [10:0]   dbg_lk_o
`endif
`ifdef DIAG_MEM
    // DIAG_MEM (2026-06-19): L2 data-RAM STORAGE + READ-OUT observability for the
    // silicon high-word drop (0xffffffff_xxxxxxxx -> 0x00000000_xxxxxxxx). The L2
    // 64-bit read doubleword is physically assembled from 4 RAMB36 tiles (16b each,
    // see l2_cache_core_vipt.sv:315-322) whose clk-to-out can skew tile-to-tile on a
    // read-row transition. These taps capture, ONE cycle before the ILA samples (all
    // registered into a static flop in the DIAG_MEM block below), the combinational
    // read doubleword (the way+word mux output = data_r), the registered return the
    // core actually consumes (data_rd_q / inport_data_rd_o), and the last value
    // written to the data RAM — so the capture distinguishes (M storage) from
    // (R read-out/tile-skew) from (W write). Pure observation, no functional change;
    // every macro-off path is byte-identical. See DIAGMEM_ILA_2026_06_19.md.
    ,output [63:0]   dbg_m_rdata_o    // combinational read doubleword = data_r (way+word mux out). Tiles: [15:0],[31:16],[47:32],[63:48]
    ,output [63:0]   dbg_m_data_rd_o  // registered return = inport_data_rd_o (data_rd_q if LDRET_ACKLATCH else data_r) — what the core gets
    ,output [63:0]   dbg_m_wdata_o    // data being written into the data RAM (refill line-fill OR store lane), data0_data_in_m_w[63:0]
    ,output [13:0]   dbg_m_raddr_o    // BRAM read index data_addr_x_r (zero-extended to 14b)
    ,output [13:0]   dbg_m_waddr_o    // BRAM write index data_addr_m_r (zero-extended to 14b)
    ,output [ 7:0]   dbg_m_wbe_o      // per-byte write enable of the active 64-bit lane (OR of ways' lane strobe)
    ,output          dbg_m_re_o       // read active this cycle (inport_rd_m_q && STATE_LOOKUP-class lookup)
    ,output          dbg_m_we_o       // any-way any-byte data-RAM write this cycle
    ,output          dbg_m_ack_o      // external inport_ack_o (the consume-edge handshake)
    ,output          dbg_m_rd_rowtrans_o      // read row this cycle != read row last cycle (the suspected trigger condition)
    ,output [ 3:0]   dbg_m_data_rd_hi_o       // registered-return hi nibble {[63],[48],[40],[32]} (latch healed/dropped tell)
    ,output          dbg_m_rd_drop_o          // PRIMARY: read active && data_rd[63:32]==0 && data_rd[31]==1 (corruption signature)
    ,output          dbg_m_rd_rowtrans_drop_o // dbg_m_rd_drop && dbg_m_rd_rowtrans (drop coincident with a read-row transition)
    ,output [ 3:0]   dbg_m_wayhit_o           // one-hot way-select {tag3,tag2,tag1,tag0}_hit_m_w — disambiguates wrong-WAY (adjacent line, same set) from wrong-WORD/data
`endif
`ifdef DIAG_CONSUME
    // DIAG_CONSUME (2026-06-19): CYCLE-ALIGNED consume-path observability. The DET hunt
    // (DET_HIWORD_HUNT_2026_06_19.md) ELIMINATED the L2 BRAM read-row/tile-skew region;
    // the high-word drop (0xffffffff_xxxxxxxx -> 0x00000000_xxxxxxxx) is AFTER the BRAM
    // array read, in select/consume/forwarding logic. This single tap exposes STAGE 1 of
    // the 4-stage consume path: data_r = the combinational way+word mux output (raw cache
    // doubleword, before LDRET_ACKLATCH). data_path.sv aligns it (+2) to the ROB-capture
    // edge and computes the per-boundary high-word transition-drop flags. Pure
    // observation; macro-off is byte-identical. See DIAG_CONSUME_ILA_2026_06_19.md.
    ,output [63:0]   dbg_c_data_r_o   // STAGE 1: combinational way+word mux output (data_r), cycle T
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

`ifdef WBPROBE2
// WBPROBE2 — L2 core FSM state tap (no functional effect). Lets the ILA see
// STATE_EVICT(7)/STATE_EVICT_WAIT(8) during a dirty-line writeback stall.
(* mark_debug = "true" *) wire [3:0] wbdbg_l2_state = state_q;
`endif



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
`ifdef L2LOOKUP_ESCAPE
    // TARGETED HARDENING (L2LOOKUP_ESCAPE): a legit settle bubble is exactly ONE
    // cycle, so make the one-shot a STRICT 1-cycle pulse — set on the hazard, ALWAYS
    // cleared otherwise — instead of waiting on inport_accept_r. If the read row
    // keeps moving while accept is held (the silicon held-request-violation the ILA
    // proves), the accept-gated clear could stick; the strict pulse cannot, so the
    // hazard re-evaluates freshly each cycle and never pins accept permanently low.
    b2b_stalled_q     <= b2b_read_haz_w ? 1'b1 : 1'b0;
`else
    b2b_stalled_q     <= b2b_read_haz_w ? 1'b1 : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : b2b_stalled_q);
`endif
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
`ifdef L2LOOKUP_ESCAPE
    // TARGETED HARDENING (L2LOOKUP_ESCAPE): strict 1-cycle pulse (set on hazard,
    // always cleared otherwise) so a moving read row under held accept cannot pin
    // the one-shot — see the b2b_stalled_q hardening note above.
    settle1_stalled_q <= settle1_haz_w ? 1'b1 : 1'b0;
`else
    settle1_stalled_q <= settle1_haz_w ? 1'b1 : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : settle1_stalled_q);
`endif
end
`endif

`ifdef L2RD_SETTLE_STALL2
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
`ifdef L2LOOKUP_ESCAPE
    // TARGETED HARDENING (L2LOOKUP_ESCAPE): strict 1-cycle pulse — see the
    // b2b_stalled_q hardening note above.
    settle2_stalled_q    <= settle2_haz_w ? 1'b1 : 1'b0;
`else
    settle2_stalled_q    <= settle2_haz_w ? 1'b1 : ((inport_accept_r || (state_q != STATE_LOOKUP)) ? 1'b0 : settle2_stalled_q);
`endif
end
`endif

`ifdef L2RD_WORDSEL_STALL
//-----------------------------------------------------------------
// L2RD_WORDSEL_STALL (2026-07-21): SAME-ROW word-select settle bubble.
//
// ROOT CAUSE (the residual "one doubleword within a back-to-back ld burst reads
// back 0"; silicon: ld a4,112(sp) lane[4:3]=2 OK, next ld a5,120(sp) lane[4:3]=3
// = 0, both in the SAME 32-byte L2 line). Every existing read-settle guard
// (DCACHE_B2B_STALL / L2RD_SETTLE_STALL / L2RD_SETTLE_STALL2 / L2RD_SETTLE_ROWHOLD)
// triggers ONLY on a data-RAM ROW transition (data_addr_x_r[..:3] changing). Two
// back-to-back reads to consecutive doublewords of the SAME line do NOT transition
// the row — addr0_i is static — so NONE of them insert a bubble. The only thing
// that changes is the 64-bit word-select data_sel_q (= inport_addr_m_q[4:3], the
// 4:1 mux 256b -> 64b at l2_cache_core_vipt read-data mux). On silicon that live
// 4:1 word-mux re-select is captured into data_rd_q (LDRET_ACKLATCH) on the
// consume edge before the far lane ([255:192], lane 3) has fully settled ->
// whole-doubleword tear (observed as 0). The coverage monitor tb_l2_samelane_burst
// counts 3000 such consumed same-row word-select transitions with NO bubble, in
// BOTH the deployed bitstream define set AND the sim mirror (+L2_RDSEL_TXNALIGN
// +L2RD_SETTLE_STALL2) -> the hazard is UNCOVERED everywhere.
//
// THE FIX: mirror DCACHE_B2B_STALL, but trigger on a SAME-ROW word-select
// transition instead of a row transition. When a back-to-back read is presented
// whose data-RAM row equals the row driven last cycle but whose word index
// data_addr_x_r[2:1] differs, de-assert inport_accept_o for exactly ONE cycle.
// During the bubble the X-stage request is held (default data_addr_x_r=NextSet),
// so the word-select stays put and the 4:1 mux -> data_r cone gets a full settled
// cycle before the consume edge. Strict one-shot (wsel_stalled_q) -> at most one
// extra cycle per word-select step, no deadlock. Row transitions are still handled
// by the existing row guards (this fires only when the row is STATIC). Composes
// with L2RD_SETTLE_ROWHOLD (the row is already pinned; this adds the word settle).
// MACRO-OFF: byte-identical (all logic `ifdef-gated).
//-----------------------------------------------------------------
reg                              wsel_stalled_q;
reg  [1:0]                       wsel_prevword_q;   // read-port word index last cycle
reg  [CACHE_DATA_ADDR_W-1-3:0]   wsel_prevrow_q;    // read-port row last cycle
reg                              wsel_prevvld_q;    // a read drove the port last cycle
wire [CACHE_DATA_ADDR_W-1-3:0]   wsel_xrow_w  = data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
wire [1:0]                       wsel_xword_w = data_addr_x_r[2:1];
// SAME-ROW word-select transition on a back-to-back LOOKUP read (the row guards do
// NOT fire because the row is unchanged). One-shot.
wire wsel_haz_w = (state_q == STATE_LOOKUP) && inport_rd_i
                  && wsel_prevvld_q
                  && (wsel_xrow_w  == wsel_prevrow_q)   // row STATIC (row-stalls silent)
                  && (wsel_xword_w != wsel_prevword_q)  // word index transitions
                  && !wsel_stalled_q;
always @ (posedge clk_i)
if (rst_i)
begin
    wsel_stalled_q  <= 1'b0;
    wsel_prevword_q <= 2'b0;
    wsel_prevrow_q  <= {(CACHE_DATA_ADDR_W-3){1'b0}};
    wsel_prevvld_q  <= 1'b0;
end
else
begin
    wsel_prevword_q <= data_addr_x_r[2:1];
    wsel_prevrow_q  <= data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
    wsel_prevvld_q  <= (state_q == STATE_LOOKUP);
    // STRICT one-shot: set on the hazard cycle, ALWAYS cleared the next cycle. Do NOT
    // gate the clear on inport_accept_r. wsel_stalled_q feeds settle_bubble_active_w
    // (~line 702), which under L2RD_SETTLE_ROWHOLD / L2RD_SWAP_DEFER can hold
    // inport_accept_r LOW (swapdefer_defer_w / the ROWHOLD-forced re-miss). An
    // accept-gated clear (`... inport_accept_r ? 0 : wsel_stalled_q`) therefore lets the
    // stall gate its OWN release: the bubble drives accept low, so the clear term never
    // fires, so the bubble never lifts -> the demanded LOOKUP read is never accepted into
    // the M-stage and never acks. That is the silicon deadlock (core hangs forever on
    // `ld sN,off(tp)` in _save_context, settle stall stuck). A strict 1-cycle pulse cannot
    // stick: wsel_haz_w carries `&& !wsel_stalled_q`, so the cycle after the pulse sets,
    // wsel_haz_w is forced 0 and the flop clears unconditionally -> EXACTLY one settle
    // bubble is inserted, then accept ALWAYS re-asserts. Mirrors the DCACHE_B2B_STALL /
    // L2RD_SETTLE_STALL strict pulse (their L2LOOKUP_ESCAPE clear branch, ~lines 405/500).
    wsel_stalled_q  <= wsel_haz_w ? 1'b1 : 1'b0;
end
`endif

`ifdef L2RD_SETTLE_ROWHOLD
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
`ifdef L2RD_SWAP_DEFER
// L2RD_SWAP_DEFER (2026-07-18): re-settle defer state (declared here so
// swapdefer_active_q can be OR'd into settle_bubble_active_w below; the mechanism
// is documented at its always block further down).
reg [CACHE_DATA_ADDR_W-1:0] settle_holdrow_prev_q; // pinned row LAST cycle (settle detect)
reg        swapdefer_active_q;   // an extended re-settle bubble is being held
reg        swapdefer_repinned_q; // the pin was re-pointed to a new row LAST cycle
reg  [2:0] swapdefer_cnt_q;      // consecutive-defer budget (anti-deadlock)
`endif
// Any settle/B2B one-shot bubble currently inserted (accept de-asserted).
wire settle_bubble_active_w = 1'b0
`ifdef DCACHE_B2B_STALL
                            || b2b_stalled_q
`endif
`ifdef L2RD_SETTLE_STALL
                            || settle1_stalled_q
`endif
`ifdef L2RD_SETTLE_STALL2
                            || settle2_stalled_q
`endif
`ifdef L2RD_WORDSEL_STALL
                            || wsel_stalled_q
`endif
`ifdef L2RD_SWAP_DEFER
                            || swapdefer_active_q
`endif
                            ;
// The cycle a hazard FIRST fires: data_addr_x_r still holds the target (new) row
// on the live X-stage, so capture it as the row to pin across the coming bubble.
wire settle_haz_any_w = 1'b0
`ifdef DCACHE_B2B_STALL
                      || b2b_read_haz_w
`endif
`ifdef L2RD_SETTLE_STALL
                      || settle1_haz_w
`endif
`ifdef L2RD_SETTLE_STALL2
                      || settle2_haz_w
`endif
                      ;
`ifdef L2RD_SWAP_DEFER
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
`endif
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
`ifdef L2RD_SWAP_DEFER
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
`endif
else if (!settle_bubble_active_w)
    settle_holdvld_q <= 1'b0;
`endif

`ifdef L2RD_SWAP_DEFER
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
`ifdef L2SWAPDEFER_MISS_ON_ESCAPE
// L2SWAPDEFER_MISS_ON_ESCAPE (2026-07-21): budget-exhaustion escape hardening.
// When the swap-defer budget (SWAPDEFER_MAX) is spent while the live demanded row
// STILL diverges from the pinned settle-target row (swapdefer_livemiss_w), the
// baseline releases the defer and FORCES accept -> the M-stage op can be acked off
// the PINNED (wrong/adjacent) row = the residual whole-word/adjacent torn load.
// Instead of committing pinned-row data, treat that op as a MISS: suppress the
// LOOKUP hit-ack (inport_ack_r) and force the miss->REFILL transition so the CORRECT
// line (inport_paddr_m_q) is re-fetched and installed. The refill writes the true
// M-stage set (NOT the pin; ROWHOLD/tag-ROWHOLD are inactive outside STATE_LOOKUP),
// so the next lookup of that op hits clean -> no livelock (each escape makes forward
// progress via a real refill; swapdefer_cnt_q + the bubble reset on leaving
// STATE_LOOKUP). Consumed ONLY inside the existing M-stage predicates
// ((inport_rd_m_q||inport_wr_m_q) & ...), so it can never force a miss when there is
// no M-stage op to refill. Macro-off: byte-identical (all three consumer sites are
// `ifdef-gated; this wire is not referenced when the macro is undefined).
wire swapdefer_escape_miss_w = swapdefer_livemiss_w && !swapdefer_budget_w;
`endif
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
`endif

`ifndef L2RD_SWAP_DEFER
`ifdef L2SWAPDEFER_MISS_ON_ESCAPE
// No swap-defer machinery compiled -> no pinned-row hazard exists -> escape-miss is
// inert. Provide the wire so the `ifdef-gated consumer sites still elaborate.
wire swapdefer_escape_miss_w = 1'b0;
`endif
`endif

`ifdef L2RD_WAYSEL_STALL
//-----------------------------------------------------------------
// L2RD_WAYSEL_STALL (2026-07-21): SAME-SET / DIFFERENT-WAY read-return settle.
//
// ROOT CAUSE (the residual read-return tear that survives L2RD_WORDSEL_STALL and
// every ROW-based guard). Two back-to-back L2-hit reads to addresses that ALIAS in
// the same set index (addr[11:5]) but carry DIFFERENT tags (addr[31:12]) are
// resident in DIFFERENT WAYS of the same set. Their data-RAM read row
// (data_addr_x_r[..:3] = set index) is IDENTICAL and their word-select
// (data_addr_x_r[2:1] = addr[4:3]) is IDENTICAL, so NEITHER the row guards
// (DCACHE_B2B_STALL / L2RD_SETTLE_STALL{,2} / L2RD_SETTLE_ROWHOLD / L2RD_SWAP_DEFER)
// NOR L2RD_WORDSEL_STALL insert a bubble — data_addr_x_r is completely static. The
// ONLY thing that changes on the consume edge is the 4:1 WAY mux select
// (tagN_hit_m_w one-hot -> data_wide_r, ~2315), a 256-bit re-route feeding the word
// mux -> data_r -> data_rd_q. On silicon that live way-mux transition is captured
// into data_rd_q (LDRET_ACKLATCH) before the newly-selected way's far RAMB tiles
// settle -> the SAME whole-doubleword / high-word tear class as the word-select
// hazard, on the way-select axis. tb_l2_wayset_burst counts 6000 such consumed
// same-set way transitions with NO bubble in the FULL silicon define set (ROWHOLD +
// SWAP_DEFER + WORDSEL + WB2B + row stalls) -> the hazard is UNCOVERED everywhere.
//
// WHY THE WORDSEL MECHANISM DOES NOT COVER IT. L2RD_WORDSEL_STALL settles the WORD
// select by de-asserting accept and HOLDING the X-stage read address stable, because
// data_sel_q (under L2_RDSEL_TXNALIGN) is a registered function of data_addr_x_r
// (X-stage). The WAY select tagN_hit_m_w is instead a function of the M-STAGE request
// (inport_paddr_m_q vs the registered tag-RAM read) — it is valid only while the
// demanding op is in the M-stage, i.e. exactly ONE cycle before it acks and clears.
// Holding the X-stage does NOT give the way select a second settled cycle. The only
// way to settle it is to hold the demanding op in the M-stage for one EXTRA cycle.
//
// THE FIX (M-stage hold + row pin). On a back-to-back same-set different-way read
// hit, for exactly ONE cycle: (1) suppress the internal read-hit ack (inport_ack_r,
// ~2295) so the request buffer does NOT clear (~278) -> the op is HELD in the
// M-stage; (2) de-assert inport_accept_o (accept chain) so no following request
// overwrites the held M-stage op; and (3) PIN the BRAM read row data_addr_x_r to the
// held op's M-stage row (data_addr_m_r) so addr0_i keeps reading the held op's set
// even if the (unaccepted) X-stage request targets a different set. On the following
// cycle the op is still in the M-stage with its way select stable for a full second
// cycle and the way mux fully settled -> inport_ack_r asserts, data_rd_q latches the
// settled doubleword, buffer clears, op advances. All three of (1)(2)(3) are needed:
// without (3) the held op would consume the (unaccepted) X-stage request's row and
// read the WRONG line (a functional error, caught by tb_l2_wayset_burst's mixed
// different-set scenario in zero-delay sim), so the pin is mandatory, not defensive.
//
// STRICT ONE-SHOT / NO DEADLOCK. wayset_haz_w carries `&& !wayset_stalled_q`, so the
// cycle after the bubble sets, the haz is forced 0 and the flop clears
// UNCONDITIONALLY (never accept-gated) -> exactly one extra cycle per way transition,
// ack + accept ALWAYS re-assert next cycle. Mirrors the L2RD_WORDSEL_STALL strict
// pulse (~654). Fires ONLY when no other settle bubble is active
// (`&& !settle_bubble_active_w`): a row/word bubble already holds the M-stage op an
// extra cycle, which settles the way select as a free side effect, so composing is
// automatic and non-overlapping. READ hits only (a store returns no read data).
// MACRO-OFF: byte-identical (all logic + the accept else-if + the ack-suppress + the
// data_addr_x_r pin are `ifdef-gated).
//-----------------------------------------------------------------
reg  [3:0] wayset_prevwayhot_q;  // hitting way (one-hot) of the last real consume
reg  [6:0] wayset_prevset_q;     // M-stage set index of the last real consume
reg        wayset_prevackr_q;    // last cycle was a real consume (inport_ack_r)
reg        wayset_stalled_q;     // one-shot: a way-settle bubble is being held
wire [3:0] wayset_curwayhot_w = {tag3_hit_m_w, tag2_hit_m_w, tag1_hit_m_w, tag0_hit_m_w};
wire [6:0] wayset_curset_w    =
      SelHPTW_m_q ? inport_paddr_m_q[L2_CACHE_TAG_REQ_LINE_H:L2_CACHE_TAG_REQ_LINE_L]
                  : inport_addr_m_q [L2_CACHE_TAG_REQ_LINE_H:L2_CACHE_TAG_REQ_LINE_L];
// "another settle bubble is already active" — the SAME terms as settle_bubble_active_w
// (~l.704), rebuilt here with ifdef-guards because settle_bubble_active_w is declared
// INSIDE `ifdef L2RD_SETTLE_ROWHOLD (which is ON in the silicon bitstream but OFF in the
// riscv-dv mirror filelist), and this WAYSEL block sits OUTSIDE that ifdef so it must
// compile in BOTH. Each term is guarded by its own macro (identical to l.704-719), so
// this reference exists exactly when its stall reg does. KEEP IN SYNC with l.704.
wire wayset_other_bubble_w = 1'b0
`ifdef DCACHE_B2B_STALL
                           || b2b_stalled_q
`endif
`ifdef L2RD_SETTLE_STALL
                           || settle1_stalled_q
`endif
`ifdef L2RD_SETTLE_STALL2
                           || settle2_stalled_q
`endif
`ifdef L2RD_WORDSEL_STALL
                           || wsel_stalled_q
`endif
`ifdef L2RD_SWAP_DEFER
                           || swapdefer_active_q
`endif
                           ;
// Back-to-back READ hit whose hitting WAY differs from the previous consume while the
// SET (data-RAM read row) is STATIC -> a live 4:1 way-mux transition consumed with no
// bubble. Strict one-shot; fire only when no other settle bubble is already active (an
// active bubble already holds the M-stage op an extra cycle, settling the way select
// for free, so the way-haz must not double-fire).
wire wayset_haz_w = (state_q == STATE_LOOKUP)
                  && inport_rd_m_q && (inport_wr_m_q == 8'b0)
                  && tag_hit_any_m_w
                  && wayset_prevackr_q
                  && (wayset_curset_w    == wayset_prevset_q)
                  && (wayset_curwayhot_w != wayset_prevwayhot_q)
                  && !wayset_stalled_q
                  && !wayset_other_bubble_w;
always @ (posedge clk_i)
if (rst_i)
begin
    wayset_prevwayhot_q <= 4'b0;
    wayset_prevset_q    <= 7'b0;
    wayset_prevackr_q   <= 1'b0;
    wayset_stalled_q    <= 1'b0;
end
else
begin
    // Track the way/set of the last REAL consume (inport_ack_r). The suppressed
    // bubble cycle has inport_ack_r=0, so it never overwrites the reference.
    if (inport_ack_r)
    begin
        wayset_prevwayhot_q <= wayset_curwayhot_w;
        wayset_prevset_q    <= wayset_curset_w;
    end
    wayset_prevackr_q <= inport_ack_r;
    // STRICT one-shot: set on the hazard cycle, ALWAYS cleared next cycle (never
    // accept-gated) -> exactly one bubble, guaranteed release. See note above.
    wayset_stalled_q <= wayset_haz_w ? 1'b1 : 1'b0;
end
`endif

`ifdef L2RD_UNIFIED_SETTLE
//-----------------------------------------------------------------
// L2RD_UNIFIED_SETTLE (2026-07-21): ONE structural read-return settle discipline that
// SUBSUMES L2RD_WORDSEL_STALL + L2RD_WAYSEL_STALL and covers EVERY read-return
// transition class at once — same-row word-select, way-select, row, refill-first-read,
// and HPTW/core index-select toggle — with a single mechanism instead of N per-
// transition special cases.
//
// PRINCIPLE. A read-return doubleword must never be consumed before its full
// combinational assembly cone has settled: the 4-tile 256-bit BRAM read (each
// l2_cache_data_ram = 4 RAMB36 tiles, tile-skew on a read-ADDRESS change) -> the 4:1
// WAY mux (tagN_hit_m_w one-hot, ~2315) -> the 4:1 WORD mux (data_sel_q) -> data_r ->
// data_rd_q (LDRET_ACKLATCH). That cone is re-indexed mid-flight whenever ANY of its
// inputs changes cycle-to-cycle: the BRAM row (data_addr_x_r[..:3]), the word index
// (data_addr_x_r[2:1] -> data_sel_q), the hitting way (tagN_hit_m_w, an M-stage-late
// function of inport_paddr_m_q + the registered tag RAM), or the SelHPTW index select.
// Rather than detect+bubble each of those transitions separately, this macro makes the
// consumed op's ENTIRE request (row + word + way + SelHPTW) provably STABLE for one full
// cycle before the latch, by holding EVERY read hit in the M-stage for one extra cycle:
//
//   - suppress the internal read-hit ack (inport_ack_r) for one cycle -> the request
//     buffer does NOT clear (~278), so the op is HELD in the M-stage;
//   - de-assert inport_accept_o (accept chain) -> no following request overwrites it;
//   - PIN both the data-RAM read row (data_addr_x_r <= data_addr_m_r) and the tag-RAM
//     read index to the held op's OWN M-stage set, so the BRAM + tag read the SAME
//     row/set for the whole 2-cycle window (the 4-tile assembly + tag output settle and
//     cannot slide onto the following request's set = the adjacent-line torn read).
//   On the SECOND cycle the op is still in the M-stage with row+word+way+SelHPTW all
//   stable for a full settled cycle, the mux cone fully assembled -> inport_ack_r
//   asserts, data_rd_q latches the settled doubleword, the buffer clears, the op
//   advances. Because the M-stage op is held, its word (inport_addr_m_q[4:3] /
//   data_sel_txnalign_q from the pinned data_addr_x_r[2:1]), way (tag compare of the
//   held inport_paddr_m_q), and SelHPTW_m_q are ALL constant across the window -> every
//   transition class is covered by construction, no per-class predictor needed.
//
// STRICT ONE-SHOT / NO DEADLOCK. usettle_haz_w carries `&& !usettle_stalled_q`, so the
// cycle after the bubble sets, the haz is forced 0 and the flop clears UNCONDITIONALLY
// (never accept-gated -- the mistake that self-gated the first wordsel attempt). Exactly
// one extra cycle per read hit; ack + accept ALWAYS re-assert next cycle. READ hits only
// (a store returns no read data; the give-up/miss paths need tag_hit=0 and are untouched).
// Throughput becomes 1 read / 2 cycles (DEBUG_FIRST: extra read latency is acceptable;
// correctness/completeness first). Composes harmlessly with the per-transition stalls
// (WORDSEL/WAYSEL/row): if any also fires it is the same idempotent hold, and each is an
// independent self-releasing one-shot, so at worst a couple extra bubbles, never a wedge.
// MACRO-OFF: byte-identical (all logic + the accept else-if + the ack-suppress + the two
// index pins are `ifdef-gated).
//-----------------------------------------------------------------
reg usettle_stalled_q;   // one-shot: a unified read-return settle bubble is being held
// EVERY read hit that would consume in STATE_LOOKUP -> hold it one extra settled cycle.
wire usettle_haz_w = (state_q == STATE_LOOKUP)
                   && inport_rd_m_q && (inport_wr_m_q == 8'b0)
                   && tag_hit_any_m_w
                   && !usettle_stalled_q;
always @ (posedge clk_i)
if (rst_i)
    usettle_stalled_q <= 1'b0;
else
    // STRICT one-shot: set on the hazard cycle, ALWAYS cleared next cycle. usettle_haz_w
    // carries !usettle_stalled_q so it is exactly a 1-cycle pulse -> guaranteed release,
    // never accept-gated, no deadlock. Mirrors the L2RD_WORDSEL_STALL strict pulse.
    usettle_stalled_q <= usettle_haz_w ? 1'b1 : 1'b0;
`endif

`ifdef L2_BRAM_OUTREG
//-----------------------------------------------------------------
// L2_BRAM_OUTREG read-latency thread (2026-07-28)
//
// The data RAM's BRAM output register (l2_cache_data_ram.sv L2_BRAM_OUTREG) adds
// +1 read latency on PORT0: the fully-selected doubleword the core consumes is
// available one cycle LATER than at the plain 1-cycle read. Rather than shift the
// external ack (which would decouple it from the internal read-hit and break the
// consume-edge handshake the unit TBs key off), absorb the +1 as a strict ONE-SHOT
// read-hit BUBBLE — identical discipline to L2RD_UNIFIED_SETTLE: on every read hit
// suppress accept + the internal read-hit ack (inport_ack_r) for exactly one cycle
// and PIN the data/tag read row to the held op's own M-stage row, so the +1 BRAM
// output register produces this op's data (and the registered word-select
// data_sel_txnalign_q stays on the held op) before data_rd_q latches on the
// following (released) cycle. Because the extra latency is taken as a bubble BEFORE
// the internal hit, the internal-hit -> external-ack (+1 LDRET) relationship the
// core and TBs rely on is UNCHANGED; only read throughput drops to 1/2-cycle.
//
// STRICT ONE-SHOT / NO DEADLOCK: outreg_haz_w carries `&& !outreg_stalled_q`, so it
// is exactly a 1-cycle pulse -> the ack/accept ALWAYS re-assert the next cycle,
// never accept-gated. READ hits only (store-hit ack + miss/refill/give-up paths are
// untouched). MACRO-OFF: byte-identical (the flop, the accept else-if, the ack
// suppress, and the two index pins are all `ifdef L2_BRAM_OUTREG`-gated).
//-----------------------------------------------------------------
reg outreg_stalled_q;   // one-shot: a BRAM-output-register read-latency bubble is held
wire outreg_haz_w = (state_q == STATE_LOOKUP)
                  && inport_rd_m_q && (inport_wr_m_q == 8'b0)
                  && tag_hit_any_m_w
                  && !outreg_stalled_q;
always @ (posedge clk_i)
if (rst_i)
    outreg_stalled_q <= 1'b0;
else
    outreg_stalled_q <= outreg_haz_w ? 1'b1 : 1'b0;
`endif

`ifdef L2RD_DUALREAD_CHECK
//-----------------------------------------------------------------
// L2RD_DUALREAD_CHECK (2026-07-28): runtime DOUBLE-READ + COMPARE + RETRY for the
// physical L2 read-out upper-doubleword tear (Problem A). Alternative to DOA_REG /
// L2_BRAM_OUTREG: it keeps the BASELINE read-return hold (+0.782 ns, the config that
// boots into Linux) — it adds NO BRAM output register, so it does NOT introduce the
// DOA_REG read-return-hold degradation (Problem B). Instead it catches a torn read at
// RUNTIME and retries.
//
// MECHANISM. On a demand read hit, HOLD the op in the M-stage (suppress inport_ack_r
// + de-assert accept + pin row/set/way/word — the exact L2RD_UPPER_DBLSETTLE hold
// discipline) and re-read the pinned, non-transitioning row on consecutive cycles,
// COMPARING the fully way+word-muxed doubleword (data_r) cycle-to-cycle. Because the
// row/way/word are pinned, EVERY sample is of the SAME row, so any DIFFERENCE between
// two consecutive samples is a TORN read (the 4-tile read-out cone is physically
// unstable this cycle). data_rd_q latches (and the ack fires) ONLY when two consecutive
// samples AGREE — i.e. the read-out has settled to a stable, self-consistent value. A
// transient (non-deterministic) tear on any one sample disagrees with its neighbours
// and is skipped; the consumed value is the settled one.
//
// CAVEAT (honest, per the coordinator): if a tear were fully DETERMINISTIC — both reads
// torn to the IDENTICAL wrong value — the two samples would agree and the torn value
// would be consumed. ALL silicon evidence says the tear is RARE / NON-DETERMINISTIC (a
// torn read differs from a clean re-read), so compare+retry catches it. This is added
// robustness, not a proof.
//
// BOUNDED / NO DEADLOCK. dualrd_cnt_q caps the hold at DUALRD_MAX cycles; at the cap
// haz de-asserts and the op consumes UNCONDITIONALLY (fail-safe). HPTW (PTE) reads use
// a FIXED single settle cycle (NO compare loop) — holding a PTE read multiple cycles
// desyncs the page-table walker's native-ack timing (the same reason L2RD_UPPER_DBLSETTLE
// caps HPTW at 1). READ hits only (miss/store/give-up paths untouched). Composes with
// the baseline per-transition settle stalls (its two index pins are placed LAST so the
// held op's row/set win). MACRO-OFF: byte-identical (every block is `ifdef-gated).
// LATENCY: +1 cycle on a clean read (the mandatory second sample), up to +DUALRD_MAX on
// a persistently-torn one (DEBUG_FIRST: extra read latency acceptable).
//-----------------------------------------------------------------
localparam [2:0] DUALRD_MAX = 3'd5;   // hold cap (anti-deadlock fail-safe)
reg [63:0] dualrd_prev_q;             // previous cycle's data_r sample (same pinned row)
reg        dualrd_have_q;             // a prior same-row sample exists for the held op
reg [2:0]  dualrd_cnt_q;              // cycles the current read hit has been held
initial begin dualrd_prev_q = 64'b0; dualrd_have_q = 1'b0; dualrd_cnt_q = 3'b0; end
// A demand/PTE read hit sitting in the M-stage awaiting consume (read, no write, tag hit).
wire dualrd_rdhit_w = (state_q == STATE_LOOKUP)
                    && inport_rd_m_q && (inport_wr_m_q == 8'b0)
                    && tag_hit_any_m_w;
wire dualrd_hptw_w  = SelHPTW_m_q;    // PTE fetch feeding the HPTW -> fixed 1-cycle hold
// dualrd_agree_w / dualrd_haz_w read data_r, so they are ASSIGNED after the data_r mux
// (below); declared here so the accept/pin/ack sites can reference them (VCS single-pass
// needs the declaration before first use).
wire dualrd_agree_w;
wire dualrd_haz_w;
`endif

`ifdef L2RD_UPPER_DBLSETTLE
//-----------------------------------------------------------------
// L2RD_UPPER_DBLSETTLE (2026-07-22): the most aggressive read-return settle lever —
// a SECOND (and, when =2, a THIRD) registered settle cycle for the physically-far
// upper-word L2 data-BRAM tiles.
//
// MOTIVATION. The deployed read-settle set (LDRET_ACKLATCH + DCACHE_B2B_STALL +
// L2RD_SETTLE_STALL{,2} + L2RD_SETTLE_ROWHOLD + L2RD_SWAP_DEFER) gives a read-row
// transition exactly ONE settled cycle before consume. Silicon ILA still measures
// the L2 read-return UPPER doubleword (dbg_w_ld_cache[63:32]) torn/zero at the
// data_rd_q capture while the lower word is correct: each l2_cache_data_ram maps to
// 4 RAMB36 tiles whose CLK-to-OUT skews, and the far (high) tiles of a newly-read row
// can still be slewing after a SINGLE settle cycle in a marginal post-route cone.
// This macro is the physical last lever: give the read-return cone (4-tile BRAM read
// -> 4:1 WAY mux -> 4:1 WORD mux -> data_r -> data_rd_q) N (= `L2RD_UPPER_DBLSETTLE,
// build default 1) ADDITIONAL fully-settled cycles by HOLDING the read hit in the
// M-stage for N extra cycles with row + word + way + SelHPTW all pinned, so data_rd_q
// latches only after the far tiles have had a TRUE +N-cycle read latency to settle.
// It is NOT merely another one-cycle stall (the shipped per-transition stalls already
// give one cycle): the down-counter delivers a genuine multi-cycle hold = a real
// added read latency, and it fires on EVERY read hit, not only on a detected
// transition, so no uncovered access pattern can slip a moving upper tile onto the
// consume edge.
//
// MECHANISM (identical discipline to L2RD_UNIFIED_SETTLE but N-deep instead of a
// strict one-shot):
//   - dblsettle_held_q counts how many cycles the CURRENT M-stage read hit has been
//     held so far. While held_q < HOLD the op is HELD: suppress the internal read-hit
//     ack (inport_ack_r) so the request buffer (~278, keyed on inport_ack_r) does NOT
//     clear -> the op stays in the M-stage; de-assert inport_accept_o so no following
//     request overwrites it; and PIN both the data-RAM read row (data_addr_x_r <=
//     data_addr_m_r) and the tag read index to the held op's OWN M-stage set so the
//     4-tile assembly + tag output settle on the SAME row/set for the whole window.
//   - When held_q reaches HOLD the hold releases: row/word/way/SelHPTW have been
//     stable for HOLD full settled cycles, the mux cone fully assembled -> inport_ack_r
//     asserts, data_rd_q latches the settled doubleword, the buffer clears, the op
//     advances, and held_q resets to 0 for the next op.
//
// TRUE +N READ LATENCY, NO STALE CONSUME. The ack (hence the buffer clear and the
// downstream dummy_ack / LSU-complete / ROB-capture chain, already shifted +1 by
// LDRET_ACKLATCH) is withheld until the FINAL settled cycle, so the consumer never
// samples an intermediate half-settled data_r — it only ever sees the value data_rd_q
// latched after HOLD settled cycles. Each read simply takes HOLD extra cycles; no read
// is lost or duplicated (the op is held IN PLACE, not re-issued).
//
// STRICT / NO DEADLOCK. held_q advances deterministically 0..HOLD off the LATCHED
// M-stage signals (inport_rd_m_q / tag_hit_any_m_w stay stable while the op is held),
// NOT off accept, so release is guaranteed regardless of any per-transition stall
// holding accept low. READ hits only (tag_hit_any_m_w && inport_rd_m_q && no write) ->
// the give-up / miss / store paths are untouched. Composes with the per-transition
// stalls (its two index pins are placed LAST so the held op's own row/set win; the
// stalls' accept de-assertion is redundant while this hold is active). Throughput
// becomes 1 read / (HOLD+1) cycles (DEBUG_FIRST: extra read latency acceptable;
// correctness first). MACRO-OFF: byte-identical (all logic + the accept else-if + the
// ack-suppress + the two index pins are `ifdef-gated). HOLD=0 also degenerates to the
// off behaviour (haz never asserts).
//-----------------------------------------------------------------
localparam [3:0] DBLSETTLE_HOLD = `L2RD_UPPER_DBLSETTLE;  // extra settled cycles (build =1, sweep =2)
reg [3:0] dblsettle_held_q;   // cycles the current M-stage read hit has been held
// A read hit sitting in the M-stage awaiting consume (read, no write, tag hit).
wire dblsettle_rdhit_w = (state_q == STATE_LOOKUP)
                       && inport_rd_m_q && (inport_wr_m_q == 8'b0)
                       && tag_hit_any_m_w;
// HPTW-READ HOLD CAP (2026-07-22): a held read hit whose buffered mode is SelHPTW is a
// PTE fetch feeding the page-table walker. Holding a PTE read for N>=2 cycles desyncs the
// walker's native-ack / translation timing (riscv-dv mmu_stress: HOLD=1 clean 70/70, but
// HOLD=2 mistranslated -> demand loads returned wrong bytes, 66/70). A 1-cycle PTE-read
// hold is proven safe (the whole =1 build), so CAP the HPTW-read hold at 1 while demand
// (non-HPTW) loads still get the full N settled cycles — the demand load-return upper word
// is exactly the path we are settling; PTE reads keep the LDRET latch + the per-transition
// row/settle stalls + one dblsettle cycle. SelHPTW_m_q is the buffered mode, stable while
// the op is held (buffer does not clear until consume) so the target cannot change mid-hold.
wire [3:0] dblsettle_target_w = (SelHPTW_m_q && (DBLSETTLE_HOLD > 4'd1)) ? 4'd1 : DBLSETTLE_HOLD;
// Still owe settled cycles for this hit -> HOLD it (suppress ack + accept, pin row/set).
wire dblsettle_haz_w   = dblsettle_rdhit_w && (dblsettle_held_q < dblsettle_target_w);
always @ (posedge clk_i)
if (rst_i)
    dblsettle_held_q <= 4'b0;
else if (dblsettle_rdhit_w)
    // While owed cycles remain, count up (op held). On the cycle the count reaches the
    // (mode-capped) target, haz=0 -> the op acks/consumes THIS cycle, so reset for the next op.
    dblsettle_held_q <= (dblsettle_held_q < dblsettle_target_w) ? (dblsettle_held_q + 4'b1)
                                                            : 4'b0;
else
    // No read hit in the M-stage (miss / refill / store / idle) -> reset.
    dblsettle_held_q <= 4'b0;
`endif

`ifdef L2RD_CAPHOLD
//-----------------------------------------------------------------
// L2RD_CAPHOLD (2026-07-27): PROOF-BACKED read-out CAPTURE-hold — the fix the whole
// ILA effort justified. The c7 silicon capture (die-PC-triggered read-out ILA) PROVED
// the residual whole-wrong-DW load tear is a CAPTURE-vs-ADDRESS-MOVE race: at the
// data_rd_q latch edge (inport_ack_r cycle) the BRAM read-port index data_addr_x_r has
// ALREADY moved to the NEXT request's row (every prior settle pin is gated on its
// *_haz_w, which is 0 on the ack/release cycle), so the registered way/word-mux output —
// physically slewing toward the next-request line — is latched, delivering a NEIGHBORING-
// INDEX doubleword. Direct evidence: a stack-restore read of index 0x02be returned
// 0x02bc's data (the faulting badaddr), with the read address transitioning (rowtrans=1)
// at the capture edge. L2RD_UPPER_DBLSETTLE pinned the selects during the SETTLE cycle but
// RELEASED them ON the ack cycle -> never covered the capture edge -> falsified on silicon.
//
// FIX: pin the read row / word / way selects to the held op's OWN M-stage index gated on
// the READ-HIT-IN-M-STAGE condition (caphold_rdhit_w), NOT on a transient settle haz. That
// condition stays asserted THROUGH the data_rd_q capture cycle — the op sits in the M-stage
// until inport_ack_r clears the request buffer at the NEXT edge — so addr0_i does NOT
// transition while data_rd_q latches; the pin releases one cycle AFTER the ack (when the op
// leaves the M-stage). A strict one-shot (caphold_haz_w) suppresses ack+accept for exactly
// ONE settle cycle first so the row is driven a full cycle before capture; the pin then
// holds across the ack/capture edge. +1 read latency; deterministic release (ack always
// re-asserts once caphold_stalled_q is set) -> no deadlock. READ hits only (miss / store /
// give-up untouched). MACRO-OFF: byte-identical (flop + haz + pins are `ifdef-gated).
//-----------------------------------------------------------------
reg  caphold_stalled_q;
// A read hit sitting in the M-stage (stays true through the ack/capture cycle).
wire caphold_rdhit_w = (state_q == STATE_LOOKUP) && inport_rd_m_q
                       && (inport_wr_m_q == 8'b0) && tag_hit_any_m_w;
// The one SETTLE cycle (first-seen): suppress ack+accept, drive the row a full cycle.
wire caphold_haz_w   = caphold_rdhit_w && !caphold_stalled_q;
always @ (posedge clk_i)
if (rst_i)
    caphold_stalled_q <= 1'b0;
else
    // Set the cycle AFTER the settle cycle (so the following cycle is the ack/capture,
    // haz=0 -> ack fires). Clears once the op leaves the M-stage (caphold_rdhit_w=0 ->
    // caphold_haz_w=0). Strict, self-clearing.
    caphold_stalled_q <= caphold_haz_w;
`endif

`ifdef DCACHE_WB2B_STALL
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
`ifdef L2LOOKUP_ESCAPE
    // TARGETED HARDENING (L2LOOKUP_ESCAPE): strict 1-cycle pulse — see the
    // b2b_stalled_q hardening note above.
    wb2b_stalled_q <= wb2b_write_haz_w ? 1'b1 : 1'b0;
`else
    wb2b_stalled_q <= wb2b_write_haz_w ? 1'b1 : (inport_accept_r ? 1'b0 : wb2b_stalled_q);
`endif
`endif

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

`ifdef L2WR_UNIFIED_SETTLE
//-----------------------------------------------------------------
// REGISTERED-WRITE (write-pipeline) store-commit settle. See the block comment above.
// NO accept-hold, NO ack-suppress, NO M-stage hold for the store — it accepts / acks /
// advances at BASELINE timing. Instead the data-RAM + tag WRITE COMMIT is registered by
// one cycle: on the store-hit cycle latch the fully-decoded write (row / way / doubleword /
// byte-mask / data / tag bits) into flops, then FIRE the BRAM + tag write-enable the NEXT
// cycle from those settled flop outputs -> the write-select cone driving the BRAM WE is a
// pure registered value at the capture edge (no marginal wrong-way / wrong-doubleword /
// drop). One registered write per cycle max -> no single-write-port structural collision
// regardless of accept behaviour; back-to-back stores pipeline through wrp_* 1-deep.
//-----------------------------------------------------------------
localparam L2WR_ROW_W = L2_CACHE_TAG_REQ_LINE_W;   // =7; data-BRAM row == tag set index ([11:5])
// Store-hit commit condition: a store in the M-stage that hits the tag THIS cycle.
wire wr_commit_now_w = (state_q == STATE_LOOKUP) && (|inport_wr_m_q) && tag_hit_any_m_w;
// M-stage BRAM row (line/set) index of the CURRENT M-stage op. Identical slice to
// data_addr_m_r[CACHE_DATA_ADDR_W-1:3] and to tag_addr_m_r (= (Sel?P:N)NextSet_m[11:5]).
wire [L2WR_ROW_W-1:0] wr_mrow_w = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                             : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
// Registered write pipeline: latched on the store-hit cycle, fires the data+tag WE next cycle.
reg                              wrp_valid_q;   // a registered store write COMMITS this cycle
reg [L2WR_ROW_W-1:0]             wrp_row_q;     // data BRAM row == tag set index
reg [1:0]                        wrp_dwsel_q;   // doubleword-in-line select
reg [7:0]                        wrp_wmask_q;   // per-byte write mask
reg [63:0]                       wrp_data_q;    // store data (replicated across the line on write)
reg [3:0]                        wrp_hit_q;     // way one-hot {way3,way2,way1,way0}
reg [L2_CACHE_TAG_ADDR_BITS-1:0] wrp_paddr_tag_q; // physical tag bits for the dirty tag write

`ifdef L2WR_SWAP_DEFER
//-----------------------------------------------------------------
// L2WR_SWAP_DEFER (2026-07-21): WRITE store-commit SETTLE-DEFER — the write-side
// STRUCTURAL analog of L2RD_SWAP_DEFER's read re-settle. Extends L2WR_UNIFIED_SETTLE.
//
// THE RESIDUAL GAP the registered-write alone leaves. L2WR_UNIFIED_SETTLE latches the
// store into wrp_* on the store-hit cycle E and FIRES the data+tag write-enable the NEXT
// cycle (E+1) from those flops. That gives the BRAM write ONE cycle of address setup —
// but the write-index/way/word SELECT flops (wrp_row_q / wrp_hit_q / wrp_dwsel_q) are
// LOADED at the edge that STARTS the fire cycle (E->E+1). So on the WE-strobe cycle the
// write-select cone has just TRANSITIONED onto the port; the far BRAM tiles (7-series
// column skew, per the sharp-injection model) are still settling from that step when the
// WE captures at E+1->E+2. This is the exact write-side twin of the read WAY/WORD mux
// still slewing at the consume edge that L2RD_WAYSEL_STALL / L2RD_WORDSEL_STALL close by
// driving the read select a FULL cycle BEFORE the consume. The registered-write never
// presents the write-select a settled cycle before the strobe -> wrburst_uncov stays hot.
//
// THE FIX (SWAP_DEFER PHILOSOPHY — re-settle, NOT an accept/M-stage hold). Insert ONE
// pre-stage (wrpre_*) between the store-hit latch and the WE fire:
//   E     store hits M-stage (wr_commit_now_w)           -> latch wrpre_* at E->E+1
//   E+1   PRESENT the write-select cone (row/way/dw/data/tag) onto the BRAM write-address
//         port from wrpre_*, WE HELD OFF (settle cycle)  -> latch wrp_* <= wrpre_* at E+1->E+2
//   E+2   FIRE the data+tag WE from wrp_* (== wrpre_* of E+1, the SAME value) -> the write
//         select the BRAM captures at E+2->E+3 was already driven, stable, for the whole of
//         E+1 AND E+2 (two full cycles). The select TRANSITION happened at E->E+1, TWO
//         cycles before the capture edge -> every tile is settled. No marginal wrong-way /
//         wrong-doubleword / drop.
// The WE still fires on wrp_valid_q (all existing fire sites unchanged); only the LATCH
// SOURCE of wrp_* moves from the live M-stage to wrpre_*, and the write-address CONE is
// additionally presented on the settle cycle (wrpre_valid_q & !wrp_valid_q, WE off).
//
// NO DEADLOCK. The store handshake is BASELINE — no accept hold, no ack suppress, no
// M-stage hold (the tension that deadlocked the prior M-stage-hold revisions). Every store
// still latches -> wrpre -> wrp -> fires; wrpre_valid_q and wrp_valid_q are strict 1-cycle
// pulses that always advance. A store can NEVER be gated from committing (each cycle the
// pipeline advances unconditionally), so all stores complete (verified st_commits==issued).
//
// NO COLLISION. The WE fires ONLY from wrp_valid_q (one write per cycle max, single BRAM
// write port). The address-port priority is wrp (commit) > wrpre (settle) > live, so when a
// commit and a settle would coincide the commit's address wins the port and its WE fires
// correctly; the settling store simply takes its settle cycle the next cycle. With the
// companion DCACHE_WB2B_STALL store bubble (always in the silicon set) store commits are
// non-adjacent, so wrpre (settle) and wrp (commit) never coincide and every store gets a
// clean settle->commit — verified we_adj_fires==0. Even without the bubble the degenerate
// case only reduces to the L2WR_UNIFIED_SETTLE one-cycle-setup behaviour (still correct),
// never deadlocks.
//
// MACRO-OFF: byte-identical. All wrpre_* logic + the settle-present address branches are
// `ifdef L2WR_SWAP_DEFER; with it undefined, wrp_* latches directly from the M-stage exactly
// as L2WR_UNIFIED_SETTLE alone.
//-----------------------------------------------------------------
reg                              wrpre_valid_q;
reg [L2WR_ROW_W-1:0]             wrpre_row_q;
reg [1:0]                        wrpre_dwsel_q;
reg [7:0]                        wrpre_wmask_q;
reg [63:0]                       wrpre_data_q;
reg [3:0]                        wrpre_hit_q;
reg [L2_CACHE_TAG_ADDR_BITS-1:0] wrpre_paddr_tag_q;
`endif

always @ (posedge clk_i)
if (rst_i)
begin
`ifdef L2WR_SWAP_DEFER
    wrpre_valid_q     <= 1'b0;
    wrpre_row_q       <= {L2WR_ROW_W{1'b0}};
    wrpre_dwsel_q     <= 2'b0;
    wrpre_wmask_q     <= 8'b0;
    wrpre_data_q      <= 64'b0;
    wrpre_hit_q       <= 4'b0;
    wrpre_paddr_tag_q <= {L2_CACHE_TAG_ADDR_BITS{1'b0}};
`endif
    wrp_valid_q     <= 1'b0;
    wrp_row_q       <= {L2WR_ROW_W{1'b0}};
    wrp_dwsel_q     <= 2'b0;
    wrp_wmask_q     <= 8'b0;
    wrp_data_q      <= 64'b0;
    wrp_hit_q       <= 4'b0;
    wrp_paddr_tag_q <= {L2_CACHE_TAG_ADDR_BITS{1'b0}};
end
else
begin
`ifdef L2WR_SWAP_DEFER
    // Pre-stage: latch the store-hit-decoded write cone at cycle E. It is PRESENTED (below)
    // on the settle cycle E+1 with the WE held off, then copied into wrp_* to fire at E+2.
    wrpre_valid_q <= wr_commit_now_w;
    if (wr_commit_now_w)
    begin
        wrpre_row_q       <= wr_mrow_w;
        wrpre_dwsel_q     <= SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3];
        wrpre_wmask_q     <= inport_wr_m_q;
        wrpre_data_q      <= inport_data_m_q;
        wrpre_hit_q       <= {tag3_hit_m_w, tag2_hit_m_w, tag1_hit_m_w, tag0_hit_m_w};
        wrpre_paddr_tag_q <= inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
    // Commit stage: fire the WE one cycle after the settle-present, from the SAME (settled)
    // values -> the write-select cone driving the BRAM WE has been stable for a full cycle.
    wrp_valid_q <= wrpre_valid_q;
    if (wrpre_valid_q)
    begin
        wrp_row_q       <= wrpre_row_q;
        wrp_dwsel_q     <= wrpre_dwsel_q;
        wrp_wmask_q     <= wrpre_wmask_q;
        wrp_data_q      <= wrpre_data_q;
        wrp_hit_q       <= wrpre_hit_q;
        wrp_paddr_tag_q <= wrpre_paddr_tag_q;
    end
`else
    // 1-cycle pulse: reflects the previous cycle's store-hit commit.
    wrp_valid_q <= wr_commit_now_w;
    if (wr_commit_now_w)
    begin
        wrp_row_q       <= wr_mrow_w;
        wrp_dwsel_q     <= SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3];
        wrp_wmask_q     <= inport_wr_m_q;
        wrp_data_q      <= inport_data_m_q;
        wrp_hit_q       <= {tag3_hit_m_w, tag2_hit_m_w, tag1_hit_m_w, tag0_hit_m_w};
        wrp_paddr_tag_q <= inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
`endif
end
// RAW guard: a read that hits the SAME BRAM row as an in-flight registered store write must
// wait until (a) the write has committed at a posedge (wrp_valid_q cycle) AND (b) the
// READ_FIRST 1-cycle-latency registered read has re-sampled the row post-commit (the cycle
// AFTER, tracked by wrp_wrote_vld_q). Holding the read across BOTH cycles (accept low + ack
// suppressed + row/tag pinned) guarantees read-after-write to the just-written line. Self-
// clearing (writes drain while the read is held -> no store enters behind it), no deadlock.
reg                  wrp_wrote_vld_q;   // a registered write committed at the LAST posedge
reg [L2WR_ROW_W-1:0] wrp_wrote_row_q;   // its row
always @ (posedge clk_i)
if (rst_i)
begin
    wrp_wrote_vld_q <= 1'b0;
    wrp_wrote_row_q <= {L2WR_ROW_W{1'b0}};
end
else
begin
    wrp_wrote_vld_q <= wrp_valid_q;
    wrp_wrote_row_q <= wrp_row_q;
end
wire wrp_rd_hold_w = (state_q == STATE_LOOKUP) && inport_rd_m_q && (inport_wr_m_q == 8'b0)
                   && ( (wrp_valid_q     && (wr_mrow_w == wrp_row_q))
`ifdef L2WR_SWAP_DEFER
                     // L2WR_SWAP_DEFER adds a settle cycle before the commit: a store in the
                     // wrpre pre-stage has NOT yet written the BRAM, so a read hitting its row
                     // must also be held until the write drains (else it reads stale data).
                     || (wrpre_valid_q   && (wr_mrow_w == wrpre_row_q))
`endif
                     || (wrp_wrote_vld_q && (wr_mrow_w == wrp_wrote_row_q)) );

// L2WR observability (TB coverage): the write-select cone being PRESENTED to the BRAM write
// port this cycle, valid every cycle a store is settling or committing. Lets the wrburst TB
// verify the cone was driven (settled) a full cycle BEFORE the WE strobe. With SWAP_DEFER the
// settle cycle (wrpre) presents the SAME cone the commit cycle (wrp) then fires -> at the
// strobe the cone equals its previous-cycle value = settled. Without SWAP_DEFER only the
// commit cycle drives it (no prior settle) = the residual hazard.
wire        wr_obs_act_w = wrp_valid_q
`ifdef L2WR_SWAP_DEFER
                         || wrpre_valid_q
`endif
                         ;
wire [L2WR_ROW_W-1:0] wr_obs_row_w = wrp_valid_q ? wrp_row_q
`ifdef L2WR_SWAP_DEFER
                                  : wrpre_valid_q ? wrpre_row_q
`endif
                                  : {L2WR_ROW_W{1'b0}};
wire [1:0]  wr_obs_dw_w  = wrp_valid_q ? wrp_dwsel_q
`ifdef L2WR_SWAP_DEFER
                         : wrpre_valid_q ? wrpre_dwsel_q
`endif
                         : 2'b0;
wire [3:0]  wr_obs_way_w = wrp_valid_q ? wrp_hit_q
`ifdef L2WR_SWAP_DEFER
                         : wrpre_valid_q ? wrpre_hit_q
`endif
                         : 4'b0;
`endif

`ifdef L2LOOKUP_ESCAPE
//-----------------------------------------------------------------
// L2LOOKUP_ESCAPE (2026-06-21): STATE_LOOKUP permanent-stall watchdog — the
// robust escape for the on-silicon Linux-boot D-cache freeze proved by the ILA
// capture freeze_immediate.csv (1024 IDENTICAL samples = static permanent wedge):
//     dbg_hp_bus_stall (DCacheBusStallM) = 1   (core d-cache stall stuck high)
//     dbg_hp_dcache_ack (inport_ack_o)   = 0   (L2 never returns its ack)
//     dbg_hp_selhptw                     = 0   (NORMAL cached access, not HPTW)
//     dbg_dw_state (state_q)             = 3   (= STATE_LOOKUP, never advances)
//     dbg_rf_read_active                 = 0   (REFILL never launched)
//     dbg_rf_arvalid / dbg_rf_rvalid     = 0   (nothing issued to MIG -> MIG OK)
//
// GROUNDED MECHANISM. The FSM (next_state, STATE_LOOKUP arm) leaves LOOKUP only
// when an M-stage request MISSED (-> REFILL/EVICT); a hit raises inport_ack_r
// (=> dcache_ack). The ILA shows state==LOOKUP AND ack==0 AND read_active==0
// forever, so the M-stage is EMPTY (a hit would ack, a miss would change state)
// and the core is presenting a NEW request that is NEVER accepted: inport_accept_r
// is stuck 0 in STATE_LOOKUP. With the M-stage empty, branches (1)/(2)/(WB2B)
// above cannot hold accept (they need inport_*_m_q content); only the read-row
// SETTLE one-shots (b2b_read_haz_w / settle1_haz_w / settle2_haz_w) gate accept
// purely on the LIVE incoming request. Those one-shots self-clear ONLY when
// inport_accept_r==1, under the ASSUMPTION (accept-block comments ~307/313) that
// the unaccepted X-stage request is HELD upstream so data_addr_x_r does not
// transition again during the bubble. The ILA proves that assumption is violated
// on silicon for some access pattern: the read row keeps moving while accept is
// held 0, so a settle hazard re-arms every cycle it would otherwise clear, and the
// one-shot can stick set/clear in a self-reinforcing loop -> accept pinned 0 ->
// no request ever enters the M-stage -> no miss-detect -> no REFILL -> ack never
// fires -> DCacheBusStallM held forever. Sim-invisible: in zero-delay sim the
// held-request assumption holds (the TB/LSU re-presents the same address) so each
// one-shot clears in exactly one cycle and 70/70 stays green; this is the
// silicon-finds-what-sim-misses class.
//
// THE ESCAPE: a saturating counter increments every cycle we are in STATE_LOOKUP
// with a PENDING core request (inport_rd_i or inport_wr_i) that is making NO
// progress (inport_accept_r==0); it RESETS the instant a request is accepted
// (inport_accept_r==1) or we leave LOOKUP. A legitimate settle/WAR/B2B bubble is
// 1-3 cycles, so the trip bound (65536) is FAR above any legal stall and the
// watchdog can never fire in normal operation. On trip, lookup_escape_w forces
// inport_accept_r=1 (overriding every settle/hazard gate) so the held request
// enters the M-stage; the normal LOOKUP path then either acks (hit) or advances to
// REFILL/EVICT (miss) and DCacheBusStallM clears. This breaks ANY permanent LOOKUP
// accept-deadlock cleanly without disturbing the 1-3 cycle settle bubbles.
//
// MACRO-OFF: byte-identical (the counter + the accept override are `ifdef-gated).
//-----------------------------------------------------------------
localparam L2LOOKUP_ESCAPE_LIMIT = 32'd65536;
reg  [31:0] lookup_escape_cnt_q;
// A core request is pending at the inport (read or any write byte). Stall-with-no-
// progress = in LOOKUP, request pending, and accept de-asserted (registered view
// below increments off the PREVIOUS cycle's accept to avoid a comb loop).
wire lookup_req_pending_w = (state_q == STATE_LOOKUP) && (inport_rd_i || (|inport_wr_i));
// Trip purely from the registered counter -> no combinational loop with accept.
wire lookup_escape_w = (lookup_escape_cnt_q >= L2LOOKUP_ESCAPE_LIMIT);
always @ (posedge clk_i)
if (rst_i)
    lookup_escape_cnt_q <= 32'b0;
else if (inport_accept_r || (state_q != STATE_LOOKUP) || !lookup_req_pending_w)
    // progress made (request accepted), left LOOKUP, or no pending request ->
    // reset the no-progress timer.
    lookup_escape_cnt_q <= 32'b0;
else if (lookup_escape_cnt_q != 32'hFFFFFFFF)
    // pending request stalled in LOOKUP with accept low -> count up (saturating).
    lookup_escape_cnt_q <= lookup_escape_cnt_q + 32'b1;
`endif

always @ *
begin
    inport_accept_r = 1'b0;

    if (state_q == STATE_LOOKUP)
    begin
`ifdef L2LOOKUP_ESCAPE
        // Permanent-LOOKUP-stall escape: once the no-progress watchdog trips,
        // force accept so the held request advances and the freeze breaks. Highest
        // priority so it overrides every settle/hazard accept-gate. Never fires in
        // normal operation (trip bound >> any legal 1-3 cycle bubble).
        if (lookup_escape_w)
            inport_accept_r = 1'b1;
        else
`endif
        // Previous access missed - do not accept new requests
`ifdef L2SWAPDEFER_MISS_ON_ESCAPE
        // Also hold the M-stage (accept low) when the swap-defer escape forces this
        // op to re-miss, so the demanded request survives into the REFILL that
        // fetches its correct line (mirrors the normal miss hold exactly).
        if ((inport_rd_m_q || (inport_wr_m_q != 4'b0)) && (!tag_hit_any_m_w || swapdefer_escape_miss_w))
            inport_accept_r = 1'b0;
`else
        if ((inport_rd_m_q || (inport_wr_m_q != 4'b0)) && !tag_hit_any_m_w)
            inport_accept_r = 1'b0;
`endif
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
`ifdef L2RD_SETTLE_STALL2
        // Hardened superset: settle bubble on a real row transition OR on the
        // first LOOKUP read after any non-LOOKUP state OR on a SelHPTW selection
        // edge (the two corners L2RD_SETTLE_STALL covers only by deterministic
        // sequencing). Strict one-shot; no FSM/eviction change.
        else if (settle2_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_WORDSEL_STALL
        // SAME-ROW word-select settle bubble: back-to-back read to a different
        // doubleword of the SAME line (row static, the row guards are silent). Give
        // the 4:1 word mux (256b->64b by data_sel_q) a full settled cycle before the
        // consume edge so a live word-select transition is never captured half-
        // settled into data_rd_q. Strict one-shot (wsel_stalled_q).
        else if (wsel_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_WAYSEL_STALL
        // SAME-SET word-static DIFFERENT-WAY back-to-back read hit: hold the M-stage
        // op one extra cycle (accept low here + ack suppressed below + BRAM row pinned)
        // so the 4:1 WAY mux settles before data_rd_q latches. Strict one-shot
        // (wayset_stalled_q); the row/word guards are silent (data_addr_x_r static).
        else if (wayset_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_UNIFIED_SETTLE
        // UNIFIED read-return settle: hold EVERY read hit one extra cycle (accept low
        // here + ack suppressed below + row/tag pinned) so the whole 4-tile/way/word
        // cone settles before data_rd_q latches. Strict one-shot (usettle_stalled_q);
        // subsumes the word/way/row per-transition stalls above.
        else if (usettle_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2_BRAM_OUTREG
        // BRAM-output-register read-latency bubble: hold EVERY read hit one extra cycle
        // (accept low here + ack suppressed below + row/tag pinned) so the +1 registered
        // BRAM read produces this op's doubleword before data_rd_q latches. Strict
        // one-shot (outreg_stalled_q).
        else if (outreg_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_UPPER_DBLSETTLE
        // UPPER-word double settle: hold EVERY read hit for N extra cycles (accept low
        // here + ack suppressed below + row/tag pinned) so the physically-far upper-16b
        // BRAM tiles get N fully-settled cycles before data_rd_q latches. N-deep hold
        // (dblsettle_held_q); ack + accept ALWAYS re-assert once the count reaches HOLD,
        // no deadlock. READ hits only (miss/store/give-up paths untouched).
        else if (dblsettle_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_DUALREAD_CHECK
        // DUAL-READ hold: de-assert accept while a demand read hit is held for the
        // double-read+compare (ack suppressed below + row/tag pinned), so no following
        // request can overwrite the held op. Releases when two samples agree / at the cap.
        else if (dualrd_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef DCACHE_WB2B_STALL
        // Store-hit WRITE-port bubble: hold off the next request for one cycle
        // while a store-hit commits, so the following request cannot perturb the
        // write-enable/write-addr cone at the BRAM PORT1 write-capture edge.
        // Strict one-shot via wb2b_stalled_q; the store still commits + acks this
        // cycle (ack/buffer-clear are independent of inport_accept_o).
        else if (wb2b_write_haz_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2WR_UNIFIED_SETTLE
        // REGISTERED-WRITE RAW hold. The STORE itself never holds accept (baseline: it
        // accepts/acks/advances normally; its data+tag write is committed one cycle later
        // from the wrp_* flops -> no deadlock, no write-port collision). The ONLY accept
        // gate here is for a READ that hits the same BRAM row as an in-flight registered
        // store write: hold it (accept low + ack suppressed below + row/tag pinned) until
        // the write has committed and the READ_FIRST 1-cycle registered read reflects it,
        // so read-after-write to the just-written line is correct. Self-clearing (writes
        // drain while the read is held) -> no deadlock. Reads only (wr==0 in wrp_rd_hold_w).
        else if (wrp_rd_hold_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_SWAP_DEFER
        // Demanded row swapped mid-settle-bubble, or the re-pinned row has not yet
        // settled: hold accept low so the NEW demanded row is driven onto addr0_i and
        // settled a full cycle before consume (never commit the stale pinned-row data
        // for a swapped load). HPTW-safe: a walk changing the address re-settles here,
        // it is not blocked. Budget-bounded (swapdefer_cnt_q) so it cannot pin accept
        // low forever.
        else if (swapdefer_defer_w)
            inport_accept_r = 1'b0;
`endif
`ifdef L2RD_CAPHOLD
        // CAPTURE-hold: de-assert accept for the ENTIRE pinned window (caphold_rdhit_w =
        // the settle cycle AND the ack/capture cycle), NOT just the one settle cycle. The
        // read-out row/tag pin is held while caphold_rdhit_w is asserted (through the
        // data_rd_q capture edge); if a NEW request were accepted mid-window it would be
        // read against the pinned (old) row AND feed a spurious live-address into the
        // SWAP_DEFER detector -> wrong-row translated loads (the 61/70 mmu_stress
        // regression, 2026-07-27). Holding accept low for the whole window prevents that.
        // Self-clearing: caphold_rdhit_w drops the cycle the op leaves the M-stage (after
        // its ack) -> accept re-asserts -> no deadlock. +1 read latency (1 read / 2 cycles).
        else if (caphold_rdhit_w)
            inport_accept_r = 1'b0;
`endif
        else
            inport_accept_r = 1'b1;
    end
end

assign inport_accept_o = inport_accept_r;

`ifdef HPTW_STORE_ORDER_FIX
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
`ifdef DCACHE_WB2B_STALL
                         && !wb2b_stalled_q
`endif
`ifdef L2WR_UNIFIED_SETTLE
                         // REGISTERED-WRITE: a store's data+tag commit is deferred one cycle
                         // (wrp_valid_q). Not "store-settled" until that registered write has
                         // fired into the BRAM (wrp_valid_q cleared) so the sfence/HPTW drain
                         // never observes a settled cache with an uncommitted store in flight.
                         && !wrp_valid_q
`ifdef L2WR_SWAP_DEFER
                         // SWAP_DEFER adds a settle pre-stage before the commit; not settled
                         // until that pending store has advanced to the commit and fired.
                         && !wrpre_valid_q
`endif
`endif
                         ;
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

//-----------------------------------------------------------------
// L2_POISON_NOINSTALL (2026-07-18): structural close of the silent-cached-
// poison hole. On a read-refill GIVE-UP (errored refill: pmem_error_w=1 with
// the forced pmem_ack_w — l2_cache_outport read-watchdog give-up, which under
// SBEAT_LINECLR returns 0x0 data) the STATE_REFILL tag write-enable still fires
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
`ifdef L2_POISON_NOINSTALL
`define L2_REFILL_VALID_BIT (!pmem_error_w)
`define L2_REFILL_DATA_WE   (pmem_ack_w && !pmem_error_w)
`else
`define L2_REFILL_VALID_BIT 1'b1
`define L2_REFILL_DATA_WE   pmem_ack_w
`endif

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
`ifdef L2_POISON_NOINSTALL
reg giveup_pend_q;
wire giveup_ack_w = giveup_pend_q & (inport_rd_m_q | (inport_wr_m_q != 8'b0));
`else
wire giveup_ack_w = 1'b0;
`endif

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

`ifdef L2RD_SETTLE_ROWHOLD
    // TAG-SIDE ROWHOLD (2026-07-20): mirror the data-row pin (~l.1508 below) onto the
    // TAG read index. ROWHOLD pinned ONLY data_addr_x_r; tag_addr_x_r stayed combinational
    // off the LIVE moving upstream, so during a settle bubble the tag read and data read
    // desync onto DIFFERENT sets -> the way-select (tagN_hit_m_w) is computed for the wrong
    // set and the way-mux returns an ADJACENT VALID cached line = the silicon adjacent-data
    // torn load (fn-ptr -> 0xffffffd8.. / 0x200000e8, golden-model confirmed 2026-07-20).
    // Pin the tag set-index to the same held set: settle_holdrow_q[9:3] == held NextSet[11:5].
    if ((state_q == STATE_LOOKUP) && settle_bubble_active_w && settle_holdvld_q)
        tag_addr_x_r = settle_holdrow_q[CACHE_DATA_ADDR_W-1:3];
`endif

`ifdef DCACHE_WB2B_STALL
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
`endif

`ifdef L2RD_WAYSEL_STALL
    // WAY-SETTLE TAG-PIN (2026-07-21, analog of the ROWHOLD/WB2B tag-pins above): on a
    // way-hazard cycle the M-stage read hit is being HELD one extra cycle, so pin the
    // TAG read index to the held op's OWN set (M-stage NextSet_m/PNextSet_m) exactly as
    // the data-row pin does (~data_addr_x_r override below). Without this the tag read
    // slides onto the following (different-set) X-stage request, the registered tag
    // output feeding tagN_hit_m_w transitions to the wrong set, and the held read is
    // committed an ADJACENT VALID cached line (the wrong-way / adjacent-data torn load).
    if ((state_q == STATE_LOOKUP) && wayset_haz_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

`ifdef L2RD_UNIFIED_SETTLE
    // UNIFIED-settle tag-pin: while a read hit is held one extra cycle, pin the tag read
    // index to the held op's OWN M-stage set so the registered tag output feeding
    // tagN_hit_m_w cannot slide onto the following request's set (else adjacent-line /
    // wrong-way torn read). Mirrors the ROWHOLD/WB2B/WAYSEL tag-pins above.
    if ((state_q == STATE_LOOKUP) && usettle_haz_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

`ifdef L2_BRAM_OUTREG
    // BRAM-output-register bubble tag-pin: while a read hit is held its one extra latency
    // cycle, pin the tag read index to the held op's OWN M-stage set so the registered tag
    // output feeding tagN_hit_m_w stays on the held op across the bubble (else it slides
    // onto the following request's set = wrong-way / adjacent-line read). Mirrors the
    // UNIFIED-settle tag-pin above.
    if ((state_q == STATE_LOOKUP) && outreg_haz_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

`ifdef L2WR_UNIFIED_SETTLE
    // REGISTERED-WRITE RAW read-hold tag-pin: while a read is held against an in-flight
    // registered store write to its row (wrp_rd_hold_w), pin the tag read index to the held
    // read's OWN M-stage set so the registered tag output feeding tagN_hit_m_w stays on the
    // held read's set for its extra settle cycle(s) (else it slides onto the following
    // request's set = wrong-way / adjacent-line read). The store commit itself needs no
    // tag-pin: it accepts/acks in a single M-stage cycle whose tagN_hit_m_w (latched into
    // wrp_hit_q) is naturally correct, and the WB2B tag-pin above already covers the store
    // cycle when DCACHE_WB2B_STALL is defined.
    if ((state_q == STATE_LOOKUP) && wrp_rd_hold_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

`ifdef L2RD_UPPER_DBLSETTLE
    // UPPER-word double-settle tag-pin: while a read hit is held its N extra cycles, pin
    // the tag read index to the held op's OWN M-stage set so the registered tag output
    // feeding tagN_hit_m_w cannot slide onto the following request's set (else adjacent-
    // line / wrong-way torn read). Mirrors the ROWHOLD/WB2B/WAYSEL/UNIFIED tag-pins above;
    // placed LAST so the held op's set wins over the per-transition pins while this hold
    // is active. Read hits only.
    if ((state_q == STATE_LOOKUP) && dblsettle_haz_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

`ifdef L2RD_DUALREAD_CHECK
    // DUAL-READ tag-pin: while a demand read hit is held for the double-read+compare, pin
    // the tag read index to the held op's OWN M-stage set so tagN_hit_m_w (the way select)
    // cannot slide onto the following request's set (else adjacent-line / wrong-way read).
    // Placed LAST so the held op's set wins over the per-transition pins. Read hits only.
    if ((state_q == STATE_LOOKUP) && dualrd_haz_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

`ifdef L2RD_CAPHOLD
    // CAPTURE-hold TAG-pin (2026-07-27): the tag-side mirror of the data-row caphold pin.
    // ESSENTIAL — the ROWHOLD tag-pin note above proves that pinning ONLY the data row and
    // leaving tag_addr_x_r on the live moving upstream desyncs the tag read onto a DIFFERENT
    // set, so tagN_hit_m_w (the way select) is computed for the wrong set and the way-mux
    // returns an ADJACENT VALID cached line = precisely the c7 whole-wrong-DW signature.
    // Pin the tag set-index to the held op's OWN M-stage set for as long as the read hit
    // sits in the M-stage (through the ack/capture cycle). Placed LAST so it wins. Read hits
    // only. See the L2RD_CAPHOLD note above.
    if ((state_q == STATE_LOOKUP) && caphold_rdhit_w)
        tag_addr_x_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG]
                                   : NextSet_m[`L2_CACHE_TAG_REQ_RNG];
`endif

    // Write Port
    tag_addr_m_r = flush_addr_q;

    // Cache flush
    if (flushing_q || state_q == STATE_RESET)
        tag_addr_m_r = flush_addr_q;
    // Line refill / write - index chosen from virtual or physical address based on SelHPTW
    else
        tag_addr_m_r = SelHPTW_m_q ? PNextSet_m[`L2_CACHE_TAG_REQ_RNG] : NextSet_m[`L2_CACHE_TAG_REQ_RNG];

`ifdef L2WR_UNIFIED_SETTLE
    // REGISTERED-WRITE: on the deferred store-commit (fire) cycle drive the tag write set
    // from the registered row (wrp_row_q == the store's set), NOT the live M-stage index
    // which has advanced to the following request. wrp_row_q is L2_CACHE_TAG_REQ_LINE_W bits
    // wide == the tag req/set index. Fires only in STATE_LOOKUP (wrp_valid_q is set only in
    // LOOKUP), mutually exclusive with the flush/refill/write branches above.
    if ((state_q == STATE_LOOKUP) && wrp_valid_q)
        tag_addr_m_r = wrp_row_q;
`ifdef L2WR_SWAP_DEFER
    // SWAP_DEFER settle cycle: present the tag write set from wrpre_row_q (tag WE held off
    // this cycle, tagN_write_m_r fires only on wrp_valid_q) so the tag write-address port is
    // driven/settled a full cycle before the tag WE strobes on the commit cycle. Commit
    // (wrp) already overrode above and wins when both coincide.
    else if ((state_q == STATE_LOOKUP) && wrpre_valid_q)
        tag_addr_m_r = wrpre_row_q;
`endif
`endif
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
`ifdef L2WR_UNIFIED_SETTLE
    // STATE_WRITE (post-refill store) keeps live M-stage tag bits. The LOOKUP store-hit
    // dirty tag write is REGISTERED: on the deferred fire cycle (wrp_valid_q) use the
    // registered physical tag bits (wrp_paddr_tag_q) so the tag ADDR field matches the
    // registered set/way, not the following request's live inport_paddr_m_q.
    else if (state_q == STATE_WRITE)
    begin
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b1;
        tag_data_in_m_r[`L2_CACHE_TAG_ADDR_RNG] = inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
    else if ((state_q == STATE_LOOKUP) && wrp_valid_q)
    begin
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b1;
        tag_data_in_m_r[`L2_CACHE_TAG_ADDR_RNG] = wrp_paddr_tag_q;
    end
`else
    else if (state_q == STATE_WRITE || (state_q == STATE_LOOKUP && (|inport_wr_m_q)))
    begin
        tag_data_in_m_r[L2_CACHE_TAG_VALID_BIT] = 1'b1;
        tag_data_in_m_r[L2_CACHE_TAG_DIRTY_BIT] = 1'b1;
        tag_data_in_m_r[`L2_CACHE_TAG_ADDR_RNG] = inport_paddr_m_q[`L2_CACHE_TAG_CMP_ADDR_RNG];
    end
`endif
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
`ifdef L2WR_UNIFIED_SETTLE
    else if (state_q == STATE_LOOKUP && wrp_valid_q)
        tag0_write_m_r = wrp_hit_q[0];
`else
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
        tag0_write_m_r = tag0_hit_m_w;
`endif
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
`ifdef L2WR_UNIFIED_SETTLE
    else if (state_q == STATE_LOOKUP && wrp_valid_q)
        tag1_write_m_r = wrp_hit_q[1];
`else
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
        tag1_write_m_r = tag1_hit_m_w;
`endif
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
`ifdef L2WR_UNIFIED_SETTLE
    else if (state_q == STATE_LOOKUP && wrp_valid_q)
        tag2_write_m_r = wrp_hit_q[2];
`else
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
        tag2_write_m_r = tag2_hit_m_w;
`endif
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
  .addr0_i({4'b0, tag_addr_x_r}),
  .data0_o(tag2_data_out_m_w),

  // Write
  .addr1_i({4'b0, tag_addr_m_r}),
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
    // Write - hit, mark as dirty (REGISTERED store-commit: fire from wrp_hit_q next cycle)
`ifdef L2WR_UNIFIED_SETTLE
    else if (state_q == STATE_LOOKUP && wrp_valid_q)
        tag3_write_m_r = wrp_hit_q[3];
`else
    else if (state_q == STATE_LOOKUP && (|inport_wr_m_q) && !wr_usettle_we_defer_w)
        tag3_write_m_r = tag3_hit_m_w;
`endif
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
  .addr0_i({4'b0, tag_addr_x_r}),
  .data0_o(tag3_data_out_m_w),

  // Write
  .addr1_i({4'b0, tag_addr_m_r}),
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

`ifdef L2RD_SETTLE_ROWHOLD
    // Pin the BRAM read row to the settled target while a settle/B2B bubble is
    // active (STATE_LOOKUP only), so a moving upstream inport_addr_i cannot slide
    // addr0_i off the row being settled. See the L2RD_SETTLE_ROWHOLD note above.
    if ((state_q == STATE_LOOKUP) && settle_bubble_active_w && settle_holdvld_q)
        data_addr_x_r = settle_holdrow_q;
`endif

`ifdef L2RD_WAYSEL_STALL
    // WAY-settle row pin: on the way-hazard cycle the M-stage read hit is being HELD
    // (accept + ack suppressed), so pin the BRAM read row to the held op's M-stage
    // row (data_addr_m_r) — NOT the unaccepted X-stage request — so addr0_i keeps
    // reading the held op's set for its extra settle cycle. Without this the held op
    // would consume the following (different-set) request's row = wrong line.
    // Placed AFTER the ROWHOLD override; the two are mutually exclusive (wayset_haz_w
    // carries !settle_bubble_active_w).
    if ((state_q == STATE_LOOKUP) && wayset_haz_w)
        data_addr_x_r = data_addr_m_r;
`endif

`ifdef L2RD_UNIFIED_SETTLE
    // UNIFIED-settle row-pin: while a read hit is held one extra cycle, pin the BRAM read
    // row to the held op's OWN M-stage row (data_addr_m_r) so addr0_i keeps reading the
    // held op's set (4-tile assembly settles) instead of the following request's row.
    // data_addr_m_r carries the M-stage word bits [2:1] too, so data_sel_txnalign_q
    // (registered data_addr_x_r[2:1]) also pins the word select to the held op.
    if ((state_q == STATE_LOOKUP) && usettle_haz_w)
        data_addr_x_r = data_addr_m_r;
`endif

`ifdef L2_BRAM_OUTREG
    // BRAM-output-register bubble row-pin: while a read hit is held its one extra latency
    // cycle, pin the BRAM read row to the held op's OWN M-stage row (data_addr_m_r) so
    // addr0_i keeps reading the held op's set across the bubble. data_addr_m_r carries the
    // M-stage word bits [2:1], so the registered word-select data_sel_txnalign_q also stays
    // on the held op -> the +1 registered read output word/row match the acked op.
    if ((state_q == STATE_LOOKUP) && outreg_haz_w)
        data_addr_x_r = data_addr_m_r;
`endif

`ifdef L2WR_UNIFIED_SETTLE
    // REGISTERED-WRITE RAW read-hold row-pin: while a read is held against an in-flight
    // registered store write to its row (wrp_rd_hold_w), pin the BRAM read row to the held
    // read's OWN M-stage row so addr0_i keeps reading the held read's set until the write
    // has committed and the READ_FIRST registered read reflects it (idempotent with the
    // usettle pin above when both fire).
    if ((state_q == STATE_LOOKUP) && wrp_rd_hold_w)
        data_addr_x_r = data_addr_m_r;
`endif

`ifdef L2RD_UPPER_DBLSETTLE
    // UPPER-word double-settle row-pin: while a read hit is held its N extra cycles, pin
    // the BRAM read row to the held op's OWN M-stage row (data_addr_m_r) so addr0_i keeps
    // reading the held op's set (the 4-tile assembly settles) instead of the following
    // request's row. data_addr_m_r carries the M-stage word bits [2:1], so the registered
    // word-select (data_sel_q / data_sel_txnalign_q) also pins to the held op. Placed LAST
    // so it wins over the ROWHOLD/WAYSEL/UNIFIED/WB2B pins while this hold is active.
    if ((state_q == STATE_LOOKUP) && dblsettle_haz_w)
        data_addr_x_r = data_addr_m_r;
`endif

`ifdef L2RD_DUALREAD_CHECK
    // DUAL-READ row-pin: while a demand read hit is held for the double-read+compare, pin
    // the BRAM read row to the held op's OWN M-stage row (data_addr_m_r) so addr0_i keeps
    // reading the SAME set every held cycle (so consecutive data_r samples are of the same
    // row and any difference is a genuine tear). data_addr_m_r carries the M-stage word
    // bits [2:1], so the registered word-select (data_sel_q / data_sel_txnalign_q) also
    // pins to the held op. Placed LAST so it wins over the per-transition pins.
    if ((state_q == STATE_LOOKUP) && dualrd_haz_w)
        data_addr_x_r = data_addr_m_r;
`endif

`ifdef L2RD_CAPHOLD
    // CAPTURE-hold row/word pin: while a read hit sits in the M-stage (INCLUDING the
    // ack/capture cycle, unlike the transient settle pins above), pin the BRAM read row
    // to the held op's OWN M-stage row (data_addr_m_r). data_addr_m_r carries the M-stage
    // word bits [2:1] too, so the registered word-select (data_sel_txnalign_q) also stays
    // on the held op. Placed LAST so it wins for a read hit; addr0_i therefore does NOT
    // transition while data_rd_q latches -> no adjacent-index capture. See the note above.
    if ((state_q == STATE_LOOKUP) && caphold_rdhit_w)
        data_addr_x_r = data_addr_m_r;
`endif
end

`ifdef L2WR_UNIFIED_SETTLE
// REGISTERED-WRITE data-RAM WRITE-PORT address. On the deferred store-commit (fire) cycle
// drive the write row from the registered wrp_row_q (the store's own set), else the live
// data_addr_m_r (refill/evict/write use it unchanged; wrp_valid_q is only ever set in
// STATE_LOOKUP so those states select data_addr_m_r). Macro-off = data_addr_m_r (identical).
wire [CACHE_DATA_ADDR_W-1:3] data_wr_row_w = ((state_q == STATE_LOOKUP) && wrp_valid_q)
                                           ? wrp_row_q
`ifdef L2WR_SWAP_DEFER
    // SWAP_DEFER settle cycle: PRESENT the store's write row from wrpre_row_q (WE held off
    // this cycle) so the BRAM write-address port is already driven, stable, a full cycle
    // BEFORE the WE strobes on the following (wrp) commit cycle. Commit (wrp) wins the port
    // over settle (wrpre) when both coincide, so the WE-firing address is always correct.
                                           : ((state_q == STATE_LOOKUP) && wrpre_valid_q)
                                           ? wrpre_row_q
`endif
                                           : data_addr_m_r[CACHE_DATA_ADDR_W-1:3];
// REGISTERED-WRITE store data: on the deferred fire cycle use wrp_data_q (the registered
// store data), else the live M-stage inport_data_m_q (STATE_WRITE post-refill unchanged).
// Replicated x4 into each 256-bit line write below; the byte write-enable selects the lane.
wire [63:0] data_wr_dw_w = ((state_q == STATE_LOOKUP) && wrp_valid_q) ? wrp_data_q
`ifdef L2WR_SWAP_DEFER
                         : ((state_q == STATE_LOOKUP) && wrpre_valid_q) ? wrpre_data_q
`endif
                         : inport_data_m_q;
`else
wire [CACHE_DATA_ADDR_W-1:3] data_wr_row_w = data_addr_m_r[CACHE_DATA_ADDR_W-1:3];
wire [63:0] data_wr_dw_w = inport_data_m_q;
`endif


// Data RAM write enable (way 0)
reg [31:0] data0_write_m_r;
always @ *
begin
data0_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data0_write_m_r = (`L2_REFILL_DATA_WE && replace_way_q == 0) ? 32'hFFFFFFFF : 32'b0;

`ifdef L2WR_UNIFIED_SETTLE
// STATE_WRITE (post-refill store) keeps the live combinational byte-WE. The LOOKUP store-hit
// byte-WE is REGISTERED: on the deferred fire cycle (wrp_valid_q) drive the per-byte enable
// from wrp_wmask_q & wrp_hit_q[0] at the registered doubleword wrp_dwsel_q — all flop outputs.
else if (state_q == STATE_WRITE)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])       // only 0..3 now
        2'd0: data0_write_m_r[7:0]    = inport_wr_m_q & {8{tag0_hit_m_w}};
        2'd1: data0_write_m_r[15:8]   = inport_wr_m_q & {8{tag0_hit_m_w}};
        2'd2: data0_write_m_r[23:16]  = inport_wr_m_q & {8{tag0_hit_m_w}};
        2'd3: data0_write_m_r[31:24]  = inport_wr_m_q & {8{tag0_hit_m_w}};
        default: ;
    endcase
end
else if ((state_q == STATE_LOOKUP) && wrp_valid_q)
begin
    case (wrp_dwsel_q)       // only 0..3 now
        2'd0: data0_write_m_r[7:0]    = wrp_wmask_q & {8{wrp_hit_q[0]}};
        2'd1: data0_write_m_r[15:8]   = wrp_wmask_q & {8{wrp_hit_q[0]}};
        2'd2: data0_write_m_r[23:16]  = wrp_wmask_q & {8{wrp_hit_q[0]}};
        2'd3: data0_write_m_r[31:24]  = wrp_wmask_q & {8{wrp_hit_q[0]}};
        default: ;
    endcase
end
`else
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
`endif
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

`ifdef L2WR_UNIFIED_SETTLE
// STATE_WRITE (post-refill store) keeps the live combinational byte-WE. The LOOKUP store-hit
// byte-WE is REGISTERED: on the deferred fire cycle (wrp_valid_q) drive the per-byte enable
// from wrp_wmask_q & wrp_hit_q[1] at the registered doubleword wrp_dwsel_q — all flop outputs.
else if (state_q == STATE_WRITE)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])       // only 0..3 now
        2'd0: data1_write_m_r[7:0]    = inport_wr_m_q & {8{tag1_hit_m_w}};
        2'd1: data1_write_m_r[15:8]   = inport_wr_m_q & {8{tag1_hit_m_w}};
        2'd2: data1_write_m_r[23:16]  = inport_wr_m_q & {8{tag1_hit_m_w}};
        2'd3: data1_write_m_r[31:24]  = inport_wr_m_q & {8{tag1_hit_m_w}};
        default: ;
    endcase
end
else if ((state_q == STATE_LOOKUP) && wrp_valid_q)
begin
    case (wrp_dwsel_q)       // only 0..3 now
        2'd0: data1_write_m_r[7:0]    = wrp_wmask_q & {8{wrp_hit_q[1]}};
        2'd1: data1_write_m_r[15:8]   = wrp_wmask_q & {8{wrp_hit_q[1]}};
        2'd2: data1_write_m_r[23:16]  = wrp_wmask_q & {8{wrp_hit_q[1]}};
        2'd3: data1_write_m_r[31:24]  = wrp_wmask_q & {8{wrp_hit_q[1]}};
        default: ;
    endcase
end
`else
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
`endif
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

`ifdef L2WR_UNIFIED_SETTLE
// STATE_WRITE (post-refill store) keeps the live combinational byte-WE. The LOOKUP store-hit
// byte-WE is REGISTERED: on the deferred fire cycle (wrp_valid_q) drive the per-byte enable
// from wrp_wmask_q & wrp_hit_q[2] at the registered doubleword wrp_dwsel_q — all flop outputs.
else if (state_q == STATE_WRITE)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])
        2'd0: data2_write_m_r[7:0]    = inport_wr_m_q & {8{tag2_hit_m_w}};
        2'd1: data2_write_m_r[15:8]   = inport_wr_m_q & {8{tag2_hit_m_w}};
        2'd2: data2_write_m_r[23:16]  = inport_wr_m_q & {8{tag2_hit_m_w}};
        2'd3: data2_write_m_r[31:24]  = inport_wr_m_q & {8{tag2_hit_m_w}};
        default: ;
    endcase
end
else if ((state_q == STATE_LOOKUP) && wrp_valid_q)
begin
    case (wrp_dwsel_q)
        2'd0: data2_write_m_r[7:0]    = wrp_wmask_q & {8{wrp_hit_q[2]}};
        2'd1: data2_write_m_r[15:8]   = wrp_wmask_q & {8{wrp_hit_q[2]}};
        2'd2: data2_write_m_r[23:16]  = wrp_wmask_q & {8{wrp_hit_q[2]}};
        2'd3: data2_write_m_r[31:24]  = wrp_wmask_q & {8{wrp_hit_q[2]}};
        default: ;
    endcase
end
`else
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
`endif
end

wire [255:0] data2_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{data_wr_dw_w}};

`ifndef DCACHE_2WAY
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
`else
assign data2_data_out_m_w = '0;  // DCACHE_2WAY: way2 data RAM removed
`endif

// Data RAM write enable (way 3)
reg [31:0] data3_write_m_r;
always @ *
begin
data3_write_m_r = 32'b0;

if (state_q == STATE_REFILL)
    data3_write_m_r = (`L2_REFILL_DATA_WE && replace_way_q == 2'd3) ? 32'hFFFFFFFF : 32'b0;

`ifdef L2WR_UNIFIED_SETTLE
// STATE_WRITE (post-refill store) keeps the live combinational byte-WE. The LOOKUP store-hit
// byte-WE is REGISTERED: on the deferred fire cycle (wrp_valid_q) drive the per-byte enable
// from wrp_wmask_q & wrp_hit_q[3] at the registered doubleword wrp_dwsel_q — all flop outputs.
else if (state_q == STATE_WRITE)
begin
    case (SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3])
        2'd0: data3_write_m_r[7:0]    = inport_wr_m_q & {8{tag3_hit_m_w}};
        2'd1: data3_write_m_r[15:8]   = inport_wr_m_q & {8{tag3_hit_m_w}};
        2'd2: data3_write_m_r[23:16]  = inport_wr_m_q & {8{tag3_hit_m_w}};
        2'd3: data3_write_m_r[31:24]  = inport_wr_m_q & {8{tag3_hit_m_w}};
        default: ;
    endcase
end
else if ((state_q == STATE_LOOKUP) && wrp_valid_q)
begin
    case (wrp_dwsel_q)
        2'd0: data3_write_m_r[7:0]    = wrp_wmask_q & {8{wrp_hit_q[3]}};
        2'd1: data3_write_m_r[15:8]   = wrp_wmask_q & {8{wrp_hit_q[3]}};
        2'd2: data3_write_m_r[23:16]  = wrp_wmask_q & {8{wrp_hit_q[3]}};
        2'd3: data3_write_m_r[31:24]  = wrp_wmask_q & {8{wrp_hit_q[3]}};
        default: ;
    endcase
end
`else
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
`endif
end

wire [255:0] data3_data_in_m_w = (state_q == STATE_REFILL) ? pmem_read_data_w : {4{data_wr_dw_w}};

`ifndef DCACHE_2WAY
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

`ifdef L2LKDBG
    // L2LKDBG (2026-06-21): pack the STATE_LOOKUP accept/escape root-cause taps.
    // Hazard wires (b2b_read_haz_w / settle1_haz_w / settle2_haz_w) and the escape
    // signals (lookup_escape_w / lookup_escape_cnt_q) are themselves `ifdef-gated by
    // DCACHE_B2B_STALL / L2RD_SETTLE_STALL{,2} / L2LOOKUP_ESCAPE; tie the corresponding
    // bit to 0 if its source macro is off so this block compiles standalone. All of
    // those macros ARE set in the lookupfix config, so all 11 bits are live there.
    wire dbg_lk_b2b_haz_w;
    wire dbg_lk_settle1_haz_w;
    wire dbg_lk_settle2_haz_w;
    wire dbg_lk_escape_w;
    wire dbg_lk_escape_inc_w;
`ifdef DCACHE_B2B_STALL
    assign dbg_lk_b2b_haz_w     = b2b_read_haz_w;
`else
    assign dbg_lk_b2b_haz_w     = 1'b0;
`endif
`ifdef L2RD_SETTLE_STALL
    assign dbg_lk_settle1_haz_w = settle1_haz_w;
`else
    assign dbg_lk_settle1_haz_w = 1'b0;
`endif
`ifdef L2RD_SETTLE_STALL2
    assign dbg_lk_settle2_haz_w = settle2_haz_w;
`else
    assign dbg_lk_settle2_haz_w = 1'b0;
`endif
`ifdef L2LOOKUP_ESCAPE
    assign dbg_lk_escape_w      = lookup_escape_w;
    // ARMED tell: tap a CONCRETE counter FF bit, NOT the (cnt != 0) reduction. The
    // reduction-OR net got constant-folded + left driverless by opt_design (the benign
    // mark_debug NDRV artifact), which would pin the captured bit to 0 and falsely read
    // "never armed". lookup_escape_cnt_q[4] is a real register output (never driverless)
    // that goes high once the no-progress timer reaches >=16 — well above any legal 1-3
    // cycle settle bubble, so it cleanly means "the escape counter armed and is climbing".
    assign dbg_lk_escape_inc_w  = lookup_escape_cnt_q[4];
`else
    assign dbg_lk_escape_w      = 1'b0;
    assign dbg_lk_escape_inc_w  = 1'b0;
`endif
    assign dbg_lk_o = {
        dbg_lk_settle2_haz_w,   // [10]
        dbg_lk_settle1_haz_w,   // [9]
        dbg_lk_b2b_haz_w,       // [8]
        dbg_lk_escape_inc_w,    // [7]
        dbg_lk_escape_w,        // [6]
        tag_hit_any_m_w,        // [5]
        (|inport_wr_m_q),       // [4]
        inport_rd_m_q,          // [3]
        (|inport_wr_i),         // [2]
        inport_rd_i,            // [1]
        inport_accept_o         // [0]
    };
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
//
// L2_RDSEL_TXNALIGN (2026-06-20, CVA6 cross-check F-1 hardening): make the read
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
`ifdef L2_RDSEL_TXNALIGN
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
`else
assign data_sel_q = inport_addr_m_q[4:3];
`endif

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
`ifdef L2SWAPDEFER_MISS_ON_ESCAPE
        // Suppress the hit-ack when the swap-defer escape reclassifies this op as a
        // miss: do NOT commit the pinned (wrong/adjacent) row; the forced REFILL
        // (next_state block) re-fetches the correct line and acks after READ.
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && tag_hit_any_m_w && !swapdefer_escape_miss_w)
            inport_ack_r = 1'b1;
`else
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && tag_hit_any_m_w)
            inport_ack_r = 1'b1;
`endif
        // L2_POISON_NOINSTALL: forced give-up completion. The errored refill did
        // not install a valid line -> this returning LOOKUP re-misses; ack the
        // demanding op ONCE (error_q high) so it retires as an access-fault
        // instead of re-refilling. giveup_ack_w is tied 0 when the macro is off.
        else if (giveup_ack_w)
            inport_ack_r = 1'b1;
`ifdef L2RD_WAYSEL_STALL
        // WAY-settle: suppress the read-hit ack for exactly one cycle on a same-set
        // different-way back-to-back consume, HOLDING the op in the M-stage (buffer
        // clear ~278 is keyed on inport_ack_r) so the 4:1 way mux gets a full second
        // settled cycle before data_rd_q latches. Strict one-shot (wayset_haz_w carries
        // !wayset_stalled_q) -> ack ALWAYS re-asserts next cycle, no deadlock. Only ever
        // suppresses a normal read HIT (wayset_haz_w requires tag_hit_any_m_w &&
        // inport_rd_m_q && no write); the give-up branch above (miss path) is untouched.
        if (wayset_haz_w)
            inport_ack_r = 1'b0;
`endif
`ifdef L2RD_UNIFIED_SETTLE
        // UNIFIED read-return settle: suppress the read-hit ack for one cycle on EVERY
        // read hit, HOLDING the op in the M-stage (buffer clear ~278 keys on inport_ack_r)
        // so the whole cone gets a full second settled cycle before data_rd_q latches.
        // Strict one-shot (usettle_haz_w carries !usettle_stalled_q) -> ack ALWAYS
        // re-asserts next cycle, no deadlock. READ hits only; give-up/miss path untouched.
        if (usettle_haz_w)
            inport_ack_r = 1'b0;
`endif
`ifdef L2_BRAM_OUTREG
        // BRAM-output-register read-latency bubble: suppress the read-hit ack for exactly
        // one cycle (outreg_haz_w one-shot), HOLDING the op in the M-stage (buffer clear
        // keys on inport_ack_r) so the +1 registered BRAM read produces this op's data
        // before data_rd_q latches on the following (released) cycle. Strict one-shot ->
        // ack ALWAYS re-asserts next cycle, no deadlock. READ hits only.
        if (outreg_haz_w)
            inport_ack_r = 1'b0;
`endif
`ifdef L2RD_UPPER_DBLSETTLE
        // UPPER-word double settle: suppress the read-hit ack while this hit still owes
        // settled cycles (dblsettle_held_q < HOLD), HOLDING the op in the M-stage (buffer
        // clear ~278 keys on inport_ack_r) so the whole read-return cone gets N full
        // settled cycles before data_rd_q latches. Ack ALWAYS re-asserts once the count
        // reaches HOLD (deterministic, not accept-gated) -> no deadlock. READ hits only;
        // the give-up/miss branch above (tag_hit=0 path) is untouched.
        if (dblsettle_haz_w)
            inport_ack_r = 1'b0;
`endif
`ifdef L2RD_DUALREAD_CHECK
        // DUAL-READ ack-suppress: hold the read hit in the M-stage (buffer clear ~278 keys
        // on inport_ack_r) while the double-read+compare has not yet seen two consecutive
        // agreeing samples of the pinned row. When they agree (or at the cap), dualrd_haz_w
        // de-asserts, inport_ack_r re-asserts, and data_rd_q latches the settled doubleword.
        // Strict/bounded (dualrd_cnt_q) -> ack ALWAYS re-asserts, no deadlock. READ hits only.
        if (dualrd_haz_w)
            inport_ack_r = 1'b0;
`endif
`ifdef L2WR_UNIFIED_SETTLE
        // REGISTERED-WRITE RAW hold: suppress the READ-hit ack (holding the read in the
        // M-stage, buffer clear ~278 keys on inport_ack_r) while it hits the same BRAM row
        // as an in-flight registered store write, until the write has committed and the
        // READ_FIRST 1-cycle registered read reflects it -> read-after-write correct.
        // Reads only; the STORE-hit ack is NOT suppressed (baseline store completion).
        // Self-clearing (writes drain while held) -> ack re-asserts, no deadlock.
        if (wrp_rd_hold_w)
            inport_ack_r = 1'b0;
`endif
`ifdef L2RD_CAPHOLD
        // CAPTURE-hold: suppress the read-hit ack for exactly ONE settle cycle (first-seen,
        // caphold_haz_w), HOLDING the op in the M-stage (buffer clear ~278 keys on
        // inport_ack_r) so the row is driven a full cycle; the pin then stays asserted
        // across the following ack/capture cycle (caphold_rdhit_w still 1) where ack
        // re-asserts and data_rd_q latches the settled, non-transitioning doubleword.
        // Strict one-shot (caphold_stalled_q) -> ack ALWAYS re-asserts, no deadlock.
        if (caphold_haz_w)
            inport_ack_r = 1'b0;
`endif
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

`ifdef L2RD_DUALREAD_CHECK
//-----------------------------------------------------------------
// L2RD_DUALREAD_CHECK data_r-dependent part (declaration + hold discipline are above).
// Two consecutive samples of the pinned row (data_r vs last cycle's data_r) that AGREE =
// the read-out cone has settled to a stable, self-consistent value -> safe to consume.
//-----------------------------------------------------------------
assign dualrd_agree_w = dualrd_have_q && (data_r == dualrd_prev_q);
// Still hold this read hit?  Demand read: until two consecutive samples agree (bounded by
// DUALRD_MAX).  HPTW/PTE read: exactly ONE settle cycle (no compare loop, walker-safe).
// At the cap (dualrd_cnt_q == DUALRD_MAX) haz=0 -> unconditional consume (no deadlock).
assign dualrd_haz_w = dualrd_rdhit_w && (dualrd_cnt_q < DUALRD_MAX)
                    && ( dualrd_hptw_w ? (dualrd_cnt_q < 3'd1) : !dualrd_agree_w );
always @ (posedge clk_i)
if (rst_i)
begin
    dualrd_prev_q <= 64'b0;
    dualrd_have_q <= 1'b0;
    dualrd_cnt_q  <= 3'b0;
end
else if (dualrd_rdhit_w)
begin
    // Remember this cycle's fully-muxed doubleword as the sample to compare next cycle.
    dualrd_prev_q <= data_r;
    dualrd_have_q <= 1'b1;
    // Advance the hold counter while owed (haz=1); on the consume cycle (haz=0) reset it
    // so the NEXT read hit starts a fresh double-read.
    dualrd_cnt_q  <= dualrd_haz_w ? (dualrd_cnt_q + 3'b1) : 3'b0;
end
else
begin
    // No read hit in the M-stage (miss / refill / store / idle) -> reset the compare state.
    dualrd_prev_q <= 64'b0;
    dualrd_have_q <= 1'b0;
    dualrd_cnt_q  <= 3'b0;
end
`endif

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
`ifdef LDRET_COLSETTLE_FIX
reg        ldret_col_dly_q;   // one-shot: a colliding-write bubble was inserted
//-----------------------------------------------------------------
// LDRET_COLSETTLE_FIX (2026-06-24): silicon read-return COLLIDING-WRITE settle.
//
// ROOT CAUSE (traced from the routed netlist; NOT reproducible in zero-delay sim).
// The common read-return latch data_rd_q <= data_r captures the way+word merge
// of dataN_data_out_m_w on the SAME edge the data RAM commits a same-row store-hit
// WRITE. On a same-row collision (PORT0 read row == PORT1 write row, PORT1 actively
// writing), data0_o is NOT the clean BRAM sync read — it is the BRAMCOLFIX /
// HPTW_STORE_ORDER_FIX combinational WRITE_FIRST byte-merge (ram_read0_q masked-
// merged with the LIVE data1_i write bytes; l2_cache_data_ram.sv:178-244). That
// merge feeds the 4:1 way mux -> 4:1 word mux -> data_r, a deep cone that on real
// route skew is still HALF-SETTLED at the capture edge. data_rd_q then latches a
// half-merged doubleword (some bytes pre-write, some post-write) -> a WILD value.
// Both the plain-lw return (dcache_rdata_raw <- data_rd_q) and the AMO operand read
// (amo_rdata_latched <- mem_rdata_mem_cache <- data_rd_q, lsu.sv:173) take this
// SAME data_rd_q, so the AMO's extra downstream settle flop (lsu.sv:220) faithfully
// propagates the corruption -> the refcount_t(amoadd.w)/lockref(lw;sw) wild value
// in vfs_caches_init -> "refcount_t: saturated" Oops. Zero-delay sim is clean by
// construction (the dual-port collision is deterministically READ-FIRST and the
// byte merge settles instantly), so the cure cannot be made to FAIL->PASS in sim;
// this guard is REGRESSION-only verified (70/70 + directed + module TB green).
//
// THE FIX: on a same-row colliding-write capture cycle, DO NOT latch the half-
// settled merge. Hold data_rd_q (skip the load) and delay the read ack one extra
// cycle (ldret_col_dly_q) so the consumer waits. On the FOLLOWING cycle the store
// has fully committed into the BRAM and PORT1 is no longer writing this row (the
// store left the M-stage / wb2b bubble), so data_r is the clean, fully-settled
// post-write read -> latch THAT and ack then. The held read row is kept stable
// across the bubble by the same upstream hold that L2RD_SETTLE_STALL / wb2b rely
// on (the unaccepted X-stage request is re-presented), so the re-latched value is
// still this row's data. BOTH the plain-lw and AMO paths are covered because they
// share data_rd_q.
//
// BOUNDED / no deadlock: ldret_col_dly_q is a STRICT one-shot — it can only be set
// when a real collision capture is detected (ldret_colhaz_w) and is cleared
// unconditionally the very next cycle. It can never chain (the set condition
// requires inport_ack_r AND an active same-row store write, which cannot persist
// for two consecutive capture edges once the one-shot has inserted its bubble),
// so a read incurs AT MOST one extra cycle, and ONLY on an actual colliding write.
//
// NORMAL (non-colliding) LOAD IS UNAFFECTED: ldret_colhaz_w is 0 (no same-row
// store write), so data_rd_q latches data_r and ack_dly_q arms on the SAME cycle
// exactly as plain LDRET_ACKLATCH -> identical latency, identical cycle count.
// MACRO-OFF: byte-identical (the haz wire, the one-shot flop, and the latch/ack
// guards are all `ifdef-gated).
//-----------------------------------------------------------------
// A same-row store-hit WRITE is committing into the data RAM this cycle: M-stage
// holds a write that hits the tag in STATE_LOOKUP (PORT1 actively writing), and the
// X-stage read row driving PORT0 (data_addr_x_r) equals the PORT1 write row
// (data_addr_m_r) -- exactly the l2_cache_data_ram col0 condition. The collision
// corrupts the latch only when a read return is actually being captured this cycle
// (inport_ack_r), so gate on that and exclude the cycle we already inserted the
// bubble (one-shot).
wire ldret_store_wr_w = (state_q == STATE_LOOKUP) && (|inport_wr_m_q)
                        && tag_hit_any_m_w;
wire ldret_colhaz_w   = inport_ack_r && ldret_store_wr_w && !ldret_col_dly_q
                        && (data_addr_x_r[CACHE_DATA_ADDR_W-1:3]
                            == data_addr_m_r[CACHE_DATA_ADDR_W-1:3]);
`endif
always @ (posedge clk_i)
if (rst_i)
begin
    data_rd_q <= 64'b0;
    ack_dly_q <= 1'b0;
`ifdef LDRET_COLSETTLE_FIX
    ldret_col_dly_q <= 1'b0;
`endif
end
else
begin
`ifdef LDRET_COLSETTLE_FIX
    // One-shot bubble: armed ONLY on a real colliding-write capture cycle, cleared
    // unconditionally the next cycle. While armed (this set cycle) the half-settled
    // merge is NOT latched and the ack is held; the value is re-captured cleanly on
    // the following (post-commit, no-collision) cycle.
    ldret_col_dly_q <= ldret_colhaz_w;
    // Latch the fully-selected doubleword only on a real combinational hit, so
    // a non-ack cycle (miss/refill) cannot overwrite a just-acked value before
    // the core has sampled it. SKIP the latch on a colliding-write capture cycle
    // (ldret_colhaz_w) so the half-settled byte-merge is never captured.
    if (inport_ack_r && !ldret_colhaz_w)
        data_rd_q <= data_r;
`else
    // Latch the fully-selected doubleword only on a real combinational hit, so
    // a non-ack cycle (miss/refill) cannot overwrite a just-acked value before
    // the core has sampled it.
    if (inport_ack_r)
        data_rd_q <= data_r;
`endif
`ifdef HPTW_STALE_ACK_FIX
    // HPTW_STALE_ACK_FIX (2026-06-17): the +1-delayed EXTERNAL ack is for READ
    // hits ONLY. A STORE hit must NOT arm ack_dly_q, otherwise its +1 delayed ack
    // pulses on the NEXT cycle carrying the stale Read-First data_rd_q and can
    // coincide with a freshly-presented SelHPTW read (stale-acks-seen). A store's
    // ack is delivered same-cycle (combinationally) at the external port below, so
    // there is no lingering store-ack pulse to masquerade as a read's data ack.
    // See the external inport_ack_o assignment + the design note below.
`ifdef LDRET_COLSETTLE_FIX
    // Hold the read ack on the colliding-write capture cycle: the +1 ack is delayed
    // one extra cycle so the consumer waits for the settled re-capture. The ack the
    // skipped cycle would have produced is delivered next cycle from ldret_col_dly_q.
    ack_dly_q <= (inport_ack_r && inport_rd_m_q && !ldret_colhaz_w) || ldret_col_dly_q;
`else
    ack_dly_q <= inport_ack_r && inport_rd_m_q;
`endif
`else
`ifdef LDRET_COLSETTLE_FIX
    ack_dly_q <= (inport_ack_r && !ldret_colhaz_w) || ldret_col_dly_q;
`else
    ack_dly_q <= inport_ack_r;
`endif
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
        // Previous access missed in the cache. L2_POISON_NOINSTALL: do NOT
        // re-refill on the cycle we force-complete a gave-up op (giveup_ack_w);
        // it retires as an access-fault instead of looping. giveup_ack_w==0 when
        // the macro is off -> byte-identical.
`ifdef L2SWAPDEFER_MISS_ON_ESCAPE
        // Treat a swap-defer-escape op as a miss so the correct line is refilled
        // (instead of committing pinned-row data on a coincidental adjacent hit).
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && (!tag_hit_any_m_w || swapdefer_escape_miss_w) && !giveup_ack_w)
`else
        if ((inport_rd_m_q || (inport_wr_m_q != 8'b0)) && !tag_hit_any_m_w && !giveup_ack_w)
`endif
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

`ifdef HPTW_NATIVE_INTACK
// HPTW_NATIVE_INTACK: drive the data-coupled internal ack out. inport_ack_r is the
// combinational LOOKUP-hit ack (~1862); under LDRET_ACKLATCH it is the SAME cycle
// that data_rd_q latches data_r (~1947), so when data_path registers this one cycle
// the resulting own-ack aligns exactly with inport_data_rd_o (= data_rd_q). It does
// NOT skew relative to the data the way the external +1 ack_dly_q net can on silicon.
assign inport_ack_internal_o = inport_ack_r;
`endif

`ifdef DIAG_MEM
//-----------------------------------------------------------------
// DIAG_MEM (2026-06-19): L2 data-RAM STORAGE + READ-OUT observability.
//
// The 64-bit L2 read doubleword is assembled from 4 RAMB36 tiles (16b each), so on
// a read-row transition the high tiles can be last to settle and the way+word mux
// output (data_r) latches a zeroed high word (0xffffffff_xxxx -> 0x00000000_xxxx).
// These taps capture, registered ONE cycle (static flop) before the ILA samples:
//   - dbg_m_rdata     = data_r  (combinational read-out, the way+word mux output;
//                       its 4 16-bit slices [15:0]/[31:16]/[47:32]/[63:48] are the
//                       per-tile lanes -> shows WHICH tile drops)
//   - dbg_m_data_rd   = inport_data_rd_o (the registered value the core consumes;
//                       under LDRET_ACKLATCH = data_rd_q, else = data_r). Comparing
//                       it to dbg_m_rdata shows whether the +1 latch heals the drop.
//   - dbg_m_wdata     = data0_data_in_m_w[63:0] (the value being written into the
//                       data RAM: refill line-fill OR store lane) + dbg_m_waddr +
//                       dbg_m_wbe -> the LAST value written to a row, to compare to
//                       what is read back from the SAME row (correlate by raddr/waddr).
// DISTINGUISHING (M storage) vs (R read-out) vs (W write):
//   - dbg_m_wdata high word at dbg_m_waddr X is 0xffffffff, and a later read of the
//     same row (dbg_m_raddr==X) returns dbg_m_rdata high word 0x00000000 with the
//     row-transition flag set  =>  (R) READ-OUT / tile-skew (storage was fine).
//   - dbg_m_wdata high word is already 0x00000000 at the write port  =>  (W/M) the
//     wrong value was written / stored (the drop is upstream of the read-out).
// dbg_m_rd_drop is the corruption signature on the consumed value; gated with the
// row-transition flag (dbg_m_rd_rowtrans_drop) it pins the tile-skew event. PC-less
// by design (this is the memory stage). All macro-off paths byte-identical; in
// zero-delay sim the high word always settles so dbg_m_rd_drop never fires (a 1 is
// unambiguous silicon proof). See DIAGMEM_ILA_2026_06_19.md.
//-----------------------------------------------------------------
// active 64-bit lane within the line (same select as the way/word read mux source)
wire [1:0]  diagmem_lane_w = SelHPTW_m_q ? inport_paddr_m_q[4:3] : inport_addr_m_q[4:3];
// OR the per-way 32-bit write strobes (a write in ANY way is visible), then pick the
// active lane's 8 byte-enables.
wire [31:0] diagmem_strb_or_w = data0_write_m_r | data1_write_m_r
                              | data2_write_m_r | data3_write_m_r;
wire [ 7:0] diagmem_wbe_w     = diagmem_strb_or_w[diagmem_lane_w*8 +: 8];
// read active this cycle: a buffered read presented to a LOOKUP-class lookup.
wire        diagmem_re_w      = inport_rd_m_q && (state_q == STATE_LOOKUP);
// read row this cycle vs last cycle (the suspected tile-skew trigger). settle1_*
// nets exist only under L2RD_SETTLE_STALL; recompute locally so DIAG_MEM is
// self-contained regardless of which settle macro is on.
wire [CACHE_DATA_ADDR_W-1-3:0] diagmem_xrow_w = data_addr_x_r[CACHE_DATA_ADDR_W-1:3];
reg  [CACHE_DATA_ADDR_W-1-3:0] diagmem_prevrow_q;
always @ (posedge clk_i)
    if (rst_i) diagmem_prevrow_q <= {(CACHE_DATA_ADDR_W-3){1'b0}};
    else       diagmem_prevrow_q <= diagmem_xrow_w;
wire        diagmem_rowtrans_w = (diagmem_xrow_w != diagmem_prevrow_q);
// corruption signature on the value the core consumes (registered return).
wire        diagmem_rd_drop_w  = diagmem_re_w && (inport_data_rd_o[63:32] == 32'h0)
                                              &&  inport_data_rd_o[31];

reg [63:0] dbg_m_rdata_q;
reg [63:0] dbg_m_data_rd_q;
reg [63:0] dbg_m_wdata_q;
reg [13:0] dbg_m_raddr_q;
reg [13:0] dbg_m_waddr_q;
reg [ 7:0] dbg_m_wbe_q;
reg        dbg_m_re_q;
reg        dbg_m_we_q;
reg        dbg_m_ack_q;
reg        dbg_m_rowtrans_q;
reg [ 3:0] dbg_m_data_rd_hi_q;
reg        dbg_m_rd_drop_q;
reg        dbg_m_rd_rowtrans_drop_q;
reg [ 3:0] dbg_m_wayhit_q;
always @ (posedge clk_i)
begin
    if (rst_i) begin
        dbg_m_wayhit_q           <= 4'b0;
        dbg_m_rdata_q            <= 64'b0;
        dbg_m_data_rd_q          <= 64'b0;
        dbg_m_wdata_q            <= 64'b0;
        dbg_m_raddr_q            <= 14'b0;
        dbg_m_waddr_q            <= 14'b0;
        dbg_m_wbe_q              <= 8'b0;
        dbg_m_re_q               <= 1'b0;
        dbg_m_we_q               <= 1'b0;
        dbg_m_ack_q              <= 1'b0;
        dbg_m_rowtrans_q         <= 1'b0;
        dbg_m_data_rd_hi_q       <= 4'b0;
        dbg_m_rd_drop_q          <= 1'b0;
        dbg_m_rd_rowtrans_drop_q <= 1'b0;
    end else begin
        dbg_m_rdata_q            <= data_r;
        dbg_m_data_rd_q          <= inport_data_rd_o;
        dbg_m_wdata_q            <= data0_data_in_m_w[63:0];
        dbg_m_raddr_q            <= {{(14-CACHE_DATA_ADDR_W){1'b0}}, data_addr_x_r};
        dbg_m_waddr_q            <= {{(14-CACHE_DATA_ADDR_W){1'b0}}, data_addr_m_r};
        dbg_m_wbe_q              <= diagmem_wbe_w;
        dbg_m_re_q               <= diagmem_re_w;
        dbg_m_we_q               <= |diagmem_strb_or_w;
        dbg_m_ack_q              <= inport_ack_o;
        dbg_m_rowtrans_q         <= diagmem_rowtrans_w;
        dbg_m_data_rd_hi_q       <= {inport_data_rd_o[63], inport_data_rd_o[48],
                                     inport_data_rd_o[40], inport_data_rd_o[32]};
        dbg_m_rd_drop_q          <= diagmem_rd_drop_w;
        dbg_m_rd_rowtrans_drop_q <= diagmem_rd_drop_w && diagmem_rowtrans_w;
        dbg_m_wayhit_q           <= {tag3_hit_m_w, tag2_hit_m_w, tag1_hit_m_w, tag0_hit_m_w};
    end
end
assign dbg_m_rdata_o            = dbg_m_rdata_q;
assign dbg_m_data_rd_o          = dbg_m_data_rd_q;
assign dbg_m_wdata_o            = dbg_m_wdata_q;
assign dbg_m_raddr_o            = dbg_m_raddr_q;
assign dbg_m_waddr_o            = dbg_m_waddr_q;
assign dbg_m_wbe_o              = dbg_m_wbe_q;
assign dbg_m_re_o               = dbg_m_re_q;
assign dbg_m_we_o               = dbg_m_we_q;
assign dbg_m_ack_o              = dbg_m_ack_q;
assign dbg_m_rd_rowtrans_o      = dbg_m_rowtrans_q;
assign dbg_m_data_rd_hi_o       = dbg_m_data_rd_hi_q;
assign dbg_m_rd_drop_o          = dbg_m_rd_drop_q;
assign dbg_m_rd_rowtrans_drop_o = dbg_m_rd_rowtrans_drop_q;
assign dbg_m_wayhit_o           = dbg_m_wayhit_q;
`endif

`ifdef DIAG_CONSUME
//-----------------------------------------------------------------
// DIAG_CONSUME (2026-06-19): STAGE 1 tap = data_r (combinational way+word mux out).
// Exposed raw (combinational) so data_path.sv can align it to the ROB-capture edge.
// Pure observation; no functional change. See DIAG_CONSUME_ILA_2026_06_19.md.
//-----------------------------------------------------------------
assign dbg_c_data_r_o = data_r;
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

`ifdef L2_POISON_NOINSTALL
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
`endif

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
