// =============================================================================
// tb_periph_ab_spi.sv -- A/B equivalence bench for the SPI front ends
// (docs/apb4_native/APB4_NATIVE_PLAN.md N2, step I4).
//
// +define+AB_BURST (SPI2):  A = apb_spi_burst  + simple_spi  B = simple_spi_apb #(BURST_EN=1)
// default     (SPI-flash):  A = apb2wb_classic + simple_spi  B = simple_spi_apb #(BURST_EN=0)
// +define+AB_MUTANT: side B gets the other BURST_EN (window reads/writes behave differently);
// the bench must report a mismatch.
//
// Both sides run the same random transaction list: SPCR/SPSR/SPDR/SPER/SS, the unused
// offsets 0x14-0x1C, and the 0x20-0x7F window (burst reads as 0x20 + 0x24 pairs, like the
// bridge's split 64-bit load). MISO on each side is an LFSR stepped by that side's own SCK
// edges, so it is the same bit stream whenever the SCK sequences are equal.
// Compared: per transaction PRDATA (reads), PSLVERR, IRQ and SS after the transfer; at the
// end the whole sequence of (SCK, MOSI, SS) changes on each side.
// Before a transaction both sides wait until their shift FSM is idle and the TX FIFO empty,
// except inside short "no-settle" chains of SPDR writes / SPSR reads at slow SCK (FIFO full,
// WCOL), where neither side can finish a byte inside the chain.
//   tests/unit/apb/run_ab.sh [seeds] [ntxn]
// =============================================================================
`timescale 1ns/1ps
module tb_periph_ab_spi;
`ifdef AB_BURST
    localparam bit BURST = 1'b1;
`else
    localparam bit BURST = 1'b0;
`endif
`ifdef AB_MUTANT
    localparam bit B_BURST = !BURST;
`else
    localparam bit B_BURST = BURST;
`endif
    localparam int SETTLE = 4;
    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    int unsigned seed = 1, ntxn = 2000;
    typedef struct { bit wr; logic [6:0] off; logic [3:0] strb; logic [31:0] wdata; bit nosettle; } txn_t;
    txn_t q[$];
    typedef struct { logic [31:0] rdata; logic err; logic irq; logic [1:0] ss; } res_t;
    res_t resA[$], resB[$];
    logic [3:0] trA[$], trB[$];                       // {sck, mosi, ss[1:0]} on every change

    // ---------------- side A: Wishbone path ----------------
    logic a_psel, a_pen, a_pwr, a_rdy, a_err; logic [31:0] a_paddr, a_pwdata, a_prdata; logic [3:0] a_pstrb;
    logic a_irq, a_sck, a_mosi, a_miso; logic [1:0] a_ss;
    logic [2:0] a_wadr; logic [7:0] a_wdo, a_wdi; logic a_wwe, a_wcyc, a_wstb, a_wack;
`ifdef AB_BURST
    apb_spi_burst a_ad (
        .clk(clk), .rst(rst), .psel(a_psel), .penable(a_pen), .pwrite(a_pwr), .paddr(a_paddr),
        .pwdata(a_pwdata), .pstrb(a_pstrb), .prdata(a_prdata), .pready(a_rdy), .pslverr(a_err),
        .wb_adr(a_wadr), .wb_dat_o(a_wdo), .wb_dat_i(a_wdi), .wb_we(a_wwe), .wb_cyc(a_wcyc),
        .wb_stb(a_wstb), .wb_ack(a_wack));
`else
    apb2wb_classic #(.DW(8), .ADR_LO(2), .ADR_W(3)) a_ad (
        .psel(a_psel), .penable(a_pen), .pwrite(a_pwr), .paddr(a_paddr), .pwdata(a_pwdata), .pstrb(a_pstrb),
        .prdata(a_prdata), .pready(a_rdy), .pslverr(a_err),
        .wb_adr(a_wadr), .wb_dat_o(a_wdo), .wb_dat_i(a_wdi), .wb_sel(), .wb_we(a_wwe),
        .wb_cyc(a_wcyc), .wb_stb(a_wstb), .wb_ack(a_wack), .wb_err(1'b0));
`endif
    simple_spi a_spi (.clk_i(clk), .rst_i(rst), .cyc_i(a_wcyc), .stb_i(a_wstb), .adr_i(a_wadr),
        .we_i(a_wwe), .dat_i(a_wdo), .dat_o(a_wdi), .ack_o(a_wack), .inta_o(a_irq),
        .sck_o(a_sck), .ss_o(a_ss), .mosi_o(a_mosi), .miso_i(a_miso));

    // ---------------- side B: native ----------------
    logic b_psel, b_pen, b_pwr, b_rdy, b_err; logic [31:0] b_paddr, b_pwdata, b_prdata; logic [3:0] b_pstrb;
    logic b_irq, b_sck, b_mosi, b_miso; logic [1:0] b_ss;
    simple_spi_apb #(.BURST_EN(B_BURST)) b_spi (
        .pclk(clk), .rst(rst), .psel(b_psel), .penable(b_pen), .pwrite(b_pwr), .paddr(b_paddr[6:2]),
        .pwdata(b_pwdata), .pstrb(b_pstrb), .prdata(b_prdata), .pready(b_rdy), .pslverr(b_err),
        .inta_o(b_irq), .sck_o(b_sck), .ss_o(b_ss), .mosi_o(b_mosi), .miso_i(b_miso));

    // MISO: an LFSR per side, stepped by that side's SCK edges
    logic [15:0] lfA = 16'hACE1, lfB = 16'hACE1;
    always @(a_sck) lfA <= {lfA[14:0], lfA[15] ^ lfA[13] ^ lfA[12] ^ lfA[10]};
    always @(b_sck) lfB <= {lfB[14:0], lfB[15] ^ lfB[13] ^ lfB[12] ^ lfB[10]};
    assign a_miso = lfA[0];
    assign b_miso = lfB[0];
    always @(a_sck, a_mosi, a_ss) if (!rst) trA.push_back({a_sck, a_mosi, a_ss});
    always @(b_sck, b_mosi, b_ss) if (!rst) trB.push_back({b_sck, b_mosi, b_ss});

