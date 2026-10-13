// Scratch testbench: establish facts about the vendored CVW I$ (READ_ONLY_CACHE=1) contract
// for a Wally-style pipelined driver (NextSet from stage A, PAdr/CacheRW from stage C).
// Not part of the repo. Reviewer: Opus, fetch step 3 spec review.
`timescale 1ns/1ps
module tb;
  localparam int PA_BITS=32, LINELEN=256, NUMSETS=128, NUMWAYS=4, WORDLEN=32, LOGBWPL=2, MUXINTERVAL=32;
  localparam int AHBW=64, BEATSPERLINE=4;
  logic clk=0, reset=1;
  always #5 clk = ~clk;

  // core side
  logic        Stall=0, FlushStage=0, InvalidateCache=0;
  logic [1:0]  CacheRW=0;
  logic [11:0] NextSet=0;
  logic [31:0] PAdr=0;
  logic        CacheCommitted, CacheStall, CacheMiss, CacheAccess;
  logic [31:0] ReadDataWord;
  // bus side
  logic CacheBusAck, SelBusBeat; logic [1:0] BeatCount; logic [LINELEN-1:0] FetchBuffer;
  logic [1:0] CacheBusRW; logic [31:0] CacheBusAdr;
  logic [1:0] HTRANS; logic HWRITE; logic [2:0] HSIZE, HBURST; logic [31:0] HADDR;
  logic [63:0] HWDATA, HRDATA; logic [7:0] HWSTRB; logic HREADY, BusStall, BusCommitted;
  logic mo_wr, mo_rd, mo_accept, mo_ack, mo_error; logic [31:0] mo_addr; logic [255:0] mo_wdata, mo_rdata;

  cache #(.USE_SRAM(0), .CACHE_SRAMLEN(128), .PA_BITS(PA_BITS), .LINELEN(LINELEN), .NUMSETS(NUMSETS),
          .NUMWAYS(NUMWAYS), .LOGBWPL(LOGBWPL), .WORDLEN(WORDLEN), .MUXINTERVAL(MUXINTERVAL), .READ_ONLY_CACHE(1))
  dut (.clk, .reset, .Stall, .FlushStage, .CacheRW, .FlushCache(1'b0), .InvalidateCache, .CMOpM(4'b0),
       .NextSet, .PAdr, .ByteMask(4'hF), .WriteData(32'h0), .CacheCommitted, .CacheStall, .ReadDataWord,
       .CacheMiss, .CacheAccess, .SelHPTW(1'b0), .CacheBusAck, .SelBusBeat, .BeatCount, .FetchBuffer,
       .CacheBusRW, .CacheBusAdr);

  ahbcacheinterface #(.AHBW(AHBW), .PA_BITS(PA_BITS), .LLEN(64), .BURST_EN(1), .BEATSPERLINE(BEATSPERLINE),
     .AHBWLOGBWPL(2), .LINELEN(LINELEN), .LLENPOVERAHBW(1), .READ_ONLY_CACHE(1))
  bif (.HCLK(clk), .HRESETn(~reset), .HREADY, .HTRANS, .HWRITE, .HSIZE, .HBURST, .HRDATA, .HADDR, .HWDATA, .HWSTRB,
       .CacheBusAdr, .CacheReadDataWordM(64'h0), .CacheableOrFlushCacheM(1'b1), .Cacheable(1'b1),
       .CacheBusRW, .CacheBusAck, .FetchBuffer, .BeatCount, .SelBusBeat, .PAdr(32'h0), .WriteDataM(64'h0),
       .BusRW(2'b0), .BusAtomic(1'b0), .Funct3(3'b0), .BusCMOZero(1'b0), .Stall(1'b0), .Flush(1'b0),
       .BusStall, .BusCommitted);

  cvw_ahb_to_memout #(.AHBW(AHBW), .PA_BITS(PA_BITS), .LINELEN(LINELEN), .BEATSPERLINE(BEATSPERLINE))
  a2m (.HCLK(clk), .HRESETn(~reset), .HTRANS, .HWRITE, .HSIZE, .HBURST, .HADDR, .HWDATA, .HWSTRB, .HREADY, .HRDATA,
       .mem_out_wr_o(mo_wr), .mem_out_rd_o(mo_rd), .mem_out_addr_o(mo_addr), .mem_out_write_data_o(mo_wdata),
       .mem_out_accept_i(mo_accept), .mem_out_ack_i(mo_ack), .mem_out_error_i(mo_error), .mem_out_read_data_i(mo_rdata));

  // behavioural mem_out responder: one outstanding line read, LAT cycles, word = memword(addr)
  function automatic logic [31:0] memword(input logic [31:0] a); return a ^ 32'h5A5A_0003; endfunction
  int LAT = 6; logic err_mode = 0;
  logic busy=0; int cnt=0; logic [31:0] raddr; int nreq=0;
  assign mo_accept = ~busy;
  always_ff @(posedge clk) begin
    mo_ack <= 0; mo_error <= 0;
    if (reset) begin busy <= 0; end
    else if (!busy && mo_rd) begin busy <= 1; cnt <= LAT; raddr <= mo_addr; nreq <= nreq + 1; end
    else if (busy) begin
      if (cnt == 0) begin
        busy <= 0; mo_ack <= 1; mo_error <= err_mode;
        for (int i=0;i<8;i++) mo_rdata[32*i +: 32] <= memword({raddr[31:5],5'b0} + 32'(4*i));
      end else cnt <= cnt - 1;
    end
  end

  string st;
  always_comb case (dut.cachefsm.CurrState)
    0: st="ACCESS"; 1: st="FETCH"; 2: st="WB"; 3: st="WRITE_LINE"; 4: st="ADDR_SETUP"; default: st="?"; endcase

  // ---------------- pipelined driver (A: NextSet, C: PAdr/CacheRW) ----------------
  logic [31:0] a_addr, c_addr; logic a_v, c_v;
  logic [31:0] stream[$]; int delivered, errors, cyc;
  logic s_stall; logic [31:0] s_data;
  bit verbose = 0;
  task automatic drive();
    NextSet = a_addr[11:0]; PAdr = c_addr; CacheRW = c_v ? 2'b10 : 2'b00;
  endtask
  task automatic step();  // one clock: sample mid-cycle, advance at the edge
    @(negedge clk); s_stall = CacheStall; s_data = ReadDataWord;
    if (verbose) $display("  cyc %0d st=%s A=%h C=%h(v%0d) RW=%b Stall=%0b Hit=%0b data=%h busRW=%b HTRANS=%b bus=%0d Commit=%0b",
        cyc, st, a_addr, c_addr, c_v, CacheRW, s_stall, dut.Hit, s_data, CacheBusRW, HTRANS, bif.AHBBuscachefsm.CurrState, CacheCommitted);
    @(posedge clk); #1; cyc++;
    if (!s_stall) begin
      if (c_v) begin
        delivered++;
        if (s_data !== memword(c_addr)) begin errors++; $display("  MISMATCH @%h got %h exp %h", c_addr, s_data, memword(c_addr)); end
      end
      c_addr = a_addr; c_v = a_v;
      if (stream.size()) begin a_addr = stream.pop_front(); a_v = 1; end else a_v = 0;
    end
    drive();
  endtask
  task automatic run_stream(input logic [31:0] base, input int n, output int cycles);
    stream = {}; for (int i=0;i<n;i++) stream.push_back(base + 32'(4*i));
    delivered = 0; errors = 0; cyc = 0;
    a_addr = stream.pop_front(); a_v = 1; c_v = 0; drive();
    while (delivered < n && cyc < 2000) step();
    cycles = cyc;
  endtask

  int c1, c2;
  initial begin
    repeat (3) @(posedge clk); #1 reset = 0; @(posedge clk); #1;
    // S1: cold stream of 16 words (2 lines): misses
    run_stream(32'h8000_0000, 16, c1);
    $display("S1 cold 16 words: %0d cycles, %0d delivered, %0d errors, %0d line reads", c1, delivered, errors, nreq);
    // S2: warm: same 16 words, all hits -> expect 16+1 cycles (1 word/cycle)
    run_stream(32'h8000_0000, 16, c2);
    $display("S2 warm 16 words: %0d cycles, %0d delivered, %0d errors (1/cycle => %0d)", c2, delivered, errors, 16+1);

    // S3: miss completion: is NextSet sampled in ADDRESS_SETUP (no extra bubble)? 1 miss line then hits.
    verbose = 1;
    $display("S3 trace: miss on 0x80000040 line, then sequential");
    run_stream(32'h8000_0040, 10, c1);
    $display("S3: %0d cycles, %0d delivered, %0d errors", c1, delivered, errors);
    verbose = 0;

    // S4: InvalidateCache in the same cycle as CacheRW on a MISS -> CacheStall?
    a_v = 0; c_v = 0; drive(); repeat (2) step();
    NextSet = 12'h100; PAdr = 32'h8000_1100; CacheRW = 0; @(posedge clk); #1;      // address phase
    CacheRW = 2'b10; InvalidateCache = 1; @(negedge clk);
    $display("S4 invalidate+read miss: CacheStall=%0b Hit=%0b ReadDataWord=%h CacheBusRW=%b (no stall => adapter would ACK a zero word)",
             CacheStall, dut.Hit, ReadDataWord, CacheBusRW);
    @(posedge clk); #1 InvalidateCache = 0; CacheRW = 0; repeat (3) @(posedge clk); #1;

    // S5: FlushStage asserted in the miss-detect ACCESS cycle (CacheCommitted=0 there)
    begin
      int n0; n0 = nreq;
      NextSet = 12'h200; PAdr = 32'h8000_2200; CacheRW = 0; @(posedge clk); #1;
      CacheRW = 2'b10; FlushStage = 1; @(negedge clk);
      $display("S5 miss-detect cycle with FlushStage: CacheCommitted=%0b CacheBusRW=%b HTRANS=%b", CacheCommitted, CacheBusRW, HTRANS);
      @(posedge clk); #1 FlushStage = 0; CacheRW = 0;
      @(negedge clk); $display("S5 next cycle: cache st=%s, bus fsm state=%0d (5=CACHE_FETCH)", st, bif.AHBBuscachefsm.CurrState);
      // now a genuine miss to a different line Y = 0x80003300; check what gets installed
      @(posedge clk); #1 NextSet = 12'h300; PAdr = 32'h8000_3300; CacheRW = 0;
      @(posedge clk); #1 CacheRW = 2'b10;
      begin int k; k=0;
        do begin @(negedge clk); k++; end while (CacheStall && k < 200);
        $display("S5 Y miss delivered after %0d cycles: data=%h exp(Y)=%h exp(X)=%h ; line reads issued=%0d",
                 k, ReadDataWord, memword(32'h8000_3300), memword(32'h8000_2200), nreq-n0);
      end
      @(posedge clk); #1 CacheRW = 0; repeat (20) @(posedge clk); #1;
      // re-read Y from the cache (hit?) to see what was installed under Y's tag
      NextSet = 12'h300; PAdr = 32'h8000_3300; @(posedge clk); #1 CacheRW = 2'b10; @(negedge clk);
      $display("S5 re-read Y: Hit=%0b CacheStall=%0b data=%h (exp %h)", dut.Hit, CacheStall, ReadDataWord, memword(32'h8000_3300));
      @(posedge clk); #1 CacheRW = 0; repeat (20) @(posedge clk); #1;
    end

    // S6: F2: errored refill. (a) invalidate pulsed at mo_ack&error (cache in FETCH); (b) pulsed in WRITE_LINE.
    for (int mode=0; mode<3; mode++) begin
      logic [31:0] adr; adr = 32'h8000_4400 + 32'(mode*32'h1000);
      err_mode = 1;
      NextSet = adr[11:0]; PAdr = adr; CacheRW = 0; @(posedge clk); #1 CacheRW = 2'b10;
      begin int k; k=0;
        while (k < 200) begin
          @(negedge clk);
          if (mode==1) InvalidateCache = mo_ack & mo_error;            // in STATE_FETCH
          if (mode==2) InvalidateCache = (st == "WRITE_LINE");         // in WRITE_LINE
          k++;
          if (!CacheStall && st != "WRITE_LINE" && st != "FETCH") break;
        end
      end
      @(posedge clk); #1 CacheRW = 0; InvalidateCache = 0; err_mode = 0; repeat (3) @(posedge clk); #1;
      NextSet = adr[11:0]; PAdr = adr; @(posedge clk); #1 CacheRW = 2'b10; @(negedge clk);
      $display("S6 mode %0d (%s): re-read after errored refill: Hit=%0b (1 = errored line left valid)", mode,
               mode==0 ? "no invalidate" : (mode==1 ? "inval at mo_ack (FETCH)" : "inval in WRITE_LINE"), dut.Hit);
      @(posedge clk); #1 CacheRW = 0; repeat (25) @(posedge clk); #1;
    end
    // S7: PAdr changed during a committed refill (e.g. a killed C replaced by the redirect target)
    begin
      NextSet = 12'h500; PAdr = 32'h8000_5500; CacheRW = 0; @(posedge clk); #1 CacheRW = 2'b10;
      @(negedge clk); @(posedge clk); #1 PAdr = 32'h8000_6600; NextSet = 12'h600;   // now in FETCH
      begin int k; k=0; do begin @(negedge clk); k++; end while (CacheStall && k < 200); end
      @(posedge clk); #1 CacheRW = 0; repeat (5) @(posedge clk); #1;
      NextSet = 12'h600; PAdr = 32'h8000_6600; @(posedge clk); #1 CacheRW = 2'b10; @(negedge clk);
      $display("S7 PAdr moved mid-refill: re-read Y=0x80006600 Hit=%0b data=%h (Y=%h, X=%h)", dut.Hit, ReadDataWord,
               memword(32'h8000_6600), memword(32'h8000_5500));
      @(posedge clk); #1 CacheRW = 0;
    end
    $finish;
  end
endmodule
