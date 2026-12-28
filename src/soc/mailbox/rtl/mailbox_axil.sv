// mailbox_axil: the mailbox between the two zones, one AXI4-Lite port each.
//
//   s_*   secure zone (the C1 core)
//   ns_*  application zone (C2, through an AXI4 to AXI4-Lite bridge)
//
// Which zone an access comes from is fixed by the port it arrives on; no
// signal driven by software or by either core carries it. Everything the
// mailbox does (registers, ownership, pointer check, protocol) is in
// mailbox_core, unchanged; this module only turns the two ports into the
// core's one register port:
//   - one access per cycle, the secure port first when both are waiting;
//   - a write reaches the core only as a full, aligned 32-bit word; a write
//     with other strobes and any access at an unaligned address get SLVERR
//     and do nothing (not counted in VIOL_CNT either);
//   - a write the core blocks on ownership or state still gets OKAY, as on
//     the Wishbone mailbox: it is counted in VIOL_CNT and has no effect.
//
// Both ports are in the clk domain.
module mailbox_axil
  import mailbox_pkg::*;
#(
  // Memory the application zone may hand over (pointer check), and the
  // secure zone's own memory, as mailbox_core takes them.
  parameter logic [31:0] NS_MEM_BASE  = 32'h8500_0000,
  parameter logic [31:0] NS_MEM_LIMIT = 32'h85FF_FFFF,
  parameter logic [31:0] S_MEM_BASE   = 32'h0000_0000,
  parameter logic [31:0] S_MEM_LIMIT  = 32'h7FFF_FFFF
)(
  input  logic        clk,
  input  logic        rst_n,

  // ---- secure port
  input  logic [31:0] s_awaddr,
  input  logic        s_awvalid,
  output logic        s_awready,
  input  logic [31:0] s_wdata,
  input  logic [3:0]  s_wstrb,
  input  logic        s_wvalid,
  output logic        s_wready,
  output logic [1:0]  s_bresp,
  output logic        s_bvalid,
  input  logic        s_bready,
  input  logic [31:0] s_araddr,
  input  logic        s_arvalid,
  output logic        s_arready,
  output logic [31:0] s_rdata,
  output logic [1:0]  s_rresp,
  output logic        s_rvalid,
  input  logic        s_rready,

  // ---- application-zone port
  input  logic [31:0] ns_awaddr,
  input  logic        ns_awvalid,
  output logic        ns_awready,
  input  logic [31:0] ns_wdata,
  input  logic [3:0]  ns_wstrb,
  input  logic        ns_wvalid,
  output logic        ns_wready,
  output logic [1:0]  ns_bresp,
  output logic        ns_bvalid,
  input  logic        ns_bready,
  input  logic [31:0] ns_araddr,
  input  logic        ns_arvalid,
  output logic        ns_arready,
  output logic [31:0] ns_rdata,
  output logic [1:0]  ns_rresp,
  output logic        ns_rvalid,
  input  logic        ns_rready,

  output logic        ns2s_irq_o,        // request waiting: to the secure core
  output logic        ns2s_abort_irq_o,  // abort asked for the request in flight: to the secure core
  output logic        s2ns_irq_o,        // response ready: to the application zone
  output logic        resp_read_done_o   // pulse: the application zone took the response
);
  // per port: 0 = secure, 1 = application zone
  logic [1:0]       req, we, ack, bad;
  logic [1:0][7:0]  addr;
  logic [1:0][31:0] wdata;
  logic [1:0][3:0]  wstrb;
  logic [31:0]      core_rdata;

  c1s_axil_regs #(.AW(8)) u_s (
      .clk, .rst_n,
      .s_awaddr, .s_awvalid, .s_awready, .s_wdata, .s_wstrb, .s_wvalid, .s_wready,
      .s_bresp, .s_bvalid, .s_bready, .s_araddr, .s_arvalid, .s_arready,
      .s_rdata, .s_rresp, .s_rvalid, .s_rready,
      .reg_req_o(req[0]), .reg_we_o(we[0]), .reg_addr_o(addr[0]),
      .reg_wdata_o(wdata[0]), .reg_wstrb_o(wstrb[0]),
      .reg_ack_i(ack[0]), .reg_rdata_i(core_rdata), .reg_err_i(bad[0]));

  c1s_axil_regs #(.AW(8)) u_ns (
      .clk, .rst_n,
      .s_awaddr(ns_awaddr), .s_awvalid(ns_awvalid), .s_awready(ns_awready),
      .s_wdata(ns_wdata), .s_wstrb(ns_wstrb), .s_wvalid(ns_wvalid), .s_wready(ns_wready),
      .s_bresp(ns_bresp), .s_bvalid(ns_bvalid), .s_bready(ns_bready),
      .s_araddr(ns_araddr), .s_arvalid(ns_arvalid), .s_arready(ns_arready),
      .s_rdata(ns_rdata), .s_rresp(ns_rresp), .s_rvalid(ns_rvalid), .s_rready(ns_rready),
      .reg_req_o(req[1]), .reg_we_o(we[1]), .reg_addr_o(addr[1]),
      .reg_wdata_o(wdata[1]), .reg_wstrb_o(wstrb[1]),
      .reg_ack_i(ack[1]), .reg_rdata_i(core_rdata), .reg_err_i(bad[1]));

  // one access per cycle, done in the cycle it is granted
  logic sel_ns;
  assign sel_ns = !req[0];
  assign ack[0] = req[0];
  assign ack[1] = req[1] && !req[0];

  for (genvar p = 0; p < 2; p++) begin : g_bad
    assign bad[p] = (addr[p][1:0] != 2'b00) || (we[p] && wstrb[p] != 4'hF);
  end

  mailbox_core #(
      .NS_MEM_BASE (NS_MEM_BASE), .NS_MEM_LIMIT (NS_MEM_LIMIT),
      .S_MEM_BASE  (S_MEM_BASE),  .S_MEM_LIMIT  (S_MEM_LIMIT)
  ) u_core (
      .clk_i            (clk),
      .rst_ni           (rst_n),
      .reg_addr_i       (addr[sel_ns]),
      .reg_wdata_i      (wdata[sel_ns]),
      .reg_rdata_o      (core_rdata),
      .reg_we_i         (ack[sel_ns] && we[sel_ns] && !bad[sel_ns]),
      .reg_nonsecure_i  (sel_ns),
      .ns2s_irq_o,
      .s2ns_irq_o,
      .ns2s_abort_irq_o,
      .resp_read_done_o
  );
endmodule
