// tb_c1c2_zone: the whole C1C2 block (secure zone, mailbox, bridges) with
// the testbench in the place of the application zone:
//   - an AXI4 memory on c1m_* stands for the crossbar's slaves: the DDR
//     (0x8000_0000, 512 MB, sparse) and the device registers (0x2000_0000,
//     64 KB), with random wait states;
//   - tasks drive mbx_* as the application core does: one 64-bit beat per
//     32-bit register, data in the half that address bit 2 names.
// The secure core runs fw/tests/mbxsvc. The testbench checks the boot phase
// (what arrives where, release only with the lock), then makes requests:
// AES-256-GCM against a known answer, seal/open round trips with unaligned
// buffers, a tampered tag, bad pointers, copy, the guard after the lock.
`timescale 1ns / 1ps
module tb_c1c2_zone;
  localparam logic [31:0] PASS = 32'h600D_600D, FAIL = 32'h0BAD_0BAD;
  localparam logic [31:0] MBX  = 32'h2000_6000;      // where the crossbar maps the mailbox
  localparam logic [31:0] SH   = 32'h8500_0000;      // shared window
  localparam int unsigned ID_W = 6;

  logic clk = 0, rst_n = 0;
  always #10 clk = ~clk;                             // 50 MHz
  int unsigned cyc = 0;
  always @(posedge clk) cyc++;

  int unsigned errors = 0, checks = 0;
  task automatic check(input bit cond, input string msg);
    checks++;
    if (!cond) begin errors++; $display("[FAIL] %s", msg); end
    else if ($test$plusargs("VERBOSE")) $display("[PASS] %s", msg);
  endtask

  // ------------------------------------------------------------ DUT
  logic        uart_tx, alert_fatal, alert_recov, c2_release, c2_debug_en, app_lock, mbx_irq;
  logic            mbx_awvalid = 0, mbx_awready, mbx_wvalid = 0, mbx_wready, mbx_wlast = 0;
  logic            mbx_bvalid, mbx_bready = 0, mbx_arvalid = 0, mbx_arready, mbx_rvalid, mbx_rready = 0, mbx_rlast;
  logic [31:0]     mbx_awaddr = '0, mbx_araddr = '0;
  logic [ID_W-1:0] mbx_awid = '0, mbx_arid = '0, mbx_bid, mbx_rid;
  logic [7:0]      mbx_awlen = '0, mbx_arlen = '0, mbx_wstrb = '0;
  logic [63:0]     mbx_wdata = '0, mbx_rdata;
  logic [1:0]      mbx_bresp, mbx_rresp;
  logic [31:0]     c1m_awaddr, c1m_araddr;
  logic [63:0]     c1m_wdata, c1m_rdata;
  logic [7:0]      c1m_wstrb;
  logic [1:0]      c1m_bresp, c1m_rresp;
  logic            c1m_awvalid, c1m_awready, c1m_wvalid, c1m_wready, c1m_bvalid, c1m_bready;
  logic            c1m_arvalid, c1m_arready, c1m_rvalid, c1m_rready;

  c1c2_zone #(.XBAR_ID_W(ID_W)) dut (
      .clk, .rst_n,
      .c1_uart_tx_o(uart_tx), .c1_uart_rx_i(1'b1),
      .c1_alert_fatal_o(alert_fatal), .c1_alert_recov_o(alert_recov),
      .c2_release_o(c2_release), .c2_debug_en_o(c2_debug_en), .app_lock_o(app_lock),
      .mbx_irq_o(mbx_irq), .*);

  // ------------------------------------------------------------ memory on c1m_*
  byte unsigned mem [int unsigned];                  // by byte address
  function automatic byte unsigned mem_rd(int unsigned a);
    return mem.exists(a) ? mem[a] : 8'hA5;
  endfunction
  function automatic bit mapped(logic [31:0] a);
    return (a >= 32'h8000_0000 && a <= 32'h9FFF_FFFF) || a[31:16] == 16'h2000;
  endfunction

  int unsigned n_c1_wr = 0, n_c1_rd = 0, n_c1_err = 0;
  logic [31:0] wa_q, ra_q;
  logic        w_ph = 0, b_ph = 0, r_ph = 0, b_err, r_err;
  int          b_wait, r_wait;
  logic [15:0] lfsr = 16'hBEEF;
  always @(posedge clk) lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};

  assign c1m_awready = !w_ph && !b_ph && lfsr[0];
  assign c1m_wready  = w_ph && lfsr[1];
  assign c1m_bvalid  = b_ph && b_wait == 0;
  assign c1m_bresp   = b_err ? 2'b10 : 2'b00;
  assign c1m_arready = !r_ph && lfsr[2];
  assign c1m_rvalid  = r_ph && r_wait == 0;
  assign c1m_rresp   = r_err ? 2'b10 : 2'b00;
  always_comb for (int i = 0; i < 8; i++)
    c1m_rdata[8*i +: 8] = r_err ? 8'hEE : mem_rd({ra_q[31:3], 3'b000} + i);

  task automatic addr_rules(input logic [31:0] a, input string what);
    if (app_lock && !(a >= SH && a <= SH + 32'h00FF_FFFF))
      check(0, $sformatf("c1m %s address %h outside the shared window after the lock", what, a));
    // memory gets the address of the 8-byte beat (the behavioural DDR of the SoC simulation
    // reads eight bytes from wherever the address points)
    if (a[31] && a[2:0] != 3'b000)
      check(0, $sformatf("c1m %s address %h to memory is not aligned to the beat", what, a));
  endtask

  always @(posedge clk) if (rst_n) begin
    if (c1m_awvalid && c1m_awready) begin wa_q <= c1m_awaddr; w_ph <= 1; addr_rules(c1m_awaddr, "write"); end
    if (c1m_wvalid && c1m_wready) begin
      w_ph <= 0; b_ph <= 1; b_wait <= lfsr[5:4]; b_err <= !mapped(wa_q); n_c1_wr++;
      // one 32-bit half per beat: to memory either half (the address is the beat's), to a
      // device the half its address names
      if (c1m_wstrb == 8'h00 || (|c1m_wstrb[3:0] && |c1m_wstrb[7:4]) ||
          (!wa_q[31] && (wa_q[2] ? |c1m_wstrb[3:0] : |c1m_wstrb[7:4])))
        check(0, $sformatf("c1m write %h: strobes %b not in one half, or not the addressed one", wa_q, c1m_wstrb));
      if (mapped(wa_q)) begin
        for (int i = 0; i < 8; i++)
          if (c1m_wstrb[i]) mem[{wa_q[31:3], 3'b000} + i] = c1m_wdata[8*i +: 8];
      end else n_c1_err++;
    end
    if (b_ph && b_wait != 0) b_wait <= b_wait - 1;
    if (c1m_bvalid && c1m_bready) b_ph <= 0;
    if (c1m_arvalid && c1m_arready) begin
      ra_q <= c1m_araddr; r_ph <= 1; r_wait <= lfsr[7:6]; r_err <= !mapped(c1m_araddr); n_c1_rd++;
      addr_rules(c1m_araddr, "read");
      if (!mapped(c1m_araddr)) n_c1_err++;
    end
    if (r_ph && r_wait != 0) r_wait <= r_wait - 1;
    if (c1m_rvalid && c1m_rready) r_ph <= 0;
  end

  // ------------------------------------------------------------ the application core's accesses
  logic [1:0] last_resp;
  task automatic c2_wr(input logic [31:0] a, input logic [31:0] d);
    logic [ID_W-1:0] id = $urandom;
    mbx_awaddr <= a; mbx_awid <= id; mbx_awlen <= 8'd0; mbx_awvalid <= 1'b1;
    do @(posedge clk); while (!mbx_awready);
    mbx_awvalid <= 1'b0;
    mbx_wdata <= a[2] ? {d, 32'hDEAD_0000} : {32'hDEAD_0000, d};
    mbx_wstrb <= a[2] ? 8'hF0 : 8'h0F; mbx_wlast <= 1'b1; mbx_wvalid <= 1'b1;
    do @(posedge clk); while (!mbx_wready);
    mbx_wvalid <= 1'b0; mbx_bready <= 1'b1;
    do @(posedge clk); while (!mbx_bvalid);
    last_resp = mbx_bresp;
    if (mbx_bid != id) check(0, "mailbox B id");
    mbx_bready <= 1'b0;
  endtask
  task automatic c2_rd(input logic [31:0] a, output logic [31:0] d);
    logic [ID_W-1:0] id = $urandom;
    mbx_araddr <= a; mbx_arid <= id; mbx_arlen <= 8'd0; mbx_arvalid <= 1'b1;
    do @(posedge clk); while (!mbx_arready);
    mbx_arvalid <= 1'b0; mbx_rready <= 1'b1;
    do @(posedge clk); while (!mbx_rvalid);
    d = a[2] ? mbx_rdata[63:32] : mbx_rdata[31:0]; last_resp = mbx_rresp;
    if (mbx_rid != id || !mbx_rlast) check(0, "mailbox R id / last");
    mbx_rready <= 1'b0;
  endtask

  // one request, as the Linux driver will make it. cycles = VALID written to interrupt seen.
  int unsigned req_cycles;
  logic [31:0] r_rv, r_out, r_arg0, r_arg1, r_arg2, r_csr_s;
  task automatic request(input logic [31:0] cmd, pa, pl, ta, tl, ra, rl);
    logic [31:0] q;
    int unsigned c0;
    c2_rd(MBX + 'h00, q);
    if (q != 32'h2) check(0, $sformatf("CSR_NS before a request = %h", q));
    c2_wr(MBX + 'h04, cmd); c2_wr(MBX + 'h08, pa); c2_wr(MBX + 'h0C, pl);
    c2_wr(MBX + 'h10, ta);  c2_wr(MBX + 'h14, tl); c2_wr(MBX + 'h18, ra); c2_wr(MBX + 'h1C, rl);
    c2_wr(MBX + 'h00, 32'h1);
    c0 = cyc;
    while (!mbx_irq) @(posedge clk);
    req_cycles = cyc - c0;
    c2_rd(MBX + 'h30, r_csr_s); c2_rd(MBX + 'h38, r_rv);   c2_rd(MBX + 'h34, r_out);
    c2_rd(MBX + 'h20, r_arg0);  c2_rd(MBX + 'h24, r_arg1); c2_rd(MBX + 'h28, r_arg2);
    c2_wr(MBX + 'h00, 32'h8);
    @(posedge clk);
    if (mbx_irq) check(0, "interrupt still up after RESP_ACK");
  endtask

  // ------------------------------------------------------------ firmware, result block, console
  localparam int DTCM_WORDS = dut.u_secure.DTCM_WORDS;
  localparam int RES_IDX    = DTCM_WORDS - 64;
  function automatic logic [31:0] res(int k);
    return dut.u_secure.u_dtcm.mem[RES_IDX+k];
  endfunction
  string fw;
  byte unsigned kat [200];                 // key 32, iv 12, aad 20, pt 60, ct 60, tag 16
  initial begin
    if (!$value$plusargs("FW=%s", fw)) $fatal(1, "+FW=<build dir> required");
    $readmemh({fw, "/c1_rom.hex"},  dut.u_secure.u_rom.mem);
    $readmemh({fw, "/c1_imem.hex"}, dut.u_secure.u_itcm.mem);
    $readmemh({fw, "/c1_dmem.hex"}, dut.u_secure.u_dtcm.mem);
    for (int i = 0; i < 64; i++) dut.u_secure.u_dtcm.mem[RES_IDX+i] = '0;
    $readmemh({fw, "/kat_gcm3.hex"}, kat);
  end
  initial begin : uart_mon
    real bit_ns = 1.0e9 / 3125000;         // divisor 1 at 50 MHz
    byte c; string line = "";
    forever begin
      @(negedge uart_tx);
      #(bit_ns * 1.5);
      for (int b = 0; b < 8; b++) begin c[b] = uart_tx; #(bit_ns); end
      if (c == 8'h0a) begin $display("[UART] %s", line); line = ""; end
      else if (c != 8'h0d) line = {line, string'(c)};
    end
  end
  always @(posedge clk) if (rst_n && c2_release && !app_lock) begin
    $display("[FAIL] application core released without the lock"); $finish;
  end
  initial begin
    #2s;
    $display("[FAIL] timeout  status=%h checks=%0d pc=%h", res(0), res(1), dut.u_secure.dbg_pc);
    $display("1 TEST(S) FAILED"); $finish;
  end

  // ------------------------------------------------------------ test
  task automatic put(input logic [31:0] a, input byte unsigned d[]);
    foreach (d[i]) mem[a + i] = d[i];
  endtask
  function automatic bit same(input logic [31:0] a, input byte unsigned d[]);
    foreach (d[i]) if (mem_rd(a + i) !== d[i]) return 0;
    return 1;
  endfunction
  // parameter block: key, iv, aad length, aad. (Initialisers on variables
  // declared in the test's own blocks run once, at time 0: assign instead.)
  task automatic put_param(input logic [31:0] a, input byte unsigned key[], iv[], aad[]);
    int unsigned n = aad.size();
    put(a, key); put(a + 32, iv);
    for (int i = 0; i < 4; i++) mem[a + 44 + i] = n[8*i +: 8];
    put(a + 48, aad);
  endtask

  byte unsigned key[], iv[], aad[], pt[], ct[], tg[], x[];
  logic [31:0] q;
  int unsigned sizes[] = '{1, 15, 16, 17, 64, 1024, 4096};
  int unsigned c_release;

  initial begin
    repeat (5) @(posedge clk);
    rst_n = 1;

    // ---- boot phase
    check(!c2_release && !app_lock, "application core held in reset out of reset");
    while (!c2_release) @(posedge clk);
    c_release = cyc;
    check(app_lock && !c2_debug_en, "released with the lock set, debug not enabled");
    begin
      bit ok;
      ok = 1;
      for (int i = 0; i < 16; i++) begin
        logic [31:0] w;
        w = 32'hB007_0000 + i;
        for (int b = 0; b < 4; b++) if (mem_rd(32'h8020_0000 + 4*i + b) !== w[8*b +: 8]) ok = 0;
      end
      check(ok, "boot: words written by the secure core are in the DDR at 0x8020_0000");
      check(mem_rd(32'h8020_0041) === 8'h5A && mem_rd(32'h8020_0040) === 8'hA5,
            "boot: single byte written at 0x8020_0041 only");
      check(mem_rd(32'h2000_2010) === 8'h5D && mem_rd(32'h2000_2013) === 8'h01 && mem_rd(32'h2000_2014) === 8'hA5,
            "boot: device window 0xE000_2010 arrives at 0x2000_2010");
      check(mem_rd(32'h2000_0000) === "!" && mem_rd(32'h2000_0001) === 8'hA5,
            "boot: one byte to the application zone's UART at 0x2000_0000");
      check(mem_rd(32'h2000_001C) === 8'hC1 && mem_rd(32'h2000_001D) === 8'hA5,
            "boot: one byte to the UART's scratch register at 0x2000_001C");
      check(n_c1_err == 0, "boot: no access outside the application zone's map");
    end
    $display("[TB] application core released at cycle %0d (%0d writes, %0d reads by the secure core)",
             c_release, n_c1_wr, n_c1_rd);

    // ---- AES-256-GCM against the known answer (gcm3: 20 B aad, 60 B plaintext)
    key = new[32]; iv = new[12]; aad = new[20]; pt = new[60]; ct = new[60]; tg = new[16];
    foreach (key[i]) key[i] = kat[i];
    foreach (iv[i])  iv[i]  = kat[32 + i];
    foreach (aad[i]) aad[i] = kat[44 + i];
    foreach (pt[i])  pt[i]  = kat[64 + i];
    foreach (ct[i])  ct[i]  = kat[124 + i];
    foreach (tg[i])  tg[i]  = kat[184 + i];
    put_param(SH, key, iv, aad);
    put(SH + 'h1000, pt);
    request(1, SH, 48 + 20, SH + 'h1000, 60, SH + 'h2000, 76);
    check(r_rv == 0 && r_csr_s == 1 && r_out == 76, $sformatf("known answer: RV=%0d CSR_S=%0d OUTPUT_LEN=%0d", r_rv, r_csr_s, r_out));
    check(same(SH + 'h2000, ct), "known answer: ciphertext");
    check(same(SH + 'h2000 + 60, tg), "known answer: tag");
    check(same(SH + 'h1000, pt), "known answer: plaintext buffer untouched");
    $display("[TB] seal 60 B: %0d cycles request to interrupt; secure core %0d total, %0d in AES-GCM",
             req_cycles, r_arg0, r_arg1);
    // and back
    request(2, SH, 48 + 20, SH + 'h2000, 76, SH + 'h3000, 60);
    check(r_rv == 0 && r_out == 60 && same(SH + 'h3000, pt), "known answer: open returns the plaintext");

    // ---- round trips, buffers at every byte alignment, near the window's end
    foreach (sizes[k]) begin
      int unsigned n;
      logic [31:0] a_pt, a_ct, a_bk;
      n    = sizes[k];
      a_pt = SH + 32'h10_0000 + (k % 4);
      a_ct = SH + 32'h20_0000 + ((k + 1) % 4);
      a_bk = (k == 6) ? SH + 32'h100_0000 - n : SH + 32'h30_0000 + ((k + 2) % 4);
      x = new[n]; foreach (x[i]) x[i] = $urandom;
      put(a_pt, x);
      request(1, SH, 68, a_pt, n, a_ct, n + 16);
      check(r_rv == 0 && r_out == n + 16, $sformatf("seal %0d B: RV=%0d OUTPUT_LEN=%0d", n, r_rv, r_out));
      check(n < 8 || !same(a_ct, x), $sformatf("seal %0d B: output differs from the input", n));
      $display("[TB] seal %0d B, unaligned buffers: %0d cycles request to interrupt; secure core %0d total, %0d in AES-GCM",
               n, req_cycles, r_arg0, r_arg1);
      request(2, SH, 68, a_ct, n + 16, a_bk, n);
      check(r_rv == 0 && r_out == n && same(a_bk, x), $sformatf("open %0d B returns the plaintext", n));
      if (n == 1024) begin
        // tampered tag, then tampered ciphertext: refused, nothing written
        byte unsigned z[];
        z = new[n];
        foreach (z[i]) z[i] = 8'h77;
        put(a_bk, z);
        mem[a_ct + n + 3] ^= 8'h01;
        request(2, SH, 68, a_ct, n + 16, a_bk, n);
        check(r_rv == 11 && r_csr_s == 2 && r_out == 0 && same(a_bk, z), "tampered tag: refused, output buffer untouched");
        mem[a_ct + n + 3] ^= 8'h01; mem[a_ct + 100] ^= 8'h80;
        request(2, SH, 68, a_ct, n + 16, a_bk, n);
        check(r_rv == 11 && same(a_bk, z), "tampered ciphertext: refused, output buffer untouched");
        mem[a_ct + 100] ^= 8'h80;
        request(2, SH, 68, a_ct, n + 16, a_bk, n);
        check(r_rv == 0 && same(a_bk, x), "restored ciphertext opens again");
      end
    end

    // ---- cost with word-aligned buffers, as a driver will lay them out
    foreach (sizes[k]) if (sizes[k] >= 1024) begin
      int unsigned n;
      n = sizes[k];
      x = new[n]; foreach (x[i]) x[i] = $urandom;
      put(SH + 32'h40_0000, x);
      request(1, SH, 68, SH + 32'h40_0000, n, SH + 32'h50_0000, n + 16);
      check(r_rv == 0 && r_out == n + 16, $sformatf("seal %0d B, aligned", n));
      $display("[TB] seal %0d B, aligned buffers: %0d cycles request to interrupt (%0d in AES-GCM) -> %0d kB/s at 50 MHz, %0d kB/s at 100 MHz",
               n, req_cycles, r_arg1, (50_000_000.0 / req_cycles) * n / 1000.0, (100_000_000.0 / req_cycles) * n / 1000.0);
      request(2, SH, 68, SH + 32'h50_0000, n + 16, SH + 32'h60_0000, n);
      check(r_rv == 0 && same(SH + 32'h60_0000, x), $sformatf("open %0d B, aligned", n));
    end

    // ---- errors the secure core reports
    request(1, SH, 68, SH + 'h1000, 60, SH + 'h2000, 75);
    check(r_rv == 6 && r_out == 76 && r_csr_s == 2, "RX too small: RV 6 with the needed length");
    request(1, SH, 40, SH + 'h1000, 60, SH + 'h2000, 76);
    check(r_rv == 2, "short parameter block: RV 2");
    request(1, SH, 68, SH + 'h1000, 4097, SH + 'h2000, 5000);
    check(r_rv == 9, "plaintext too long: RV 9");
    request(32'h77, SH, 0, SH, 0, SH, 0);
    check(r_rv == 5, "unknown command: RV 5");

    // ---- pointers outside the shared window: answered by hardware
    begin
      int unsigned rd0, wr0;
      rd0 = n_c1_rd; wr0 = n_c1_wr;
      request(1, SH, 68, 32'h8020_0000, 64, SH + 'h2000, 80);
      check(r_rv == 1 && r_csr_s == 2, "TX in the kernel's memory: refused by the mailbox");
      request(3, SH, 0, SH + 'h1000, 64, 32'h8000_0000, 64);
      check(r_rv == 1, "RX in OpenSBI's memory: refused by the mailbox");
      request(1, 32'h1001_0000, 68, SH + 'h1000, 60, SH + 'h2000, 76);
      check(r_rv == 1, "parameters in the secure core's DTCM: refused by the mailbox");
      request(3, SH, 0, SH + 32'h00FF_FFF0, 32, SH, 32);
      check(r_rv == 1, "TX running past the shared window: refused by the mailbox");
      check(n_c1_rd == rd0 && n_c1_wr == wr0, "the secure core touched nothing for those four");
    end

    // ---- copy, guard after the lock
    x = new[100]; foreach (x[i]) x[i] = i + 1;
    put(SH + 'h5003, x);
    request(3, SH, 0, SH + 'h5003, 100, SH + 'h6001, 100);
    check(r_rv == 0 && r_out == 100 && same(SH + 'h6001, x), "copy 100 B between unaligned buffers");
    $display("[TB] copy 100 B: %0d cycles request to interrupt", req_cycles);
    request(6, SH, 0, SH, 0, SH, 0);
    check(r_rv == 0 && r_arg0 == 2 && r_arg1 == 3, $sformatf("after the lock both probes are refused (refused=%0d CTRL=%h)", r_arg0, r_arg1));

    // ---- the application side cannot do the secure side's part
    c2_wr(MBX + 'h30, 32'h1); c2_wr(MBX + 'h38, 32'h0);
    c2_rd(MBX + 'h3C, q);
    check(q == 2, "application writes to CSR_S and RV counted as violations");
    c2_rd(MBX + 'h00, q); check(q == 32'h2, "mailbox idle");

    // ---- finish
    request(32'hFF, SH, 0, SH, 0, SH, 0);
    check(r_rv == 0, "end command answered");
    repeat (200) @(posedge clk);
    check(res(0) == PASS, $sformatf("firmware result: status=%h checks=%0d fails=%0d first_fail=%0d", res(0), res(1), res(2), res(3)));
    check(!alert_fatal && !alert_recov, "no alert");
    $display("[C1] requests served=%0d traps=%0d CTRL=%h", res(4), res(5), res(6));
    $display("checks=%0d errors=%0d  secure-core accesses to the application zone: %0d writes, %0d reads",
             checks, errors, n_c1_wr, n_c1_rd);
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("%0d TEST(S) FAILED", errors);
    $finish;
  end
endmodule
