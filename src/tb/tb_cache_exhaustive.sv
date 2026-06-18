// tb_cache_exhaustive.sv — exhaustive module-level verification of the I/D L2
// cache against the full CACHE_VERIFY_SCENARIOS.md matrix (A1..A4, B1..B9,
// C1..C8, D1..D30, E1), driven through the REAL l2_cache_outport AXI burst FSM
// into the provably-AXI4-compliant axi4_compliant_slave (self-checked separately
// in tb_axi4_slave_selfcheck.sv).
//
//   DUT chain:  driver -> REAL core (l2_cache_core_vipt | _32_vipt)
//                       -> REAL l2_cache_outport(.sv | _32.v)
//                       -> axi4_compliant_slave (golden DDR)
//
// CONFIG (defines):
//   CFG_D : 64-bit D-cache  (l2_cache_core_vipt   + l2_cache_outport)
//   CFG_I : 32-bit I-cache  (l2_cache_core_32_vipt + l2_cache_outport_32)
//   (exactly one must be set by the run script)
//
// Each scenario self-checks:
//   (a) DATA: every read == golden (last write to that address), captured on the
//       ack edge (Issue #6: inport_data_rd_o is combinational, latch on ack).
//   (b) NO WEDGE: every request must get its ack within WTO cycles, else hang++.
//   (c) AXI COMPLIANCE: the slave's protocol assertions ($fatal on violation) +
//       end-of-test writeback-integrity check (slave backing == golden for every
//       line the driver ever wrote, proving no evict/B beat was lost).
//
// The slave's latency/gap/backpressure knobs are driven per-scenario to inject
// the "INTERRUPT" semantics on the AXI side (the cache itself serializes inport
// requests, so AXI-side stalls during a refill/evict ARE the interruption that
// stresses the outport + core FSM). A real DUT gap => a wedge/mismatch HERE,
// against the compliant slave.
`timescale 1ns/1ps
`ifdef CFG_I
 `define DW 32
 `define BEW 4
 `define CORE l2_cache_core_32_vipt
`else
 `define CFG_D
 `define DW 64
 `define BEW 8
 `define CORE l2_cache_core_vipt
`endif

module tb_cache_exhaustive;
  logic clk=0, rst=1; always #5 clk=~clk;

  // ---- cache inport (driver side) ----
  logic [31:0]      inport_addr_i=0, inport_paddr_i=0;
  logic             SelHPTW=0;
  logic [`DW-1:0]   inport_data_wr_i=0;
  logic             inport_rd_i=0;
  logic [`BEW-1:0]  inport_wr_i=0;
  logic             flush_i=0;
  logic [`DW-1:0]   inport_data_rd_o;
  logic             inport_accept_o, inport_ack_o, inport_error_o;

  // ---- core <-> outport (256-bit) ----
  logic         co_wr, co_rd, co_accept, co_ack, co_error;
  logic [31:0]  co_addr;
  logic [255:0] co_wdata, co_rdata;

  // ---- outport <-> compliant slave (AXI) ----
  logic        awvalid; logic [31:0] awaddr; logic [3:0] awid; logic [7:0] awlen; logic [1:0] awburst;
  logic        wvalid;  logic [63:0] wdata;  logic [7:0] wstrb; logic wlast;
  logic        bready,bvalid; logic [1:0] bresp; logic [3:0] bid;
  logic        arvalid; logic [31:0] araddr; logic [3:0] arid; logic [7:0] arlen; logic [1:0] arburst;
  logic        rready,rvalid; logic [63:0] rdata; logic [1:0] rresp; logic [3:0] rid; logic rlast;

  // slave timing knobs
  logic [7:0] ar_lat=0,r_lat=0,r_gap=0,aw_lat=0,w_lat=0,b_lat=0;

  // ---------------- DUT: core ----------------
  `CORE u_core(.clk_i(clk),.rst_i(rst),.flush_i(flush_i),
    .inport_addr_i(inport_addr_i),.inport_paddr_i(inport_paddr_i),.SelHPTW(SelHPTW),
    .inport_data_wr_i(inport_data_wr_i),.inport_rd_i(inport_rd_i),.inport_wr_i(inport_wr_i),
    .outport_accept_i(co_accept),.outport_ack_i(co_ack),.outport_error_i(co_error),
    .outport_read_data_i(co_rdata),
    .inport_data_rd_o(inport_data_rd_o),.inport_accept_o(inport_accept_o),
    .inport_ack_o(inport_ack_o),.inport_error_o(inport_error_o),
    .outport_wr_o(co_wr),.outport_rd_o(co_rd),
    .outport_addr_o(co_addr),.outport_write_data_o(co_wdata));

  // ---------------- DUT: outport (AXI burst FSM) ----------------
`ifdef CFG_I
  l2_cache_outport_32 #(.AXI_ID(0)) u_out(
