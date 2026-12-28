// =============================================================================
// axi_apb_bridge.sv -- AXI4 slave (64-bit) -> APB4 master (32-bit).
// docs/APB_PERIPHERAL_MIGRATION_PLAN.md §4.1.
//
// Single outstanding transaction; AW wins a tie with AR (as wb_axi_slave.sv).
// AWLEN/ARLEN are honoured: every beat of an INCR or FIXED burst is its own
// APB access (wb_axi_slave wrote only the first W beat). WRAP is treated as
// INCR; no master on this SoC issues it.
//
// HOW A BEAT BECOMES APB TRANSFERS
//   The size field cannot be trusted to give the access width: the core's
//   uncached master and the debug-module FSM both drive AxSIZE = 3 (8 bytes)
//   for every access (axi_intercon.vh, UC_AXSIZE_REAL undefined) and encode the
//   real width in WSTRB and the real word in ADDR[2]. So:
//     write: one APB write per 32-bit half whose WSTRB nibble is non-zero, low
//            half first. A beat with no strobes produces no APB access.
//     read:  ONE APB read, of the word ADDR[2] selects. Splitting an 8-byte read
//            would also read the neighbouring register, and some reads have
//            side effects (MCR at +0x10 would drag LSR at +0x14 along and clear
//            its error bits). The old Wishbone path never read two registers
//            either. The 32-bit word is returned in BOTH halves of RDATA, so a
//            load of any width at either half finds it in its own lane.
//
// SILICON RULES (each has an SVA in apb_checker.sv)
//   * PADDR/PWRITE/PWDATA/PSTRB/PPROT and PSEL/PENABLE are flops, loaded only
//     between transfers; nothing on the APB side is combinational from AXI.
//     The zero-data failures on the old bridge all came from paths whose
//     outputs could move mid-transfer.
//   * PENABLE falls the cycle after PREADY, so Wishbone adapters see STB low for
//     at least one cycle between transfers: no double write, no double pop.
//
// 64-BIT READ WINDOW (WIDE_RD_BASE / WIDE_RD_MASK; MASK = 0 disables it): a read
// at addr[2] = 0 whose address matches the window becomes TWO APB reads, low word
// then high word, returned as one 64-bit RDATA. Only registers that are 64 bits
// wide by design belong here -- on this SoC, SPI2's burst read (apb_spi_burst.sv),
// which stage 1 loads with one `ld` to get eight SPI bytes.
//
// `APB_PREADY_WDOG: a transfer still waiting for PREADY after APB_WDOG_CYCLES
// cycles completes with an error instead of wedging the core. Off by default.
// =============================================================================

