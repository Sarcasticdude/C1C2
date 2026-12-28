// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// sha256_reset_sync: Hybrid KMS hardware source.

`timescale 1ns / 1ps
`include "sha256_assert.svh"
// Boundary for active-high security alerts: asynchronous assertion, release
// after two receiving clock edges. ASIC integration must review reset recovery.
module sha256_reset_sync (
    input  logic clk_i,
    input  logic arst_ni,
    output logic rst_no
);
  (* ASYNC_REG="TRUE", SHREG_EXTRACT="NO" *) logic [32'sd1:32'sd0] sync_q;
  always_ff @(posedge clk_i or negedge arst_ni)
    if (!arst_ni) sync_q <= '0;
    else sync_q <= {sync_q[32'sd0], 1'b1};
  assign rst_no = sync_q[32'sd1];

  // Simulation assertions check known outputs and private handoffs.
  `SHA_ASSERT_KNOWN(RstKnown_A, rst_no, clk_i, !arst_ni)
endmodule
