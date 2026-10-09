// =============================================================================
// spi_pin_mon.sv -- TB SPI bus monitor: decodes MOSI and MISO bytes from the pins.
// docs/PERIPHERAL_VERIFICATION.md §3. Written from the Simple SPI datasheet rev 0.1 §4.1 and
// the Motorola SPI convention it follows -- NOT from the RTL:
//   SCK idles at CPOL; a receiver latches on the LEADING edge when CPHA=0 and on the TRAILING
//   edge when CPHA=1, i.e. on the rising edge exactly when CPOL == CPHA; MSB first.
// Verified by tests/unit/periph_vip before use.
//
// `mode` = {CPOL, CPHA} comes from the test's declared INTENT, not from the DUT. Every 8 latch
// edges make one byte: `valid` pulses with mosi_b / miso_b. Bit counting restarts when `en`
// rises, and whenever the slave is deselected (`ss_n` = 1): like a real SPI slave, the monitor
// ignores SCK while not selected (tie ss_n to 0 for a bus without a select). The SCK period (clocks between consecutive latch edges inside a byte) is measured into
// per_min / per_max so the divider can be checked.
//
// Clocked by `clk` (the DUT SPI clock) in a static always block: the DUT changes SCK/MOSI on
// its rising edge, so on each rising edge this block sees the settled values of the previous
// cycle -- which is also what the DUT itself uses.
// =============================================================================

module spi_pin_mon (
    input  logic        clk,
    input  logic        en,
    input  logic [1:0]  mode,          // {CPOL, CPHA}
    input  logic        ss_n,          // slave select, active low
    input  logic        sck,
    input  logic        mosi,
    input  logic        miso,
    output logic        valid,
    output logic [7:0]  mosi_b,
    output logic [7:0]  miso_b,
    output int unsigned per_min,
    output int unsigned per_max
);
    logic       sck_q = 1'b0, en_q = 1'b0;
    logic [7:0] sh_o, sh_i;
    int unsigned nbit = 0, cyc = 0, last_latch = 0;
    initial begin valid = 1'b0; per_min = '1; per_max = 0; end

    wire latch_rise = (mode[1] == mode[0]);   // CPOL == CPHA -> latch on the rising edge

    always @(posedge clk) begin
        cyc   <= cyc + 1;
        valid <= 1'b0;
        en_q  <= en;
        sck_q <= sck;
        if ((en && !en_q) || ss_n) nbit <= 0;
        if (en && !ss_n && sck != sck_q && (sck == latch_rise)) begin   // a latch edge
            if (nbit != 0) begin
                if (cyc - last_latch < per_min) per_min <= cyc - last_latch;
                if (cyc - last_latch > per_max) per_max <= cyc - last_latch;
            end
            last_latch <= cyc;
            if (nbit == 7) begin
                mosi_b <= {sh_o[6:0], mosi};
                miso_b <= {sh_i[6:0], miso};
                valid  <= 1'b1;
                nbit   <= 0;
            end else begin
                sh_o <= {sh_o[6:0], mosi};
                sh_i <= {sh_i[6:0], miso};
                nbit <= nbit + 1;
            end
        end
    end
endmodule
