// =============================================================================
// tb_uart_apb_rx16550.sv -- directed bench for the findings of the verification report
// "APB UART: the 8 failing tests" (APB_UART_Failing_Tests_for_Design, 2026-12-14).
// Each step drives the scenario of one finding through uart_apb (APB + SRX line) and compares
// with what the report says a 16550 does. Errors are counted per finding:
//   F2    PE/FE/BI of the next character lost when LSR is read right after RBR
//   F7    no re-synchronisation after a framing error (16550 receives one more character)
//   F3B   THRE stays 0 after the TX FIFO is cleared with FCR[2]
//   F4    an overrun sets LSR[7]
//   F5    LSR[7] stays 1 after the RX FIFO is cleared with FCR[1]
//   F9A   INT_O drops for one clock while another interrupt is still pending
//   F9B   IIR still shows RDA two PCLK after the RBR read that cleared it
//   F6    received break: BI = 1 but FE = 0 (VIP rule: BI + FE)
//   N1    (not in the report) LSR[7] is cleared by an LSR read while the error character is
//         still in the RX FIFO
//   N2    (not in the report, same RTL lines as F2) PE of a character received into an EMPTY
//         FIFO is lost when an LSR read (status polling) falls in the clock where it arrives
//   N3    (not in the report) two error characters in a row: the flag of the second one is
//         not shown after an LSR read of the first (no rise of the top-of-FIFO flag)
// F2, F4, F5, F7, F9A were fixed on 2026-12-15, N1 and N3 on 2026-12-17, F3B on 2026-12-11
// (docs/apb4_native/UART.md).
// F9B and F6 are OPEN (decision pending): they are reported but do not fail the bench.
// The bench prints one line per finding (count of mismatches) and
//   TB_UART_APB_RX16550 errors=N open=N PASS|FAIL
// Run by tests/unit/apb/run_ab.sh.
// Build: Verilator, same options and UART file list as tb_uart_apb_thr in tests/unit/apb/run_ab.sh,
// with --top-module tb_uart_apb_rx16550.
// =============================================================================
`timescale 1ns/1ps
module tb_uart_apb_rx16550;
    logic clk = 0, rst = 1;
    always #5 clk = ~clk;
    int cyc = 0;
    always @(posedge clk) cyc++;

    logic psel = 0, pen = 0, pwr = 0; logic [4:2] paddr = 0; logic [31:0] pwdata = 0, prdata; logic [3:0] pstrb = 0;
    logic pready, pslverr, irq, tx; logic rx = 1;
    uart_apb dut (.pclk(clk), .rst(rst), .psel(psel), .penable(pen), .pwrite(pwr), .paddr(paddr),
        .pwdata(pwdata), .pstrb(pstrb), .prdata(prdata), .pready(pready), .pslverr(pslverr),
        .int_o(irq), .stx_pad_o(tx), .srx_pad_i(rx), .rts_pad_o(), .cts_pad_i(1'b0),
        .dtr_pad_o(), .dsr_pad_i(1'b0), .ri_pad_i(1'b0), .dcd_pad_i(1'b0));

    localparam int DIV = 2;                 // as in the report: one bit = 32 PCLK
    localparam int BIT = 16 * DIV;
    localparam logic [2:0] RBR = 0, IER = 1, IIR = 2, FCR = 2, LCR = 3, LSR = 5;

    // per-finding mismatch counters
    typedef enum int {F2, F7, F3B, F4, F5, F9A, F9B, F6, N1, N2, N3, SETUP, NTAG} tag_e;
    int nerr[NTAG];
    string tname[NTAG] = '{"F2", "F7", "F3B", "F4", "F5", "F9A", "F9B", "F6", "N1", "N2", "N3", "SETUP"};
    task automatic bad(tag_e t, string msg);
        $display("  [%s] @cyc %0d: %s", tname[t], cyc, msg); nerr[t]++;
    endtask

    // ---- APB (same protocol as tb_uart_apb_thr: 2 PCLK per transfer, back-to-back allowed)
    task automatic xfer(bit wr, logic [2:0] a, logic [31:0] d, output logic [31:0] rd);
        #1; psel = 1; pen = 0; pwr = wr; paddr = a; pstrb = wr ? 4'hF : 4'h0; if (wr) pwdata = d;
        @(posedge clk); #1; pen = 1;
        @(negedge clk); rd = prdata;
        @(posedge clk);
    endtask
    task automatic idle(int n);
        #1; psel = 0; pen = 0; pstrb = 4'h0; pwdata = ~pwdata;
        repeat (n) @(posedge clk);
    endtask
    task automatic wr(logic [2:0] a, logic [7:0] d);
        logic [31:0] x; xfer(1, a, {24'h0, d}, x);
    endtask
    task automatic rd(logic [2:0] a, output logic [7:0] v);
        logic [31:0] x; xfer(0, a, 0, x); v = x[7:0];
    endtask
    // read and compare under `mask`; mismatch is booked on finding t
    task automatic rd_exp(logic [2:0] a, logic [7:0] e, tag_e t, string what, logic [7:0] mask = 8'hFF);
        logic [7:0] v; rd(a, v);
        if ((v & mask) !== (e & mask))
            bad(t, $sformatf("%s = %02h, 16550: %02h (mask %02h)", what, v, e, mask));
        else $display("      @cyc %0d: %s = %02h ok", cyc, what, v);
    endtask

    // ---- SRX line
    // one character, LSB first. par: 0 none, 1 good even parity, 2 wrong parity. stop: stop bit level.
    task automatic send(logic [7:0] c, int par = 0, bit stop = 1);
        rx = 0; repeat (BIT) @(posedge clk);
        for (int i = 0; i < 8; i++) begin rx = c[i]; repeat (BIT) @(posedge clk); end
        if (par != 0) begin rx = (^c) ^ (par == 2); repeat (BIT) @(posedge clk); end
        rx = stop; repeat (BIT) @(posedge clk);
        rx = 1;
    endtask
    task automatic line_idle(int bits); rx = 1; repeat (bits * BIT) @(posedge clk); endtask
    task automatic send_break(int bits); rx = 0; repeat (bits * BIT) @(posedge clk); rx = 1; endtask

    // reset + init. lcr 03 = 8N1, 1B = 8E1.
    task automatic init(logic [7:0] lcr, logic [7:0] fcr, logic [7:0] ier);
        idle(2); rst = 1; rx = 1; repeat (4) @(posedge clk); #1; rst = 0; repeat (4) @(posedge clk);
        wr(LCR, 8'h80 | lcr); wr(3'd0, 8'(DIV)); wr(3'd1, 8'h00); wr(LCR, lcr);
        wr(FCR, fcr); wr(IER, ier); idle(4);
    endtask

    // INT_O watch: counts clocks with irq = 0 while `watch` is set
    bit watch = 0; int irq_low = 0;
    always @(posedge clk) if (watch && irq !== 1'b1) irq_low++;

    // ---- F2: A1, A2, A3 (with an error), then LSR / RBR back-to-back
    // kind 0: parity error, 1: framing error, 2: break. gap = idle clocks between RBR and LSR.
    task automatic f2(int kind, int gap, tag_e t);
        logic [7:0] v1, v2; logic [7:0] bitm = (kind == 0) ? 8'h04 : (kind == 1) ? 8'h08 : 8'h10;
        string kn = (kind == 0) ? "PE" : (kind == 1) ? "FE" : "BI";
        init(kind == 0 ? 8'h1B : 8'h03, 8'hC7, 8'h00);
        send(8'hA1, kind == 0); send(8'hA2, kind == 0);
        case (kind)
            0: send(8'hA3, 2);
            1: send(8'hA3, 0, 0);
            2: send_break(25);
        endcase
        line_idle(15);
        $display("    F2 %s, %0d idle clocks between RBR and LSR", kn, gap);
        rd(LSR, v1);                                   // flags of A1: none of PE/FE/BI
        if (v1[4:1] !== 4'h0) bad(SETUP, $sformatf("LSR before A1 = %02h", v1));
        rd_exp(RBR, 8'hA1, SETUP, "RBR");
        rd(LSR, v1);
        rd_exp(RBR, 8'hA2, SETUP, "RBR");              // A3 moves to the top
        if (gap > 0) idle(gap);
        rd(LSR, v1); rd(LSR, v2);                      // one of them has to show the flag
        if (!((v1 | v2) & bitm))
            bad(t, $sformatf("%s of the top character never shown: LSR = %02h, then %02h", kn, v1, v2));
        else $display("      @cyc %0d: LSR = %02h, then %02h: %s shown", cyc, v1, v2, kn);
        idle(4);
    endtask

    event n2_go;
    always @(n2_go) send(8'h77, 2);

    initial begin
        logic [7:0] v, v2;
        repeat (5) @(posedge clk);

        // ------------------------------------------------------------------ F2
        $display("F2: error flag of the next character, LSR read right after RBR");
        f2(0, 0, F2); f2(1, 0, F2); f2(2, 0, F2);
        $display("F2 control: same sequence with 3 idle clocks before the LSR read");
        f2(0, 3, SETUP); f2(1, 3, SETUP); f2(2, 3, SETUP);

        // ------------------------------------------------------------------ F7
        $display("F7: A5 with stop bit 0, then line idle");
        init(8'h03, 8'hC7, 8'h00);
        send(8'hA5, 0, 0); line_idle(14);
        if (dut.regs.rf_count !== 5'd2)
            bad(F7, $sformatf("RX FIFO count = %0d, 16550: 2 (A5 with FE, then FF)", dut.regs.rf_count));
        rd_exp(LSR, 8'hE9, SETUP, "LSR (A5, FE)");
        rd_exp(RBR, 8'hA5, SETUP, "RBR");
        idle(4);
        rd_exp(LSR, 8'h61, F7, "LSR after RBR", 8'h7F);
        rd_exp(RBR, 8'hFF, F7, "RBR (re-synchronised character)");
        // the receiver is back in step: a normal character after the re-synchronised one
        idle(1);
        send(8'h3C); line_idle(3);
        rd_exp(LSR, 8'h61, F7, "LSR, character after the re-synchronisation");
        rd_exp(RBR, 8'h3C, F7, "RBR");
        // bad stop bit and the next character follows at once: its start bit is the bad stop bit
        $display("F7: A5 with stop bit 0 used as the start bit of 0x96");
        init(8'h03, 8'hC7, 8'h00);
        send(8'hA5, 0, 0);
        for (int i = 0; i < 8; i++) begin rx = 1'((8'h96 >> i) & 1); repeat (BIT) @(posedge clk); end
        line_idle(4);
        rd_exp(LSR, 8'hE9, F7, "LSR (A5, FE)");
        rd_exp(RBR, 8'hA5, F7, "RBR");
        idle(4);
        rd_exp(LSR, 8'h61, F7, "LSR (second character, no error)", 8'h7F);
        rd_exp(RBR, 8'h96, F7, "RBR (character that started in the bad stop bit)");
        // receiver regression: 16 characters back-to-back in 8N1 and in 8E1
        $display("RX stream: 16 characters back-to-back, 8N1 then 8E1");
        for (int m = 0; m < 2; m++) begin
            logic [7:0] q[$];
            q.delete();
            init(m ? 8'h1B : 8'h03, 8'hC7, 8'h00);
            for (int i = 0; i < 16; i++) begin v = $urandom; q.push_back(v); send(v, m); end
            line_idle(3);
            rd_exp(LSR, 8'h61, SETUP, "LSR after the stream");
            foreach (q[i]) rd_exp(RBR, q[i], SETUP, "RBR"); 
            idle(4);
            rd_exp(LSR, 8'h60, SETUP, "LSR, FIFO empty");
        end

        // ------------------------------------------------------------------ F3-B
        $display("F3-B: 5 THR writes, FCR[2] during the first character, then LSR");
        init(8'h03, 8'hC7, 8'h00);
        for (int i = 0; i < 5; i++) wr(3'd0, 8'h50 + i);
        idle(3 * BIT);
        wr(FCR, 8'hC4); idle(4);
        for (int i = 0; i < 4; i++) begin
            rd_exp(LSR, 8'h20, F3B, "LSR after TX FIFO clear", 8'h20); idle(BIT);
        end
        repeat (12 * BIT) @(posedge clk);

        // ------------------------------------------------------------------ F4
        $display("F4: 16 characters, then a 17th (overrun)");
        init(8'h03, 8'hC7, 8'h00);
        for (int i = 0; i < 16; i++) send(8'h30 + i);
        send(8'hAA); line_idle(3);
        if (dut.regs.rf_error_bit !== 1'b0) bad(SETUP, "rf_error_bit set without an error character");
        rd_exp(LSR, 8'h63, F4, "LSR after overrun");

        // ------------------------------------------------------------------ F5
        $display("F5: 5 characters (3rd with PE), FCR[1], then LSR");
        init(8'h1B, 8'hC7, 8'h00);
        for (int i = 0; i < 5; i++) send(8'h40 + i, (i == 2) ? 2 : 1);
        line_idle(3);
        if (dut.regs.lsr7r !== 1'b1) bad(SETUP, "LSR[7] not set with a PE character in the FIFO");
        wr(FCR, 8'hC2);
        rd_exp(LSR, 8'h60, F5, "LSR after RX FIFO clear");

        // ------------------------------------------------------------------ N1
        $display("N1: 3 characters (3rd with PE), LSR read twice, error character still in the FIFO");
        init(8'h1B, 8'hC7, 8'h00);
        for (int i = 0; i < 3; i++) send(8'h60 + i, (i == 2) ? 2 : 1);
        line_idle(3);
        rd_exp(LSR, 8'hE1, SETUP, "LSR first read");
        idle(4);
        rd_exp(LSR, 8'hE1, N1, "LSR second read (PE character still in FIFO)");
        rd_exp(RBR, 8'h60, SETUP, "RBR"); rd_exp(RBR, 8'h61, SETUP, "RBR"); idle(4);
        // PC16550D: an LSR read clears bit 7 if no further error is in the FIFO
        rd_exp(LSR, 8'hE5, N1, "LSR, PE character at the top (only error in the FIFO)");
        idle(2);
        rd_exp(LSR, 8'h61, N1, "LSR again, its error was reported, no other error in the FIFO");
        rd_exp(RBR, 8'h62, SETUP, "RBR"); idle(4);
        rd_exp(LSR, 8'h60, N1, "LSR, FIFO empty");
        // two error characters: bit 7 stays after the first one was reported and read
        send(8'h63, 2); send(8'h64, 2); line_idle(3);
        rd_exp(LSR, 8'hE5, N1, "LSR, two PE characters in the FIFO");
        idle(2);
        rd_exp(LSR, 8'hE1, N1, "LSR again (second PE character below the top)");
        rd_exp(RBR, 8'h63, SETUP, "RBR"); idle(4);
        rd_exp(LSR, 8'hE5, N1, "LSR, second PE character at the top");
        rd_exp(RBR, 8'h64, SETUP, "RBR"); idle(4);
        rd_exp(LSR, 8'h60, N1, "LSR, FIFO empty");

        // ------------------------------------------------------------------ N3
        $display("N3: A1, then two PE characters in a row");
        init(8'h1B, 8'hC7, 8'h00);
        send(8'hA1, 1); send(8'hB1, 2); send(8'hB2, 2); line_idle(3);
        rd(LSR, v); rd_exp(RBR, 8'hA1, SETUP, "RBR"); idle(4);
        rd_exp(LSR, 8'h04, SETUP, "LSR, first PE character at the top", 8'h04);
        rd_exp(RBR, 8'hB1, SETUP, "RBR"); idle(4);
        rd_exp(LSR, 8'h04, N3, "LSR, second PE character at the top", 8'h04);
        rd_exp(RBR, 8'hB2, SETUP, "RBR");
        // same with the reads back-to-back, and no flag left over for a clean character after them
        idle(1);
        send(8'hB3, 2); send(8'hB4, 2); send(8'hB5, 1); line_idle(3);
        rd_exp(LSR, 8'hE5, N3, "LSR, first PE character");
        rd_exp(RBR, 8'hB3, SETUP, "RBR");
        rd(LSR, v); rd(LSR, v2);
        if (!((v | v2) & 8'h04)) bad(N3, $sformatf("PE of the second character never shown: LSR = %02h, then %02h", v, v2));
        rd_exp(RBR, 8'hB4, SETUP, "RBR"); idle(4);
        rd_exp(LSR, 8'h61, N3, "LSR, clean character after two PE characters");
        rd_exp(RBR, 8'hB5, SETUP, "RBR");

        // ------------------------------------------------------------------ N2
        $display("N2: PE character into an empty FIFO, LSR polled around its arrival (sweep of 1 clock steps)");
        begin
            int lost = 0, seen = 0;
            for (int k = 0; k < 24; k++) begin
                init(8'h1B, 8'hC7, 8'h00);
                -> n2_go;                                             // background sender below
                repeat (10 * BIT + BIT / 2 - 6 + k) @(posedge clk);   // around the stop bit sample
                rd(LSR, v); idle(8); rd(LSR, v2);
                repeat (2 * BIT) @(posedge clk);
                if ((v | v2) & 8'h04) seen++;
                else begin
                    lost++;
                    bad(N2, $sformatf("offset %0d: PE never shown, LSR = %02h, then %02h (DR set, character is in the FIFO)", k, v, v2));
                end
                rd_exp(RBR, 8'h77, SETUP, "RBR");
            end
            $display("    N2: PE shown at %0d offsets, lost at %0d", seen, lost);
        end

        // ------------------------------------------------------------------ F9-a / F9-b
        $display("F9: RLS + RDA + THRE pending, cleared in priority order");
        init(8'h1B, 8'h07, 8'h07);                      // trigger level 1, IER = RLS | THRE | RDA
        send(8'h5A, 2); line_idle(3);
        if (irq !== 1'b1) bad(SETUP, "INT_O = 0 with three interrupts pending");
        rd_exp(IIR, 8'hC6, SETUP, "IIR (RLS)");
        irq_low = 0; watch = 1;
        rd_exp(LSR, 8'hE5, SETUP, "LSR");               // clears RLS; RDA and THRE still pending
        rd_exp(IIR, 8'hC4, SETUP, "IIR (RDA)");
        watch = 0;
        if (irq_low != 0) bad(F9A, $sformatf("INT_O = 0 for %0d clock(s) after the LSR read, RDA and THRE pending", irq_low));
        rd_exp(RBR, 8'h5A, SETUP, "RBR");               // clears RDA
        rd_exp(IIR, 8'hC2, F9B, "IIR right after the RBR read (THRE)");
        rd_exp(IIR, 8'hC1, F9B, "IIR, next read (none)");
        idle(4);

        $display("F9-a: character timeout + THRE pending, RBR read");
        init(8'h03, 8'hC7, 8'h03);                      // trigger level 14, IER = THRE | RDA
        send(8'h3C); line_idle(45);                     // 4 character times -> timeout
        rd_exp(IIR, 8'hCC, SETUP, "IIR (timeout)");
        irq_low = 0; watch = 1;
        rd_exp(RBR, 8'h3C, SETUP, "RBR");               // clears the timeout; THRE still pending
        idle(3);
        watch = 0;
        if (irq_low != 0) bad(F9A, $sformatf("INT_O = 0 for %0d clock(s) after the RBR read, THRE pending", irq_low));
        rd_exp(IIR, 8'hC2, SETUP, "IIR (THRE)");
        idle(4);

        // ------------------------------------------------------------------ F6
        $display("F6: break (line low for 2 character times)");
        init(8'h03, 8'hC7, 8'h00);
        send_break(20); line_idle(4);
        if (dut.regs.rf_count !== 5'd1) bad(SETUP, $sformatf("break: RX FIFO count = %0d", dut.regs.rf_count));
        rd_exp(LSR, 8'hF9, F6, "LSR after break (VIP rule BI + FE)");
        rd_exp(RBR, 8'h00, SETUP, "RBR (break character)");

        // ------------------------------------------------------------------ summary
        begin
            int tot = 0, nopen = 0;
            for (int i = 0; i < NTAG; i++) begin
                bit is_open = (i == F9B || i == F6);
                $display("FINDING %-5s mismatches=%0d %s", tname[i], nerr[i],
                         i == SETUP ? (nerr[i] == 0 ? "(bench sanity ok)" : "(BENCH PROBLEM)")
                                    : nerr[i] == 0 ? "not present"
                                    : is_open ? "present, OPEN (decision pending)" : "PRESENT");
                if (is_open) nopen += nerr[i]; else tot += nerr[i];
            end
            $display("TB_UART_APB_RX16550 errors=%0d open=%0d %s", tot, nopen, tot == 0 ? "PASS" : "FAIL");
        end
        $finish;
    end
    initial begin #100ms; $display("TB_UART_APB_RX16550 timeout FAIL"); $finish; end
endmodule
