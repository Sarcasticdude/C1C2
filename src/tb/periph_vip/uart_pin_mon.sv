// =============================================================================
// uart_pin_mon.sv -- TB UART receiver that decodes a DUT TX pin.
// docs/PERIPHERAL_VERIFICATION.md §3. Written from the UART16550 core spec rev 0.6 -- NOT
// from the RTL:
//   §4.5 LCR  word length, parity (even/odd/stick); "the receiver always checks the first
//             stop bit only"
//   §4.7 LSR  FE = first stop bit not 1; BI = line held 0 for a whole character
//             (start + data + parity + stop), which delivers one 0x00 character, after which
//             the receiver "waits for a valid start bit" (line must return to 1 first)
//   §4.9      one bit = 16 * DL clocks; sampling "in the perceived middle of the bit time"
// Verified by tests/unit/periph_vip before use.
//
// lcr/dl come from the test's declared INTENT, not from the DUT (see §2.1). `en` gates
// decoding. Each decoded character pulses `valid` for one clk with data/pe/fe/bi.
// =============================================================================

module uart_pin_mon (
    input  logic        clk,
    input  logic        en,
    input  logic        line,
    input  logic [7:0]  lcr,
    input  logic [15:0] dl,
    output logic        valid,
    output logic [7:0]  data,
    output logic        pe,
    output logic        fe,
    output logic        bi
);
    initial begin valid = 1'b0; data = '0; pe = 1'b0; fe = 1'b0; bi = 1'b0; end

    int unsigned n_rx = 0;

    task automatic wait_clk(input int unsigned n);
        repeat (n) @(posedge clk);
    endtask

    initial begin : rx
        logic        prev, s, all_zero;
        logic [7:0]  d;
        logic        par_got, par_exp, stop;
        int unsigned nbits, bitc;
        int          ones;
        prev = 1'b1;
        forever begin
            @(posedge clk);
            valid <= 1'b0;
            if (!en) begin prev = 1'b1; continue; end
            if (!(prev == 1'b1 && line == 1'b0)) begin prev = line; continue; end
            // falling edge: candidate start bit. Sample its middle.
            bitc  = 16 * dl;
            nbits = 5 + lcr[1:0];
            wait_clk(bitc / 2 - 1);
            if (line != 1'b0) begin prev = line; continue; end   // glitch, not a start bit
            all_zero = 1'b1;
            d = '0; ones = 0;
            for (int i = 0; i < nbits; i++) begin
                wait_clk(bitc);
                s = line; d[i] = s; ones += s;
                if (s) all_zero = 1'b0;
            end
            par_got = 1'b0; par_exp = 1'b0;
            if (lcr[3]) begin
                wait_clk(bitc);
                par_got = line;
                if (par_got) all_zero = 1'b0;
                if (lcr[5]) par_exp = ~lcr[4];
                else        par_exp = lcr[4] ? (ones % 2 == 1) : (ones % 2 == 0);
            end
            wait_clk(bitc);
            stop = line;                                         // first stop bit only
            if (stop) all_zero = 1'b0;
            data  <= all_zero ? 8'h00 : d;
            pe    <= lcr[3] && !all_zero && (par_got != par_exp);
            fe    <= !stop;
            bi    <= all_zero;
            valid <= 1'b1;
            n_rx++;
            @(posedge clk);
            valid <= 1'b0;                                       // one-clock pulse
            // after a framing error / break, wait for the line to return high (spec §4.7)
            if (!stop) begin
                while (line == 1'b0) @(posedge clk);
            end
            prev = line;
        end
    end
endmodule
