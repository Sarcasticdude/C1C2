// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// trng_zkr_seed_source: CSP-lite secure-core entropy source behind the RISC-V
// Zkr `seed` CSR (0x015).

`timescale 1ns / 1ps
`include "trng_assertions.svh"
// -----------------------------------------------------------------------------
// Data path:
//   16 ROs -> per-ring sync -> XOR -> RCT/APT/Markov (startup + continuous)
//   -> one fully-passed 1024-bit window per job
//   -> [Conditioned=1] SHA-256(window || tag || counter) -> 256-bit block
//      [Conditioned=0] the window's bits packed 16 per word (characterization)
//   -> word FIFO -> `seed` CSR, 16 bits per ES16 read.
//
// `seed` read value: {OPST[31:30], 14'b0, entropy[15:0]}
//   OPST BIST (00): startup health test or conditioner KAT still running, or
//                   the latched non-fatal alarm after a return to BIST
//                   (re-enable, DEV capture), held until polled once.
//   OPST WAIT (01): healthy, no word buffered yet.
//   OPST ES16 (10): entropy[15:0] holds 16 fresh bits.
//   OPST DEAD (11): health-test, conditioner, protocol or kill fault. Sticky
//                   until reset; FIFO wiped; no further output.
//
// Word rules (the Tier-1 fixes over the previous RivRtos entropy_source):
//   * Every bit of every word comes from one window that passed all health
//     tests in full; no bit is shared between two words.
//   * A word is removed (and its storage zeroed) only by a poll that sees
//     ES16. Polls that see WAIT/BIST/DEAD change nothing, so a tight polling
//     loop can never starve itself.
//
// CSR integration contract (poll_i):
//   Assert poll_i for exactly one cycle per COMMITTED csrrw/csrrwi/csrrs/csrrc
//   that writes `seed` (read-only accesses must trap as illegal instructions
//   before reaching here). Sample seed_o in that same cycle and return it as
//   rd. Squashed/flushed instructions must not assert poll_i. If the read is
//   sampled earlier than the poll, the only hazard is that a WAIT read is
//   followed by a pop of a word that arrived in between: one word is wasted,
//   never duplicated, because nothing but poll_i moves the FIFO head.
//
// CSP-lite has no lifecycle controller or OTP. The source therefore runs in
// ReleaseMode 1 (DEV) with the profile inputs tied to constants, and every
// cutoff below is a PLACEHOLDER for an assumed 0.5 bit/sample source until an
// SP 800-90B assessment of this board exists. Nothing here is a validated
// entropy claim.
// -----------------------------------------------------------------------------
module trng_zkr_seed_source #(
    // 1: SHA-256 conditioner in front of `seed` (default). 0: raw qualified
    // bits, for characterization only; Zkr requires raw ES16 output to have a
    // min-entropy rate >= 0.75, which has not been measured for this source.
    parameter bit          Conditioned    = 1'b1,
    parameter int unsigned SampleDiv      = 32'd1,
    parameter int unsigned RoWarmupCycles = 32'd32,
    parameter int unsigned RctCutoff      = 32'd81,
    parameter int unsigned AptWindowSize  = 32'd1024,
    parameter int unsigned AptCutoff      = 32'd823,
    parameter int unsigned StartupSamples = 32'd2048,
    parameter int unsigned MarkovLow      = 32'd136,
    parameter int unsigned MarkovHigh     = 32'd376,
    // Raw characterization capture (per-ring or XOR stream). Leave 0 in any
    // build that leaves the lab: it is the only path to unconditioned bits.
    parameter bit          DevCapture     = 1'b0,
    parameter int unsigned FifoWords      = 32'd32
) (
    input  logic        clk_i,
    input  logic        rst_ni,
    input  logic        enable_i,
    input  logic        zeroize_i,
    input  logic        kill_i,
    input  logic        poll_i,
    output logic [31:0] seed_o,
    output logic [ 1:0] opst_o,
    output logic        startup_done_o,
    output logic        selftest_done_o,
    output logic        dead_o,
    output logic        rct_fail_o,
    output logic        apt_fail_o,
    output logic        markov_fail_o,
    output logic        conditioner_fault_o,
    // DEV raw capture (tied off inside unless DevCapture=1)
    input  logic        capture_enter_i,
    input  logic        capture_exit_i,
    input  logic [ 4:0] capture_ring_sel_i,
    output logic        capture_active_o,
    output logic        capture_bit_o,
    output logic        capture_valid_o,
    input  logic        capture_ready_i,
    output logic        capture_loss_o
);

  localparam logic [1:0] OPST_BIST = 2'b00;
  localparam logic [1:0] OPST_WAIT = 2'b01;
  localparam logic [1:0] OPST_ES16 = 2'b10;
  localparam logic [1:0] OPST_DEAD = 2'b11;
  localparam int unsigned PTR_W = $clog2(FifoWords);
  localparam int unsigned CNT_W = $clog2(FifoWords + 32'd1);
  localparam logic [31:0] PROFILE_ID = 32'h5041_5231;

  // ---------------------------------------------------------------------------
  // Source
  // ---------------------------------------------------------------------------
  logic src_req_valid, src_req_ready, src_abort;
  logic src_bit, src_bit_valid, src_bit_ready, src_last;
  logic src_health_ok, src_startup_done, src_fault;
  logic src_capture_active;
  logic wipe_w;

  trng_secure_entropy_source #(
      .SampleDiv        (SampleDiv),
      .RoWarmupCycles   (RoWarmupCycles),
      .RctCutoff        (RctCutoff),
      .AptWindowSize    (AptWindowSize),
      .AptCutoff        (AptCutoff),
      .StartupSamples   (StartupSamples),
      .MarkovLow        (MarkovLow),
      .MarkovHigh       (MarkovHigh),
      .ReleaseMode      (32'd1),
      .ExpectedProfileId(PROFILE_ID),
      .CaptureFifoDepth (32'd32)
  ) u_source (
      .clk_i                     (clk_i),
      .rst_ni                    (rst_ni),
      .source_enable_i           (enable_i),
      .kill_i                    (kill_i),
      .zeroize_i                 (zeroize_i),
      // Tie-offs: no OTP/lifecycle in CSP-lite. DEV, unassessed profile.
      .profile_valid_i           (1'b1),
      .profile_locked_i          (1'b1),
      .profile_revoked_i         (1'b0),
      .profile_id_i              (PROFILE_ID),
      .dev_lifecycle_i           (1'b1),
      .otp_capture_enable_i      (DevCapture),
      .prod_lifecycle_i          (1'b0),
      .collection_request_valid_i(src_req_valid),
      .collection_request_ready_o(src_req_ready),
      .collection_abort_i        (src_abort),
      .collection_bit_o          (src_bit),
      .collection_bit_valid_o    (src_bit_valid),
      .collection_bit_ready_i    (src_bit_ready),
      .collection_last_o         (src_last),
      .capture_enter_i           (DevCapture && capture_enter_i),
      .capture_enter_ready_o     (),
      .capture_exit_i            (capture_exit_i),
      .capture_ring_sel_i        (capture_ring_sel_i),
      .capture_active_o          (src_capture_active),
      .capture_bit_o             (capture_bit_o),
      .capture_valid_o           (capture_valid_o),
      .capture_ready_i           (capture_ready_i),
      .capture_loss_o            (capture_loss_o),
      .source_busy_o             (),
      .health_ok_o               (src_health_ok),
      .startup_done_o            (src_startup_done),
      .health_fail_o             (),
      .rct_fail_o                (rct_fail_o),
      .apt_fail_o                (apt_fail_o),
      .markov_fail_o             (markov_fail_o),
      .markov_count_err_o        (),
      .profile_fault_o           (),
      .source_fault_o            (src_fault),
      .source_clear_done_o       (),
      .capture_clear_done_o      ()
  );
  assign capture_active_o = src_capture_active;
  assign startup_done_o = src_startup_done;

  // ---------------------------------------------------------------------------
  // Word FIFO (wipe-on-read)
  // ---------------------------------------------------------------------------
  logic [15:0]      fifo_q [FifoWords];
  logic [PTR_W-1:0] wr_ptr_q, rd_ptr_q;
  logic [CNT_W-1:0] count_q;
  logic             push_w, pop_w;
  logic [15:0]      push_data_w;
  // Timing: words from the producer are registered once (push_q) before
  // they are written into the FIFO, so the conditioner's handshake logic is
  // not in the same cycle as the 32-entry write mux.
  logic             push_q;
  logic [15:0]      push_data_q;
  logic             fifo_full_w, fifo_empty_w;
  logic             room_for_block_w;

  assign fifo_full_w = (32'(count_q) + 32'(push_q)) >= FifoWords;   // incl. the registered word
  assign fifo_empty_w = (count_q == '0);
  assign room_for_block_w = (32'(count_q) + 32'(push_q) + 32'd16) <= FifoWords;

  // ---------------------------------------------------------------------------
  // Status / OPST
  // ---------------------------------------------------------------------------
  logic dead_q;
  logic cond_fault_w, cond_selftest_done_w;
  logic bist_cond_w, bist_alarm_q, operational_q;
  logic [1:0] opst_w;

  assign bist_cond_w = !src_startup_done || !cond_selftest_done_w || src_capture_active;
  logic fault_now_w;
  assign fault_now_w = src_fault || cond_fault_w || kill_i;
  // Timing: OPST (and so the `seed` read value and pop_w) is built only from
  // flops (dead_q, bist_q, bist_alarm_q, count_q) so a CSR read does not
  // carry the health-test / conditioner logic into the core's forwarding
  // path. Cost: a fault or a return to BIST shows up on OPST one cycle after
  // it is detected. A word popped in that cycle came from a window that had
  // already passed every health test, and the FIFO is still wiped on the
  // next cycle (wipe_w uses dead_q), so no unqualified bit can be released.
  logic bist_q;
  assign opst_w = dead_q ? OPST_DEAD :
                  (bist_q || bist_alarm_q) ? OPST_BIST :
                  !fifo_empty_w ? OPST_ES16 : OPST_WAIT;
  assign opst_o = opst_w;
  assign seed_o = {opst_w, 14'b0, (opst_w == OPST_ES16) ? fifo_q[rd_ptr_q] : 16'h0000};
  assign pop_w = poll_i && (opst_w == OPST_ES16);
  assign dead_o = dead_q;
  assign conditioner_fault_o = cond_fault_w;
  assign selftest_done_o = cond_selftest_done_w;

  // Anything that invalidates buffered entropy empties the FIFO.
  assign wipe_w = !enable_i || zeroize_i || kill_i || dead_q ||
      src_capture_active || (DevCapture && capture_enter_i);

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      dead_q        <= 1'b0;
      bist_q        <= 1'b1;
      bist_alarm_q  <= 1'b0;
      operational_q <= 1'b0;
    end else begin
      if (fault_now_w) dead_q <= 1'b1;
      bist_q <= bist_cond_w;
      // Zkr: a return to BIST from WAIT/ES16 is a non-fatal alarm that stays
      // visible until software has polled at least once.
      if (!bist_cond_w && !dead_q) operational_q <= 1'b1;
      if (bist_cond_w && operational_q) begin
        bist_alarm_q  <= 1'b1;
        operational_q <= 1'b0;
      end else if (poll_i && !bist_cond_w) begin
        bist_alarm_q <= 1'b0;
      end
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      for (int i = 0; i < FifoWords; i++) fifo_q[i] <= '0;
      wr_ptr_q <= '0;
      rd_ptr_q <= '0;
      count_q  <= '0;
    end else if (wipe_w) begin
      for (int i = 0; i < FifoWords; i++) fifo_q[i] <= '0;
      wr_ptr_q <= '0;
      rd_ptr_q <= '0;
      count_q  <= '0;
    end else begin
      if (push_q) begin
        fifo_q[wr_ptr_q] <= push_data_q;
        wr_ptr_q <= wr_ptr_q + 1'b1;
      end
      if (pop_w) begin
        fifo_q[rd_ptr_q] <= '0;  // wipe-on-read
        rd_ptr_q <= rd_ptr_q + 1'b1;
      end
      case ({push_q, pop_w})
        2'b10:   count_q <= count_q + 1'b1;
        2'b01:   count_q <= count_q - 1'b1;
        default: ;
      endcase
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      push_q      <= 1'b0;
      push_data_q <= '0;
    end else begin
      push_q      <= push_w && !wipe_w;
      push_data_q <= (push_w && !wipe_w) ? push_data_w : 16'h0;
    end
  end

  // ---------------------------------------------------------------------------
  // Producer: conditioned blocks or raw windows into the FIFO
  // ---------------------------------------------------------------------------
  if (Conditioned) begin : gen_conditioned
    logic         blk_req_valid, blk_req_ready;
    logic [255:0] blk_data;
    logic         blk_valid, blk_ready;
    logic [3:0]   word_idx_q;
    logic         pending_q;

    sha256_qualified_window_conditioner #(
        .RawBits  (AptWindowSize),
        .DomainTag(64'h4353_502d_5a4b_5231)  // ASCII "CSP-ZKR1"
    ) u_conditioner (
        .clk_i                     (clk_i),
        .rst_ni                    (rst_ni),
        .zeroize_i                 (zeroize_i),
        .kill_i                    (kill_i),
        .abort_i                   (wipe_w),
        .debug_i                   (1'b0),
        .source_health_ok_i        (src_health_ok),
        .source_fault_i            (src_fault),
        .block_request_valid_i     (blk_req_valid),
        .block_request_ready_o     (blk_req_ready),
        .collection_request_valid_o(src_req_valid),
        .collection_request_ready_i(src_req_ready),
        .collection_bit_i          (src_bit),
        .collection_bit_valid_i    (src_bit_valid),
        .collection_bit_ready_o    (src_bit_ready),
        .collection_last_i         (src_last),
        .collection_abort_o        (src_abort),
        .block_o                   (blk_data),
        .block_valid_o             (blk_valid),
        .block_ready_i             (blk_ready),
        .block_id_o                (),
        .busy_o                    (),
        .selftest_done_o           (cond_selftest_done_w),
        .fault_o                   (cond_fault_w),
        .clear_done_o              ()
    );

    // Request a block only when all 16 of its words are guaranteed a slot,
    // then unload one word per cycle and release the block on the last one.
    assign blk_req_valid = !pending_q && room_for_block_w && !wipe_w;
    assign push_w = pending_q && blk_valid && !wipe_w;
    assign push_data_w = blk_data[16*word_idx_q+:16];
    assign blk_ready = push_w && (word_idx_q == 4'd15);

    always_ff @(posedge clk_i or negedge rst_ni) begin
      if (!rst_ni) begin
        pending_q  <= 1'b0;
        word_idx_q <= '0;
      end else if (wipe_w) begin
        pending_q  <= 1'b0;
        word_idx_q <= '0;
      end else begin
        if (blk_req_valid && blk_req_ready) pending_q <= 1'b1;
        if (push_w) begin
          word_idx_q <= word_idx_q + 1'b1;
          if (word_idx_q == 4'd15) pending_q <= 1'b0;
        end
      end
    end

    `ASSERT_KNOWN(BlockHandshakeKnown_A, {blk_req_valid, blk_valid, blk_ready}, clk_i, rst_ni)
  end else begin : gen_raw
    logic        in_window_q;
    logic [15:0] word_q;
    logic [3:0]  nbits_q;
    logic        word_full_q;

    assign cond_selftest_done_w = 1'b1;
    assign cond_fault_w = 1'b0;
    assign src_abort = wipe_w;
    assign src_req_valid = !in_window_q && !wipe_w;
    assign src_bit_ready = in_window_q && !word_full_q && !wipe_w;
    assign push_w = word_full_q && !fifo_full_w && !wipe_w;
    assign push_data_w = word_q;

    always_ff @(posedge clk_i or negedge rst_ni) begin
      if (!rst_ni) begin
        in_window_q <= 1'b0;
        word_q      <= '0;
        nbits_q     <= '0;
        word_full_q <= 1'b0;
      end else if (wipe_w) begin
        in_window_q <= 1'b0;
        word_q      <= '0;
        nbits_q     <= '0;
        word_full_q <= 1'b0;
      end else begin
        if (src_req_valid && src_req_ready) in_window_q <= 1'b1;
        if (push_w) begin
          word_full_q <= 1'b0;
          word_q      <= '0;
        end
        if (src_bit_valid && src_bit_ready) begin
          word_q[nbits_q] <= src_bit;
          nbits_q <= nbits_q + 1'b1;
          if (nbits_q == 4'd15) word_full_q <= 1'b1;
          if (src_last) in_window_q <= 1'b0;
        end
      end
    end
  end

  `ASSERT_INIT(FifoWordsValid_A, (FifoWords >= 32'd16) && ((FifoWords & (FifoWords - 32'd1)) == 0))
  `ASSERT_INIT(WindowWordAligned_A, (AptWindowSize % 32'd16) == 32'd0)
  `ASSERT_KNOWN(SeedKnown_A, seed_o, clk_i, rst_ni)
  `ASSERT_KNOWN(PollKnown_A, poll_i, clk_i, rst_ni)
  `ASSERT_KNOWN(PushPopKnown_A, {push_w, pop_w, push_q}, clk_i, rst_ni)
endmodule
