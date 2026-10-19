///////////////////////////////////////////
// cvw_cache_wrap.sv
//
// Concordia-2 glue (2026-07-28), NOT part of upstream CVW.
//
// Purpose: Drop-in-shaped wrapper around the vendored CVW L1 `cache` (used here as
//          our write-back L2 D-cache). Port names/widths match l2_cache.sv so this
//          module can replace `dcache_inst` in data_path.sv. Internally it wires:
//
//     cvw_core_adapter  <-> cache          (STALL-pipelined core interface)
//     cache             <-> ahbcacheinterface (CVW cache<->AHB bus fsm)
//     ahbcacheinterface <-> cvw_ahb_to_memout (AHB burst -> 256-bit mem_out line)
//
//   Fixed minimal geometry: 128 sets x 4 ways x 256-bit line, 64-bit word, PA=32,
//   AHBW=64 (4 beats/line). A compile-time WIDTH ASSERTION fails elaboration on any
//   mismatch (no silent truncation).
//
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
////////////////////////////////////////////////////////////////////////////////////////////////

module cvw_cache_wrap #(
  parameter AXI_ID = 0               // accepted for l2_cache drop-in parity; unused
) (
  // ---- Common ----
  input           clk_i,
  input           rst_i,             // active-high
  input           dbg_mode_i,        // accepted for drop-in parity; ignored here
  input           fencei_flush_i,    // fence.i drain request
  output          fencei_l1_busy_o,  // 1 while this L1's whole-cache dirty write-back is pending/running
  input           SelHPTW,

  // ---- CORE INPORT (l2_cache-compatible) ----
  input  [ 31:0]  inport_addr_i,
  input  [ 63:0]  inport_data_wr_i,
  input           inport_rd_i,
  input  [  7:0]  inport_wr_i,
  output [ 63:0]  inport_data_rd_o,
  output          inport_accept_o,
  output          inport_ack_o,
  output          inport_error_o,

  // ---- MEMORY-SIDE 256-bit whole-line handshake (l2_cache-compatible) ----
  output          mem_out_wr_o,
  output          mem_out_rd_o,
  output [ 31:0]  mem_out_addr_o,
  output [255:0]  mem_out_write_data_o,
  input           mem_out_accept_i,
  input           mem_out_ack_i,
  input           mem_out_error_i,
  input  [255:0]  mem_out_read_data_i
  // ---- ifdef-gated ports mirroring l2_cache.sv (honor the SAME ifdefs so the
  //      dcache_inst connections in data_path.sv match exactly per build) ----
  ,output         store_settled_o
  ,output         inport_ack_internal_o
  // PMU: {CacheMiss pulse, CacheAccess, CacheStall, refill bus request, write-back bus request}
  ,output [4:0]   perf_o
);

  // -------------------------------------------------------------------------
  // Fixed minimal geometry
  // -------------------------------------------------------------------------
  localparam int PA_BITS         = 32;
  localparam int LINELEN         = 256;
  localparam int NUMSETS         = 128;
  localparam int NUMWAYS         = 4;
  localparam int WORDLEN         = 64;
  localparam int LOGBWPL         = 2;      // log2(BEATSPERLINE)
  localparam int MUXINTERVAL     = 64;
  localparam int READ_ONLY_CACHE = 0;
  localparam int USE_SRAM        = 0;
  localparam int CACHE_SRAMLEN   = 128;    // LINELEN/CACHE_SRAMLEN = 2 sub-RAMs/way

  localparam int AHBW            = 64;
  localparam int BEATSPERLINE    = 4;
  localparam int AHBWLOGBWPL     = 2;      // log2(BEATSPERLINE)
  localparam int LLEN            = 64;
  localparam int LLENPOVERAHBW   = 1;      // LLEN/AHBW
  localparam int BURST_EN        = 1;
  localparam int BYTEMASK_W      = WORDLEN/8;

  // -------------------------------------------------------------------------
  // Compile-time WIDTH ASSERTIONS — a mismatch MUST fail elaboration, never
  // silently truncate. Module-scope generate `if` + elaboration $fatal so the
  // check is hard-fatal even under --Wno-fatal (a plain $error would only warn).
  // -------------------------------------------------------------------------
  if (LINELEN != 256)               $fatal(1, "cvw_cache_wrap: LINELEN must be 256 (got %0d)", LINELEN);
  if (WORDLEN != 64)                $fatal(1, "cvw_cache_wrap: WORDLEN must be 64 (got %0d)", WORDLEN);
  if (PA_BITS != 32)                $fatal(1, "cvw_cache_wrap: PA_BITS must be 32 (got %0d)", PA_BITS);
  if (BYTEMASK_W != 8)              $fatal(1, "cvw_cache_wrap: ByteMask width must be 8 (got %0d)", BYTEMASK_W);
  if (AHBW*BEATSPERLINE != LINELEN) $fatal(1, "cvw_cache_wrap: AHBW*BEATSPERLINE must equal LINELEN (%0d*%0d != %0d)", AHBW, BEATSPERLINE, LINELEN);

  wire reset   = rst_i;      // CVW cache reset is active-high
  wire hresetn = ~rst_i;     // AHB reset is active-low

  // -------------------------------------------------------------------------
  // Interconnect nets
  // -------------------------------------------------------------------------
  // core-adapter <-> cache
  logic [1:0]           w_CacheRW;
  logic [11:0]          w_NextSet;
  logic [PA_BITS-1:0]   w_PAdr;
  logic [WORDLEN/8-1:0] w_ByteMask;
  logic [WORDLEN-1:0]   w_WriteData;
  logic                 w_SelHPTW;
  logic                 w_FlushStage;
  logic                 w_Stall;
  logic [WORDLEN-1:0]   w_ReadDataWord;
  logic                 w_CacheStall;
  logic                 w_perf_miss, w_perf_access;   // PMU
  logic                 w_CacheCommitted;

  // core-adapter raw response (pre read-data-hold / pre drop-in wiring)
  logic [63:0]          w_inport_rdata;
  logic                 w_inport_ack;

  // cache <-> ahbcacheinterface
  logic                 w_CacheBusAck;
  logic                 w_SelBusBeat;
