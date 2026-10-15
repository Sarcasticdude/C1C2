///////////////////////////////////////////
// cvw_core_adapter.sv
//
// Concordia-2 glue (2026-07-28), NOT part of upstream CVW.
//
// Purpose: Translate our l2_cache-style core inport (accept/ack, 64-bit word,
//          8-bit byte mask) to/from the CVW `cache` module's STALL-pipelined
//          core interface (CacheRW / NextSet / PAdr / ByteMask / WriteData /
//          CacheStall / ReadDataWord).
//
// CVW timing model (with the vendored REGISTERED-DATA SRAM read): the SRAM read
// address is captured on the clock edge and the tag/data appear the NEXT cycle.
// So a request needs one "address-setup" cycle (present the set index on NextSet)
// before the operation cycle (assert CacheRW on the held PAdr). This adapter is a
// 2-state FSM: C_IDLE presents the incoming set index (address setup, no commit)
// and C_ACTIVE holds PAdr/CacheRW/NextSet STABLE and asserts the operation until
// CacheStall deasserts (hit: 1 cycle; miss: FSM sequences the line fill). Holding
// the address stable through CacheStall is the stable-address-through-capture
// property the SoC requires.
//
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
////////////////////////////////////////////////////////////////////////////////////////////////

module cvw_core_adapter #(
  parameter int PA_BITS = 32,
  parameter int WORDLEN = 64,
  parameter int SETIDX  = 12,  // NextSet width (low VA index bits used by CVW $)
  parameter bit IDLE_PADR_Q = 1'b0, // ICACHE_PADR_Q / DCACHE_PADR_Q: PAdr from addr_q in C_IDLE
  parameter bit IDLE_WR_Q   = 1'b0, // DCACHE_PADR_Q: ByteMask/WriteData from registers in C_IDLE
  parameter bit IDLE_CAPTURE = 1'b0 // DC_IDLE_CAPTURE: capture the request on every C_IDLE cycle
)(
  input  logic                  clk,
  input  logic                  reset,          // active-high

  // ---- l2_cache-style core inport ----
  input  logic [31:0]           inport_addr_i,
  input  logic [63:0]           inport_data_wr_i,
  input  logic                  inport_rd_i,
  input  logic [7:0]            inport_wr_i,     // byte-enable mask (write when nonzero)
  input  logic                  SelHPTW_i,
  output logic [63:0]           inport_data_rd_o,
  output logic                  inport_accept_o,
  output logic                  inport_ack_o,
  output logic                  inport_error_o,

  // ---- CVW `cache` core-side interface ----
  output logic [1:0]            CacheRW,         // [1]=Read, [0]=Write
  output logic [SETIDX-1:0]     NextSet,         // set index for the registered SRAM read
  output logic [PA_BITS-1:0]    PAdr,            // physical address (tag compare)
  output logic [WORDLEN/8-1:0]  ByteMask,        // write byte enables
  output logic [WORDLEN-1:0]    WriteData,
  output logic                  SelHPTW,
  output logic                  FlushStage,
  output logic                  Stall,
  input  logic [WORDLEN-1:0]    ReadDataWord,
  input  logic                  CacheStall,
  input  logic                  CacheCommitted
);

  // Under CVW_DATA_DOREG the DATA SRAM read is latency-2 (BRAM DOA_REG, anti-tear),
  // so an extra address-setup-hold cycle (C_WAIT) is inserted before C_ACTIVE to let
  // the second register stage settle. CacheRW is asserted ONLY in C_ACTIVE (one
  // cycle) so the cache FSM commits the hit / LRU exactly once. The tag SRAM stays
  // latency-1; holding the address stable across C_IDLE+C_WAIT keeps tag/valid/dirty
  // and the latency-2 data JOINTLY valid on the single C_ACTIVE hit-check cycle.
  typedef enum logic [1:0] {C_IDLE, C_WAIT, C_ACTIVE} cstate_t;
  cstate_t          st_q, st_n;

  logic [31:0]      addr_q;
  logic [63:0]      wdata_q;
  logic [7:0]       bmask_q;
  logic             rd_q, wr_q;

  wire              wrreq = (|inport_wr_i);
  wire              req   = inport_rd_i | wrreq;

  // Static tie-offs: this glue never externally stalls/flushes the CVW cache;
  // the cache's own CacheStall sequences multi-cycle misses.
  assign Stall          = 1'b0;
  assign FlushStage     = 1'b0;
  // ICACHE_PADR_Q: with PAdr taken from addr_q in C_IDLE, SelHPTW=1 would index the PREVIOUS
  // request's set (cache.sv:112-121). Tie it off: NextSet already carries the same set bits
  // as PAdr in every state, so SelHPTW is a functional no-op here today.
  // The D$ (DCACHE_PADR_Q, 2026-10-08) uses the same mechanism: its SelHPTW_i is
  // dcache_mode_pipt, 1 for all M-mode/bare work, and its set bits [11:5] equal NextSet's too.