module axi_apb_bridge #(
    parameter int unsigned ID_WIDTH        = 6,
    parameter logic [31:0] WIDE_RD_BASE    = 32'h0,
    parameter logic [31:0] WIDE_RD_MASK    = 32'h0,   // 0: no 64-bit read window
    /* verilator lint_off UNUSEDPARAM */  // used only under `APB_PREADY_WDOG
    parameter int unsigned APB_WDOG_CYCLES = 4096
    /* verilator lint_on UNUSEDPARAM */
)(
    input  logic                 clk,
    input  logic                 rst,           // active high

    // ---- AXI4 slave ----
    input  logic                 awvalid,
    output logic                 awready,
    input  logic [31:0]          awaddr,
    input  logic [ID_WIDTH-1:0]  awid,
    input  logic [7:0]           awlen,
    input  logic [2:0]           awsize,
    input  logic [1:0]           awburst,
    input  logic [2:0]           awprot,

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
    input  logic [2:0]           arsize,
    input  logic [1:0]           arburst,
    input  logic [2:0]           arprot,

    output logic                 rvalid,
    input  logic                 rready,
    output logic [63:0]          rdata,
    output logic [ID_WIDTH-1:0]  rid,
    output logic                 rlast,
    output logic [1:0]           rresp,

    // ---- APB4 master ----
    output logic                 psel,
    output logic                 penable,
    output logic                 pwrite,
    output logic [31:0]          paddr,
    output logic [2:0]           pprot,
    output logic [31:0]          pwdata,
    output logic [3:0]           pstrb,
    input  logic [31:0]          prdata,
    input  logic                 pready,
    input  logic                 pslverr
);

    localparam logic [1:0] RESP_OKAY = 2'b00, RESP_SLVERR = 2'b10;
    localparam logic [1:0] BURST_FIXED = 2'b00;

    typedef enum logic [2:0] {
        S_IDLE,
        S_WR_W,       // waiting for the next W beat
        S_SETUP,      // APB SETUP phase   (psel=1, penable=0)
        S_ACCESS,     // APB ACCESS phase  (psel=1, penable=1), waiting for pready
        S_WR_RESP,    // B channel
        S_RD_RESP     // R channel
    } state_e;

    state_e              state;
    logic                is_wr;
    logic [31:0]         addr_q;        // address of the current beat
    logic [ID_WIDTH-1:0] id_q;
    logic [7:0]          len_q;
    logic [7:0]          beat_q;        // beats completed so far
    logic [2:0]          size_q;
    logic [1:0]          burst_q;
    logic [31:0]         wdata_hi_q;    // upper half of the beat, sent second
    logic [3:0]          wstrb_hi_q;
    logic                hi_pend_q;     // upper-half write still to do
    logic                err_q;         // any PSLVERR in this write burst
    logic                rerr_q;        // PSLVERR of the current read beat
    logic [63:0]         rdata_q;
    logic                rd_wide_q;     // this read beat is a two-transfer 64-bit read
    logic                rd_hi_q;       // ... and its low word is done

    function automatic logic wide(input logic [31:0] a);
        return (WIDE_RD_MASK != 32'h0) && ((a & WIDE_RD_MASK) == WIDE_RD_BASE) && !a[2];
    endfunction

    // ---- next beat address (AXI A3.4.1) ----
    logic [31:0] nbytes, next_addr;
    always_comb begin
        nbytes    = 32'd1 << size_q;
        next_addr = (burst_q == BURST_FIXED) ? addr_q
                                             : ((addr_q & ~(nbytes - 32'd1)) + nbytes);
    end

    // ---- AXI side: decoded from the state flop, as in wb_axi_slave ----
    assign awready = (state == S_IDLE);
    assign arready = (state == S_IDLE) && !awvalid;     // writes win a tie
    assign wready  = (state == S_WR_W);
    assign bvalid  = (state == S_WR_RESP);
    assign bresp   = err_q ? RESP_SLVERR : RESP_OKAY;
    assign bid     = id_q;
    assign rvalid  = (state == S_RD_RESP);
    assign rdata   = rdata_q;
    assign rresp   = rerr_q ? RESP_SLVERR : RESP_OKAY;
    assign rlast   = (beat_q == len_q);
    assign rid     = id_q;

    // ---- watchdog ----
    logic done_xfer, done_err;
`ifdef APB_PREADY_WDOG
    logic [$clog2(APB_WDOG_CYCLES+1)-1:0] wdog_q;
    wire wdog_fire = (wdog_q == APB_WDOG_CYCLES[$bits(wdog_q)-1:0]);
    always_ff @(posedge clk) begin
        if (rst || state != S_ACCESS || pready) wdog_q <= '0;
        else if (!wdog_fire)                    wdog_q <= wdog_q + 1'b1;
    end
    assign done_xfer = (state == S_ACCESS) && (pready || wdog_fire);
    assign done_err  = pready ? pslverr : 1'b1;
`else
    assign done_xfer = (state == S_ACCESS) && pready;
    assign done_err  = pslverr;
`endif

    always_ff @(posedge clk) begin
        if (rst) begin
            state      <= S_IDLE;
            is_wr      <= 1'b0;
            addr_q     <= '0;
            id_q       <= '0;
            len_q      <= '0;
            beat_q     <= '0;
            size_q     <= '0;
            burst_q    <= '0;
            wdata_hi_q <= '0;
            wstrb_hi_q <= '0;
            hi_pend_q  <= 1'b0;
            err_q      <= 1'b0;
            rerr_q     <= 1'b0;
            rdata_q    <= '0;
            rd_wide_q  <= 1'b0;
            rd_hi_q    <= 1'b0;
            psel       <= 1'b0;
            penable    <= 1'b0;
            pwrite     <= 1'b0;
            paddr      <= '0;
            pprot      <= '0;
            pwdata     <= '0;
            pstrb      <= '0;
        end else begin
            case (state)
                S_IDLE: begin
                    beat_q <= '0;
                    err_q  <= 1'b0;
                    if (awvalid) begin
                        is_wr   <= 1'b1;
                        addr_q  <= awaddr;
                        id_q    <= awid;
                        len_q   <= awlen;
                        size_q  <= awsize;
                        burst_q <= awburst;
                        pprot   <= awprot;
                        state   <= S_WR_W;
                    end else if (arvalid) begin
                        is_wr   <= 1'b0;
                        addr_q  <= araddr;
                        id_q    <= arid;
                        len_q   <= arlen;
                        size_q  <= arsize;
                        burst_q <= arburst;
                        pprot   <= arprot;
                        psel    <= 1'b1;
                        pwrite  <= 1'b0;
                        paddr   <= {araddr[31:2], 2'b00};
                        rd_wide_q <= wide(araddr);
                        rd_hi_q   <= 1'b0;
                        pstrb   <= 4'b0000;
                        state   <= S_SETUP;
                    end
                end

                S_WR_W: if (wvalid) begin
                    wdata_hi_q <= wdata[63:32];
                    wstrb_hi_q <= wstrb[7:4];
                    pwrite     <= 1'b1;
                    if (|wstrb[3:0]) begin
                        hi_pend_q <= |wstrb[7:4];
                        psel      <= 1'b1;
                        paddr     <= {addr_q[31:3], 3'b000};
                        pwdata    <= wdata[31:0];
                        pstrb     <= wstrb[3:0];
                        state     <= S_SETUP;
                    end else if (|wstrb[7:4]) begin
                        hi_pend_q <= 1'b0;
                        psel      <= 1'b1;
                        paddr     <= {addr_q[31:3], 3'b100};
                        pwdata    <= wdata[63:32];
                        pstrb     <= wstrb[7:4];
                        state     <= S_SETUP;
                    end else if (beat_q == len_q) begin     // no strobes: nothing to write
                        state <= S_WR_RESP;
                    end else begin
                        beat_q <= beat_q + 8'd1;
                        addr_q <= next_addr;
                    end
                end

                S_SETUP: begin
                    penable <= 1'b1;
                    state   <= S_ACCESS;
                end

                S_ACCESS: if (done_xfer) begin
                    penable <= 1'b0;
                    if (is_wr) begin
                        err_q <= err_q | done_err;
                        if (hi_pend_q) begin                 // second half of the beat
                            hi_pend_q <= 1'b0;
                            paddr     <= {addr_q[31:3], 3'b100};
                            pwdata    <= wdata_hi_q;
                            pstrb     <= wstrb_hi_q;
                            state     <= S_SETUP;            // psel stays high
                        end else begin
                            psel <= 1'b0;
                            if (beat_q == len_q) state <= S_WR_RESP;
                            else begin
                                beat_q <= beat_q + 8'd1;
                                addr_q <= next_addr;
                                state  <= S_WR_W;
                            end
                        end
                    end else if (rd_wide_q && !rd_hi_q) begin   // low word of a 64-bit read
                        rd_hi_q       <= 1'b1;
                        rdata_q[31:0] <= prdata;
                        rerr_q        <= done_err;
                        paddr         <= {paddr[31:3], 3'b100};
                        state         <= S_SETUP;                  // psel stays high
                    end else begin
                        psel    <= 1'b0;
                        rdata_q <= rd_wide_q ? {prdata, rdata_q[31:0]} : {prdata, prdata};
                        rerr_q  <= rd_wide_q ? (rerr_q | done_err) : done_err;
                        state   <= S_RD_RESP;
                    end
                end

                S_WR_RESP: if (bready) state <= S_IDLE;

                S_RD_RESP: if (rready) begin
                    if (beat_q == len_q) state <= S_IDLE;
                    else begin
                        beat_q <= beat_q + 8'd1;
                        addr_q <= next_addr;
                        psel   <= 1'b1;
                        paddr  <= {next_addr[31:2], 2'b00};
                        rd_wide_q <= wide(next_addr);
                        rd_hi_q   <= 1'b0;
                        state  <= S_SETUP;
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

`ifndef SYNTHESIS
    // WRAP is handled as INCR; flag it so a new master that issues it is noticed.
    always_ff @(posedge clk)
        if (!rst && state == S_IDLE && ((awvalid && awburst == 2'b10) ||
                                        (!awvalid && arvalid && arburst == 2'b10)))
            $warning("axi_apb_bridge: WRAP burst treated as INCR (addr %h)",
                     awvalid ? awaddr : araddr);
    // The master's WLAST must agree with AWLEN.
    always_ff @(posedge clk)
        if (!rst && state == S_WR_W && wvalid)
            assert (wlast == (beat_q == len_q))
                else $error("axi_apb_bridge: WLAST=%b on beat %0d of AWLEN %0d", wlast, beat_q, len_q);
`endif

endmodule
