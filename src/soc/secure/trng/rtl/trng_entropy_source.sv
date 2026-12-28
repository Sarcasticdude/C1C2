// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_entropy_source: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// -----------------------------------------------------------------------------
// Nexys A7 / FPGA prototype top level for Part 1 of the secure KMS project.
//
// Data path:
//   16 physical ROs -> XOR -> metastability-contained sampling -> RCT + APT
//   -> startup-gated raw entropy output for the future SHA-256 conditioner.
//
// Board controls:
//   rst_ni      = CPU_RESETN push button (active low)
//   ro_enable_i = SW0 (up enables the source after the stability filter)
// -----------------------------------------------------------------------------
`include "trng_assertions.svh"
module trng_entropy_source #(
    parameter int unsigned EnableFilterCycles = 32'sd1024,
    parameter int unsigned SampleDiv          = 32'sd1,
    parameter int unsigned RoWarmupCycles     = 32'sd32,
    parameter int unsigned RctCutoff          = 32'sd81,
    parameter int unsigned AptWindowSize      = 32'sd1024,
    parameter int unsigned AptCutoff          = 32'sd823,
    parameter int unsigned StartupSamples     = 32'sd1024
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic ro_enable_i,
    output logic entropy_bit_o,
    output logic entropy_valid_o,
    output logic health_fail_o,
    output logic health_ok_o,
    output logic rct_fail_o,
    output logic apt_fail_o,
    output logic startup_done_o
);

  // The FPGA floorplan and post-build structural checks deliberately require
  // exactly 16 sources.  This is not a user-overridable top-level parameter.
  localparam int unsigned NUM_RO = 32'sd16;

  logic internal_rst_ni;
  logic ro_enable_sync_w;
  logic [NUM_RO-32'sd1:32'sd0] ro_bits_w;

  trng_reset_sync u_reset_sync (
      .clk_i  (clk_i),
      .arst_ni(rst_ni),
      .srst_no(internal_rst_ni)
  );

  trng_enable_sync #(
      .StableCycles(EnableFilterCycles)
  ) u_enable_sync (
      .clk_i         (clk_i),
      .rst_ni        (internal_rst_ni),
      .async_enable_i(ro_enable_i),
      .enable_o      (ro_enable_sync_w)
  );

  trng_ro_array #(
      .NumRo(NUM_RO)
  ) u_ro_array (
      .enable_i(ro_enable_sync_w),
      .ro_o    (ro_bits_w)
  );

  trng_entropy_core #(
      .NumRo         (NUM_RO),
      .SampleDiv     (SampleDiv),
      .RoWarmupCycles(RoWarmupCycles),
      .RctCutoff     (RctCutoff),
      .AptWindowSize (AptWindowSize),
      .AptCutoff     (AptCutoff),
      .StartupSamples(StartupSamples)
  ) u_entropy_core (
      .clk_i          (clk_i),
      .rst_ni         (internal_rst_ni),
      .enable_i       (ro_enable_sync_w),
      .ro_async_i     (ro_bits_w),
      .raw_bit_o      (),
      .raw_valid_o    (),
      .entropy_bit_o  (entropy_bit_o),
      .entropy_valid_o(entropy_valid_o),
      .health_ok_o    (health_ok_o),
      .startup_done_o (startup_done_o),
      .health_fail_o  (health_fail_o),
      .rct_fail_o     (rct_fail_o),
      .apt_fail_o     (apt_fail_o)
  );
  `ASSERT_KNOWN(entropy_bit_oKnown, entropy_bit_o, clk_i, internal_rst_ni)
  `ASSERT_KNOWN(entropy_valid_oKnown, entropy_valid_o, clk_i, internal_rst_ni)
  `ASSERT_KNOWN(health_fail_oKnown, health_fail_o, clk_i, internal_rst_ni)
  `ASSERT_KNOWN(health_ok_oKnown, health_ok_o, clk_i, internal_rst_ni)
  `ASSERT_KNOWN(rct_fail_oKnown, rct_fail_o, clk_i, internal_rst_ni)
  `ASSERT_KNOWN(apt_fail_oKnown, apt_fail_o, clk_i, internal_rst_ni)
  `ASSERT_KNOWN(startup_done_oKnown, startup_done_o, clk_i, internal_rst_ni)
endmodule
