// tb_mailbox_axil: directed testbench of the two-port mailbox, with the C1C2
// memory map (shared window 0x8500_0000..0x85FF_FFFF; everything below
// 0x8000_0000 is the secure zone's own).
//
//  A. the scenarios of the Wishbone mailbox testbenches (Concordia_1
//     src/mailbox/tb), through the two ports: reset, a request end to end,
//     abort (idle / pending / from the secure side / same cycle as DONE),
//     pointer check against a 64-bit model and end to end, ownership and
//     VIOL_CNT, attacks while a request is pending, flush, reset mid-request
//  B. what the two ports add: bad strobes and unaligned addresses (SLVERR,
//     no effect), both ports busy at once, a port that is slow to take its
//     response, DONE and ABORT arriving together on the two ports
// mailbox_sva is bound into mailbox_core and checked throughout.
`timescale 1ns / 1ps
module tb_mailbox_axil;
  import mailbox_pkg::*;

  localparam logic [31:0] NS_BASE  = 32'h8500_0000;
  localparam logic [31:0] NS_LIMIT = 32'h85FF_FFFF;
  localparam logic [31:0] S_BASE   = 32'h0000_0000;
  localparam logic [31:0] S_LIMIT  = 32'h7FFF_FFFF;
  localparam bit S = 0, NS = 1;
  localparam logic [1:0] OKAY = 2'b00, SLVERR = 2'b10;

  int unsigned errors = 0, checks = 0;
  task automatic check(input bit cond, input string msg);
    checks++;
    if (!cond) begin errors++; $display("[FAIL] %s", msg); end
    else if ($test$plusargs("VERBOSE")) $display("[PASS] %s", msg);
  endtask

  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;

  logic [31:0] s_awaddr, s_wdata, s_araddr, s_rdata, ns_awaddr, ns_wdata, ns_araddr, ns_rdata;
  logic [3:0]  s_wstrb, ns_wstrb;
  logic [1:0]  s_bresp, s_rresp, ns_bresp, ns_rresp;
  logic        s_awvalid, s_awready, s_wvalid, s_wready, s_bvalid, s_bready;
  logic        s_arvalid, s_arready, s_rvalid, s_rready;
  logic        ns_awvalid, ns_awready, ns_wvalid, ns_wready, ns_bvalid, ns_bready;
  logic        ns_arvalid, ns_arready, ns_rvalid, ns_rready;
  logic        ns2s_irq, s2ns_irq, ns2s_abort_irq, resp_read_done;

  mailbox_axil #(
      .NS_MEM_BASE(NS_BASE), .NS_MEM_LIMIT(NS_LIMIT), .S_MEM_BASE(S_BASE), .S_MEM_LIMIT(S_LIMIT)
  ) dut (
      .clk, .rst_n, .*,
      .ns2s_irq_o(ns2s_irq), .s2ns_irq_o(s2ns_irq), .ns2s_abort_irq_o(ns2s_abort_irq),
      .resp_read_done_o(resp_read_done));

  axil_bfm m_s (
      .clk, .awaddr(s_awaddr), .awvalid(s_awvalid), .awready(s_awready), .wdata(s_wdata),
      .wstrb(s_wstrb), .wvalid(s_wvalid), .wready(s_wready), .bresp(s_bresp), .bvalid(s_bvalid),
      .bready(s_bready), .araddr(s_araddr), .arvalid(s_arvalid), .arready(s_arready),
      .rdata(s_rdata), .rresp(s_rresp), .rvalid(s_rvalid), .rready(s_rready));
  axil_bfm m_ns (
      .clk, .awaddr(ns_awaddr), .awvalid(ns_awvalid), .awready(ns_awready), .wdata(ns_wdata),
      .wstrb(ns_wstrb), .wvalid(ns_wvalid), .wready(ns_wready), .bresp(ns_bresp),
      .bvalid(ns_bvalid), .bready(ns_bready), .araddr(ns_araddr), .arvalid(ns_arvalid),
      .arready(ns_arready), .rdata(ns_rdata), .rresp(ns_rresp), .rvalid(ns_rvalid),
      .rready(ns_rready));

  // ---- access helpers: the last argument is the port (S or NS)
  logic [1:0] last_resp;
  task automatic wrs(input logic [7:0] a, input logic [31:0] d, input logic [3:0] s, input bit ns);
    if (ns) m_ns.wr({24'hABCD_00, a}, d, s, last_resp);
    else    m_s.wr ({24'h2000_05, a}, d, s, last_resp);
  endtask
  task automatic wr(input logic [7:0] a, input logic [31:0] d, input bit ns);
    wrs(a, d, 4'hF, ns);
    if (last_resp != OKAY) check(0, $sformatf("write +%02h: response %b", a, last_resp));
  endtask
  task automatic rd(input logic [7:0] a, output logic [31:0] q, input bit ns = NS);
    if (ns) m_ns.rd({24'hABCD_00, a}, q, last_resp);
    else    m_s.rd ({24'h2000_05, a}, q, last_resp);
  endtask
  task automatic submit(input logic [31:0] pa, pl, ta, tl, ra, rl);
    wr(REG_CMD, 32'h1002, NS); wr(REG_PARAM_ADDR, pa, NS); wr(REG_PARAM_LEN, pl, NS);
    wr(REG_TX_ADDR, ta, NS); wr(REG_TX_LEN, tl, NS); wr(REG_RX_ADDR, ra, NS); wr(REG_RX_LEN, rl, NS);
    wr(REG_CSR_NS, 1 << CSR_NS_VALID, NS);
    repeat (3) @(posedge clk);
  endtask
  task automatic submit_good();
    submit(NS_BASE, 32'h10, NS_BASE + 32'h1000, 32'h100, NS_BASE + 32'h2000, 32'h100);
  endtask
  task automatic complete();   // secure side posts DONE, application side acks
    wr(REG_OUTPUT_LEN, 32'h100, S); wr(REG_RV, RV_OK, S); wr(REG_CSR_S, 1 << CSR_S_DONE, S);
    wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
    @(posedge clk);
  endtask

  // ---- monitors
  int unsigned ns2s_rises = 0, done_pulses = 0;
  logic ns2s_q = 0;
  always @(posedge clk) begin
    ns2s_q <= ns2s_irq;
    if (ns2s_irq && !ns2s_q) ns2s_rises++;
    if (rst_n && resp_read_done) done_pulses++;
  end
  // a write reaches the core as secure only from the secure port
  always @(posedge clk) if (rst_n && dut.u_core.reg_we_i) begin
    if (dut.u_core.reg_nonsecure_i ? !dut.req[1] || dut.req[0] : !dut.req[0])
      begin errors++; $display("[FAIL] core write does not match the granted port"); end
  end
  initial begin
    #200ms;
    $display("[FAIL] timeout"); $display("1 TEST(S) FAILED"); $finish;
  end

  // ---- pointer check against a 64-bit model
  logic [31:0] c_addr, c_len;
  logic        c_ok;
  mailbox_addr_check #(
      .NS_MEM_BASE(NS_BASE), .NS_MEM_LIMIT(NS_LIMIT), .S_MEM_BASE(S_BASE), .S_MEM_LIMIT(S_LIMIT)
  ) u_chk (.addr(c_addr), .len(c_len), .ok(c_ok));
  function automatic bit ref_ok(logic [31:0] a, logic [31:0] l);
    longint unsigned lo = a, hi = longint'(a) + longint'(l);   // exclusive end
    if (l == 0) return 1;
    if (hi > 64'h1_0000_0000) return 0;                        // wraps
    if (lo < NS_BASE || hi - 1 > NS_LIMIT) return 0;           // outside the shared window
    if (!(hi - 1 < S_BASE || lo > S_LIMIT)) return 0;          // touches secure memory
    return 1;
  endfunction

  logic [31:0] q, v0;
  logic [31:0] bnd_a[$], bnd_l[$];
  int unsigned n_model = 0, d0;   // (block-level initialisers run once, at time 0: assign instead)

  initial begin
    // ---------------------------------------------------------------- A1
    bnd_a = '{32'h0, 32'h1, 32'h1000_0000, 32'h2000_0500, 32'h7FFF_FFF0, 32'h7FFF_FFFF,
              32'h8000_0000, 32'h8400_0000, NS_BASE - 16, NS_BASE - 1, NS_BASE, NS_BASE + 1,
              NS_LIMIT - 15, NS_LIMIT - 1, NS_LIMIT, NS_LIMIT + 1, 32'h8600_0010,
              32'h9FFF_FFF0, 32'hFFFF_FFF0, 32'hFFFF_FFFF};
    bnd_l = '{32'h0, 32'h1, 32'h2, 32'h10, 32'h11, 32'h100, 32'hFF_FFFF, 32'h100_0000,
              32'h100_0001, 32'h1000_0000, 32'h7B00_0000, 32'h7FFF_FFFF, 32'h8000_0000,
              32'hFFFF_FFF0, 32'hFFFF_FFFF};
    foreach (bnd_a[i]) foreach (bnd_l[j]) begin
      c_addr = bnd_a[i]; c_len = bnd_l[j]; #1;
      n_model++;
      check(c_ok == ref_ok(c_addr, c_len),
            $sformatf("pointer check addr=%h len=%h dut=%b", c_addr, c_len, c_ok));
    end
    for (int k = 0; k < 200000; k++) begin
      case ($urandom_range(3))
        0: c_addr = NS_BASE + $urandom_range(32'h100_0040) - 32;
        1: c_addr = 32'h7FFF_FF00 + $urandom_range(512);
        2: c_addr = 32'hFFFF_FFFF - $urandom_range(4096);
        default: c_addr = $urandom;
      endcase
      c_len = ($urandom_range(3) == 0) ? $urandom : $urandom_range(32'h101_0000);
      #1;
      n_model++;
      if (c_ok !== ref_ok(c_addr, c_len))
        check(0, $sformatf("pointer check (random) addr=%h len=%h dut=%b", c_addr, c_len, c_ok));
    end

    repeat (3) @(posedge clk);
    rst_n = 1;
    repeat (2) @(posedge clk);

    // ---------------------------------------------------------------- A2 reset state
    rd(REG_CSR_NS, q, NS);
    check(q == (1 << CSR_NS_READY), "READY=1 after reset");
    check(!ns2s_irq && !s2ns_irq && !ns2s_abort_irq, "no interrupt after reset");

    // ---------------------------------------------------------------- A3 a request end to end
    submit_good();
    check(ns2s_irq && !ns2s_abort_irq && !s2ns_irq, "request forwarded to the secure side");
    rd(REG_CMD, q, S);      check(q == 32'h1002, "secure side reads CMD");
    rd(REG_TX_ADDR, q, S);  check(q == NS_BASE + 32'h1000, "secure side reads TX_ADDR");
    wr(REG_CSR_NS, 1 << CSR_NS_READY, NS);
    rd(REG_CSR_NS, q, NS);  check(q[CSR_NS_READY] == 0 && ns2s_irq, "READY is not software-settable");
    wr(REG_OUTPUT_LEN, 32'h100, S); wr(REG_RV, RV_OK, S); wr(REG_ARG0, 32'hA0, S);
    wr(REG_CSR_S, 1 << CSR_S_DONE, S);
    @(posedge clk);
    check(!ns2s_irq && s2ns_irq, "DONE: NS2S drops, S2NS rises");
    rd(REG_RV, q, NS);          check(q == RV_OK, "application side reads RV");
    rd(REG_OUTPUT_LEN, q, NS);  check(q == 32'h100, "application side reads OUTPUT_LEN");
    rd(REG_ARG0, q, NS);        check(q == 32'hA0, "application side reads ARG0");
    d0 = done_pulses;
    wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
    @(posedge clk);
    check(!s2ns_irq && done_pulses == d0 + 1, "RESP_ACK: S2NS drops, resp_read_done pulses once");
    rd(REG_CSR_NS, q, NS);      check(q == (1 << CSR_NS_READY), "READY again after RESP_ACK");

    // ---------------------------------------------------------------- A4 abort
    wr(REG_CSR_NS, 1 << CSR_NS_ABORT, NS);
    rd(REG_CSR_NS, q, NS);
    check(q[CSR_NS_ABORT] == 0 && !ns2s_abort_irq, "ABORT while idle does nothing");

    submit_good();
    wr(REG_CSR_NS, 1 << CSR_NS_ABORT, NS);
    @(posedge clk);
    rd(REG_CSR_NS, q, NS);
    check(q[CSR_NS_ABORT] && ns2s_abort_irq && ns2s_irq, "ABORT while pending: latched, both lines up");
    rd(REG_CSR_S, q, NS);   check(q == 0, "ABORT does not make up a response");
    rd(REG_VIOL_CNT, v0, NS);
    repeat (3) wr(REG_CSR_NS, 1 << CSR_NS_ABORT, NS);
    rd(REG_VIOL_CNT, q, NS);
    check(q == v0 && ns2s_abort_irq, "repeated ABORT: still up, not a violation");
    wr(REG_OUTPUT_LEN, 32'h100, S); wr(REG_RV, RV_ERR_ABORTED, S);
    wr(REG_CSR_S, 1 << CSR_S_ERROR, S);
    @(posedge clk);
    check(s2ns_irq && !ns2s_abort_irq, "secure side answers the aborted request; abort line drops");
    rd(REG_CSR_S, q, NS);   check(q == (1 << CSR_S_ERROR), "CSR_S = ERROR");
    wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
    rd(REG_CSR_NS, q, NS);  check(q == (1 << CSR_NS_READY), "abort latch cleared on return to idle");

    submit_good();
    rd(REG_VIOL_CNT, v0, NS);
    wr(REG_CSR_NS, 1 << CSR_NS_ABORT, S);
    rd(REG_CSR_NS, q, NS);
    check(q[CSR_NS_ABORT] == 0 && !ns2s_abort_irq, "the secure side cannot raise an abort");
    rd(REG_VIOL_CNT, q, NS); check(q == v0 + 1, "secure write to CSR_NS counted");
    complete();

    // DONE and ABORT in the same cycle inside the core (cannot happen through
    // the ports, which take one access per cycle): DONE wins
    submit_good();
    wr(REG_OUTPUT_LEN, 32'h100, S); wr(REG_RV, RV_OK, S);
    @(posedge clk);
    force dut.u_core.req_abort_set = 1'b1;
    force dut.u_core.s_done_set    = 1'b1;
    @(posedge clk);
    release dut.u_core.req_abort_set;
    release dut.u_core.s_done_set;
    @(posedge clk);
    check(s2ns_irq && !ns2s_abort_irq, "DONE and ABORT in one cycle: DONE wins, no abort interrupt");
    wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
    @(posedge clk);

    // ---------------------------------------------------------------- A5 pointer check end to end
    begin
      logic [31:0] cases[8][6] = '{
        '{32'h1001_0000, 44, NS_BASE, 16, NS_BASE + 'h100, 16},        // parameters in the secure DTCM
        '{NS_BASE, 44, 32'h1000_0000, 64, NS_BASE + 'h100, 64},        // TX = secure ITCM
        '{NS_BASE, 44, NS_BASE, 16, 32'h2000_0500, 16},                // RX = the mailbox itself
        '{NS_BASE, 44, NS_BASE, 16, 32'hFFFF_FFF0, 32'h20},            // wraps
        '{NS_BASE, 44, NS_LIMIT - 7, 16, NS_BASE, 16},                 // runs past the window
        '{NS_BASE, 44, NS_BASE - 8, 16, NS_BASE, 16},                  // starts below the window
        '{NS_BASE, 44, 32'h8020_0000, 4096, NS_BASE, 16},              // TX = the Linux kernel
        '{NS_BASE, 44, NS_BASE, 16, 32'h8000_0000, 4096}};             // RX = OpenSBI
      foreach (cases[i]) begin
        int unsigned r0;
        r0 = ns2s_rises;
        submit(cases[i][0], cases[i][1], cases[i][2], cases[i][3], cases[i][4], cases[i][5]);
        check(s2ns_irq && !ns2s_irq && ns2s_rises == r0,
              $sformatf("bad pointer %0d: answered by hardware, secure side not interrupted", i));
        rd(REG_RV, q, NS);    check(q == RV_ERR_BAD_ARGS, $sformatf("bad pointer %0d: RV", i));
        rd(REG_CSR_S, q, NS); check(q == (1 << CSR_S_ERROR), $sformatf("bad pointer %0d: CSR_S", i));
        d0 = done_pulses;
        wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
        @(posedge clk);
        check(done_pulses == d0 + 1, $sformatf("bad pointer %0d: resp_read_done", i));
      end
      begin
        int unsigned r0;
        r0 = ns2s_rises;
        submit(NS_LIMIT - 43, 44, NS_BASE, 32'h80_0000, NS_BASE + 32'h80_0000, 32'h80_0000);
        check(ns2s_irq && ns2s_rises == r0 + 1, "pointers at the window's edges are accepted");
        complete();
      end
    end

    // ---------------------------------------------------------------- A6 ownership, VIOL_CNT
    rd(REG_VIOL_CNT, v0, NS);
    wr(REG_RV, 32'h55, NS);
    rd(REG_VIOL_CNT, q, NS); check(q == v0 + 1, "VIOL_CNT +1: application write to RV");
    wr(REG_CMD, 32'h55, S);
    rd(REG_VIOL_CNT, q, S);  check(q == v0 + 2, "VIOL_CNT +1: secure write to CMD");
    wr(REG_CSR_S, 1, S);
    rd(REG_VIOL_CNT, q, NS); check(q == v0 + 3, "VIOL_CNT +1: secure response while idle");
    wr(REG_ARG0, 32'h1111_1111, NS);
    wr(REG_ARG1, 32'h2222_2222, S);
    rd(REG_VIOL_CNT, q, NS); check(q == v0 + 5, "VIOL_CNT +2: ARG0 from the application side, ARG1 while idle");
    rd(REG_RV, q, NS);   check(q == 0, "blocked write to RV had no effect");
    rd(REG_CMD, q, NS);  check(q == 0, "blocked write to CMD had no effect");
    rd(REG_ARG0, q, NS); check(q == 0, "blocked write to ARG0 had no effect");
    rd(REG_ARG1, q, NS); check(q == 0, "blocked write to ARG1 had no effect");
    wr(REG_VIOL_CNT, 0, NS); wr(REG_VIOL_CNT, 0, S);
    rd(REG_VIOL_CNT, q, NS); check(q == v0 + 5, "VIOL_CNT is read-only");

    // ---------------------------------------------------------------- B1 strobes, alignment
    wr(REG_CMD, 32'h0000_0077, NS);
    wrs(REG_CMD, 32'hFFFF_FFFF, 4'h1, NS);       check(last_resp == SLVERR, "byte write: SLVERR");
    wrs(REG_CMD, 32'hFFFF_FFFF, 4'h7, NS);       check(last_resp == SLVERR, "3-byte write: SLVERR");
    wrs(REG_CMD, 32'hFFFF_FFFF, 4'h0, NS);       check(last_resp == SLVERR, "write without strobes: SLVERR");
    wrs(REG_CMD | 8'h1, 32'hFFFF_FFFF, 4'hF, NS); check(last_resp == SLVERR, "unaligned write: SLVERR");
    wrs(REG_RV, 32'hFFFF_FFFF, 4'h3, NS);        check(last_resp == SLVERR, "half write to RV: SLVERR");
    wrs(REG_CSR_NS, 32'h1, 4'h1, NS);            check(last_resp == SLVERR, "byte write to CSR_NS: SLVERR");
    rd(REG_CMD | 8'h2, q, NS);                   check(last_resp == SLVERR, "unaligned read: SLVERR");
    rd(REG_CMD, q, NS);
    check(last_resp == OKAY && q == 32'h77, "writes answered with SLVERR had no effect");
    rd(REG_CSR_NS, q, NS);   check(q == (1 << CSR_NS_READY), "the byte write to CSR_NS did not submit");
    rd(REG_VIOL_CNT, q, NS); check(q == v0 + 5, "accesses answered with SLVERR are not counted");
    wrs(REG_CSR_S, 32'h1, 4'h1, S);              check(last_resp == SLVERR, "secure port: byte write SLVERR");
    rd(REG_RV | 8'h3, q, S);                     check(last_resp == SLVERR, "secure port: unaligned read SLVERR");
    rd(8'h2C, q, NS); check(last_resp == OKAY && q == 0, "offset 0x2C reads 0");
    rd(8'h40, q, S);  check(last_resp == OKAY && q == 0, "offset 0x40 reads 0");
    rd(8'hFC, q, NS); check(last_resp == OKAY && q == 0, "offset 0xFC reads 0");
    wr(REG_CMD, 0, NS);

    // ---------------------------------------------------------------- A7 attacks while pending
    submit(NS_BASE + 'h1_0000, 44, NS_BASE + 'h1_0100, 64, NS_BASE + 'h1_0200, 64);
    check(ns2s_irq, "pending: forwarded");
    wr(REG_RV, 32'hBAD, NS); wr(REG_OUTPUT_LEN, 32'h1000, NS); wr(REG_ARG0, 32'h1, NS);
    wr(REG_CSR_S, 1 << CSR_S_DONE, NS);
    rd(REG_RV, q, S);         check(q == 0, "pending: application side cannot write RV");
    rd(REG_OUTPUT_LEN, q, S); check(q == 0, "pending: application side cannot write OUTPUT_LEN");
    rd(REG_CSR_S, q, S);      check(q == 0, "pending: application side cannot post DONE");
    check(ns2s_irq && !s2ns_irq, "pending: still pending");
    wr(REG_TX_ADDR, 32'h1000_0000, NS); wr(REG_RX_LEN, 32'hFFFF, NS); wr(REG_CMD, 32'h1003, NS);
    rd(REG_TX_ADDR, q, S); check(q == NS_BASE + 'h1_0100, "pending: TX_ADDR locked");
    rd(REG_RX_LEN, q, S);  check(q == 64, "pending: RX_LEN locked");
    rd(REG_CMD, q, S);     check(q == 32'h1002, "pending: CMD locked");
    wr(REG_RX_ADDR, 32'h1001_0000, S);
    rd(REG_RX_ADDR, q, S); check(q == NS_BASE + 'h1_0200, "pending: secure side cannot rewrite RX_ADDR");
    wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
    rd(REG_CSR_NS, q, NS); check(q[CSR_NS_READY] == 0 && ns2s_irq, "pending: early RESP_ACK ignored");
    wr(REG_ARG0, 32'hAAAA_AAAA, S); wr(REG_ARG1, 32'hBBBB_BBBB, S); wr(REG_ARG2, 32'hCCCC_CCCC, S);
    wr(REG_OUTPUT_LEN, 64, S); wr(REG_RV, RV_OK, S); wr(REG_CSR_S, 1 << CSR_S_DONE, S);
    @(posedge clk);
    check(s2ns_irq, "pending: response delivered");
    rd(REG_ARG0, q, NS); check(q == 32'hAAAA_AAAA, "ARG0 delivered");
    rd(REG_ARG1, q, NS); check(q == 32'hBBBB_BBBB, "ARG1 delivered");
    rd(REG_ARG2, q, NS); check(q == 32'hCCCC_CCCC, "ARG2 delivered");
    wr(REG_RV, 32'h5, S);
    rd(REG_RV, q, NS);   check(q == RV_OK, "response cannot be changed after DONE");
    wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
    @(posedge clk);
    begin
      logic [7:0] regs[13] = '{REG_CMD, REG_PARAM_ADDR, REG_PARAM_LEN, REG_TX_ADDR, REG_TX_LEN,
                               REG_RX_ADDR, REG_RX_LEN, REG_ARG0, REG_ARG1, REG_ARG2, REG_CSR_S,
                               REG_OUTPUT_LEN, REG_RV};
      foreach (regs[i]) begin
        rd(regs[i], q, i[0]);
        check(q == 0, $sformatf("flush: +%02h reads 0 after RESP_ACK", regs[i]));
      end
    end
    rd(REG_CSR_NS, q, NS); check(q == (1 << CSR_NS_READY), "flush: CSR_NS = READY only");

    // ---------------------------------------------------------------- B2 both ports at once
    // The application side rewrites TX_ADDR with a rising count and reads it
    // back; the secure side reads it all the while (never ahead of, never
    // behind what was written) and tries blocked writes to it.
    begin
      int unsigned wr_cnt = 0, s_bad = 0, ns_bad = 0, s_n = 0;
      logic [31:0] s_last = 0;
      rd(REG_VIOL_CNT, v0, NS);
      fork
        for (int k = 1; k <= 300; k++) begin
          logic [31:0] x;
          wr(REG_TX_ADDR, k, NS); wr_cnt = k;
          rd(REG_TX_ADDR, x, NS);
          if (x != k || last_resp != OKAY) ns_bad++;
        end
        while (wr_cnt < 300) begin
          logic [31:0] x; logic [1:0] r; int unsigned lo;
          lo = wr_cnt;
          m_s.rd({24'h2000_05, REG_TX_ADDR}, x, r);
          if (r != OKAY || x < s_last || x < lo || x > wr_cnt + 1) s_bad++;
          s_last = x; s_n++;
          if (s_n % 7 == 0) m_s.wr({24'h2000_05, REG_TX_ADDR}, 32'hDEAD_0000, 4'hF, r);
        end
      join
      check(ns_bad == 0, "both ports: every application-side read-back is its own last write");
      check(s_bad == 0 && s_n > 100, $sformatf("both ports: secure reads consistent (%0d reads)", s_n));
      rd(REG_VIOL_CNT, q, NS);
      check(q == ((v0 + s_n / 7) > 255 ? 255 : v0 + s_n / 7), "both ports: each blocked secure write counted once");
      wr(REG_TX_ADDR, 0, NS);
    end

    // ---------------------------------------------------------------- B3 slow to take the response
    m_ns.hold = 1; m_s.hold = 1;
    begin
      int unsigned r0;
        r0 = ns2s_rises;
      d0 = done_pulses;
      repeat (4) begin
        submit_good();
        fork
          begin rd(REG_CMD, q, S); if (q != 32'h1002) check(0, "slow: CMD"); end
          begin rd(REG_CSR_NS, q, NS); if (q != (1 << CSR_NS_VALID)) check(0, "slow: CSR_NS"); end
        join
        complete();
      end
      check(ns2s_rises == r0 + 4 && done_pulses == d0 + 4, "slow responses: one request, one ack each");
    end
    m_ns.hold = 0; m_s.hold = 0;

    // ---------------------------------------------------------------- B4 DONE and ABORT on the two ports together
    repeat (20) begin
      submit_good();
      fork
        wr(REG_CSR_S, 1 << CSR_S_DONE, S);
        wr(REG_CSR_NS, 1 << CSR_NS_ABORT, NS);
      join
      @(posedge clk);
      if (!s2ns_irq || ns2s_abort_irq || ns2s_irq) check(0, "DONE with ABORT: request must be answered");
      rd(REG_CSR_S, q, NS);
      if (q != (1 << CSR_S_DONE)) check(0, "DONE with ABORT: CSR_S");
      wr(REG_CSR_NS, 1 << CSR_NS_RESP_ACK, NS);
      rd(REG_CSR_NS, q, NS);
      if (q != (1 << CSR_NS_READY)) check(0, "DONE with ABORT: back to idle, abort latch clear");
    end
    check(1, "DONE with ABORT on the two ports");

    // ---------------------------------------------------------------- A8 VIOL_CNT saturates
    for (int k = 0; k < 300; k++) wr(REG_ARG1, k, NS);
    rd(REG_VIOL_CNT, q, S); check(q == 8'hFF, "VIOL_CNT saturates at 255");

    // ---------------------------------------------------------------- A9 reset mid-request
    submit_good();
    wr(REG_CSR_NS, 1 << CSR_NS_ABORT, NS);
    @(posedge clk);
    check(ns2s_abort_irq, "abort latched before reset");
    rst_n = 0;
    repeat (3) @(posedge clk);
    rst_n = 1;
    repeat (2) @(posedge clk);
    rd(REG_CSR_NS, q, NS);
    check(q == (1 << CSR_NS_READY) && !ns2s_irq && !s2ns_irq && !ns2s_abort_irq, "idle after reset");
    rd(REG_VIOL_CNT, q, NS); check(q == 0, "VIOL_CNT cleared by reset");
    rd(REG_TX_ADDR, q, S);   check(q == 0, "request registers cleared by reset");

    $display("checks=%0d model_points=%0d accesses=%0d errors=%0d", checks, n_model,
             m_s.n_wr + m_s.n_rd + m_ns.n_wr + m_ns.n_rd, errors);
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("%0d TEST(S) FAILED", errors);
    $finish;
  end
endmodule
