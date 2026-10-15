// =============================================================================
// dma_lite_bridge -- crossbar AXI4 slave (64-bit) -> DMA AXI4-Lite register port (32-bit)
// =============================================================================
// The CPU programs the DMA with uncached 32-bit loads/stores. The uncached path always
// issues single 64-bit beats (AxSIZE = 3, byte strobes; addr[2] selects the 32-bit half),
// so a register at +4 arrives on wdata[63:32] / wstrb[7:4]. The DMA's AXI-Lite port is
// 32-bit and decodes the exact byte address, so this bridge:
//   * takes one access at a time (same handshake structure as wb_axi_slave.sv),
//   * moves the addressed 32-bit half to the low lane for the write,
//   * returns read data in both 32-bit halves (the master picks its lane by addr[2]),
//   * answers SLVERR, without touching the DMA, for a burst (AxLEN != 0) or a store
//     whose strobes cover both halves (an 8-byte `sd` would span two registers).
// Reads have no strobes, so an 8-byte `ld` returns the low register in both halves.
// =============================================================================
module dma_lite_bridge #(
    parameter int unsigned ID_WIDTH = 6        // crossbar slave-side ID width
) (
    input  logic                 clk,
    input  logic                 rst,           // active high, synchronous

    // ---- AXI4 slave (from the crossbar) ----
    input  logic                 awvalid,
    output logic                 awready,
    input  logic [31:0]          awaddr,
    input  logic [ID_WIDTH-1:0]  awid,
    input  logic [7:0]           awlen,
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
    output logic                 rvalid,
    input  logic                 rready,
    output logic [63:0]          rdata,
    output logic [ID_WIDTH-1:0]  rid,
    output logic                 rlast,
    output logic [1:0]           rresp,

    // ---- AXI4-Lite master (to the DMA), 32-bit data ----
    output logic [31:0]          l_awaddr,
    output logic                 l_awvalid,
    input  logic                 l_awready,
    output logic [31:0]          l_wdata,
    output logic [3:0]           l_wstrb,
    output logic                 l_wvalid,
    input  logic                 l_wready,
    input  logic [1:0]           l_bresp,
    input  logic                 l_bvalid,
    output logic                 l_bready,
    output logic [31:0]          l_araddr,
    output logic                 l_arvalid,
    input  logic                 l_arready,
    input  logic [31:0]          l_rdata,
    input  logic [1:0]           l_rresp,
    input  logic                 l_rvalid,
    output logic                 l_rready
);

    localparam logic [1:0] RESP_SLVERR = 2'b10;

    typedef enum logic [2:0] {
        S_IDLE,
        S_WR_W,       // AW taken, consuming W beats
        S_WR_LITE,    // AXI-Lite AW + W presented until both accepted
        S_WR_B,       // waiting for the AXI-Lite B
        S_WR_RESP,    // AXI4 B
        S_RD_LITE,    // AXI-Lite AR, then R
        S_RD_RESP     // AXI4 R (len+1 beats)
    } state_e;

    state_e              state;
    logic [31:0]         addr_q;
    logic [63:0]         wdata_q;
    logic [7:0]          wstrb_q;
    logic [ID_WIDTH-1:0] id_q;
    logic [7:0]          len_q, beat;
    logic                err_q;          // answer SLVERR without a DMA access
    logic [1:0]          resp_q;
    logic [31:0]         rd_q;
    logic                aw_done, w_done, ar_done;

    wire hi = addr_q[2];

    // a store must stay inside one 32-bit half, and be a single beat
    wire strb_both = (|wstrb_q[7:4]) && (|wstrb_q[3:0]);
    wire wr_reject = (len_q != 8'd0) || strb_both;

    // ---- AXI4 side ----
    assign awready = (state == S_IDLE);
    assign wready  = (state == S_WR_W);
    assign bvalid  = (state == S_WR_RESP);
    assign bresp   = err_q ? RESP_SLVERR : resp_q;
    assign bid     = id_q;
    assign arready = (state == S_IDLE) && !awvalid;     // writes win a tie
    assign rvalid  = (state == S_RD_RESP);
    assign rdata   = {2{rd_q}};
    assign rresp   = err_q ? RESP_SLVERR : resp_q;
    assign rlast   = (beat == len_q);
    assign rid     = id_q;

    // ---- AXI-Lite side ----
    assign l_awaddr  = addr_q;
    assign l_wdata   = hi ? wdata_q[63:32] : wdata_q[31:0];
    assign l_wstrb   = hi ? wstrb_q[7:4]   : wstrb_q[3:0];
    // Never present a rejected write to the DMA: once presented it may be accepted, and its
    // B response must then be collected (a dropped B leaves the DMA's AXI-Lite port waiting).
    assign l_awvalid = (state == S_WR_LITE) && !aw_done && !wr_reject;
    assign l_wvalid  = (state == S_WR_LITE) && !w_done  && !wr_reject;
    assign l_bready  = (state == S_WR_B);
    assign l_araddr  = addr_q;
    assign l_arvalid = (state == S_RD_LITE) && !ar_done;
    assign l_rready  = (state == S_RD_LITE) && ar_done;


    always_ff @(posedge clk) begin
        if (rst) begin
            state <= S_IDLE;
            {addr_q, wdata_q, wstrb_q, id_q, len_q, beat, err_q, resp_q, rd_q} <= '0;
            {aw_done, w_done, ar_done} <= '0;
        end else begin
            unique case (state)
                S_IDLE: begin
                    beat <= '0; err_q <= 1'b0; resp_q <= 2'b00;
                    {aw_done, w_done, ar_done} <= '0;
                    if (awvalid) begin
                        addr_q <= awaddr; id_q <= awid; len_q <= awlen;
                        state  <= S_WR_W;
                    end else if (arvalid) begin
                        addr_q <= araddr; id_q <= arid; len_q <= arlen;
                        rd_q   <= '0;
                        if (arlen != 8'd0) begin
                            err_q <= 1'b1;                 // burst: no DMA access
                            state <= S_RD_RESP;
                        end else begin
                            state <= S_RD_LITE;
                        end
                    end
                end

                // consume every W beat; keep the first
                S_WR_W: if (wvalid) begin
                    if (beat == 8'd0) begin wdata_q <= wdata; wstrb_q <= wstrb; end
                    if (wlast) begin
                        beat  <= '0;
                        state <= S_WR_LITE;
                    end else begin
                        beat  <= beat + 8'd1;
                    end
                end

                S_WR_LITE: begin
                    if (wr_reject) begin
                        err_q <= 1'b1;                     // burst or 8-byte store
                        state <= S_WR_RESP;
                    end else begin
                        if (l_awvalid && l_awready) aw_done <= 1'b1;
                        if (l_wvalid  && l_wready)  w_done  <= 1'b1;
                        if ((aw_done || (l_awvalid && l_awready)) &&
                            (w_done  || (l_wvalid  && l_wready))) state <= S_WR_B;
                    end
                end

                S_WR_B: if (l_bvalid) begin resp_q <= l_bresp; state <= S_WR_RESP; end

                S_WR_RESP: if (bready) state <= S_IDLE;

                S_RD_LITE: begin
                    if (l_arvalid && l_arready) ar_done <= 1'b1;
                    if (l_rvalid && l_rready) begin
                        rd_q   <= l_rdata;
                        resp_q <= l_rresp;
                        state  <= S_RD_RESP;
                    end
                end

                S_RD_RESP: if (rready) begin
                    if (beat == len_q) state <= S_IDLE;
                    else               beat  <= beat + 8'd1;     // error burst: len+1 beats
                end

                default: state <= S_IDLE;
            endcase
        end
    end

`ifdef DMA_BRIDGE_TRACE
    // simulation-only transaction trace
    always_ff @(posedge clk) if (!rst) begin
        if (awvalid && awready) $display("[DMAB] %0t AW addr=%h id=%0d len=%0d", $time, awaddr, awid, awlen);
        if (wvalid  && wready)  $display("[DMAB] %0t W  data=%h strb=%h last=%b", $time, wdata, wstrb, wlast);
        if (bvalid  && bready)  $display("[DMAB] %0t B  resp=%0d", $time, bresp);
        if (arvalid && arready) $display("[DMAB] %0t AR addr=%h id=%0d len=%0d", $time, araddr, arid, arlen);
        if (rvalid  && rready)  $display("[DMAB] %0t R  data=%h resp=%0d last=%b", $time, rdata, rresp, rlast);
        if (l_awvalid && l_awready) $display("[DMAB] %0t   L-AW %h", $time, l_awaddr);
        if (l_wvalid  && l_wready)  $display("[DMAB] %0t   L-W  %h strb=%h", $time, l_wdata, l_wstrb);
        if (l_bvalid  && l_bready)  $display("[DMAB] %0t   L-B  resp=%0d", $time, l_bresp);
    end
`endif

endmodule
