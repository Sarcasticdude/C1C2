// Copyright lowRISC contributors (OpenTitan project).
// Copyright FYP project contributors.
// Licensed under the Apache License, Version 2.0, see the Part 1 provenance notes.
// SPDX-License-Identifier: Apache-2.0
//
// Single-bit adaptation of OpenTitan entropy_src_markov_ht.sv at commit
// 41e07c531a2facad304ff81be002bd91793a3c82. Counts unlike, non-overlapping
// pairs (samples 0/1, 2/3, ...) in each health window. See
// doc/V11_MARKOV_PROVENANCE.md for substitutions and threshold semantics.

`timescale 1ns / 1ps

`include "trng_assertions.svh"
module trng_markov_ht #(
    parameter int unsigned WindowSize = 32'd1024,
    parameter int unsigned CountLow   = 32'd0,
    parameter int unsigned CountHigh  = WindowSize / 32'd2
) (
    input  logic bit_i,
    input  logic bit_valid_i,
    input  logic window_end_i,
    input  logic clk_i,
    input  logic rst_ni,
    input  logic restart_i,
    output logic sample_would_fail_o,
    output logic window_pass_o,
    output logic count_err_o
);

  localparam int unsigned MAX_PAIRS = WindowSize / 32'd2;
  localparam int unsigned COUNT_W   = (MAX_PAIRS < 32'd2) ? 32'd1 : $clog2(MAX_PAIRS + 32'd1);

  logic [COUNT_W-32'd1:32'd0] count_q;
  logic [COUNT_W-32'd1:32'd0] count_inv_q;
  logic [COUNT_W-32'd1:32'd0] next_count_w;
  logic                       first_half_q;
  logic                       first_bit_q;
  logic                       unlike_pair_w;
  logic                       overflow_w;

  assign unlike_pair_w = bit_valid_i && first_half_q && (first_bit_q != bit_i);
  assign next_count_w = count_q + {{(COUNT_W - 32'd1) {1'b0}}, unlike_pair_w};
  assign overflow_w = unlike_pair_w && (count_q >= MAX_PAIRS);
  assign count_err_o = (count_q != ~count_inv_q) || (count_q > MAX_PAIRS) || overflow_w;

  // Both limits are inclusive. This combinational verdict includes the final
  // accepted sample and is consumed at the same edge as the APT window end.
  assign sample_would_fail_o = bit_valid_i && window_end_i &&
      (count_err_o || (next_count_w < CountLow) || (next_count_w > CountHigh));
  assign window_pass_o = bit_valid_i && window_end_i && !sample_would_fail_o;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      count_q      <= {COUNT_W{1'b0}};
      count_inv_q  <= {COUNT_W{1'b1}};
      first_half_q <= 1'b0;
      first_bit_q  <= 1'b0;
    end else if (restart_i) begin
      count_q      <= {COUNT_W{1'b0}};
      count_inv_q  <= {COUNT_W{1'b1}};
      first_half_q <= 1'b0;
      first_bit_q  <= 1'b0;
    end else if (bit_valid_i) begin
      if (window_end_i) begin
        count_q      <= {COUNT_W{1'b0}};
        count_inv_q  <= {COUNT_W{1'b1}};
        first_half_q <= 1'b0;
        first_bit_q  <= 1'b0;
      end else if (!first_half_q) begin
        first_bit_q  <= bit_i;
        first_half_q <= 1'b1;
      end else begin
        first_half_q <= 1'b0;
        if (unlike_pair_w) begin
          count_q     <= next_count_w;
          count_inv_q <= ~next_count_w;
        end
      end
    end
  end

  `ASSERT_INIT(WindowValid_A, WindowSize >= 32'd2)
  `ASSERT_INIT(LowValid_A, CountLow <= CountHigh)
  `ASSERT_INIT(HighValid_A, CountHigh <= MAX_PAIRS)
  `ASSERT_KNOWN(ControlKnown_A, {bit_valid_i, window_end_i, restart_i}, clk_i, rst_ni)
  `ASSERT_KNOWN(count_err_oKnown, count_err_o, clk_i, rst_ni)
  `ASSERT_KNOWN(sample_would_fail_oKnown, sample_would_fail_o, clk_i, rst_ni)
endmodule
