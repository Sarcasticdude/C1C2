// c1c2_zone: everything C1C2 adds to the Concordia-2 SoC, as one block.
//
//   secure zone (c1c2_secure: C1 v2 core, its memories, TRNG, console UART,
//   timer, system control)  <->  mailbox (mailbox_axil)  <->  application zone
//
// To the application zone's crossbar this block is
//   - one slave, the mailbox's application-side registers (mbx_*, 64-bit
//     AXI4 as the crossbar gives it; one 4 KB window), and
//   - one master, the secure core's reach into the application zone (c1m_*:
//     DDR, and before APP_LOCK also the device registers).
// Besides those: the mailbox interrupt to the application core's PLIC, and
// the two controls the secure core has over the application core (reset
// release, debug enable).
//
// Addresses:
//   mailbox, application side   wherever the crossbar maps mbx_*
//   mailbox, secure side        0x2000_0500 in the secure core's map
//   shared window               SHARED_BASE .. SHARED_LIMIT of the DDR: the only
//                               memory the mailbox accepts pointers into and
//                               the only one the secure core reaches after
//                               APP_LOCK. The application core must use it
//                               uncached.
//
// One clock. rst_n must not include the application core's debug reset.
module c1c2_zone #(
    parameter int unsigned XBAR_ID_W      = 6,
    parameter logic [31:0] APP_DDR_BASE   = 32'h8000_0000,
    parameter logic [31:0] APP_DDR_LIMIT  = 32'h9FFF_FFFF,
    parameter logic [31:0] SHARED_BASE    = 32'h8500_0000,
    parameter logic [31:0] SHARED_LIMIT   = 32'h85FF_FFFF
)(
    input  logic                 clk,
    input  logic                 rst_n,

    // secure core's console and alerts
    output logic                 c1_uart_tx_o,
    input  logic                 c1_uart_rx_i,
    output logic                 c1_alert_fatal_o,
    output logic                 c1_alert_recov_o,

    // to the application core
    output logic                 c2_release_o,     // 1: out of reset
    output logic                 c2_debug_en_o,    // 1: its debug module may work
    output logic                 app_lock_o,
    output logic                 mbx_irq_o,        // mailbox: response ready (PLIC source)

    // crossbar slave: mailbox registers, application side
    input  logic                 mbx_awvalid,
    output logic                 mbx_awready,
    input  logic [31:0]          mbx_awaddr,
    input  logic [XBAR_ID_W-1:0] mbx_awid,
    input  logic [7:0]           mbx_awlen,
    input  logic                 mbx_wvalid,
    output logic                 mbx_wready,
    input  logic [63:0]          mbx_wdata,
    input  logic [7:0]           mbx_wstrb,
    input  logic                 mbx_wlast,
    output logic                 mbx_bvalid,
    input  logic                 mbx_bready,
    output logic [1:0]           mbx_bresp,
    output logic [XBAR_ID_W-1:0] mbx_bid,
    input  logic                 mbx_arvalid,
    output logic                 mbx_arready,
    input  logic [31:0]          mbx_araddr,
    input  logic [XBAR_ID_W-1:0] mbx_arid,
    input  logic [7:0]           mbx_arlen,
    output logic                 mbx_rvalid,
    input  logic                 mbx_rready,
    output logic [63:0]          mbx_rdata,
    output logic [XBAR_ID_W-1:0] mbx_rid,
    output logic                 mbx_rlast,
    output logic [1:0]           mbx_rresp,

    // crossbar master: the secure core's accesses to the application zone
    output logic [31:0]          c1m_awaddr,
    output logic                 c1m_awvalid,
    input  logic                 c1m_awready,
    output logic [63:0]          c1m_wdata,
    output logic [7:0]           c1m_wstrb,
    output logic                 c1m_wvalid,
    input  logic                 c1m_wready,
    input  logic [1:0]           c1m_bresp,
    input  logic                 c1m_bvalid,
    output logic                 c1m_bready,
    output logic [31:0]          c1m_araddr,
    output logic                 c1m_arvalid,
    input  logic                 c1m_arready,
    input  logic [63:0]          c1m_rdata,
    input  logic [1:0]           c1m_rresp,
    input  logic                 c1m_rvalid,
    output logic                 c1m_rready
);
  // ---- secure zone
  logic [31:0] s_awaddr, s_wdata, s_araddr, s_rdata, e_awaddr, e_wdata, e_araddr, e_rdata;
  logic [3:0]  s_wstrb, e_wstrb;
  logic [1:0]  s_bresp, s_rresp, e_bresp, e_rresp;
  logic        s_awvalid, s_awready, s_wvalid, s_wready, s_bvalid, s_bready;
  logic        s_arvalid, s_arready, s_rvalid, s_rready;
  logic        e_awvalid, e_awready, e_wvalid, e_wready, e_bvalid, e_bready;
  logic        e_arvalid, e_arready, e_rvalid, e_rready;
  logic        ns2s_irq, ns2s_abort_irq;

  c1c2_secure #(
      .APP_DDR_BASE(APP_DDR_BASE), .APP_DDR_LIMIT(APP_DDR_LIMIT),
      .SHARED_BASE(SHARED_BASE), .SHARED_LIMIT(SHARED_LIMIT)
  ) u_secure (
      .clk, .rst_n,
      .uart_tx_o(c1_uart_tx_o), .uart_rx_i(c1_uart_rx_i),
      .mbx_irq_i(ns2s_irq), .mbx_abort_irq_i(ns2s_abort_irq),
      .alert_fatal_o(c1_alert_fatal_o), .alert_recov_o(c1_alert_recov_o),
      .c2_release_o, .app_lock_o, .c2_debug_en_o,
      .mbx_awaddr(s_awaddr), .mbx_awprot(), .mbx_awvalid(s_awvalid), .mbx_awready(s_awready),
      .mbx_wdata(s_wdata), .mbx_wstrb(s_wstrb), .mbx_wvalid(s_wvalid), .mbx_wready(s_wready),
      .mbx_bresp(s_bresp), .mbx_bvalid(s_bvalid), .mbx_bready(s_bready),
      .mbx_araddr(s_araddr), .mbx_arprot(), .mbx_arvalid(s_arvalid), .mbx_arready(s_arready),
      .mbx_rdata(s_rdata), .mbx_rresp(s_rresp), .mbx_rvalid(s_rvalid), .mbx_rready(s_rready),
      .ext_awaddr(e_awaddr), .ext_awprot(), .ext_awvalid(e_awvalid), .ext_awready(e_awready),
      .ext_wdata(e_wdata), .ext_wstrb(e_wstrb), .ext_wvalid(e_wvalid), .ext_wready(e_wready),
      .ext_bresp(e_bresp), .ext_bvalid(e_bvalid), .ext_bready(e_bready),
      .ext_araddr(e_araddr), .ext_arprot(), .ext_arvalid(e_arvalid), .ext_arready(e_arready),
      .ext_rdata(e_rdata), .ext_rresp(e_rresp), .ext_rvalid(e_rvalid), .ext_rready(e_rready));

  c1c2_axil2axi64 u_c1m (
      .clk, .rst_n,
      .s_awaddr(e_awaddr), .s_awvalid(e_awvalid), .s_awready(e_awready),
      .s_wdata(e_wdata), .s_wstrb(e_wstrb), .s_wvalid(e_wvalid), .s_wready(e_wready),
      .s_bresp(e_bresp), .s_bvalid(e_bvalid), .s_bready(e_bready),
      .s_araddr(e_araddr), .s_arvalid(e_arvalid), .s_arready(e_arready),
      .s_rdata(e_rdata), .s_rresp(e_rresp), .s_rvalid(e_rvalid), .s_rready(e_rready),
      .m_awaddr(c1m_awaddr), .m_awvalid(c1m_awvalid), .m_awready(c1m_awready),
      .m_wdata(c1m_wdata), .m_wstrb(c1m_wstrb), .m_wvalid(c1m_wvalid), .m_wready(c1m_wready),
      .m_bresp(c1m_bresp), .m_bvalid(c1m_bvalid), .m_bready(c1m_bready),
      .m_araddr(c1m_araddr), .m_arvalid(c1m_arvalid), .m_arready(c1m_arready),
      .m_rdata(c1m_rdata), .m_rresp(c1m_rresp), .m_rvalid(c1m_rvalid), .m_rready(c1m_rready));

  // ---- mailbox, application side: crossbar AXI4 (64-bit) -> AXI4-Lite (32-bit)
  logic [31:0] n_awaddr, n_wdata, n_araddr, n_rdata;
  logic [3:0]  n_wstrb;
  logic [1:0]  n_bresp, n_rresp;
  logic        n_awvalid, n_awready, n_wvalid, n_wready, n_bvalid, n_bready;
  logic        n_arvalid, n_arready, n_rvalid, n_rready;

  // synchronous reset for the bridge, released two clocks after rst_n
  logic [1:0] rst_sync_q;
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) rst_sync_q <= 2'b11;
    else        rst_sync_q <= {rst_sync_q[0], 1'b0};
  end

  dma_lite_bridge #(.ID_WIDTH(XBAR_ID_W)) u_mbx_bridge (
      .clk, .rst(rst_sync_q[1]),
      .awvalid(mbx_awvalid), .awready(mbx_awready), .awaddr(mbx_awaddr), .awid(mbx_awid),
      .awlen(mbx_awlen), .wvalid(mbx_wvalid), .wready(mbx_wready), .wdata(mbx_wdata),
      .wstrb(mbx_wstrb), .wlast(mbx_wlast), .bvalid(mbx_bvalid), .bready(mbx_bready),
      .bresp(mbx_bresp), .bid(mbx_bid), .arvalid(mbx_arvalid), .arready(mbx_arready),
      .araddr(mbx_araddr), .arid(mbx_arid), .arlen(mbx_arlen), .rvalid(mbx_rvalid),
      .rready(mbx_rready), .rdata(mbx_rdata), .rid(mbx_rid), .rlast(mbx_rlast), .rresp(mbx_rresp),
      .l_awaddr(n_awaddr), .l_awvalid(n_awvalid), .l_awready(n_awready),
      .l_wdata(n_wdata), .l_wstrb(n_wstrb), .l_wvalid(n_wvalid), .l_wready(n_wready),
      .l_bresp(n_bresp), .l_bvalid(n_bvalid), .l_bready(n_bready),
      .l_araddr(n_araddr), .l_arvalid(n_arvalid), .l_arready(n_arready),
      .l_rdata(n_rdata), .l_rresp(n_rresp), .l_rvalid(n_rvalid), .l_rready(n_rready));

  // ---- mailbox
  mailbox_axil #(
      .NS_MEM_BASE(SHARED_BASE), .NS_MEM_LIMIT(SHARED_LIMIT),
      .S_MEM_BASE(32'h0000_0000), .S_MEM_LIMIT(32'h7FFF_FFFF)
  ) u_mailbox (
      .clk, .rst_n,
      .s_awaddr, .s_awvalid, .s_awready, .s_wdata, .s_wstrb, .s_wvalid, .s_wready,
      .s_bresp, .s_bvalid, .s_bready, .s_araddr, .s_arvalid, .s_arready,
      .s_rdata, .s_rresp, .s_rvalid, .s_rready,
      .ns_awaddr(n_awaddr), .ns_awvalid(n_awvalid), .ns_awready(n_awready),
      .ns_wdata(n_wdata), .ns_wstrb(n_wstrb), .ns_wvalid(n_wvalid), .ns_wready(n_wready),
      .ns_bresp(n_bresp), .ns_bvalid(n_bvalid), .ns_bready(n_bready),
      .ns_araddr(n_araddr), .ns_arvalid(n_arvalid), .ns_arready(n_arready),
      .ns_rdata(n_rdata), .ns_rresp(n_rresp), .ns_rvalid(n_rvalid), .ns_rready(n_rready),
      .ns2s_irq_o(ns2s_irq), .ns2s_abort_irq_o(ns2s_abort_irq),
      .s2ns_irq_o(mbx_irq_o), .resp_read_done_o());
endmodule
