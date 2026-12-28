// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// sha256_conditioner: Hybrid KMS hardware source.

`timescale 1ns / 1ps
`include "sha256_assert.svh"
// KMS entropy conditioner. Only health-approved samples count. No upstream
// backpressure exists in PART1; unaccepted samples are deliberately discarded.
// Message: RAW_BITS fresh bits || 64-bit DOMAIN_TAG || 64-bit reserved counter.
// First accepted entropy bit is the message's most significant bit. All fields
// and bytes are big endian. Output is a one-clock private hardware handoff.
module sha256_conditioner #(
    parameter int unsigned RawBits = 32'sd1024,
    parameter logic [32'sd63:32'sd0] DomainTag = 64'h4b4d532d_53454544  // ASCII KMS-SEED
) (
    input  logic                   clk_i,
    input  logic                   rst_ni,
    input  logic                   zeroize_i,
    input  logic                   tamper_i,
    input  logic                   debug_i,
    input  logic                   start_i,
    input  logic                   entropy_bit_i,
    input  logic                   entropy_valid_i,
    input  logic                   health_ok_i,
    input  logic                   health_fail_i,
    output logic                   ready_o,
    output logic                   busy_o,
    output logic                   entropy_accept_o,
    output logic                   selftest_done_o,
    output logic                   fault_o,
    output logic [32'sd255:32'sd0] seed_o,
    output logic                   seed_valid_o,
    output logic                   zeroize_done_o,
    output logic [ 32'sd63:32'sd0] blocks_reserved_o
);
  import sha256_pkg::*;
  localparam int unsigned RAW_BYTES = RawBits / 32'sd8;
  localparam int unsigned COUNT_W = $clog2(RawBits + 32'sd1);
  localparam int unsigned SEND_W = $clog2(RAW_BYTES + 32'sd16);

  localparam logic [32'sd255:32'sd0] EMPTY_HASH =
      256'he3b0c442_98fc1c14_9afbf4c8_996fb924_27ae41e4_649b934c_a495991b_7852b855;
  localparam logic [32'sd255:32'sd0] ABC_HASH =
      256'hba7816bf_8f01cfea_414140de_5dae2223_b00361a3_96177a9c_b410ff61_f20015ad;
  logic alert;
  assign alert = tamper_i || debug_i || health_fail_i;
  logic local_rst_n, control_rst_n;
  (* FSM_ENCODING="none", DONT_TOUCH="TRUE", MAX_FANOUT=32'd64 *)
  sha256_conditioner_state_e state_q;
  sha256_conditioner_state_e state_d;
  logic [RawBits-32'sd1:32'sd0] raw_q;
  logic [COUNT_W-32'sd1:32'sd0] count_q;
  logic [SEND_W-32'sd1:32'sd0] send_q;
  logic [32'sd63:32'sd0] counter_q, reserved_q;
  logic exhausted_q, fault_q, kat_q, selftest_q;
  (* ASYNC_REG="TRUE", SHREG_EXTRACT="NO" *) logic [32'sd1:32'sd0] alert_sync_q, clear_sync_q;
  logic [32'sd1:32'sd0] kat_byte_q;
  logic [32'sd255:32'sd0] seed_q;
  logic seed_valid_q;
  logic state_fault, kat_mismatch, kat_scrub_q;
  // Register eight independent word comparisons before the KAT decision.
  // No private request is admitted until the registered verdict and scrub pass.
  (* DONT_TOUCH="TRUE" *) logic [7:0] kat_word_mismatch_q;
  logic kat_result_pending_q;
  logic sha_ready, sha_data_ready, sha_valid, sha_error;
  logic [32'sd255:32'sd0] sha_digest;
  logic [  32'sd7:32'sd0] sha_data;
  logic sha_keep, sha_last;
  // The alert checks current encoded state, avoiding the wide KAT comparison
  // and hash/collect next-state decision tree on private seed output timing.
  assign state_fault = !(state_q == StConditionerKatStart ||
      state_q == StConditionerKatFeed || state_q == StConditionerKatWait ||
      state_q == StConditionerIdle || state_q == StConditionerCollect ||
      state_q == StConditionerHashStart || state_q == StConditionerHashFeed ||
      state_q == StConditionerHashWait);
  assign kat_mismatch = state_q == StConditionerKatWait && kat_result_pending_q &&
      (|kat_word_mismatch_q);
  logic source_lost;
  assign source_lost = selftest_q && !health_ok_i;
  logic start_accepted;
  assign start_accepted = start_i && ready_o;
  logic accept_sample;
  assign accept_sample = local_rst_n && !fault_q && state_q == StConditionerCollect &&
      health_ok_i && entropy_valid_i;
  sha256_reset_sync u_secure_reset (
      .clk_i  (clk_i),
      .arst_ni(rst_ni && !zeroize_i && !alert),
      .rst_no (local_rst_n)
  );
  // Persistent within-boot allocation/status registers also need synchronized
  // system-reset release; security zeroize must not reset this separate domain.
  sha256_reset_sync u_control_reset (
      .clk_i  (clk_i),
      .arst_ni(rst_ni),
      .rst_no (control_rst_n)
  );
  assign ready_o = local_rst_n && !fault_q && !exhausted_q && selftest_q && health_ok_i &&
      state_q == StConditionerIdle;
  assign busy_o = local_rst_n && state_q != StConditionerIdle && state_q != StConditionerFault;
  assign selftest_done_o = local_rst_n && selftest_q && !fault_q;
  assign fault_o = fault_q || alert || state_fault ||
      (exhausted_q && state_q == StConditionerIdle);
  // Async alerts clear flops through u_secure_reset; do not also route an
  // unsynchronized health alert to thousands of register D/enable inputs.
  assign entropy_accept_o = accept_sample && !alert;
  assign seed_valid_o = local_rst_n && !fault_o && health_ok_i && seed_valid_q;
  assign seed_o = seed_valid_o ? seed_q : 256'b0;
  assign blocks_reserved_o = counter_q;
  assign zeroize_done_o = clear_sync_q[32'sd1] && !local_rst_n;

  // Reserve at request acceptance, not delivery: aborted blocks consume an ID.
  // A security zeroize does not rewind IDs. Only full system reset does.
  always_ff @(posedge clk_i or negedge control_rst_n) begin
    if (!control_rst_n) begin
      counter_q <= '0;
      exhausted_q <= '0;
      fault_q <= '0;
      alert_sync_q <= '0;
      clear_sync_q <= '0;
    end else begin
      alert_sync_q <= {alert_sync_q[32'sd0], alert};
      clear_sync_q <= {clear_sync_q[32'sd0], zeroize_i};
      if (alert_sync_q[32'sd1] || sha_error || state_fault || kat_mismatch)
        fault_q <= 1'd1;
      if (start_accepted) begin
        if (counter_q == 64'hffffffff_ffffffff) exhausted_q <= 1'd1;
        else counter_q <= counter_q + 1'b1;
      end
    end
  end

  always_comb begin
    sha_data = '0;
    sha_keep = 32'sd1;
    sha_last = '0;
    if (state_q == StConditionerKatFeed) begin
      if (!kat_q) begin
        sha_keep = '0;
        sha_last = 32'sd1;
      end else begin
        case (kat_byte_q)
          32'sd0:  sha_data = 8'h61;
          32'sd1:  sha_data = 8'h62;
          default: sha_data = 8'h63;
        endcase
        sha_last = kat_byte_q == 2'd2;
      end
    end else if (state_q == StConditionerHashFeed) begin
      if (send_q < RAW_BYTES) sha_data = raw_q[RawBits-32'sd1-:32'sd8];
      else if (send_q < RAW_BYTES + 32'sd8)
        sha_data = DomainTag[32'sd63-(send_q-RAW_BYTES)*32'sd8-:32'sd8];
      else sha_data = reserved_q[32'sd63-(send_q-RAW_BYTES-32'sd8)*32'sd8-:32'sd8];
      sha_last = send_q == RAW_BYTES + 32'sd15;
    end
  end
  sha256_stream u_sha (
      .clk_i         (clk_i),
      .rst_ni        (local_rst_n),
      .zeroize_i     (source_lost || fault_q || kat_scrub_q),
      .start_i       (state_q == StConditionerKatStart || state_q == StConditionerHashStart),
      .data_i        (sha_data),
      .data_valid_i  (state_q == StConditionerKatFeed || state_q == StConditionerHashFeed),
      .data_keep_i   (sha_keep),
      .data_last_i   (sha_last),
      .ready_o       (sha_ready),
      .data_ready_o  (sha_data_ready),
      .busy_o        (),
      .digest_valid_o(sha_valid),
      .digest_o      (sha_digest),
      .error_o       (sha_error)
  );
  always_comb begin
    state_d = state_q;
    if (!local_rst_n) state_d = StConditionerKatStart;
    else if (fault_q || sha_error || state_q == StConditionerFault) state_d = StConditionerFault;
    else if (source_lost) state_d = StConditionerIdle;
    else begin
      case (state_q)
        StConditionerKatStart: if (sha_ready) state_d = StConditionerKatFeed;
        StConditionerKatFeed:
        if (sha_data_ready && (!kat_q || kat_byte_q == 2'd2)) state_d = StConditionerKatWait;
        StConditionerKatWait:
        if (kat_result_pending_q) begin
          if (kat_mismatch) state_d = StConditionerFault;
          else if (!kat_q) state_d = StConditionerKatStart;
          else state_d = StConditionerIdle;
        end
        StConditionerIdle: if (start_accepted) state_d = StConditionerCollect;
        StConditionerCollect:
        if (accept_sample && count_q == COUNT_W'(RawBits - 32'd1)) state_d = StConditionerHashStart;
        StConditionerHashStart: if (sha_ready) state_d = StConditionerHashFeed;
        StConditionerHashFeed: if (sha_data_ready && sha_last) state_d = StConditionerHashWait;
        StConditionerHashWait: if (sha_valid) state_d = StConditionerIdle;
        StConditionerFault: state_d = StConditionerFault;
        default: state_d = StConditionerFault;
      endcase
    end
  end

  always_ff @(posedge clk_i or negedge local_rst_n) begin
    if (!local_rst_n) state_q <= StConditionerKatStart;
    else state_q <= state_d;
  end

  always_ff @(posedge clk_i or negedge local_rst_n) begin
    if (!local_rst_n) begin

      raw_q <= '0;
      count_q <= '0;
      send_q <= '0;
      reserved_q <= '0;
      kat_q <= '0;
      kat_byte_q <= '0;
      kat_scrub_q <= '0;
      selftest_q <= '0;
      seed_q <= '0;
      seed_valid_q <= '0;
      kat_word_mismatch_q <= '0;
      kat_result_pending_q <= 1'b0;
    end else begin
      kat_word_mismatch_q <= '0;
      kat_result_pending_q <= 1'b0;
      if (kat_scrub_q) begin
        kat_scrub_q <= 1'b0;
        selftest_q <= 1'b1;
      end
      seed_q <= '0;
      seed_valid_q <= '0;
      if (fault_q || sha_error) begin

        raw_q <= '0;
        count_q <= '0;
        send_q <= '0;
        reserved_q <= '0;
        selftest_q <= '0;
      end else if (source_lost) begin

        raw_q <= '0;
        count_q <= '0;
        send_q <= '0;
        reserved_q <= '0;
      end else
        case (state_q)
          StConditionerKatStart:
          if (sha_ready) begin

            kat_byte_q <= '0;
          end
          StConditionerKatFeed:
          if (sha_data_ready) begin
            if (!kat_q || kat_byte_q == 2'd2) begin
            end else kat_byte_q <= kat_byte_q + 1'b1;
          end
          StConditionerKatWait:
          if (sha_valid) begin
            for (int word_index = 0; word_index < 8; word_index++) begin
              kat_word_mismatch_q[word_index] <=
                  sha_digest[word_index*32 +: 32] !=
                  (kat_q ? ABC_HASH[word_index*32 +: 32] : EMPTY_HASH[word_index*32 +: 32]);
            end
            kat_result_pending_q <= 1'b1;
          end else if (kat_result_pending_q) begin
            if (kat_mismatch) begin
            end else if (!kat_q) begin
              kat_q <= 1'd1;

            end else begin
              // Scrub the entire streaming SHA datapath before private
              // admission. The KAT digest cannot become conditioning state.
              kat_scrub_q <= 1'b1;

            end
          end
          StConditionerIdle:
          if (start_accepted) begin
            reserved_q <= counter_q;
            raw_q <= '0;
            count_q <= '0;

          end
          StConditionerCollect:
          if (accept_sample) begin
            raw_q <= {raw_q[RawBits-32'sd2:32'sd0], entropy_bit_i};
            if (count_q == RawBits - 32'sd1) begin
              count_q <= '0;

            end else count_q <= count_q + 1'b1;
          end
          StConditionerHashStart:
          if (sha_ready) begin
            send_q <= '0;

          end
          StConditionerHashFeed:
          if (sha_data_ready) begin
            if (send_q < RAW_BYTES) raw_q <= {raw_q[RawBits-32'sd9:32'sd0], 8'b0};
            if (sha_last) begin

              send_q <= '0;
              reserved_q <= '0;
            end else send_q <= send_q + 1'b1;
          end
          StConditionerHashWait:
          if (sha_valid) begin
            seed_q <= sha_digest;
            seed_valid_q <= 1'd1;

            raw_q <= '0;
            count_q <= '0;
            reserved_q <= '0;
          end
          StConditionerFault: begin
            raw_q <= '0;
            reserved_q <= '0;
          end
          default: begin

            raw_q <= '0;
            reserved_q <= '0;
            selftest_q <= '0;
          end
        endcase
    end
  end
  // Invalid profiles fail elaboration instead of silently undercollecting.

  if (RawBits < 32'sd512 || RawBits % 32'sd8 != '0) begin : gen_invalid_profile
    INVALID_RAW_BITS_REQUIRE_MULTIPLE_OF_8_AND_AT_LEAST_512 u_invalid_profile ();
  end

  // Simulation assertions check known outputs and private handoffs.
  `SHA_ASSERT_KNOWN(ReadyKnown_A, ready_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BusyKnown_A, busy_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(EntropyAcceptKnown_A, entropy_accept_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SelftestDoneKnown_A, selftest_done_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(FaultKnown_A, fault_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SeedKnown_A, seed_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SeedValidKnown_A, seed_valid_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(ZeroizeDoneKnown_A, zeroize_done_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BlocksReservedKnown_A, blocks_reserved_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SelectorsKnown_A,
                    {state_q, kat_byte_q, kat_q, send_q, health_ok_i}, clk_i, !rst_ni)
  `SHA_ASSERT(SeedPrivate_SEC, seed_valid_o || seed_o == '0, clk_i, !rst_ni)
  `SHA_ASSERT(SeedQualified_SEC,
              !seed_valid_o || (selftest_done_o && health_ok_i && !fault_o), clk_i,
          !rst_ni)
endmodule
