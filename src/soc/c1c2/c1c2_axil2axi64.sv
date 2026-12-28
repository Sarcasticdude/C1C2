// c1c2_axil2axi64: the secure core's AXI4-Lite master port (32-bit data) onto
// a 64-bit AXI4 port of the application zone's crossbar.
//
// Every access is one beat. As the application core's own uncached accesses
// do, the beat is 8 bytes wide (AxSIZE = 3) with only the strobes of the
// addressed 32-bit half set, and address bit 2 names the half; the slaves
// behind the crossbar are proven with exactly this.
// Address: to memory (MEM_BASE/MEM_MASK) it goes out aligned to the 8-byte
// beat, as the application core's uncached path sends it; a memory need not
// cope with anything else (the behavioural DDR model does not). Anywhere else
// it goes out as the secure core gave it, low bits included: the byte-wide
// devices over there (the UART) pick the register a read wants from them.
//
// One write and one read at a time. A write's data waits for its address,
// because the address decides the half; a second address is held back
// until that data has gone.
module c1c2_axil2axi64 #(
    parameter logic [31:0] MEM_BASE = 32'h8000_0000,
    parameter logic [31:0] MEM_MASK = 32'h8000_0000
)(
    input  logic        clk,
    input  logic        rst_n,

    // AXI4-Lite slave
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

    // AXI4 master, single beats (ID 0, LEN 0, SIZE 3, INCR are constants at
    // the crossbar port)
    output logic [31:0] m_awaddr,
    output logic        m_awvalid,
    input  logic        m_awready,
    output logic [63:0] m_wdata,
    output logic [7:0]  m_wstrb,
    output logic        m_wvalid,
    input  logic        m_wready,
    input  logic [1:0]  m_bresp,
    input  logic        m_bvalid,
    output logic        m_bready,
    output logic [31:0] m_araddr,
    output logic        m_arvalid,
    input  logic        m_arready,
    input  logic [63:0] m_rdata,
    input  logic [1:0]  m_rresp,
    input  logic        m_rvalid,
    output logic        m_rready
);
  logic aw_seen_q, w_hi_q, r_busy_q, r_hi_q;

  function automatic logic [31:0] out_addr(input logic [31:0] a);
    return ((a & MEM_MASK) == MEM_BASE) ? {a[31:3], 3'b000} : a;
  endfunction

  assign m_awaddr  = out_addr(s_awaddr);
  assign m_awvalid = s_awvalid && !aw_seen_q;
  assign s_awready = m_awready && !aw_seen_q;

  assign m_wdata   = {2{s_wdata}};
  assign m_wstrb   = w_hi_q ? {s_wstrb, 4'b0000} : {4'b0000, s_wstrb};
  assign m_wvalid  = s_wvalid && aw_seen_q;
  assign s_wready  = m_wready && aw_seen_q;

  assign s_bresp   = m_bresp;
  assign s_bvalid  = m_bvalid;
  assign m_bready  = s_bready;

  assign m_araddr  = out_addr(s_araddr);
  assign m_arvalid = s_arvalid && !r_busy_q;
  assign s_arready = m_arready && !r_busy_q;

  assign s_rdata   = r_hi_q ? m_rdata[63:32] : m_rdata[31:0];
  assign s_rresp   = m_rresp;
  assign s_rvalid  = m_rvalid && r_busy_q;
  assign m_rready  = s_rready && r_busy_q;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      aw_seen_q <= 1'b0; w_hi_q <= 1'b0; r_busy_q <= 1'b0; r_hi_q <= 1'b0;
    end else begin
      if (m_awvalid && m_awready) begin aw_seen_q <= 1'b1; w_hi_q <= s_awaddr[2]; end
      else if (m_wvalid && m_wready) aw_seen_q <= 1'b0;
      if (m_arvalid && m_arready) begin r_busy_q <= 1'b1; r_hi_q <= s_araddr[2]; end
      else if (m_rvalid && m_rready) r_busy_q <= 1'b0;
    end
  end
endmodule
