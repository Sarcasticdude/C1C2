// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_qualified_window_source: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// One accepted request reserves one complete future APT window. Its samples
// remain private until the final sample passes RCT, APT and Markov. The output
// stream then transfers exactly AptWindowSize bits using valid/ready/last.
// Requests are serialized; the caller owns job tags and the downstream SHA
// conditioner must abort any partial collection when source_fault_o asserts.
// This is a prototype physical-source interface, not an entropy claim.
`include "trng_assertions.svh"
module trng_qualified_window_source #(
    parameter int unsigned        NumRo             = 32'sd16,
    parameter int unsigned        SampleDiv         = 32'sd1,
    parameter int unsigned        RoWarmupCycles    = 32'sd32,
    parameter int unsigned        RctCutoff         = 32'sd81,
    parameter int unsigned        AptWindowSize     = 32'sd1024,
    parameter int unsigned        AptCutoff         = 32'sd823,
    parameter int unsigned        StartupSamples    = 32'sd1024,
    parameter int unsigned        MarkovLow         = 32'd0,
    parameter int unsigned        MarkovHigh        = AptWindowSize / 32'd2,
    // 0=closed, 1=DEV test fixture, 2=trusted assessed profile.
    parameter int unsigned        ReleaseMode       = 32'd0,
    parameter logic        [31:0] ExpectedProfileId = 32'h5041_5231
) (
    input  logic                       clk_i,
    input  logic                       rst_ni,
    input  logic                       enable_i,
    input  logic                       kill_i,
    input  logic                       zeroize_i,
    input  logic                       collection_abort_i,
    input  logic                       capture_active_i,
    input  logic                       trusted_dev_i,
    input  logic                       profile_valid_i,
    input  logic                       profile_locked_i,
    input  logic                       profile_revoked_i,
    input  logic [               31:0] profile_id_i,
    input  logic [NumRo-32'sd1:32'sd0] ro_async_i,
    // DEV characterization only: 0 = XOR stream, k = ring k-1 alone.
    input  logic [               4:0]  capture_ring_sel_i,
    output logic                       raw_bit_o,
    output logic                       raw_valid_o,
    output logic                       capture_raw_bit_o,
    output logic                       capture_raw_valid_o,
    output logic                       window_pass_o,
    input  logic                       collection_request_valid_i,
    output logic                       collection_request_ready_o,
    output logic                       collection_bit_o,
    output logic                       collection_bit_valid_o,
    input  logic                       collection_bit_ready_i,
    output logic                       collection_last_o,
    output logic                       busy_o,
    output logic                       health_ok_o,
    output logic                       startup_done_o,
    output logic                       health_fail_o,
    output logic                       rct_fail_o,
    output logic                       apt_fail_o,
    output logic                       markov_fail_o,
    output logic                       markov_count_err_o,
    output logic                       profile_fault_o,
    output logic                       source_fault_o,
    output logic                       clear_done_o
);

  localparam int unsigned INDEX_W = (AptWindowSize < 32'sd2) ? 32'sd1 : $clog2(AptWindowSize);
  // An assessed build must have thresholds that reject both extreme Markov
  // outcomes. The permissive laboratory defaults are intentionally closed in
  // ReleaseMode=2 until a calibrated, independently reviewed build is made.
  localparam bit ASSESSED_PARAMETERS_VALID = (RctCutoff >= 32'd2) &&
      (AptWindowSize >= 32'd4) && (AptWindowSize % 32'd2 == 32'd0) &&
      (AptCutoff > AptWindowSize / 32'd2) && (AptCutoff <= AptWindowSize) &&
      (StartupSamples >= AptWindowSize) && (MarkovLow > 32'd0) &&
      (MarkovLow <= MarkovHigh) && (MarkovHigh < AptWindowSize / 32'd2);

  // Pairwise distance four; an unexpected state is a terminal local fault.
  typedef enum logic [5:0] {
    StIdle         = 6'b000000,
    StWaitBoundary = 6'b001111,
    StCapture      = 6'b110011,
    StDrain        = 6'b111100
  } state_e;

  state_e                          state_q;
  logic   [AptWindowSize-32'sd1:0] collection_q;
  logic   [      INDEX_W-32'sd1:0] write_index_q;
  logic   [      INDEX_W-32'sd1:0] read_index_q;
  logic                            raw_bit_w;
  logic                            raw_valid_w;
  logic   [  NumRo-32'sd1:32'sd0]  ring_bits_w;
  logic                            capture_bit_w;
  logic                            accept_current_bit_w;
  logic                            window_pass_w;
  logic                            health_ok_w;
  logic                            startup_done_w;
  logic                            health_fail_w;
  logic                            rct_fail_w;
  logic                            apt_fail_w;
  logic                            kill_latched_q;
  logic                            phase_error_q;
  logic                            clear_done_q;
  logic [2:0]                      clear_request_previous_q;
  logic                            fault_previous_q;
  logic                            enable_previous_q;
  logic                            clear_event_w;
  logic                            restart_w;
  logic                            capture_previous_q;
  logic                            capture_transition_w;
  logic                            profile_good_w;
  logic                            profile_ever_good_q;
  logic                            profile_fault_q;

  assign capture_transition_w = capture_active_i != capture_previous_q;
  assign restart_w = !enable_i || zeroize_i || kill_i || capture_transition_w ||
      (kill_latched_q && !capture_active_i);
  assign profile_good_w = profile_valid_i && profile_locked_i &&
      !profile_revoked_i && (profile_id_i == ExpectedProfileId) &&
      ((ReleaseMode == 32'd1 && trusted_dev_i) ||
       (ReleaseMode == 32'd2 && ASSESSED_PARAMETERS_VALID));
  assign profile_fault_o = profile_fault_q;
  assign source_fault_o = kill_i || kill_latched_q || phase_error_q ||
      health_fail_w || profile_fault_q;
  // Diagnostic taps only; the conditioner must consume the qualified stream.
  assign raw_bit_o = raw_bit_w;
  assign raw_valid_o = raw_valid_w && enable_i && !source_fault_o && !zeroize_i &&
      !capture_active_i && !capture_transition_w;
  // Keep these taps inside the secure source/capture-gate hierarchy.
  // Single-ring capture is how independence between rings gets measured;
  // health tests and the private collection always use the XOR stream.
  assign capture_bit_w = (capture_ring_sel_i == 5'd0 ||
                          32'(capture_ring_sel_i) > NumRo) ? raw_bit_w :
                         ring_bits_w[capture_ring_sel_i - 5'd1];
  assign capture_raw_bit_o = capture_bit_w;
  assign capture_raw_valid_o = raw_valid_w && capture_active_i && enable_i &&
      !kill_i && !zeroize_i && !capture_transition_w;
  assign window_pass_o = window_pass_w && !source_fault_o && !zeroize_i && !capture_transition_w;
  assign health_ok_o = enable_i && health_ok_w && profile_good_w &&
      !capture_active_i && !capture_transition_w && !source_fault_o && !zeroize_i;
  assign startup_done_o = enable_i && startup_done_w && !capture_transition_w &&
      !source_fault_o && !zeroize_i;
  assign health_fail_o = health_fail_w;
  assign rct_fail_o = rct_fail_w;
  assign apt_fail_o = apt_fail_w;
  assign busy_o = (state_q != StIdle);
  // Every newly sampled request earns its own overwrite acknowledgement.
  // Independent edge detection keeps zeroize/abort observable under latched kill.
  assign clear_event_w = (collection_abort_i && !clear_request_previous_q[0]) ||
      (zeroize_i && !clear_request_previous_q[1]) ||
      (kill_i && !clear_request_previous_q[2]) ||
      (source_fault_o && !fault_previous_q) || capture_transition_w ||
      (enable_previous_q && !enable_i);
  assign clear_done_o = clear_done_q && !clear_event_w;
  assign collection_request_ready_o = (state_q == StIdle) && health_ok_o && !collection_abort_i;
  assign collection_bit_valid_o = (state_q == StDrain) && health_ok_o && !collection_abort_i;
  assign collection_bit_o = collection_bit_valid_o ? collection_q[read_index_q] : 1'b0;
  assign collection_last_o = collection_bit_valid_o && (read_index_q == AptWindowSize - 32'sd1);

  trng_sampler #(
      .NumRo         (NumRo),
      .SampleDiv     (SampleDiv),
      .RoWarmupCycles(RoWarmupCycles)
  ) u_sampler (
      .clk_i      (clk_i),
      .rst_ni     (rst_ni),
      .enable_i   (enable_i && !restart_w),
      .ro_async_i (ro_async_i),
      .raw_bit_o  (raw_bit_w),
      .raw_valid_o(raw_valid_w),
      .ring_bits_o(ring_bits_w)
  );

  trng_health_tests #(
      .RctCutoff     (RctCutoff),
      .AptWindowSize (AptWindowSize),
      .AptCutoff     (AptCutoff),
      .StartupSamples(StartupSamples),
      .MarkovLow     (MarkovLow),
      .MarkovHigh    (MarkovHigh)
  ) u_health_tests (
      .clk_i               (clk_i),
      .rst_ni              (rst_ni),
      .restart_i           (restart_w),
      .bit_i               (raw_bit_w),
      .bit_valid_i         (raw_valid_w),
      .health_ok_o         (health_ok_w),
      .startup_done_o      (startup_done_w),
      .health_fail_o       (health_fail_w),
      .rct_fail_o          (rct_fail_w),
      .apt_fail_o          (apt_fail_w),
      .markov_fail_o       (markov_fail_o),
      .markov_count_err_o  (markov_count_err_o),
      .accept_current_bit_o(accept_current_bit_w),
      .apt_window_pass_o   (window_pass_w)
  );

  // The urgent kill is captured even when it is shorter than a clock period.
  // Reset only clears this latch at a clock edge while reset is held active.
  always_ff @(posedge clk_i or posedge kill_i) begin
    if (kill_i) kill_latched_q <= 1'b1;
    else if (!rst_ni) kill_latched_q <= 1'b0;
    else if (health_fail_w || phase_error_q) kill_latched_q <= 1'b1;
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      state_q             <= StIdle;
      collection_q        <= {AptWindowSize{1'b0}};
      write_index_q       <= {INDEX_W{1'b0}};
      read_index_q        <= {INDEX_W{1'b0}};
      phase_error_q       <= 1'b0;
      clear_done_q        <= 1'b0;
      clear_request_previous_q <= '0;
      fault_previous_q    <= 1'b0;
      enable_previous_q   <= 1'b0;
      capture_previous_q  <= 1'b0;
      profile_ever_good_q <= 1'b0;
      profile_fault_q     <= 1'b0;
    end else begin
      clear_request_previous_q <= {kill_i, zeroize_i, collection_abort_i};
      fault_previous_q <= source_fault_o;
      enable_previous_q <= enable_i;
      // All local collection storage/indices are overwritten at this same edge.
      if (clear_event_w) clear_done_q <= 1'b1;
      else if (collection_request_valid_i && collection_request_ready_o)
        clear_done_q <= 1'b0;
      capture_previous_q <= capture_active_i;
      if (profile_good_w) profile_ever_good_q <= 1'b1;
      if (!capture_active_i && !profile_good_w &&
          ((state_q != StIdle) || collection_request_valid_i || profile_ever_good_q))
        profile_fault_q <= 1'b1;
      if (source_fault_o || zeroize_i || collection_abort_i || !enable_i ||
          capture_active_i || capture_transition_w || !profile_good_w) begin
        state_q       <= StIdle;
        collection_q  <= {AptWindowSize{1'b0}};
        write_index_q <= {INDEX_W{1'b0}};
        read_index_q  <= {INDEX_W{1'b0}};
      end else begin
        case (state_q)
          StIdle: begin
            if (collection_request_valid_i && collection_request_ready_o) begin
              state_q      <= StWaitBoundary;
            end
          end
          StWaitBoundary: begin
            // The first captured sample is strictly after the next completed
            // window, so the full collection belongs to one future window.
            if (window_pass_w) state_q <= StCapture;
          end
          StCapture: begin
            if (raw_valid_w) begin
              if (!accept_current_bit_w ||
                (window_pass_w != (write_index_q == AptWindowSize - 32'sd1))) begin
                phase_error_q <= 1'b1;
                state_q       <= StIdle;
                collection_q  <= {AptWindowSize{1'b0}};
              end else begin
                collection_q[write_index_q] <= raw_bit_w;
                if (window_pass_w) begin
                  state_q       <= StDrain;
                  read_index_q  <= {INDEX_W{1'b0}};
                  write_index_q <= {INDEX_W{1'b0}};
                end else write_index_q <= write_index_q + 1'b1;
              end
            end
          end
          StDrain: begin
            if (collection_bit_valid_o && collection_bit_ready_i) begin
              if (collection_last_o) begin
                state_q      <= StIdle;
                collection_q <= {AptWindowSize{1'b0}};
                read_index_q <= {INDEX_W{1'b0}};
              end else read_index_q <= read_index_q + 1'b1;
            end
          end
          default: begin
            phase_error_q <= 1'b1;
            state_q       <= StIdle;
            collection_q  <= {AptWindowSize{1'b0}};
          end
        endcase
      end
    end
  end

  `ASSERT_INIT(AptWindowSizeValid_A, AptWindowSize >= 32'd2)
  `ASSERT_INIT(StartupSamplesValid_A, StartupSamples >= AptWindowSize)
  `ASSERT_INIT(ReleaseModeValid_A, ReleaseMode <= 32'd2)
  `ASSERT_KNOWN(ControlKnown_A, {enable_i, zeroize_i, collection_abort_i,
                                 collection_request_valid_i, collection_bit_ready_i}, clk_i, rst_ni)
  `ASSERT_KNOWN(WindowSelectorsKnown_A, {
                state_q, phase_error_q, accept_current_bit_w, window_pass_w}, clk_i, rst_ni)
  `ASSERT_KNOWN(collection_request_ready_oKnown, collection_request_ready_o, clk_i, rst_ni)
  `ASSERT_KNOWN(raw_bit_oKnown, raw_bit_o, clk_i, rst_ni)
  `ASSERT_KNOWN(raw_valid_oKnown, raw_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(capture_raw_valid_oKnown, capture_raw_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(window_pass_oKnown, window_pass_o, clk_i, rst_ni)
  `ASSERT_KNOWN(collection_bit_valid_oKnown, collection_bit_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(collection_bit_oKnown, collection_bit_o, clk_i, rst_ni)
  `ASSERT_KNOWN(collection_last_oKnown, collection_last_o, clk_i, rst_ni)
  `ASSERT_KNOWN(source_fault_oKnown, source_fault_o, clk_i, rst_ni)
  `ASSERT_KNOWN(clear_done_oKnown, clear_done_o, clk_i, rst_ni)
endmodule
