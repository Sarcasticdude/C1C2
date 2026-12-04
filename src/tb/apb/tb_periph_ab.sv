// =============================================================================
// tb_periph_ab.sv -- A/B equivalence bench for peripheral front ends
// (docs/apb4_native/PHASE0_PREP_PLAN.md P0-10; APB4_NATIVE_PLAN.md N1-N5).
//
// Two copies of a peripheral, side A and side B, each behind its own APB master, run the SAME
// random transaction list. The comparison is per TRANSACTION, not per cycle, so the two sides
// may have different latencies (Wishbone path vs native APB4). For every transaction it
// compares PRDATA (reads), PSLVERR and the peripheral's outputs sampled after the transfer.
// Inputs are a function of the transaction index and settle for SETTLE cycles before each
// transfer, so edge-detecting logic sees the same history on both sides.
//
// GPIO: A = apb2wb_classic + gpio_top (Wishbone debug path), B = gpio_apb (native, N1).
// +define+AB_B_WB puts the Wishbone path on side B too; with +define+AB_MUTANT that side writes
// with FORCE_SEL = 1111 (a lane bug) to prove the bench detects a difference.
//   tests/unit/apb/run_ab.sh [seeds] [ntxn]
// =============================================================================
`timescale 1ns/1ps
module tb_periph_ab;
    localparam int SETTLE = 4;
    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    int unsigned seed = 1, ntxn = 5000;
    typedef struct { bit wr; logic [4:0] off; logic [3:0] strb; logic [31:0] wdata; logic [31:0] gin; } txn_t;
    txn_t q[$];

    // ---------------- one side = APB master + DUT ----------------
    typedef struct { logic [31:0] rdata; logic err; logic [31:0] o, en; logic [14:0] iosel; logic irq; } res_t;
    res_t resA[$], resB[$];

    // side A
    logic        a_psel, a_pen, a_pwr, a_rdy, a_err; logic [31:0] a_paddr, a_pwdata, a_prdata; logic [3:0] a_pstrb;
    logic [31:0] a_gin, a_o, a_en; logic [14:0] a_iosel; logic a_irq;
    logic [2:0]  a_wadr; logic [31:0] a_wdo, a_wdi; logic [3:0] a_wsel; logic a_wwe, a_wcyc, a_wstb, a_wack, a_werr;
    apb2wb_classic #(.DW(32), .ADR_LO(2), .ADR_W(3)) a_ad (
        .psel(a_psel), .penable(a_pen), .pwrite(a_pwr), .paddr(a_paddr), .pwdata(a_pwdata), .pstrb(a_pstrb),
        .prdata(a_prdata), .pready(a_rdy), .pslverr(a_err),
        .wb_adr(a_wadr), .wb_dat_o(a_wdo), .wb_dat_i(a_wdi), .wb_sel(a_wsel), .wb_we(a_wwe),
        .wb_cyc(a_wcyc), .wb_stb(a_wstb), .wb_ack(a_wack), .wb_err(a_werr));
    gpio_top a_dut (.wb_clk_i(clk), .wb_rst_i(rst), .wb_cyc_i(a_wcyc), .wb_adr_i({a_wadr, 2'b0}),
        .wb_dat_i(a_wdo), .wb_sel_i(a_wsel), .wb_we_i(a_wwe), .wb_stb_i(a_wstb), .wb_dat_o(a_wdi),
        .wb_ack_o(a_wack), .wb_err_o(a_werr), .i_gpio(a_gin), .o_gpio(a_o), .en_gpio(a_en),
        .io_sel(a_iosel), .wb_inta_o(a_irq));

    // side B
    logic        b_psel, b_pen, b_pwr, b_rdy, b_err; logic [31:0] b_paddr, b_pwdata, b_prdata; logic [3:0] b_pstrb;
    logic [31:0] b_gin, b_o, b_en; logic [14:0] b_iosel; logic b_irq;
`ifndef AB_B_WB
    // side B = native APB4 front end (gpio_apb, APB4_NATIVE_PLAN.md N1)
    gpio_apb b_dut (.pclk(clk), .rst(rst), .psel(b_psel), .penable(b_pen), .pwrite(b_pwr),
        .paddr(b_paddr[4:2]), .pwdata(b_pwdata), .pstrb(b_pstrb), .prdata(b_prdata),
        .pready(b_rdy), .pslverr(b_err), .i_gpio(b_gin), .o_gpio(b_o), .en_gpio(b_en),
        .io_sel(b_iosel), .irq(b_irq));
