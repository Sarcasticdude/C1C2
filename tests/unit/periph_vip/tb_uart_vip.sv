// =============================================================================
// tb_uart_vip.sv -- verifies the UART pin models against the SPEC before they are trusted
// (docs/PERIPHERAL_VERIFICATION.md §8a). Nothing here uses the uart16550 RTL.
//
//  C1 encode()  == golden half-bit string from scripts/vip_golden/uart_golden.py, every vector
//  C2 driver pin waveform, clock by clock, == golden symbols x 8*DL clocks (exact timing)
//  C3 monitor decoding a golden waveform (played by an independent player in this file)
//     == golden expected data / PE / FE / BI
//  C4 hand vectors (literals below, derived by hand from the spec tables) == encode()
//  C5 driver -> monitor loopback, random bytes and formats, +-2 % baud skew: exact, no flags
//
//  +golden=<file> (default uart_golden.txt). Prints "UART_VIP: PASS" or "UART_VIP: FAIL n".
// =============================================================================

module tb_uart_vip;
    logic clk = 0;
    always #5 clk = ~clk;

    // driver under test -> drv_line ; independent wave player -> ply_line
    logic drv_line, ply_line = 1'b1, sel_player = 1'b0;
    wire  mon_line = sel_player ? ply_line : drv_line;

    logic [7:0]  m_lcr = 8'h03;
    logic [15:0] m_dl  = 16'd1;
    logic        m_en  = 1'b1;
    logic        m_valid, m_pe, m_fe, m_bi;
    logic [7:0]  m_data;

    uart_pin_drv drv (.clk(clk), .line(drv_line));
    uart_pin_mon mon (.clk(clk), .en(m_en), .line(mon_line), .lcr(m_lcr), .dl(m_dl),
                      .valid(m_valid), .data(m_data), .pe(m_pe), .fe(m_fe), .bi(m_bi));

    int errors = 0, checks = 0;
    task automatic fail(string s);
        errors++;
        if (errors <= 25) $display("UART_VIP ERROR: %s", s);
    endtask

    // capture of the driver line for C2
    logic cap_en = 1'b0;
    logic cap_q[$];
    always @(posedge clk) if (cap_en) cap_q.push_back(drv_line);

    // capture of the monitor's output
    typedef struct packed { logic [7:0] d; logic pe, fe, bi; } dec_t;
    dec_t dec_q[$];
    always @(posedge clk) if (m_valid) dec_q.push_back(dec_t'{m_data, m_pe, m_fe, m_bi});

    function automatic string bits2str(ref bit q[$]);
        string s = "";
        foreach (q[i]) s = {s, q[i] ? "1" : "0"};
        return s;
    endfunction

    // independent wave player: each half-bit symbol held exactly 8*dl clocks, changing on negedge
    task automatic play_golden(string hb, logic [15:0] dl);
        @(negedge clk);
        for (int k = 0; k < hb.len(); k++) begin
            ply_line = (hb[k] == "1");
            repeat (8 * dl) @(negedge clk);
        end
        ply_line = 1'b1;
        repeat (16 * dl * 2) @(negedge clk);            // two idle bits
    endtask

    // ---------------- C4: hand vectors (whole bits; 'h' = half bit) ----------------
    typedef struct { logic [7:0] b; logic [7:0] lcr; string bits; } hand_t;
    hand_t hand[9] = '{
        '{8'h41, 8'h03, "0100000101"},       // 'A' 8N1
        '{8'h41, 8'h1A, "0100000101"},       // 'A' 7E1: 1000001 + parity 0 + stop
        '{8'h41, 8'h0A, "0100000111"},       // 'A' 7O1: parity 1
        '{8'h55, 8'h07, "01010101011"},      // 8N2 -- see expansion below
        '{8'h13, 8'h04, "0110011h"},         // 5N1.5
        '{8'h80, 8'h3B, "00000000101"},      // 8, stick parity 0
        '{8'h80, 8'h2B, "00000000111"},      // 8, stick parity 1
        '{8'h07, 8'h0B, "01110000001"},      // 8O1: parity 0
        '{8'h07, 8'h1B, "01110000011"}       // 8E1: parity 1
    };

    initial begin
        string fname = "uart_golden.txt", hb, got;
        int fd, n, lcr, dl, b, inj, ed, epe, efe, ebi, nvec = 0, nmon = 0;
        bit q[$];
        void'($value$plusargs("golden=%s", fname));
        drv_line = 1'b1;
        repeat (4) @(posedge clk);

        // ---------- C4 ----------
        // hand strings above are written per WHOLE bit except 'h'; expand to half bits.
        // NOTE the 8N2 entry: "0 10101010 11" (start, data LSB first, two stops) -> 11 chars.
        foreach (hand[i]) begin
            automatic string want = "", hs = hand[i].bits;
            for (int k = 0; k < hs.len(); k++)
                want = {want, (hs[k] == "h") ? "1" : (hs[k] == "1") ? "11" : "00"};
            drv.encode(hand[i].b, hand[i].lcr, 0, q);
            got = bits2str(q);
            checks++;
            if (got != want) fail($sformatf("C4 hand %0d byte %02h lcr %02h: encode %s, hand %s",
                                            i, hand[i].b, hand[i].lcr, got, want));
        end

        // ---------- C1 + C3 over every golden vector ----------
        fd = $fopen(fname, "r");
        if (fd == 0) begin $display("UART_VIP: cannot open %s", fname); $finish; end
        while (!$feof(fd)) begin
            n = $fscanf(fd, "%h %d %h %d %s %h %d %d %d\n", lcr, dl, b, inj, hb, ed, epe, efe, ebi);
            if (n != 9) break;
            nvec++;
            // C1: the frame without its trailing idle
            drv.encode(b[7:0], lcr[7:0], inj, q);
            got = bits2str(q);
            if (inj == 3) got = {got, "11"};             // golden appends one idle bit to a break
            checks++;
            if (got != hb) fail($sformatf("C1 lcr %02h byte %02h inj %0d: encode %s golden %s",
                                          lcr, b, inj, got, hb));
            // C3: monitor decodes the golden waveform (every vector at dl from the file)
            m_lcr = lcr[7:0]; m_dl = dl[15:0];
            sel_player = 1'b1;
            dec_q.delete();
            play_golden(hb, dl[15:0]);
            checks++; nmon++;
            if (dec_q.size() != 1)
                fail($sformatf("C3 lcr %02h byte %02h inj %0d: monitor produced %0d characters",
                               lcr, b, inj, dec_q.size()));
            else if (dec_q[0].d != ed[7:0] || dec_q[0].pe != epe[0] || dec_q[0].fe != efe[0] ||
                     dec_q[0].bi != ebi[0])
                fail($sformatf("C3 lcr %02h byte %02h inj %0d: monitor d=%02h pe%0d fe%0d bi%0d, golden d=%02h pe%0d fe%0d bi%0d",
                               lcr, b, inj, dec_q[0].d, dec_q[0].pe, dec_q[0].fe, dec_q[0].bi,
                               ed, epe, efe, ebi));
        end
        $fclose(fd);
        sel_player = 1'b0;
        if (nvec < 1000) fail($sformatf("only %0d golden vectors read", nvec));

        // ---------- C2: driver timing, exact, for a spread of formats/dividers ----------
        // (no fork: a capture process gated by cap_en records the line on every rising edge)
        foreach (hand[i]) for (int d = 1; d <= 3; d++) begin
            bit want[$];
            automatic logic [7:0]  bl = hand[i].b, ll = hand[i].lcr;
            automatic logic [15:0] dd = 16'(d);
            int unsigned len;
            drv.encode(bl, ll, 0, want);
            len = want.size() * 8 * d;
            cap_q.delete();
            cap_en = 1'b1;
            drv.send(bl, ll, dd, 0, 0, 0);
            cap_en = 1'b0;
            checks++;
            if (drv.last_dl != dd || drv.last_lcr != ll)
                fail($sformatf("C2 hand %0d: driver saw dl %0d lcr %02h, passed dl %0d lcr %02h",
                               i, drv.last_dl, drv.last_lcr, dd, ll));
            // first captured edge after the driver's alignment negedge is the start bit
            while (cap_q.size() && cap_q[0] !== 1'b0) void'(cap_q.pop_front());
            if (cap_q.size() < len) fail($sformatf("C2 hand %0d dl %0d: captured %0d < %0d", i, d, cap_q.size(), len));
            else for (int k = 0; k < len; k++)
                if (cap_q[k] !== want[k / (8 * d)]) begin
                    fail($sformatf("C2 hand %0d dl %0d: clock %0d line %b, expected %b",
                                   i, d, k, cap_q[k], want[k / (8 * d)]));
                    break;
                end
            repeat (4) @(posedge clk);
        end

        // ---------- C5: loopback with +-2 % skew ----------
        sel_player = 1'b0;
        for (int t = 0; t < 600; t++) begin
            logic [7:0] lc, by, exp_d;
            automatic int sk = (t % 3 == 0) ? 20000 : (t % 3 == 1) ? -20000 : 0;
            lc = {2'b00, $urandom_range(1, 0) ? 1'b1 : 1'b0, $urandom} & 8'h3F;
            by = $urandom;
            m_lcr = lc; m_dl = 16'($urandom_range(3, 1));
            dec_q.delete();
            drv.send(by, lc, m_dl, 0, sk, 2);
            exp_d = by & ((8'h1 << (5 + lc[1:0])) - 1);
            checks++;
            if (dec_q.size() != 1 || dec_q[0].d != exp_d || dec_q[0].pe || dec_q[0].fe ||
                (dec_q[0].bi && exp_d != 0))
                fail($sformatf("C5 lcr %02h dl %0d skew %0d byte %02h: got %0d chars d=%02h pe%0d fe%0d bi%0d",
                               lc, m_dl, sk, by, dec_q.size(), dec_q.size() ? dec_q[0].d : 8'hxx,
                               dec_q.size() ? dec_q[0].pe : 1'bx, dec_q.size() ? dec_q[0].fe : 1'bx,
                               dec_q.size() ? dec_q[0].bi : 1'bx));
        end

        $display("UART_VIP: %0d golden vectors, %0d monitor decodes, %0d checks", nvec, nmon, checks);
        if (errors == 0) $display("UART_VIP: PASS");
        else             $display("UART_VIP: FAIL %0d", errors);
        $finish;
    end
endmodule