`ifdef AB_DBG
    always @(posedge clk) begin
        if (a_spi.core.rfwe) $display("%t A rfwe treg=%02h", $time, a_spi.core.treg);
        if (b_spi.core.rfwe) $display("%t B rfwe treg=%02h", $time, b_spi.core.treg);
        if (a_spi.core.wfwe) $display("%t A wfwe din=%02h", $time, a_spi.core.wdat);
        if (b_spi.core.wfwe) $display("%t B wfwe din=%02h", $time, b_spi.core.wdat);
    end
`endif

`define APB_SIDE(P, RES, CORE) \
    task automatic run_``P(); \
        P``_psel = 0; P``_pen = 0; P``_pwr = 0; P``_paddr = 0; P``_pwdata = 0; P``_pstrb = 0; \
        wait (!rst); repeat (3) @(posedge clk); \
        foreach (q[i]) begin \
            res_t r; int to; \
            if (!(i > 0 && q[i-1].nosettle)) begin \
                to = 0; \
                while (!(CORE.state == 2'b00 && CORE.wfempty) && to < 400000) begin @(posedge clk); to++; end \
                if (to >= 400000) $fatal(1, "side %s: SPI never idle before txn %0d", `"P`", i); \
                repeat (SETTLE) @(posedge clk); \
            end \
            @(posedge clk); #1; P``_psel <= 1; P``_pen <= 0; P``_pwr <= q[i].wr; P``_paddr <= {25'h0, q[i].off}; \
            P``_pwdata <= q[i].wdata; P``_pstrb <= q[i].wr ? q[i].strb : 4'h0; \
            @(posedge clk); #1; P``_pen <= 1; \
            to = 0; \
            /* sample PREADY/PRDATA mid-cycle: the transfer completes at the next edge */ \
            do begin @(negedge clk); to++; end while (!P``_rdy && to < 200000); \
            if (to >= 200000) $fatal(1, "side %s: no PREADY on txn %0d", `"P`", i); \
            r.rdata = P``_prdata; r.err = P``_err; \
            @(posedge clk); #1; P``_psel <= 0; P``_pen <= 0; \
            /* 4 clocks: past the 1-clock inta_o pulse an SPCR write can cause (old SPIF & new \
               SPIE while SPE drops), which both paths produce, but at different offsets */ \
            repeat (4) @(posedge clk); \
            r.irq = P``_irq; r.ss = P``_ss; \
            RES.push_back(r); \
        end \
    endtask
    `APB_SIDE(a, resA, a_spi.core)
    `APB_SIDE(b, resB, b_spi.core)

    // stimulus with a small model of SPE / clock rate, to keep runs short and to place the
    // no-settle chains only where no byte can complete inside them
    initial begin
        int nerr = 0, ntr_err = 0, chain = 0, nburst = 0, nchain = 0;
        bit spe = 0; logic [1:0] spr = 0, spre = 0;
        void'($value$plusargs("seed=%d", seed));
        void'($value$plusargs("ntxn=%d", ntxn));
        void'($urandom(seed));
        while (q.size() < ntxn) begin
            txn_t t; int k = $urandom_range(0, 99);
            t.strb = ($urandom_range(0, 3) == 0) ? 4'($urandom_range(1, 15)) : 4'h1;
            t.wdata = $urandom; t.nosettle = 0;
            if (chain > 0) begin                       // inside a no-settle chain
                t.wr = $urandom_range(0, 3) != 0; t.off = t.wr ? 7'h08 : 7'h04;
                t.strb = 4'h1;
                chain--; t.nosettle = chain > 0;
                q.push_back(t); continue;
            end
            if (k < 12) begin                          // SPCR
                t.wr = $urandom_range(0, 3) != 0; t.off = 7'h00;
                t.wdata[7:0] = {1'($urandom_range(0, 1)), ($urandom_range(0, 9) != 0), 2'b00,
                                2'($urandom_range(0, 3)), 2'($urandom_range(0, 3))};
            end else if (k < 22) begin                 // SPSR (W1C SPIF/WCOL)
                t.wr = $urandom_range(0, 1); t.off = 7'h04;
            end else if (k < 50) begin                 // SPDR
                t.wr = $urandom_range(0, 2) != 0; t.off = 7'h08;
            end else if (k < 58) begin                 // SPER
                t.wr = $urandom_range(0, 2) != 0; t.off = 7'h0C;
                t.wdata[1:0] = ($urandom_range(0, 9) == 0) ? 2'b01 : 2'b00;
            end else if (k < 66) begin                 // SS
                t.wr = $urandom_range(0, 1); t.off = 7'h10;
            end else if (k < 70) begin                 // unused 0x14-0x1C
                t.wr = $urandom_range(0, 1); t.off = 7'(4 * $urandom_range(5, 7));
            end else if (k < 78) begin                 // window, any offset
                t.wr = $urandom_range(0, 1); t.off = 7'(4 * $urandom_range(8, 31));
            end else if (k < 88 && spe) begin          // burst pair (0x20 then 0x24)
                t.wr = 0; t.off = 7'h20; q.push_back(t);
                t.off = 7'h24; nburst++;
            end else if (k < 96 && spe && {spre, spr} >= 4'd3) begin   // start a no-settle chain
                t.wr = 1; t.off = 7'h08; t.strb = 4'h1;
                chain = $urandom_range(3, 7); t.nosettle = 1; nchain++;
            end else begin                             // SPSR read
                t.wr = 0; t.off = 7'h04;
            end
            // model the bits that matter for the stimulus (the register window aliases on
            // the Wishbone side: 0x20-0x7F only reach the registers there when !BURST)
            if (t.wr && (BURST ? t.off < 7'h20 : 1'b1)) begin
                logic [7:0] b;
                b = t.strb[0] ? t.wdata[7:0] : t.strb[1] ? t.wdata[15:8] :
                    t.strb[2] ? t.wdata[23:16] : t.wdata[31:24];
                if (t.off[4:2] == 3'd0) begin spe = b[6]; spr = b[1:0]; end
                if (t.off[4:2] == 3'd3) spre = b[1:0];
            end
            q.push_back(t);
        end
        while (q.size() > ntxn) void'(q.pop_back());
        if (q[$].nosettle) q[$].nosettle = 0;
        repeat (5) @(posedge clk); rst = 0;
        fork run_a(); run_b(); join
        // drain: let both sides finish shifting before the traces are compared
        wait (a_spi.core.state == 2'b00 && a_spi.core.wfempty && b_spi.core.state == 2'b00 && b_spi.core.wfempty);
        repeat (100) @(posedge clk);
        if ($test$plusargs("dbg")) foreach (resA[i]) if (i < 40)
            $display("txn %0d %s off=%02h strb=%b wd=%08h ns=%0d | A %08h irq=%0b | B %08h irq=%0b", i,
                     q[i].wr ? "W" : "R", q[i].off, q[i].strb, q[i].wdata, q[i].nosettle,
                     resA[i].rdata, resA[i].irq, resB[i].rdata, resB[i].irq);
        foreach (resA[i]) begin
            bit rd = !q[i].wr;
            if ((rd && resA[i].rdata !== resB[i].rdata) || resA[i].err !== resB[i].err ||
                resA[i].irq !== resB[i].irq || resA[i].ss !== resB[i].ss) begin
                if (nerr < 10)
                    $display("MISMATCH txn %0d %s off=%02h strb=%b wdata=%08h: A rd=%08h err=%0b irq=%0b ss=%b | B rd=%08h err=%0b irq=%0b ss=%b",
                             i, q[i].wr ? "W" : "R", q[i].off, q[i].strb, q[i].wdata,
                             resA[i].rdata, resA[i].err, resA[i].irq, resA[i].ss,
                             resB[i].rdata, resB[i].err, resB[i].irq, resB[i].ss);
                nerr++;
            end
        end
        if (trA.size() != trB.size()) begin
            $display("TRACE length differs: A=%0d B=%0d", trA.size(), trB.size()); ntr_err++;
        end
        foreach (trA[i]) if (i < trB.size() && trA[i] !== trB[i]) begin
            if (ntr_err < 5) $display("TRACE mismatch at change %0d: A=%b B=%b", i, trA[i], trB[i]);
            ntr_err++;
        end
        $display("coverage: pin changes=%0d burst pairs=%0d no-settle chains=%0d", trA.size(), nburst, nchain);
        if (trA.size() < 1000 || (BURST && nburst < 10) || nchain < 5) begin $display("coverage too low"); nerr++; end
        $display("TB_PERIPH_AB spi%s seed=%0d txn=%0d mismatches=%0d trace_mismatches=%0d %s",
                 BURST ? "2" : "f", seed, resA.size(), nerr, ntr_err,
                 (nerr == 0 && ntr_err == 0 && resA.size() == ntxn && resB.size() == ntxn) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