`ifdef DC_WORDSEL_SPLIT
  logic [WORDLEN-1:0]   w_ReadDataWordCore;
`endif
  logic [LOGBWPL-1:0]   w_BeatCount;
  logic [LINELEN-1:0]   w_FetchBuffer;
  logic [1:0]           w_CacheBusRW;
  logic [PA_BITS-1:0]   w_CacheBusAdr;

  // ahbcacheinterface <-> cvw_ahb_to_memout (AHB)
  logic [1:0]           w_HTRANS;
  logic                 w_HWRITE;
  logic [2:0]           w_HSIZE;
  logic [2:0]           w_HBURST;
  logic [PA_BITS-1:0]   w_HADDR;
  logic [AHBW-1:0]      w_HWDATA;
  logic [AHBW/8-1:0]    w_HWSTRB;
  logic                 w_HREADY;
  logic [AHBW-1:0]      w_HRDATA;

  // unused ahbcacheinterface outer-pipeline outputs
  logic                 w_BusStall;
  logic                 w_BusCommitted;

  // -------------------------------------------------------------------------
  // (1) core-side protocol adapter
  // -------------------------------------------------------------------------
  cvw_core_adapter #(
    .PA_BITS(PA_BITS),
    .WORDLEN(WORDLEN),
`ifdef DCACHE_PADR_Q
    // DCACHE_PADR_Q (2026-10-08): PAdr/ByteMask/WriteData from registers while the adapter is
    // idle, cutting dmmu -> PA -> tag compare -> CacheStall (cut3 50 MHz critical chain).
    .IDLE_PADR_Q(1'b1),
    .IDLE_WR_Q  (1'b1),
`endif
`ifdef DC_IDLE_CAPTURE
`ifndef DCACHE_PADR_Q
    `error "DC_IDLE_CAPTURE needs DCACHE_PADR_Q (the C_IDLE register legs are don't-care only there)"
`endif
    .IDLE_CAPTURE(1'b1),
`endif
    .SETIDX (12)
  ) u_core_adapter (
    .clk              (clk_i),
    .reset            (reset),
    .inport_addr_i    (inport_addr_i),
    .inport_data_wr_i (inport_data_wr_i),
    .inport_rd_i      (inport_rd_i),
    .inport_wr_i      (inport_wr_i),
    .SelHPTW_i        (SelHPTW),
    .inport_data_rd_o (w_inport_rdata),
    .inport_accept_o  (inport_accept_o),
    .inport_ack_o     (w_inport_ack),
    .inport_error_o   (),   // cvw_core_adapter ties this to 1'b0 (cvw_core_adapter.sv:79);
                            // module output inport_error_o is now driven from the give-up
                            // sticky below (give-up->fault routing) -- single-driver preserved
    .CacheRW          (w_CacheRW),
    .NextSet          (w_NextSet),
    .PAdr             (w_PAdr),
    .ByteMask         (w_ByteMask),
    .WriteData        (w_WriteData),
    .SelHPTW          (w_SelHPTW),
    .FlushStage       (w_FlushStage),
    .Stall            (w_Stall),
`ifdef DC_WORDSEL_SPLIT
    .ReadDataWord     (w_ReadDataWordCore),   // CPU word: PAdr-only select (cache.sv)
`else
    .ReadDataWord     (w_ReadDataWord),
`endif
    .CacheStall       (w_CacheStall),
    .CacheCommitted   (w_CacheCommitted)
  );

  // -------------------------------------------------------------------------
  // (2) CVW cache (self-contained: USE_SRAM/CACHE_SRAMLEN as plain params)
  // -------------------------------------------------------------------------

  // ⭐ ROOT CAUSE of every userspace
  // process dying in ld.so on silicon and of the u_fetch sim gate: this wrapper accepted
  // fencei_flush_i "for drop-in parity" and IGNORED it (FlushCache tied to 0), so a fence.i
  // drained only the L2 while the freshly-written code sat DIRTY in this L1; the I-cache
  // (its own AXI master) then refilled STALE DRAM. Hold FlushCache from the request until
  // the CVW FSM reports FlushDone (last set/way visited); a FlushStage abort mid-flush
  // simply resumes because the request stays latched.
  logic fencei_l1_req_q;
  wire  w_FlushDone;
  always_ff @(posedge clk_i)
    if (rst_i)               fencei_l1_req_q <= 1'b0;
    else if (fencei_flush_i) fencei_l1_req_q <= 1'b1;
    else if (w_FlushDone)    fencei_l1_req_q <= 1'b0;
  assign fencei_l1_busy_o = fencei_l1_req_q;

  cache #(
    .USE_SRAM       (USE_SRAM),
    .CACHE_SRAMLEN  (CACHE_SRAMLEN),
    .PA_BITS        (PA_BITS),
    .LINELEN        (LINELEN),
    .NUMSETS        (NUMSETS),
    .NUMWAYS        (NUMWAYS),
    .LOGBWPL        (LOGBWPL),
    .WORDLEN        (WORDLEN),
    .MUXINTERVAL    (MUXINTERVAL),
    .READ_ONLY_CACHE(READ_ONLY_CACHE)
  ) u_cache (
    .clk            (clk_i),
    .reset          (reset),
    .Stall          (w_Stall),
    .FlushStage     (w_FlushStage),
    .CacheRW        (w_CacheRW),
    .FlushCache     (fencei_l1_req_q),
    .FlushDone      (w_FlushDone),
    .InvalidateCache(1'b0),
    .CMOpM          (4'b0),
    .NextSet        (w_NextSet),
    .PAdr           (w_PAdr),
    .ByteMask       (w_ByteMask),
    .WriteData      (w_WriteData),
    .CacheCommitted (w_CacheCommitted),
    .CacheStall     (w_CacheStall),
    .ReadDataWord   (w_ReadDataWord),
`ifdef DC_WORDSEL_SPLIT
    .ReadDataWordCore(w_ReadDataWordCore),
`endif
    .CacheMiss      (w_perf_miss),
    .CacheAccess    (w_perf_access),
    .SelHPTW        (w_SelHPTW),
    .CacheBusAck    (w_CacheBusAck),
    .SelBusBeat     (w_SelBusBeat),
    .BeatCount      (w_BeatCount),
    .FetchBuffer    (w_FetchBuffer),
    .CacheBusRW     (w_CacheBusRW),
    .CacheBusAdr    (w_CacheBusAdr)
  );

  // -------------------------------------------------------------------------
  // (3) CVW cache<->AHB bus interface (cache-only: uncached path tied off)
  // -------------------------------------------------------------------------

  ahbcacheinterface #(
    .AHBW           (AHBW),
    .PA_BITS        (PA_BITS),
    .LLEN           (LLEN),
    .BURST_EN       (BURST_EN),
    .BEATSPERLINE   (BEATSPERLINE),
    .AHBWLOGBWPL    (AHBWLOGBWPL),
    .LINELEN        (LINELEN),
    .LLENPOVERAHBW  (LLENPOVERAHBW),
    .READ_ONLY_CACHE(READ_ONLY_CACHE)
  ) u_ahbcacheif (
    .HCLK                  (clk_i),
    .HRESETn               (hresetn),
    .HREADY                (w_HREADY),
    .HTRANS                (w_HTRANS),
    .HWRITE                (w_HWRITE),
    .HSIZE                 (w_HSIZE),
    .HBURST                (w_HBURST),
    .HRDATA                (w_HRDATA),
    .HADDR                 (w_HADDR),
    .HWDATA                (w_HWDATA),
    .HWSTRB                (w_HWSTRB),
    // cache interface
    .CacheBusAdr           (w_CacheBusAdr),
    .CacheReadDataWordM    (w_ReadDataWord),   // writeback data word from cache
    .CacheableOrFlushCacheM(1'b1),
    .Cacheable             (1'b1),
    .CacheBusRW            (w_CacheBusRW),
    .CacheBusAck           (w_CacheBusAck),
    .FetchBuffer           (w_FetchBuffer),
    .BeatCount             (w_BeatCount),
    .SelBusBeat            (w_SelBusBeat),
    // uncached interface (unused — l2 handles cacheable lines only)
    .PAdr                  ({PA_BITS{1'b0}}),
    .WriteDataM            ({LLEN{1'b0}}),
    .BusRW                 (2'b0),
    .BusAtomic             (1'b0),
    .Funct3                (3'b0),
    .BusCMOZero            (1'b0),
    // lsu/ifu interface
    .Stall                 (1'b0),
    .Flush                 (1'b0),
    .BusStall              (w_BusStall),
    .BusCommitted          (w_BusCommitted)
  );

  // -------------------------------------------------------------------------
  // (4) AHB burst -> 256-bit whole-line mem_out handshake
  // -------------------------------------------------------------------------
  cvw_ahb_to_memout #(
    .AHBW        (AHBW),
    .PA_BITS     (PA_BITS),
    .LINELEN     (LINELEN),
    .BEATSPERLINE(BEATSPERLINE)
  ) u_ahb_to_memout (
    .HCLK                (clk_i),
    .HRESETn             (hresetn),
    .HTRANS              (w_HTRANS),
    .HWRITE              (w_HWRITE),
    .HSIZE               (w_HSIZE),
    .HBURST              (w_HBURST),
    .HADDR               (w_HADDR),
    .HWDATA              (w_HWDATA),
    .HWSTRB              (w_HWSTRB),
    .HREADY              (w_HREADY),
    .HRDATA              (w_HRDATA),
    .mem_out_wr_o        (mem_out_wr_o),
    .mem_out_rd_o        (mem_out_rd_o),
    .mem_out_addr_o      (mem_out_addr_o),
    .mem_out_write_data_o(mem_out_write_data_o),
    .mem_out_accept_i    (mem_out_accept_i),
    .mem_out_ack_i       (mem_out_ack_i),
    .mem_out_error_i     (mem_out_error_i),
    .mem_out_read_data_i (mem_out_read_data_i)
  );

  // -------------------------------------------------------------------------
  // (5) Core read-data hold + drop-in response wiring.
  //
  // The CVW `cache` drives ReadDataWord (the selected 64-bit word) combinationally
  // during the ACK cycle only — the word-select PAdr returns to the next request's
  // setup address the following cycle, so ReadDataWord is NOT self-held. The HPTW
  // native-ack path registers its own-ack ONE cycle after
  // inport_ack_internal_o and samples the return data on that (ack+1) cycle —
  // mirroring l2_cache's LDRET_ACKLATCH registered data_rd_q. Latch the acked word
  // so inport_data_rd_o stays valid on the ack cycle AND the following cycle. The
  // LSU (which latches on the ack cycle, CLAUDE Issue #6) sees the identical
  // combinational value; only the +1 read is affected.
  // -------------------------------------------------------------------------
  logic [63:0] rd_hold_q;
  always_ff @(posedge clk_i) begin
    if (rst_i)             rd_hold_q <= 64'd0;
    else if (w_inport_ack) rd_hold_q <= w_inport_rdata;
  end
  assign inport_ack_o     = w_inport_ack;
`ifdef DC_WORDSEL_SPLIT
`ifndef SYNTHESIS
  // The CPU takes read data only on an ack; there the PAdr-only word must equal the shared one.
  a_dc_wordsel_split: assert property (@(posedge clk_i) disable iff (rst_i)
      w_inport_ack |-> (w_ReadDataWordCore == w_ReadDataWord));
`endif
`endif
  assign inport_data_rd_o = w_inport_ack ? w_inport_rdata : rd_hold_q;

  // -------------------------------------------------------------------------
  // Read GIVE-UP / AXI rresp!=0 -> core inport_error_o (drop-in fault source).
  // l2_cache_outport raises mem_out_error_i on its read-completion ack cycle
  // (read_done_q ? read_error_q : 0) on a watchdog give-up (RETRIES=63 exhausted)
  // or an rresp!=OKAY beat; writes ack via early_wr_ack_q with read_done_q=0 so
  // mem_out_error_i is HIGH ONLY coincident with a READ completion ack, never on a
  // clean read, never on any write. cvw_ahb_to_memout.sv:203 otherwise LAUNDERS it.
  // Single-outstanding adapter: latch the pulse, hold it across the multi-cycle fill,
  // present it on the completing core ack (w_inport_ack == dcache_ack_o), then clear.
  // Fires ONLY on a genuine give-up/rresp -> happy path BYTE-IDENTICAL.
  // -------------------------------------------------------------------------
  logic mo_err_hold_q;
  always_ff @(posedge clk_i) begin
    if (rst_i)                                mo_err_hold_q <= 1'b0;
    else if (mem_out_ack_i & mem_out_error_i) mo_err_hold_q <= 1'b1;  // capture give-up/rresp
    else if (w_inport_ack)                    mo_err_hold_q <= 1'b0;  // consumed by core ack
  end
  assign inport_error_o = w_inport_ack & (mo_err_hold_q | (mem_out_ack_i & mem_out_error_i));

  // "Settled" = cache has no in-flight miss/refill/writeback (not stalling). Feeds
  // the sfence.vma / fence.i drain gate in data_path.sv.
`ifdef DC_SETTLED_FSM
  // DC_SETTLED_FSM (2026-10-15): ~CacheStall carries the tag compare (AnyMiss) into the sfence.vma /
  // fence.i drain stall, so into atomic_unit_stall and every pipeline enable (m150_bppe). Use flops
  // only: the adapter is idle (CacheRW = 00, so AnyMiss = 0), the FSM is in STATE_ACCESS
  // (CacheCommitted = 0) and no flush is requested. Together these imply ~CacheStall (a_settled_fsm).
  // It is 0 on a hit's lookup cycle, so a drain can wait one cycle longer, never less.
  assign store_settled_o = inport_accept_o & ~w_CacheCommitted & ~fencei_l1_req_q;
`ifndef SYNTHESIS
  a_settled_fsm: assert property (@(posedge clk_i) disable iff (rst_i) store_settled_o |-> ~w_CacheStall);
`endif
`else
  assign store_settled_o = ~w_CacheStall;
`endif
  // CVW asserts CacheAccess on the lookup AND on the post-refill ADDRESS_SETUP replay (where it
  // also asserts CacheMiss), and CacheMiss on a fence.i flush exit with no request. Count one
  // access per request and misses only for a demand request.
  // [1] = refill waiting on the bus (CacheBusRW[1]: FETCH & ~ack), [0] = dirty write-back pending.
  assign perf_o = {w_perf_miss & (|w_CacheRW), w_perf_access & ~w_perf_miss, w_CacheStall, w_CacheBusRW[1], w_CacheBusRW[0]};
  // Data-coupled internal ack: high the same cycle ReadDataWord is valid (== the
  // combinational LOOKUP-hit ack). The HPTW registers it one cycle downstream.
  assign inport_ack_internal_o = w_inport_ack;

  // Debug/ILA observation outputs — not modelled by this cache; tie inert.

  // parity-only inputs (drop-in shape); intentionally unused
  wire _unused_wrap = &{1'b0, dbg_mode_i, fencei_flush_i, w_BusStall, w_BusCommitted};

endmodule
