// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_reset_sync: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// Asynchronous assertion and synchronous deassertion of the internal reset.
// Both stages are kept as flip-flops and placed together by Vivado.
`include "trng_assertions.svh"
module trng_reset_sync (
    input  logic clk_i,
    input  logic arst_ni,
    output logic srst_no
);

  (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) logic [32'sd1:32'sd0] reset_pipe_q;

  always_ff @(posedge clk_i or negedge arst_ni) begin
    if (!arst_ni) reset_pipe_q <= 2'b00;
    else reset_pipe_q <= {reset_pipe_q[32'sd0], 1'b1};
  end

  assign srst_no = reset_pipe_q[32'sd1];
  `ASSERT_KNOWN(srst_noKnown, srst_no, clk_i, arst_ni)
endmodule