`ifdef ICACHE_PADR_Q
 `define CVW_ADAPTER_IDLE_PADR
`endif
`ifdef DCACHE_PADR_Q
 `define CVW_ADAPTER_IDLE_PADR
`endif
`ifdef CVW_ADAPTER_IDLE_PADR
  assign SelHPTW        = IDLE_PADR_Q ? 1'b0 : SelHPTW_i;
`else
  assign SelHPTW        = SelHPTW_i;
`endif
  assign inport_error_o = 1'b0;

  // ---- state + request latch ----
  always_ff @(posedge clk) begin
    if (reset) begin
      st_q    <= C_IDLE;
      addr_q  <= '0;
      wdata_q <= '0;
      bmask_q <= '0;
      rd_q    <= 1'b0;
      wr_q    <= 1'b0;
    end else begin
      st_q <= st_n;
      // IDLE_CAPTURE (DC_IDLE_CAPTURE, 2026-10-15): the enable was C_IDLE & req, and req carries the
      // live D-TLB -> PA -> PMA (is_dcacheable) -> wrreq cone onto ~100 clock enables (m150_r1
      // signoff -1.000: lsu amo_q -> lsu_txn_busy -> dmmu VA -> D-TLB -> PMA -> wrreq -> addr_q CE).
      // The registers are read only after a request (C_ACTIVE / C_WAIT) and, in C_IDLE, by the
      // IDLE_PADR_Q / IDLE_WR_Q legs, which are don't-care there (CacheRW = 00). Capturing on every
      // idle cycle leaves the request cycle's capture -- the only one ever read -- unchanged.
      if ((st_q == C_IDLE) && (req || IDLE_CAPTURE)) begin
        addr_q  <= inport_addr_i;
        wdata_q <= inport_data_wr_i;
        bmask_q <= inport_wr_i;
        rd_q    <= inport_rd_i;
        wr_q    <= wrreq;
      end
    end
  end

`ifndef SYNTHESIS
  // IDLE_CAPTURE: outside C_IDLE the registers must hold what the original (C_IDLE & req) capture held
  logic [31:0] ref_addr_q; logic [63:0] ref_wdata_q; logic [7:0] ref_bmask_q; logic ref_rd_q, ref_wr_q;
  always_ff @(posedge clk)
    if ((st_q == C_IDLE) && req) begin
      ref_addr_q <= inport_addr_i; ref_wdata_q <= inport_data_wr_i; ref_bmask_q <= inport_wr_i;
      ref_rd_q <= inport_rd_i; ref_wr_q <= wrreq;
    end
  if (IDLE_CAPTURE) begin : g_idle_capture_sva
    a_idle_capture: assert property (@(posedge clk) disable iff (reset)
      (st_q != C_IDLE) |-> (addr_q == ref_addr_q) && (wdata_q == ref_wdata_q) && (bmask_q == ref_bmask_q)
                           && (rd_q == ref_rd_q) && (wr_q == ref_wr_q));
  end
`endif

  // ---- next state ----
  always_comb begin
    st_n = st_q;
    case (st_q)
`ifdef CVW_DATA_DOREG
      C_IDLE:   if (req)         st_n = C_WAIT;    // extra setup-hold for latency-2 data
      C_WAIT:                    st_n = C_ACTIVE;
