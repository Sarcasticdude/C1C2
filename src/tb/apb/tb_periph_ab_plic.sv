// =============================================================================
// tb_periph_ab_plic.sv -- A/B equivalence bench for the PLIC front end
// (docs/apb4_native/APB4_NATIVE_PLAN.md N3, step I3).
//
// A = apb2wb_classic + plic_top (Wishbone debug path, CX_PLIC_BUS_WB)
// B = plic_apb (native APB4)
// Both run the same random transaction list (priority, pending, enable, threshold, claim,
// complete, plus a few undefined offsets) while the interrupt sources change. Compared per
// transaction: PRDATA (reads), PSLVERR, and irq_pending_vec sampled after the transfer.
// A claim read has a side effect, so a replayed or dropped claim shows up as a mismatch
// in later claim/pending reads and in the irq outputs.
// +define+AB_B_WB +define+AB_MUTANT: side B is the Wishbone path with FORCE_SEL = 1111 (byte
// writes become word writes); the bench must report a mismatch.
//   tests/unit/apb/run_ab.sh [seeds] [ntxn]
// =============================================================================
`timescale 1ns/1ps
module tb_periph_ab_plic;
    localparam int SETTLE = 4;
    localparam int NS = 7, NC = 2;
    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    int unsigned seed = 1, ntxn = 5000;
    typedef struct { bit wr; logic [23:0] off; logic [3:0] strb; logic [31:0] wdata; logic [NS-1:0] src; } txn_t;
    txn_t q[$];
    typedef struct { logic [31:0] rdata; logic err; logic [NC-1:0] irq; } res_t;
    res_t resA[$], resB[$];

    // ---------------- side A: Wishbone path ----------------
    logic a_psel, a_pen, a_pwr, a_rdy, a_err; logic [31:0] a_paddr, a_pwdata, a_prdata; logic [3:0] a_pstrb;
    logic [NS-1:0] a_src; logic [NC-1:0] a_irq;
    logic [23:0] a_wadr; logic [31:0] a_wdo, a_wdi; logic [3:0] a_wsel; logic a_wwe, a_wcyc, a_wstb, a_wack;
    apb2wb_classic #(.DW(32), .ADR_LO(0), .ADR_W(24)) a_ad (
        .psel(a_psel), .penable(a_pen), .pwrite(a_pwr), .paddr(a_paddr), .pwdata(a_pwdata), .pstrb(a_pstrb),
        .prdata(a_prdata), .pready(a_rdy), .pslverr(a_err),
        .wb_adr(a_wadr), .wb_dat_o(a_wdo), .wb_dat_i(a_wdi), .wb_sel(a_wsel), .wb_we(a_wwe),
        .wb_cyc(a_wcyc), .wb_stb(a_wstb), .wb_ack(a_wack), .wb_err(1'b0));
    plic_top #(.NUM_SOURCES_P(NS), .NUM_CONTEXTS_P(NC)) a_dut (
        .wb_clk_i(clk), .wb_rst_i(rst), .wb_cyc_i(a_wcyc), .wb_stb_i(a_wstb), .wb_we_i(a_wwe),
        .wb_adr_i(a_wadr), .wb_dat_i(a_wdo), .wb_sel_i(a_wsel), .wb_dat_o(a_wdi), .wb_ack_o(a_wack),
        .int_sources(a_src), .irq_pending_vec(a_irq));

    // ---------------- side B ----------------
    logic b_psel, b_pen, b_pwr, b_rdy, b_err; logic [31:0] b_paddr, b_pwdata, b_prdata; logic [3:0] b_pstrb;
    logic [NS-1:0] b_src; logic [NC-1:0] b_irq;
`ifndef AB_B_WB
    plic_apb #(.NUM_SOURCES_P(NS), .NUM_CONTEXTS_P(NC)) b_dut (
        .pclk(clk), .rst(rst), .psel(b_psel), .penable(b_pen), .pwrite(b_pwr), .paddr(b_paddr[23:0]),
        .pwdata(b_pwdata), .pstrb(b_pstrb), .prdata(b_prdata), .pready(b_rdy), .pslverr(b_err),
        .int_sources(b_src), .irq_pending_vec(b_irq));
`else
    logic [23:0] b_wadr; logic [31:0] b_wdo, b_wdi; logic [3:0] b_wsel; logic b_wwe, b_wcyc, b_wstb, b_wack;
  `ifdef AB_MUTANT
    apb2wb_classic #(.DW(32), .ADR_LO(0), .ADR_W(24), .FORCE_SEL(4'b1111)) b_ad (
  `else
    apb2wb_classic #(.DW(32), .ADR_LO(0), .ADR_W(24)) b_ad (
  `endif
        .psel(b_psel), .penable(b_pen), .pwrite(b_pwr), .paddr(b_paddr), .pwdata(b_pwdata), .pstrb(b_pstrb),
        .prdata(b_prdata), .pready(b_rdy), .pslverr(b_err),
        .wb_adr(b_wadr), .wb_dat_o(b_wdo), .wb_dat_i(b_wdi), .wb_sel(b_wsel), .wb_we(b_wwe),
        .wb_cyc(b_wcyc), .wb_stb(b_wstb), .wb_ack(b_wack), .wb_err(1'b0));
    plic_top #(.NUM_SOURCES_P(NS), .NUM_CONTEXTS_P(NC)) b_dut (
        .wb_clk_i(clk), .wb_rst_i(rst), .wb_cyc_i(b_wcyc), .wb_stb_i(b_wstb), .wb_we_i(b_wwe),
        .wb_adr_i(b_wadr), .wb_dat_i(b_wdo), .wb_sel_i(b_wsel), .wb_dat_o(b_wdi), .wb_ack_o(b_wack),
        .int_sources(b_src), .irq_pending_vec(b_irq));
