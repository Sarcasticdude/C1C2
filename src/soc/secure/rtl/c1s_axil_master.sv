// c1s_axil_master: the C1 v2 core's peripheral port as an AXI4-Lite master.
//
// Core side (c1v2_core p_* port): p_req is held, with address, data and byte
// enables stable, until one cycle in which p_ack or p_err is high. The core
// registers p_ack / p_err / p_rdata, so they are driven combinationally from
// the AXI response channel here.
//
// AXI side: one transaction at a time. The address is the byte address the
// core computed (low two bits kept); write data is replicated into the lanes
// named by wstrb. A response of SLVERR or DECERR becomes a bus error.
module c1s_axil_master (
    input  logic        clk,
    input  logic        rst_n,

    input  logic        p_req_i,
    input  logic        p_we_i,
    input  logic [31:0] p_addr_i,
    input  logic [3:0]  p_be_i,
    input  logic [31:0] p_wdata_i,
    output logic [31:0] p_rdata_o,
    output logic        p_ack_o,
    output logic        p_err_o,

    output logic [31:0] m_awaddr,
    output logic [2:0]  m_awprot,
    output logic        m_awvalid,
    input  logic        m_awready,
    output logic [31:0] m_wdata,
    output logic [3:0]  m_wstrb,
    output logic        m_wvalid,
    input  logic        m_wready,
    input  logic [1:0]  m_bresp,
    input  logic        m_bvalid,
    output logic        m_bready,
    output logic [31:0] m_araddr,
    output logic [2:0]  m_arprot,
    output logic        m_arvalid,
    input  logic        m_arready,
    input  logic [31:0] m_rdata,
    input  logic [1:0]  m_rresp,
    input  logic        m_rvalid,
    output logic        m_rready
);
  // address / data phases already accepted for the request in flight
  logic aw_done_q, w_done_q, ar_done_q;

  assign m_awaddr  = p_addr_i;
  assign m_araddr  = p_addr_i;
  assign m_wdata   = p_wdata_i;
  assign m_wstrb   = p_be_i;
  assign m_awprot  = 3'b001;   // privileged, secure, data
  assign m_arprot  = 3'b001;

  assign m_awvalid = p_req_i &&  p_we_i && !aw_done_q;
  assign m_wvalid  = p_req_i &&  p_we_i && !w_done_q;
  assign m_arvalid = p_req_i && !p_we_i && !ar_done_q;
  assign m_bready  = p_req_i &&  p_we_i;
  assign m_rready  = p_req_i && !p_we_i;

  logic b_fire, r_fire;
  assign b_fire = m_bvalid && m_bready;
  assign r_fire = m_rvalid && m_rready;

  assign p_ack_o   = b_fire || r_fire;
  assign p_err_o   = (b_fire && m_bresp[1]) || (r_fire && m_rresp[1]);
  assign p_rdata_o = m_rdata;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      aw_done_q <= 1'b0; w_done_q <= 1'b0; ar_done_q <= 1'b0;
    end else if (b_fire || r_fire) begin
      aw_done_q <= 1'b0; w_done_q <= 1'b0; ar_done_q <= 1'b0;
    end else begin
      if (m_awvalid && m_awready) aw_done_q <= 1'b1;
      if (m_wvalid  && m_wready)  w_done_q  <= 1'b1;
      if (m_arvalid && m_arready) ar_done_q <= 1'b1;
    end
  end
endmodule
