// =============================================================================
// sd_spi_check.sv -- S4 (docs/PERIPHERAL_VERIFICATION.md §5): during the SD boot, every byte the
// SD card puts on MISO must reach software, in order, through the APB bus.
//
//   PIN  spi_pin_mon on the SPI2 pins, mode 0 (SD cards use SPI mode 0 -- SD Physical Layer
//        spec, SPI mode; declared here, not read from the DUT)
//   BUS  APB reads of SPI2: SPDR (+0x08) -> 1 byte; the burst window (+0x20 low word, +0x24
//        high word, apb_spi_burst.sv) -> 4 bytes each, first byte in [7:0]
// Every MISO byte is popped by software exactly once (stage 0 / stage 1 read SPDR after every
// transfer, and the burst returns all 8), so the two sequences must be identical.
// Enabled with +sd_spi_check; prints from `final`:
//   [SB] SPI2-SD RX pin=N bus=N mismatch=M PASS|FAIL
// =============================================================================
module sd_spi_check #(
    parameter logic [31:0] SPI2_BASE = 32'h2000_0280
)(
    input logic        clk,
    input logic        psel, penable, pready, pslverr, pwrite,
    input logic [31:0] paddr, prdata,
    input logic        sck, mosi, miso, cs_n
);
    bit on = 0;
    int fd = 0;
    initial begin
        on = $test$plusargs("sd_spi_check");
        if (on) fd = $fopen("sd_spi_check.log", "w");
    end

    logic       v;
    logic [7:0] mo, mi;
    int unsigned pmin, pmax;
    // NOT framed by CS: stage 1's cs_release() clocks one byte AFTER raising CS (SD practice: 8
    // clocks with CS high) and software reads it too, so every clocked byte must count. SCK only
    // toggles during whole-byte transfers, so counting 8 latch edges from reset stays aligned.
    spi_pin_mon mon (.clk(clk), .en(on), .mode(2'b00), .ss_n(1'b0), .sck(sck), .mosi(mosi),
                     .miso(miso), .valid(v), .mosi_b(mo), .miso_b(mi), .per_min(pmin), .per_max(pmax));

    logic [7:0] pin_q[$], bus_q[$];
    int n_cmp = 0, n_bad = 0, first_bad = -1;

    function automatic void cmp();
        while (pin_q.size() && bus_q.size()) begin
            automatic logic [7:0] a = pin_q.pop_front(), b = bus_q.pop_front();
            if (a != b) begin
                n_bad++;
                if (first_bad < 0) first_bad = n_cmp;
                if (n_bad <= 10) $display("[SB] SPI2-SD byte %0d: pin 0x%02h bus 0x%02h", n_cmp, a, b);
            end
            n_cmp++;
        end
    endfunction

    always @(posedge clk) if (on) begin
        if (v) begin
            pin_q.push_back(mi);
            if (fd) $fdisplay(fd, "t=%0t PIN mosi=0x%02h miso=0x%02h", $time, mo, mi);
        end
        if (psel && penable && pready && !pslverr && !pwrite &&
            (paddr & 32'hFFFF_FF80) == SPI2_BASE) begin
            case (paddr[6:0])
                7'h08: begin bus_q.push_back(prdata[7:0]);
                             if (fd) $fdisplay(fd, "t=%0t BUS spdr 0x%02h", $time, prdata[7:0]); end
                7'h20, 7'h24: begin
                    for (int k = 0; k < 4; k++) bus_q.push_back(prdata[8*k +: 8]);
                    if (fd) $fdisplay(fd, "t=%0t BUS burst+%02h 0x%08h", $time, paddr[6:0], prdata);
                end
                default: ;
            endcase
        end
        cmp();
    end

    final if (on) begin
        cmp();
        $display("[SB] SPI2-SD RX pin=%0d bus=%0d compared=%0d unmatched_pin=%0d unmatched_bus=%0d mismatch=%0d %s",
                 n_cmp + pin_q.size(), n_cmp + bus_q.size(), n_cmp, pin_q.size(), bus_q.size(), n_bad,
                 (n_bad == 0 && n_cmp > 0) ? "PASS" : "FAIL");
        if (fd) $fclose(fd);
    end
endmodule
