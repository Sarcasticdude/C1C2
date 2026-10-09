// =============================================================================
// uart_pin_drv.sv -- TB UART transmitter that drives a DUT RX pin.
// docs/PERIPHERAL_VERIFICATION.md §3. Written from the UART16550 core spec rev 0.6
// (src/soc/uncore/uart/docs/UART_spec.pdf) -- NOT from the RTL:
//   §4.5 LCR: [1:0] word length 5..8, [2] stop bits (1; 1.5 for 5-bit words, else 2),
//             [3] parity enable, [4] even parity, [5] stick parity
//   §4.9      one bit = 16 * DL clocks of the UART's clock
//   bit order (NS16550A, which the spec claims compatibility with): start 0, data LSB
//   first, parity, stop 1; idle 1.
// Verified by tests/unit/periph_vip (golden vectors + hand vectors + mutations) before use.
//
// encode() builds the frame as HALF-bit symbols (so 1.5 stop bits are exact); play() puts
// edge k at round(k * H) clocks, H = 8*DL*(1 + skew) -- the skew accumulates over the frame
// instead of being rounded away per bit. The line changes on the FALLING edge of `clk`
// (the DUT UART's clock), so every rising-edge sampler sees a settled value.
//
// Inject codes: 0 none, 1 flip parity, 2 first stop bit 0 (framing error),
//               3 break (line 0 for the whole character + 1 bit).
// =============================================================================

module uart_pin_drv (
    input  logic clk,
    output logic line
);
    initial line = 1'b1;                     // idle (mark)

    int unsigned n_sent = 0;
    logic [7:0]  last_byte, last_lcr;
    logic [15:0] last_dl;

    // Half-bit symbols of one character, start bit first, stop bit(s) last.
    function automatic void encode(input logic [7:0] b, input logic [7:0] lcr, input int inject,
                                   ref bit q[$]);
        int unsigned nbits = 5 + lcr[1:0];
        int          ones  = 0;
        logic        par;
        q.delete();
        if (inject == 3) begin                                 // break
            repeat (2 * (1 + nbits + (lcr[3] ? 1 : 0)) + 4) q.push_back(1'b0);
            return;
        end
        q.push_back(1'b0); q.push_back(1'b0);                  // start
        for (int i = 0; i < nbits; i++) begin                  // data, LSB first
            q.push_back(b[i]); q.push_back(b[i]);
            ones += b[i];
        end
        if (lcr[3]) begin                                      // parity
            if (lcr[5]) par = ~lcr[4];                         // stick: bit4=1 -> 0, bit4=0 -> 1
            else        par = lcr[4] ? (ones % 2 == 1) : (ones % 2 == 0);
            if (inject == 1) par = ~par;
            q.push_back(par); q.push_back(par);
        end
        if (inject == 2) begin q.push_back(1'b0); q.push_back(1'b0); end   // first stop low
        else             begin q.push_back(1'b1); q.push_back(1'b1); end
        if (lcr[2]) begin                                      // extra stop: 0.5 or 1 bit
            q.push_back(1'b1);
            if (nbits != 5) q.push_back(1'b1);
        end
    endfunction

    task automatic play(ref bit q[$], input logic [15:0] dl, input int skew_ppm);
        real h = 8.0 * dl * (1.0 + skew_ppm / 1.0e6);
        int  t_prev = 0, t_next;
        @(negedge clk);                                        // align to a falling edge
        for (int k = 0; k < q.size(); k++) begin
            line   = q[k];
            t_next = $rtoi((k + 1) * h + 0.5);
            repeat (t_next - t_prev) @(negedge clk);
            t_prev = t_next;
        end
    endtask

    // Send one character, then `idle_bits` bit times of idle line.
    task automatic send(input logic [7:0] b, input logic [7:0] lcr, input logic [15:0] dl,
                        input int inject = 0, input int skew_ppm = 0, input int idle_bits = 1);
        bit q[$];
        last_lcr = lcr; last_dl = dl;
        encode(b, lcr, inject, q);
        repeat (2 * idle_bits) q.push_back(1'b1);
        play(q, dl, skew_ppm);
        n_sent++;
        last_byte = (inject == 3) ? 8'h00 : b;
    endtask
endmodule
