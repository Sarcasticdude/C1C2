// =============================================================================
// spi_miso_model.sv -- TB SPI slave data source for MISO.
// docs/PERIPHERAL_VERIFICATION.md §3. Written from the Simple SPI datasheet rev 0.1 §4.1 and
// the Motorola SPI convention -- NOT from the RTL:
//   a bit must be on the line before the edge the master latches on: with CPHA=0 the slave
//   presents bit 7 before the first (leading) edge and moves to the next bit on each trailing
//   edge; with CPHA=1 it moves to the next bit on each leading edge. MSB first.
// Verified by tests/unit/periph_vip before use.
//
//   loop = 1 : MISO is MOSI (a wire), so the master receives what it sends.
//   loop = 0 : MISO shifts out the bytes in tx_q (pushed by the scoreboard); 0xFF when empty.
// `en` rising, or the slave becoming selected (ss_n 1 -> 0), restarts at bit 7 of the next
// byte; while deselected the model ignores SCK, like a real SPI slave. Event-driven on SCK edges, so MISO changes
// right after the edge that launches a bit: half an SCK period before the latch edge.
// =============================================================================

module spi_miso_model (
    input  logic       en,
    input  logic       loop,
    input  logic [1:0] mode,            // {CPOL, CPHA}
    input  logic       ss_n,            // slave select, active low (tie 0 if there is none)
    input  logic       sck,
    input  logic       mosi,
    output logic       miso
);
    logic [7:0] tx_q[$];
    logic [7:0] cur = 8'hFF;
    int         k = 0;                  // bits launched of `cur`
    logic       pat;
    int unsigned n_bytes = 0;

    assign miso = loop ? mosi : pat;

    function automatic logic [7:0] next_byte();
        n_bytes++;
        return tx_q.size() ? tx_q.pop_front() : 8'hFF;
    endfunction

    // launch edge = the edge that is NOT the latch edge
    wire launch_rise = (mode[1] != mode[0]);

    initial begin
        pat = 1'b1;
        forever begin
            wait (en && !ss_n);
            if (loop) begin wait (!en || ss_n); continue; end
            cur = next_byte();
            k   = 0;
            if (mode[0] == 1'b0) begin pat = cur[7]; k = 1; end   // CPHA=0: bit 7 before the first edge
            while (en && !ss_n) begin
                @(sck or negedge en or posedge ss_n);
                if (!en || ss_n) break;
                if (sck == launch_rise) begin                     // a launch edge
                    if (k == 8) begin cur = next_byte(); k = 0; end
                    pat = cur[7 - k];
                    k++;
                end
            end
        end
    end
endmodule