`else
  l2_cache_outport    #(.AXI_ID(0)) u_out(
`endif
    .clk_i(clk),.rst_i(rst),
    .inport_wr_i(co_wr),.inport_rd_i(co_rd),.inport_addr_i(co_addr),
    .inport_write_data_i(co_wdata),
    .inport_accept_o(co_accept),.inport_ack_o(co_ack),.inport_error_o(co_error),
    .inport_read_data_o(co_rdata),
    .outport_awvalid_o(awvalid),.outport_awaddr_o(awaddr),.outport_awid_o(awid),
    .outport_awlen_o(awlen),.outport_awburst_o(awburst),
    .outport_wvalid_o(wvalid),.outport_wdata_o(wdata),.outport_wstrb_o(wstrb),
    .outport_wlast_o(wlast),.outport_bready_o(bready),
    .outport_arvalid_o(arvalid),.outport_araddr_o(araddr),.outport_arid_o(arid),
    .outport_arlen_o(arlen),.outport_arburst_o(arburst),.outport_rready_o(rready),
    .outport_awready_i(awready_w),.outport_wready_i(wready_w),
    .outport_bvalid_i(bvalid_w),.outport_bresp_i(bresp),.outport_bid_i(bid),
    .outport_arready_i(arready_w),.outport_rvalid_i(rvalid_w),.outport_rdata_i(rdata),
    .outport_rresp_i(rresp),.outport_rid_i(rid),.outport_rlast_i(rlast_w));

  // ---------------- compliant slave (golden DDR) ----------------
  // (optional R/B fault injection sits between slave and outport — see below)
  logic awready_s,wready_s,arready_s,rvalid_s,rlast_s,bvalid_s;
  axi4_compliant_slave u_slv(.clk_i(clk),.rst_i(rst),
    .ar_lat_i(ar_lat),.r_lat_i(r_lat),.r_gap_i(r_gap),
    .aw_lat_i(aw_lat),.w_lat_i(w_lat),.b_lat_i(b_lat),
    .awvalid_i(awvalid),.awaddr_i(awaddr),.awid_i(awid),.awlen_i(awlen),.awburst_i(awburst),.awready_o(awready_s),
    .wvalid_i(wvalid),.wdata_i(wdata),.wstrb_i(wstrb),.wlast_i(wlast),.wready_o(wready_s),
    .bvalid_o(bvalid_s),.bresp_o(bresp),.bid_o(bid),.bready_i(bready),
    .arvalid_i(arvalid),.araddr_i(araddr),.arid_i(arid),.arlen_i(arlen),.arburst_i(arburst),.arready_o(arready_s),
    .rvalid_o(rvalid_s),.rdata_o(rdata),.rresp_o(rresp),.rid_o(rid),.rlast_o(rlast_s),.rready_i(rready));

  // straight wires (no fault injection in the functional matrix; slave is the
  // sole driver of these — kept as separate names for readability/extension)
  wire awready_w = awready_s;
  wire wready_w  = wready_s;
  wire arready_w = arready_s;
  wire bvalid_w  = bvalid_s;
  wire rvalid_w  = rvalid_s;
  wire rlast_w   = rlast_s;

  // =========================================================================
  // GOLDEN MODEL  (decoupled from the slave backing store)
  //   gmem[line] = true 256-bit value as the DRIVER wrote it (full coherence ref)
  // =========================================================================
  logic [255:0] gmem [bit [26:0]];
  function automatic [255:0] init_line(input [26:0] li);
    logic [255:0] l; for (int i=0;i<4;i++) l[64*i+:64]={li,2'b0,32'h0BADC0DE+i}; return l;
  endfunction
  function automatic [255:0] gget(input [26:0] li);
    return gmem.exists(li) ? gmem[li] : init_line(li);
  endfunction
