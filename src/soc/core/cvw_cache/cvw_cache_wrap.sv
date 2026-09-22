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
`ifdef L2DBG
  output logic [63:0] l2dbg_a_o,
  output logic [63:0] l2dbg_b_o,
  output logic [63:0] l2dbg_c_o,
`endif
  // ---- Common ----
  input           clk_i,
  input           rst_i,             // active-high
  input           dbg_mode_i,        // accepted for drop-in parity; ignored here
  input           fencei_flush_i,    // fence.i drain request (honoured under FENCEI_L1_DRAIN; ignored otherwise)
`ifdef FENCEI_L1_DRAIN
  output          fencei_l1_busy_o,  // 1 while this L1's whole-cache dirty write-back is pending/running
`endif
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
`ifdef HPTW_STORE_ORDER_FIX
  ,output         store_settled_o
`endif
`ifdef HPTW_NATIVE_INTACK
  ,output         inport_ack_internal_o
`endif
`ifdef L2LKDBG
  ,output [10:0]  dbg_lk_o
`endif
`ifdef DIAG_MEM
  ,output [63:0]  dbg_m_rdata_o
  ,output [63:0]  dbg_m_data_rd_o
  ,output [63:0]  dbg_m_wdata_o
  ,output [13:0]  dbg_m_raddr_o
  ,output [13:0]  dbg_m_waddr_o
  ,output [ 7:0]  dbg_m_wbe_o
  ,output         dbg_m_re_o
  ,output         dbg_m_we_o
  ,output         dbg_m_ack_o
  ,output         dbg_m_rd_rowtrans_o
  ,output [ 3:0]  dbg_m_data_rd_hi_o
  ,output         dbg_m_rd_drop_o
  ,output         dbg_m_rd_rowtrans_drop_o
  ,output [ 3:0]  dbg_m_wayhit_o
`endif
`ifdef DIAG_CONSUME
  ,output [63:0]  dbg_c_data_r_o
`endif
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
  // CVW_SRAMLEN (2026-09-22): width of each data sub-RAM. At the default 128 each
  // sub-RAM is 128 bits wide, which Vivado assembles from FOUR RAMB tiles whose
  // COMBINATIONAL outputs skew tile-to-tile at the capture edge -- the PROVEN
  // root cause (knowledge_notes/rootcause-PROVEN-cache-writeback-tileread): the
  // whole-line eviction read returns cross-tile-skewed/replicated data and that
  // garbage reaches DDR (537 garbage writebacks, 417 confirmed at AXI).
  // Narrowing to 32 makes each sub-RAM fit a SINGLE tile (RAMB18 is 36b wide), so
  // there is no cross-tile assembly left to skew. NUMSRAM = LINELEN/CACHE_SRAMLEN
  // and SRAMLENINBYTES = CACHE_SRAMLEN/8 are both exact for 32/64/128.
`ifdef CVW_SRAMLEN
  localparam int CACHE_SRAMLEN   = `CVW_SRAMLEN;
`else
  localparam int CACHE_SRAMLEN   = 128;    // LINELEN/CACHE_SRAMLEN = 2 sub-RAMs/way
`endif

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
  logic [63:0]          w_cdbg;      // {duplicate allocations, total fills} from u_cache
  logic [PA_BITS-1:0]   w_PAdr;
  logic [WORDLEN/8-1:0] w_ByteMask;
  logic [WORDLEN-1:0]   w_WriteData;
  logic                 w_SelHPTW;
  logic                 w_FlushStage;
  logic                 w_Stall;
  logic [WORDLEN-1:0]   w_ReadDataWord;
  logic                 w_CacheStall;
  logic                 w_CacheCommitted;

  // core-adapter raw response (pre read-data-hold / pre drop-in wiring)
  logic [63:0]          w_inport_rdata;
  logic                 w_inport_ack;

  // cache <-> ahbcacheinterface
  logic                 w_CacheBusAck;
  logic                 w_SelBusBeat;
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
    .ReadDataWord     (w_ReadDataWord),
    .CacheStall       (w_CacheStall),
    .CacheCommitted   (w_CacheCommitted)
  );

  // -------------------------------------------------------------------------
  // (2) CVW cache (self-contained: USE_SRAM/CACHE_SRAMLEN as plain params)
  // -------------------------------------------------------------------------

