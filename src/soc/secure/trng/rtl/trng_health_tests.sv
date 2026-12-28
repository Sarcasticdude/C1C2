// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_health_tests: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// -----------------------------------------------------------------------------
// Start-up and continuous health tests for a binary physical noise source.
//
// Repetition Count Test (RCT):
//   Fails on the RCT_CUTOFF-th consecutive occurrence of one symbol.
//
// Adaptive Proportion Test (APT):
//   For each non-overlapping APT_WINDOW_SIZE-sample window, the first sample is
//   the reference symbol.  The test fails immediately when the reference has
//   appeared APT_CUTOFF times.  This is the SP 800-90B binary APT state model.
// Markov transition test: unlike, non-overlapping sample pairs per APT window.
//   CountLow <= transition count <= CountHigh, including the last sample.
//
// Start-up gate:
//   No sample is released until STARTUP_SAMPLES consecutive valid samples have
//   passed both tests.  The default is 1024, the minimum startup sequence in
//   SP 800-90B.  Tests continue without interruption after startup.
//
// Fail policy:
//   Faults are sticky until global reset. restart_i restarts startup/counters
//   (for an on-demand test or source re-enable) but deliberately does not erase
//   a detected fault.  The detecting sample is never accepted.
//
// IMPORTANT: Default cutoffs are conservative prototype values corresponding
// to an assumed per-sample min-entropy of 0.5 bits and alpha=2^-40
// (SP 800-90B 4.4: RCT C = 1 + ceil(40/H) = 81; APT W=1024 binary C = 823).
// They are not a certification claim.  Replace them using measured source
// min-entropy.
//
// Why 2^-40 and not 2^-20: faults here are sticky until reset (Zkr DEAD), and
// the sampler runs every clock.  With the 2^-20 values (RCT 41) and the bias
// seen in the 2026-08 Artix-7 capture (P(0)=0.543), a healthy source trips
// RCT about once per 30 minutes at 50 MHz; at H=0.5 exactly, about every
// 70 ms.  At C=81 the same healthy source would take ~10^10 hours.
// -----------------------------------------------------------------------------
`include "trng_assertions.svh"
module trng_health_tests #(
    parameter int unsigned RctCutoff      = 32'sd81,
    parameter int unsigned AptWindowSize  = 32'sd1024,
    parameter int unsigned AptCutoff      = 32'sd823,
    parameter int unsigned StartupSamples = 32'sd1024,
    parameter int unsigned MarkovLow      = 32'd0,
    parameter int unsigned MarkovHigh     = AptWindowSize / 32'd2
) (
    input  logic clk_i,
    input  logic rst_ni,
    input  logic restart_i,
    input  logic bit_i,
    input  logic bit_valid_i,
    output logic health_ok_o,
    output logic startup_done_o,
    output logic health_fail_o,
    output logic rct_fail_o,
    output logic apt_fail_o,
    output logic markov_fail_o,
    output logic markov_count_err_o,
    output logic accept_current_bit_o,
    output logic apt_window_pass_o
);

  localparam int unsigned RCT_COUNT_W = (RctCutoff < 32'sd2) ? 32'sd1 : $clog2(RctCutoff + 32'sd1);
  localparam int unsigned APT_POS_W = (AptWindowSize < 32'sd2) ? 32'sd1 : $clog2(AptWindowSize);
  localparam int unsigned APT_COUNT_W = (AptWindowSize < 32'sd2) ? 32'sd1 : $clog2(
      AptWindowSize + 32'sd1
  );
  localparam int unsigned STARTUP_COUNT_W = (StartupSamples < 32'sd2) ? 32'sd1 : $clog2(
      StartupSamples + 32'sd1
  );

  logic                                 rct_have_previous_q;
  logic                                 rct_previous_bit_q;
  logic [    RCT_COUNT_W-32'sd1:32'sd0] rct_run_length_q;

  logic                                 apt_have_reference_q;
  logic                                 apt_reference_bit_q;
  logic [      APT_POS_W-32'sd1:32'sd0] apt_position_q;
  logic [    APT_COUNT_W-32'sd1:32'sd0] apt_match_count_q;

  logic [STARTUP_COUNT_W-32'sd1:32'sd0] startup_sample_count_q;
  logic                                 startup_done_q;
  logic                                 rct_fail_q;
  logic                                 apt_fail_q;
  logic                                 markov_fail_q;
  logic                                 markov_count_err_q;

  logic                                 health_fail_w;
  logic                                 rct_same_symbol_w;
  logic                                 rct_would_fail_w;
  logic                                 apt_matches_reference_w;
  logic                                 apt_would_fail_w;
  logic                                 sample_would_fail_w;
  logic                                 apt_window_ends_w;
  logic                                 markov_would_fail_w;
  logic                                 markov_window_pass_w;
  logic                                 markov_count_err_w;

  assign health_fail_w = rct_fail_q | apt_fail_q | markov_fail_q |
      markov_count_err_q | markov_count_err_w;

  assign rct_same_symbol_w = rct_have_previous_q && (bit_i == rct_previous_bit_q);
  assign rct_would_fail_w = bit_valid_i && rct_same_symbol_w &&
      (rct_run_length_q >= RctCutoff - 32'sd1);

  assign apt_matches_reference_w = apt_have_reference_q && (bit_i == apt_reference_bit_q);
  assign apt_would_fail_w = bit_valid_i && apt_matches_reference_w &&
      (apt_match_count_q >= AptCutoff - 32'sd1);
  assign apt_window_ends_w = apt_have_reference_q && (apt_position_q == AptWindowSize - 32'sd1);

  trng_markov_ht #(
      .WindowSize(AptWindowSize),
      .CountLow  (MarkovLow),
      .CountHigh (MarkovHigh)
  ) u_markov_ht (
      .bit_i(bit_i),
      .bit_valid_i        (bit_valid_i && !rct_fail_q && !apt_fail_q &&
                           !markov_fail_q && !markov_count_err_q),
      .window_end_i(apt_window_ends_w),
      .clk_i(clk_i),
      .rst_ni(rst_ni),
      .restart_i(restart_i),
      .sample_would_fail_o(markov_would_fail_w),
      .window_pass_o(markov_window_pass_w),
      .count_err_o(markov_count_err_w)
  );

  assign sample_would_fail_w = rct_would_fail_w | apt_would_fail_w |
      markov_would_fail_w | markov_count_err_w;

  assign health_ok_o = startup_done_q && !health_fail_w;
  assign startup_done_o = startup_done_q;
  assign health_fail_o = health_fail_w;
  assign rct_fail_o = rct_fail_q;
  assign apt_fail_o = apt_fail_q;
  assign markov_fail_o = markov_fail_q;
  assign markov_count_err_o = markov_count_err_q | markov_count_err_w;

  assign accept_current_bit_o = bit_valid_i && startup_done_q && !health_fail_w &&
      !sample_would_fail_w && !restart_i;

  // A completed, passing APT window is the commit boundary for a buffered
  // collection. The consumer must still discard it on any later source fault.
  assign apt_window_pass_o = accept_current_bit_o && markov_window_pass_w;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      rct_have_previous_q    <= 1'b0;
      rct_previous_bit_q     <= 1'b0;
      rct_run_length_q       <= {RCT_COUNT_W{1'b0}};
      apt_have_reference_q   <= 1'b0;
      apt_reference_bit_q    <= 1'b0;
      apt_position_q         <= {APT_POS_W{1'b0}};
      apt_match_count_q      <= {APT_COUNT_W{1'b0}};
      startup_sample_count_q <= {STARTUP_COUNT_W{1'b0}};
      startup_done_q         <= 1'b0;
      rct_fail_q             <= 1'b0;
      apt_fail_q             <= 1'b0;
      markov_fail_q          <= 1'b0;
      markov_count_err_q     <= 1'b0;
    end else begin
      if (markov_count_err_w) markov_count_err_q <= 1'b1;
      if (restart_i) begin
        // On-demand restart clears transient test history only.  Fault
        // latches retain their values until the global reset is asserted.
        rct_have_previous_q    <= 1'b0;
        rct_previous_bit_q     <= 1'b0;
        rct_run_length_q       <= {RCT_COUNT_W{1'b0}};
        apt_have_reference_q   <= 1'b0;
        apt_reference_bit_q    <= 1'b0;
        apt_position_q         <= {APT_POS_W{1'b0}};
        apt_match_count_q      <= {APT_COUNT_W{1'b0}};
        startup_sample_count_q <= {STARTUP_COUNT_W{1'b0}};
        startup_done_q         <= 1'b0;
      end else if (bit_valid_i && !health_fail_w) begin
        // RCT state update.
        if (!rct_have_previous_q) begin
          rct_have_previous_q <= 1'b1;
          rct_previous_bit_q  <= bit_i;
          rct_run_length_q    <= {{(RCT_COUNT_W-32'sd1){1'b0}}, 1'b1};
        end else if (rct_same_symbol_w) begin
          if (rct_would_fail_w) rct_fail_q <= 1'b1;
          else rct_run_length_q <= rct_run_length_q + 1'b1;
        end else begin
          rct_previous_bit_q <= bit_i;
          rct_run_length_q   <= {{(RCT_COUNT_W - 32'sd1) {1'b0}}, 1'b1};
        end

        // APT state update. apt_position_q is the number of samples
        // already consumed in the current window.
        if (!apt_have_reference_q) begin
          apt_have_reference_q <= 1'b1;
          apt_reference_bit_q  <= bit_i;
          apt_position_q       <= {{(APT_POS_W - 32'sd1) {1'b0}}, 1'b1};
          apt_match_count_q    <= {{(APT_COUNT_W - 32'sd1) {1'b0}}, 1'b1};
        end else if (apt_window_ends_w) begin
          apt_have_reference_q <= 1'b0;
          apt_position_q       <= {APT_POS_W{1'b0}};
          apt_match_count_q    <= {APT_COUNT_W{1'b0}};
          if (apt_would_fail_w) apt_fail_q <= 1'b1;
        end else begin
          apt_position_q <= apt_position_q + 1'b1;
          if (apt_matches_reference_w) begin
            if (apt_would_fail_w) apt_fail_q <= 1'b1;
            else apt_match_count_q <= apt_match_count_q + 1'b1;
          end
        end

        // Startup is counted only across samples that do not cause a
        // health-test failure.  The final startup sample remains withheld;
        // the following passing sample is the first one released.
        if (sample_would_fail_w) begin
          startup_done_q <= 1'b0;
        end else if (!startup_done_q) begin
          if (startup_sample_count_q >= StartupSamples - 32'sd1) startup_done_q <= 1'b1;
          else startup_sample_count_q <= startup_sample_count_q + 1'b1;
        end
        if (markov_would_fail_w) markov_fail_q <= 1'b1;
      end
    end
  end

  // Parameter errors must stop simulation rather than leave an invalid source
  // running. The local macro is a prototype substitute, not an approved library.
  `ASSERT_INIT(RctCutoffValid_A, RctCutoff >= 32'd2)
  `ASSERT_INIT(AptWindowSizeValid_A, AptWindowSize >= 32'd2)
  `ASSERT_INIT(AptCutoffValid_A,
               (AptCutoff > (AptWindowSize/ 32'd2)) && (AptCutoff <= AptWindowSize))
  `ASSERT_INIT(StartupSamplesValid_A, StartupSamples >= AptWindowSize)
  `ASSERT_INIT(MarkovLowValid_A, MarkovLow <= MarkovHigh)
  `ASSERT_INIT(MarkovHighValid_A, MarkovHigh <= AptWindowSize/ 32'd2)
  // bit_i is meaningful only on a valid sample. The noise-source asynchronous
  // nodes are deliberately excluded; these are synchronous test selectors.
  `ASSERT_KNOWN(ControlKnown_A, {restart_i, bit_valid_i}, clk_i, rst_ni)
  `ASSERT_KNOWN(ValidSampleKnown_A, (bit_valid_i ? bit_i : 1'b0), clk_i, rst_ni)
  `ASSERT_KNOWN(TestSelectorsKnown_A, {rct_have_previous_q, apt_have_reference_q, startup_done_q,
                                       rct_same_symbol_w, apt_matches_reference_w,
                                       sample_would_fail_w}, clk_i, rst_ni)
  `ASSERT_KNOWN(health_ok_oKnown, health_ok_o, clk_i, rst_ni)
  `ASSERT_KNOWN(startup_done_oKnown, startup_done_o, clk_i, rst_ni)
  `ASSERT_KNOWN(health_fail_oKnown, health_fail_o, clk_i, rst_ni)
  `ASSERT_KNOWN(rct_fail_oKnown, rct_fail_o, clk_i, rst_ni)
  `ASSERT_KNOWN(apt_fail_oKnown, apt_fail_o, clk_i, rst_ni)
  `ASSERT_KNOWN(markov_fail_oKnown, markov_fail_o, clk_i, rst_ni)
  `ASSERT_KNOWN(markov_count_err_oKnown, markov_count_err_o, clk_i, rst_ni)
  `ASSERT_KNOWN(accept_current_bit_oKnown, accept_current_bit_o, clk_i, rst_ni)
  `ASSERT_KNOWN(apt_window_pass_oKnown, apt_window_pass_o, clk_i, rst_ni)
endmodule
