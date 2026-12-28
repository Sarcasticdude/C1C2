// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_enable_sync: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// -----------------------------------------------------------------------------
// Synchronizes the asynchronous board switch and requires it to remain stable
// before changing the internal RO enable.  This prevents switch bounce from
// repeatedly starting and stopping the entropy source.
// -----------------------------------------------------------------------------
`include "trng_assertions.svh"
module trng_enable_sync #(
    parameter int unsigned StableCycles = 32'sd1024
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic async_enable_i,
    output logic enable_o
);

  localparam int unsigned COUNT_W = (StableCycles < 32'sd2) ? 32'sd1 : $clog2(StableCycles);

  (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) logic enable_meta_q;
  (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) logic enable_sync_q;
  logic [COUNT_W-32'sd1:32'sd0] stable_count_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      enable_meta_q <= 1'b0;
      enable_sync_q <= 1'b0;
    end else begin
      enable_meta_q <= async_enable_i;
      enable_sync_q <= enable_meta_q;
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      enable_o       <= 1'b0;
      stable_count_q <= {COUNT_W{1'b0}};
    end else if (enable_sync_q == enable_o) begin
      stable_count_q <= {COUNT_W{1'b0}};
    end else if (stable_count_q == StableCycles - 32'sd1) begin
      enable_o       <= enable_sync_q;
      stable_count_q <= {COUNT_W{1'b0}};
    end else begin
      stable_count_q <= stable_count_q + 1'b1;
    end
  end

  `ASSERT_INIT(StableCyclesValid_A, StableCycles >= 32'd1)
  // The resolved stage drives the filter decision; do not assert knownness of
  // the asynchronous board input or the first metastability-catching stage.
  `ASSERT_KNOWN(EnableSelectorKnown_A, enable_sync_q, clk_i, rst_ni)
  `ASSERT_KNOWN(enable_oKnown, enable_o, clk_i, rst_ni)
endmodule
