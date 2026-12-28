// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_sampler: Hybrid KMS hardware source.

`timescale 1ns / 1ps

// -----------------------------------------------------------------------------
// Per-ring sampler and XOR combiner.
//
// ro_async_i is intentionally asynchronous to clk_i.  CSP-lite samples EACH
// ring into its own two-flop synchronizer (ring_meta_q -> ring_sync_q) and
// XORs the resolved bits, instead of XORing the raw ring nodes and sampling
// once.  This (a) confines metastability to one flop per ring, (b) removes the
// glitching 16-input LUT tree from the asynchronous path, and (c) exposes each
// ring's sampled bit (ring_bits_o) so rings can be characterized one at a time
// to measure independence.  It does NOT add entropy: a flop per ring is known
// to improve test statistics even without jitter (Bochard et al.), so entropy
// claims must still come from the SP 800-90B assessment of the raw stream.
//
// raw_bit_o has the same latency as before: the parity presented one edge
// earlier.  Raw samples are withheld during RO warm-up and can be decimated
// with SAMPLE_DIV.
// -----------------------------------------------------------------------------
`include "trng_assertions.svh"
module trng_sampler #(
    parameter int unsigned NumRo          = 32'sd16,
    parameter int unsigned SampleDiv      = 32'sd1,
    parameter int unsigned RoWarmupCycles = 32'sd32
) (
    input  logic                       clk_i,
    input  logic                       rst_ni,
    input  logic                       enable_i,
    input  logic [NumRo-32'sd1:32'sd0] ro_async_i,
    output logic                       raw_bit_o,
    output logic                       raw_valid_o,
    output logic [NumRo-32'sd1:32'sd0] ring_bits_o
);

  localparam int unsigned DIV_W = (SampleDiv < 32'sd2) ? 32'sd1 : $clog2(SampleDiv);
  localparam int unsigned WARMUP_W = (RoWarmupCycles < 32'sd2) ? 32'sd1 : $clog2(
      RoWarmupCycles + 32'sd1
  );

  (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *)logic [NumRo-32'sd1:32'sd0] ring_meta_q;
  (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *)logic [NumRo-32'sd1:32'sd0] ring_sync_q;
  logic [WARMUP_W-32'sd1:32'sd0] warmup_count_q;
  logic                          raw_valid_q;

  assign raw_bit_o = ^ring_sync_q;
  assign raw_valid_o = raw_valid_q && enable_i;
  assign ring_bits_o = ring_sync_q;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      ring_meta_q    <= '0;
      ring_sync_q    <= '0;
      warmup_count_q <= {WARMUP_W{1'b0}};
    end else if (!enable_i) begin
      ring_meta_q    <= '0;
      ring_sync_q    <= '0;
      warmup_count_q <= {WARMUP_W{1'b0}};
    end else begin
      ring_meta_q <= ro_async_i;
      ring_sync_q <= ring_meta_q;
      if (warmup_count_q < RoWarmupCycles) warmup_count_q <= warmup_count_q + 1'b1;
    end
  end

  // Elaborating a separate divide-by-one branch avoids creating a constant
  // counter that Vivado would remove (and warn about) in the hardware build.

  if (SampleDiv == 32'sd1) begin : gen_no_decimation
    always_ff @(posedge clk_i or negedge rst_ni) begin
      if (!rst_ni) raw_valid_q <= 1'b0;
      else if (!enable_i) raw_valid_q <= 1'b0;
      else raw_valid_q <= (warmup_count_q >= RoWarmupCycles);
    end
  end else begin : gen_decimation
    logic [DIV_W-32'sd1:32'sd0] sample_div_count_q;

    always_ff @(posedge clk_i or negedge rst_ni) begin
      if (!rst_ni) begin
        sample_div_count_q <= {DIV_W{1'b0}};
        raw_valid_q        <= 1'b0;
      end else if (!enable_i) begin
        sample_div_count_q <= {DIV_W{1'b0}};
        raw_valid_q        <= 1'b0;
      end else if (warmup_count_q < RoWarmupCycles) begin
        sample_div_count_q <= {DIV_W{1'b0}};
        raw_valid_q        <= 1'b0;
      end else if (sample_div_count_q == SampleDiv - 32'sd1) begin
        sample_div_count_q <= {DIV_W{1'b0}};
        raw_valid_q        <= 1'b1;
      end else begin
        sample_div_count_q <= sample_div_count_q + 1'b1;
        raw_valid_q        <= 1'b0;
      end
    end
  end

  `ASSERT_INIT(NumRoValid_A, NumRo >= 32'd2)
  `ASSERT_INIT(SampleDivValid_A, SampleDiv >= 32'd1)
  `ASSERT_INIT(RoWarmupCyclesValid_A, RoWarmupCycles >= 32'd2)
  // Only the synchronous enable is checked; ro_async_i intentionally crosses
  // into the metastability-catching sampler and is not a synchronous selector.
  `ASSERT_KNOWN(EnableKnown_A, enable_i, clk_i, rst_ni)
  `ASSERT_KNOWN(raw_bit_oKnown, raw_bit_o, clk_i, rst_ni)
  `ASSERT_KNOWN(raw_valid_oKnown, raw_valid_o, clk_i, rst_ni)
  `ASSERT_KNOWN(ring_bits_oKnown, ring_bits_o, clk_i, rst_ni)
endmodule