`endif

`define APB_SIDE(P, RES) \
    task automatic run_``P(); \
        P``_psel = 0; P``_pen = 0; P``_pwr = 0; P``_paddr = 0; P``_pwdata = 0; P``_pstrb = 0; \
        wait (!rst); repeat (3) @(posedge clk); \
        foreach (q[i]) begin \
            res_t r; int to; \
            P``_src <= q[i].src; repeat (SETTLE) @(posedge clk); \
            @(posedge clk); #1; P``_psel <= 1; P``_pen <= 0; P``_pwr <= q[i].wr; P``_paddr <= {8'h0, q[i].off}; \
            P``_pwdata <= q[i].wdata; P``_pstrb <= q[i].wr ? q[i].strb : 4'h0; \
            @(posedge clk); #1; P``_pen <= 1; \
            to = 0; \
            /* sample PREADY/PRDATA mid-cycle: the transfer completes at the next edge */ \
            do begin @(negedge clk); to++; end while (!P``_rdy && to < 100); \
            if (to >= 100) $fatal(1, "side %s: no PREADY on txn %0d", `"P`", i); \
            r.rdata = P``_prdata; r.err = P``_err; \
            @(posedge clk); #1; P``_psel <= 0; P``_pen <= 0; \
            repeat (2) @(posedge clk); \
            r.irq = P``_irq; \
            RES.push_back(r); \
        end \
    endtask
    `APB_SIDE(a, resA)
    `APB_SIDE(b, resB)

    // legal word offsets (plic_core.sv / apb_err_pkg K_PLIC) plus two undefined ones
    function automatic logic [23:0] pick_off();
        int k = $urandom_range(0, 99);
        if (k < 20) return 24'(4 * $urandom_range(1, 7));                  // priority[1..7]
        if (k < 25) return 24'h001000;                                    // pending
        if (k < 32) return $urandom_range(0, 1) ? 24'h002000 : 24'h002080; // enable M/S
        if (k < 42) return $urandom_range(0, 1) ? 24'h200000 : 24'h201000; // threshold M/S
        if (k < 96) return $urandom_range(0, 1) ? 24'h200004 : 24'h201004; // claim/complete M/S
        return $urandom_range(0, 1) ? 24'h000000 : 24'h003000;            // undefined
    endfunction

    initial begin
        int nerr = 0;
        logic [NS-1:0] src = 0;
        void'($value$plusargs("seed=%d", seed));
        void'($value$plusargs("ntxn=%d", ntxn));
        void'($urandom(seed));
        for (int i = 0; i < ntxn; i++) begin
            txn_t t;
            t.off  = pick_off();
            t.wr   = (t.off[2] && t.off[21]) ? ($urandom_range(0, 1) == 0)   // claim read / complete write
                                             : $urandom_range(0, 1);
            t.strb = ($urandom_range(0, 3) == 0) ? 4'($urandom_range(1, 15)) : 4'hF;
            if (t.off[21] && t.off[2])      t.wdata = $urandom_range(0, NS);  // complete id
            else if (t.off[21])             t.wdata = ($urandom_range(0, 3) == 0) ? $urandom_range(0, 7) : 0; // threshold, mostly 0
            else if (t.off < 24'h1000)      t.wdata = $urandom_range(1, 7) | ($urandom & 32'hFFFF_FF00); // priority, rarely 0
            else if (t.off == 24'h002000 || t.off == 24'h002080) t.wdata = ($urandom_range(0, 3) == 0) ? $urandom : 32'hFFFF_FFFF;
            else                            t.wdata = $urandom;
            if (i % 5 == 0) src = NS'($urandom);
            t.src = src;
            q.push_back(t);
        end
        a_src = 0; b_src = 0;
        repeat (5) @(posedge clk); rst = 0;
        fork run_a(); run_b(); join
        foreach (resA[i]) begin
            bit rd = !q[i].wr;
            if ((rd && resA[i].rdata !== resB[i].rdata) || resA[i].err !== resB[i].err ||
                resA[i].irq !== resB[i].irq) begin
                if (nerr < 10)
                    $display("MISMATCH txn %0d %s off=%06h strb=%b wdata=%08h src=%b: A rd=%08h err=%0b irq=%b | B rd=%08h err=%0b irq=%b",
                             i, q[i].wr ? "W" : "R", q[i].off, q[i].strb, q[i].wdata, q[i].src,
                             resA[i].rdata, resA[i].err, resA[i].irq, resB[i].rdata, resB[i].err, resB[i].irq);
                nerr++;
            end
        end
        begin
            int nclaim = 0, nirq = 0;
            foreach (resA[i]) begin
                if (!q[i].wr && q[i].off[21] && q[i].off[2] && resA[i].rdata != 0) nclaim++;
                if (i > 0 && resA[i].irq != resA[i-1].irq) nirq++;
            end
            $display("coverage: non-zero claims=%0d irq changes=%0d", nclaim, nirq);
            if (nclaim < 50 || nirq < 50) begin $display("coverage too low"); nerr++; end
        end
        $display("TB_PERIPH_AB plic seed=%0d txn=%0d mismatches=%0d %s", seed, resA.size(), nerr,
                 (nerr == 0 && resA.size() == ntxn && resB.size() == ntxn) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
