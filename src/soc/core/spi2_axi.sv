// =============================================================================
// spi2_axi.sv -- AXI4 slave front end for the OpenCores `simple_spi` core.
//
// WHY THIS EXISTS
//   SPI2 used to hang off the Wishbone side: AXI xbar -> axi2wb_bridge ->
//   wb_intercon -> simple_spi. That bridge is a PIPELINED Wishbone master: it
//   pulses STB for one cycle and then zeroes o_wb_data, because a pipelined
//   slave is expected to have captured it. simple_spi is a CLASSIC Wishbone
//   slave -- it asserts ACK one cycle later and commits ON that ACK cycle, by
//   which time the data is gone. Measured on silicon 2026-10-01: SPCR writes
//   never took effect, SPE stayed clear, and stage 0 spun in its SPSR poll
//   forever. See docs/SD_BOOT_SILICON_BLOCKER.md.
//
//   soc_top.sv carries an STB-hold adapter ("hw071") that tries to recreate the
//   hold generically for the shared bridge. It is Verilator-proven but does not
//   work on hardware. This module sidesteps the whole mismatch: a dedicated FSM
//   owns simple_spi's handshake, so STB/ADR/DAT/WE are held stable from assert
//   until ACK by construction. Nothing else shares the bus, so there is nothing
//   generic to get wrong.
//
//   CVA6 never hits this: it has no Wishbone at all and drives a native AXI4
//   SPI core. This is the same idea in portable RTL (no vendor IP, so the
//   PD_BUILD/ASIC path still works).
//
// ADDRESS MAP -- unchanged from the Wishbone version, so NO SOFTWARE CHANGES:
//   0x20000280 SPCR   0x20000284 SPSR   0x20000288 SPDR
//   0x2000028C SPER   0x20000290 SS
//   simple_spi takes a 3-bit register index; it comes from AXI addr[4:2],
//   exactly as soc_top previously wired wb_m2s_spi_adr[4:2].
//
// Single outstanding transaction, but AWLEN/ARLEN ARE HONOURED.
//
// They used to be ignored, with rlast tied high and exactly one W beat consumed.
// That is an AXI protocol violation the moment any master issues a burst here:
// the surplus W beats are never accepted, or the master waits for arlen+1 R
// beats and receives one. Either way the channel wedges and the initiating core
// stalls INSIDE the access -- PC pinned on a single instruction while the bus
// still answers other masters, which is exactly what the board showed after
// 12.6 MB of a kernel copy. No software guard can recover from that, because
// the core never leaves the load. Cheap to honour, so honour it.
//
// BURST READ (2026-10-01) -- 0x200002A0, read as a 64-bit word.
//   MEASURED throughput of the byte-at-a-time path on silicon: 580 core cycles
//   per byte, against 16 cycles of actual wire time at /2. Three MMIO accesses
//   per byte (write SPDR, poll SPSR, read SPDR) at ~190 cycles each, so ~36x of
//   the 40 minute payload copy was bus overhead rather than the SD link. The
//   same 40.5 MB at the wire limit is 67 s.
//
//   A read of any offset with addr[6:5] != 0 makes this FSM clock EIGHT bytes
//   itself and return them as one 64-bit word, first byte in [7:0]. That is one
//   AXI access per 8 bytes instead of 24, and the per-byte cost drops to about
//   the wire time.
//
//   Offsets >= 0x20 previously ALIASED onto the five real registers (addr[4:2]
//   wraps every 32 bytes). Nothing uses them: rom_stage0.S touches 0/4/8/12/16
//   and stage1.c touches 0/4/8/16, both verified. So the five registers behave
//   EXACTLY as before and stage 0 -- which lives in ROM and cannot be patched --
//   is unaffected. Burst is opt-in from stage 1, so if it misbehaves on silicon
//   the fallback is a 5 second card write, not another bitstream.
// =============================================================================

