// tb_axi4_slave_selfcheck.sv — prove the compliant slave alone is correct on
// known-good bursts BEFORE trusting it as the golden reference for the cache DUT.
// Drives AR/AW/W as a textbook-compliant master, checks read data == written
// data, rlast count == 1 per burst, beat counts correct, across a sweep of the
// slave's latency/gap/backpressure knobs.
`timescale 1ns/1ps
module tb_axi4_slave_selfcheck;
  logic clk=0, rst=1; always #5 clk=~clk;

  logic [7:0] ar_lat=0,r_lat=0,r_gap=0,aw_lat=0,w_lat=0,b_lat=0;
  // master->slave
  logic        awvalid=0; logic [31:0] awaddr=0; logic [3:0] awid=0; logic [7:0] awlen=0; logic [1:0] awburst=1;
  logic        wvalid=0;  logic [63:0] wdata=0;  logic [7:0] wstrb=8'hFF; logic wlast=0;
  logic        bready=1;
  logic        arvalid=0; logic [31:0] araddr=0; logic [3:0] arid=0; logic [7:0] arlen=0; logic [1:0] arburst=1;
  logic        rready=1;
  // slave->master
  logic awready,wready,bvalid; logic [1:0] bresp; logic [3:0] bid;
  logic arready,rvalid; logic [63:0] rdata; logic [1:0] rresp; logic [3:0] rid; logic rlast;

  axi4_compliant_slave dut(.clk_i(clk),.rst_i(rst),
    .ar_lat_i(ar_lat),.r_lat_i(r_lat),.r_gap_i(r_gap),
    .aw_lat_i(aw_lat),.w_lat_i(w_lat),.b_lat_i(b_lat),
    .awvalid_i(awvalid),.awaddr_i(awaddr),.awid_i(awid),.awlen_i(awlen),.awburst_i(awburst),.awready_o(awready),
    .wvalid_i(wvalid),.wdata_i(wdata),.wstrb_i(wstrb),.wlast_i(wlast),.wready_o(wready),
    .bvalid_o(bvalid),.bresp_o(bresp),.bid_o(bid),.bready_i(bready),
    .arvalid_i(arvalid),.araddr_i(araddr),.arid_i(arid),.arlen_i(arlen),.arburst_i(arburst),.arready_o(arready),
    .rvalid_o(rvalid),.rdata_o(rdata),.rresp_o(rresp),.rid_o(rid),.rlast_o(rlast),.rready_i(rready));

  int errors=0, bursts=0;

  // compliant 4-beat write burst: drive on the NEGEDGE (so values are settled
  // well before the slave's posedge sample), poll handshakes on the posedge.
  task automatic wburst(input [31:0] base, input [63:0] d0,d1,d2,d3, input [7:0] len);
    logic [63:0] dd [4]; int n; n=len+1; dd[0]=d0;dd[1]=d1;dd[2]=d2;dd[3]=d3;
    @(negedge clk); awvalid=1; awaddr=base; awlen=len; awid=0; awburst=1;
    @(posedge clk); while(!awready) @(posedge clk);   // AW accepted at this edge
    @(negedge clk); awvalid=0;
    for (int k=0;k<n;k++) begin
      @(negedge clk); wvalid=1; wdata=dd[k]; wstrb=8'hFF; wlast=(k==n-1);
      @(posedge clk); while(!wready) @(posedge clk);   // beat accepted at this edge
    end
    @(negedge clk); wvalid=0; wlast=0;
    @(posedge clk); while(!bvalid) @(posedge clk);
    if (bresp!==2'b0) begin errors++; $display("SELFCHK W bad bresp=%b",bresp); end
    bursts++;
  endtask

  // compliant read burst, check against expected words
  task automatic rburst(input [31:0] base, input [63:0] e0,e1,e2,e3, input [7:0] len);
    logic [63:0] ee [4]; int n,k,lasts; n=len+1; ee[0]=e0;ee[1]=e1;ee[2]=e2;ee[3]=e3;
    lasts=0;
    @(negedge clk); arvalid=1; araddr=base; arlen=len; arid=0; arburst=1;
    @(posedge clk); while(!arready) @(posedge clk);    // AR accepted
    @(negedge clk); arvalid=0; k=0;
    forever begin
      @(posedge clk);
      if (rvalid && rready) begin
        if (rdata!==ee[k]) begin errors++; $display("SELFCHK R mism beat%0d got=%h exp=%h",k,rdata,ee[k]); end
        if (rlast) begin
          lasts++;
          if (k!=n-1) begin errors++; $display("SELFCHK R early rlast at beat%0d (len%0d)",k,len); end
          break;
        end
        k++;
      end
    end
    if (lasts!=1) begin errors++; $display("SELFCHK R lasts=%0d (exp 1)",lasts); end
    bursts++;
  endtask

  task automatic run_one;
    // 4-beat write then read back
    wburst(32'h0000_2000, 64'h1111_1111_1111_1111,64'h2222_2222_2222_2222,
                          64'h3333_3333_3333_3333,64'h4444_4444_4444_4444, 8'd3);
    rburst(32'h0000_2000, 64'h1111_1111_1111_1111,64'h2222_2222_2222_2222,
                          64'h3333_3333_3333_3333,64'h4444_4444_4444_4444, 8'd3);
    // single-beat write + read (arlen=0)
    wburst(32'h0000_3000, 64'hAAAA_AAAA_AAAA_AAAA,0,0,0, 8'd0);
    rburst(32'h0000_3000, 64'hAAAA_AAAA_AAAA_AAAA,0,0,0, 8'd0);
    // single-beat reads at EACH lane offset of a line (the SBEAT_FILL pattern):
    // write a full line, then read each lane via a separate arlen=0 burst.
    wburst(32'h0000_4000, 64'h0000_0000_0000_00A0,64'h0000_0000_0000_00A1,
                          64'h0000_0000_0000_00A2,64'h0000_0000_0000_00A3, 8'd3);
    rburst(32'h0000_4000, 64'h0000_0000_0000_00A0,0,0,0, 8'd0);  // lane 0
    rburst(32'h0000_4008, 64'h0000_0000_0000_00A1,0,0,0, 8'd0);  // lane 1
    rburst(32'h0000_4010, 64'h0000_0000_0000_00A2,0,0,0, 8'd0);  // lane 2
    rburst(32'h0000_4018, 64'h0000_0000_0000_00A3,0,0,0, 8'd0);  // lane 3
  endtask

  initial begin
    repeat(6) @(posedge clk); rst<=0; repeat(4) @(posedge clk);
    // ideal
    run_one();
    // latency / gap / backpressure sweeps
    ar_lat<=3; r_lat<=5; run_one();
    r_gap<=2;            run_one();
    aw_lat<=4; w_lat<=3; run_one();
    b_lat<=6;            run_one();
    ar_lat<=2;r_lat<=2;r_gap<=1;aw_lat<=2;w_lat<=2;b_lat<=2; run_one();
    repeat(10) @(posedge clk);
    if (errors==0) $display("AXI4_SELFCHK PASS bursts=%0d errors=0", bursts);
    else           $display("AXI4_SELFCHK FAIL bursts=%0d errors=%0d", bursts, errors);
    $finish;
  end
  initial begin #2000000; $display("AXI4_SELFCHK FAIL TIMEOUT bursts=%0d errors=%0d",bursts,errors); $finish; end
endmodule
