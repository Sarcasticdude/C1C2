// =============================================================================
// tb_periph_ab_uart.sv -- A/B equivalence bench for the UART front end
// (docs/apb4_native/APB4_NATIVE_PLAN.md N4, step I5).
// A = apb2wb_classic (DW=8) + uart_top (uart_wb + uart_regs, Wishbone debug path)
// B = uart_apb (native APB4, uart_regs unchanged)
//
// Transfers start on a fixed grid of PER clocks. uart_wb samples its inputs, so side A's
// register strobe (we_o/re_o) and read-mux sample come in the clock AFTER its first ACCESS
// clock; side B's come in its ACCESS clock. Side B therefore starts every transfer B_DELAY = 1
// clock later, which puts every side effect (THR push, RBR pop, IIR/LSR/MSR clear-on-read,
// register write) on the same clock on both sides. The cores then see identical histories,
// so read data, INT and the TX line must match exactly.
// Each side's SIN is its own SOUT (external loopback); MCR.LOOP (internal loopback) is also
// toggled at random. Divisor kept at 1..3 so characters complete within a few transfers.
// After every transfer the master drives inverted PWDATA/PSTRB on the idle bus, so a front end
// that uses write data after its ACCESS cycle is caught (finding F1, THR push).
// Compared per transfer: PRDATA (reads), PSLVERR, INT sampled at a fixed grid point; at the
// end the sequence of SOUT/RTS/DTR changes.
// +define+AB_MUTANT: side B starts with B_DELAY = 0 and takes write data from byte lane 1 when
// PSTRB = 0001 (a lane bug); the bench must report mismatches.
//   tests/unit/apb/run_ab.sh [seeds] [ntxn]
// =============================================================================
`timescale 1ns/1ps
module tb_periph_ab_uart;
    localparam int PER = 16;
`ifdef AB_MUTANT
    localparam int B_DELAY = 0;
