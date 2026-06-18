// tb_l2_hang.sv — L2 cache FSM deadlock / lost-AXI-beat reproduction harness.
//
// PURPOSE (2026-06-18): the on-silicon ILA at the Linux create_linear_mapping
// boot hang (storewalk_B.csv) showed the D-cache WEDGED on an L2 access that
// never completes: HPTW IDLE, DCacheBusStallM=1 stuck high, dcache_ack=0,
// own_ack=0, rd_accepted=0, cpu_accept=1. i.e. the L2 accepted a request and
// never returned its ack/data. That is an L2 FSM deadlock waiting on an outport
// (AXI->MIG) response that never arrives.
//
// This TB drives the REAL datapath the silicon uses for a D-cache miss:
//   l2_cache_core_vipt  (the FSM: LOOKUP/REFILL/EVICT/EVICT_WAIT)
//       -> pmem_* 256-bit outport
//   l2_cache_outport    (converts to 64-bit 4-beat AXI bursts; AR/R + AW/W/B)
//       -> AXI
//   axi MIG-LITE model  (this TB; configurable latency, optional beat-drop)
//
// It generates create_linear-style traffic: a long stream of cold misses to
// MANY distinct lines that all alias to a small number of sets, forcing
// back-to-back REFILL + dirty-EVICT cycles, mixed reads/writes, under SWEEPABLE
// CDC/MIG latency. It watches for the silicon signature: the cache asserts
// cpu_accept (inport_accept_o) then NEVER returns inport_ack_o while
// bus_stall (state_q != LOOKUP) stays high -> HANG.
//
// Plusargs:
//   +LAT=<n>        extra response latency (cycles) the MIG model inserts on
//                   AR->R and AW->B (models slow CDC). default 0.
//   +DROP_R=<n>     drop the Nth R beat of the Nth refill burst (fault-inject,
//                   to CONFIRM the deadlock signature). default off (0).
//   +DROP_B=<n>     drop the Nth B response (fault-inject). default off.
//   +REORDER=1      return AW/B in a different interleaving vs AR/R (model the
//                   CDC's independent per-channel FIFOs). default off.
//   +OPS=<n>        number of miss ops to issue. default 600.
//
// Result line: "L2HANG <PASS|HANG> ops=<n> refills=<n> evicts=<n> maxstall=<n>".
`timescale 1ns/1ps
module tb_l2_hang;
  logic clk=0, rst=1; always #5 clk=~clk;

  // ---- cache core inport (core side) ----
  logic [31:0] inport_addr_i=0, inport_paddr_i=0;
  logic        SelHPTW=0;
  logic [63:0] inport_data_wr_i=0;
  logic        inport_rd_i=0;
  logic [7:0]  inport_wr_i=0;
  logic        flush_i=0;
  logic [63:0] inport_data_rd_o;
  logic        inport_accept_o, inport_ack_o, inport_error_o;

  // ---- cache core <-> outport (256-bit pmem) ----
  logic         pmem_wr, pmem_rd;
  logic [31:0]  pmem_addr;
  logic [255:0] pmem_wdata;
  logic         pmem_accept, pmem_ack, pmem_error;
  logic [255:0] pmem_rdata;

  l2_cache_core_vipt dut_core(
    .clk_i(clk),.rst_i(rst),.flush_i(flush_i),
    .inport_addr_i(inport_addr_i),.inport_paddr_i(inport_paddr_i),.SelHPTW(SelHPTW),
    .inport_data_wr_i(inport_data_wr_i),.inport_rd_i(inport_rd_i),.inport_wr_i(inport_wr_i),
    .outport_accept_i(pmem_accept),.outport_ack_i(pmem_ack),
    .outport_error_i(pmem_error),.outport_read_data_i(pmem_rdata),
    .inport_data_rd_o(inport_data_rd_o),.inport_accept_o(inport_accept_o),
    .inport_ack_o(inport_ack_o),.inport_error_o(inport_error_o),
    .outport_wr_o(pmem_wr),.outport_rd_o(pmem_rd),
    .outport_addr_o(pmem_addr),.outport_write_data_o(pmem_wdata));

  // ---- outport (256-bit pmem -> 64-bit AXI 4-beat bursts) ----
  // AXI master signals
  logic        awvalid, wvalid, wlast, bready, arvalid, rready;
  logic [31:0] awaddr, araddr;
  logic [3:0]  awid, arid;
  logic [7:0]  awlen, arlen;
  logic [1:0]  awburst, arburst;
  logic [63:0] wdata;
  logic [7:0]  wstrb;
  logic        awready, wready, bvalid, arready, rvalid, rlast;
  logic [1:0]  bresp, rresp;
  logic [3:0]  bid, rid;
  logic [63:0] rdata;

  // outport AXI master nets (driven by l2_cache_outport, consumed either by the
  // MIG model directly or through the REAL axi_mig_id_adapter when +IDADAPT=1).
  logic        o_awvalid, o_wvalid, o_wlast, o_bready, o_arvalid, o_rready;
  logic [31:0] o_awaddr, o_araddr;
  logic [3:0]  o_awid, o_arid;
  logic [7:0]  o_awlen, o_arlen;
  logic [1:0]  o_awburst, o_arburst;
  logic [63:0] o_wdata;
  logic [7:0]  o_wstrb;
  logic        o_awready, o_wready, o_bvalid, o_arready, o_rvalid, o_rlast;
  logic [1:0]  o_bresp, o_rresp;
  logic [3:0]  o_bid, o_rid;
  logic [63:0] o_rdata;

  l2_cache_outport #(.AXI_ID(0)) dut_out(
    .clk_i(clk),.rst_i(rst),
    .inport_wr_i(pmem_wr),.inport_rd_i(pmem_rd),
    .inport_addr_i(pmem_addr),.inport_write_data_i(pmem_wdata),
    .inport_accept_o(pmem_accept),.inport_ack_o(pmem_ack),
    .inport_error_o(pmem_error),.inport_read_data_o(pmem_rdata),
    .outport_awready_i(o_awready),.outport_wready_i(o_wready),
    .outport_bvalid_i(o_bvalid),.outport_bresp_i(o_bresp),.outport_bid_i(o_bid),
    .outport_arready_i(o_arready),.outport_rvalid_i(o_rvalid),.outport_rdata_i(o_rdata),
    .outport_rresp_i(o_rresp),.outport_rid_i(o_rid),.outport_rlast_i(o_rlast),
    .outport_awvalid_o(o_awvalid),.outport_awaddr_o(o_awaddr),.outport_awid_o(o_awid),
    .outport_awlen_o(o_awlen),.outport_awburst_o(o_awburst),
    .outport_wvalid_o(o_wvalid),.outport_wdata_o(o_wdata),.outport_wstrb_o(o_wstrb),
    .outport_wlast_o(o_wlast),.outport_bready_o(o_bready),
    .outport_arvalid_o(o_arvalid),.outport_araddr_o(o_araddr),.outport_arid_o(o_arid),
    .outport_arlen_o(o_arlen),.outport_arburst_o(o_arburst),.outport_rready_o(o_rready));

  // ---- optional REAL axi_mig_id_adapter between outport and MIG model ----
  // +IDADAPT=1 inserts the production adapter so its AR-FIFO / duplicate-discard
  // / aw_accepted_q write gate are exercised on the real refill/evict traffic.
  // +IDADAPT=0 (default): straight wire-through, MIG model sees the outport AXI.
  int IDADAPT=0;
  initial void'($value$plusargs("IDADAPT=%d",IDADAPT));

  generate
    // The adapter is depth-fixed; instantiate it always and mux which side the
    // MIG model talks to via IDADAPT at the wire-assign level below.
  endgenerate

  // adapter master-side nets (to MIG model)
  logic [5:0]  a_awid, a_arid, a_bid, a_rid;
  logic [31:0] a_awaddr, a_araddr;
  logic [7:0]  a_awlen, a_arlen;
  logic [2:0]  a_awsize, a_arsize;
  logic [1:0]  a_awburst, a_arburst, a_bresp, a_rresp;
  logic        a_awlock, a_arlock, a_awvalid, a_arvalid, a_wvalid, a_wlast;
  logic        a_bvalid, a_bready, a_rvalid, a_rlast, a_rready;
  logic [3:0]  a_awcache, a_arcache, a_awqos, a_arqos;
  logic [2:0]  a_awprot, a_arprot;
  logic [63:0] a_wdata, a_rdata;
  logic [7:0]  a_wstrb;
  logic        a_awready, a_wready, a_arready;

  axi_mig_id_adapter u_idadapt(
    .clk(clk),.rst(rst),
    // slave side (from outport) — note outport ids are 4-bit, zero-extend to 6
    .s_awid({2'b0,o_awid}),.s_awaddr(o_awaddr),.s_awlen(o_awlen),.s_awsize(3'd3),
    .s_awburst(o_awburst),.s_awlock(1'b0),.s_awcache(4'b0),.s_awprot(3'b0),.s_awqos(4'b0),
    .s_awvalid(o_awvalid),.s_awready(o_awready_a),
    .s_wdata(o_wdata),.s_wstrb(o_wstrb),.s_wlast(o_wlast),.s_wvalid(o_wvalid),.s_wready(o_wready_a),
    .s_bid(s_bid_a),.s_bresp(o_bresp_a),.s_bvalid(o_bvalid_a),.s_bready(o_bready),
    .s_arid({2'b0,o_arid}),.s_araddr(o_araddr),.s_arlen(o_arlen),.s_arsize(3'd3),
    .s_arburst(o_arburst),.s_arlock(1'b0),.s_arcache(4'b0),.s_arprot(3'b0),.s_arqos(4'b0),
    .s_arvalid(o_arvalid),.s_arready(o_arready_a),
    .s_rid(s_rid_a),.s_rdata(o_rdata_a),.s_rresp(o_rresp_a),.s_rlast(o_rlast_a),
    .s_rvalid(o_rvalid_a),.s_rready(o_rready),
    // master side (to MIG model)
    .m_awid(a_awid),.m_awaddr(a_awaddr),.m_awlen(a_awlen),.m_awsize(a_awsize),
    .m_awburst(a_awburst),.m_awlock(a_awlock),.m_awcache(a_awcache),.m_awprot(a_awprot),
    .m_awqos(a_awqos),.m_awvalid(a_awvalid),.m_awready(a_awready),
    .m_wdata(a_wdata),.m_wstrb(a_wstrb),.m_wlast(a_wlast),.m_wvalid(a_wvalid),.m_wready(a_wready),
    .m_bid(a_bid),.m_bresp(a_bresp),.m_bvalid(a_bvalid),.m_bready(a_bready),
    .m_arid(a_arid),.m_araddr(a_araddr),.m_arlen(a_arlen),.m_arsize(a_arsize),
    .m_arburst(a_arburst),.m_arlock(a_arlock),.m_arcache(a_arcache),.m_arprot(a_arprot),
    .m_arqos(a_arqos),.m_arvalid(a_arvalid),.m_arready(a_arready),
    .m_rid(a_rid),.m_rdata(a_rdata),.m_rresp(a_rresp),.m_rlast(a_rlast),
    .m_rvalid(a_rvalid),.m_rready(a_rready));
  logic        o_awready_a, o_wready_a, o_bvalid_a, o_arready_a, o_rvalid_a, o_rlast_a;
  logic [1:0]  o_bresp_a, o_rresp_a;
  logic [5:0]  s_bid_a, s_rid_a;
  logic [63:0] o_rdata_a;

  // ---- MUX: choose which producer drives the MIG-model inputs and the
  //          outport response inputs, based on IDADAPT ----
  // outport response inputs (awready/wready/bvalid/.../rvalid/rdata...):
  assign o_awready = IDADAPT ? o_awready_a : awready;
  assign o_wready  = IDADAPT ? o_wready_a  : wready;
  assign o_bvalid  = IDADAPT ? o_bvalid_a  : bvalid;
  assign o_bresp   = IDADAPT ? o_bresp_a   : bresp;
  assign o_bid     = IDADAPT ? s_bid_a[3:0]: bid;
  assign o_arready = IDADAPT ? o_arready_a : arready;
  assign o_rvalid  = IDADAPT ? o_rvalid_a  : rvalid;
  assign o_rdata   = IDADAPT ? o_rdata_a   : rdata;
  assign o_rresp   = IDADAPT ? o_rresp_a   : rresp;
  assign o_rid     = IDADAPT ? s_rid_a[3:0]: rid;
  assign o_rlast   = IDADAPT ? o_rlast_a   : rlast;

  // MIG model inputs: in IDADAPT mode the adapter master side drives them;
  // otherwise the outport drives them directly.
  assign awvalid = IDADAPT ? a_awvalid : o_awvalid;
  assign awaddr  = IDADAPT ? a_awaddr  : o_awaddr;
  assign awid    = IDADAPT ? a_awid[3:0]: o_awid;
  assign awlen   = IDADAPT ? a_awlen   : o_awlen;
  assign awburst = IDADAPT ? a_awburst : o_awburst;
  assign wvalid  = IDADAPT ? a_wvalid  : o_wvalid;
  assign wdata   = IDADAPT ? a_wdata   : o_wdata;
  assign wstrb   = IDADAPT ? a_wstrb   : o_wstrb;
  assign wlast   = IDADAPT ? a_wlast   : o_wlast;
  assign bready  = IDADAPT ? a_bready  : o_bready;
  assign arvalid = IDADAPT ? a_arvalid : o_arvalid;
  assign araddr  = IDADAPT ? a_araddr  : o_araddr;
  assign arid    = IDADAPT ? a_arid[3:0]: o_arid;
  assign arlen   = IDADAPT ? a_arlen   : o_arlen;
  assign arburst = IDADAPT ? a_arburst : o_arburst;
  assign rready  = IDADAPT ? a_rready  : o_rready;
  // adapter master-side response inputs come from the MIG model
  assign a_awready = awready;
  assign a_wready  = wready;
  assign a_bvalid  = bvalid;
  assign a_bresp   = bresp;
  assign a_bid     = {2'b0,bid};
  assign a_arready = arready;
  assign a_rvalid  = rvalid;
  assign a_rdata   = rdata;
  assign a_rresp   = rresp;
  assign a_rid     = {2'b0,rid};
  assign a_rlast   = rlast;

  // ===================================================================
  // AXI MIG-LITE model: backing memory, configurable latency, optional
  // beat-drop. AR/R and AW/W/B handled as independent channel engines so
  // a slow B does not stall R (mirrors the per-channel CDC FIFOs).
  // ===================================================================
  int LAT=0, DROP_R=0, DROP_B=0, REORDER=0, OPS=600, DROP_R_CNT=1;
  initial begin
    void'($value$plusargs("LAT=%d",LAT));
    void'($value$plusargs("DROP_R=%d",DROP_R));
    void'($value$plusargs("DROP_R_CNT=%d",DROP_R_CNT));  // # of consecutive bursts to drop rlast (exercise give-up)
    void'($value$plusargs("DROP_B=%d",DROP_B));
    void'($value$plusargs("REORDER=%d",REORDER));
    void'($value$plusargs("OPS=%d",OPS));
  end

  logic [63:0] mem [bit [28:0]];   // 64-bit word-addressed backing store
  function automatic [63:0] rdmem(input [31:0] byteaddr);
    bit [28:0] wa = byteaddr[31:3];
    if (mem.exists(wa)) return mem[wa];
    // deterministic non-zero default, sign-extended high word so a dropped
    // high beat is visible as a data error too.
    return {32'hffffffff, (byteaddr ^ 32'hA5A50000)};
  endfunction

  // ---- AR / R engine ----
  int  r_burst_id=0;          // counts refill bursts (for DROP_R targeting)
  always @(posedge clk) begin
    if (rst) begin
      arready<=1'b0; rvalid<=1'b0; rlast<=1'b0; rid<=0; rresp<=0; rdata<=0;
      r_burst_id<=0;
    end else begin
      arready<=1'b1;                       // always ready to accept AR
      rvalid<=1'b0; rlast<=1'b0;           // default: no R this cycle
      if (arvalid && arready) begin
        // launch a read burst. arlen-AWARE: emit (arlen+1) beats starting at
        // araddr. The 4-beat burst path uses arlen=3 (base+0/8/16/24); the
        // SBEAT_FILL path issues 4 SEPARATE arlen=0 ARs, each at its own
        // beat address (base = araddr already includes the +beat*8 offset
        // computed by the outport), so each AR here returns exactly 1 beat
        // with rlast. model latency + drop.
        automatic int unsigned base    = araddr;
        automatic int unsigned bid_now = r_burst_id;
        automatic int unsigned nbeats  = arlen + 1;   // 1 (SBEAT) or 4 (burst)
        r_burst_id <= r_burst_id + 1;
        fork
          begin
            automatic int beat;
            automatic int lw;
            for (lw=0; lw<LAT; lw++) @(posedge clk);
            for (beat=0; beat<nbeats; beat++) begin
              // optional drop: skip emitting the LAST beat (rlast) of burst
              // # DROP_R-1. Dropping rlast means read_active_q never clears and
              // read_done_q never pulses -> the cache's pmem_ack (refill ack)
              // never arrives -> STATE_REFILL deadlock (the read-side fault).
              if (DROP_R!=0 && (bid_now >= (DROP_R-1)) && (bid_now < (DROP_R-1+DROP_R_CNT)) && (beat==(nbeats-1))) begin
                // emit nothing for this beat -> outport never sees its rlast/
                // last single beat -> deadlock (the fault-inject case).
                // DROP_R_CNT consecutive bursts dropped exercises the bounded-retry
                // give-up path (re-fetches also fail -> forced error completion).
              end else begin
                @(posedge clk);
                rvalid <= 1'b1;
                rid    <= 0;
                rresp  <= 2'b00;
                rdata  <= rdmem(base + beat*8);
                rlast  <= (beat==(nbeats-1));
                // hold until accepted
                @(posedge clk);
                while (!(rvalid && rready)) @(posedge clk);
                rvalid <= 1'b0; rlast <= 1'b0;
              end
            end
          end
        join_none
      end
    end
  end

  // ---- AW / W / B engine ----
  int  b_id=0;
  logic [31:0] cur_awaddr; logic aw_seen;
  always @(posedge clk) begin
    if (rst) begin
      awready<=1'b0; wready<=1'b0; bvalid<=1'b0; bresp<=0; bid<=0;
      aw_seen<=1'b0; b_id<=0;
    end else begin
      awready<=1'b1;
      wready<=1'b1;
      bvalid<=1'b0;
      if (awvalid && awready) begin cur_awaddr<=awaddr; end
      // collect 4 W beats, write to mem, then issue B (after latency).
      if (wvalid && wready) begin
        // write the beat to backing mem at the burst base + beat offset.
        // (we approximate: the outport sends beats in order; use a running
        //  offset captured per AW. Simplify: write by awaddr+offset.)
      end
      // B response generation on wlast
      if (wvalid && wready && wlast) begin
        automatic int unsigned mybid = b_id;
        b_id <= b_id + 1;
        fork
          begin
            automatic int lw2;
            for (lw2=0; lw2<LAT; lw2++) @(posedge clk);
            if (DROP_B!=0 && (mybid == (DROP_B-1))) begin
              // drop this B entirely -> write_pending_q stuck -> future writes blocked.
            end else begin
              @(posedge clk);
              bvalid <= 1'b1; bresp <= 2'b00; bid <= 0;
              @(posedge clk);
              while (!(bvalid && bready)) @(posedge clk);
              bvalid <= 1'b0;
            end
          end
        join_none
      end
    end
  end

  // capture W beats into mem in order, keyed off the AW address
  logic [31:0] w_base; logic [1:0] w_beat;
  always @(posedge clk) begin
    if (rst) begin w_beat<=0; end
    else begin
      if (awvalid && awready) w_base <= awaddr;
      if (wvalid && wready) begin
        mem[(w_base[31:3]) + w_beat] <= wdata;
        if (wlast) w_beat <= 0; else w_beat <= w_beat + 1;
      end
    end
  end

  // give-up fault monitor: count refill acks that carry an error (the watchdog
  // give-up forces inport_ack_o=read_done_q with inport_error_o=1 -> a VISIBLE
  // bus fault to the cache core, instead of a silent permanent hang).
  int giveup_faults=0;
  always @(posedge clk) if (!rst) begin
    if (pmem_ack && pmem_error) giveup_faults++;
  end

  // ===================================================================
  // HANG monitor — the silicon signature. cpu_accept then no ack while
  // the FSM is OUT of LOOKUP (bus_stall high) for too long.
  // ===================================================================
  localparam int STALL_LIMIT = 4000;  // generous; a real refill is < ~30 cyc
  int stall_cnt=0, maxstall=0;
  logic hang=0;
  // FSM is "busy waiting on outport" whenever state != LOOKUP (3). The silicon
  // wedge is REFILL(6)/EVICT(7)/EVICT_WAIT(8) never returning.
  wire busy = (dut_core.state_q != 4'd3);
  always @(posedge clk) if (!rst) begin
    if (busy) begin
      stall_cnt <= stall_cnt + 1;
      if (stall_cnt+1 > maxstall) maxstall <= stall_cnt+1;
      if (stall_cnt+1 >= STALL_LIMIT && !hang) begin
        hang <= 1'b1;
        $display("L2HANG-DETECT state_q=%0d pmem_rd=%b pmem_wr=%b pmem_accept=%b pmem_ack=%b arvalid=%b rvalid=%b awvalid=%b wvalid=%b bvalid=%b read_active=%b write_pending=%b @%0t",
          dut_core.state_q, pmem_rd, pmem_wr, pmem_accept, pmem_ack,
          arvalid, rvalid, awvalid, wvalid, bvalid,
          dut_out.read_active_q, dut_out.write_pending_q, $time);
      end
    end else stall_cnt <= 0;
  end

  // ---- driver helpers ----
  int refills=0, evicts=0;
  always @(posedge clk) if (!rst) begin
    if (dut_core.state_q!=4'd6 && dut_core.next_state_r==4'd6) refills++;
    if (dut_core.state_q!=4'd7 && dut_core.next_state_r==4'd7) evicts++;
  end

  // ---- read-data scoreboard (proves recovered/re-fetched data is correct) ----
  // model[] mirrors every dword the testbench has written through the cache; an
  // un-written dword reads the MIG model's deterministic default (rdmem). On
  // every completed read we compare the cache's delivered data against the model
  // so a DROP_R re-fetch that returns wrong/partial data is caught.
  logic [63:0] model [bit [28:0]];
  int rd_checks=0, rd_mismatch=0, rd_errors=0;
  function automatic [63:0] expect_data(input [31:0] a);
    bit [28:0] wa = a[31:3];
    if (model.exists(wa)) return model[wa];
    return rdmem(a);
  endfunction

  task automatic do_read(input [31:0] a);
    int to=0;
    logic [63:0] exp;
    while (inport_accept_o!==1'b1 && to<9000 && !hang) begin @(posedge clk); to++; end
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_rd_i<=1'b1; inport_wr_i<=8'b0;
    to=0; @(posedge clk);
    while (inport_ack_o!==1'b1 && to<STALL_LIMIT && !hang) begin @(posedge clk); to++; end
    // On the ack cycle, sample the delivered data and score it. (inport_error_o
    // marks a give-up completion; we do not score those — they are the visible
    // fault by design, not a data path under test.)
    if (inport_ack_o===1'b1) begin
      exp = expect_data(a);
      rd_checks++;
      if (inport_error_o===1'b1) begin
        rd_errors++;   // give-up completion: the visible bus fault (NOT a hang)
      end else if (inport_data_rd_o !== exp) begin
        rd_mismatch++;
        $display("L2HANG-SCOREBOARD MISMATCH a=%08h got=%016h exp=%016h @%0t", a, inport_data_rd_o, exp, $time);
      end
    end
    @(posedge clk); inport_addr_i<=0; inport_rd_i<=1'b0;
    repeat(2) @(posedge clk);
  endtask

  task automatic do_write(input [31:0] a, input [63:0] d);
    int to=0;
    while (inport_accept_o!==1'b1 && to<9000 && !hang) begin @(posedge clk); to++; end
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_data_wr_i<=d; inport_wr_i<=8'hFF; inport_rd_i<=1'b0;
    model[a[31:3]] = d;   // mirror the write for the read scoreboard
    to=0; @(posedge clk);
    while (inport_ack_o!==1'b1 && to<STALL_LIMIT && !hang) begin @(posedge clk); to++; end
    @(posedge clk); inport_addr_i<=0; inport_wr_i<=8'b0;
    repeat(2) @(posedge clk);
  endtask

  int SAMELINE=0;
  initial void'($value$plusargs("SAMELINE=%d",SAMELINE));

  int ops_done=0;
  initial begin
    repeat(8) @(posedge clk); rst<=0; repeat(6) @(posedge clk);

    // SAMELINE mode: hammer ONE set with TWO alternating distinct lines that
    // map to it, forcing the SAME refill addresses (id=0) to be re-issued over
    // and over (refill A, refill B evicts A, refill A evicts B, ...). This is
    // the worst case for the id_adapter duplicate-discard filter: identical
    // {addr,id=0} ARs recur. If the filter wrongly discards a legitimate
    // re-refill -> no R -> STATE_REFILL deadlock.
    if (SAMELINE!=0) begin
      logic [31:0] lA = 32'h0200_0000 | (32'd5<<5);          // set 5, tag 0
      logic [31:0] lB = 32'h0200_0000 | (32'd1<<13) | (32'd5<<5); // set 5, tag 1
      for (int op=0; op<OPS && !hang; op++) begin
        // dirty A then read B (evicts A), dirty B then read A (evicts B) ...
        do_write(lA+0, {32'hffffffff, 32'h1A1A0000|op}); do_read(lA+8);
        do_read(lB+0); do_read(lB+8);   // evicts A (re-refill A next round)
        do_write(lB+16,{32'hffffffff, 32'h1B1B0000|op}); do_read(lA+0); // evicts B, re-refill A
        ops_done=op+1;
      end
      repeat(20) @(posedge clk);
      if (hang) $display("L2HANG HANG ops=%0d refills=%0d evicts=%0d maxstall=%0d (SAMELINE)", ops_done,refills,evicts,maxstall);
      else      $display("L2HANG PASS ops=%0d refills=%0d evicts=%0d maxstall=%0d (SAMELINE)", ops_done,refills,evicts,maxstall);
      $finish;
    end

    // create_linear-style traffic: write-then-conflict so dirty lines must be
    // EVICTED on the next conflicting refill. Use a SMALL set window (8 sets)
    // but MANY distinct tags so every way fills then evicts repeatedly. Mix
    // reads and writes (page-table churn = build PTE (write) then read it).
    for (int op=0; op<OPS && !hang; op++) begin
      // address: set in addr[11:5] (8 sets), tag in addr[31:13] sweeping fast,
      // doubleword in addr[4:3].
      logic [31:0] set;
      logic [31:0] tag;
      logic [31:0] base;
      logic [31:0] tag2;
      logic [31:0] base2;
      set  = (op % 8) << 5;
      tag  = ((op*7+1) % 64) << 13;   // 64 distinct tags -> way thrash+evict
      base = 32'h0100_0000 | tag | set;
      // store the whole line dirty (4 dwords) -> miss+refill, then dirties it.
      do_write(base+0,  {32'hffffffff, 32'h11110000 | op});
      do_write(base+8,  {32'hffffffff, 32'h22220000 | op});
      do_write(base+16, {32'hffffffff, 32'h33330000 | op});
      do_write(base+24, {32'hffffffff, 32'h44440000 | op});
      // read a DIFFERENT tag in the SAME set -> conflict -> evict a dirty way.
      tag2  = ((op*7+5) % 64) << 13;
      base2 = 32'h0100_0000 | tag2 | set;
      do_read(base2+0);
      do_read(base2+8);
      ops_done = op+1;
    end

    repeat(20) @(posedge clk);
    if (hang)
      $display("L2HANG HANG ops=%0d refills=%0d evicts=%0d maxstall=%0d rdchk=%0d mism=%0d err=%0d giveup=%0d",
               ops_done, refills, evicts, maxstall, rd_checks, rd_mismatch, rd_errors, giveup_faults);
    else if (rd_mismatch != 0)
      $display("L2HANG DATAERR ops=%0d refills=%0d evicts=%0d maxstall=%0d rdchk=%0d mism=%0d err=%0d giveup=%0d",
               ops_done, refills, evicts, maxstall, rd_checks, rd_mismatch, rd_errors, giveup_faults);
    else
      $display("L2HANG PASS ops=%0d refills=%0d evicts=%0d maxstall=%0d rdchk=%0d mism=%0d err=%0d giveup=%0d",
               ops_done, refills, evicts, maxstall, rd_checks, rd_mismatch, rd_errors, giveup_faults);
    $finish;
  end

  initial begin #50000000;
    $display("L2HANG HANG ops=%0d refills=%0d evicts=%0d maxstall=%0d (SIM-TIMEOUT)",
             ops_done, refills, evicts, maxstall);
    $finish;
  end
endmodule
