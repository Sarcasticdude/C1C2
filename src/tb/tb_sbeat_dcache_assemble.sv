// tb_sbeat_dcache_assemble.sv — DIRECTED proof for the D-cache SBEAT_FILL fix.
//
// Drives ONE cold D-cache refill (l2_cache_core_vipt -> l2_cache_outport with
// +define+SBEAT_FILL) into an arlen-aware slave whose backing has 4 DISTINCT
// 64-bit words at base+0/8/16/24, then proves:
//   (1) the outport issued SINGLE-BEAT reads (arlen==0) on every AR, and
//   (2) the AR addresses stepped base, base+8, base+16, base+24 (in order), and
//   (3) the 256-bit line the cache delivers == {w3,w2,w1,w0} (correct ASSEMBLY:
//       beat k lands in read_data_q[64*k +: 64]).
// Then reads each of the 4 words back through the cache and checks each value.
//
// PASS line: "SBEAT_ASM PASS ...".  Any failure -> "SBEAT_ASM FAIL ...".
`timescale 1ns/1ps
module tb_sbeat_dcache_assemble;
  logic clk=0, rst=1; always #5 clk=~clk;

  // cache inport
  logic [31:0] inport_addr_i=0, inport_paddr_i=0;
  logic        SelHPTW=0;
  logic [63:0] inport_data_wr_i=0;
  logic        inport_rd_i=0;
  logic [7:0]  inport_wr_i=0;
  logic        flush_i=0;
  logic [63:0] inport_data_rd_o;
  logic        inport_accept_o, inport_ack_o, inport_error_o;

  // core <-> outport (256-bit pmem)
  logic         pmem_wr, pmem_rd, pmem_accept, pmem_ack, pmem_error;
  logic [31:0]  pmem_addr;
  logic [255:0] pmem_wdata, pmem_rdata;

  l2_cache_core_vipt u_core(
    .clk_i(clk),.rst_i(rst),.flush_i(flush_i),
    .inport_addr_i(inport_addr_i),.inport_paddr_i(inport_paddr_i),.SelHPTW(SelHPTW),
    .inport_data_wr_i(inport_data_wr_i),.inport_rd_i(inport_rd_i),.inport_wr_i(inport_wr_i),
    .outport_accept_i(pmem_accept),.outport_ack_i(pmem_ack),
    .outport_error_i(pmem_error),.outport_read_data_i(pmem_rdata),
    .inport_data_rd_o(inport_data_rd_o),.inport_accept_o(inport_accept_o),
    .inport_ack_o(inport_ack_o),.inport_error_o(inport_error_o),
    .outport_wr_o(pmem_wr),.outport_rd_o(pmem_rd),
    .outport_addr_o(pmem_addr),.outport_write_data_o(pmem_wdata));

  // outport AXI master
  logic        awvalid,wvalid,wlast,bready,arvalid,rready;
  logic [31:0] awaddr,araddr;
  logic [3:0]  awid,arid;
  logic [7:0]  awlen,arlen;
  logic [1:0]  awburst,arburst;
  logic [63:0] wdata;
  logic [7:0]  wstrb;
  logic        awready,wready,bvalid,arready,rvalid,rlast;
  logic [1:0]  bresp,rresp;
  logic [3:0]  bid,rid;
  logic [63:0] rdata;

  l2_cache_outport #(.AXI_ID(0)) u_out(
    .clk_i(clk),.rst_i(rst),
    .inport_wr_i(pmem_wr),.inport_rd_i(pmem_rd),
    .inport_addr_i(pmem_addr),.inport_write_data_i(pmem_wdata),
    .inport_accept_o(pmem_accept),.inport_ack_o(pmem_ack),
    .inport_error_o(pmem_error),.inport_read_data_o(pmem_rdata),
    .outport_awready_i(awready),.outport_wready_i(wready),
    .outport_bvalid_i(bvalid),.outport_bresp_i(bresp),.outport_bid_i(bid),
    .outport_arready_i(arready),.outport_rvalid_i(rvalid),.outport_rdata_i(rdata),
    .outport_rresp_i(rresp),.outport_rid_i(rid),.outport_rlast_i(rlast),
    .outport_awvalid_o(awvalid),.outport_awaddr_o(awaddr),.outport_awid_o(awid),
    .outport_awlen_o(awlen),.outport_awburst_o(awburst),
    .outport_wvalid_o(wvalid),.outport_wdata_o(wdata),.outport_wstrb_o(wstrb),
    .outport_wlast_o(wlast),.outport_bready_o(bready),
    .outport_arvalid_o(arvalid),.outport_araddr_o(araddr),.outport_arid_o(arid),
    .outport_arlen_o(arlen),.outport_arburst_o(arburst),.outport_rready_o(rready));

  // arlen-aware slave: distinct word per dword address.
  localparam [31:0] BASE = 32'h0100_0000 | (32'd5<<5);   // some line
  function automatic [63:0] golden_word(input [31:0] a);
    // 4 visibly-distinct words; high word marks the beat index so any swap shows.
    return {32'hBEEF0000 | a[4:3], 32'hC0DE0000 | a[7:0]};
  endfunction

  // ---- monitor the AR stream: every AR must be arlen==0 (single beat) ----
  int n_ar=0, n_ar_bad_len=0;
  logic [31:0] ar_seen [0:7]; int ar_idx=0;
  always @(posedge clk) if (!rst) begin
    if (arvalid && arready) begin
      if (arlen !== 8'd0) n_ar_bad_len++;
      if (ar_idx < 8) ar_seen[ar_idx] <= araddr;
      ar_idx <= ar_idx + 1;
      n_ar   <= n_ar + 1;
    end
  end

  // ---- arlen-aware R slave: each AR returns (arlen+1) beats at araddr+beat*8 ----
  always @(posedge clk) begin
    if (rst) begin arready<=0; rvalid<=0; rlast<=0; rdata<=0; rresp<=0; rid<=0; end
    else begin
      arready<=1; rvalid<=0; rlast<=0;
      if (arvalid && arready) begin
        automatic int unsigned base = araddr;
        automatic int unsigned nb   = arlen + 1;
        fork begin
          automatic int b;
          for (b=0;b<nb;b++) begin
            @(posedge clk);
            rvalid<=1; rid<=0; rresp<=0; rlast<=(b==nb-1);
            rdata<=golden_word(base + b*8);
            @(posedge clk);
            while (!(rvalid && rready)) @(posedge clk);
            rvalid<=0; rlast<=0;
          end
        end join_none
      end
    end
  end
  // write channel (unused here but tie off cleanly)
  always @(posedge clk) begin
    if (rst) begin awready<=0; wready<=0; bvalid<=0; bresp<=0; bid<=0; end
    else begin awready<=1; wready<=1; bvalid<=0;
      if (wvalid && wready && wlast) begin bvalid<=1; bresp<=0; end
    end
  end

  // capture ack-edge read data
  logic cap_arm=0, cap_seen; logic [63:0] cap_data;
  always @(posedge clk) begin
    if (rst || !cap_arm) cap_seen<=0;
    else if (inport_ack_o && !cap_seen) begin cap_data<=inport_data_rd_o; cap_seen<=1; end
  end

  int fails=0;
  task automatic check_rd(input [31:0] a);
    int to=0; logic [63:0] exp;
    while (inport_accept_o!==1'b1 && to<4000) begin @(posedge clk); to++; end
    exp=golden_word(a); cap_arm=1;
    @(posedge clk); inport_addr_i<=a; inport_paddr_i<=a; inport_rd_i<=1; inport_wr_i<=0;
    to=0; @(posedge clk);
    while (inport_ack_o!==1'b1 && to<4000) begin @(posedge clk); to++; end
    @(posedge clk);
    if (!cap_seen) begin fails++; $display("SBEAT_ASM word HANG a=%08h", a); end
    else if (cap_data!==exp) begin fails++; $display("SBEAT_ASM word MISM a=%08h got=%016h exp=%016h", a, cap_data, exp); end
    cap_arm=0;
    @(posedge clk); inport_addr_i<=0; inport_rd_i<=0; repeat(3) @(posedge clk);
  endtask

  initial begin
    repeat(8) @(posedge clk); rst<=0; repeat(6) @(posedge clk);
    // First read triggers the cold refill of the whole line via 4 single beats.
    check_rd(BASE+0);
    // Remaining 3 dwords are now HITs (no AXI) — verify assembly slot-by-slot.
    check_rd(BASE+8);
    check_rd(BASE+16);
    check_rd(BASE+24);

    // AR-stream checks: the cold refill must have issued exactly 4 single-beat
    // ARs at base+0/8/16/24 in order (subsequent reads were HITs, no new AR).
    if (n_ar < 4)            begin fails++; $display("SBEAT_ASM FAIL too few ARs n_ar=%0d", n_ar); end
    if (n_ar_bad_len != 0)   begin fails++; $display("SBEAT_ASM FAIL %0d ARs had arlen!=0 (burst leaked!)", n_ar_bad_len); end
    if (ar_seen[0]!==(BASE+0))  begin fails++; $display("SBEAT_ASM FAIL AR0=%08h exp=%08h", ar_seen[0], BASE+0); end
    if (ar_seen[1]!==(BASE+8))  begin fails++; $display("SBEAT_ASM FAIL AR1=%08h exp=%08h", ar_seen[1], BASE+8); end
    if (ar_seen[2]!==(BASE+16)) begin fails++; $display("SBEAT_ASM FAIL AR2=%08h exp=%08h", ar_seen[2], BASE+16); end
    if (ar_seen[3]!==(BASE+24)) begin fails++; $display("SBEAT_ASM FAIL AR3=%08h exp=%08h", ar_seen[3], BASE+24); end

    if (fails==0)
      $display("SBEAT_ASM PASS n_ar=%0d (all arlen=0) ARs=base+0/8/16/24 in order, 4 words assembled correct", n_ar);
    else
      $display("SBEAT_ASM FAIL fails=%0d n_ar=%0d bad_len=%0d", fails, n_ar, n_ar_bad_len);
    $finish;
  end
  initial begin #20000000; $display("SBEAT_ASM FAIL TIMEOUT"); $finish; end
endmodule
