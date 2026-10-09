// =============================================================================
// i2c_slave_vip.sv -- TB I2C slave: a 256-byte EEPROM in the style of a 24C02
// (docs/PERIPHERAL_VERIFICATION.md §3, §6). Written from NXP UM10204 -- NOT from the RTL:
//   the slave changes SDA only while SCL is LOW (§3.1.3); it ACKs (pulls SDA low during the 9th
//   clock, §3.1.6) its own address and every byte written to it; when transmitting it releases
//   SDA after a NACK from the master (§3.1.6, master-receiver ends the read); START/Sr restart
//   the address phase, STOP returns to idle (§3.1.4, §3.1.10).
// Protocol (24C02 style): [S][ADR+W][ptr][data...][P] writes from ptr (ptr++ per byte, wraps);
// [S][ADR+R][...][P] reads from ptr; [S][ADR+W][ptr][Sr][ADR+R][...] = random read.
// Verified by tests/unit/periph_vip (golden master + cross-check with the OpenCores model).
//
// Oversamples SCL/SDA on `clk` (static always). `pull` = 1 drives SDA low (open drain).
// =============================================================================
module i2c_slave_vip #(
    parameter logic [6:0] ADDR = 7'h50
)(
    input  logic clk,
    input  logic scl,
    input  logic sda,
    output logic pull
);
    logic [7:0] mem [256];
    logic [7:0] ptr = 8'h00, sh, tx;
    logic       scl_q = 1'b1, sda_q = 1'b1;
    int         nbit = 0;
    typedef enum logic [2:0] { IDLE, ADR, PTR, WR, RD, IGNORE } st_e;
    st_e        st = IDLE;
    logic       ack_phase = 1'b0, is_rd = 1'b0;
    int unsigned n_wr = 0, n_rd = 0;
    initial begin pull = 1'b0; foreach (mem[i]) mem[i] = 8'(i ^ 8'h5A); end

    always @(posedge clk) begin
        scl_q <= scl;
        sda_q <= sda;
        if (scl && scl_q && sda_q && !sda) begin                // START / Sr
            st <= ADR; nbit <= 0; ack_phase <= 1'b0; pull <= 1'b0;
        end else if (scl && scl_q && !sda_q && sda) begin       // STOP
            st <= IDLE; pull <= 1'b0; ack_phase <= 1'b0;
        end else if (scl && !scl_q && st != IDLE && st != IGNORE) begin   // rising: sample
            if (ack_phase) begin
                if (st == RD && sda) st <= IGNORE;               // master NACK: stop sending
            end else begin
                sh   <= {sh[6:0], sda};
                nbit <= nbit + 1;
            end
        end else if (!scl && scl_q && st != IDLE && st != IGNORE) begin   // falling: drive
            if (ack_phase) begin                                 // end of the 9th clock
                ack_phase <= 1'b0;
                nbit      <= 0;
                if (st == RD) begin                              // next byte
                    tx   <= mem[ptr]; pull <= ~mem[ptr][7];
                    ptr  <= ptr + 8'd1; n_rd++;
                end else pull <= 1'b0;
            end else if (nbit == 8) begin                        // 8 bits done: ACK phase
                ack_phase <= 1'b1;
                case (st)
                    ADR: if (sh[7:1] == ADDR) begin
                             is_rd <= sh[0];
                             if (sh[0]) begin st <= RD; pull <= 1'b1; end   // ACK, then data
                             else       begin st <= PTR; pull <= 1'b1; end
                         end else begin st <= IGNORE; pull <= 1'b0; end
                    PTR: begin ptr <= sh; st <= WR; pull <= 1'b1; end
                    WR:  begin mem[ptr] <= sh; ptr <= ptr + 8'd1; n_wr++; pull <= 1'b1; end
                    RD:  pull <= 1'b0;                           // master acknowledges
                    default: ;
                endcase
            end else if (st == RD) begin
                pull <= ~tx[7 - nbit];
            end
        end
    end

    // first data byte of a read is loaded when the address ACK phase ends (falling edge above
    // handles subsequent ones); keep tx consistent for nbit == 0 of the first byte
endmodule
