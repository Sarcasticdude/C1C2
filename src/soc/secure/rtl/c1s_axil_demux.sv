// c1s_axil_demux: AXI4-Lite 1-to-N address decoder for the secure-zone bus.
//
// Port i is selected when (addr & MASK[i]) == BASE[i]; the lowest matching
// index wins. An address that matches no port gets a DECERR response from
// here. One write and one read can be in flight at the same time; each
// direction handles one transaction at a time. On the write side the address
// is taken first and the data beat is forwarded after it.
module c1s_axil_demux #(
    parameter int                   N    = 2,
    parameter logic [N-1:0][31:0]   BASE = '0,
    parameter logic [N-1:0][31:0]   MASK = '0
)(
    input  logic                 clk,
    input  logic                 rst_n,

    // from the master
    input  logic [31:0]          s_awaddr,
    input  logic [2:0]           s_awprot,
    input  logic                 s_awvalid,
    output logic                 s_awready,
    input  logic [31:0]          s_wdata,
    input  logic [3:0]           s_wstrb,
    input  logic                 s_wvalid,
    output logic                 s_wready,
    output logic [1:0]           s_bresp,
    output logic                 s_bvalid,
    input  logic                 s_bready,
    input  logic [31:0]          s_araddr,
    input  logic [2:0]           s_arprot,
    input  logic                 s_arvalid,
    output logic                 s_arready,
    output logic [31:0]          s_rdata,
    output logic [1:0]           s_rresp,
    output logic                 s_rvalid,
    input  logic                 s_rready,

    // to the slaves
    output logic [N-1:0][31:0]   m_awaddr,
    output logic [N-1:0][2:0]    m_awprot,
    output logic [N-1:0]         m_awvalid,
    input  logic [N-1:0]         m_awready,
    output logic [N-1:0][31:0]   m_wdata,
    output logic [N-1:0][3:0]    m_wstrb,
    output logic [N-1:0]         m_wvalid,
    input  logic [N-1:0]         m_wready,
    input  logic [N-1:0][1:0]    m_bresp,
    input  logic [N-1:0]         m_bvalid,
    output logic [N-1:0]         m_bready,
    output logic [N-1:0][31:0]   m_araddr,
    output logic [N-1:0][2:0]    m_arprot,
    output logic [N-1:0]         m_arvalid,
    input  logic [N-1:0]         m_arready,
    input  logic [N-1:0][31:0]   m_rdata,
    input  logic [N-1:0][1:0]    m_rresp,
    input  logic [N-1:0]         m_rvalid,
    output logic [N-1:0]         m_rready
);
  localparam logic [1:0] DECERR = 2'b11;

  // one-hot select of the lowest matching port; all zero = no port
  function automatic logic [N-1:0] decode(input logic [31:0] a);
    logic [N-1:0] hit;
    hit = '0;
    for (int i = N - 1; i >= 0; i--)
      if ((a & MASK[i]) == BASE[i]) begin
        hit    = '0;
        hit[i] = 1'b1;
      end
    return hit;
  endfunction

  // ------------------------------------------------------------- write
  typedef enum logic [1:0] {W_ADDR, W_DATA, W_RESP} wstate_e;
  wstate_e      wst_q;
  logic [N-1:0] wsel_q, aw_hit;

  assign aw_hit = decode(s_awaddr);

  always_comb begin
    m_awvalid = '0; m_wvalid = '0; m_bready = '0;
    s_awready = 1'b0; s_wready = 1'b0; s_bvalid = 1'b0; s_bresp = DECERR;
    for (int i = 0; i < N; i++) begin
      m_awaddr[i] = s_awaddr;
      m_awprot[i] = s_awprot;
      m_wdata[i]  = s_wdata;
      m_wstrb[i]  = s_wstrb;
    end
    unique case (wst_q)
      W_ADDR: begin
        m_awvalid = aw_hit & {N{s_awvalid}};
        s_awready = (aw_hit == '0) ? 1'b1 : |(aw_hit & m_awready);
      end
      W_DATA: begin
        m_wvalid = wsel_q & {N{s_wvalid}};
        s_wready = (wsel_q == '0) ? 1'b1 : |(wsel_q & m_wready);
      end
      default: begin   // W_RESP
        m_bready = wsel_q & {N{s_bready}};
        s_bvalid = (wsel_q == '0) ? 1'b1 : |(wsel_q & m_bvalid);
        if (wsel_q != '0) begin
          s_bresp = 2'b00;
          for (int i = 0; i < N; i++) if (wsel_q[i]) s_bresp = m_bresp[i];
        end
      end
    endcase
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      wst_q <= W_ADDR; wsel_q <= '0;
    end else begin
      unique case (wst_q)
        W_ADDR:  if (s_awvalid && s_awready) begin wsel_q <= aw_hit; wst_q <= W_DATA; end
        W_DATA:  if (s_wvalid && s_wready) wst_q <= W_RESP;
        default: if (s_bvalid && s_bready) wst_q <= W_ADDR;
      endcase
    end
  end

  // ------------------------------------------------------------- read
  logic         rbusy_q;
  logic [N-1:0] rsel_q, ar_hit;

  assign ar_hit = decode(s_araddr);

  always_comb begin
    m_arvalid = '0; m_rready = '0;
    s_arready = 1'b0; s_rvalid = 1'b0; s_rresp = DECERR; s_rdata = '0;
    for (int i = 0; i < N; i++) begin
      m_araddr[i] = s_araddr;
      m_arprot[i] = s_arprot;
    end
    if (!rbusy_q) begin
      m_arvalid = ar_hit & {N{s_arvalid}};
      s_arready = (ar_hit == '0) ? 1'b1 : |(ar_hit & m_arready);
    end else begin
      m_rready = rsel_q & {N{s_rready}};
      s_rvalid = (rsel_q == '0) ? 1'b1 : |(rsel_q & m_rvalid);
      if (rsel_q != '0) begin
        s_rresp = 2'b00;
        for (int i = 0; i < N; i++)
          if (rsel_q[i]) begin
            s_rresp = m_rresp[i];
            s_rdata = m_rdata[i];
          end
      end
    end
  end

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      rbusy_q <= 1'b0; rsel_q <= '0;
    end else if (!rbusy_q) begin
      if (s_arvalid && s_arready) begin rsel_q <= ar_hit; rbusy_q <= 1'b1; end
    end else if (s_rvalid && s_rready) begin
      rbusy_q <= 1'b0;
    end
  end
endmodule
