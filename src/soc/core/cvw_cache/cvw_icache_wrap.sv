///////////////////////////////////////////
// cvw_icache_wrap.sv
//
// Concordia-2 glue (2026-07-28), NOT part of upstream CVW.
//
// Purpose: Drop-in-shaped wrapper around the vendored CVW L1 `cache` used as our
//          READ-ONLY instruction cache. Port names/widths match l2_cache_32.v so
//          it can replace `u_icache` in rv64imac_top.sv. Internally it wires:
//
//     cvw_core_adapter  <-> cache (READ_ONLY_CACHE=1, WORDLEN=32)
//     cache             <-> ahbcacheinterface (READ_ONLY)
//     ahbcacheinterface <-> cvw_ahb_to_memout (AHB burst -> 256-bit mem_out line)
//     cvw_ahb_to_memout <-> l2_cache_outport_32 (mem_out line -> 64-bit AXI master)
//
//   Unlike the D-cache (which exposes mem_out_* and lets data_path do the AXI),
//   l2_cache_32 exposes a direct 64-bit AXI master, so this wrapper REUSES the
//   proven l2_cache_outport_32 to convert the mem_out whole-line handshake to AXI.
//
//   Fixed minimal geometry: 128 sets x 4 ways x 256-bit line, 32-bit fetch word,
//   PA=32, AHBW=64 (4 beats/line). READ-ONLY: no writeback/ByteMask/dirty/PLRU-D;
//   the AW/W/B AXI channels are driven by the outport but unused (icache never
//   writes memory).
//
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
////////////////////////////////////////////////////////////////////////////////////////////////

