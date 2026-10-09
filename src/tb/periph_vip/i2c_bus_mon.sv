// =============================================================================
// i2c_bus_mon.sv -- TB I2C bus monitor (docs/PERIPHERAL_VERIFICATION.md §3, §6).
// Written from NXP UM10204 -- NOT from the RTL:
//   §3.1.4 START: SDA high->low while SCL high; STOP: SDA low->high while SCL high; a START
//          while the bus is busy is a repeated START (Sr)
//   §3.1.3 SDA is sampled while SCL is high (taken here on the SCL rising edge)
//   §3.1.5 8 data bits MSB first + 1 acknowledge bit; §3.1.6 ACK = SDA low on the 9th clock
// Verified by tests/unit/periph_vip before use.
//
// Oversamples SCL/SDA on `clk` (a static always block). Each event pulses ev_valid with
//   ev_kind 0 START, 1 Sr, 2 STOP, 3 BYTE (ev_byte, ev_ack: 1 = NACK)
// and ev_rd = 1 when the byte was sent by the SLAVE (a data byte after an address byte with
// R/W = 1), 0 when sent by the master. scl_hi_min / scl_lo_min / scl_per_min/max measure the
// SCL waveform (clocks) for the timing checks.
// =============================================================================
module i2c_bus_mon (
    input  logic        clk,
    input  logic        en,
    input  logic        scl,
    input  logic        sda,
    output logic        ev_valid,
    output logic [1:0]  ev_kind,
    output logic [7:0]  ev_byte,
    output logic        ev_ack,
    output logic        ev_rd,
    output int unsigned scl_per_min,
    output int unsigned scl_per_max
);
    logic scl_q = 1'b1, sda_q = 1'b1, busy = 1'b0, first = 1'b0, rd = 1'b0;
    logic [8:0] sh;
    int unsigned nbit = 0, cyc = 0, last_rise = 0;
    initial begin ev_valid = 1'b0; scl_per_min = '1; scl_per_max = 0; end

    always @(posedge clk) begin
        cyc      <= cyc + 1;
        ev_valid <= 1'b0;
        scl_q    <= scl;
        sda_q    <= sda;
        if (en) begin
            if (scl && scl_q && sda_q && !sda) begin              // START / Sr
                ev_valid <= 1'b1; ev_kind <= busy ? 2'd1 : 2'd0;
                busy <= 1'b1; nbit <= 0; first <= 1'b1;
            end else if (scl && scl_q && !sda_q && sda) begin     // STOP
                ev_valid <= 1'b1; ev_kind <= 2'd2;
                busy <= 1'b0; nbit <= 0;
            end else if (scl && !scl_q) begin                     // SCL rising: sample a bit
                if (last_rise != 0 && busy) begin
                    if (cyc - last_rise < scl_per_min) scl_per_min <= cyc - last_rise;
                    if (cyc - last_rise > scl_per_max) scl_per_max <= cyc - last_rise;
                end
                last_rise <= cyc;
                if (busy) begin
                    if (nbit == 8) begin                          // 9th bit = acknowledge
                        ev_valid <= 1'b1; ev_kind <= 2'd3;
                        ev_byte  <= sh[7:0]; ev_ack <= sda;
                        ev_rd    <= first ? 1'b0 : rd;
                        if (first) rd <= sh[0];                   // R/W bit of the address byte
                        first <= 1'b0;
                        nbit  <= 0;
                    end else begin
                        sh   <= {sh[7:0], sda};
                        nbit <= nbit + 1;
                    end
                end
            end
        end
    end
endmodule