`ifdef FENCEI_L1_DRAIN
  // ⭐ FENCEI_L1_DRAIN (2026-09-05, additive, default-off). ROOT CAUSE of every userspace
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
`endif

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
`ifdef FENCEI_L1_DRAIN
    .FlushCache     (fencei_l1_req_q),
    .FlushDone      (w_FlushDone),
`else
    .FlushCache     (1'b0),
`endif
    .InvalidateCache(1'b0),
`ifdef L2DBG
    .cdbg_o         (w_cdbg),
`endif
    .CMOpM          (4'b0),
    .NextSet        (w_NextSet),
    .PAdr           (w_PAdr),
    .ByteMask       (w_ByteMask),
    .WriteData      (w_WriteData),
    .CacheCommitted (w_CacheCommitted),
    .CacheStall     (w_CacheStall),
    .ReadDataWord   (w_ReadDataWord),
    .CacheMiss      (/* unused */),
    .CacheAccess    (/* unused */),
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
`ifdef L2DBG
  // L2DBG per-beat fill counters, forwarded from ahbcacheinterface
  logic [63:0] l2dbg_a_w, l2dbg_b_w, l2dbg_c_w;

  // =====================================================================
  // STALE-FILL PROBE (2026-09-22)
  // Question it answers: when a line fill returns the WRONG bytes, is that
  // (a) an earlier fill's data replayed  -> the return path is delivering
  //     stale data, or
  // (b) genuinely the DRAM contents of a DIFFERENT address -> the ADDRESS
  //     used for the fill was wrong.
  // DIAG9/10/11 measured 408-410 corrupt lines per Linux boot, ALL in cache
  // set 1, whose bytes are the content from -128 B; dup_alloc==0 proved the
  // line is installed ONCE, so the fill itself carried the wrong data.
  // Both source and destination cross a file-page boundary there, so -128
  // cannot be a physical-address delta -- it is a position in the fill
  // stream. So: keep the last 8 fills and check whether a new fill's data
  // repeats one of them at a DIFFERENT address, and at what depth.
  // Everything here is a port of this module on clk_i (l2_cache_outport runs
  // on the same clock), so there is no CDC and no sub-module port change.
  // =====================================================================
  localparam int SFP_DEPTH = 8;
  logic [SFP_DEPTH-1:0][26:0]  sfp_haddr_q;   // fill line address [31:5]
  logic [SFP_DEPTH-1:0][127:0] sfp_hdata_q;   // first 128 b of that fill
  logic [SFP_DEPTH-1:0]        sfp_hvalid_q;
  logic                        sfp_rdpend_q;  // a read (not a write) is outstanding
  logic [31:0]                 sfp_fill_q;    // total fills (cross-check vs cap0)
  logic [31:0]                 sfp_evt_q;     // fills whose data repeats an earlier fill
  logic [31:0]                 sfp_evt_set1_q;// ... of those, ones in cache set 1
  logic [31:0]                 sfp_first_cur_q;   // first event: this fill's address
  logic [31:0]                 sfp_first_hit_q;   // first event: matched earlier address
  logic [31:0]                 sfp_first_depth_q; // first event: how many fills back
  logic                        sfp_first_seen_q;

  wire        sfp_fill_ev = mem_out_ack_i & sfp_rdpend_q;
  wire [26:0] sfp_cur_a   = mem_out_addr_o[31:5];
  wire [127:0] sfp_cur_d  = mem_out_read_data_i[127:0];
  // set 1 == page offset 0x20..0x3f == PAdr[11:5]==1, the set every corrupt line sits in
  wire        sfp_cur_set1 = (mem_out_addr_o[11:5] == 7'd1);

  logic [SFP_DEPTH-1:0] sfp_match;
  always_comb begin
    for (int k = 0; k < SFP_DEPTH; k++)
      // A repeat only counts if the ADDRESS differs (same address legitimately
      // returns the same bytes) and the data is non-zero (zero lines are common
      // and would swamp this with false hits).
      sfp_match[k] = sfp_hvalid_q[k] && (sfp_hdata_q[k] == sfp_cur_d)
                                     && (sfp_haddr_q[k] != sfp_cur_a)
                                     && (sfp_cur_d != 128'd0);
  end
  wire sfp_any = |sfp_match;
  logic [31:0] sfp_depth_enc;
  always_comb begin
    sfp_depth_enc = 32'd0;
    for (int k = SFP_DEPTH-1; k >= 0; k--) if (sfp_match[k]) sfp_depth_enc = k[31:0] + 32'd1;
  end
  logic [31:0] sfp_hit_addr;
  always_comb begin
    sfp_hit_addr = 32'd0;
    for (int k = SFP_DEPTH-1; k >= 0; k--) if (sfp_match[k]) sfp_hit_addr = {sfp_haddr_q[k], 5'b0};
  end

  always_ff @(posedge clk_i) begin
    if (reset) begin
      sfp_rdpend_q <= 1'b0; sfp_hvalid_q <= '0; sfp_fill_q <= '0; sfp_evt_q <= '0;
      sfp_evt_set1_q <= '0; sfp_first_cur_q <= '0; sfp_first_hit_q <= '0;
      sfp_first_depth_q <= '0; sfp_first_seen_q <= 1'b0;
      sfp_haddr_q <= '0; sfp_hdata_q <= '0;
    end else begin
      // track read-vs-write so the shared mem_out_ack_i is attributed correctly
      if (mem_out_rd_o & mem_out_accept_i) sfp_rdpend_q <= 1'b1;
      else if (mem_out_ack_i)              sfp_rdpend_q <= 1'b0;

      if (sfp_fill_ev) begin
        sfp_fill_q <= sfp_fill_q + 32'd1;
        if (sfp_any) begin
          sfp_evt_q <= sfp_evt_q + 32'd1;
          if (sfp_cur_set1) sfp_evt_set1_q <= sfp_evt_set1_q + 32'd1;
          if (!sfp_first_seen_q) begin
            sfp_first_seen_q  <= 1'b1;
            sfp_first_cur_q   <= {sfp_cur_a, 5'b0};
            sfp_first_hit_q   <= sfp_hit_addr;
            sfp_first_depth_q <= sfp_depth_enc;
          end
        end
        // push this fill into the history (compare above used the PREVIOUS 8)
        for (int k = SFP_DEPTH-1; k > 0; k--) begin
          sfp_haddr_q[k]  <= sfp_haddr_q[k-1];
          sfp_hdata_q[k]  <= sfp_hdata_q[k-1];
          sfp_hvalid_q[k] <= sfp_hvalid_q[k-1];
        end
        sfp_haddr_q[0]  <= sfp_cur_a;
        sfp_hdata_q[0]  <= sfp_cur_d;
        sfp_hvalid_q[0] <= 1'b1;
      end
    end
  end

  // 0xdcc {stale events, total fills}   0xdcd {first cur addr, first matched addr}
  // 0xdce {first depth (1 = previous fill), stale events in set 1}
  assign l2dbg_a_o = {sfp_evt_q,        sfp_fill_q};
  assign l2dbg_b_o = {sfp_first_cur_q,  sfp_first_hit_q};
  assign l2dbg_c_o = {sfp_first_depth_q, sfp_evt_set1_q};
`endif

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
`ifdef L2DBG
    .l2dbg_a_o(l2dbg_a_w), .l2dbg_b_o(l2dbg_b_w), .l2dbg_c_o(l2dbg_c_w),
`endif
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
  // native-ack path (HPTW_NATIVE_INTACK) registers its own-ack ONE cycle after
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
`ifdef L2_GIVEUP_FAULT
  logic mo_err_hold_q;
  always_ff @(posedge clk_i) begin
    if (rst_i)                                mo_err_hold_q <= 1'b0;
    else if (mem_out_ack_i & mem_out_error_i) mo_err_hold_q <= 1'b1;  // capture give-up/rresp
    else if (w_inport_ack)                    mo_err_hold_q <= 1'b0;  // consumed by core ack
  end
  assign inport_error_o = w_inport_ack & (mo_err_hold_q | (mem_out_ack_i & mem_out_error_i));
`else
  assign inport_error_o = 1'b0;
`endif

`ifdef HPTW_STORE_ORDER_FIX
  // "Settled" = cache has no in-flight miss/refill/writeback (not stalling). Feeds
  // the sfence.vma / fence.i drain gate in data_path.sv.
  assign store_settled_o = ~w_CacheStall;
`endif
`ifdef HPTW_NATIVE_INTACK
  // Data-coupled internal ack: high the same cycle ReadDataWord is valid (== the
  // combinational LOOKUP-hit ack). The HPTW registers it one cycle downstream.
  assign inport_ack_internal_o = w_inport_ack;
`endif

  // Debug/ILA observation outputs — not modelled by this cache; tie inert.
`ifdef L2LKDBG
  assign dbg_lk_o = 11'd0;
`endif
`ifdef DIAG_MEM
  assign dbg_m_rdata_o            = 64'd0;
  assign dbg_m_data_rd_o          = 64'd0;
  assign dbg_m_wdata_o            = 64'd0;
  assign dbg_m_raddr_o            = 14'd0;
  assign dbg_m_waddr_o            = 14'd0;
  assign dbg_m_wbe_o             = 8'd0;
  assign dbg_m_re_o              = 1'b0;
  assign dbg_m_we_o              = 1'b0;
  assign dbg_m_ack_o             = 1'b0;
  assign dbg_m_rd_rowtrans_o     = 1'b0;
  assign dbg_m_data_rd_hi_o      = 4'd0;
  assign dbg_m_rd_drop_o         = 1'b0;
  assign dbg_m_rd_rowtrans_drop_o = 1'b0;
  assign dbg_m_wayhit_o          = 4'd0;
`endif
`ifdef DIAG_CONSUME
  assign dbg_c_data_r_o = 64'd0;
`endif

  // parity-only inputs (drop-in shape); intentionally unused
  wire _unused_wrap = &{1'b0, dbg_mode_i, fencei_flush_i, w_BusStall, w_BusCommitted};

endmodule
