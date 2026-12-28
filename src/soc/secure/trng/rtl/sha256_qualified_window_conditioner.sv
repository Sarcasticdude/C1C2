// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// Private handoff from one qualified physical collection to one SHA-256 block.

`timescale 1ns / 1ps
`include "sha256_assert.svh"
// The allocator alone owns this endpoint. A request reserves one future,
// non-overlapping source window. Each accepted bit is consumed exactly once.
// The source must hold bit/last while valid && !ready, and must assert last
// on precisely the RawBits-th accepted bit. A source/protocol fault is fatal.
module sha256_qualified_window_conditioner #(
    parameter int unsigned RawBits = 32'd1024,
    parameter logic [63:0] DomainTag = 64'h4b4d532d_53454544
) (
    input  logic         clk_i,
    input  logic         rst_ni,
    input  logic         zeroize_i,
    input  logic         kill_i,
    input  logic         abort_i,
    input  logic         debug_i,
    input  logic         source_health_ok_i,
    input  logic         source_fault_i,
    input  logic         block_request_valid_i,
    output logic         block_request_ready_o,
    output logic         collection_request_valid_o,
    input  logic         collection_request_ready_i,
    input  logic         collection_bit_i,
    input  logic         collection_bit_valid_i,
    output logic         collection_bit_ready_o,
    input  logic         collection_last_i,
    output logic         collection_abort_o,
    output logic [255:0] block_o,
    output logic         block_valid_o,
    input  logic         block_ready_i,
    output logic [63:0]  block_id_o,
    output logic         busy_o,
    output logic         selftest_done_o,
    output logic         fault_o,
    output logic         clear_done_o
);
  import sha256_pkg::*;
  localparam int unsigned COUNT_W = $clog2(RawBits);

  // Security-critical: sparse control codes detect injected early delivery.
  // The terminal fault state requires a system reset to recover.
  (* FSM_ENCODING="none", DONT_TOUCH="TRUE" *) sha256_window_state_e state_q;
  sha256_window_state_e state_d;
  // Registered copy of (state_q == StWindowFault) for the conditioner's
  // zeroize/tamper inputs, which reach its asynchronous reset. Decoding the
  // multi-bit state_q there can glitch on FPGA while the FSM moves (Vivado
  // LUTAR-1); this flop changes at the same edge as the decode it replaces.
  (* DONT_TOUCH="TRUE" *) logic window_fault_q;
  // Registered copy of source_fault_i for the conditioner's health_fail_i,
  // which also reaches its asynchronous reset (alert -> u_secure_reset).
  // source_fault_i includes the Part 1 Markov count-integrity compare, which
  // is combinational and glitches on FPGA on every count update. Masking stays
  // immediate: health_ok_i, fault_o and every handshake below still use the
  // combinational source_fault_i; only the async scrub starts one cycle later.
  (* DONT_TOUCH="TRUE" *) logic source_fault_q;
  // This count stops at RawBits - 1. An early or missing final marker faults;
  // it never wraps during an accepted collection.
  logic [COUNT_W-32'd1:0] count_q;
  // Part 1 streams byte 0 bit 0 first. Buffer one complete byte, then feed
  // that byte bit 7 first to the existing MSB-first SHA message collector.
  logic [7:0] byte_q;
  logic [2:0] receive_bit_q, send_bit_q;
  logic byte_full_q, collection_complete_q;
  // Security-critical: block_q is a private conditioned entropy value. It is
  // exposed only with a matching valid/ready transaction; allocator ownership
  // and production overwrite policy remain integration requirements.
  logic [255:0] block_q;
  logic [63:0] block_id_q;
  logic block_valid_q;
  logic conditioner_ready, conditioner_accept, conditioner_fault;
  logic conditioner_seed_valid, conditioner_zeroize_done;
  logic [255:0] conditioner_seed;
  logic [63:0] blocks_reserved;
  logic request_accept, bit_accept, protocol_error, clear_now, source_lost, state_fault;
  logic clear_pending_q, clear_done_q, wrapper_cleared_q;
  logic [2:0] clear_request_previous_q;
  logic fault_previous_q, clear_event;
  // Security-critical: capture a sub-cycle urgent kill so a short pulse
  // cannot release a private block when the pin falls before the next clock.
  // Global reset must be held through a clock edge to clear this latch.
  logic kill_latched_q;

  assign clear_now = zeroize_i || kill_i || kill_latched_q || abort_i;
  // Part 1 intentionally drops health_ok during a commanded clear. That
  // expected transition discards the job; it is not a terminal health fault.
  assign source_lost = state_q != StWindowIdle && !clear_now &&
      !source_health_ok_i;
  assign state_fault = !(state_q == StWindowIdle || state_q == StWindowCollect ||
      state_q == StWindowWaitDigest || state_q == StWindowDeliver);
  assign fault_o = kill_i || kill_latched_q || source_fault_i || source_lost ||
      conditioner_fault || state_fault;
  // Abort and zeroize are synchronous requests. The asynchronous urgent kill
  // is retained by kill_latched_q, so even a sub-cycle pulse starts a clear.
  // Detect each explicit input independently: a new zeroize under an already
  // held kill must invalidate the old acknowledgement.
  assign clear_event = (abort_i && !clear_request_previous_q[0]) ||
      (zeroize_i && !clear_request_previous_q[1]) ||
      (kill_i && !clear_request_previous_q[2]) ||
      (fault_o && !fault_previous_q);
  assign block_request_ready_o = state_q == StWindowIdle && conditioner_ready &&
      collection_request_ready_i && source_health_ok_i && !fault_o && !clear_now;
  assign collection_request_valid_o = state_q == StWindowIdle && conditioner_ready &&
      block_request_valid_i && source_health_ok_i && !fault_o && !clear_now;
  assign request_accept = block_request_valid_i && block_request_ready_o;
  assign collection_bit_ready_o = state_q == StWindowCollect && !byte_full_q &&
      !collection_complete_q &&
      !fault_o && !clear_now;
  assign bit_accept = collection_bit_valid_i && collection_bit_ready_o;
  assign protocol_error = bit_accept &&
      (collection_last_i != (count_q == COUNT_W'(RawBits - 32'd1)));
  assign collection_abort_o = clear_now || fault_o;
  assign block_valid_o = block_valid_q && !fault_o && !clear_now;
  assign block_o = block_valid_o ? block_q : '0;
  assign block_id_o = block_valid_o ? block_id_q : '0;
  assign busy_o = state_q != StWindowIdle && !fault_o && !clear_now;
  assign clear_done_o = clear_done_q && !clear_event && !request_accept;

  // The KAT, hash formatting, domain tag and monotonic reservation remain in
  // the existing conditioner. The source's diagnostic raw tap is never used.
  sha256_conditioner #(
      .RawBits(RawBits),
      .DomainTag(DomainTag)
  ) u_conditioner (
      .clk_i            (clk_i),
      .rst_ni           (rst_ni),
      .zeroize_i        (clear_now || window_fault_q),
      .tamper_i         (kill_i || kill_latched_q || window_fault_q),
      .debug_i          (debug_i),
      .start_i          (request_accept),
      .entropy_bit_i    (byte_q[send_bit_q]),
      .entropy_valid_i  (state_q == StWindowCollect && byte_full_q &&
                         !fault_o && !clear_now),
      .health_ok_i      (source_health_ok_i && !source_fault_i),
      .health_fail_i    (source_fault_q),
      .ready_o          (conditioner_ready),
      .busy_o           (),
      .entropy_accept_o (conditioner_accept),
      .selftest_done_o  (selftest_done_o),
      .fault_o          (conditioner_fault),
      .seed_o           (conditioner_seed),
      .seed_valid_o     (conditioner_seed_valid),
      .zeroize_done_o   (conditioner_zeroize_done),
      .blocks_reserved_o(blocks_reserved)
  );

  always_comb begin
    state_d = state_q;
    if (!rst_ni) state_d = StWindowIdle;
    else if (fault_o || protocol_error) state_d = StWindowFault;
    else if (clear_now) state_d = StWindowIdle;
    else begin
      case (state_q)
        StWindowIdle: if (request_accept) state_d = StWindowCollect;
        StWindowCollect: if (collection_complete_q && byte_full_q &&
            send_bit_q == 3'd0 && conditioner_accept) state_d = StWindowWaitDigest;
        StWindowWaitDigest: if (conditioner_seed_valid) state_d = StWindowDeliver;
        StWindowDeliver: if (block_ready_i) state_d = StWindowIdle;
        StWindowFault: state_d = StWindowFault;
        default: state_d = StWindowFault;
      endcase
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) state_q <= StWindowIdle;
    else state_q <= state_d;
  end

  // StWindowFault is terminal, so the flag is sticky too. The state_q term
  // also catches a state register that is upset straight into the fault code.
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) window_fault_q <= 1'b0;
    else if (state_d == StWindowFault || state_q == StWindowFault) window_fault_q <= 1'b1;
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) source_fault_q <= 1'b0;
    else source_fault_q <= source_fault_i;
  end

  always_ff @(posedge clk_i or posedge kill_i) begin
    if (kill_i) kill_latched_q <= 1'b1;
    else if (!rst_ni) kill_latched_q <= 1'b0;
  end

  // Local acknowledgement covers this wrapper and the SHA conditioner. A
  // held clear keeps the child in reset and the private outputs isolated, but
  // does not repeatedly revoke an already earned acknowledgement. A new
  // explicit request under that held condition starts a fresh local response.
  // The source has its own clear_done signal; system integration must join
  // both acknowledgements before reporting complete KMS zeroization.
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      clear_pending_q <= 1'b0;
      clear_done_q <= 1'b0;
      wrapper_cleared_q <= 1'b0;
      clear_request_previous_q <= '0;
      fault_previous_q <= 1'b0;
    end else begin
      clear_request_previous_q <= {kill_i, zeroize_i, abort_i};
      fault_previous_q <= fault_o;
      // Retain this overwrite evidence for a one-cycle request until the
      // child acknowledges. Otherwise its later clear_done pulse would be
      // missed after clear_now falls.
      if (clear_now || fault_o) wrapper_cleared_q <= 1'b1;
      else if (request_accept) wrapper_cleared_q <= 1'b0;
      if (clear_event) begin
        clear_pending_q <= 1'b1;
        clear_done_q <= 1'b0;
      end else if (clear_pending_q && wrapper_cleared_q &&
          conditioner_zeroize_done) begin
        clear_pending_q <= 1'b0;
        clear_done_q <= 1'b1;
      end else if (request_accept) begin
        clear_done_q <= 1'b0;
      end
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      count_q <= '0;
      byte_q <= '0;
      receive_bit_q <= '0;
      send_bit_q <= '0;
      byte_full_q <= 1'b0;
      collection_complete_q <= 1'b0;
      block_q <= '0;
      block_id_q <= '0;
      block_valid_q <= 1'b0;
    end else if (clear_now || fault_o) begin
      count_q <= '0;
      byte_q <= '0;
      receive_bit_q <= '0;
      send_bit_q <= '0;
      byte_full_q <= 1'b0;
      collection_complete_q <= 1'b0;
      block_q <= '0;
      block_id_q <= '0;
      block_valid_q <= 1'b0;
    end else begin
      case (state_q)
        StWindowIdle: begin
          count_q <= '0;
          byte_q <= '0;
          receive_bit_q <= '0;
          send_bit_q <= '0;
          byte_full_q <= 1'b0;
          collection_complete_q <= 1'b0;
          block_q <= '0;
          block_id_q <= '0;
          block_valid_q <= 1'b0;
        end
        StWindowCollect: begin
          if (bit_accept) begin
            byte_q[receive_bit_q] <= collection_bit_i;
            if (receive_bit_q == 3'd7) begin
              receive_bit_q <= '0;
              send_bit_q <= 3'd7;
              byte_full_q <= 1'b1;
            end else receive_bit_q <= receive_bit_q + 1'b1;
            if (collection_last_i) begin
              count_q <= '0;
              collection_complete_q <= 1'b1;
            end else count_q <= count_q + 1'b1;
          end
          if (byte_full_q && conditioner_accept) begin
            if (send_bit_q == 3'd0) begin
              send_bit_q <= '0;
              byte_full_q <= 1'b0;
              byte_q <= '0;
            end else send_bit_q <= send_bit_q - 1'b1;
          end
        end
        StWindowWaitDigest: if (conditioner_seed_valid) begin
          block_q <= conditioner_seed;
          block_id_q <= blocks_reserved;
          block_valid_q <= 1'b1;
        end
        StWindowDeliver: if (block_ready_i) begin
          block_q <= '0;
          block_id_q <= '0;
          block_valid_q <= 1'b0;
        end
        default: begin
          count_q <= '0;
          block_q <= '0;
          block_id_q <= '0;
          block_valid_q <= 1'b0;
        end
      endcase
    end
  end

  // Invalid profiles fail elaboration. The partner source's AptWindowSize
  // must equal RawBits; the final marker independently checks that contract.
  if (RawBits < 32'd512 || RawBits % 32'd8 != 32'd0) begin : gen_invalid_profile
    INVALID_RAW_BITS_REQUIRE_MULTIPLE_OF_8_AND_AT_LEAST_512 u_invalid_profile ();
  end

  `SHA_ASSERT_KNOWN(BlockKnown_A, block_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BlockValidKnown_A, block_valid_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BlockIdKnown_A, block_id_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(FaultKnown_A, fault_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(ClearDoneKnown_A, clear_done_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(ClearEventKnown_A, clear_event, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(RequestReadyKnown_A, block_request_ready_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SourceRequestKnown_A, collection_request_valid_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SourceReadyKnown_A, collection_bit_ready_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SourceAbortKnown_A, collection_abort_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(BusyKnown_A, busy_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SelftestKnown_A, selftest_done_o, clk_i, !rst_ni)
  `SHA_ASSERT_KNOWN(SelectorsKnown_SEC,
                {state_q, count_q, kill_latched_q, source_fault_i, source_health_ok_i,
                 collection_bit_valid_i, collection_last_i, block_ready_i,
                 block_request_valid_i, collection_request_ready_i}, clk_i, !rst_ni)
  `SHA_ASSERT(BlockPrivate_SEC, block_valid_o || (block_o == '0 && block_id_o == '0),
          clk_i, !rst_ni)
  `SHA_ASSERT(OneOutstanding_SEC, !block_valid_o || !block_request_ready_o, clk_i, !rst_ni)
endmodule
