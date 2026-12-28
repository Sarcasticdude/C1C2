// =============================================================================
// c2_eth_nic.sv -- gigabit Ethernet NIC for Concordia-2 (Nexys Video, AXKU5: RGMII; VC707: GMII/SGMII)
//
// Spec: "C2 Ethernet NIC: Block Spec" (2026-11-12). One AXI4 master (the DMA,
// crossbar master 4) and one 32-bit AXI4-Lite register slave (crossbar slave 9 at
// 0x2000_4000, behind the same 64->32 bridge as the SD controller).
//
//   RGMII <-> eth_mac_1g_rgmii_fifo (Forencich, 64-bit AXIS, logic_clk = clk)   PHY_IF "RGMII"
//   GMII  <-> eth_mac_1g_gmii_fifo  (eth_mac_1g + the same FIFOs)                PHY_IF "GMII"
//         <-> RX/TX ring engines <-> axi_dma (Forencich verilog-axi) <-> AXI4 master
//
// Everything here runs on `clk` (C2 core_clk) except the MAC's wire side
// (gtx_clk / gtx_clk90 from the wrapper's 125 MHz MMCM, rgmii_rx_clk from the PHY).
// The MAC's own async FIFOs are the only clock crossing; all MAC status outputs used
// below are already in the logic_clk domain (eth_mac_1g_rgmii_fifo.v).
//
// Rings: 2..256 slots of 2 KB per direction in the uncached buffer window. Indices
// count modulo N; one slot is always unused (empty: head == tail, full: head+1 == tail).
// Frame lengths live in RX_LEN[] / TX_LEN[] register tables, so the DMA moves payload only.
//
// Receive never back-pressures the MAC (frames arrive at wire rate): with no free slot,
// or with RX disabled, a frame is still drained from the FIFO and discarded.
// =============================================================================
`timescale 1ns/1ps
`default_nettype none