`else
    localparam int B_DELAY = 1;
`endif
    logic clk = 0, rst = 1;
    always #5 clk = ~clk;

    int unsigned seed = 1, ntxn = 4000;
    typedef struct { bit wr; logic [6:0] off; logic [3:0] strb; logic [31:0] wdata; } txn_t;
    txn_t q[$];
    typedef struct { logic [31:0] rdata; logic err; logic irq; } res_t;
    res_t resA[$], resB[$];
    logic [2:0] trA[$], trB[$];

    // ---------------- side A ----------------
    logic a_psel, a_pen, a_pwr, a_rdy, a_err; logic [31:0] a_paddr, a_pwdata, a_prdata; logic [3:0] a_pstrb;
    logic a_irq, a_tx, a_rts, a_dtr;
    logic [2:0] a_wadr; logic [7:0] a_wdo, a_wdi; logic a_wwe, a_wcyc, a_wstb, a_wack;
    apb2wb_classic #(.DW(8), .ADR_LO(2), .ADR_W(3)) a_ad (
        .psel(a_psel), .penable(a_pen), .pwrite(a_pwr), .paddr(a_paddr), .pwdata(a_pwdata), .pstrb(a_pstrb),
        .prdata(a_prdata), .pready(a_rdy), .pslverr(a_err), .wb_adr(a_wadr), .wb_dat_o(a_wdo),
        .wb_dat_i(a_wdi), .wb_sel(), .wb_we(a_wwe), .wb_cyc(a_wcyc), .wb_stb(a_wstb), .wb_ack(a_wack), .wb_err(1'b0));
    uart_top a_dut (.wb_clk_i(clk), .wb_rst_i(rst), .wb_adr_i(a_wadr), .wb_dat_i(a_wdo), .wb_dat_o(a_wdi),
        .wb_we_i(a_wwe), .wb_stb_i(a_wstb), .wb_cyc_i(a_wcyc), .wb_ack_o(a_wack), .int_o(a_irq),
        .stx_pad_o(a_tx), .srx_pad_i(a_tx), .rts_pad_o(a_rts), .cts_pad_i(a_rts), .dtr_pad_o(a_dtr),
        .dsr_pad_i(a_dtr), .ri_pad_i(1'b0), .dcd_pad_i(a_rts));

    // ---------------- side B ----------------
    logic b_psel, b_pen, b_pwr, b_rdy, b_err; logic [31:0] b_paddr, b_pwdata, b_prdata; logic [3:0] b_pstrb;
    logic b_irq, b_tx, b_rts, b_dtr;
`ifdef AB_MUTANT
    wire [31:0] b_pwdata_dut = (b_pstrb == 4'b0001) ? {b_pwdata[31:16], b_pwdata[7:0], b_pwdata[15:8]} : b_pwdata;
`else
    wire [31:0] b_pwdata_dut = b_pwdata;
`endif
    uart_apb b_dut (.pclk(clk), .rst(rst), .psel(b_psel), .penable(b_pen), .pwrite(b_pwr), .paddr(b_paddr[4:2]),
        .pwdata(b_pwdata_dut), .pstrb(b_pstrb), .prdata(b_prdata), .pready(b_rdy), .pslverr(b_err),
        .int_o(b_irq), .stx_pad_o(b_tx), .srx_pad_i(b_tx), .rts_pad_o(b_rts), .cts_pad_i(b_rts),
        .dtr_pad_o(b_dtr), .dsr_pad_i(b_dtr), .ri_pad_i(1'b0), .dcd_pad_i(b_rts));

    // pin-change traces
    logic [2:0] lastA = 'x, lastB = 'x;
    always @(posedge clk) begin
        if (!rst && {a_tx, a_rts, a_dtr} !== lastA) begin lastA = {a_tx, a_rts, a_dtr}; trA.push_back(lastA); end
        if (!rst && {b_tx, b_rts, b_dtr} !== lastB) begin lastB = {b_tx, b_rts, b_dtr}; trB.push_back(lastB); end
    end

    // APB master on a fixed grid: transfer i starts at grid slot i (+DLY), drives #1 after the
    // edge, samples PREADY/PRDATA mid-cycle, samples INT at a fixed point of the slot.
`define APB_SIDE(P, RES, DLY) \
    task automatic run_``P(); \
        P``_psel = 0; P``_pen = 0; P``_pwr = 0; P``_paddr = 0; P``_pwdata = 0; P``_pstrb = 0; \
        wait (!rst); repeat (4 + DLY) @(posedge clk); \
        foreach (q[i]) begin \
            res_t r; int t0; \
            #1; P``_psel = 1; P``_pen = 0; P``_pwr = q[i].wr; P``_paddr = {25'h0, q[i].off}; \
            P``_pwdata = q[i].wdata; P``_pstrb = q[i].wr ? q[i].strb : 4'h0; \
            @(posedge clk); #1; P``_pen = 1; t0 = 1; \
            do begin @(negedge clk); if (!P``_rdy) begin @(posedge clk); t0++; end end \
                while (!P``_rdy && t0 < PER - 4); \
            if (!P``_rdy) $fatal(1, "side %s: no PREADY on txn %0d", `"P`", i); \
            r.rdata = P``_prdata; r.err = P``_err; \
            @(posedge clk); t0++; #1; P``_psel = 0; P``_pen = 0; \
            /* idle bus right after ACCESS: other data and strobes (finding F1: the TX FIFO */ \
            /* push comes one clock after the THR write, the byte must have been held)      */ \
            P``_pwdata = ~P``_pwdata; P``_pstrb = ~P``_pstrb; \
            /* INT at the same absolute clock on both sides (the cores are aligned in time) */ \
            repeat (PER - 2 - t0 - DLY) @(posedge clk); \
            r.irq = P``_irq; \
            repeat (1 + DLY) @(posedge clk); \
            RES.push_back(r); \
        end \
    endtask
    `APB_SIDE(a, resA, 0)
    `APB_SIDE(b, resB, B_DELAY)

    task automatic add(bit wr, logic [6:0] off, logic [7:0] d);
        txn_t t; t.wr = wr; t.off = off; t.strb = 4'h1; t.wdata = {24'h0, d}; q.push_back(t);
    endtask

    initial begin
        int nerr = 0, nrd_data = 0, nirq = 0;
        bit dlab = 0;
        void'($value$plusargs("seed=%d", seed));
        void'($value$plusargs("ntxn=%d", ntxn));
        void'($urandom(seed));
        add(1, 7'h0C, 8'h83); add(1, 7'h00, 8'h02); add(1, 7'h04, 8'h00); add(1, 7'h0C, 8'h03);
        add(1, 7'h08, 8'h07); add(1, 7'h04, 8'h0F);
        while (q.size() < ntxn) begin
            txn_t t; int k = $urandom_range(0, 99);
            t.strb = ($urandom_range(0, 3) == 0) ? 4'($urandom_range(1, 15)) : 4'h1;
            t.wdata = $urandom;
            if      (k < 25) begin t.wr = 1; t.off = 7'h00; end                 // THR (or DLL)
            else if (k < 50) begin t.wr = 0; t.off = 7'h00; end                 // RBR (or DLL)
            else if (k < 60) begin t.wr = 0; t.off = 7'h14; end                 // LSR
            else if (k < 68) begin t.wr = 0; t.off = 7'h08; end                 // IIR
            else if (k < 72) begin t.wr = 1; t.off = 7'h08; end                 // FCR
            else if (k < 77) begin t.wr = $urandom_range(0, 1); t.off = 7'h04; end  // IER (or DLM)
            else if (k < 81) begin t.wr = $urandom_range(0, 1); t.off = 7'h0C; end  // LCR
            else if (k < 86) begin t.wr = $urandom_range(0, 1); t.off = 7'h10; end  // MCR
            else if (k < 91) begin t.wr = 0; t.off = 7'h18; end                 // MSR
            else if (k < 95) begin t.wr = $urandom_range(0, 1); t.off = 7'h1C; end  // SCR
            else begin t.wr = $urandom_range(0, 1); t.off = 7'(4 * $urandom_range(8, 31)); end // alias
            if (t.wr) begin
                // keep the configuration usable: byte the core sees = lowest strobed byte
                int lane = t.strb[0] ? 0 : t.strb[1] ? 1 : t.strb[2] ? 2 : 3;
                logic [7:0] b = t.wdata[8*lane +: 8];
                logic [2:0] r = t.off[4:2];
                if (r == 3'd3) begin
                    b[7] = ($urandom_range(0, 5) == 0);       // DLAB rarely
                    b[1:0] = 2'b11; b[3] = $urandom_range(0, 1); b[2] = $urandom_range(0, 1);
                    dlab = b[7];
                end
                if (dlab && r == 3'd0) b = 8'($urandom_range(1, 3));   // DLL
                if (dlab && r == 3'd1) b = 8'h00;                      // DLM
                if (r == 3'd4) b[4] = ($urandom_range(0, 3) == 0);     // MCR.LOOP sometimes
                t.wdata[8*lane +: 8] = b;
            end
            q.push_back(t);
        end
        repeat (5) @(posedge clk); rst = 0;
        fork run_a(); run_b(); join
        repeat (4000) @(posedge clk);                                  // let the TX lines drain
        foreach (resA[i]) begin
            bit rd = !q[i].wr;
            if (rd && q[i].off[4:2] == 3'd0 && resA[i].rdata != 0) nrd_data++;
            if (i > 0 && resA[i].irq != resA[i-1].irq) nirq++;
            if ((rd && resA[i].rdata !== resB[i].rdata) || resA[i].err !== resB[i].err ||
                resA[i].irq !== resB[i].irq) begin
                if (nerr < 10)
                    $display("MISMATCH txn %0d %s off=%02h strb=%b wdata=%08h: A rd=%08h err=%0b irq=%0b | B rd=%08h err=%0b irq=%0b",
                             i, q[i].wr ? "W" : "R", q[i].off, q[i].strb, q[i].wdata,
                             resA[i].rdata, resA[i].err, resA[i].irq, resB[i].rdata, resB[i].err, resB[i].irq);
                nerr++;
            end
        end
        if (trA.size() != trB.size()) begin
            $display("MISMATCH pin trace length A=%0d B=%0d", trA.size(), trB.size()); nerr++;
        end else foreach (trA[i]) if (trA[i] !== trB[i]) begin
            if (nerr < 10) $display("MISMATCH pin change %0d: A=%b B=%b", i, trA[i], trB[i]);
            nerr++;
        end
        $display("coverage: pin changes=%0d RBR reads with data=%0d irq changes=%0d", trA.size(), nrd_data, nirq);
        if (trA.size() < 300 || nrd_data < 50 || nirq < 50) begin $display("coverage too low"); nerr++; end
        $display("TB_PERIPH_AB uart seed=%0d txn=%0d mismatches=%0d %s", seed, resA.size(), nerr,
                 (nerr == 0 && resA.size() == ntxn && resB.size() == ntxn) ? "PASS" : "FAIL");
        $finish;
    end
endmodule