`ifdef CFG_I
  function automatic [`DW-1:0] gword(input [31:0] a);  // 32-bit lane by [4:2]
    logic [255:0] l=gget(a[31:5]); return l[{a[4:2],5'b0}+:32];
  endfunction
`else
  function automatic [`DW-1:0] gword(input [31:0] a);  // 64-bit lane by [4:3]
    logic [255:0] l=gget(a[31:5]); return l[{a[4:3],6'b0}+:64];
  endfunction
`endif

  // preload BOTH golden and slave backing with init pattern for any line touched
  task automatic seed_line(input [26:0] li);
    if (!gmem.exists(li)) begin gmem[li]=init_line(li); u_slv.preload_line(li, init_line(li)); end
  endtask

  // =========================================================================
  // ack-edge data capture (Issue #6)
  // =========================================================================
  int mism=0, nops=0, nrd=0, nwr=0, nhang=0, nflush=0;
  // Capture the ack-edge data, ADDRESS-MATCHED to this request. Under a flush
  // that re-enters LOOKUP, a prior read's buffered request can produce a second
  // (LDRET_ACKLATCH +1-delayed) ack pulse before its buffer clears; that lingering
  // ack carries the PRIOR op's addr in inport_addr_m_q. We therefore capture only
  // when the ack's selecting address (inport_addr_m_q == cap_addr) matches THIS
  // request — so a stale tail can never be mis-captured. The cache returns data
  // keyed off inport_addr_m_q[4:3], so this match is the exact correctness gate.
  logic           cap_arm=0, cap_seen;
  logic [31:0]    cap_addr;
  logic [`DW-1:0] cap_data;
  always @(posedge clk) begin
    if (rst || !cap_arm) cap_seen <= 1'b0;
    else if (inport_ack_o && !cap_seen && (u_core.inport_addr_m_q === cap_addr))
      begin cap_data <= inport_data_rd_o; cap_seen <= 1'b1; end
  end
  // drain any lingering external ack before issuing the next request
  task automatic drain_ack; int g=0; while (inport_ack_o===1'b1 && g<64) begin @(posedge clk); g++; end endtask

  localparam int WTO = 4000;   // wedge timeout (>> worst legit refill+evict chain)

  // ---- READ a word, check vs golden ----
  task automatic rd(input [31:0] a);
    int to=0; logic [`DW-1:0] exp;
    seed_line(a[31:5]);
    // Drain any lingering external ack from the PREVIOUS op (LDRET_ACKLATCH makes
    // the ack a +1-delayed pulse that, under flush-stretched timing, can still be
    // high when the next request starts -> would be mis-captured as this op's data).
    drain_ack();
    while (inport_accept_o!==1'b1 && to<WTO) begin @(posedge clk); to++; end
    exp=gword(a); cap_addr=a; cap_arm=1'b1;
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_rd_i<=1'b1; inport_wr_i<=0;
    to=0; @(posedge clk);
    while (inport_ack_o!==1'b1 && to<WTO) begin @(posedge clk); to++; end
    @(posedge clk);
    if (!cap_seen) begin nhang++; if (nhang<12) $display("HANG  rd a=%h state=%0d co_rd=%b co_wr=%b co_acc=%b co_ack=%b",a,u_core.state_q,co_rd,co_wr,co_accept,co_ack); end
    else if (cap_data!==exp) begin mism++; if (mism<20) $display("MISM  rd a=%h got=%h exp=%h",a,cap_data,exp); end
    cap_arm=1'b0;
    @(posedge clk); inport_addr_i<=0; inport_rd_i<=1'b0; nrd++; nops++;
    repeat(2) @(posedge clk);
  endtask

  // ---- WRITE a word (byte-enables) , update golden ----
  task automatic wr(input [31:0] a, input [`DW-1:0] d, input [`BEW-1:0] be);
    int to=0; logic [255:0] l; logic [`DW-1:0] nw;
    seed_line(a[31:5]);
    while (inport_accept_o!==1'b1 && to<WTO) begin @(posedge clk); to++; end
    // update golden
    l=gget(a[31:5]);
`ifdef CFG_I
    nw=l[{a[4:2],5'b0}+:32];
    for (int b=0;b<4;b++) if (be[b]) nw[b*8+:8]=d[b*8+:8];
    l[{a[4:2],5'b0}+:32]=nw; gmem[a[31:5]]=l;
`else
    nw=l[{a[4:3],6'b0}+:64];
    for (int b=0;b<8;b++) if (be[b]) nw[b*8+:8]=d[b*8+:8];
    l[{a[4:3],6'b0}+:64]=nw; gmem[a[31:5]]=l;
`endif
    drain_ack();
    while (inport_accept_o!==1'b1 && to<WTO) begin @(posedge clk); to++; end
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_data_wr_i<=d; inport_wr_i<=be; inport_rd_i<=1'b0;
    to=0; @(posedge clk);
    while (inport_ack_o!==1'b1 && to<WTO) begin @(posedge clk); to++; end
    if (inport_ack_o!==1'b1) begin nhang++; if (nhang<12) $display("HANG  wr a=%h state=%0d co_rd=%b co_wr=%b co_acc=%b co_ack=%b",a,u_core.state_q,co_rd,co_wr,co_accept,co_ack); end
    @(posedge clk); inport_addr_i<=0; inport_wr_i<=0; nwr++; nops++;
    repeat(2) @(posedge clk);
  endtask

  // ---- full-line write helper (4 lanes / 8 lanes) ----
  task automatic wr_line(input [31:0] base, input [255:0] v);
`ifdef CFG_I
    for (int i=0;i<8;i++) wr((base&32'hFFFF_FFE0)|(i<<2), v[32*i+:32], 4'hF);
`else
    for (int i=0;i<4;i++) wr((base&32'hFFFF_FFE0)|(i<<3), v[64*i+:64], 8'hFF);
`endif
  endtask
  // ---- full-line read helper ----
  task automatic rd_line(input [31:0] base);
`ifdef CFG_I
    for (int i=0;i<8;i++) rd((base&32'hFFFF_FFE0)|(i<<2));
`else
    for (int i=0;i<4;i++) rd((base&32'hFFFF_FFE0)|(i<<3));
`endif
  endtask

  // ---- wait N cycles (task scope avoids Verilator fork-LIFETIME on repeat) ----
  task automatic waitn(input int n); for (int z=0;z<n;z++) @(posedge clk); endtask
  // ---- wait until cache back in STATE_LOOKUP (idle) ----
  task automatic wait_lookup; begin int to=0; while (u_core.state_q!==4'd3 && to<WTO) begin @(posedge clk); to++; end end endtask
  // ---- delayed flush pulse (callable inside fork) ----
  task automatic delayed_flush(input int after); waitn(after); flush_i<=1'b1; @(posedge clk); flush_i<=1'b0; endtask
  // ---- delayed reset pulse (callable inside fork) ----
  task automatic delayed_reset(input int after, input int hold);
    waitn(after); rst<=1'b1; waitn(hold); rst<=1'b0; endtask

  // ---- raw request launch (no ack wait, no golden update): for abort tests ----
  task automatic raw_read_req(input [31:0] a);
    seed_line(a[31:5]);
    while (inport_accept_o!==1'b1) @(posedge clk);
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_rd_i<=1'b1; inport_wr_i<=0;
    @(posedge clk); inport_addr_i<=0; inport_rd_i<=1'b0;
  endtask
  task automatic raw_write_req(input [31:0] a, input [`DW-1:0] d);
    seed_line(a[31:5]);
    while (inport_accept_o!==1'b1) @(posedge clk);
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_data_wr_i<=d; inport_wr_i<=~0; inport_rd_i<=1'b0;
    @(posedge clk); inport_addr_i<=0; inport_wr_i<=0;
  endtask
  task automatic clr_inport;
    inport_addr_i<=0; inport_paddr_i<=0; inport_rd_i<=0; inport_wr_i<=0; flush_i<=0; @(posedge clk);
  endtask

  // ---- pulse flush ----
  task automatic do_flush;
    @(posedge clk); flush_i<=1'b1; @(posedge clk); flush_i<=1'b0; nflush++;
    // wait for the cache to return to LOOKUP (flush done)
    begin int to=0; while (u_core.state_q!==4'd3 && to<WTO) begin @(posedge clk); to++; end end
    repeat(2) @(posedge clk);
  endtask

  // ---- set slave timing profile ----
  task automatic prof(input [7:0] arl,rl,rg,awl,wl,bl);
    ar_lat<=arl; r_lat<=rl; r_gap<=rg; aw_lat<=awl; w_lat<=wl; b_lat<=bl; @(posedge clk);
  endtask
  task automatic prof0; prof(0,0,0,0,0,0); endtask

  // address helpers: SET-aliasing addresses (set index = addr[11:5], 32 sets)
  // distinct tags in the SAME set: vary addr[31:12], keep [11:5] fixed.
  localparam [31:0] RBASE = 32'h0008_0000;
  function automatic [31:0] line_in_set(input int setIdx, input int tag);
    return RBASE | (tag<<12) | (setIdx<<5);
  endfunction

  // LFSR for fuzz
  logic [31:0] lfsr=32'h1234_ABCD;
  function automatic [31:0] rnd(); lfsr={lfsr[30:0],lfsr[31]^lfsr[21]^lfsr[1]^lfsr[0]}; return lfsr; endfunction

  // per-scenario banner + checkpoint
  int phase_mism, phase_hang;
  task automatic phase(input string nm);
    if (mism!=phase_mism || nhang!=phase_hang)
      $display("  [%0s] DELTA mism=%0d hang=%0d", nm, mism-phase_mism, nhang-phase_hang);
    else
      $display("  [%0s] OK", nm);
    phase_mism=mism; phase_hang=nhang;
  endtask

  // =========================================================================
  // SCENARIO MATRIX
  // =========================================================================
  task automatic run_matrix;
    // ---------------- A. BASIC ----------------
    prof0;
    rd(line_in_set(0,0));                               phase("A1 single read");
    wr(line_in_set(1,0),{`DW{1'b0}}|64'hA1A1_0001,~0);  phase("A2 single write");
    rd_line(line_in_set(2,0));                          phase("A3 read burst");
    wr_line(line_in_set(3,0),256'h0123456789ABCDEF_FEDCBA9876543210_00112233_44556677_8899AABB_CCDDEEFF); phase("A4 write burst");

    // ---------------- B. SEQUENCES ----------------
    // B1 R-W-R same line
    rd(line_in_set(4,0)); wr(line_in_set(4,0),64'hB1B1,~0); rd(line_in_set(4,0)); phase("B1 RWR");
    // B2 W-R-W
    wr(line_in_set(5,0),64'hB201,~0); rd(line_in_set(5,0)); wr(line_in_set(5,0),64'hB202,~0); phase("B2 WRW");
    // B3 long RWRW chain
    for (int i=0;i<8;i++) begin wr(line_in_set(6,0)+(i&1)*8,64'hB300+i,~0); rd(line_in_set(6,0)+(i&1)*8); end phase("B3 RWRW chain");
    // B4 multi read bursts back-to-back
    for (int i=0;i<4;i++) rd_line(line_in_set(7,i));     phase("B4 read bursts b2b");
    // B5 multi write bursts back-to-back
    for (int i=0;i<4;i++) wr_line(line_in_set(8,i),{8{32'hB500_0000}}|i); phase("B5 write bursts b2b");
    // B6 alternating R/W single
    for (int i=0;i<8;i++) if (i&1) wr(line_in_set(9,0),64'hB600+i,~0); else rd(line_in_set(9,0)); phase("B6 alt RW single");
    // B7 alternating R/W burst
    for (int i=0;i<4;i++) if (i&1) wr_line(line_in_set(10,i),{8{32'hB700}}|i); else rd_line(line_in_set(10,i)); phase("B7 alt RW burst");
    // B8 repeated alternating sequences
    for (int s=0;s<3;s++) for (int i=0;i<4;i++) begin wr(line_in_set(11,s)+i*8,64'hB800+(s<<4)+i,~0); rd(line_in_set(11,s)+i*8); end phase("B8 alt repeated");
    // B9 mixed progression rd-single -> rd-burst -> wr-single -> wr-burst
    rd(line_in_set(12,0)); rd_line(line_in_set(12,1)); wr(line_in_set(12,2),64'hB901,~0); wr_line(line_in_set(12,3),{8{32'hB902}});
    wr(line_in_set(13,0),64'hB903,~0); wr_line(line_in_set(13,1),{8{32'hB904}}); rd(line_in_set(13,2)); rd_line(line_in_set(13,3));
    phase("B9 mixed progression");

    // ---------------- C. INTERRUPTED (AXI-side stalls during refill/evict) ----------------
    // C1 burst-read interrupted -> another burst
    prof(0,4,3,0,0,0);  // refill latency + inter-beat gaps = "interrupt" the read burst
    rd_line(line_in_set(14,0)); rd_line(line_in_set(15,0)); phase("C1 burstR-int -> burst");
    // C2 chain of interrupted ops (read-int -> write-int -> read-int), burst form
    prof(0,5,2,3,3,4);  // every channel stalls
    rd_line(line_in_set(16,0));                          // refill (read) interrupted
    wr_line(line_in_set(16,1),{8{32'hC201}});           // forces evict of set16 -> write interrupted
    rd_line(line_in_set(16,2));                          // refill again -> read interrupted
    phase("C2 chain int (burst)");
    // C3 single form of C2
    prof(2,3,0,2,2,3);
    rd(line_in_set(17,0)); wr(line_in_set(17,1),64'hC301,~0); rd(line_in_set(17,2)); phase("C3 chain int (single)");
    // C4 3 consecutive interrupted reads, single+burst
    prof(3,4,2,0,0,0);
    rd(line_in_set(18,0)); rd(line_in_set(18,1)); rd(line_in_set(18,2));
    rd_line(line_in_set(19,0)); rd_line(line_in_set(19,1)); rd_line(line_in_set(19,2));
    phase("C4 3x int read");
    // C5 3 consecutive interrupted writes, single+burst (force evict each)
    prof(0,0,0,3,3,4);
    // prime set20 with 4 distinct tags then overwrite to force eviction churn
    for (int i=0;i<4;i++) wr(line_in_set(20,i),64'hC500+i,~0);
    for (int i=0;i<3;i++) wr(line_in_set(20,4+i),64'hC5A0+i,~0);  // evict-causing writes, interrupted
    for (int i=0;i<3;i++) wr_line(line_in_set(21,i),{8{32'hC5B0}}|i);
    phase("C5 3x int write");
    // C6 read-burst interrupt -> single interrupt
    prof(2,4,2,0,0,0);
    rd_line(line_in_set(22,0)); rd(line_in_set(23,0)); phase("C6 burstR-int -> single-int");
    // C7 read-burst interrupt -> single COMPLETE (no stall) ; + write form
    prof(0,4,3,0,0,0); rd_line(line_in_set(24,0));
    prof0;             rd(line_in_set(25,0));
    prof(0,0,0,3,3,2); wr_line(line_in_set(26,0),{8{32'hC701}});
    prof0;             wr(line_in_set(27,0),64'hC702,~0);
    phase("C7 int-burst -> complete-single");
    // C8 burst stopped & restarted: same line and different line
    prof(0,6,3,0,0,0);
    rd_line(line_in_set(28,0)); rd_line(line_in_set(28,0));      // same line (2nd is a HIT, no AXI)
    rd_line(line_in_set(29,0)); rd_line(line_in_set(30,0));      // different lines
    phase("C8 stop/restart");

    // ---------------- D. ADVANCED FSM STRESS ----------------
    prof(0,3,1,2,2,2);   // mild stalls everywhere so refill+evict overlap windows widen
    // D1 write burst then read SAME line (RAW through cache - should HIT, no AXI)
    wr_line(line_in_set(0,5),{8{32'hD1D1}}); rd_line(line_in_set(0,5)); phase("D1 W-then-R same line");
    // D2 read burst then write SAME line (WAR)
    rd_line(line_in_set(1,5)); wr_line(line_in_set(1,5),{8{32'hD2D2}}); rd_line(line_in_set(1,5)); phase("D2 R-then-W same line");
    // D3 WAW same line then read (last wins)
    wr(line_in_set(2,5),64'hD301,~0); wr(line_in_set(2,5),64'hD302,~0); rd(line_in_set(2,5)); phase("D3 WAW last wins");
    // D4 refill of A while dirty evict of B (same set): prime set with 4 dirty tags, then miss
    for (int i=0;i<4;i++) wr_line(line_in_set(3,i),{8{32'hD400}}|i);     // 4 dirty ways
    rd_line(line_in_set(3,9));                                            // 5th tag -> evict + refill
    phase("D4 refill+evict overlap");
    // D5 two misses to DIFFERENT sets b2b
    rd_line(line_in_set(4,7)); rd_line(line_in_set(5,7)); phase("D5 2 misses diff sets");
    // D6 two misses to SAME set (churn)
    for (int i=0;i<4;i++) wr_line(line_in_set(6,i),{8{32'hD600}}|i);
    rd_line(line_in_set(6,10)); rd_line(line_in_set(6,11)); phase("D6 same-set churn");
    // D7 HIT right after miss-refill
    rd_line(line_in_set(7,12)); rd(line_in_set(7,12)); phase("D7 hit after refill");
    // D8 miss right after flush
    do_flush(); rd_line(line_in_set(8,12)); phase("D8 miss after flush");
    // D9 flush while a REFILL is in flight
    prof(0,12,2,0,0,0);    // long refill latency -> flush lands during STATE_REFILL
    fork
      rd_line(line_in_set(9,13));
      delayed_flush(3);
    join
    wait_lookup();
    phase("D9 flush during refill");
    // D10 flush while an EVICT is in flight
    prof(0,2,0,0,8,8);     // long write/B latency -> flush lands during EVICT_WAIT
    for (int i=0;i<4;i++) wr_line(line_in_set(10,i),{8{32'hDA00}}|i);
    fork
      rd_line(line_in_set(10,14));   // miss -> evict dirty way (slow B) + refill
      delayed_flush(5);
    join
    wait_lookup();
    phase("D10 flush during evict");
    // D11 reset on rlast beat of a read burst  / D12 reset on B of a write burst.
    // Reset ABORTS the in-flight transfer by design; the data of the aborted op
    // is undefined, so we drive the request RAW (no ack wait), pulse reset during
    // the burst, then prove the cache RECOVERS (clean read works, no wedge).
    prof(0,3,1,0,0,0);                 // refill latency so reset lands mid-R-burst
    raw_read_req(line_in_set(11,15));  // launch a refill, do not wait for ack
    waitn(6); rst<=1'b1; waitn(6); rst<=1'b0; clr_inport(); wait_lookup(); waitn(4);
    rd_line(line_in_set(11,17));        // post-reset clean read must work
    phase("D11 reset mid read-burst");
    prof(0,0,0,0,3,3);                 // write/B latency so reset lands mid-W-burst
    for (int i=0;i<4;i++) wr_line(line_in_set(12,i),{8{32'hDB00}}|i);  // dirty ways
    raw_write_req(line_in_set(12,9),64'hDB99);  // launch an evict+refill, don't wait
    waitn(6); rst<=1'b1; waitn(6); rst<=1'b0; clr_inport(); wait_lookup(); waitn(4);
    // reset dropped the 4 dirty (un-evicted) lines from the cache; golden still
    // claims them -> re-write to restore golden<->slave coherence for the final
    // writeback-integrity check (the reset abort itself was the thing under test).
    for (int i=0;i<4;i++) wr_line(line_in_set(12,i),{8{32'hDB00}}|i);
    rd_line(line_in_set(12,17));        // post-reset clean read must work
    phase("D12 reset mid write-burst");
    // D13 AW ready held LOW many cycles while W queues, then release
    prof(0,0,0,12,0,0);  wr_line(line_in_set(13,16),{8{32'hDD13}}); phase("D13 AW-low backpressure");
    // D14 wready LOW mid-write-burst varying durations
    prof(0,0,0,0,6,0);   wr_line(line_in_set(14,16),{8{32'hDD14}}); phase("D14 wready-low mid burst");
    // D15 rready low mid-refill — N/A: outport ties rready=1 (recorded), still run refill w/ gaps
    prof(0,2,4,0,0,0);   rd_line(line_in_set(15,16)); phase("D15 r-gap (rready tied hi)");
    // D16 AW accepted but W delayed (AW-before-W skew) — the writeback-first-beat case
    prof(0,0,0,0,10,0);  wr_line(line_in_set(16,16),{8{32'hDD16}}); rd_line(line_in_set(16,16)); phase("D16 AW-before-W skew");
    // D17 W leading AW — outport asserts wvalid(=write_active) and awvalid together; slave
    //     accepts AW first by construction. Drive a write and confirm integrity.
    prof(0,0,0,5,0,0);   wr_line(line_in_set(17,16),{8{32'hDD17}}); phase("D17 W-vs-AW order");
    // D18 B same cycle as next AW : tight write stream, b_lat=0
    prof0; for (int i=0;i<4;i++) wr_line(line_in_set(18,i),{8{32'hDD18}}|i); phase("D18 B==next AW");
    // D19 R same cycle as next AR : tight read stream, r_lat=0
    prof0; for (int i=0;i<4;i++) rd_line(line_in_set(19,i)); phase("D19 R==next AR");
    // D20 max-length burst = full line (the cache always uses 4-beat/single; this is its max)
    prof0; rd_line(line_in_set(20,17)); wr_line(line_in_set(20,17),{8{32'hDD20}}); phase("D20 full-line burst");
    // D21 single-beat (the I-cache SBEAT path issues arlen=0) interleaved with multi-beat
    prof(0,2,1,0,0,0); rd(line_in_set(21,17)); rd_line(line_in_set(21,18)); rd(line_in_set(21,19)); phase("D21 single/burst mix");
    // D22 line-boundary crossing: last word of line N then first of N+1
`ifdef CFG_I
    rd(line_in_set(22,17)|32'h1C); rd(line_in_set(22,17)+32'h20); phase("D22 line boundary");
`else
    rd(line_in_set(22,17)|32'h18); rd(line_in_set(22,17)+32'h20); phase("D22 line boundary");
`endif
    // D23 rapid hit/miss/hit/miss
    prof(0,2,0,0,0,0);
    for (int i=0;i<6;i++) begin rd(line_in_set(23,17)); rd_line(line_in_set(23,20+i)); end phase("D23 hit/miss rapid");
    // D24 read HIT while a write to a different line mid-eviction (serialized by cache; check coherence)
    prof(0,0,0,0,6,6);
    for (int i=0;i<4;i++) wr_line(line_in_set(24,i),{8{32'hD424}}|i);
    rd(line_in_set(24,0));           // hit
    wr_line(line_in_set(24,21),{8{32'hD4E1}});  // miss -> evict (slow)
    rd(line_in_set(24,0));           // hit again (may have been evicted; golden tracks)
    phase("D24 hit during evict");
    // D25 evict of a line whose write data is still in store buffer
    prof(0,0,0,0,4,4);
    for (int i=0;i<4;i++) wr(line_in_set(25,i),64'hD500+i,~0);   // dirty 4 ways (partial-line writes)
    rd_line(line_in_set(25,22));                                  // evict one
    rd(line_in_set(25,0));                                        // verify evicted/refilled value
    phase("D25 evict w/ pending store");
    // D26 two outstanding reads to SAME line (2nd should hit/coalesce)
    prof(0,4,2,0,0,0); rd(line_in_set(26,17)); rd(line_in_set(26,17)+8); phase("D26 2 reads same line");
    // D27 full-cache flush evicting MULTIPLE dirty lines
    prof(0,1,0,0,2,2);
    for (int s=0;s<6;s++) for (int w=0;w<2;w++) wr_line(line_in_set(s,30+w),{8{32'hD727}}|(s<<4)|w);
    do_flush();
    for (int s=0;s<6;s++) for (int w=0;w<2;w++) rd(line_in_set(s,30+w));   // verify survived
    phase("D27 multi-dirty flush");
    // D28 counter-wrap stress: sustained traffic to exercise beat/write counters repeatedly
    prof(0,1,1,0,1,1);
    for (int i=0;i<40;i++) begin rd_line(line_in_set(i%8,40+(i%5))); if (i&1) wr_line(line_in_set(i%8,40+(i%5)),{8{32'hD828}}|i); end
    phase("D28 counter wrap");
    // D29 latency JITTER across the matrix — random profiles
    for (int i=0;i<30;i++) begin
      prof(rnd()[2:0],rnd()[3:0],rnd()[1:0],rnd()[2:0],rnd()[2:0],rnd()[2:0]);
      if (rnd()[0]) rd_line(line_in_set(rnd()%8,48+(rnd()%4)));
      else          wr_line(line_in_set(rnd()%8,48+(rnd()%4)),{rnd(),rnd(),rnd(),rnd(),rnd(),rnd(),rnd(),rnd()});
    end
    phase("D29 latency jitter");
    // D30 create_linear traffic: sustained sequential PT-style writes interleaved w/ reads
    prof(0,2,1,0,2,2);
    for (int i=0;i<48;i++) begin
      // sequential page-table-ish writes (zeroing + PTE), forcing refill+evict in 8 sets
      wr_line(line_in_set(i%8,60+(i%6)),{8{32'h0}});          // zeroing
      wr(line_in_set(i%8,60+(i%6))+((i%4)<<3),64'h00000000_000000CF|({i[15:0],16'b0}),~0);  // PTE
      rd(line_in_set(i%8,60+(i%6)));                          // read-back (HPTW-style)
    end
    phase("D30 create_linear pattern");

    // ---------------- E. FUZZ ----------------
    for (int i=0;i<1500;i++) begin
      logic [31:0] a; logic [`DW-1:0] d;
      prof(rnd()[2:0],rnd()[3:0],rnd()[1:0],rnd()[2:0],rnd()[2:0],rnd()[2:0]);
      a = line_in_set(rnd()%8, 70+(rnd()%24)) | ((rnd()%4)<<3);
      d = {rnd(),rnd()};
      case (rnd()[2:0])
        0,1,2: rd(a);
        3,4:   wr(a,d,(rnd()[`BEW-1:0]|1));
        5:     rd_line(a);
        6:     wr_line(a,{rnd(),rnd(),rnd(),rnd(),rnd(),rnd(),rnd(),rnd()});
        7:     if (rnd()[7]) do_flush(); else rd(a);
      endcase
    end
    phase("E1 fuzz 1500 ops");
  endtask

  // helper: settle after a join_any that left a reset pulse running
  task automatic disable_reset_settle;
    rst<=0; wait_lookup();
    // after reset the cache is cold; golden model persists, so reads after the
    // reset re-refill from slave backing (which == golden for written lines).
    waitn(4);
  endtask

  // =========================================================================
  // WRITEBACK-INTEGRITY end check: every line the driver wrote and that the
  // cache evicted must match golden in the slave backing store. We force a full
  // flush so ALL dirty lines are written back, then compare slave vs golden.
  // =========================================================================
  task automatic writeback_integrity(output int wb_mism);
    wb_mism=0;
    do_flush();          // evict everything dirty
    repeat(20) @(posedge clk);
    foreach (gmem[li]) begin
      logic [255:0] sline = u_slv.peek_line(li);
      if (sline !== gmem[li]) begin
        wb_mism++;
        if (wb_mism<20) $display("WB-MISM line=%h slave=%h golden=%h", li, sline, gmem[li]);
      end
    end
  endtask

  // =========================================================================
  int wb=0;
  initial begin
    repeat(8) @(posedge clk); rst<=0; repeat(8) @(posedge clk);
    phase_mism=0; phase_hang=0;
    run_matrix();
    writeback_integrity(wb);
`ifdef CFG_I
    if (mism==0 && nhang==0 && wb==0) $display("CACHE_EXH_I PASS ops=%0d rd=%0d wr=%0d flush=%0d mism=0 hang=0 wb=0",nops,nrd,nwr,nflush);
    else $display("CACHE_EXH_I FAIL ops=%0d mism=%0d hang=%0d wb=%0d",nops,mism,nhang,wb);
`else
    if (mism==0 && nhang==0 && wb==0) $display("CACHE_EXH_D PASS ops=%0d rd=%0d wr=%0d flush=%0d mism=0 hang=0 wb=0",nops,nrd,nwr,nflush);
    else $display("CACHE_EXH_D FAIL ops=%0d mism=%0d hang=%0d wb=%0d",nops,mism,nhang,wb);
`endif
    $finish;
  end
  initial begin #400000000;
`ifdef CFG_I
    $display("CACHE_EXH_I FAIL TIMEOUT ops=%0d mism=%0d hang=%0d",nops,mism,nhang);
`else
    $display("CACHE_EXH_D FAIL TIMEOUT ops=%0d mism=%0d hang=%0d",nops,mism,nhang);
`endif
    $finish; end
endmodule