module cvw_icache_wrap #(
  parameter AXI_ID = 0,
  // PIPE = 1 (fetch step 3, FETCH_V2_SPEC §4): the fetch unit drives the cache directly, Wally-style:
  // NextSet from its stage-A register, PAdr/CacheRW from its stage-C register (frozen through a refill),
  // one lookup per cycle on hits. PIPE = 0: the original cvw_core_adapter (one access per 2 cycles).
  parameter PIPE   = 0
) (
     input           clk_i
    ,input           rst_i             // active-high
    ,input           dbg_mode_i
    ,input           icache_inval_i    // fence.i invalidate pulse -> InvalidateCache
    ,input           SelHPTW

    // ---- CORE INPORT (l2_cache_32-compatible, 32-bit) ----
    ,input  [ 31:0]  inport_addr_i
    ,input  [ 31:0]  inport_data_wr_i  // I$ read-only: tied 0 by caller
    ,input           inport_rd_i
    ,input  [  3:0]  inport_wr_i       // I$ read-only: tied 0 by caller
    ,output [ 31:0]  inport_data_rd_o
    ,output          inport_accept_o
    ,output          inport_ack_o
    // ---- PIPE = 1 only: stage A index, stage C physical address and read enable; cache stall ----
    ,input  [ 11:0]  pipe_nextset_i
    ,input  [ 31:0]  pipe_pa_i
    ,input           pipe_rw_i
    ,output          pipe_stall_o
    ,output          inport_error_o
    ,output [ 31:0]  inport_error_addr_o   // C-2: address of the line that errored

    // ---- 64-bit AXI master (l2_cache_32-compatible) ----
    ,output          outport_awvalid_o
    ,output [ 31:0]  outport_awaddr_o
    ,output [  3:0]  outport_awid_o
    ,output [  7:0]  outport_awlen_o
    ,output [  1:0]  outport_awburst_o
    ,output          outport_wvalid_o
    ,output [ 63:0]  outport_wdata_o
    ,output [  7:0]  outport_wstrb_o
    ,output          outport_wlast_o
    ,output          outport_bready_o
    ,output          outport_arvalid_o
    ,output [ 31:0]  outport_araddr_o
    ,output [  3:0]  outport_arid_o
    ,output [  7:0]  outport_arlen_o
    ,output [  1:0]  outport_arburst_o
    ,output          outport_rready_o
    ,input           outport_awready_i
    ,input           outport_wready_i
    ,input           outport_bvalid_i
    ,input  [  1:0]  outport_bresp_i
    ,input  [  3:0]  outport_bid_i
    ,input           outport_arready_i
    ,input           outport_rvalid_i
    ,input  [ 63:0]  outport_rdata_i
    ,input  [  1:0]  outport_rresp_i
    ,input  [  3:0]  outport_rid_i
    ,input           outport_rlast_i

    // ---- I-cache lookup observability (passthrough; tied inert) ----
    ,output [31:0]   dbg_ic_idx_o
    ,output [31:0]   dbg_ic_dramaddr_o
    ,output [31:0]   dbg_ic_tag_o
    ,output [31:0]   dbg_ic_hitway_o
    // PMU: {CacheMiss pulse, CacheAccess, CacheStall, refill bus request, 1'b0}
    ,output [  4:0]  perf_o
);

  // ---- Fixed minimal geometry (I$: 32-bit word, read-only) ----
  localparam int PA_BITS         = 32;
  localparam int LINELEN         = 256;
  localparam int NUMSETS         = 128;
  localparam int NUMWAYS         = 4;
  localparam int WORDLEN         = 32;
  localparam int LOGBWPL         = 2;      // log2(BEATSPERLINE)
  localparam int MUXINTERVAL     = 32;     // 4-byte (PAdr[4:2]) word select — MATCHES
                                           // l2_cache_core_32_vipt (inport_addr_m_q[4:2]):
                                           // the I$ returns the 4-byte-ALIGNED 32-bit word
                                           // and the IFU reassembles RVC / cross-word from
                                           // its fetch buffer (no cache-level cross-line spill).
  localparam int READ_ONLY_CACHE = 1;
  localparam int USE_SRAM        = 0;
  localparam int CACHE_SRAMLEN   = 128;

  localparam int AHBW            = 64;
  localparam int BEATSPERLINE    = 4;
  localparam int AHBWLOGBWPL     = 2;
  localparam int LLEN            = 64;
  localparam int LLENPOVERAHBW   = 1;
  localparam int BURST_EN        = 1;

  // ---- WIDTH ASSERTIONS (hard-fatal, no silent truncation) ----
  if (LINELEN != 256)               $fatal(1, "cvw_icache_wrap: LINELEN must be 256 (got %0d)", LINELEN);
  if (WORDLEN != 32)                $fatal(1, "cvw_icache_wrap: WORDLEN must be 32 (got %0d)", WORDLEN);
  if (PA_BITS != 32)                $fatal(1, "cvw_icache_wrap: PA_BITS must be 32 (got %0d)", PA_BITS);
  if (AHBW*BEATSPERLINE != LINELEN) $fatal(1, "cvw_icache_wrap: AHBW*BEATSPERLINE must equal LINELEN (%0d*%0d != %0d)", AHBW, BEATSPERLINE, LINELEN);

  wire reset   = rst_i;
  wire hresetn = ~rst_i;

  // ---- interconnect nets ----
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

  logic [63:0]          w_inport_rdata;   // adapter output is 64b-shaped; low 32 used
  logic                 w_inport_ack;

  logic                 w_CacheBusAck;
  logic                 w_SelBusBeat;
  logic [LOGBWPL-1:0]   w_BeatCount;
  logic [LINELEN-1:0]   w_FetchBuffer;
  logic [1:0]           w_CacheBusRW;
  logic [PA_BITS-1:0]   w_CacheBusAdr;

  logic [1:0]           w_HTRANS;
  logic                 w_HWRITE;
  logic [2:0]           w_HSIZE;
  logic [2:0]           w_HBURST;
  logic [PA_BITS-1:0]   w_HADDR;
  logic [AHBW-1:0]      w_HWDATA;
  logic [AHBW/8-1:0]    w_HWSTRB;
  logic                 w_HREADY;
  logic [AHBW-1:0]      w_HRDATA;
  logic                 w_BusStall;
  logic                 w_BusCommitted;

  // mem_out whole-line handshake (cvw_ahb_to_memout <-> l2_cache_outport_32)
  logic                 w_mo_wr;
  logic                 w_mo_rd;
  logic [31:0]          w_mo_addr;
  logic [255:0]         w_mo_wdata;
  logic                 w_mo_accept;
  logic                 w_mo_ack;
  logic                 w_mo_error;
  logic [255:0]         w_mo_rdata;

  // ---- (1) core side: original adapter (PIPE = 0) or direct pipelined drive (PIPE = 1) ----
  generate if (PIPE) begin : g_pipe
