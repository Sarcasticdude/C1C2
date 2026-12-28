// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_secure_entropy_source: private Part 1 integration top.

`timescale 1ns / 1ps

module trng_secure_entropy_source #(
    parameter int unsigned        SampleDiv         = 32'd1,
    parameter int unsigned        RoWarmupCycles    = 32'd32,
    parameter int unsigned        RctCutoff         = 32'd81,
    parameter int unsigned        AptWindowSize     = 32'd1024,
    parameter int unsigned        AptCutoff         = 32'd823,
    parameter int unsigned        StartupSamples    = 32'd1024,
    parameter int unsigned        MarkovLow         = 32'd0,
    parameter int unsigned        MarkovHigh        = AptWindowSize / 32'd2,
    parameter int unsigned        ReleaseMode       = 32'd0,
    parameter logic        [31:0] ExpectedProfileId = 32'h5041_5231,
    parameter int unsigned        CaptureFifoDepth  = 32'd32
) (
    input  logic        clk_i,
    input  logic        rst_ni,
    input  logic        source_enable_i,
    input  logic        kill_i,
    input  logic        zeroize_i,
    input  logic        profile_valid_i,
    input  logic        profile_locked_i,
    input  logic        profile_revoked_i,
    input  logic [31:0] profile_id_i,
    input  logic        dev_lifecycle_i,
    input  logic        otp_capture_enable_i,
    input  logic        prod_lifecycle_i,
    input  logic        collection_request_valid_i,
    output logic        collection_request_ready_o,
    input  logic        collection_abort_i,
    output logic        collection_bit_o,
    output logic        collection_bit_valid_o,
    input  logic        collection_bit_ready_i,
    output logic        collection_last_o,
    input  logic        capture_enter_i,
    output logic        capture_enter_ready_o,
    input  logic        capture_exit_i,
    input  logic [4:0]  capture_ring_sel_i,
    output logic        capture_active_o,
    output logic        capture_bit_o,
    output logic        capture_valid_o,
    input  logic        capture_ready_i,
    output logic        capture_loss_o,
    output logic        source_busy_o,
    output logic        health_ok_o,
    output logic        startup_done_o,
    output logic        health_fail_o,
    output logic        rct_fail_o,
    output logic        apt_fail_o,
    output logic        markov_fail_o,
    output logic        markov_count_err_o,
    output logic        profile_fault_o,
    output logic        source_fault_o,
    output logic        source_clear_done_o,
    output logic        capture_clear_done_o
);

  logic [15:0] ro_bits_w;
  logic        capture_raw_bit_w;
  logic        capture_raw_valid_w;

  // Keep this hierarchy name: the existing 16 Pblocks and feedback loop
  // exceptions are matched to u_ro_array/gen_ro[*].u_ro.
  trng_ro_array #(
      .NumRo(32'd16)
  ) u_ro_array (
      .enable_i(source_enable_i && !kill_i && !zeroize_i),
      .ro_o    (ro_bits_w)
  );

  trng_qualified_window_source #(
      .NumRo            (32'd16),
      .SampleDiv        (SampleDiv),
      .RoWarmupCycles   (RoWarmupCycles),
      .RctCutoff        (RctCutoff),
      .AptWindowSize    (AptWindowSize),
      .AptCutoff        (AptCutoff),
      .StartupSamples   (StartupSamples),
      .MarkovLow        (MarkovLow),
      .MarkovHigh       (MarkovHigh),
      .ReleaseMode      (ReleaseMode),
      .ExpectedProfileId(ExpectedProfileId)
  ) u_qualified_source (
      .clk_i                     (clk_i),
      .rst_ni                    (rst_ni),
      .enable_i                  (source_enable_i),
      .kill_i                    (kill_i),
      .zeroize_i                 (zeroize_i),
      .collection_abort_i        (collection_abort_i),
      .capture_active_i          (capture_active_o),
      .trusted_dev_i             (dev_lifecycle_i && !prod_lifecycle_i),
      .profile_valid_i           (profile_valid_i),
      .profile_locked_i          (profile_locked_i),
      .profile_revoked_i         (profile_revoked_i),
      .profile_id_i              (profile_id_i),
      .ro_async_i                (ro_bits_w),
      .capture_ring_sel_i        (capture_ring_sel_i),
      .raw_bit_o                 (),
      .raw_valid_o               (),
      .capture_raw_bit_o         (capture_raw_bit_w),
      .capture_raw_valid_o       (capture_raw_valid_w),
      .window_pass_o             (),
      .collection_request_valid_i(collection_request_valid_i),
      .collection_request_ready_o(collection_request_ready_o),
      .collection_bit_o          (collection_bit_o),
      .collection_bit_valid_o    (collection_bit_valid_o),
      .collection_bit_ready_i    (collection_bit_ready_i),
      .collection_last_o         (collection_last_o),
      .busy_o                    (source_busy_o),
      .health_ok_o               (health_ok_o),
      .startup_done_o            (startup_done_o),
      .health_fail_o             (health_fail_o),
      .rct_fail_o                (rct_fail_o),
      .apt_fail_o                (apt_fail_o),
      .markov_fail_o             (markov_fail_o),
      .markov_count_err_o        (markov_count_err_o),
      .profile_fault_o           (profile_fault_o),
      .source_fault_o            (source_fault_o),
      .clear_done_o              (source_clear_done_o)
  );

  kms_dev_capture_gate #(
      .FifoDepth(CaptureFifoDepth)
  ) u_capture_gate (
      .clk_i                  (clk_i),
      .rst_ni                 (rst_ni),
      .source_enable_i        (source_enable_i),
      .dev_lifecycle_i        (dev_lifecycle_i),
      .otp_capture_enable_i   (otp_capture_enable_i),
      .prod_lifecycle_i       (prod_lifecycle_i),
      .source_busy_i          (source_busy_o),
      .private_request_valid_i(collection_request_valid_i),
      .enter_i                (capture_enter_i),
      .exit_i                 (capture_exit_i),
      .kill_i                 (kill_i),
      .zeroize_i              (zeroize_i),
      .raw_bit_i              (capture_raw_bit_w),
      .raw_valid_i            (capture_raw_valid_w),
      .enter_ready_o          (capture_enter_ready_o),
      .capture_active_o       (capture_active_o),
      .capture_bit_o          (capture_bit_o),
      .capture_valid_o        (capture_valid_o),
      .capture_ready_i        (capture_ready_i),
      .capture_loss_o         (capture_loss_o),
      .clear_done_o           (capture_clear_done_o)
  );
endmodule