`else
      C_IDLE:   if (req)         st_n = C_ACTIVE;
`endif
      C_ACTIVE: if (!CacheStall) st_n = C_IDLE;
      default:                   st_n = C_IDLE;
    endcase
  end

  // ---- cache-side request drive ----
  // C_IDLE: address-setup only (present incoming index on NextSet, no operation).
  // C_ACTIVE: assert CacheRW on the held physical address, stable until CacheStall
  // deasserts.
  always_comb begin
    if (st_q == C_ACTIVE) begin
      CacheRW   = {rd_q, wr_q};                       // [1]=Read, [0]=Write
      NextSet   = addr_q[SETIDX-1:0];
      PAdr      = addr_q[PA_BITS-1:0];
      ByteMask  = wr_q ? bmask_q : {(WORDLEN/8){1'b1}};
      WriteData = wdata_q;
`ifdef CVW_DATA_DOREG
    end else if (st_q == C_WAIT) begin
      // Extra setup-hold: keep the LATCHED address stable (so the SRAM read pipeline
      // stays pinned to this line) but do NOT commit (CacheRW=00) until C_ACTIVE.
      CacheRW   = 2'b00;
      NextSet   = addr_q[SETIDX-1:0];
      PAdr      = addr_q[PA_BITS-1:0];
      ByteMask  = wr_q ? bmask_q : {(WORDLEN/8){1'b1}};
      WriteData = wdata_q;
`endif
    end else begin
      CacheRW   = 2'b00;                              // no commit during setup
      NextSet   = inport_addr_i[SETIDX-1:0];
      // ICACHE_PADR_Q (2026-10-07): the live inport_addr_i on PAdr closed all 5 combinational
      // loops of the fmax50 netlist (current_pc -> tag compare / word select -> inst_if ->
      // iadu is_comp -> corrected_pc_if1 -> immu -> current_pc). PAdr is functionally unused
      // here: CacheRW=00 gates Hit/AnyMiss (cachefsm.sv:97), ack and read data are only taken
      // in C_ACTIVE, and SelAdr* is 0 in STATE_ACCESS without CacheRW (cachefsm.sv:206-215)
      // except the first post-reset cycle, when every valid bit is 0. NextSet stays live so
      // the registered SRAM read keeps its latency.
`ifdef CVW_ADAPTER_IDLE_PADR
      PAdr      = IDLE_PADR_Q ? addr_q[PA_BITS-1:0] : inport_addr_i[PA_BITS-1:0];
`else
      PAdr      = inport_addr_i[PA_BITS-1:0];
`endif
      // DCACHE_PADR_Q: ByteMask/WriteData reach the RAMs only through SetValid/SetDirty, which
      // need a C_ACTIVE operation (FETCH/WRITEBACK/WRITE_LINE hold CacheStall, so the adapter is
      // still C_ACTIVE there). The live D$ byte mask carries dcache_wr_gated (DTLBMissM,
      // is_dcacheable, dmmu_serve_mem) to the BRAM write enables; registered copies cut that.
`ifdef DCACHE_PADR_Q
      ByteMask  = IDLE_WR_Q ? (wr_q ? bmask_q : {(WORDLEN/8){1'b1}})
                            : (wrreq ? inport_wr_i : {(WORDLEN/8){1'b1}});
      WriteData = IDLE_WR_Q ? wdata_q : inport_data_wr_i;
`else
      ByteMask  = wrreq ? inport_wr_i : {(WORDLEN/8){1'b1}};
      WriteData = inport_data_wr_i;
`endif
    end
  end

  // ---- responses ----
  assign inport_accept_o  = (st_q == C_IDLE);                 // ready to take a request
  assign inport_ack_o     = (st_q == C_ACTIVE) & ~CacheStall; // completion pulse
  assign inport_data_rd_o = ReadDataWord;

  // CacheCommitted is informational for the outer pipeline; unused here.
  wire _unused_cc = CacheCommitted;

endmodule
