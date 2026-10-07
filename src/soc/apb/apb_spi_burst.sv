// =============================================================================
// apb_spi_burst.sv -- APB4 slave for SPI2 (simple_spi), with the stage-1 burst
// read window that spi2_axi.sv provided. docs/APB_PERIPHERAL_MIGRATION_PLAN.md
// Phase 3.
//
// Offsets 0x00..0x1F (paddr[6:5] == 0): the five simple_spi registers, passed
// through exactly as apb2wb_classic #(.DW(8), .ADR_LO(2), .ADR_W(3)) would
// (lowest strobed byte written, read zero-extended). Stage 0 (ROM) uses only
// these.
//
// Offsets 0x20..0x7F (paddr[6:5] != 0): the BURST window. stage1.c reads
// SPI2+0x20 as one 64-bit load and gets EIGHT SPI bytes, first byte in [7:0]
// (SPI_BURST_REG). The AXI side splits that load into two APB reads
// (axi_apb_bridge WIDE_RD_*), so here:
//   * read at addr[2] = 0: clock eight bytes through simple_spi with the FSM
//     below -- a cycle-for-cycle copy of spi2_axi.sv's S_BST_* states, proven
//     on silicon -- return bytes 0..3 and latch bytes 4..7;
//   * read at addr[2] = 1: return the latched bytes 4..7, no SPI activity;
//   * write: swallowed (PREADY at once, no Wishbone access), as spi2_axi did,
//     so it cannot alias onto SPCR.
//
// Burst sequence per byte (see spi2_axi.sv for why each step is needed):
//   SYNC  poll SPSR until RFEMPTY = 1 (a just-popped byte is still visible for
//         one cycle; latching it would corrupt one byte in eight)
//   WRITE SPDR <- 0xFF
//   POLL  poll SPSR until RFEMPTY = 0
//   READ  pop SPDR into the accumulator
// A 16-bit watchdog on the busy states returns all-ones (idle MISO) rather than
// hang the core's load if the card never answers.
// =============================================================================

module apb_spi_burst (
    input  logic        clk,
    input  logic        rst,            // active high

    // ---- APB4 slave ----
    input  logic        psel,
    input  logic        penable,
    input  logic        pwrite,
    /* verilator lint_off UNUSEDSIGNAL */  // slot decoding is done by apb_decoder
    input  logic [31:0] paddr,
    /* verilator lint_on UNUSEDSIGNAL */
    input  logic [31:0] pwdata,
    input  logic [3:0]  pstrb,
    output logic [31:0] prdata,
    output logic        pready,
    output logic        pslverr,

    // ---- classic Wishbone master, to simple_spi ----
    output logic [2:0]  wb_adr,
    output logic [7:0]  wb_dat_o,
    input  logic [7:0]  wb_dat_i,
    output logic        wb_we,
    output logic        wb_cyc,
    output logic        wb_stb,
    input  logic        wb_ack
);

    typedef enum logic [2:0] {
        B_IDLE,
        B_SYNC,        // poll SPSR until RFEMPTY=1
        B_WRITE,       // SPDR <- 0xFF
        B_POLL,        // poll SPSR until RFEMPTY=0
        B_READ,        // pop SPDR
        B_DONE         // PREADY with the low word
    } bst_e;

    bst_e        st;
    logic [63:0] acc;
    logic [2:0]  cnt;
    logic [15:0] wdog;
    logic [31:0] hi_q;

    wire access = psel & penable;
    wire win    = |paddr[6:5];                       // burst window
    wire busy   = (st == B_SYNC) || (st == B_WRITE) || (st == B_POLL) || (st == B_READ);

    // ---- register window: straight classic-Wishbone pass-through ----
    logic [7:0] wr_byte;
    always_comb begin
        if      (pstrb[0]) wr_byte = pwdata[7:0];
        else if (pstrb[1]) wr_byte = pwdata[15:8];
        else if (pstrb[2]) wr_byte = pwdata[23:16];
        else if (pstrb[3]) wr_byte = pwdata[31:24];
        else               wr_byte = pwdata[7:0];
    end
    wire pass = access & ~win;

    // ---- Wishbone: the FSM owns the bus while busy, else the pass-through ----
    always_comb begin
        if (busy) begin
            wb_cyc   = 1'b1;
            wb_stb   = 1'b1;
            wb_we    = (st == B_WRITE);
            wb_adr   = (st == B_SYNC || st == B_POLL) ? 3'd1 : 3'd2;   // SPSR : SPDR
            wb_dat_o = 8'hFF;
        end else begin
            wb_cyc   = pass;
            wb_stb   = pass;
            wb_we    = pwrite;
            wb_adr   = paddr[4:2];
            wb_dat_o = wr_byte;
        end
    end

    // ---- APB response ----
    always_comb begin
        pslverr = 1'b0;
        if (!win) begin
            pready = wb_ack;
            prdata = {24'h0, wb_dat_i};
        end else if (pwrite) begin
            pready = 1'b1;                           // swallowed
            prdata = 32'h0;
        end else if (paddr[2]) begin
            pready = 1'b1;                           // high half of the last burst
            prdata = hi_q;
        end else begin
            pready = (st == B_DONE);
            prdata = acc[31:0];
        end
    end

    always_ff @(posedge clk) begin
        if (rst) begin
            st   <= B_IDLE;
            acc  <= '0;
            cnt  <= '0;
            wdog <= '0;
            hi_q <= '0;
        end else begin
            if (busy) wdog <= wdog + 16'd1;
            else      wdog <= '0;

            case (st)
                B_IDLE: if (access && win && !pwrite && !paddr[2]) begin
                    acc <= '0;
                    cnt <= '0;
                    st  <= B_SYNC;
                end
                B_SYNC: if (&wdog) begin
                    acc <= {64{1'b1}};
                    st  <= B_DONE;
                end else if (wb_ack && wb_dat_i[0]) begin
                    st  <= B_WRITE;
                end
                B_WRITE: if (wb_ack) st <= B_POLL;
                B_POLL: if (&wdog) begin
                    acc <= {64{1'b1}};
                    st  <= B_DONE;
                end else if (wb_ack && !wb_dat_i[0]) begin
                    st  <= B_READ;
                end
                B_READ: if (wb_ack) begin
                    acc <= {wb_dat_i, acc[63:8]};
                    if (cnt == 3'd7) st <= B_DONE;
                    else begin
                        cnt <= cnt + 3'd1;
                        st  <= B_SYNC;
                    end
                end
                B_DONE: begin
                    hi_q <= acc[63:32];
                    st   <= B_IDLE;                  // PENABLE drops after this PREADY
                end
                default: st <= B_IDLE;
            endcase
        end
    end

endmodule