`else
    // side B = the Wishbone path again (with AB_MUTANT: a lane bug the bench must catch)
    logic [2:0]  b_wadr; logic [31:0] b_wdo, b_wdi; logic [3:0] b_wsel; logic b_wwe, b_wcyc, b_wstb, b_wack, b_werr;
  `ifdef AB_MUTANT
    apb2wb_classic #(.DW(32), .ADR_LO(2), .ADR_W(3), .FORCE_SEL(4'b1111)) b_ad (
  `else
    apb2wb_classic #(.DW(32), .ADR_LO(2), .ADR_W(3)) b_ad (
  `endif
        .psel(b_psel), .penable(b_pen), .pwrite(b_pwr), .paddr(b_paddr), .pwdata(b_pwdata), .pstrb(b_pstrb),
        .prdata(b_prdata), .pready(b_rdy), .pslverr(b_err),
        .wb_adr(b_wadr), .wb_dat_o(b_wdo), .wb_dat_i(b_wdi), .wb_sel(b_wsel), .wb_we(b_wwe),
        .wb_cyc(b_wcyc), .wb_stb(b_wstb), .wb_ack(b_wack), .wb_err(b_werr));
    gpio_top b_dut (.wb_clk_i(clk), .wb_rst_i(rst), .wb_cyc_i(b_wcyc), .wb_adr_i({b_wadr, 2'b0}),
        .wb_dat_i(b_wdo), .wb_sel_i(b_wsel), .wb_we_i(b_wwe), .wb_stb_i(b_wstb), .wb_dat_o(b_wdi),
        .wb_ack_o(b_wack), .wb_err_o(b_werr), .i_gpio(b_gin), .o_gpio(b_o), .en_gpio(b_en),
        .io_sel(b_iosel), .wb_inta_o(b_irq));
`endif

    // APB master task, one per side (the macro avoids passing signals by reference)
`define APB_SIDE(P, RES) \
    task automatic run_``P(); \
        P``_psel = 0; P``_pen = 0; P``_pwr = 0; P``_paddr = 0; P``_pwdata = 0; P``_pstrb = 0; \
        wait (!rst); repeat (3) @(posedge clk); \
        foreach (q[i]) begin \
            res_t r; int to; \
            P``_gin <= q[i].gin; repeat (SETTLE) @(posedge clk); \
            @(posedge clk); #1; P``_psel <= 1; P``_pen <= 0; P``_pwr <= q[i].wr; P``_paddr <= {27'h0, q[i].off}; \
            P``_pwdata <= q[i].wdata; P``_pstrb <= q[i].wr ? q[i].strb : 4'h0; \
            @(posedge clk); #1; P``_pen <= 1; \
            to = 0; \
            /* sample PREADY/PRDATA mid-cycle: the transfer completes at the next edge */ \
            do begin @(negedge clk); to++; end while (!P``_rdy && to < 100); \
            if (to >= 100) $fatal(1, "side %s: no PREADY on txn %0d", `"P`", i); \
            r.rdata = P``_prdata; r.err = P``_err; \
            @(posedge clk); #1; P``_psel <= 0; P``_pen <= 0; \
            repeat (2) @(posedge clk); \
            r.o = P``_o; r.en = P``_en; r.iosel = P``_iosel; r.irq = P``_irq; \
            RES.push_back(r); \
        end \
    endtask
    `APB_SIDE(a, resA)
    `APB_SIDE(b, resB)

    initial begin
        int nerr = 0;
        void'($value$plusargs("seed=%d", seed));
        void'($value$plusargs("ntxn=%d", ntxn));
        void'($urandom(seed));
        for (int i = 0; i < ntxn; i++) begin
            txn_t t;
            t.wr    = $urandom_range(0, 1);
            t.off   = 5'($urandom_range(0, 7) << 2);
            t.strb  = 4'($urandom_range(1, 15));
            t.wdata = $urandom;
            t.gin   = (i % 3 == 0) ? $urandom : q.size() ? q[$].gin : 0;
            q.push_back(t);
        end
        a_gin = 0; b_gin = 0;
        repeat (5) @(posedge clk); rst = 0;
        fork run_a(); run_b(); join
        foreach (resA[i]) begin
            bit rd = !q[i].wr;
            if ((rd && resA[i].rdata !== resB[i].rdata) || resA[i].err !== resB[i].err ||
                resA[i].o !== resB[i].o || resA[i].en !== resB[i].en ||
                resA[i].iosel !== resB[i].iosel || resA[i].irq !== resB[i].irq) begin
                if (nerr < 10)
                    $display("MISMATCH txn %0d %s off=%02h strb=%b wdata=%08h: A rd=%08h err=%0b o=%08h en=%08h irq=%0b | B rd=%08h err=%0b o=%08h en=%08h irq=%0b",
                             i, q[i].wr ? "W" : "R", q[i].off, q[i].strb, q[i].wdata,
                             resA[i].rdata, resA[i].err, resA[i].o, resA[i].en, resA[i].irq,
                             resB[i].rdata, resB[i].err, resB[i].o, resB[i].en, resB[i].irq);
                nerr++;
            end
        end
        $display("TB_PERIPH_AB gpio seed=%0d txn=%0d mismatches=%0d %s", seed, resA.size(), nerr,
                 (nerr == 0 && resA.size() == ntxn && resB.size() == ntxn) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
