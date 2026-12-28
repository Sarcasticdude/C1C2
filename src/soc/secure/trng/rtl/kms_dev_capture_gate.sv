// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// kms_dev_capture_gate: DEV-only raw preconditioner characterization.

`timescale 1ns / 1ps

`include "trng_assertions.svh"
module kms_dev_capture_gate #(
    parameter int unsigned FifoDepth = 32'd32
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic source_enable_i,
    input  logic dev_lifecycle_i,
    input  logic otp_capture_enable_i,
    input  logic prod_lifecycle_i,
    input  logic source_busy_i,
    input  logic private_request_valid_i,
    input  logic enter_i,
    input  logic exit_i,
    input  logic kill_i,
    input  logic zeroize_i,
    input  logic raw_bit_i,
    input  logic raw_valid_i,
    output logic enter_ready_o,
    output logic capture_active_o,
    output logic capture_bit_o,
    output logic capture_valid_o,
    input  logic capture_ready_i,
    output logic capture_loss_o,
    output logic clear_done_o
);

  localparam int unsigned PTR_W   = (FifoDepth < 32'd2) ? 32'd1 : $clog2(FifoDepth);
  localparam int unsigned COUNT_W = $clog2(FifoDepth + 32'd1);

  logic [FifoDepth-32'd1:0] fifo_q;
  logic [    PTR_W-32'd1:0] write_ptr_q;
  logic [    PTR_W-32'd1:0] read_ptr_q;
  logic [  COUNT_W-32'd1:0] fifo_count_q;
  logic                     mode_q;
  logic                     loss_q;
  logic                     clear_done_q;
  logic                     authorization_w;
  logic                     pop_w;
  logic                     push_w;
  logic                     overflow_w;
  logic                     clear_w;
  logic                     kill_latched_q;
  logic [2:0]               clear_request_previous_q;
  logic                     kill_previous_q;
  logic                     authorization_previous_q;
  logic                     enable_previous_q;
  logic                     clear_event_w;

  // All three authority inputs come from trusted lifecycle/OTP hardware.
  // The PROD indication wins even if DEV or OTP signals are wrong/stale.
  assign authorization_w = dev_lifecycle_i && otp_capture_enable_i && !prod_lifecycle_i;
  assign clear_w = exit_i || kill_i || kill_latched_q || zeroize_i ||
      !authorization_w || !source_enable_i;
  assign enter_ready_o = authorization_w && source_enable_i && !mode_q &&
      !source_busy_i && !private_request_valid_i && !kill_i && !kill_latched_q && !zeroize_i &&
      !exit_i;
  assign capture_active_o = mode_q && !clear_w;
  assign capture_valid_o = capture_active_o && (fifo_count_q != 0);
  assign capture_bit_o = capture_valid_o ? fifo_q[read_ptr_q] : 1'b0;
  assign capture_loss_o = loss_q;
  assign clear_event_w = (exit_i && !clear_request_previous_q[0]) ||
      (zeroize_i && !clear_request_previous_q[1]) ||
      (kill_i && !clear_request_previous_q[2]) ||
      (kill_latched_q && !kill_previous_q) ||
      (authorization_previous_q && !authorization_w) ||
      (enable_previous_q && !source_enable_i);
  assign clear_done_o = clear_done_q && !clear_event_w;
  assign pop_w = capture_valid_o && capture_ready_i;
  assign push_w = capture_active_o && raw_valid_i && ((fifo_count_q < FifoDepth) || pop_w);
  assign overflow_w = capture_active_o && raw_valid_i && !push_w;

  // A kill pulse may be shorter than one clock. Asynchronously latch it so
  // capture outputs remain masked until reset has been sampled on a clock.
  always_ff @(posedge clk_i or posedge kill_i) begin
    if (kill_i) kill_latched_q <= 1'b1;
    else if (!rst_ni) kill_latched_q <= 1'b0;
  end

  // The physical sampler and health checks never wait for this FIFO. A full
  // FIFO drops the incoming sample and latches an explicit loss indication.
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      fifo_q       <= {FifoDepth{1'b0}};
      write_ptr_q  <= {PTR_W{1'b0}};
      read_ptr_q   <= {PTR_W{1'b0}};
      fifo_count_q <= {COUNT_W{1'b0}};
      mode_q       <= 1'b0;
      loss_q       <= 1'b0;
      clear_done_q <= 1'b0;
      clear_request_previous_q <= '0;
      kill_previous_q <= 1'b0;
      authorization_previous_q <= 1'b0;
      enable_previous_q <= 1'b0;
    end else begin
      clear_request_previous_q <= {kill_i, zeroize_i, exit_i};
      kill_previous_q <= kill_latched_q;
      authorization_previous_q <= authorization_w;
      enable_previous_q <= source_enable_i;
      // New requests mask the old acknowledgement until this actual FIFO wipe.
      if (clear_event_w) clear_done_q <= 1'b1;
      else if (enter_i && enter_ready_o) clear_done_q <= 1'b0;
      if (clear_w) begin
      fifo_q       <= {FifoDepth{1'b0}};
      write_ptr_q  <= {PTR_W{1'b0}};
      read_ptr_q   <= {PTR_W{1'b0}};
      fifo_count_q <= {COUNT_W{1'b0}};
      mode_q       <= 1'b0;
    end else if (!mode_q) begin
      if (enter_i && enter_ready_o) begin
        mode_q       <= 1'b1;
        loss_q       <= 1'b0;
      end
    end else begin
      if (overflow_w) loss_q <= 1'b1;
      if (push_w) begin
        fifo_q[write_ptr_q] <= raw_bit_i;
        write_ptr_q <= write_ptr_q + 1'b1;
      end
      if (pop_w) read_ptr_q <= read_ptr_q + 1'b1;
      case ({
        push_w, pop_w
      })
        2'b10:   fifo_count_q <= fifo_count_q + 1'b1;
        2'b01:   fifo_count_q <= fifo_count_q - 1'b1;
        default: ;
      endcase
      end
    end
  end

  `ASSERT_INIT(FifoDepthValid_A, FifoDepth >= 32'd2)
  `ASSERT_INIT(FifoDepthPow2_A, (FifoDepth & (FifoDepth - 32'd1)) == 32'd0)
  `ASSERT_KNOWN(AuthorityKnown_A, {dev_lifecycle_i, otp_capture_enable_i, prod_lifecycle_i,
                                   source_enable_i}, clk_i, rst_ni)
  `ASSERT_KNOWN(capture_active_oKnown, capture_active_o, clk_i, rst_ni)
  `ASSERT_KNOWN(capture_valid_oKnown, capture_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(capture_loss_oKnown, capture_loss_o, clk_i, rst_ni)
endmodule