module c2_eth_nic #(
    parameter int AXI_ID_WIDTH  = 3,       // crossbar master ID width (3 bits: see spec)
    parameter int AXI_ADDR_W    = 32,
    parameter     MAC_TARGET    = "XILINX",
    // RGMII clocking. Nexys Video (7-series, RTL8211E without TX delay): BUFR + 90-degree TX clock.
    // AXKU5 (UltraScale+, no BUFR; JL2121 strapped with 2 ns RX and TX clock delays): "BUFG" +
    // USE_CLK90 "FALSE" (edge-aligned TX clock; the PHY adds the 2 ns).
    parameter     MAC_CLOCK_INPUT_STYLE = "BUFR",
    parameter     MAC_USE_CLK90 = "TRUE",
    // PHY interface: "RGMII" (Nexys Video, AXKU5: rgmii_* pins, gtx_clk / gtx_clk90 / gtx_rst) or "GMII"
    // (VC707: an on-chip GMII from the Xilinx 1G PCS/PMA core in SGMII mode, gmii_* ports on gmii_clk; the
    // rgmii_* outputs are tied off and the gtx_* / rgmii_* inputs unused).
    parameter     PHY_IF        = "RGMII",
    // Packet-buffer window (ETH_M5): a ring runs only if it lies wholly inside [BUF_LO, BUF_HI).
    // BUF_HI = 0 turns the check off (testbench, ETH_NV builds).
    parameter logic [31:0] BUF_LO = 32'h0,
    parameter logic [31:0] BUF_HI = 32'h0
) (
    input  wire                     clk,            // core_clk
    input  wire                     rst,            // active high, synchronous to clk

    // ---- MAC wire side ----
    input  wire                     gtx_clk,        // 125 MHz
    input  wire                     gtx_clk90,      // 125 MHz, +90 degrees
    input  wire                     gtx_rst,        // active high, synchronous to gtx_clk
    input  wire                     rgmii_rx_clk,
    input  wire [3:0]               rgmii_rxd,      // after the wrapper's IDELAYE2s
    input  wire                     rgmii_rx_ctl,
    output wire                     rgmii_tx_clk,
    output wire [3:0]               rgmii_txd,
    output wire                     rgmii_tx_ctl,
    // ---- MAC wire side, PHY_IF "GMII" (gmii_clk: 125 MHz, TX and RX) ----
    input  wire                     gmii_clk,
    input  wire                     gmii_rst,       // active high, synchronous to gmii_clk
    input  wire                     gmii_clk_en,    // 1 at 1000 Mb/s, 1 in 10 / 100 at 100 / 10 Mb/s
    input  wire [7:0]               gmii_rxd,
    input  wire                     gmii_rx_dv,
    input  wire                     gmii_rx_er,
    output wire [7:0]               gmii_txd,
    output wire                     gmii_tx_en,
    output wire                     gmii_tx_er,
    input  wire [1:0]               gmii_speed,     // from the PCS: 2'b10 1000, 2'b01 100, 2'b00 10 Mb/s

    // ---- PHY management (bit-banged through the MDIO register) ----
    output wire                     mdc,
    output wire                     mdio_o,
    output wire                     mdio_oe,        // 1 = drive mdio_o onto the pin
    input  wire                     mdio_i,
    output wire                     phy_rst_n,

    output wire                     irq,            // level: |(IRQ_STATUS & IRQ_EN)
    // DDR3 slave-port handshakes (axi_intercon perf taps); tie to 0 where absent
    input  wire                     perf_ddr_rv,
    input  wire                     perf_ddr_rr,
    input  wire                     perf_ddr_wv,
    input  wire                     perf_ddr_wr,
    input  wire                     perf_ddr_arv,
    input  wire                     perf_ddr_arr,

    // ---- AXI4-Lite register slave, 32-bit, 4 KB window ----
    input  wire [11:0]              s_axil_awaddr,
    input  wire                     s_axil_awvalid,
    output wire                     s_axil_awready,
    input  wire [31:0]              s_axil_wdata,
    input  wire [3:0]               s_axil_wstrb,
    input  wire                     s_axil_wvalid,
    output wire                     s_axil_wready,
    output wire [1:0]               s_axil_bresp,
    output wire                     s_axil_bvalid,
    input  wire                     s_axil_bready,
    input  wire [11:0]              s_axil_araddr,
    input  wire                     s_axil_arvalid,
    output wire                     s_axil_arready,
    output wire [31:0]              s_axil_rdata,
    output wire [1:0]               s_axil_rresp,
    output wire                     s_axil_rvalid,
    input  wire                     s_axil_rready,

    // ---- AXI4 master, 64-bit (the DMA) ----
    output wire [AXI_ID_WIDTH-1:0]  m_axi_awid,
    output wire [AXI_ADDR_W-1:0]    m_axi_awaddr,
    output wire [7:0]               m_axi_awlen,
    output wire [2:0]               m_axi_awsize,
    output wire [1:0]               m_axi_awburst,
    output wire                     m_axi_awlock,
    output wire [3:0]               m_axi_awcache,
    output wire [2:0]               m_axi_awprot,
    output wire                     m_axi_awvalid,
    input  wire                     m_axi_awready,
    output wire [63:0]              m_axi_wdata,
    output wire [7:0]               m_axi_wstrb,
    output wire                     m_axi_wlast,
    output wire                     m_axi_wvalid,
    input  wire                     m_axi_wready,
    input  wire [AXI_ID_WIDTH-1:0]  m_axi_bid,
    input  wire [1:0]               m_axi_bresp,
    input  wire                     m_axi_bvalid,
    output wire                     m_axi_bready,
    output wire [AXI_ID_WIDTH-1:0]  m_axi_arid,
    output wire [AXI_ADDR_W-1:0]    m_axi_araddr,
    output wire [7:0]               m_axi_arlen,
    output wire [2:0]               m_axi_arsize,
    output wire [1:0]               m_axi_arburst,
    output wire                     m_axi_arlock,
    output wire [3:0]               m_axi_arcache,
    output wire [2:0]               m_axi_arprot,
    output wire                     m_axi_arvalid,
    input  wire                     m_axi_arready,
    input  wire [AXI_ID_WIDTH-1:0]  m_axi_rid,
    input  wire [63:0]              m_axi_rdata,
    input  wire [1:0]               m_axi_rresp,
    input  wire                     m_axi_rlast,
    input  wire                     m_axi_rvalid,
    output wire                     m_axi_rready
);

    localparam logic [31:0] NIC_ID   = 32'hC2E7_0001;
    localparam int          SLOT_B   = 2048;          // bytes per slot
    localparam int          LEN_W    = 20;            // axi_dma length field

    // =========================================================================
    // Registers
    // =========================================================================
    logic        ctrl_rx_en, ctrl_tx_en;
    logic [3:0]  irq_en, irq_status;
    logic [31:0] rx_base, tx_base;
    logic [3:0]  rx_log2n, tx_log2n;
    logic [7:0]  rx_tail, tx_tail;          // written by software
    logic [7:0]  rx_head, tx_head;          // completed by hardware
    logic [7:0]  rx_issue, tx_issue;        // descriptors handed to the DMA
    logic [31:0] cnt_rx_frames, cnt_rx_drop_full, cnt_rx_drop_fifo, cnt_rx_bad;
    logic [31:0] cnt_tx_frames, cnt_axi_err;
    logic        axi_err_seen;
    logic        mdio_mdc_q, mdio_o_q, mdio_oe_q;
    logic        phy_rst_q;
    logic [7:0]  cfg_ifg;
    logic        cfg_mac_tx_en, cfg_mac_rx_en;
    logic        soft_rst;                  // one-cycle pulse from CTRL[2]

    // Length tables. RX_LEN: written by the RX engine, read by software.
    // TX_LEN: written by software, read (asynchronously) by the TX engine.
    logic [16:0] rx_len_ram [0:255];
    logic [15:0] tx_len_ram [0:255];

    wire  [7:0]  rx_mask = 8'((9'd1 << rx_log2n) - 9'd1);
    wire  [7:0]  tx_mask = 8'((9'd1 << tx_log2n) - 9'd1);
    wire  [32:0] rx_end  = {1'b0, rx_base} + (33'd1 << (5'(rx_log2n) + 5'd11));
    wire  [32:0] tx_end  = {1'b0, tx_base} + (33'd1 << (5'(tx_log2n) + 5'd11));
    wire         rx_base_ok = (BUF_HI == 32'd0) || (rx_base >= BUF_LO && rx_end <= {1'b0, BUF_HI});
    wire         tx_base_ok = (BUF_HI == 32'd0) || (tx_base >= BUF_LO && tx_end <= {1'b0, BUF_HI});
    wire         base_reject = (ctrl_rx_en & (rx_base != 32'd0) & ~rx_base_ok)
                             | (ctrl_tx_en & (tx_base != 32'd0) & ~tx_base_ok);
    wire         rx_run  = ctrl_rx_en & (rx_base != 32'd0) & rx_base_ok;   // never DMA to 0 or outside the window
    wire         tx_run  = ctrl_tx_en & (tx_base != 32'd0) & tx_base_ok;
    wire         eng_rst = rst | soft_rst;

    // MAC status (logic_clk = clk domain)
    wire [1:0]   mac_speed;
    wire         rx_fifo_overflow, rx_fifo_bad_frame, rx_error_bad_fcs, rx_error_bad_frame;

    // MDIO input synchroniser
    logic [1:0]  mdio_i_sync;
    always_ff @(posedge clk) mdio_i_sync <= {mdio_i_sync[0], mdio_i};

    assign mdc       = mdio_mdc_q;
    assign mdio_o    = mdio_o_q;
    assign mdio_oe   = mdio_oe_q;
    assign phy_rst_n = ~phy_rst_q;
    assign irq       = |(irq_status & irq_en);

    // =========================================================================
    // MAC with FIFOs (64-bit AXIS on clk)
    // =========================================================================
    wire [63:0] rx_tdata;  wire [7:0] rx_tkeep;  wire rx_tvalid, rx_tlast, rx_tuser;
    logic       rx_tready;
    wire [63:0] tx_tdata;  wire [7:0] tx_tkeep;  wire tx_tvalid, tx_tlast, tx_tuser;
    wire        tx_tready;

    if (PHY_IF == "GMII") begin : g_gmii
        eth_mac_1g_gmii_fifo #(
            .AXIS_DATA_WIDTH    (64),
            .ENABLE_PADDING     (1),
            .MIN_FRAME_LENGTH   (64),
            .TX_FIFO_DEPTH      (4096),
            .TX_FRAME_FIFO      (1),
            .RX_FIFO_DEPTH      (4096),
            .RX_FRAME_FIFO      (1)            // bad/oversize frames dropped here, counted below
        ) u_mac (
            .gmii_clk           (gmii_clk),
            .gmii_rst           (gmii_rst),
            .gmii_clk_en        (gmii_clk_en),
            .logic_clk          (clk),
            .logic_rst          (rst),
            .tx_axis_tdata      (tx_tdata),
            .tx_axis_tkeep      (tx_tkeep),
            .tx_axis_tvalid     (tx_tvalid),
            .tx_axis_tready     (tx_tready),
            .tx_axis_tlast      (tx_tlast),
            .tx_axis_tuser      (tx_tuser),
            .rx_axis_tdata      (rx_tdata),
            .rx_axis_tkeep      (rx_tkeep),
            .rx_axis_tvalid     (rx_tvalid),
            .rx_axis_tready     (rx_tready),
            .rx_axis_tlast      (rx_tlast),
            .rx_axis_tuser      (rx_tuser),
            .gmii_rxd           (gmii_rxd),
            .gmii_rx_dv         (gmii_rx_dv),
            .gmii_rx_er         (gmii_rx_er),
            .gmii_txd           (gmii_txd),
            .gmii_tx_en         (gmii_tx_en),
            .gmii_tx_er         (gmii_tx_er),
            .gmii_speed         (gmii_speed),
            .tx_error_underflow (),
            .tx_fifo_overflow   (),
            .tx_fifo_bad_frame  (),
            .tx_fifo_good_frame (),
            .rx_error_bad_frame (rx_error_bad_frame),
            .rx_error_bad_fcs   (rx_error_bad_fcs),
            .rx_fifo_overflow   (rx_fifo_overflow),
            .rx_fifo_bad_frame  (rx_fifo_bad_frame),
            .rx_fifo_good_frame (),
            .speed              (mac_speed),
            .cfg_ifg            (cfg_ifg),
            .cfg_tx_enable      (cfg_mac_tx_en),
            .cfg_rx_enable      (cfg_mac_rx_en)
        );
        assign rgmii_tx_clk = 1'b0;
        assign rgmii_txd    = 4'd0;
        assign rgmii_tx_ctl = 1'b0;
    end else begin : g_rgmii
        eth_mac_1g_rgmii_fifo #(
            .TARGET             (MAC_TARGET),
            .IODDR_STYLE        ("IODDR"),
            .CLOCK_INPUT_STYLE  (MAC_CLOCK_INPUT_STYLE),
            .USE_CLK90          (MAC_USE_CLK90),
            .AXIS_DATA_WIDTH    (64),
            .ENABLE_PADDING     (1),
            .MIN_FRAME_LENGTH   (64),
            .TX_FIFO_DEPTH      (4096),
            .TX_FRAME_FIFO      (1),
            .RX_FIFO_DEPTH      (4096),
            .RX_FRAME_FIFO      (1)            // bad/oversize frames dropped here, counted below
        ) u_mac (
            .gtx_clk            (gtx_clk),
            .gtx_clk90          (gtx_clk90),
            .gtx_rst            (gtx_rst),
            .logic_clk          (clk),
            .logic_rst          (rst),
            .tx_axis_tdata      (tx_tdata),
            .tx_axis_tkeep      (tx_tkeep),
            .tx_axis_tvalid     (tx_tvalid),
            .tx_axis_tready     (tx_tready),
            .tx_axis_tlast      (tx_tlast),
            .tx_axis_tuser      (tx_tuser),
            .rx_axis_tdata      (rx_tdata),
            .rx_axis_tkeep      (rx_tkeep),
            .rx_axis_tvalid     (rx_tvalid),
            .rx_axis_tready     (rx_tready),
            .rx_axis_tlast      (rx_tlast),
            .rx_axis_tuser      (rx_tuser),
            .rgmii_rx_clk       (rgmii_rx_clk),
            .rgmii_rxd          (rgmii_rxd),
            .rgmii_rx_ctl       (rgmii_rx_ctl),
            .rgmii_tx_clk       (rgmii_tx_clk),
            .rgmii_txd          (rgmii_txd),
            .rgmii_tx_ctl       (rgmii_tx_ctl),
            .tx_error_underflow (),
            .tx_fifo_overflow   (),
            .tx_fifo_bad_frame  (),
            .tx_fifo_good_frame (),
            .rx_error_bad_frame (rx_error_bad_frame),
            .rx_error_bad_fcs   (rx_error_bad_fcs),
            .rx_fifo_overflow   (rx_fifo_overflow),
            .rx_fifo_bad_frame  (rx_fifo_bad_frame),
            .rx_fifo_good_frame (),
            .speed              (mac_speed),
            .cfg_ifg            (cfg_ifg),
            .cfg_tx_enable      (cfg_mac_tx_en),
            .cfg_rx_enable      (cfg_mac_rx_en)
        );
        assign gmii_txd   = 8'd0;
        assign gmii_tx_en = 1'b0;
        assign gmii_tx_er = 1'b0;
    end

    // =========================================================================
    // DMA
    // =========================================================================
    logic [AXI_ADDR_W-1:0] rd_desc_addr, wr_desc_addr;
    logic [LEN_W-1:0]      rd_desc_len;
    logic [7:0]            rd_desc_tag, wr_desc_tag;
    logic                  rd_desc_valid, wr_desc_valid;
    wire                   rd_desc_ready, wr_desc_ready;
    wire  [7:0]            rd_stat_tag;
    wire  [3:0]            rd_stat_err;
    wire                   rd_stat_valid;
    wire  [LEN_W-1:0]      wr_stat_len;
    wire  [7:0]            wr_stat_tag;
    wire  [3:0]            wr_stat_err;
    wire                   wr_stat_user;
    wire                   wr_stat_valid;

    logic [63:0] dma_wdata;  logic [7:0] dma_wkeep;
    logic        dma_wvalid, dma_wlast, dma_wuser;
    wire         dma_wready;

    axi_dma #(
        .AXI_DATA_WIDTH     (64),
        .AXI_ADDR_WIDTH     (AXI_ADDR_W),
        .AXI_ID_WIDTH       (AXI_ID_WIDTH),
        .AXI_MAX_BURST_LEN  (16),
        .AXIS_DATA_WIDTH    (64),
        .AXIS_LAST_ENABLE   (1),
        .AXIS_ID_ENABLE     (0),
        .AXIS_DEST_ENABLE   (0),
        .AXIS_USER_ENABLE   (1),
        .AXIS_USER_WIDTH    (1),
        .LEN_WIDTH          (LEN_W),
        .TAG_WIDTH          (8),
        .ENABLE_SG          (0),
        .ENABLE_UNALIGNED   (0)            // slots are 2 KB aligned
    ) u_dma (
        .clk                            (clk),
        .rst                            (eng_rst),
        // read (TX)
        .s_axis_read_desc_addr          (rd_desc_addr),
        .s_axis_read_desc_len           (rd_desc_len),
        .s_axis_read_desc_tag           (rd_desc_tag),
        .s_axis_read_desc_id            ('0),
        .s_axis_read_desc_dest          ('0),
        .s_axis_read_desc_user          (1'b0),
        .s_axis_read_desc_valid         (rd_desc_valid),
        .s_axis_read_desc_ready         (rd_desc_ready),
        .m_axis_read_desc_status_tag    (rd_stat_tag),
        .m_axis_read_desc_status_error  (rd_stat_err),
        .m_axis_read_desc_status_valid  (rd_stat_valid),
        .m_axis_read_data_tdata         (tx_tdata),
        .m_axis_read_data_tkeep         (tx_tkeep),
        .m_axis_read_data_tvalid        (tx_tvalid),
        .m_axis_read_data_tready        (tx_tready),
        .m_axis_read_data_tlast         (tx_tlast),
        .m_axis_read_data_tid           (),
        .m_axis_read_data_tdest         (),
        .m_axis_read_data_tuser         (tx_tuser),
        // write (RX)
        .s_axis_write_desc_addr         (wr_desc_addr),
        .s_axis_write_desc_len          (LEN_W'(SLOT_B)),
        .s_axis_write_desc_tag          (wr_desc_tag),
        .s_axis_write_desc_valid        (wr_desc_valid),
        .s_axis_write_desc_ready        (wr_desc_ready),
        .m_axis_write_desc_status_len   (wr_stat_len),
        .m_axis_write_desc_status_tag   (wr_stat_tag),
        .m_axis_write_desc_status_id    (),
        .m_axis_write_desc_status_dest  (),
        .m_axis_write_desc_status_user  (wr_stat_user),
        .m_axis_write_desc_status_error (wr_stat_err),
        .m_axis_write_desc_status_valid (wr_stat_valid),
        .s_axis_write_data_tdata        (dma_wdata),
        .s_axis_write_data_tkeep        (dma_wkeep),
        .s_axis_write_data_tvalid       (dma_wvalid),
        .s_axis_write_data_tready       (dma_wready),
        .s_axis_write_data_tlast        (dma_wlast),
        .s_axis_write_data_tid          ('0),
        .s_axis_write_data_tdest        ('0),
        .s_axis_write_data_tuser        (dma_wuser),
        // AXI4 master
        .m_axi_awid     (m_axi_awid),    .m_axi_awaddr  (m_axi_awaddr),  .m_axi_awlen   (m_axi_awlen),
        .m_axi_awsize   (m_axi_awsize),  .m_axi_awburst (m_axi_awburst), .m_axi_awlock  (m_axi_awlock),
        .m_axi_awcache  (m_axi_awcache), .m_axi_awprot  (m_axi_awprot),  .m_axi_awvalid (m_axi_awvalid),
        .m_axi_awready  (m_axi_awready),
        .m_axi_wdata    (m_axi_wdata),   .m_axi_wstrb   (m_axi_wstrb),   .m_axi_wlast   (m_axi_wlast),
        .m_axi_wvalid   (m_axi_wvalid),  .m_axi_wready  (m_axi_wready),
        .m_axi_bid      (m_axi_bid),     .m_axi_bresp   (m_axi_bresp),   .m_axi_bvalid  (m_axi_bvalid),
        .m_axi_bready   (m_axi_bready),
        .m_axi_arid     (m_axi_arid),    .m_axi_araddr  (m_axi_araddr),  .m_axi_arlen   (m_axi_arlen),
        .m_axi_arsize   (m_axi_arsize),  .m_axi_arburst (m_axi_arburst), .m_axi_arlock  (m_axi_arlock),
        .m_axi_arcache  (m_axi_arcache), .m_axi_arprot  (m_axi_arprot),  .m_axi_arvalid (m_axi_arvalid),
        .m_axi_arready  (m_axi_arready),
        .m_axi_rid      (m_axi_rid),     .m_axi_rdata   (m_axi_rdata),   .m_axi_rresp   (m_axi_rresp),
        .m_axi_rlast    (m_axi_rlast),   .m_axi_rvalid  (m_axi_rvalid),  .m_axi_rready  (m_axi_rready),
        .read_enable    (1'b1),
        .write_enable   (1'b1),
        .write_abort    (1'b0)
    );

    // =========================================================================
    // RX ring engine
    // =========================================================================
    typedef enum logic [1:0] {RX_IDLE, RX_DESC, RX_DATA, RX_DROP} rx_state_t;
    rx_state_t rx_state;

    wire rx_slot_free = (((rx_issue + 8'd1) & rx_mask) != rx_tail);
    logic rx_drop_pulse;                         // a frame was discarded (ring full)

    // Stream routing: to the DMA in RX_DATA, drained in RX_DROP, held otherwise.
    always_comb begin
        dma_wdata  = rx_tdata;
        dma_wkeep  = rx_tkeep;
        dma_wlast  = rx_tlast;
        dma_wuser  = rx_tuser;
        dma_wvalid = (rx_state == RX_DATA) & rx_tvalid;
        unique case (rx_state)
            RX_DATA: rx_tready = dma_wready;
            RX_DROP: rx_tready = 1'b1;
            default: rx_tready = 1'b0;
        endcase
    end

    assign wr_desc_addr  = rx_base + (32'(rx_issue) << 11);
    assign wr_desc_tag   = rx_issue;
    assign wr_desc_valid = (rx_state == RX_DESC);

    always_ff @(posedge clk) begin
        rx_drop_pulse <= 1'b0;
        if (eng_rst) begin
            rx_state <= RX_IDLE;
            rx_issue <= 8'd0;
        end else begin
            unique case (rx_state)
                RX_IDLE: if (rx_tvalid) begin
                    if (rx_run && rx_slot_free) rx_state <= RX_DESC;
                    else begin
                        rx_state      <= RX_DROP;
                        rx_drop_pulse <= rx_run;        // count only while enabled
                    end
                end
                RX_DESC: if (wr_desc_ready) begin
                    rx_issue <= (rx_issue + 8'd1) & rx_mask;
                    rx_state <= RX_DATA;
                end
                RX_DATA: if (rx_tvalid && rx_tready && rx_tlast) rx_state <= RX_IDLE;
                RX_DROP: if (rx_tvalid && rx_tlast)              rx_state <= RX_IDLE;
            endcase
        end
    end

    // Completion: statuses return in order (one AXI ID), so the tag equals rx_head.
    always_ff @(posedge clk) begin
        if (eng_rst) begin
            rx_head <= 8'd0;
        end else if (wr_stat_valid) begin
            rx_head <= (rx_head + 8'd1) & rx_mask;
        end
        if (wr_stat_valid)
            rx_len_ram[wr_stat_tag] <= {wr_stat_user, wr_stat_len[15:0]};
    end

    // =========================================================================
    // TX ring engine
    // =========================================================================
    wire [15:0] tx_len_cur   = tx_len_ram[tx_issue];
    wire        tx_len_ok    = (tx_len_cur != 16'd0) && (tx_len_cur <= 16'(SLOT_B));
    wire        tx_pending   = (tx_issue != tx_tail);
    wire        tx_idle_dma  = (tx_issue == tx_head);       // nothing outstanding
    logic       tx_skip_pulse;

    assign rd_desc_addr  = tx_base + (32'(tx_issue) << 11);
    assign rd_desc_len   = LEN_W'(tx_len_cur);
    assign rd_desc_tag   = tx_issue;
    assign rd_desc_valid = tx_run & tx_pending & tx_len_ok;

    always_ff @(posedge clk) begin
        tx_skip_pulse <= 1'b0;
        if (eng_rst) begin
            tx_issue <= 8'd0;
            tx_head  <= 8'd0;
        end else begin
            // Hand a valid slot to the DMA.
            if (rd_desc_valid && rd_desc_ready)
                tx_issue <= (tx_issue + 8'd1) & tx_mask;
            // A slot with an invalid length is skipped, but only once nothing is
            // outstanding, so completions stay in order. Counted as an error.
            else if (tx_run && tx_pending && !tx_len_ok && tx_idle_dma) begin
                tx_issue      <= (tx_issue + 8'd1) & tx_mask;
                tx_skip_pulse <= 1'b1;
            end
            // Completion (in order).
            if (rd_stat_valid)
                tx_head <= (tx_head + 8'd1) & tx_mask;
            else if (tx_skip_pulse)
                tx_head <= (tx_head + 8'd1) & tx_mask;
        end
    end

    // =========================================================================
    // Counters and interrupt status
    // =========================================================================
    wire ev_rx_done = wr_stat_valid;
    wire ev_tx_done = rd_stat_valid | tx_skip_pulse;
    wire ev_rx_drop = rx_drop_pulse | rx_fifo_overflow;
    wire ev_axi_err = (wr_stat_valid && wr_stat_err != 4'd0) ||
                      (rd_stat_valid && rd_stat_err != 4'd0) || tx_skip_pulse;

    always_ff @(posedge clk) begin
        if (rst) begin
            cnt_rx_frames    <= '0;  cnt_rx_drop_full <= '0;  cnt_rx_drop_fifo <= '0;
            cnt_rx_bad       <= '0;  cnt_tx_frames    <= '0;  cnt_axi_err      <= '0;
            axi_err_seen     <= 1'b0;
        end else begin
            if (ev_rx_done)                              cnt_rx_frames    <= cnt_rx_frames + 1;
            if (rx_drop_pulse)                           cnt_rx_drop_full <= cnt_rx_drop_full + 1;
            if (rx_fifo_overflow)                        cnt_rx_drop_fifo <= cnt_rx_drop_fifo + 1;
            if (rx_error_bad_fcs || rx_error_bad_frame)  cnt_rx_bad       <= cnt_rx_bad + 1;
            if (rd_stat_valid)                           cnt_tx_frames    <= cnt_tx_frames + 1;
            if (ev_axi_err) begin
                cnt_axi_err  <= cnt_axi_err + 1;
                axi_err_seen <= 1'b1;
            end
        end
    end

    // =========================================================================
    // AXI4-Lite register interface (one transaction at a time)
    // =========================================================================
    logic        aw_hold, w_hold, b_pend;
    logic [11:0] aw_addr_q;
    logic [31:0] w_data_q;
    logic [3:0]  w_strb_q;
    logic        r_pend;
    logic [31:0] r_data_q;

    assign s_axil_awready = ~aw_hold & ~b_pend;
    assign s_axil_wready  = ~w_hold  & ~b_pend;
    assign s_axil_bvalid  = b_pend;
    assign s_axil_bresp   = 2'b00;
    assign s_axil_arready = ~r_pend;
    assign s_axil_rvalid  = r_pend;
    assign s_axil_rdata   = r_data_q;
    assign s_axil_rresp   = 2'b00;

    wire        do_write = aw_hold & w_hold & ~b_pend;
    wire [9:0]  wa       = aw_addr_q[11:2];
    // Byte-strobe merge for full-word registers.
    function automatic logic [31:0] merge(input logic [31:0] old, input logic [31:0] d,
                                          input logic [3:0] s);
        for (int i = 0; i < 4; i++) merge[8*i +: 8] = s[i] ? d[8*i +: 8] : old[8*i +: 8];
    endfunction

    always_ff @(posedge clk) begin
        soft_rst <= 1'b0;
        if (rst) begin
            aw_hold <= 1'b0;  w_hold <= 1'b0;  b_pend <= 1'b0;
            ctrl_rx_en <= 1'b0;  ctrl_tx_en <= 1'b0;
            irq_en <= 4'd0;  irq_status <= 4'd0;
            rx_base <= 32'd0;  tx_base <= 32'd0;
            rx_log2n <= 4'd8;  tx_log2n <= 4'd8;
            rx_tail <= 8'd0;   tx_tail <= 8'd0;
            mdio_mdc_q <= 1'b0;  mdio_o_q <= 1'b1;  mdio_oe_q <= 1'b0;
            phy_rst_q <= 1'b0;
            cfg_ifg <= 8'd12;  cfg_mac_tx_en <= 1'b0;  cfg_mac_rx_en <= 1'b0;
        end else begin
            // Capture the address and data halves independently.
            if (s_axil_awvalid && s_axil_awready) begin aw_hold <= 1'b1; aw_addr_q <= s_axil_awaddr; end
            if (s_axil_wvalid  && s_axil_wready)  begin w_hold  <= 1'b1; w_data_q <= s_axil_wdata; w_strb_q <= s_axil_wstrb; end
            if (s_axil_bvalid  && s_axil_bready)  b_pend <= 1'b0;

            // Interrupt events (set wins over a same-cycle clear).
            irq_status <= irq_status | {ev_axi_err, ev_rx_drop, ev_tx_done, ev_rx_done};

            if (do_write) begin
                aw_hold <= 1'b0;  w_hold <= 1'b0;  b_pend <= 1'b1;
                if (wa >= 10'h300) begin                       // 0xC00-0xFFC: TX_LEN[n]
                    if (w_strb_q[0]) tx_len_ram[wa[7:0]][7:0]  <= w_data_q[7:0];
                    if (w_strb_q[1]) tx_len_ram[wa[7:0]][15:8] <= w_data_q[15:8];
                end else begin
                    unique case (aw_addr_q)
                        12'h004: begin
                            ctrl_rx_en <= w_data_q[0];
                            ctrl_tx_en <= w_data_q[1];
                            soft_rst   <= w_data_q[2];
                        end
                        12'h010: irq_en     <= w_data_q[3:0];
                        12'h014: irq_status <= (irq_status & ~w_data_q[3:0]) |
                                               {ev_axi_err, ev_rx_drop, ev_tx_done, ev_rx_done};
                        12'h020: rx_base    <= merge(rx_base, {w_data_q[31:11], 11'd0}, w_strb_q);
                        12'h024: if (w_data_q[3:0] >= 4'd1 && w_data_q[3:0] <= 4'd8) rx_log2n <= w_data_q[3:0];
                        12'h02C: rx_tail    <= w_data_q[7:0] & rx_mask;
                        12'h030: tx_base    <= merge(tx_base, {w_data_q[31:11], 11'd0}, w_strb_q);
                        12'h034: if (w_data_q[3:0] >= 4'd1 && w_data_q[3:0] <= 4'd8) tx_log2n <= w_data_q[3:0];
                        12'h03C: tx_tail    <= w_data_q[7:0] & tx_mask;
                        12'h060: begin
                            mdio_mdc_q <= w_data_q[0];
                            mdio_o_q   <= w_data_q[1];
                            mdio_oe_q  <= w_data_q[2];
                        end
                        12'h064: phy_rst_q  <= w_data_q[0];
                        12'h068: begin
                            cfg_ifg       <= w_data_q[7:0];
                            cfg_mac_tx_en <= w_data_q[8];
                            cfg_mac_rx_en <= w_data_q[9];
                        end
                        default: ;                                 // RO or unmapped: ignored
                    endcase
                end
            end
            if (soft_rst) begin
                rx_tail <= 8'd0;  tx_tail <= 8'd0;  irq_status <= 4'd0;
            end
        end
    end

    // Reads: one cycle after the address, so RX_LEN can come from a registered RAM.
    always_ff @(posedge clk) begin
        if (rst) begin
            r_pend <= 1'b0;
        end else begin
            if (s_axil_rvalid && s_axil_rready) r_pend <= 1'b0;
            if (s_axil_arvalid && s_axil_arready) begin
                r_pend <= 1'b1;
                if (s_axil_araddr >= 12'hC00)
                    r_data_q <= {16'd0, tx_len_ram[s_axil_araddr[9:2]]};
                else if (s_axil_araddr >= 12'h800)
                    r_data_q <= {15'd0, rx_len_ram[s_axil_araddr[9:2]]};
                else begin
                    unique case (s_axil_araddr)
                        12'h000: r_data_q <= NIC_ID;
                        12'h004: r_data_q <= {30'd0, ctrl_tx_en, ctrl_rx_en};
                        12'h008: r_data_q <= {26'd0, mac_speed, base_reject, axi_err_seen, tx_run, rx_run};
                        12'h010: r_data_q <= {28'd0, irq_en};
                        12'h014: r_data_q <= {28'd0, irq_status};
                        12'h020: r_data_q <= rx_base;
                        12'h024: r_data_q <= {28'd0, rx_log2n};
                        12'h028: r_data_q <= {24'd0, rx_head};
                        12'h02C: r_data_q <= {24'd0, rx_tail};
                        12'h030: r_data_q <= tx_base;
                        12'h034: r_data_q <= {28'd0, tx_log2n};
                        12'h038: r_data_q <= {24'd0, tx_head};
                        12'h03C: r_data_q <= {24'd0, tx_tail};
                        12'h040: r_data_q <= cnt_rx_frames;
                        12'h044: r_data_q <= cnt_rx_drop_full;
                        12'h048: r_data_q <= cnt_rx_drop_fifo;
                        12'h04C: r_data_q <= cnt_rx_bad;
                        12'h050: r_data_q <= cnt_tx_frames;
                        12'h054: r_data_q <= cnt_axi_err;
                        12'h060: r_data_q <= {28'd0, mdio_i_sync[1], mdio_oe_q, mdio_o_q, mdio_mdc_q};
                        12'h064: r_data_q <= {31'd0, phy_rst_q};
                        12'h068: r_data_q <= {22'd0, cfg_mac_rx_en, cfg_mac_tx_en, cfg_ifg};
                        12'h070: r_data_q <= perf_cycles;
                        12'h074: r_data_q <= perf_nic_r;
                        12'h078: r_data_q <= perf_nic_w;
                        12'h07C: r_data_q <= perf_nic_await;
                        12'h080: r_data_q <= perf_nic_wwait;
                        12'h084: r_data_q <= perf_ddr_r;
                        12'h088: r_data_q <= perf_ddr_w;
                        12'h08C: r_data_q <= perf_ddr_arwait;
                        12'h090: r_data_q <= perf_ddr_wwait;
                        default: r_data_q <= 32'd0;
                    endcase
                end
            end
        end
    end

    // =========================================================================
    // Bus-occupancy counters (free-running; software takes differences)
    // =========================================================================
    logic [31:0] perf_cycles, perf_nic_r, perf_nic_w, perf_nic_await, perf_nic_wwait;
    logic [31:0] perf_ddr_r, perf_ddr_w, perf_ddr_arwait, perf_ddr_wwait;
    always_ff @(posedge clk) begin
        if (rst) begin
            perf_cycles <= '0; perf_nic_r <= '0; perf_nic_w <= '0; perf_nic_await <= '0; perf_nic_wwait <= '0;
            perf_ddr_r <= '0; perf_ddr_w <= '0; perf_ddr_arwait <= '0; perf_ddr_wwait <= '0;
        end else begin
            perf_cycles <= perf_cycles + 32'd1;
            if (m_axi_rvalid & m_axi_rready)                  perf_nic_r      <= perf_nic_r      + 32'd1;
            if (m_axi_wvalid & m_axi_wready)                  perf_nic_w      <= perf_nic_w      + 32'd1;
            if ((m_axi_arvalid & ~m_axi_arready) | (m_axi_awvalid & ~m_axi_awready))
                                                              perf_nic_await  <= perf_nic_await  + 32'd1;
            if (m_axi_wvalid & ~m_axi_wready)                 perf_nic_wwait  <= perf_nic_wwait  + 32'd1;
            if (perf_ddr_rv & perf_ddr_rr)                    perf_ddr_r      <= perf_ddr_r      + 32'd1;
            if (perf_ddr_wv & perf_ddr_wr)                    perf_ddr_w      <= perf_ddr_w      + 32'd1;
            if (perf_ddr_arv & ~perf_ddr_arr)                 perf_ddr_arwait <= perf_ddr_arwait + 32'd1;
            if (perf_ddr_wv & ~perf_ddr_wr)                   perf_ddr_wwait  <= perf_ddr_wwait  + 32'd1;
        end
    end

endmodule

`default_nettype wire
