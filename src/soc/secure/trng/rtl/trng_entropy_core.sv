// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_entropy_core: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// -----------------------------------------------------------------------------
// Synchronous entropy-source core:
//   16 asynchronous ROs -> XOR/sampler -> startup+continuous RCT/APT -> output.
//
// This block emits raw, health-tested noise samples.  It is not a cryptographic
// conditioner; connect entropy_bit_o/entropy_valid_o to the SHA-256 conditioner
// described by the next project stage.
// -----------------------------------------------------------------------------
`include "trng_assertions.svh"
module trng_entropy_core #(
    parameter int unsigned NumRo          = 32'sd16,
    parameter int unsigned SampleDiv      = 32'sd1,
    parameter int unsigned RoWarmupCycles = 32'sd32,
    parameter int unsigned RctCutoff      = 32'sd81,
    parameter int unsigned AptWindowSize  = 32'sd1024,
    parameter int unsigned AptCutoff      = 32'sd823,
    parameter int unsigned StartupSamples = 32'sd1024
) (
    input  logic                       clk_i,
    input  logic                       rst_ni,
    input  logic                       enable_i,
    input  logic [NumRo-32'sd1:32'sd0] ro_async_i,
    output logic                       raw_bit_o,
    output logic                       raw_valid_o,
    output logic                       entropy_bit_o,
    output logic                       entropy_valid_o,
    output logic                       health_ok_o,
    output logic                       startup_done_o,
    output logic                       health_fail_o,
    output logic                       rct_fail_o,
    output logic                       apt_fail_o
);

  logic raw_bit_w;
  logic raw_valid_w;
  logic health_ok_w;
  logic startup_done_w;
  logic accept_current_bit_w;
  logic entropy_bit_q;
  logic entropy_valid_q;

  trng_sampler #(
      .NumRo         (NumRo),
      .SampleDiv     (SampleDiv),
      .RoWarmupCycles(RoWarmupCycles)
  ) u_sampler (
      .clk_i      (clk_i),
      .rst_ni     (rst_ni),
      .enable_i   (enable_i),
      .ro_async_i (ro_async_i),
      .raw_bit_o  (raw_bit_w),
      .raw_valid_o(raw_valid_w),
      .ring_bits_o()
  );

  trng_health_tests #(
      .RctCutoff     (RctCutoff),
      .AptWindowSize (AptWindowSize),
      .AptCutoff     (AptCutoff),
      .StartupSamples(StartupSamples)
  ) u_health_tests (
      .clk_i               (clk_i),
      .rst_ni              (rst_ni),
      .restart_i           (!enable_i),
      .bit_i               (raw_bit_w),
      .bit_valid_i         (raw_valid_w),
      .health_ok_o         (health_ok_w),
      .startup_done_o      (startup_done_w),
      .health_fail_o       (health_fail_o),
      .rct_fail_o          (rct_fail_o),
      .apt_fail_o          (apt_fail_o),
      .markov_fail_o       (),
      .markov_count_err_o  (),
      .accept_current_bit_o(accept_current_bit_w),
      .apt_window_pass_o   ()
  );

  // raw_* are debug/characterization taps.  Even this public raw-valid tap is
  // fail-closed after a health fault; the bit value alone has no validity.
  assign raw_bit_o = raw_bit_w;
  assign raw_valid_o = raw_valid_w && enable_i && !health_fail_o;
  assign entropy_bit_o = entropy_bit_q;
  assign entropy_valid_o = entropy_valid_q && enable_i && !health_fail_o;
  assign health_ok_o = enable_i && health_ok_w;
  assign startup_done_o = enable_i && startup_done_w;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      entropy_bit_q   <= 1'b0;
      entropy_valid_q <= 1'b0;
    end else if (!enable_i) begin
      entropy_bit_q   <= 1'b0;
      entropy_valid_q <= 1'b0;
    end else begin
      // accept_current_bit_w includes startup/fault gating and predicts
      // whether the current sample would cause either health-test fault.
      entropy_valid_q <= accept_current_bit_w;
      if (accept_current_bit_w) entropy_bit_q <= raw_bit_w;
    end
  end
  `ASSERT_KNOWN(EnableKnown_A, enable_i, clk_i, rst_ni)
  `ASSERT_KNOWN(AcceptSelectorKnown_A, accept_current_bit_w, clk_i, rst_ni)
  `ASSERT_KNOWN(raw_bit_oKnown, raw_bit_o, clk_i, rst_ni)
  `ASSERT_KNOWN(raw_valid_oKnown, raw_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(entropy_bit_oKnown, entropy_bit_o, clk_i, rst_ni)
  `ASSERT_KNOWN(entropy_valid_oKnown, entropy_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(health_ok_oKnown, health_ok_o, clk_i, rst_ni)
  `ASSERT_KNOWN(startup_done_oKnown, startup_done_o, clk_i, rst_ni)
  `ASSERT_KNOWN(health_fail_oKnown, health_fail_o, clk_i, rst_ni)
  `ASSERT_KNOWN(rct_fail_oKnown, rct_fail_o, clk_i, rst_ni)
  `ASSERT_KNOWN(apt_fail_oKnown, apt_fail_o, clk_i, rst_ni)
endmodule
