// =============================================================================
// gpio_pin_chk.sv -- BUS vs PIN checker for gpio_top (docs/PERIPHERAL_VERIFICATION.md §7).
//
// gpio_top.sv is an in-house rewrite; its map differs from the OpenCores GPIO spec rev 1.1 in
// the repo (finding F7). The checks here are the behaviour BOTH agree on:
//   * RGPIO_OUT drives the output pins: after an APB write to OUT (+0x04) the pins o_gpio[i]
//     for every GPIO-owned bit i (bits 15..31, and bits 0..14 whose io_sel bit is 0) equal the
//     written bits within LAT clocks, and they never change without such a write;
//   * RGPIO_OE (+0x08) appears on en_gpio for the same bits (the in-house block passes it through
//     with OE = 1 meaning output; the spec's meaning of OE = 1 is also "output enabled");
//   * RGPIO_IN (+0x00): an APB read returns the input pins as they were 2..LAT clocks earlier
//     (the two-flop synchroniser), for every GPIO-owned bit.
// Byte strobes are honoured (GPIO is a 32-bit slave with byte enables). Expected values are
// built from the BUS transfers, not from the RTL registers. Enabled by +gpio_check; prints
// from `final`:   [SB] GPIO writes=N reads=N pin_changes=N mismatch=M PASS|FAIL
// =============================================================================
module gpio_pin_chk #(
    parameter logic [31:0] GPIO_BASE = 32'h2000_0100,
    parameter int          LAT       = 6
)(
    input logic        clk,
    input logic        psel, penable, pready, pslverr, pwrite,
    input logic [31:0] paddr, pwdata, prdata,
    input logic [3:0]  pstrb,
    input logic [31:0] o_gpio, en_gpio, i_gpio
);
    bit on = 0;
    initial on = $test$plusargs("gpio_check");

    logic [31:0] out_m = '0, oe_m = '1, iosel_m = 32'h0000_7FFF;   // reset values (gpio_top)
    logic [31:0] hist [8];
    int n_wr = 0, n_rd = 0, n_chg = 0, n_bad = 0, settle = 0;
    logic [31:0] o_prev = '0, en_prev = '0;

    function automatic logic [31:0] owned();
        return ~iosel_m | 32'hFFFF_8000;            // io_sel only covers bits 0..14
    endfunction
    function automatic logic [31:0] merge(logic [31:0] old, logic [31:0] d, logic [3:0] s);
        for (int b = 0; b < 4; b++) if (s[b]) old[8*b +: 8] = d[8*b +: 8];
        return old;
    endfunction
    function automatic void bad(string m);
        n_bad++;
        if (n_bad <= 10) $display("[SB] GPIO ERROR t=%0t: %s", $time, m);
    endfunction

    always @(posedge clk) if (on) begin
        for (int k = 7; k > 0; k--) hist[k] <= hist[k - 1];
        hist[0] <= i_gpio;
        if (settle > 0) settle <= settle - 1;
        // A slave may commit a write at any point of the access phase (APB: PWDATA is stable from
        // SETUP to PREADY; gpio_top commits on its first STB cycle, before its ACK). So no pin
        // check while a write to OUT / OE / io_sel is in flight, and for LAT clocks after it.
        if (psel && pwrite && (paddr & 32'hFFFF_FF00) == GPIO_BASE &&
            (paddr[7:0] == 8'h04 || paddr[7:0] == 8'h08 || paddr[7:0] == 8'h0C))
            settle <= LAT;
        // BUS
        if (psel && penable && pready && !pslverr && (paddr & 32'hFFFF_FF00) == GPIO_BASE) begin
            if (pwrite) begin
                case (paddr[7:0])
                    8'h04: begin out_m <= merge(out_m, pwdata, pstrb); n_wr++; settle <= LAT; end
                    8'h08: begin oe_m  <= merge(oe_m,  pwdata, pstrb); n_wr++; settle <= LAT; end
                    8'h0C: begin iosel_m <= merge(iosel_m, pwdata, pstrb); settle <= LAT; end
                    default: ;
                endcase
            end else if (paddr[7:0] == 8'h00) begin
                automatic logic [31:0] m = owned();
                automatic bit ok = 0;
                for (int k = 1; k < LAT && k < 8; k++)
                    if (((prdata ^ hist[k]) & m) == 0) ok = 1;
                n_rd++;
                if (!ok) bad($sformatf("IN read 0x%08h, pins (owned bits 0x%08h) were 0x%08h..0x%08h",
                                       prdata, m, hist[1], hist[LAT - 1]));
            end
        end
        // PIN
        o_prev  <= o_gpio;
        en_prev <= en_gpio;
        if (((o_gpio ^ o_prev) & owned()) != 0) n_chg++;
        if (settle == 0) begin
            automatic logic [31:0] m = owned();
            if (((o_gpio ^ out_m) & m) != 0)
                bad($sformatf("pins o_gpio 0x%08h, RGPIO_OUT (from the bus) 0x%08h, owned 0x%08h", o_gpio, out_m, m));
            if (((en_gpio ^ oe_m) & m) != 0)
                bad($sformatf("pins en_gpio 0x%08h, RGPIO_OE (from the bus) 0x%08h, owned 0x%08h", en_gpio, oe_m, m));
        end
    end

    final if (on)
        $display("[SB] GPIO writes=%0d reads=%0d pin_changes=%0d mismatch=%0d %s",
                 n_wr, n_rd, n_chg, n_bad, (n_bad == 0 && n_wr > 0) ? "PASS" : "FAIL");
endmodule
