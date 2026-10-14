// Copyright lowRISC contributors (OpenTitan project).
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// AXI4-Lite control-port adapter for the OpenTitan DMA register block.
//
// The external interface is the PULP platform AXI_LITE interface.  The
// adapter intentionally supports one outstanding write response and one
// outstanding read response.  AXI4-Lite does not require a slave to accept
// more than that.  AW and W are captured independently, so either channel may
// arrive first.  B and R payloads are registered and remain stable until the
// master accepts them.

module dma_axi_lite_csr_adapter #(
  parameter int unsigned RegAddrWidth = dma_reg_pkg::BlockAw,
  parameter int unsigned DataWidth    = 32
) (
  input logic clk_i,
  input logic rst_ni,

  AXI_LITE.Slave axi_lite_s,

  // RACL information is not part of standard AXI4-Lite.  It is carried as an
  // explicit sideband and sampled with AW or AR.  Tie these inputs to zero
  // when RACL is disabled.
  input top_racl_pkg::racl_role_t racl_role_i,
  input top_racl_pkg::ctn_uid_t   racl_ctn_uid_i,

  // Single-cycle register request presented to dma_reg_top.
  output logic                       reg_we_o,
  output logic                       reg_re_o,
  output logic [RegAddrWidth-1:0]    reg_addr_o,
  output logic [DataWidth-1:0]       reg_wdata_o,
  output logic [(DataWidth/8)-1:0]   reg_be_o,
  output top_racl_pkg::racl_role_t   reg_racl_role_o,
  output top_racl_pkg::ctn_uid_t     reg_racl_ctn_uid_o,

  // Register block response.  The request is accepted whenever busy is low.
  input logic                     reg_busy_i,
  input logic [DataWidth-1:0]     reg_rdata_i,
  input logic                     reg_error_i
);

  localparam int unsigned StrbWidth = DataWidth / 8;

  // AXI write-address holding register.
  logic                              aw_pending_q;
  logic [RegAddrWidth-1:0]           aw_addr_q;
  top_racl_pkg::racl_role_t          aw_racl_role_q;
  top_racl_pkg::ctn_uid_t            aw_racl_ctn_uid_q;

  // AXI write-data holding register.
  logic                              w_pending_q;
  logic [DataWidth-1:0]              w_data_q;
  logic [StrbWidth-1:0]              w_strb_q;

  // AXI read-address holding register.
  logic                              ar_pending_q;
  logic [RegAddrWidth-1:0]           ar_addr_q;
  top_racl_pkg::racl_role_t          ar_racl_role_q;
  top_racl_pkg::ctn_uid_t            ar_racl_ctn_uid_q;

  // Registered AXI responses.  These registers are what make B and R safe
  // under arbitrary master backpressure.
  logic                              b_valid_q;
  axi_pkg::resp_t                    b_resp_q;
  logic                              r_valid_q;
  logic [DataWidth-1:0]              r_data_q;
  axi_pkg::resp_t                    r_resp_q;

  // Round-robin preference when a complete read and write are both pending.
  logic prefer_write_q;
  logic write_eligible;
  logic read_eligible;
  logic choose_write;
  logic choose_read;

  assign write_eligible = aw_pending_q && w_pending_q && !b_valid_q;
  assign read_eligible  = ar_pending_q && !r_valid_q;

  // Accept AW and W independently.  A one-cycle bubble after a completed
  // response is intentional; the control path favors simple, auditable state
  // over maximum throughput.
  assign axi_lite_s.aw_ready = rst_ni && !aw_pending_q && !b_valid_q;
  assign axi_lite_s.w_ready  = rst_ni && !w_pending_q  && !b_valid_q;
  assign axi_lite_s.ar_ready = rst_ni && !ar_pending_q && !r_valid_q;

  assign axi_lite_s.b_valid = b_valid_q;
  assign axi_lite_s.b_resp  = b_resp_q;
  assign axi_lite_s.r_valid = r_valid_q;
  assign axi_lite_s.r_data  = r_data_q;
  assign axi_lite_s.r_resp  = r_resp_q;

  // The generated register block accepts only one request in a cycle.  This
  // arbiter prevents simultaneous reg_we_o and reg_re_o pulses and avoids
  // starvation if reads and writes are continuously pending.
  always_comb begin
    choose_write = 1'b0;
    choose_read  = 1'b0;

    if (!reg_busy_i) begin
      if (write_eligible && read_eligible) begin
        choose_write = prefer_write_q;
        choose_read  = !prefer_write_q;
      end else begin
        choose_write = write_eligible;
        choose_read  = read_eligible;
      end
    end

    reg_we_o            = choose_write;
    reg_re_o            = choose_read;
    reg_addr_o          = '0;
    reg_wdata_o         = w_data_q;
    reg_be_o            = w_strb_q;
    reg_racl_role_o     = '0;
    reg_racl_ctn_uid_o  = '0;

    if (choose_write) begin
      reg_addr_o         = aw_addr_q;
      reg_racl_role_o    = aw_racl_role_q;
      reg_racl_ctn_uid_o = aw_racl_ctn_uid_q;
    end else if (choose_read) begin
      reg_addr_o         = ar_addr_q;
      reg_racl_role_o    = ar_racl_role_q;
      reg_racl_ctn_uid_o = ar_racl_ctn_uid_q;
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      aw_pending_q      <= 1'b0;
      aw_addr_q         <= '0;
      aw_racl_role_q    <= '0;
      aw_racl_ctn_uid_q <= '0;

      w_pending_q       <= 1'b0;
      w_data_q          <= '0;
      w_strb_q          <= '0;

      ar_pending_q      <= 1'b0;
      ar_addr_q         <= '0;
      ar_racl_role_q    <= '0;
      ar_racl_ctn_uid_q <= '0;

      b_valid_q         <= 1'b0;
      b_resp_q          <= axi_pkg::RESP_OKAY;
      r_valid_q         <= 1'b0;
      r_data_q          <= '0;
      r_resp_q          <= axi_pkg::RESP_OKAY;

      prefer_write_q    <= 1'b1;
    end else begin
      if (axi_lite_s.aw_valid && axi_lite_s.aw_ready) begin
        aw_pending_q      <= 1'b1;
        aw_addr_q         <= axi_lite_s.aw_addr[RegAddrWidth-1:0];
        aw_racl_role_q    <= racl_role_i;
        aw_racl_ctn_uid_q <= racl_ctn_uid_i;
      end

      if (axi_lite_s.w_valid && axi_lite_s.w_ready) begin
        w_pending_q <= 1'b1;
        w_data_q    <= axi_lite_s.w_data;
        w_strb_q    <= axi_lite_s.w_strb;
      end

      if (axi_lite_s.ar_valid && axi_lite_s.ar_ready) begin
        ar_pending_q      <= 1'b1;
        ar_addr_q         <= axi_lite_s.ar_addr[RegAddrWidth-1:0];
        ar_racl_role_q    <= racl_role_i;
        ar_racl_ctn_uid_q <= racl_ctn_uid_i;
      end

      if (b_valid_q && axi_lite_s.b_ready) begin
        b_valid_q <= 1'b0;
      end

      if (r_valid_q && axi_lite_s.r_ready) begin
        r_valid_q <= 1'b0;
      end

      // reg_error_i and reg_rdata_i are combinational results for the request
      // pulsed in this cycle.  Capture them before releasing the held request.
      if (reg_we_o) begin
        aw_pending_q   <= 1'b0;
        w_pending_q    <= 1'b0;
        b_valid_q      <= 1'b1;
        b_resp_q       <= reg_error_i ? axi_pkg::RESP_SLVERR : axi_pkg::RESP_OKAY;
        prefer_write_q <= 1'b0;
      end

      if (reg_re_o) begin
        ar_pending_q   <= 1'b0;
        r_valid_q      <= 1'b1;
        r_data_q       <= reg_rdata_i;
        r_resp_q       <= reg_error_i ? axi_pkg::RESP_SLVERR : axi_pkg::RESP_OKAY;
        prefer_write_q <= 1'b1;
      end
    end
  end

  // AXI PROT is intentionally not translated into OpenTitan RACL roles.  The
  // explicit sideband above preserves the wider OpenTitan role and CTN UID.
  logic unused_axi_prot;
  assign unused_axi_prot = ^{axi_lite_s.aw_prot, axi_lite_s.ar_prot};

