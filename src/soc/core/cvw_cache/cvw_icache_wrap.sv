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
  parameter AXI_ID = 0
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
    ,output          inport_error_o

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

  // ---- (1) core-side protocol adapter (32-bit; read-only usage) ----
  cvw_core_adapter #(
    .PA_BITS(PA_BITS),
    .WORDLEN(WORDLEN),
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
  assign inport_data_rd_o = w_inport_ack ? w_inport_rdata[31:0] : rd_hold_q;

  // ---- I$ refill GIVE-UP / rresp -> instruction access fault (mirrors D$ wrapper) ----
  // l2_cache_outport_32 raises w_mo_error (= read_done_q?read_error_q:0) co-timed with its
  // read ack w_mo_ack on a give-up (SBEAT_RDWDOG budget exhausted) or rresp!=0; the adapter
  // launders it. Read-only I$ -> every mem_out ack is a refill completion (no write path).
  // Latch, hold across the fill, present on the fetch completion (w_inport_ack) so
  // data_path.sv ORs it into final_instr_af_if (scause=1) for exactly the torn/zeroed fetch.
`ifdef L2_GIVEUP_FAULT
  logic mo_err_hold_q;
  always_ff @(posedge clk_i) begin
    if (rst_i)                      mo_err_hold_q <= 1'b0;
    else if (w_mo_ack & w_mo_error) mo_err_hold_q <= 1'b1;  // capture give-up/rresp
    else if (w_inport_ack)          mo_err_hold_q <= 1'b0;  // consumed by fetch ack
  end
  assign inport_error_o = w_inport_ack & (mo_err_hold_q | (w_mo_ack & w_mo_error));
`else
  assign inport_error_o = 1'b0;
`endif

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
`ifdef ILA_AUIPC
  (* mark_debug = "true" *) reg [31:0] dbg_ic_pc_q;
  (* mark_debug = "true" *) reg        dbg_ic_rd_q;
  (* mark_debug = "true" *) reg        dbg_ic_ack_q;
  (* mark_debug = "true" *) reg        dbg_ic_accept_q;
  (* mark_debug = "true" *) reg [31:0] dbg_ic_word_q;
  (* mark_debug = "true" *) reg [31:0] dbg_ic_hold_q;
  (* mark_debug = "true" *) reg [63:0] dbg_ic_axrdata_q;
  (* mark_debug = "true" *) reg        dbg_ic_rvalid_q;
  (* mark_debug = "true" *) reg        dbg_ic_rlast_q;
  (* mark_debug = "true" *) reg        dbg_ic_arvalid_q;
  (* mark_debug = "true" *) reg        dbg_ic_arready_q;
  (* mark_debug = "true" *) reg [63:0] dbg_ic_moline_q;
  always_ff @(posedge clk_i) begin
    if (rst_i) begin
      dbg_ic_pc_q      <= 32'd0;
      dbg_ic_rd_q      <= 1'b0;
      dbg_ic_ack_q     <= 1'b0;
      dbg_ic_accept_q  <= 1'b0;
      dbg_ic_word_q    <= 32'd0;
      dbg_ic_hold_q    <= 32'd0;
      dbg_ic_axrdata_q <= 64'd0;
      dbg_ic_rvalid_q  <= 1'b0;
      dbg_ic_rlast_q   <= 1'b0;
      dbg_ic_arvalid_q <= 1'b0;
      dbg_ic_arready_q <= 1'b0;
      dbg_ic_moline_q  <= 64'd0;
    end else begin
      dbg_ic_pc_q      <= inport_addr_i;
      dbg_ic_rd_q      <= inport_rd_i;
      dbg_ic_ack_q     <= w_inport_ack;
      dbg_ic_accept_q  <= inport_accept_o;
      dbg_ic_word_q    <= w_inport_rdata[31:0];
      dbg_ic_hold_q    <= rd_hold_q;
      dbg_ic_axrdata_q <= outport_rdata_i;
      dbg_ic_rvalid_q  <= outport_rvalid_i;
      dbg_ic_rlast_q   <= outport_rlast_i;
      dbg_ic_arvalid_q <= outport_arvalid_o;
      dbg_ic_arready_q <= outport_arready_i;
      dbg_ic_moline_q  <= w_mo_rdata[63:0];
    end
  end
`endif
  // ============================================================================


`ifdef ICWRAP_PROBE
    // Additive, ifdef-gated, default-OFF. COUNTS events over the run instead of
    // sampling single cycles, so 1-cycle ack pulses cannot be missed.
    integer c_rd, c_acc, c_ack, c_mord, c_moack, c_cycles, iwp_rep;
    always_ff @(posedge clk_i) begin
        if (reset) begin
            c_rd<=0; c_acc<=0; c_ack<=0; c_mord<=0; c_moack<=0; c_cycles<=0; iwp_rep<=0;
        end else begin
            c_cycles <= c_cycles + 1;
            if (inport_rd_i)      c_rd    <= c_rd + 1;
            if (inport_accept_o)  c_acc   <= c_acc + 1;
            if (w_inport_ack)     c_ack   <= c_ack + 1;
            if (w_mo_rd)          c_mord  <= c_mord + 1;
            if (w_mo_ack)         c_moack <= c_moack + 1;
            if ((c_cycles % 200000) == 199999 && iwp_rep < 8) begin
                iwp_rep <= iwp_rep + 1;
                $display("[ICWRAP] cyc=%0d | CORE rd=%0d accept=%0d ack=%0d | MEMOUT rd=%0d ack=%0d | now: rd=%b acc=%b ack=%b CacheRW=%b CacheStall=%b mo_rd=%b addr=%h",
                         c_cycles, c_rd, c_acc, c_ack, c_mord, c_moack,
                         inport_rd_i, inport_accept_o, w_inport_ack, w_CacheRW,
                         w_CacheStall, w_mo_rd, inport_addr_i);
            end
        end
    end
    final $display("[ICWRAP-FINAL] cycles=%0d core_rd=%0d core_accept=%0d core_ack=%0d memout_rd=%0d memout_ack=%0d",
                   c_cycles, c_rd, c_acc, c_ack, c_mord, c_moack);
`endif

endmodule
