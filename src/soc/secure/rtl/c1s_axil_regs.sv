// c1s_axil_regs: AXI4-Lite slave front end for a register block.
//
// Each AXI access becomes one request on a small register port: reg_req is
// held with reg_we / reg_addr / reg_wdata / reg_wstrb stable until a cycle
// in which reg_ack is high; the block performs the access in that cycle and
// gives reg_rdata (reads) and reg_err with it. A block that answers at once
// ties reg_ack to reg_req. Writes go before reads when both are waiting.
//
// reg_addr is the byte address as the master sent it (low bits included), so
// a block with byte-wide registers can tell which byte a read wants.
module c1s_axil_regs #(
    parameter int AW = 12
)(
    input  logic          clk,
    input  logic          rst_n,

    input  logic [31:0]   s_awaddr,
    input  logic          s_awvalid,
    output logic          s_awready,
    input  logic [31:0]   s_wdata,
    input  logic [3:0]    s_wstrb,
    input  logic          s_wvalid,
    output logic          s_wready,
    output logic [1:0]    s_bresp,
    output logic          s_bvalid,
    input  logic          s_bready,
    input  logic [31:0]   s_araddr,
    input  logic          s_arvalid,
    output logic          s_arready,
    output logic [31:0]   s_rdata,
    output logic [1:0]    s_rresp,
    output logic          s_rvalid,
    input  logic          s_rready,

    output logic          reg_req_o,
    output logic          reg_we_o,
    output logic [AW-1:0] reg_addr_o,
    output logic [31:0]   reg_wdata_o,
    output logic [3:0]    reg_wstrb_o,
    input  logic          reg_ack_i,
    input  logic [31:0]   reg_rdata_i,
    input  logic          reg_err_i
);
  localparam logic [1:0] OKAY = 2'b00, SLVERR = 2'b10;

  logic          aw_v_q, w_v_q, ar_v_q, b_v_q, r_v_q, b_err_q, r_err_q;
  logic [AW-1:0] aw_q, ar_q;
  logic [31:0]   wd_q, rd_q;
  logic [3:0]    ws_q;

  assign s_awready = !aw_v_q;
  assign s_wready  = !w_v_q;
  assign s_arready = !ar_v_q;
  assign s_bvalid  = b_v_q;
  assign s_bresp   = b_err_q ? SLVERR : OKAY;
  assign s_rvalid  = r_v_q;
  assign s_rresp   = r_err_q ? SLVERR : OKAY;
  assign s_rdata   = rd_q;

  logic wr_pend, rd_pend;
  assign wr_pend = aw_v_q && w_v_q && !b_v_q;
  assign rd_pend = ar_v_q && !r_v_q;

  assign reg_req_o   = wr_pend || rd_pend;
  assign reg_we_o    = wr_pend;
  assign reg_addr_o  = wr_pend ? aw_q : ar_q;
  assign reg_wdata_o = wd_q;
  assign reg_wstrb_o = ws_q;

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      aw_v_q <= 1'b0; w_v_q <= 1'b0; ar_v_q <= 1'b0;
      b_v_q  <= 1'b0; r_v_q <= 1'b0; b_err_q <= 1'b0; r_err_q <= 1'b0;
      aw_q <= '0; ar_q <= '0; wd_q <= '0; rd_q <= '0; ws_q <= '0;
    end else begin
      if (s_awvalid && s_awready) begin aw_v_q <= 1'b1; aw_q <= s_awaddr[AW-1:0]; end
      if (s_wvalid  && s_wready)  begin w_v_q  <= 1'b1; wd_q <= s_wdata; ws_q <= s_wstrb; end
      if (s_arvalid && s_arready) begin ar_v_q <= 1'b1; ar_q <= s_araddr[AW-1:0]; end
      if (s_bvalid  && s_bready)  b_v_q <= 1'b0;
      if (s_rvalid  && s_rready)  r_v_q <= 1'b0;
      if (reg_req_o && reg_ack_i) begin
        if (wr_pend) begin
          aw_v_q <= 1'b0; w_v_q <= 1'b0; b_v_q <= 1'b1; b_err_q <= reg_err_i;
        end else begin
          ar_v_q <= 1'b0; r_v_q <= 1'b1; r_err_q <= reg_err_i; rd_q <= reg_rdata_i;
        end
      end
    end
  end
endmodule
