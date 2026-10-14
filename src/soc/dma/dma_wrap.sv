// =============================================================================
// dma_wrap -- the DMA with flat AXI ports for the Concordia-2 crossbar
// =============================================================================
//   s_*  AXI4 slave, 64-bit, from the crossbar (slave port 7): the DMA registers.
//        dma_lite_bridge turns it into the DMA's 32-bit AXI4-Lite register port.
//   m_*  AXI4 master, 64-bit, to the crossbar (master port 3): the DMA's copies.
//        One 8-byte beat per access (LEN 0, AxSIZE 3), one transaction at a time.
// The DMA is built without DMA_STREAM (docs/DMA_INTEGRATION_PLAN.md): 64-bit data,
// 8-byte narrow transfers, no AXI-Stream path. The crossbar has 32-bit addresses; a DMA
// address with non-zero bits [63:32] is sent to address 0, which no slave decodes, so the
// crossbar's error slave answers DECERR and the DMA stops with a bus error.
// =============================================================================
`ifdef DMA_STREAM
  `error "dma_wrap: the SoC DMA is 64-bit narrow only; do not define DMA_STREAM"
`endif
module dma_wrap #(
    parameter int unsigned SLV_ID_WIDTH = 6,    // crossbar slave-side ID width
    parameter int unsigned MST_ID_WIDTH = 4     // crossbar master-side ID width
) (
    input  logic                     clk,
    input  logic                     rst_n,     // active low

    // ---- AXI4 slave: registers ----
    input  logic                     s_awvalid,
    output logic                     s_awready,
    input  logic [31:0]              s_awaddr,
    input  logic [SLV_ID_WIDTH-1:0]  s_awid,
    input  logic [7:0]               s_awlen,
    input  logic                     s_wvalid,
    output logic                     s_wready,
    input  logic [63:0]              s_wdata,
    input  logic [7:0]               s_wstrb,
    input  logic                     s_wlast,
    output logic                     s_bvalid,
    input  logic                     s_bready,
    output logic [1:0]               s_bresp,
    output logic [SLV_ID_WIDTH-1:0]  s_bid,
    input  logic                     s_arvalid,
    output logic                     s_arready,
    input  logic [31:0]              s_araddr,
    input  logic [SLV_ID_WIDTH-1:0]  s_arid,
    input  logic [7:0]               s_arlen,
    output logic                     s_rvalid,
    input  logic                     s_rready,
    output logic [63:0]              s_rdata,
    output logic [SLV_ID_WIDTH-1:0]  s_rid,
    output logic                     s_rlast,
    output logic [1:0]               s_rresp,

    // ---- AXI4 master: data ----
    output logic [MST_ID_WIDTH-1:0]  m_awid,
    output logic [31:0]              m_awaddr,
    output logic [7:0]               m_awlen,
    output logic [2:0]               m_awsize,
    output logic [1:0]               m_awburst,
    output logic                     m_awlock,
    output logic [3:0]               m_awcache,
    output logic [2:0]               m_awprot,
    output logic [3:0]               m_awregion,
    output logic [3:0]               m_awqos,
    output logic                     m_awvalid,
    input  logic                     m_awready,
    output logic [63:0]              m_wdata,
    output logic [7:0]               m_wstrb,
    output logic                     m_wlast,
    output logic                     m_wvalid,
    input  logic                     m_wready,
    input  logic [MST_ID_WIDTH-1:0]  m_bid,
    input  logic [1:0]               m_bresp,
    input  logic                     m_bvalid,
    output logic                     m_bready,
    output logic [MST_ID_WIDTH-1:0]  m_arid,
    output logic [31:0]              m_araddr,
    output logic [7:0]               m_arlen,
    output logic [2:0]               m_arsize,
    output logic [1:0]               m_arburst,
    output logic                     m_arlock,
    output logic [3:0]               m_arcache,
    output logic [2:0]               m_arprot,
    output logic [3:0]               m_arregion,
    output logic [3:0]               m_arqos,
    output logic                     m_arvalid,
    input  logic                     m_arready,
    input  logic [MST_ID_WIDTH-1:0]  m_rid,
    input  logic [63:0]              m_rdata,
    input  logic [1:0]               m_rresp,
    input  logic                     m_rlast,
    input  logic                     m_rvalid,
    output logic                     m_rready,

    // ---- interrupts (level), alert ----
    output logic                     intr_done_o,
    output logic                     intr_chunk_done_o,
    output logic                     intr_error_o,
    output logic                     alert_o
);
    import dma_pkg::*;

    AXI_LITE #(.AXI_ADDR_WIDTH(32), .AXI_DATA_WIDTH(32)) lite ();
    AXI_BUS  #(.AXI_ADDR_WIDTH(DMA_AXI_ADDR_WIDTH), .AXI_DATA_WIDTH(DMA_AXI_DATA_WIDTH),
               .AXI_ID_WIDTH(DMA_AXI_ID_WIDTH),     .AXI_USER_WIDTH(DMA_AXI_USER_WIDTH)) axi ();
    AXI_STREAM_BUS #(.DataWidth(DMA_AXIS_DATA_WIDTH), .IdWidth(DMA_AXIS_ID_WIDTH),
                     .DestWidth(DMA_AXIS_DEST_WIDTH), .UserWidth(DMA_AXIS_USER_WIDTH)) mm2s ();
    AXI_STREAM_BUS #(.DataWidth(DMA_AXIS_DATA_WIDTH), .IdWidth(DMA_AXIS_ID_WIDTH),
                     .DestWidth(DMA_AXIS_DEST_WIDTH), .UserWidth(DMA_AXIS_USER_WIDTH)) s2mm ();

    // ---- register bridge ----
    dma_lite_bridge #(.ID_WIDTH(SLV_ID_WIDTH)) u_bridge (
        .clk, .rst (~rst_n),
        .awvalid (s_awvalid), .awready (s_awready), .awaddr (s_awaddr), .awid (s_awid), .awlen (s_awlen),
        .wvalid  (s_wvalid),  .wready  (s_wready),  .wdata  (s_wdata),  .wstrb (s_wstrb), .wlast (s_wlast),
        .bvalid  (s_bvalid),  .bready  (s_bready),  .bresp  (s_bresp),  .bid   (s_bid),
        .arvalid (s_arvalid), .arready (s_arready), .araddr (s_araddr), .arid (s_arid), .arlen (s_arlen),
        .rvalid  (s_rvalid),  .rready  (s_rready),  .rdata  (s_rdata),  .rid  (s_rid),
        .rlast   (s_rlast),   .rresp   (s_rresp),
        .l_awaddr  (lite.aw_addr),  .l_awvalid (lite.aw_valid), .l_awready (lite.aw_ready),
        .l_wdata   (lite.w_data),   .l_wstrb   (lite.w_strb),   .l_wvalid  (lite.w_valid),
        .l_wready  (lite.w_ready),
        .l_bresp   (lite.b_resp),   .l_bvalid  (lite.b_valid),  .l_bready  (lite.b_ready),
        .l_araddr  (lite.ar_addr),  .l_arvalid (lite.ar_valid), .l_arready (lite.ar_ready),
        .l_rdata   (lite.r_data),   .l_rresp   (lite.r_resp),   .l_rvalid  (lite.r_valid),
        .l_rready  (lite.r_ready)
    );
    assign lite.aw_prot = 3'b000;
    assign lite.ar_prot = 3'b000;

    // ---- the DMA ----
    prim_alert_pkg::alert_rx_t [0:0] alert_rx;
    prim_alert_pkg::alert_tx_t [0:0] alert_tx;
    assign alert_rx[0] = prim_alert_pkg::ALERT_RX_DEFAULT;    // all-zero would trip the integrity check
    assign alert_o     = alert_tx[0].alert_p;
    top_racl_pkg::racl_error_log_t racl_error;

    dma #(.EnableRacl(1'b0)) u_dma (
        .clk_i                 (clk),
        .rst_ni                (rst_n),
        .intr_dma_done_o       (intr_done_o),
        .intr_dma_chunk_done_o (intr_chunk_done_o),
        .intr_dma_error_o      (intr_error_o),
        .alert_rx_i            (alert_rx),
        .alert_tx_o            (alert_tx),
        .racl_policies_i       (top_racl_pkg::RACL_POLICY_VEC_DEFAULT),
        .racl_role_i           ('0),
        .racl_container_uid_i  ('0),
        .racl_error_o          (racl_error),
        .axi_lite_s            (lite),
        .axi_m                 (axi),
        .mm2s_axis             (mm2s),
        .s2mm_axis             (s2mm)
    );

    // stream ports (not built without DMA_STREAM): S2MM never offers data
    assign mm2s.tready = 1'b0;
    assign s2mm.tvalid = 1'b0;
    assign s2mm.tdata  = '0;
    assign s2mm.tstrb  = '0;
    assign s2mm.tkeep  = '0;
    assign s2mm.tlast  = 1'b0;
    assign s2mm.tid    = '0;
    assign s2mm.tdest  = '0;
    assign s2mm.tuser  = '0;

    // ---- AXI4 master to the crossbar ----
    wire aw_hi = |axi.aw_addr[63:32];
    wire ar_hi = |axi.ar_addr[63:32];
    assign m_awid     = axi.aw_id;
    assign m_awaddr   = aw_hi ? 32'h0 : axi.aw_addr[31:0];
    assign m_awlen    = axi.aw_len;
    assign m_awsize   = axi.aw_size;
    assign m_awburst  = axi.aw_burst;
    assign m_awlock   = axi.aw_lock;
    assign m_awcache  = 4'b0000;              // device-safe: no merging / reordering
    assign m_awprot   = axi.aw_prot;
    assign m_awregion = axi.aw_region;
    assign m_awqos    = axi.aw_qos;
    assign m_awvalid  = axi.aw_valid;
    assign axi.aw_ready = m_awready;
    assign m_wdata    = axi.w_data;
    assign m_wstrb    = axi.w_strb;
    assign m_wlast    = axi.w_last;
    assign m_wvalid   = axi.w_valid;
    assign axi.w_ready = m_wready;
    assign axi.b_id    = m_bid;
    assign axi.b_resp  = m_bresp;
    assign axi.b_user  = '0;
    assign axi.b_valid = m_bvalid;
    assign m_bready    = axi.b_ready;
    assign m_arid     = axi.ar_id;
    assign m_araddr   = ar_hi ? 32'h0 : axi.ar_addr[31:0];
    assign m_arlen    = axi.ar_len;
    assign m_arsize   = axi.ar_size;
    assign m_arburst  = axi.ar_burst;
    assign m_arlock   = axi.ar_lock;
    assign m_arcache  = 4'b0000;
    assign m_arprot   = axi.ar_prot;
    assign m_arregion = axi.ar_region;
    assign m_arqos    = axi.ar_qos;
    assign m_arvalid  = axi.ar_valid;
    assign axi.ar_ready = m_arready;
    assign axi.r_id    = m_rid;
    assign axi.r_data  = m_rdata;
    assign axi.r_resp  = m_rresp;
    assign axi.r_last  = m_rlast;
    assign axi.r_user  = '0;
    assign axi.r_valid = m_rvalid;
    assign m_rready    = axi.r_ready;

    logic unused;
    assign unused = ^{racl_error, alert_tx[0].alert_n, mm2s.tvalid, mm2s.tdata, mm2s.tstrb,
                      mm2s.tkeep, mm2s.tlast, mm2s.tid, mm2s.tdest, mm2s.tuser, s2mm.tready,
                      axi.aw_atop, axi.aw_user, axi.ar_user, axi.w_user};
endmodule