`ifndef SYNTHESIS
  initial begin
    if (RegAddrWidth == 0) begin
      $fatal(1, "RegAddrWidth must be greater than zero");
    end
    if ((DataWidth == 0) || ((DataWidth % 8) != 0)) begin
      $fatal(1, "DataWidth must be a non-zero multiple of eight");
    end
    if ($bits(axi_lite_s.aw_addr) < RegAddrWidth) begin
      $fatal(1, "AXI-Lite address width must be at least RegAddrWidth");
    end
    if ($bits(axi_lite_s.w_data) != DataWidth) begin
      $fatal(1, "AXI-Lite data width must match DataWidth");
    end
    if ($bits(axi_lite_s.w_strb) != StrbWidth) begin
      $fatal(1, "AXI-Lite strobe width must be DataWidth/8");
    end
  end

  // Procedural protocol checks are used instead of SVA implications so this
  // file remains friendly to Vivado/XSim 2019.1.
  logic               b_stalled_q;
  axi_pkg::resp_t     b_stalled_resp_q;
  logic               r_stalled_q;
  logic [DataWidth-1:0] r_stalled_data_q;
  axi_pkg::resp_t     r_stalled_resp_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      b_stalled_q      <= 1'b0;
      b_stalled_resp_q <= axi_pkg::RESP_OKAY;
      r_stalled_q      <= 1'b0;
      r_stalled_data_q <= '0;
      r_stalled_resp_q <= axi_pkg::RESP_OKAY;
    end else begin
      if (b_stalled_q &&
          (!axi_lite_s.b_valid || (axi_lite_s.b_resp != b_stalled_resp_q))) begin
        $error("AXI4-Lite B channel changed while BREADY was low");
      end
      if (r_stalled_q &&
          (!axi_lite_s.r_valid ||
           (axi_lite_s.r_data != r_stalled_data_q) ||
           (axi_lite_s.r_resp != r_stalled_resp_q))) begin
        $error("AXI4-Lite R channel changed while RREADY was low");
      end
      if (reg_we_o && reg_re_o) begin
        $error("DMA register adapter issued read and write in the same cycle");
      end

      b_stalled_q      <= axi_lite_s.b_valid && !axi_lite_s.b_ready;
      b_stalled_resp_q <= axi_lite_s.b_resp;
      r_stalled_q      <= axi_lite_s.r_valid && !axi_lite_s.r_ready;
      r_stalled_data_q <= axi_lite_s.r_data;
      r_stalled_resp_q <= axi_lite_s.r_resp;
    end
  end
`endif

endmodule