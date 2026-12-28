// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// sha256_round_core: Hybrid KMS hardware source.

`timescale 1ns / 1ps
`include "sha256_assert.svh"
// One 512-bit block, arbitrary chaining input, 64 rounds, two clocks/round.
// MS word first. start_i is accepted only with ready_o. Latency: 129 clocks.
// The schedule is a rolling 16-word register window, never BRAM or external IP.
module sha256_round_core (
    input  logic                   clk_i,
    input  logic                   rst_ni,
    input  logic                   zeroize_i,
    input  logic                   start_i,
    input  logic [32'sd511:32'sd0] block_i,
    input  logic [32'sd255:32'sd0] chain_i,
    output logic                   ready_o,
    output logic                   busy_o,
    output logic                   done_o,
    output logic [32'sd255:32'sd0] chain_o,
    output logic                   fault_o
);
  import sha256_pkg::*;

  (* FSM_ENCODING="none", DONT_TOUCH="TRUE", MAX_FANOUT=32'd64 *)
  sha256_round_state_e state_q;
  sha256_round_state_e state_d;
  logic [32'sd5:32'sd0] round_q;
  logic [32'sd31:32'sd0] w_q[32'sd0:32'sd15];
  logic [32'sd31:32'sd0] a_q, b_q, c_q, d_q, e_q, f_q, g_q, h_q;
  logic [32'sd31:32'sd0] partial_q, kw_q, t2_q, next_w_q;
  logic [32'sd255:32'sd0] initial_q, result_q;
  logic done_q;
  logic signed [31:0] i;
  logic [32'sd31:32'sd0] t1;
  assign t1 = partial_q + kw_q;
  assign ready_o = rst_ni && !zeroize_i && state_q == StRoundIdle;
  assign busy_o = rst_ni && !zeroize_i && state_q != StRoundIdle;
  // R-SEC-01: invalid controller codes must suppress chaining-value release.
  assign fault_o = rst_ni && !(state_q == StRoundIdle || state_q == StRoundPrep ||
      state_q == StRoundExec || state_q == StRoundAdd);
  assign done_o = rst_ni && !zeroize_i && !fault_o && done_q;
  assign chain_o = done_o ? result_q : 256'b0;
  always_comb begin
    state_d = state_q;
    if (!rst_ni) state_d = StRoundIdle;
    else if (state_q == StRoundFault) state_d = StRoundFault;
    else if (zeroize_i) state_d = StRoundIdle;
    else begin
      case (state_q)
        StRoundIdle: if (start_i) state_d = StRoundPrep;
        StRoundPrep: state_d = StRoundExec;
        StRoundExec: state_d = (round_q == 6'd63) ? StRoundAdd : StRoundPrep;
        StRoundAdd: state_d = StRoundIdle;
        StRoundFault: state_d = StRoundFault;
        default: state_d = StRoundFault;
      endcase
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) state_q <= StRoundIdle;
    else state_q <= state_d;
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin

      round_q <= '0;
      done_q <= '0;
      initial_q <= '0;
      result_q <= '0;
      a_q <= '0;
      b_q <= '0;
      c_q <= '0;
      d_q <= '0;
      e_q <= '0;
      f_q <= '0;
      g_q <= '0;
      h_q <= '0;
      partial_q <= '0;
      kw_q <= '0;
      t2_q <= '0;
      next_w_q <= '0;
      for (i = '0; i < 32'd16; i = i + 32'sd1) w_q[i] <= '0;
    end else if (zeroize_i) begin

      round_q <= '0;
      done_q <= '0;
      initial_q <= '0;
      result_q <= '0;
      a_q <= '0;
      b_q <= '0;
      c_q <= '0;
      d_q <= '0;
      e_q <= '0;
      f_q <= '0;
      g_q <= '0;
      h_q <= '0;
      partial_q <= '0;
      kw_q <= '0;
      t2_q <= '0;
      next_w_q <= '0;
      for (i = '0; i < 32'd16; i = i + 32'sd1) w_q[i] <= '0;
    end else begin
      done_q   <= '0;
      result_q <= '0;
      case (state_q)
        StRoundIdle:
        if (start_i) begin
          initial_q <= chain_i;
          {a_q, b_q, c_q, d_q, e_q, f_q, g_q, h_q} <= chain_i;
          for (i = '0; i < 32'd16; i = i + 32'sd1) w_q[i] <= block_i[32'sd511-i*32'sd32-:32'sd32];
          round_q <= '0;

        end
        StRoundPrep: begin
          partial_q <= h_q + big1(e_q) + ((e_q & f_q) ^ (~e_q & g_q));
          kw_q <= round_k(round_q) + w_q[32'sd0];
          t2_q <= big0(a_q) + ((a_q & b_q) ^ (a_q & c_q) ^ (b_q & c_q));
          next_w_q <= small1(w_q[32'sd14]) + w_q[32'sd9] + small0(w_q[32'sd1]) + w_q[32'sd0];

        end
        StRoundExec: begin
          a_q <= t1 + t2_q;
          b_q <= a_q;
          c_q <= b_q;
          d_q <= c_q;
          e_q <= d_q + t1;
          f_q <= e_q;
          g_q <= f_q;
          h_q <= g_q;
          for (i = '0; i < 32'd15; i = i + 32'sd1) w_q[i] <= w_q[i+32'sd1];
          w_q[32'sd15] <= next_w_q;
          if (round_q != 6'd63) begin
            round_q <= round_q + 1'b1;

          end
        end
        StRoundAdd: begin
          result_q <= {
            initial_q[32'sd255:32'sd224] + a_q,
            initial_q[32'sd223:32'sd192] + b_q,
            initial_q[32'sd191:32'sd160] + c_q,
            initial_q[32'sd159:32'sd128] + d_q,
            initial_q[32'sd127:32'sd96] + e_q,
            initial_q[32'sd95:32'sd64] + f_q,
            initial_q[32'sd63:32'sd32] + g_q,
            initial_q[32'sd31:32'sd0] + h_q
          };
          done_q <= 1'd1;

          initial_q <= '0;
          round_q <= '0;
          a_q <= '0;
          b_q <= '0;
          c_q <= '0;
          d_q <= '0;
          e_q <= '0;
          f_q <= '0;
          g_q <= '0;
          h_q <= '0;
          partial_q <= '0;
          kw_q <= '0;
          t2_q <= '0;
          next_w_q <= '0;
          for (i = '0; i < 32'd16; i = i + 32'sd1) w_q[i] <= '0;
        end
        default: begin
          round_q <= '0;
          done_q <= 1'b0;
          initial_q <= '0;
          result_q <= '0;
          a_q <= '0;
          b_q <= '0;
          c_q <= '0;
          d_q <= '0;
          e_q <= '0;
          f_q <= '0;
          g_q <= '0;
          h_q <= '0;
          partial_q <= '0;
          kw_q <= '0;
          t2_q <= '0;
          next_w_q <= '0;
          for (i = 32'd0; i < 32'd16; i = i + 32'd1) w_q[i] <= '0;
        end
      endcase
    end
  end

  // Simulation assertions check known outputs and private handoffs.
  `SHA_ASSERT_KNOWN(ReadyKnown_A, ready_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BusyKnown_A, busy_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(DoneKnown_A, done_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(ChainKnown_A, chain_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(FaultKnown_A, fault_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SelectorsKnown_A, {state_q, start_i, zeroize_i}, clk_i, !rst_ni)
  `SHA_ASSERT(ChainPrivate_SEC, done_o || chain_o == '0, clk_i, !rst_ni)
  `SHA_ASSERT(FaultBlocksRelease_SEC, !fault_o || (!ready_o && !done_o && chain_o == '0), clk_i,
          !rst_ni)
endmodule