`ifndef SYNTHESIS
`ifdef CVW_DATA_DOREG
    // latency-2 data would pair each tag compare with the previous lookup's data word
    initial $fatal(1, "cvw_icache_wrap: PIPE=1 is incompatible with CVW_DATA_DOREG");
`endif
`endif
    // Never abandon an access (FlushStage would leave a refill already on the bus, FETCH_V2_SPEC §4.2 /
    // verif/unit/icache_contract S5); never stall the cache; index always from NextSet (the index bits are
    // inside the page offset, so VA and PA index agree).
    assign w_CacheRW      = {pipe_rw_i, 1'b0};
    assign w_NextSet      = pipe_nextset_i;
    assign w_PAdr         = pipe_pa_i[PA_BITS-1:0];
    assign w_ByteMask     = {(WORDLEN/8){1'b1}};
    assign w_WriteData    = '0;
    assign w_SelHPTW      = 1'b0;
    assign w_FlushStage   = 1'b0;
    assign w_Stall        = 1'b0;
    assign w_inport_rdata = w_ReadDataWord;
    assign w_inport_ack   = pipe_rw_i & ~w_CacheStall;   // exactly one response per C access
    assign inport_accept_o = ~w_CacheStall;
    assign pipe_stall_o   = w_CacheStall;
    wire _unused_pipe = &{1'b0, inport_addr_i, inport_rd_i, SelHPTW, w_CacheCommitted};
  end else begin : g_adapter
    assign pipe_stall_o = 1'b0;
    wire _unused_pipe = &{1'b0, pipe_nextset_i, pipe_pa_i, pipe_rw_i};
  // ---- (1) core-side protocol adapter (32-bit; read-only usage) ----
    cvw_core_adapter #(
      .PA_BITS(PA_BITS),
      .WORDLEN(WORDLEN),
`ifdef ICACHE_PADR_Q
      .IDLE_PADR_Q(1'b1),   // I$ only; the D$ adapter (cvw_cache_wrap.sv) keeps the live PAdr
`endif
      .SETIDX (12)
    ) u_core_adapter (
      .clk              (clk_i),
      .reset            (reset),
      .inport_addr_i    (inport_addr_i),
      .inport_data_wr_i (64'b0),          // read-only I$
      .inport_rd_i      (inport_rd_i),
      .inport_wr_i      (8'b0),           // read-only I$ (never writes)
      .SelHPTW_i        (SelHPTW),
      .inport_data_rd_o (w_inport_rdata),
      .inport_accept_o  (inport_accept_o),
      .inport_ack_o     (w_inport_ack),
      .inport_error_o   (),   // cvw_core_adapter ties this to 1'b0 (cvw_core_adapter.sv:79);
                              // module output inport_error_o driven from give-up sticky below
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
  end endgenerate

  // ---- (2) CVW cache (READ_ONLY_CACHE=1, WORDLEN=32) ----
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
    .FlushCache     (1'b0),
    .InvalidateCache(icache_inval_i),   // fence.i invalidate
    .CMOpM          (4'b0),
    .NextSet        (w_NextSet),
    .PAdr           (w_PAdr),
    .ByteMask       (w_ByteMask),
    .WriteData      (w_WriteData),
    .CacheCommitted (w_CacheCommitted),
    .CacheStall     (w_CacheStall),
    .ReadDataWord   (w_ReadDataWord),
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

  // One access per request (exclude the post-refill replay); misses only for a demand request.
  assign perf_o = {w_perf_miss & (|w_CacheRW), w_perf_access & ~w_perf_miss, w_CacheStall, w_CacheBusRW[1], 1'b0};

  // ---- (3) CVW cache<->AHB bus interface (READ_ONLY) ----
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
    .CacheBusAdr           (w_CacheBusAdr),
    .CacheReadDataWordM    ({(LLEN){1'b0}}),   // read-only: no writeback data
    .CacheableOrFlushCacheM(1'b1),
    .Cacheable             (1'b1),
    .CacheBusRW            (w_CacheBusRW),
    .CacheBusAck           (w_CacheBusAck),
    .FetchBuffer           (w_FetchBuffer),
    .BeatCount             (w_BeatCount),
    .SelBusBeat            (w_SelBusBeat),
    .PAdr                  ({PA_BITS{1'b0}}),
    .WriteDataM            ({LLEN{1'b0}}),
    .BusRW                 (2'b0),
    .BusAtomic             (1'b0),
    .Funct3                (3'b0),
    .BusCMOZero            (1'b0),
    .Stall                 (1'b0),
    .Flush                 (1'b0),
    .BusStall              (w_BusStall),
    .BusCommitted          (w_BusCommitted)
  );

  // ---- (4) AHB burst -> 256-bit mem_out line ----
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
    .mem_out_wr_o        (w_mo_wr),
    .mem_out_rd_o        (w_mo_rd),
    .mem_out_addr_o      (w_mo_addr),
    .mem_out_write_data_o(w_mo_wdata),
    .mem_out_accept_i    (w_mo_accept),
    .mem_out_ack_i       (w_mo_ack),
    .mem_out_error_i     (w_mo_error),
    .mem_out_read_data_i (w_mo_rdata)
  );

  // ---- (5) mem_out whole-line -> 64-bit AXI master (REUSE our proven outport) ----
  l2_cache_outport_32 #(
    .AXI_ID(AXI_ID)
  ) u_egress (
    .clk_i             (clk_i),
    .rst_i             (rst_i),
    .inport_accept_o   (w_mo_accept),
    .inport_ack_o      (w_mo_ack),
    .inport_error_o    (w_mo_error),
    .inport_read_data_o(w_mo_rdata),
    .inport_wr_i       (w_mo_wr),
    .inport_rd_i       (w_mo_rd),
    .inport_addr_i     (w_mo_addr),
    .inport_write_data_i(w_mo_wdata),
    .outport_awready_i (outport_awready_i),
    .outport_wready_i  (outport_wready_i),
    .outport_bvalid_i  (outport_bvalid_i),
    .outport_bresp_i   (outport_bresp_i),
    .outport_bid_i     (outport_bid_i),
    .outport_arready_i (outport_arready_i),
    .outport_rvalid_i  (outport_rvalid_i),
    .outport_rdata_i   (outport_rdata_i),
    .outport_rresp_i   (outport_rresp_i),
    .outport_rid_i     (outport_rid_i),
    .outport_rlast_i   (outport_rlast_i),
    .outport_awvalid_o (outport_awvalid_o),
    .outport_awaddr_o  (outport_awaddr_o),
    .outport_awid_o    (outport_awid_o),
    .outport_awlen_o   (outport_awlen_o),
    .outport_awburst_o (outport_awburst_o),
    .outport_wvalid_o  (outport_wvalid_o),
    .outport_wdata_o   (outport_wdata_o),
    .outport_wstrb_o   (outport_wstrb_o),
    .outport_wlast_o   (outport_wlast_o),
    .outport_bready_o  (outport_bready_o),
    .outport_arvalid_o (outport_arvalid_o),
    .outport_araddr_o  (outport_araddr_o),
    .outport_arid_o    (outport_arid_o),
    .outport_arlen_o   (outport_arlen_o),
    .outport_arburst_o (outport_arburst_o),
    .outport_rready_o  (outport_rready_o)
  );

  // ---- core read-data hold + drop-in response (mirrors D$ wrapper) ----
  logic [31:0] rd_hold_q;
  always_ff @(posedge clk_i) begin
    if (rst_i)             rd_hold_q <= 32'd0;
    else if (w_inport_ack) rd_hold_q <= w_inport_rdata[31:0];
  end
  assign inport_ack_o     = w_inport_ack;
  // PIPE: the fetch unit samples the data in the ack cycle, so no hold mux on SRAM -> FIFO (timing)
  assign inport_data_rd_o = (PIPE != 0) ? w_inport_rdata[31:0] : (w_inport_ack ? w_inport_rdata[31:0] : rd_hold_q);

  // ---- I$ refill GIVE-UP / rresp -> instruction access fault (mirrors D$ wrapper) ----
  // l2_cache_outport_32 raises w_mo_error (= read_done_q?read_error_q:0) co-timed with its
  // read ack w_mo_ack on a give-up (read watchdog budget exhausted) or rresp!=0; the adapter
  // launders it. Read-only I$ -> every mem_out ack is a refill completion (no write path).
  // Latch, hold across the fill, present on the fetch completion (w_inport_ack) so
  // data_path.sv ORs it into final_instr_af_if (scause=1) for exactly the torn/zeroed fetch.
  logic mo_err_hold_q;
  always_ff @(posedge clk_i) begin
    if (rst_i)                      mo_err_hold_q <= 1'b0;
    else if (w_mo_ack & w_mo_error) mo_err_hold_q <= 1'b1;  // capture give-up/rresp
    else if (w_inport_ack)          mo_err_hold_q <= 1'b0;  // consumed by fetch ack
  end
  // ============================================================================
  // ROOT-CAUSE FIX for the last Linux instruction access fault.
  // MEASURED on silicon: GIVEUP_DETECT bitstream ba2211f7, CSR 0xFC0 = 0x2, i.e. bit[1]
  // "I give-up ever" SET (D-side give-up, D watchdog and D retry count all zero).
  //
  // The defect: `mo_err_hold_q` above is a STICKY bus-error flag with NO association to the
  // line that errored. It is set by ANY mem_out error and cleared by ANY fetch ack, so an
  // error on a wrong-path / run-ahead line X survives and is then delivered on the next
  // DIFFERENT, perfectly legitimate fetch of line Y. data_path.sv:1451 ORs inport_error_o
  // into af_if1_raw with neither a `~sel_hptw` gate nor an address compare -- the only one of
  // the three fetch-fault terms with neither -- so it lands as cause=1 on whatever PC IF1
  // holds. Observed as a deterministic Oops at special_mapping_fault+0x84 (epc==badaddr) and,
  // one iteration earlier, as an unbreakable trap loop at handle_exception (no PC progress).
  //
  // The fix: deliver the error ONLY when the line that errored is the line being acked.
  // `w_PAdr` is the correct comparand -- cvw_core_adapter.sv:125 drives it from `addr_q`, the
  // address LATCHED at request acceptance, and holds it through the whole fill, with
  // inport_ack_o = (st_q==C_ACTIVE) & ~CacheStall. PA_BITS=32 so both sides are 32 bits.
  // LINELEN=256 bits = 32 BYTES, so the line index is [31:5].
  // Same-cycle errors must compare against w_mo_addr directly,
  // because the latch below only updates on this edge.
  //
  // Why gating is safe, contra the note above ("dropping a bus error would
  // leave the core executing whatever the I$ returned"): that hazard is PRE-EXISTING and
  // orthogonal. On a mismatch today, line X is installed AND an unrelated fetch is poisoned.
  // Gating removes the second harm and does not add the first. If line X is ever genuinely
  // fetched it either hits the installed line (unchanged from today) or re-requests and
  // re-errors WITH a matching address, and the fault is then delivered correctly.
  // Macro-off is byte-identical to the original expression.
  // ============================================================================
  reg [31:0] c2_qual_addr_q;
  always @(posedge clk_i)
    if (rst_i)                       c2_qual_addr_q <= 32'b0;
    else if (w_mo_ack & w_mo_error)  c2_qual_addr_q <= w_mo_addr;
  wire [31:0] c2_qual_addr_now = (w_mo_ack & w_mo_error) ? w_mo_addr : c2_qual_addr_q;
  wire        c2_qual_match    = (c2_qual_addr_now[31:5] == w_PAdr[31:5]);
  // ======================================================================================
  // Suppress I$ bus errors for erroring addresses OUTSIDE
  // DRAM. Measured on silicon (CSR 0xFC2): ~4836 I$ bus errors per Linux boot, essentially
  // all with the PC matching the erroring line, at low addresses such as 0x800. Those are
  // wrong-path / pre-boot fetches to addresses the AXI fabric does not decode (its ONLY rule
  // is DRAM 0x80000000-0x87FFFFFF; everything else goes to the IO/wishbone default port,
  // which is enabled for the ifu and answers with an error).
  //
  // Such a fetch is ALREADY faulted architecturally by PMA -- synchronously, on the right PC,
  // and squashable with its wrong path. The *bus* error for the same fetch therefore adds no
  // information; all it adds is a LATE, asynchronous fault arriving after the squash, ~4836
  // opportunities per boot for one to escape and land on a committing instruction. Dropping
  // them removes the entire class at source. A bus error on a VALID DRAM line is still
  // delivered, because that one is real (DDR/fabric) and must not be hidden.
  // DRAM is 0x80000000-0x87FFFFFF => address[31:27] == 5'b10000.
  // Macro-off byte-identical.
  // ======================================================================================
  wire c2_err_in_dram = (c2_qual_addr_now[31:27] == 5'b10000);
  assign inport_error_o = w_inport_ack & (mo_err_hold_q | (w_mo_ack & w_mo_error))
                                       & c2_qual_match & c2_err_in_dram;
  // C-2 (2026-09-25): `inport_error_o` tells the core THAT a fetch errored but not WHICH line, so
  // data_path.sv ORs it into af_if1_raw unqualified and it is charged to whatever PC IF1 holds.
  // CVA6 cannot have this bug: the fault is a field of the fetch response carrying its own vaddr
  // (cva6_mmu.sv:409 fetch_exception.tval = fetch_vaddr). `w_mo_addr` is the mem_out request
  // address the egress outport was servicing, i.e. exactly the line that errored. Latched on the
  // same condition that sets mo_err_hold_q. Observation only; no behavioural change here.
  reg [31:0] mo_err_addr_q;
  always @(posedge clk_i)
    if (rst_i)                       mo_err_addr_q <= 32'b0;
    else if (w_mo_ack & w_mo_error)  mo_err_addr_q <= w_mo_addr;
  assign inport_error_addr_o = mo_err_addr_q;

  // ---- observability tie-off ----
  assign dbg_ic_idx_o      = 32'd0;
  assign dbg_ic_dramaddr_o = 32'd0;
  assign dbg_ic_tag_o      = 32'd0;
  assign dbg_ic_hitway_o   = 32'd0;

  wire _unused_i = &{1'b0, dbg_mode_i, w_ByteMask, w_WriteData, w_BusStall,
                     w_BusCommitted, w_CacheCommitted, w_inport_rdata[63:32]};

  // ============================================================================
  // ILA_AUIPC (2026-07-29, insurance die-PC ILA — TEMPORARY per TEMPORARY_FPGA_CHANGES.md)
  // PURE OBSERVATION: registered shadow of the I$ read-return boundary so the die-PC ILA
  // can prove whether a5==0 because the auipc opcode was FETCHED TORN (cache/AXI read-return,
  // physical) vs executed/writeback-dropped. Every signal is sampled into a mark_debug'd
  // flop on clk_i; NO functional signal changes. Removed by the preprocessor when ILA_AUIPC
  // is undefined => the fix-only / production bitstream is byte-identical.
  //   dbg_ic_pc_q      : inport_addr_i        (the fetch PC — trigger + correlate auipc word)
  //   dbg_ic_rd_q      : inport_rd_i          (fetch request pulse)
  //   dbg_ic_ack_q     : w_inport_ack         (fetch handshake — word delivered this cycle)
  //   dbg_ic_word_q    : w_inport_rdata[31:0] (combinational selected word to core = auipc opcode)
  //   dbg_ic_hold_q    : rd_hold_q            (REGISTERED word held to core between acks)
  //   dbg_ic_axrdata_q : outport_rdata_i      (raw 64-bit AXI read BEAT data — torn beat shows here)
  //   dbg_ic_rvalid_q / dbg_ic_rlast_q : AXI read-data beat handshake
  //   dbg_ic_arvalid_q / dbg_ic_arready_q : AXI read-address handshake
  //   dbg_ic_moline_q  : w_mo_rdata[63:0]     (low doubleword of the egress-assembled 256b line)
  // (read_active_q / read_beat_q live inside u_egress and are mark_debug'd in l2_cache_outport.sv.)
  // ============================================================================



endmodule
