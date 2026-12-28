// =============================================================================
// simple_spi_apb.sv -- native APB4 completer for simple_spi (spi_core.sv)
// (APB4_NATIVE_PLAN.md N2, step I4). ChipXPRT in-house; replaces apb2wb_classic (SPI-flash)
// and apb_spi_burst (SPI2) + the Wishbone front end of simple_spi.
//
// Register window (paddr[6:5] == 0, or anywhere when BURST_EN = 0 -- SPI-flash keeps the 32 B
// aliasing of 0x20-0x7F):
//   * zero wait states: PREADY = 1, SETUP + 1 ACCESS = 2 PCLK;
//   * a write commits once, in the ACCESS cycle (the Wishbone path applied it in both cycles
//     of the access; SPCR/SPER/SS writes are idempotent, the SPSR W1C window shrinks to 1);
//   * one TX push per SPDR write, one RX pop per SPDR read, in the ACCESS cycle;
//   * write data = the lowest strobed byte (PSTRB = 0 -> byte 0), as apb2wb_classic #(.DW(8));
//   * read data = core.rdata, registered from PADDR in the SETUP cycle (valid in ACCESS),
//     zero-extended;
//   * PSLVERR = 0 (apb_slot_port answers the illegal accesses), PPROT unused.
//
// Burst window (BURST_EN = 1, SPI2, paddr[6:5] != 0): apb_spi_burst.sv's behaviour, the FSM
// ported state for state. It still steps the core with the Wishbone cadence it was proven
// with on silicon: fack emulates simple_spi's ack_o (ack <= acc & !ack) while the FSM owns
// the core, and the push/pop strobes are qualified with it exactly as simple_spi did. A
// faster burst is a separate, later change (SPI.md §7).
//   read  paddr[2] = 0: clock 8 bytes, return bytes 0..3, latch 4..7
//   read  paddr[2] = 1: return the latched bytes 4..7
//   write: swallowed (PREADY at once, no core access)
//   16-bit watchdog on the busy states -> all-ones result.
// =============================================================================
module simple_spi_apb #(
    parameter int SS_WIDTH = 2,
    parameter bit BURST_EN = 1'b0
)(
    input  logic                pclk,
    /* verilator lint_off SYNCASYNCNET */      // core: async reset (as simple_spi); burst
    input  logic                rst,            // FSM: sync reset (as apb_spi_burst)
    /* verilator lint_on SYNCASYNCNET */
    input  logic                psel,
    input  logic                penable,
    input  logic                pwrite,
    input  logic [6:2]          paddr,
    input  logic [31:0]         pwdata,
    input  logic [3:0]          pstrb,
    output logic [31:0]         prdata,
    output logic                pready,
    output logic                pslverr,
    output logic                inta_o,

    // SPI port (same names as simple_spi, for the TB probes)
    output logic                sck_o,
    output logic [SS_WIDTH-1:0] ss_o,
    output logic                mosi_o,
    input  logic                miso_i
);

    typedef enum logic [2:0] {
        B_IDLE,
        B_SYNC,        // poll SPSR until RFEMPTY=1
        B_WRITE,       // SPDR <- 0xFF
        B_POLL,        // poll SPSR until RFEMPTY=0
        B_READ,        // pop SPDR
        B_DONE         // PREADY with the low word
    } bst_e;

    /* verilator lint_off UNUSEDSIGNAL */            // tied off when BURST_EN = 0
    bst_e        st;
    logic [63:0] acc;
    logic [2:0]  cnt;
    logic [15:0] wdog;
    logic [31:0] hi_q;
    logic        fack;                                // FSM-side ack (simple_spi ack_o cadence)
    /* verilator lint_on UNUSEDSIGNAL */

    wire access = psel & penable;
    wire win    = BURST_EN & (|paddr[6:5]);          // burst window
    wire pass   = access & ~win;                     // register access, completing cycle
    wire busy   = (st == B_SYNC) || (st == B_WRITE) || (st == B_POLL) || (st == B_READ);

    logic [7:0] wr_byte;
    always_comb begin
        if      (pstrb[0]) wr_byte = pwdata[7:0];
        else if (pstrb[1]) wr_byte = pwdata[15:8];
        else if (pstrb[2]) wr_byte = pwdata[23:16];
        else if (pstrb[3]) wr_byte = pwdata[31:24];
        else               wr_byte = pwdata[7:0];
    end

    // ---- core strobes: the burst FSM owns the core while busy ----
    logic       c_wr, c_wfwe, c_rfre;
    logic [2:0] c_adr;
    logic [7:0] c_wdat, c_rdata;
    always_comb begin
        if (busy) begin
            c_adr  = (st == B_SYNC || st == B_POLL) ? 3'd1 : 3'd2;     // SPSR : SPDR
            c_wdat = 8'hFF;
            c_wr   = 1'b0;                           // FSM never writes SPCR/SPSR/SPER/SS
            c_wfwe = (st == B_WRITE) & fack;
            c_rfre = (st == B_READ)  & fack;
        end else begin
            c_adr  = paddr[4:2];
            c_wdat = wr_byte;
            c_wr   = pass &  pwrite;
            c_wfwe = pass &  pwrite & (paddr[4:2] == 3'd2);
            c_rfre = pass & ~pwrite & (paddr[4:2] == 3'd2);
        end
    end

    // common probe names in both front ends (tb_mig_top.sv)
    /* verilator lint_off UNUSEDSIGNAL */
    wire bus_acc = pass | busy;
    wire bus_we  = busy ? (st == B_WRITE) : pwrite;
    wire bus_ack = busy ? fack : pass;
    /* verilator lint_on UNUSEDSIGNAL */

    spi_core #(.SS_WIDTH(SS_WIDTH)) core (
        .clk    (pclk),
        .rst    (rst),
        .wr     (c_wr),
        .adr    (c_adr),
        .wdat   (c_wdat),
        .wfwe   (c_wfwe),
        .rfre   (c_rfre),
        .rdata  (c_rdata),
        .irq    (inta_o),
        .sck_o  (sck_o),
        .ss_o   (ss_o),
        .mosi_o (mosi_o),
        .miso_i (miso_i)
    );

    // ---- APB response ----
    assign pslverr = 1'b0;
    always_comb begin
        if (!win) begin
            pready = 1'b1;
            prdata = psel ? {24'h0, c_rdata} : 32'h0;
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

    // ---- burst FSM (apb_spi_burst.sv, unchanged apart from wb_ack -> fack) ----
    generate if (BURST_EN) begin : g_burst
        always_ff @(posedge pclk) begin
            if (rst) begin
                st   <= B_IDLE;
                acc  <= '0;
                cnt  <= '0;
                wdog <= '0;
                hi_q <= '0;
                fack <= 1'b0;
            end else begin
                fack <= busy & ~fack;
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
                    end else if (fack && c_rdata[0]) begin
                        st  <= B_WRITE;
                    end
                    B_WRITE: if (fack) st <= B_POLL;
                    B_POLL: if (&wdog) begin
                        acc <= {64{1'b1}};
                        st  <= B_DONE;
                    end else if (fack && !c_rdata[0]) begin
                        st  <= B_READ;
                    end
                    B_READ: if (fack) begin
                        acc <= {c_rdata, acc[63:8]};
                        if (cnt == 3'd7) st <= B_DONE;
                        else begin
                            cnt <= cnt + 3'd1;
                            st  <= B_SYNC;
                        end
                    end
                    B_DONE: begin
                        hi_q <= acc[63:32];
                        st   <= B_IDLE;              // PENABLE drops after this PREADY
                    end
                    default: st <= B_IDLE;
                endcase
            end
        end
    end else begin : g_noburst
        assign st   = B_IDLE;
        assign acc  = '0;
        assign cnt  = '0;
        assign wdog = '0;
        assign hi_q = '0;
        assign fack = 1'b0;
    end endgenerate

endmodule
