// =============================================================================
// uart_axi.sv -- AXI4 slave front end for the OpenCores `uart_top` (16550).
//
// WHY THIS EXISTS
//   MEASURED on silicon 2026-10-01: every Wishbone write to UART1 reaches the
//   register but carries ZERO DATA. LCR holds its reset value 0x03, and writing
//   0x83 leaves it reading 0x00 -- the write-enable fired, the data did not
//   arrive. Reads are perfect throughout (IIR=c1, LCR=03, LSR=60 all read back
//   correctly), and MCR (addr[2]=0) behaves the same as LCR (addr[2]=1), so it
//   is neither a read fault nor the byte-lane swizzle.
//
//   That is the hw071 signature: the axi2wb bridge is a PIPELINED Wishbone
//   master that pulses STB for one cycle and then zeroes o_wb_data, while
//   uart_top is a CLASSIC slave that commits a cycle later. soc_top.sv carries a
//   generic STB-hold adapter for the shared bridge which IS wired to this path
//   (soc_top.sv: wb_m2s_io_dat = bridge_wb_data_eff) and which Verilator says
//   works -- but silicon disagrees, exactly as it did for SPI2.
//
//   SPI2 was cured by giving it its own AXI front end (spi2_axi.sv), and that
//   is proven on silicon: stage 0 now completes full SD init and a 32 KB read.
//   This applies the identical, already-validated remedy to the UART.
//
//   Deliberately a SEPARATE module from spi2_axi.sv rather than a shared one:
//   spi2_axi is silicon-proven and this bitstream introduces a new consumer of
//   the same idea, so the proven path is left untouched. Merge them into one
//   generic wb_classic_axi once BOTH are confirmed on hardware.
//
// NO DOUBLE WRITES. Holding STB until ACK is safe here, which matters because
// register 0 is THR -- a FIFO push, where a repeated write would transmit the
// character twice. uart_wb.v gates we_o with a `wre` one-shot:
//     T1  *_is capture T0; wbstate 0 sees stb_is&cyc_is -> ack<=1, wre<=0,
//         but wre is still 1 DURING T1, so we_o pulses exactly once
//     T2  ack seen, wre now 0 -> we_o low
//     T3+ stb_is falls before wre returns to 1 in wbstate 3
//
// ADDRESS MAP -- unchanged, so NO SOFTWARE CHANGES. 8 registers at a 4-byte
// stride (reg-shift = 2, matching my-soc-custom.dtb):
//   0x20000000 THR/RBR/DLL   0x20000004 IER/DLM   0x20000008 IIR/FCR
//   0x2000000C LCR           0x20000010 MCR       0x20000014 LSR
//   0x20000018 MSR           0x2000001C SCR
//   uart_top takes a 3-bit register index from AXI addr[4:2], exactly as
//   soc_top previously wired wb_m2s_uart1_adr[4:2].
//
// Single outstanding transaction, but AWLEN/ARLEN ARE HONOURED.
//
// Ignoring them, with rlast tied high and exactly one W beat consumed, is an
// AXI protocol violation the moment a master issues a burst: surplus W beats
// are never accepted, or the master waits for arlen+1 R beats and gets one.
// The channel wedges and the initiating core stalls INSIDE the access -- PC
// pinned on one instruction while the bus still answers other masters. That is
// what the board showed mid-kernel-copy, and no software guard can recover
// from it because the core never leaves the load.
// =============================================================================

module uart_axi #(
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

    // ---- classic Wishbone master, to uart_top ----
    output logic [2:0]           wb_adr,
    output logic [7:0]           wb_dat_o,
    input  logic [7:0]           wb_dat_i,
    output logic                 wb_we,
    output logic                 wb_cyc,
    output logic                 wb_stb,
    input  logic                 wb_ack
);

    typedef enum logic [2:0] {
        S_IDLE,
        S_WR_WAIT_W,   // AW taken, waiting for the W beat
        S_WR_ACCESS,   // driving the WB write, holding until ACK
        S_WR_RESP,     // B channel
        S_RD_ACCESS,   // driving the WB read, holding until ACK
        S_RD_RESP      // R channel
    } state_e;

    state_e state;

    logic [2:0]          reg_idx;
    logic [7:0]          wr_byte;
    logic [7:0]          rd_byte;
    logic [ID_WIDTH-1:0] id_q;
    logic [7:0]          len_q;      // AWLEN/ARLEN of the access in flight
    logic [7:0]          beat;       // beats completed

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

    // Read data is REPLICATED across all eight lanes. uart_top returns one
    // byte; replicating it means a load of any width at any offset within the
    // register sees the correct value in its low byte. That matters because
    // software reads this UART at BOTH widths -- OpenSBI uses byte accesses
    // (reg-io-width = 1 in the DTB) while stage1.c used 32-bit ones -- and
    // replication makes the swizzle question moot for reads.
    assign rdata = {8{rd_byte}};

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
    assign wb_cyc   = (state == S_WR_ACCESS) || (state == S_RD_ACCESS);
    assign wb_stb   = wb_cyc;
    assign wb_we    = (state == S_WR_ACCESS);
    assign wb_adr   = reg_idx;
    assign wb_dat_o = wr_byte;

    always_ff @(posedge clk) begin
        if (rst) begin
            state   <= S_IDLE;
            reg_idx <= '0;
            wr_byte <= '0;
            rd_byte <= '0;
            id_q    <= '0;
            len_q   <= '0;
            beat    <= '0;
        end else begin
            case (state)
                S_IDLE: begin
                    beat <= '0;
                    if (awvalid) begin
                        len_q   <= awlen;
                        reg_idx <= awaddr[4:2];
                        id_q    <= awid;
                        state   <= S_WR_WAIT_W;
                    end else if (arvalid) begin
                        len_q   <= arlen;
                        reg_idx <= araddr[4:2];
                        id_q    <= arid;
                        state   <= S_RD_ACCESS;
                    end
                end

                S_WR_WAIT_W: begin
                    if (wvalid) begin
                        if (beat == '0) wr_byte <= pick_byte(wdata, wstrb);
                        if (wlast) state <= S_WR_ACCESS;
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
                    if (beat == len_q) state <= S_IDLE;
                    else begin
                        beat  <= beat + 8'd1;
                        state <= S_RD_ACCESS;   // fresh read per beat
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule
