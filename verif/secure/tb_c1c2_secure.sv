// tb_c1c2_secure: testbench of the secure zone (VCS).
//
// Firmware contract (fw/common/result.h): a result block in the top 256 B
// of the DTCM, polled here; the console UART is decoded and printed.
// +TRACE=<file> writes one line per retired instruction in a Spike-like
// format. On the application-zone port sit two 4 KB RAMs with pseudo-random
// wait states: one for the shared window (every 4 KB of 0x8500_0000 ..
// 0x85FF_FFFF is the same RAM) and one at 0x2000_3000, where the device
// window's 0xE000_3000 must arrive. Every other address on that port, and
// the whole mailbox port, answers SLVERR.
`timescale 1ns / 1ps
module tb_c1c2_secure;
  int unsigned MAX_CYCLES = 4_000_000;      // +MAX_CYCLES=<n>
  initial void'($value$plusargs("MAX_CYCLES=%d", MAX_CYCLES));
  localparam logic [31:0] PASS = 32'h600D_600D;
  localparam logic [31:0] FAIL = 32'h0BAD_0BAD;

  logic clk = 1'b0, rst_n = 1'b0;
  always #5 clk = ~clk;

  logic        uart_tx, uart_rx = 1'b1, mbx_irq = 1'b0;
  logic        alert_fatal, alert_recov;
  logic        c2_release, app_lock, c2_debug_en;

  logic [31:0] mbx_awaddr, mbx_wdata, mbx_araddr, mbx_rdata;
  logic [2:0]  mbx_awprot, mbx_arprot;
  logic [3:0]  mbx_wstrb;
  logic [1:0]  mbx_bresp, mbx_rresp;
  logic        mbx_awvalid, mbx_awready, mbx_wvalid, mbx_wready, mbx_bvalid, mbx_bready;
  logic        mbx_arvalid, mbx_arready, mbx_rvalid, mbx_rready;

  logic [31:0] ext_awaddr, ext_wdata, ext_araddr, ext_rdata;
  logic [2:0]  ext_awprot, ext_arprot;
  logic [3:0]  ext_wstrb;
  logic [1:0]  ext_bresp, ext_rresp;
  logic        ext_awvalid, ext_awready, ext_wvalid, ext_wready, ext_bvalid, ext_bready;
  logic        ext_arvalid, ext_arready, ext_rvalid, ext_rready;

  c1c2_secure dut (
      .clk, .rst_n, .uart_tx_o(uart_tx), .uart_rx_i(uart_rx),
      .mbx_irq_i(mbx_irq), .mbx_abort_irq_i(1'b0),
      .alert_fatal_o(alert_fatal), .alert_recov_o(alert_recov),
      .c2_release_o(c2_release), .app_lock_o(app_lock), .c2_debug_en_o(c2_debug_en), .*);

  // ---- mailbox port: error responder
  logic        m_req;
  c1s_axil_regs #(.AW(8)) u_mbx_stub (
      .clk, .rst_n,
      .s_awaddr(mbx_awaddr), .s_awvalid(mbx_awvalid), .s_awready(mbx_awready),
      .s_wdata(mbx_wdata), .s_wstrb(mbx_wstrb), .s_wvalid(mbx_wvalid), .s_wready(mbx_wready),
      .s_bresp(mbx_bresp), .s_bvalid(mbx_bvalid), .s_bready(mbx_bready),
      .s_araddr(mbx_araddr), .s_arvalid(mbx_arvalid), .s_arready(mbx_arready),
      .s_rdata(mbx_rdata), .s_rresp(mbx_rresp), .s_rvalid(mbx_rvalid), .s_rready(mbx_rready),
      .reg_req_o(m_req), .reg_we_o(), .reg_addr_o(), .reg_wdata_o(), .reg_wstrb_o(),
      .reg_ack_i(m_req), .reg_rdata_i(32'hDEAD_BEEF), .reg_err_i(1'b1));

  // ---- application-zone port: shared-window RAM and device RAM, random wait states
  logic        x_req, x_we, x_ack, x_hit, x_dev;
  logic [31:0] x_addr, x_wdata, x_rdata;
  logic [3:0]  x_wstrb;
  logic [31:0] xram [1024], xdev [1024];
  logic [2:0]  x_wait;
  logic [15:0] lfsr = 16'hACE1;
  c1s_axil_regs #(.AW(32)) u_ext_ram (
      .clk, .rst_n,
      .s_awaddr(ext_awaddr), .s_awvalid(ext_awvalid), .s_awready(ext_awready),
      .s_wdata(ext_wdata), .s_wstrb(ext_wstrb), .s_wvalid(ext_wvalid), .s_wready(ext_wready),
      .s_bresp(ext_bresp), .s_bvalid(ext_bvalid), .s_bready(ext_bready),
      .s_araddr(ext_araddr), .s_arvalid(ext_arvalid), .s_arready(ext_arready),
      .s_rdata(ext_rdata), .s_rresp(ext_rresp), .s_rvalid(ext_rvalid), .s_rready(ext_rready),
      .reg_req_o(x_req), .reg_we_o(x_we), .reg_addr_o(x_addr), .reg_wdata_o(x_wdata),
      .reg_wstrb_o(x_wstrb), .reg_ack_i(x_ack), .reg_rdata_i(x_rdata), .reg_err_i(!x_hit && !x_dev));
  assign x_hit   = x_addr[31:24] == 8'h85;
  assign x_dev   = x_addr[31:12] == 20'h20003;
  assign x_ack   = x_req && x_wait == 3'd0;
  assign x_rdata = x_dev ? xdev[x_addr[11:2]] : xram[x_addr[11:2]];
  always @(posedge clk) begin
    lfsr <= {lfsr[14:0], lfsr[15] ^ lfsr[13] ^ lfsr[12] ^ lfsr[10]};
    if (!x_req || x_ack) x_wait <= lfsr[2:0] & {3{lfsr[7]}};
    else                 x_wait <= x_wait - 3'd1;
    if (x_ack && x_we && x_hit)
      for (int i = 0; i < 4; i++)
        if (x_wstrb[i]) xram[x_addr[11:2]][8*i +: 8] <= x_wdata[8*i +: 8];
    if (x_ack && x_we && x_dev)
      for (int i = 0; i < 4; i++)
        if (x_wstrb[i]) xdev[x_addr[11:2]][8*i +: 8] <= x_wdata[8*i +: 8];
  end

  // the application core is never released before the lock, and nothing
  // outside the shared window goes out once the lock is set
  int unsigned n_ext_locked = 0;
  always @(posedge clk) if (rst_n) begin
    if (c2_release && !app_lock) begin $display("[TB] FAIL C2 released without the lock"); $finish; end
    if (app_lock && ((ext_awvalid && ext_awaddr[31:24] != 8'h85) ||
                     (ext_arvalid && ext_araddr[31:24] != 8'h85))) begin
      $display("[TB] FAIL access outside the shared window after the lock"); $finish;
    end
    if (app_lock && (ext_awvalid && ext_awready || ext_arvalid && ext_arready)) n_ext_locked++;
  end

  localparam int DTCM_WORDS = dut.DTCM_WORDS;
  localparam int RES_IDX    = DTCM_WORDS - 64;

  string fw;
  initial begin
    if (!$value$plusargs("FW=%s", fw)) $fatal(1, "+FW=<build dir> required");
    $readmemh({fw, "/c1_rom.hex"},  dut.u_rom.mem);
    $readmemh({fw, "/c1_imem.hex"}, dut.u_itcm.mem);
    $readmemh({fw, "/c1_dmem.hex"}, dut.u_dtcm.mem);
    for (int i = 0; i < 64; i++) dut.u_dtcm.mem[RES_IDX+i] = '0;
    for (int i = 0; i < 1024; i++) begin xram[i] = 32'hXXXX_XXXX; xdev[i] = 32'hXXXX_XXXX; end
    repeat (10) @(posedge clk);
    rst_n = 1'b1;
  end

  function automatic logic [31:0] res(int k);
    return dut.u_dtcm.mem[RES_IDX+k];
  endfunction

  // external-interrupt line on request of the firmware (tests/irq)
  always @(posedge clk) begin
    if (res(10) == 32'hE1E1_0001) mbx_irq <= 1'b1;
    if (res(10) == 32'hE1E1_0002) mbx_irq <= 1'b0;
  end

  // console UART monitor (+BAUD=<bps>; firmware divisor 1 -> clk/16)
  int unsigned baud = 6250000;
  int unsigned uart_prompts = 0;     // lines with "CXBU" seen on the console
  initial begin : uart_mon
    real bit_ns;
    byte c;
    string line = "";
    void'($value$plusargs("BAUD=%d", baud));
    bit_ns = 1.0e9 / baud;
    forever begin
      @(negedge uart_tx);
      #(bit_ns * 1.5);
      for (int b = 0; b < 8; b++) begin c[b] = uart_tx; #(bit_ns); end
      if (c == 8'h0a) begin
        $display("[UART] %s", line);
        for (int k = 0; k + 4 <= line.len(); k++) if (line.substr(k, k + 3) == "CXBU") begin uart_prompts++; break; end
        line = "";
      end
      else if (c != 8'h0d) line = {line, string'(c)};
    end
  end

  // console input: +UART_BIN=<file> is sent to the secure core's receiver, at the
  // same baud rate, each time the firmware prints a line with "CXBU" in it (the boot
  // ROM's prompt), as a host script would. +UART_FLIP=<n> inverts bit 0 of byte n of
  // the file in the first transfer only (for the boot ROM's refusal tests).
  initial begin : uart_drv
    string fn;
    int fd, c, flip = -1, n;
    real bit_ns;
    if ($value$plusargs("UART_BIN=%s", fn)) forever begin
      void'($value$plusargs("UART_FLIP=%d", flip));
      @(uart_prompts);
      if (uart_prompts > 1) flip = -1;
      fd = $fopen(fn, "rb");
      if (fd == 0) $fatal(1, "cannot open +UART_BIN=%s", fn);
      n = 0;
      repeat (4000) @(posedge clk);
      bit_ns = 1.0e9 / baud;
      c = $fgetc(fd);
      while (c >= 0) begin
        if (n == flip) c = c ^ 1;
        uart_rx = 1'b0; #(bit_ns);
        for (int b = 0; b < 8; b++) begin uart_rx = c[b]; #(bit_ns); end
        uart_rx = 1'b1; #(bit_ns);
        n++;
        c = $fgetc(fd);
      end
      $fclose(fd);
      $display("[TB] sent %0d bytes to the console input", n);
    end
  end

  // retire trace
  int tf = 0;
  string tfn;
  initial if ($value$plusargs("TRACE=%s", tfn)) tf = $fopen(tfn, "w");
  always @(posedge clk) if (tf != 0 && rst_n) begin
    if (dut.tr_trap)
      $fwrite(tf, "trap %0d 0x%08x\n", dut.tr_trap_cause[31], dut.tr_trap_cause[4:0]);
    if (dut.tr_valid) begin
      $fwrite(tf, "core   0: %0d 0x%08x (0x%08x)", dut.tr_priv, dut.tr_pc,
              dut.tr_compressed ? {16'h0, dut.tr_insn[15:0]} : dut.tr_insn);
      if (dut.tr_rd_we) $fwrite(tf, " x%-2d 0x%08x", dut.tr_rd, dut.tr_rd_wdata);
      if (dut.tr_mem_re) $fwrite(tf, " mem 0x%08x", dut.tr_mem_addr);
      if (dut.tr_mem_we) $fwrite(tf, " mem 0x%08x 0x%08x", dut.tr_mem_addr, dut.tr_mem_wdata);
      $fwrite(tf, "\n");
    end
  end

  int cyc;
  bit done;

  // +CPUCTRL=<hex>: force cpuctrl (and its shadow) for the whole run
  logic [31:0] cpuctrl_force;
  initial if ($value$plusargs("CPUCTRL=%h", cpuctrl_force)) begin
    force dut.u_core.u_csr.pr_q.cpuctrl = cpuctrl_force;
    force dut.u_core.u_csr.sh_q.cpuctrl = ~cpuctrl_force;
    $display("[TB] cpuctrl forced to %h", cpuctrl_force);
  end

  // ---- SCC fault injection: +INJ=shadow|rf|pc, applied 200 cycles after
  // the firmware writes READY into result slot 10; slot 11 gets the secstat
  // bit the firmware must see (8 shadow, 9 PC, 10 register file).
  string inj = "";
  logic  flip;
  initial begin : injector
    if ($value$plusargs("INJ=%s", inj)) begin
      wait (rst_n);
      while (res(10) != 32'hA1E7_0001) @(posedge clk);
      repeat (200) @(posedge clk);
      @(negedge clk);
      case (inj)
        "shadow": begin
          dut.u_dtcm.mem[RES_IDX+11] = 8;
          flip = ~dut.u_core.u_csr.pr_q.pmpaddr[15*32];
          force dut.u_core.u_csr.pr_q.pmpaddr[15*32] = flip;
          @(negedge clk); release dut.u_core.u_csr.pr_q.pmpaddr[15*32];
        end
        "rf": begin
          dut.u_dtcm.mem[RES_IDX+11] = 10;
          for (int r = 1; r < 32; r++) dut.u_core.rf_ecc[r][0] = ~dut.u_core.rf_ecc[r][0];
        end
        "pc": begin
          dut.u_dtcm.mem[RES_IDX+11] = 9;
          flip = ~dut.u_core.u_fetch.pc_q[2];
          force dut.u_core.u_fetch.pc_q[2] = flip;
          @(negedge clk); release dut.u_core.u_fetch.pc_q[2];
        end
        default: $fatal(1, "unknown +INJ=%s", inj);
      endcase
      $display("[TB] injected %s fault at cycle %0d", inj, cyc);
    end
  end

  int unsigned retired = 0;
  always @(posedge clk) if (dut.tr_valid) retired++;
  initial begin
    done = 0;
    wait (rst_n);
    for (cyc = 0; cyc < MAX_CYCLES && !done; cyc++) begin
      @(posedge clk);
      if (res(0) == PASS || res(0) == FAIL) begin
        done = 1;
        $display("[C1] %s  checks=%0d fails=%0d first_fail=%0d  (cycle %0d, retired %0d)",
                 res(0) == PASS ? "PASS" : "FAIL", res(1), res(2), res(3), cyc, retired);
      end
    end
    if (!done) $display("[C1] TIMEOUT status=%h checks=%0d pc=%h", res(0), res(1), dut.dbg_pc);
    $display("[C1] info: %h %h %h %h %h %h", res(4), res(5), res(6), res(7), res(8), res(9));
    $display("[C1] alerts fatal=%0b recov=%0b  c2_release=%0b app_lock=%0b c2_debug_en=%0b  accesses after lock=%0d",
             alert_fatal, alert_recov, c2_release, app_lock, c2_debug_en, n_ext_locked);
    if (alert_fatal && inj == "") begin
      $display("[C1] FAIL  unexpected fatal alert"); done = 0;
    end
    repeat (2000) @(posedge clk);
    if (tf != 0) $fclose(tf);
    $display("RESULT %s", (done && res(0) == PASS) ? "PASS" : "FAIL");
    $finish;
  end
endmodule
