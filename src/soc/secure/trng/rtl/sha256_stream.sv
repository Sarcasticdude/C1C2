// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// sha256_stream: Hybrid KMS hardware source.

`timescale 1ns / 1ps
`include "sha256_assert.svh"
// Full SHA-256 for byte-aligned messages of 0..(2^61-1) bytes. No size buffer.
// start_i/ready_o opens a message; data_valid_i/data_ready_o transfers a beat.
// keep=1 transfers one byte; last=1 ends the message. keep=0,last=1 is an
// empty final marker (also hashes the empty message). keep=0,last=0 is invalid.
// Hold byte/keep/last stable while valid && !ready. Start while busy is ignored.
// digest_o is private, valid for one clock only. Abort with zeroize_i anytime.
module sha256_stream (
    input  logic                   clk_i,
    input  logic                   rst_ni,
    input  logic                   zeroize_i,
    input  logic                   start_i,
    input  logic [  32'sd7:32'sd0] data_i,
    input  logic                   data_valid_i,
    input  logic                   data_keep_i,
    input  logic                   data_last_i,
    output logic                   ready_o,
    output logic                   data_ready_o,
    output logic                   busy_o,
    output logic                   digest_valid_o,
    output logic [32'sd255:32'sd0] digest_o,
    output logic                   error_o
);
  import sha256_pkg::*;

  (* FSM_ENCODING="none", DONT_TOUCH="TRUE", MAX_FANOUT=32'd64 *)
  sha256_stream_state_e state_q;
  sha256_stream_state_e state_d;
  logic [32'sd511:32'sd0] buffer_q;
  logic [32'sd255:32'sd0] chain_q, digest_q;
  logic [32'sd63:32'sd0] bit_length_q;
  logic [ 32'sd5:32'sd0] count_q;
  logic end_pending_q, length_pending_q, final_block_q, valid_q, error_q;
  logic core_ready, core_done, core_fault;
  logic state_fault;
  logic [32'sd255:32'sd0] core_chain;
  // Check registered codes directly; alert timing must not include next-state
  // message/padding decisions or a complete decode of the next-state vector.
  assign state_fault = !(state_q == StStreamIdle || state_q == StStreamReceive ||
      state_q == StStreamPad || state_q == StStreamPadLength ||
      state_q == StStreamLaunch || state_q == StStreamWaitCore ||
      state_q == StStreamInputError);
  assign ready_o = rst_ni && !zeroize_i && state_q == StStreamIdle;
  assign data_ready_o = rst_ni && !zeroize_i && state_q == StStreamReceive;
  assign busy_o = rst_ni && !zeroize_i && state_q != StStreamIdle;
  assign digest_valid_o = rst_ni && !zeroize_i && !state_fault && !core_fault && valid_q;
  assign digest_o = digest_valid_o ? digest_q : 256'b0;
  assign error_o = rst_ni && (core_fault || state_fault || (!zeroize_i && error_q));
  sha256_round_core u_rounds (
      .clk_i    (clk_i),
      .rst_ni   (rst_ni),
      .zeroize_i(zeroize_i),
      .start_i  (state_q == StStreamLaunch),
      .block_i  (buffer_q),
      .chain_i  (chain_q),
      .ready_o  (core_ready),
      .busy_o   (),
      .done_o   (core_done),
      .chain_o  (core_chain),
      .fault_o  (core_fault)
  );
  always_comb begin
    state_d = state_q;
    if (!rst_ni) state_d = StStreamIdle;
    else if (state_q == StStreamFault || core_fault) state_d = StStreamFault;
    else if (zeroize_i) state_d = StStreamIdle;
    else begin
      case (state_q)
        StStreamIdle: if (start_i) state_d = StStreamReceive;
        StStreamReceive:
        if (data_valid_i) begin
          if ((!data_keep_i && !data_last_i) ||
              (data_keep_i && bit_length_q == 64'hffff_ffff_ffff_fff8))
            state_d = StStreamInputError;
          else if (data_keep_i) begin
            if (count_q == 6'd63) state_d = StStreamLaunch;
            else if (data_last_i) state_d = StStreamPad;
          end else state_d = StStreamPad;
        end
        StStreamPad: state_d = StStreamLaunch;
        StStreamPadLength: state_d = StStreamLaunch;
        StStreamLaunch: if (core_ready) state_d = StStreamWaitCore;
        StStreamWaitCore:
        if (core_done) begin
          if (final_block_q) state_d = StStreamIdle;
          else if (length_pending_q) state_d = StStreamPadLength;
          else if (end_pending_q) state_d = StStreamPad;
          else state_d = StStreamReceive;
        end
        StStreamInputError: state_d = StStreamInputError;
        StStreamFault: state_d = StStreamFault;
        default: state_d = StStreamFault;
      endcase
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) state_q <= StStreamIdle;
    else state_q <= state_d;
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin

      buffer_q <= '0;
      chain_q <= '0;
      digest_q <= '0;
      bit_length_q <= '0;
      count_q <= '0;
      end_pending_q <= '0;
      length_pending_q <= '0;
      final_block_q <= '0;
      valid_q <= '0;
      error_q <= '0;
    end else if (zeroize_i) begin

      buffer_q <= '0;
      chain_q <= '0;
      digest_q <= '0;
      bit_length_q <= '0;
      count_q <= '0;
      end_pending_q <= '0;
      length_pending_q <= '0;
      final_block_q <= '0;
      valid_q <= '0;
      error_q <= '0;
    end else begin
      valid_q  <= '0;
      digest_q <= '0;
      case (state_q)
        StStreamIdle:
        if (start_i) begin

          chain_q <= SHA256_IV;
          buffer_q <= '0;
          bit_length_q <= '0;
          count_q <= '0;
          end_pending_q <= '0;
          length_pending_q <= '0;
          final_block_q <= '0;
          error_q <= '0;
        end
        StStreamReceive:
        if (data_valid_i) begin
          if ((!data_keep_i && !data_last_i) ||
              (data_keep_i && bit_length_q == 64'hffffffff_fffffff8)) begin
            error_q <= 1'd1;

            buffer_q <= '0;
            chain_q <= '0;
            bit_length_q <= '0;
            count_q <= '0;
          end else if (data_keep_i) begin
            buffer_q[32'sd511-count_q*32'sd8-:32'sd8] <= data_i;
            bit_length_q <= bit_length_q + 64'd8;
            if (count_q == 6'd63) begin

              count_q <= '0;
              end_pending_q <= data_last_i;
              final_block_q <= '0;
            end else begin
              count_q <= count_q + 1'b1;
              if (data_last_i) begin
              end
            end
          end else begin
          end
        end
        StStreamPad: begin
          buffer_q[32'sd511-count_q*32'sd8-:32'sd8] <= 8'h80;
          if (count_q <= 6'd55) begin
            buffer_q[32'sd63:32'sd0] <= bit_length_q;
            final_block_q <= 1'd1;
          end else begin
            length_pending_q <= 1'd1;
            final_block_q <= '0;
          end

        end
        StStreamPadLength: begin
          buffer_q <= {448'b0, bit_length_q};
          final_block_q <= 1'd1;
          length_pending_q <= '0;

        end
        StStreamLaunch:
        if (core_ready) begin
        end
        StStreamWaitCore:
        if (core_done) begin
          buffer_q <= '0;
          count_q  <= '0;
          if (final_block_q) begin
            digest_q <= core_chain;
            valid_q <= 1'd1;

            chain_q <= '0;
            bit_length_q <= '0;
            final_block_q <= '0;
            end_pending_q <= '0;
            length_pending_q <= '0;
          end else begin
            chain_q <= core_chain;
            if (length_pending_q) begin
            end else if (end_pending_q) begin

              end_pending_q <= '0;
            end else begin
            end
          end
        end
        StStreamInputError: begin
          buffer_q <= '0;
          chain_q  <= '0;
        end
        default: begin

          error_q  <= 1'd1;
          buffer_q <= '0;
          chain_q  <= '0;
        end
      endcase
    end
  end

  // Simulation assertions check known outputs and private handoffs.
  `SHA_ASSERT_KNOWN(ReadyKnown_A, ready_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(DataReadyKnown_A, data_ready_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BusyKnown_A, busy_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(DigestValidKnown_A, digest_valid_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(DigestKnown_A, digest_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(ErrorKnown_A, error_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SelectorsKnown_A,
                    {state_q, data_valid_i, data_keep_i, data_last_i}, clk_i, !rst_ni)
  `SHA_ASSERT(DigestPrivate_SEC, digest_valid_o || digest_o == '0, clk_i, !rst_ni)
  `SHA_ASSERT(ReadyBusyExclusive_A, !(ready_o && busy_o), clk_i, !rst_ni)
endmodule