module spi2_axi #(
    parameter int unsigned ID_WIDTH = 6        // AxiIdWidthSlaves = 4 + $clog2(NoMasters)
)(
    input  logic                 clk,
    input  logic                 rst,          // active high

    // ---- AXI4 slave ----
    input  logic                 awvalid,
    output logic                 awready,
    input  logic [31:0]          awaddr,
    input  logic [ID_WIDTH-1:0]  awid,
    input  logic [7:0]           awlen,
    input  logic [1:0]           awburst,

    input  logic                 wvalid,
    output logic                 wready,
    input  logic [63:0]          wdata,
    input  logic [7:0]           wstrb,
    input  logic                 wlast,

    output logic                 bvalid,
    input  logic                 bready,
    output logic [1:0]           bresp,
    output logic [ID_WIDTH-1:0]  bid,

    input  logic                 arvalid,
    output logic                 arready,
    input  logic [31:0]          araddr,
    input  logic [ID_WIDTH-1:0]  arid,
    input  logic [7:0]           arlen,
    input  logic [1:0]           arburst,

    output logic                 rvalid,
    input  logic                 rready,
    output logic [63:0]          rdata,
    output logic [ID_WIDTH-1:0]  rid,
    output logic                 rlast,
    output logic [1:0]           rresp,

    // ---- classic Wishbone master, to simple_spi ----
    output logic [2:0]           wb_adr,
    output logic [7:0]           wb_dat_o,
    input  logic [7:0]           wb_dat_i,
    output logic                 wb_we,
    output logic                 wb_cyc,
    output logic                 wb_stb,
    input  logic                 wb_ack
);

    typedef enum logic [3:0] {
        S_IDLE,
        S_WR_WAIT_W,   // AW taken, waiting for the W beat
        S_WR_ACCESS,   // driving the WB write, holding until ACK
        S_WR_RESP,     // B channel
        S_RD_ACCESS,   // driving the WB read, holding until ACK
        S_RD_RESP,     // R channel
        // ---- burst read: 8 SPI bytes per single AXI read (see BURST below) ----
        S_BST_SYNC,    // poll SPSR until RFEMPTY=1  (the stale-byte guard)
        S_BST_WRITE,   // write SPDR = 0xFF to clock a byte in
        S_BST_POLL,    // poll SPSR until RFEMPTY=0  (byte has arrived)
        S_BST_READ     // read SPDR, shift into the accumulator
    } state_e;

    state_e state;

    logic [2:0]          reg_idx;
    logic [7:0]          wr_byte;
    logic [7:0]          rd_byte;
    logic [ID_WIDTH-1:0] id_q;
    logic [7:0]          len_q;      // AWLEN/ARLEN of the access in flight
    logic [7:0]          beat;       // beats completed

    // ---- burst state ----
    logic [63:0]         bst_acc;    // assembled result, byte 0 ends up in [7:0]
    logic [2:0]          bst_cnt;    // 0..7
    logic                bst_mode;   // this read is a burst
    logic [15:0]         bst_to;     // watchdog, see below
    logic                wr_discard; // write aimed at the burst window: swallow it

    // A 32-bit store to a 64-bit bus lands in the lane group selected by
    // addr[2]; a byte store lands in one lane. Picking the LOWEST ASSERTED
    // wstrb lane handles sb/sh/sw/sd uniformly, with no width assumptions.
    function automatic logic [7:0] pick_byte(input logic [63:0] d, input logic [7:0] s);
        if      (s[0]) return d[7:0];
        else if (s[1]) return d[15:8];
        else if (s[2]) return d[23:16];
        else if (s[3]) return d[31:24];
        else if (s[4]) return d[39:32];
        else if (s[5]) return d[47:40];
        else if (s[6]) return d[55:48];
        else if (s[7]) return d[63:56];
        else           return d[7:0];          // no strobe set: harmless default
    endfunction

    // Read data is REPLICATED across all eight lanes. simple_spi returns one
    // byte; replicating it means a load of any width at any offset within the
    // register sees the correct value in its low byte, which is what both
    // rom_stage0.S (lw + andi 0xff) and stage1.c ((uint8_t)SPDR) rely on.
    assign rdata = bst_mode ? bst_acc : {8{rd_byte}};

    assign awready = (state == S_IDLE);
    assign wready  = (state == S_WR_WAIT_W);
    assign bvalid  = (state == S_WR_RESP);
    assign bresp   = 2'b00;
    assign bid     = id_q;

    assign arready = (state == S_IDLE) && !awvalid;   // writes win a tie
    assign rvalid  = (state == S_RD_RESP);
    assign rresp   = 2'b00;
    assign rlast   = (beat == len_q);                 // honour ARLEN
    assign rid     = id_q;

    // CYC and STB are asserted together and HELD until ACK -- this is the whole
    // point of the module. ADR/DAT/WE are registered, so they cannot move either.
    wire acc_sync  = (state == S_BST_SYNC);
    wire acc_bwr   = (state == S_BST_WRITE);
    wire acc_bpoll = (state == S_BST_POLL);
    wire acc_brd   = (state == S_BST_READ);
    wire bst_busy  = acc_sync | acc_bwr | acc_bpoll | acc_brd;

    assign wb_cyc   = (state == S_WR_ACCESS) || (state == S_RD_ACCESS) || bst_busy;
    assign wb_stb   = wb_cyc;
    assign wb_we    = (state == S_WR_ACCESS) || acc_bwr;
    // SPSR = index 1, SPDR = index 2 (simple_spi register map).
    assign wb_adr   = (acc_sync || acc_bpoll) ? 3'd1 :
                      (acc_bwr  || acc_brd)   ? 3'd2 : reg_idx;
    assign wb_dat_o = acc_bwr ? 8'hFF : wr_byte;

    always_ff @(posedge clk) begin
        if (rst) begin
            state      <= S_IDLE;
            reg_idx    <= '0;
            wr_byte    <= '0;
            rd_byte    <= '0;
            id_q       <= '0;
            len_q      <= '0;
            beat       <= '0;
            bst_acc    <= '0;
            bst_cnt    <= '0;
            bst_mode   <= 1'b0;
            bst_to     <= '0;
            wr_discard <= 1'b0;
        end else begin
            // Watchdog. A burst drives the AXI R channel, so a card that never
            // answers would wedge the FSM, and with it the core's uncached load
            // -- unrecoverable without a reset. Count cycles while a burst is
            // active; 65536 cycles is 6.5 ms at 10.15625 MHz, against 16 cycles
            // of wire time per byte at /2 and 256 at /32, so it cannot fire in
            // normal operation.
            if (bst_busy) bst_to <= bst_to + 16'd1;
            else          bst_to <= '0;

            case (state)
                S_IDLE: begin
                    beat <= '0;
                    if (awvalid) begin
                        len_q <= awlen;
                        reg_idx    <= awaddr[4:2];
                        id_q       <= awid;
                        // A write aimed at the burst window would otherwise
                        // alias onto SPCR (offset 0x20 -> addr[4:2]=0). Swallow
                        // it and answer OKAY instead of corrupting the control
                        // register. No software writes there; this is a guard.
                        wr_discard <= |awaddr[6:5];
                        state      <= S_WR_WAIT_W;
                    end else if (arvalid) begin
                        len_q <= arlen;
                        reg_idx <= araddr[4:2];
                        id_q    <= arid;
                        if (|araddr[6:5]) begin
                            bst_mode <= 1'b1;
                            bst_cnt  <= '0;
                            bst_acc  <= '0;
                            state    <= S_BST_SYNC;
                        end else begin
                            bst_mode <= 1'b0;
                            state    <= S_RD_ACCESS;
                        end
                    end
                end

                S_WR_WAIT_W: begin
                    if (wvalid) begin
                        if (beat == '0) wr_byte <= pick_byte(wdata, wstrb);
                        if (wlast) state <= wr_discard ? S_WR_RESP : S_WR_ACCESS;
                        else       beat  <= beat + 8'd1;
                    end
                end

                S_WR_ACCESS: if (wb_ack) state <= S_WR_RESP;

                S_WR_RESP:   if (bready) state <= S_IDLE;

                S_RD_ACCESS: if (wb_ack) begin
                    rd_byte <= wb_dat_i;       // sampled ON the ACK cycle, as a
                    state   <= S_RD_RESP;      // classic WB slave requires
                end

                S_RD_RESP:   if (rready) begin
                    if (beat == len_q) begin
                        bst_mode <= 1'b0;
                        state    <= S_IDLE;
                    end else begin
                        // More beats requested: fetch fresh data for each.
                        beat    <= beat + 8'd1;
                        bst_cnt <= '0;
                        bst_acc <= '0;
                        state   <= bst_mode ? S_BST_SYNC : S_RD_ACCESS;
                    end
                end

                // ---- burst: 8 bytes per AXI read ----
                // SYNC FIRST, and this is the whole reason the burst is safe.
                // simple_spi pops the RX FIFO with rfre = wb_acc & adr==2 &
                // ack_o & ~we_i -- on the ACK CYCLE -- and fifo4's read pointer
                // only advances on the next edge. So RFEMPTY still reads 0 for
                // one cycle after the previous byte was taken. Software never
                // sees that window because ~190 core cycles separate its MMIO
                // accesses; this FSM would poll on the very next cycle, latch
                // the stale byte, and corrupt exactly one byte in eight -- which
                // still parses a GPT and still "boots". Waiting for RFEMPTY=1
                // before each write closes it.
                S_BST_SYNC: if (&bst_to) begin
                    bst_acc <= {64{1'b1}};     // watchdog: idle MISO pattern
                    state   <= S_RD_RESP;
                end else if (wb_ack && wb_dat_i[0]) begin
                    state <= S_BST_WRITE;      // RFEMPTY=1: FIFO truly empty
                end

                S_BST_WRITE: if (wb_ack) state <= S_BST_POLL;

                S_BST_POLL: if (&bst_to) begin
                    bst_acc <= {64{1'b1}};
                    state   <= S_RD_RESP;
                end else if (wb_ack && !wb_dat_i[0]) begin
                    state <= S_BST_READ;       // RFEMPTY=0: a byte has landed
                end

                // Shift right so the FIRST byte received ends at [7:0]. A 64-bit
                // load then stores bytes to memory in arrival order.
                S_BST_READ: if (wb_ack) begin
                    bst_acc <= {wb_dat_i, bst_acc[63:8]};
                    if (bst_cnt == 3'd7) state <= S_RD_RESP;
                    else begin
                        bst_cnt <= bst_cnt + 3'd1;
                        state   <= S_BST_SYNC;
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule
