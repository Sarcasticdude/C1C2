// =============================================================================
// tb_periph_sb.sv -- verifies the scoreboard (periph_sb.sv) itself: does it PASS a correct
// run and FAIL every kind of corruption? (docs/PERIPHERAL_VERIFICATION.md §8a.)
//
// A fake UART2 sits on a scripted APB bus:
//   TX: every APB THR write is sent on uart2_tx by an (already verified) uart_pin_drv
//   RX: uart2_rx (driven by the scoreboard) is decoded by an (already verified) uart_pin_mon
//       and returned on APB RBR reads
// +scenario=N picks the corruption; the expected verdict per scenario is in run.sh.
//   1 clean                       -> PASS PASS
//   2 BUS TX byte wrong           -> FAIL (TX)
//   3 PIN TX byte wrong           -> FAIL (TX)
//   4 one TX character missing    -> FAIL (TX)
//   5 TX pin character with PE    -> FAIL (TX)
//   6 RX byte read wrong on APB   -> FAIL (RX)
//   7 DLL writes with DLAB=1 interleaved, RX break expected as 0x00 -> PASS PASS
//   8 SCR written with 0x5A (not the go code): RX never starts      -> FAIL (RX: pin=0)
// =============================================================================
module tb_periph_sb;
    logic clk = 0;
    always #5 clk = ~clk;

    logic psel = 0, penable = 0, pready, pslverr = 0, pwrite = 0;
    logic [31:0] paddr = 0, pwdata = 0, prdata = 0;
    logic [3:0]  pstrb = 0;
    logic uart1_tx = 1, uart2_tx, uart1_rx, uart2_rx, fw, fr;
    assign pready = 1'b1;

    periph_sb sb (.clk, .psel, .penable, .pready, .pslverr, .pwrite, .paddr, .pwdata, .prdata,
                  .pstrb, .uart1_tx, .uart2_tx, .uart1_rx, .uart2_rx,
                  .spif_sck(f_sck), .spif_mosi(f_mosi), .spif_ss_n(1'b0), .spi2_sck(1'b0),
                  .spi2_mosi(1'b0), .spi2_miso(1'b0), .spi2_ss_n(1'b1), .spif_miso(f_miso),
                  .i2c_scl(i_scl), .i2c_sda(i_sda), .i2c_sda_pull(i_pull),
                  .fault_apbw_now(fw), .fault_apbr_now(fr), .fault_bit());

    // fake UART2 pins
    uart_pin_drv fake_tx (.clk(clk), .line(uart2_tx));
    logic rv, rpe, rfe, rbi; logic [7:0] rd;
    uart_pin_mon fake_rx (.clk(clk), .en(1'b1), .line(uart2_rx), .lcr(8'h1B), .dl(16'd1),
                          .valid(rv), .data(rd), .pe(rpe), .fe(rfe), .bi(rbi));
    logic [7:0] rxq[$];
    always @(posedge clk) if (rv) rxq.push_back(rd);

    int scen = 1;
    // fake I2C master (UM10204 bit-bang), open-drain with the scoreboard's slaves
    logic m_scl = 1, m_sda = 1; wire i_pull;
    wire  i_scl = m_scl, i_sda = m_sda & ~i_pull;
    task automatic iq(); repeat (4) @(negedge clk); endtask
    task automatic i_start(); if (!m_scl) begin m_sda = 1; iq(); m_scl = 1; iq(); end
                              m_sda = 0; iq(); m_scl = 0; iq(); endtask
    task automatic i_stop();  m_sda = 0; iq(); m_scl = 1; iq(); m_sda = 1; iq(); iq(); endtask
    task automatic i_wbit(input logic b); m_sda = b; iq(); m_scl = 1; iq(); iq(); m_scl = 0; iq(); endtask
    task automatic i_rbit(output logic b); m_sda = 1; iq(); m_scl = 1; iq(); b = i_sda; iq(); m_scl = 0; iq(); endtask
    task automatic i_write(input logic [7:0] b); logic a; for (int i = 7; i >= 0; i--) i_wbit(b[i]); i_rbit(a); endtask
    task automatic i_read(input logic nack, output logic [7:0] b);
        logic x; for (int i = 7; i >= 0; i--) begin i_rbit(x); b[i] = x; end i_wbit(nack); endtask
    // fake SPI master on the SPI-flash pins: mode 0, MSB first, half period = `half` clocks
    logic f_sck = 0, f_mosi = 0, f_miso;
    task automatic spi_byte(input logic [7:0] b, input int half, input int flip_bit,
                            output logic [7:0] rx);
        @(negedge clk);
        for (int i = 7; i >= 0; i--) begin
            f_mosi = b[i] ^ (i == flip_bit);              // period = exactly 2*half clocks
            repeat (half) @(negedge clk);
            f_sck = 1; rx[i] = f_miso;                   // leading (latch) edge
            repeat (half) @(negedge clk);
            f_sck = 0;
        end
    endtask
    localparam logic [31:0] U2 = 32'h2000_0080;

    task automatic apb(input logic wr, input logic [31:0] a, input logic [31:0] d,
                       output logic [31:0] q);
        @(negedge clk); psel = 1; penable = 0; pwrite = wr; paddr = a; pwdata = d; pstrb = 4'hF;
        if (!wr) prdata = d;
        @(negedge clk); penable = 1;
        @(negedge clk); psel = 0; penable = 0; q = prdata;
    endtask

    logic [7:0] tx_bytes [4] = '{8'h48, 8'h69, 8'h21, 8'h0A};
    initial begin
        logic [31:0] q;
        void'($value$plusargs("scenario=%d", scen));
        repeat (5) @(posedge clk);
        if (scen == 7) begin
            apb(1, U2 + 32'h0C, 32'h9B, q);       // LCR DLAB=1 (8E1 + DLAB)
            apb(1, U2 + 32'h00, 32'h01, q);       // DLL -- must NOT count as THR
            apb(1, U2 + 32'h04, 32'h00, q);       // DLM
            apb(1, U2 + 32'h0C, 32'h1B, q);       // DLAB=0
        end
        if (scen >= 14) begin                          // I2C (sb_unit_i2c.sbi): write 3C @05, read it back
            logic [7:0] rb;
            // write: S A0 05 3C P   -- TXR gets the same bytes (scenario 15: wire byte differs)
            apb(1, 32'h2000_030C, 32'hA0, q); apb(1, 32'h2000_030C, 32'h05, q); apb(1, 32'h2000_030C, 32'h3C, q);
            i_start(); i_write(8'hA0); i_write(8'h05); i_write((scen == 15) ? 8'h3D : 8'h3C); i_stop();
            // random read: S A0 05 Sr A1 [rd] P
            apb(1, 32'h2000_030C, 32'hA0, q); apb(1, 32'h2000_030C, 32'h05, q); apb(1, 32'h2000_030C, 32'hA1, q);
            i_start(); i_write(8'hA0); i_write(8'h05); i_start(); i_write(8'hA1); i_read(1, rb); i_stop();
            apb(0, 32'h2000_030C, {24'h0, rb}, q);   // RXR read returns what came over the wire
            repeat (10) @(posedge clk);
            $finish;
        end
        if (scen >= 11) begin                          // SPI-flash (sb_unit_spi.sbi): mode 0, period 4
            logic [7:0] spi_tx [3] = '{8'hA5, 8'h3C, 8'h81};
            foreach (spi_tx[k]) begin
                automatic logic [7:0] r;
                apb(1, 32'h2000_0208, {24'h0, spi_tx[k]}, q);
                spi_byte(spi_tx[k], (scen == 13) ? 3 : 2, (scen == 12 && k == 1) ? 4 : -1, r);
                apb(0, 32'h2000_0208, {24'h0, r}, q);
            end
            repeat (10) @(posedge clk);
            $finish;
        end
        if (scen >= 9) begin                           // chunked RX (sb_unit_chunk.sbi)
            int got1;
            apb(1, U2 + 32'h00, 32'h48, q);
            fake_tx.send(8'h48, 8'h1B, 16'd1, 0, 0, 1);
            apb(1, U2 + 32'h1C, 32'hA5, q);           // go #1: bytes 11, 22 only
            repeat (3000) @(posedge clk);
            got1 = rxq.size();
            if (got1 != 2) $display("[SB-UNIT] chunk: %0d bytes before the 2nd go, expected 2", got1);
            if (scen == 9) apb(1, U2 + 32'h1C, 32'hA5, q);   // go #2: bytes 33, 44
            repeat (3000) @(posedge clk);
            while (rxq.size()) begin
                automatic logic [7:0] v = rxq.pop_front();
                apb(0, U2 + 32'h00, {24'h0, v}, q);
            end
            repeat (10) @(posedge clk);
            $finish;
        end
        // ---- TX: 4 characters ----
        foreach (tx_bytes[k]) begin
            automatic logic [7:0] busb = tx_bytes[k], pinb = tx_bytes[k];
            if (scen == 4 && k == 2) continue;
            if (scen == 2 && k == 1) busb ^= 8'h04;
            if (scen == 3 && k == 3) pinb ^= 8'h80;
            apb(1, U2 + 32'h00, {24'h0, busb}, q);
            fake_tx.send(pinb, 8'h1B, 16'd1, (scen == 5 && k == 0) ? 1 : 0, 0, 1);
        end
        // ---- RX: go, then read back what arrives ----
        apb(1, U2 + 32'h1C, (scen == 8) ? 32'h5A : 32'hA5, q);
        repeat (3000) @(posedge clk);
        while (rxq.size()) begin
            automatic logic [7:0] v = rxq.pop_front();
            if (scen == 6 && v == 8'h55) v = 8'h54;
            apb(0, U2 + 32'h00, {24'h0, v}, q);
        end
        repeat (10) @(posedge clk);
        $finish;
    end
endmodule
