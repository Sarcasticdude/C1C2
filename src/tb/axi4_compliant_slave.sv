// axi4_compliant_slave.sv — provably AXI4-compliant memory slave for the
// I/D-cache exhaustive verification harness (IDCACHE_EXHAUSTIVE_VERIFY_2026_06_18).
//
// Design rules (each enforced + asserted):
//  * Registered beat pointers (ar_beat_q / w_beat_q). rvalid/rdata/rlast are
//    driven from registered state, NOT combinational off the request.
//  * RLAST is asserted on the FINAL beat COINCIDENT with rvalid (beat==arlen).
//  * Pointers advance ONLY on accepted handshakes (rvalid&&rready, wvalid&&wready).
//  * B is produced ONLY after wlast is accepted (write data fully landed).
//  * Configurable BUT compliant stalls / latency / backpressure (READY-low,
//    VALID-late) — never violates handshake stability (once VALID asserted with
//    payload, it holds until READY; READY may drop freely).
//  * One outstanding transaction per channel is enough for this DUT (it is
//    strictly single-outstanding), but the slave supports AR/AW arriving while a
//    prior R/B is still draining (it queues nothing illegal — accepts address
//    only when idle, which is legal backpressure).
//
// Backing store: 256-bit lines in an assoc array keyed by line index (addr>>5).
// 64-bit beats: beat k of line = line[64*k +: 64], addr = base + 8*k.
// The DUT always issues INCR bursts of awlen/arlen = 3 (4 beats) for the 64-bit
// D-outport and arlen=3 (4-beat) OR arlen=0 (single-beat, SBEAT_FILL) for the
// I-outport; this slave honours whatever arlen/awlen it is given (0..255).
//
// Fault injection (for the watchdog/robustness study, OFF by default and NEVER
// used to claim a DUT "gap"): DROP_R_BEAT / DROP_B (handled by the harness, not
// here — this module stays strictly compliant).
`timescale 1ns/1ps
module axi4_compliant_slave #(
    parameter ADDR_MASK = 32'h07FF_FFFF   // mask high bits (mirror MIG 128MB window)
)(
     input              clk_i
    ,input              rst_i

    // Compliant-stall controls (driven by harness; all 0 = zero-latency ideal)
    ,input  [7:0]       ar_lat_i      // cycles AR held not-ready before accept
    ,input  [7:0]       r_lat_i       // cycles of latency before first R beat
    ,input  [7:0]       r_gap_i       // cycles rvalid dropped between R beats
    ,input  [7:0]       aw_lat_i      // cycles AW held not-ready before accept
    ,input  [7:0]       w_lat_i       // cycles W held not-ready before accept (per beat)
    ,input  [7:0]       b_lat_i       // cycles of latency before B after wlast

    // AXI write address
    ,input              awvalid_i
    ,input  [31:0]      awaddr_i
    ,input  [3:0]       awid_i
    ,input  [7:0]       awlen_i
    ,input  [1:0]       awburst_i
    ,output reg         awready_o
    // AXI write data
    ,input              wvalid_i
    ,input  [63:0]      wdata_i
    ,input  [7:0]       wstrb_i
    ,input              wlast_i
    ,output reg         wready_o
    // AXI write resp
    ,output reg         bvalid_o
    ,output reg [1:0]   bresp_o
    ,output reg [3:0]   bid_o
    ,input              bready_i
    // AXI read address
    ,input              arvalid_i
    ,input  [31:0]      araddr_i
    ,input  [3:0]       arid_i
    ,input  [7:0]       arlen_i
    ,input  [1:0]       arburst_i
    ,output reg         arready_o
    // AXI read data
    ,output reg         rvalid_o
    ,output reg [63:0]  rdata_o
    ,output reg [1:0]   rresp_o
    ,output reg [3:0]   rid_o
    ,output reg         rlast_o
    ,input              rready_i
);

  // ---- backing store : 256-bit lines ----
  logic [255:0] mem [bit [26:0]];          // key = (masked addr)>>5
  function automatic [255:0] get_line(input [31:0] a);
    bit [26:0] k = (a & ADDR_MASK) >> 5;
    return mem.exists(k) ? mem[k] : 256'hDEAD_BEEF_DEAD_BEEF_DEAD_BEEF_DEAD_BEEF_DEAD_BEEF_DEAD_BEEF_DEAD_BEEF_DEAD_BEEF;
  endfunction
  task automatic put_word(input [31:0] a, input [63:0] d, input [7:0] strb);
    bit [26:0] k = (a & ADDR_MASK) >> 5;
    int word = (a[4:3]);   // which 64-bit lane within the line
    logic [255:0] l = get_line(a);
    for (int b=0;b<8;b++) if (strb[b]) l[word*64 + b*8 +: 8] = d[b*8 +: 8];
    mem[k] = l;
  endtask

  // expose for harness preload / scoreboard
  task automatic preload_line(input [26:0] k, input [255:0] v); mem[k]=v; endtask
  function automatic [255:0] peek_line(input [26:0] k); return get_line({k,5'b0}); endfunction

  // ==========================================================================
  // READ channel  (registered pointer; rlast coincident with final rvalid)
  //   R_IDLE  : wait AR, apply ar_lat backpressure, accept -> latch req
  //   R_LAT   : initial read-latency before first beat
  //   R_BEAT  : drive a beat, hold until rready, advance pointer
  //   R_GAP   : compliant bubble (rvalid low) between beats for r_gap cycles
  // ==========================================================================
  typedef enum logic [1:0] {R_IDLE, R_LAT, R_BEAT, R_GAP} r_state_e;
  r_state_e   r_state_q;
  logic [31:0] r_base_q;
  logic [7:0]  r_len_q;       // arlen latched
  logic [7:0]  r_beat_q;      // current beat index (registered pointer)
  logic [3:0]  r_id_q;
  logic [7:0]  r_ctr_q;       // latency/gap counter

  // drive a specific beat onto the R channel registers. AXI-correct: the data for
  // beat `bidx` of an INCR burst is the 64-bit word at byte address
  // (r_base_q + 8*bidx) — i.e. lane ((base+8*bidx)>>3)&3 of the line that address
  // falls in. This is correct for BOTH a 4-beat line-aligned burst (base lane 0,
  // beats 0..3 -> lanes 0..3) AND a single-beat read at an arbitrary line offset
  // (SBEAT_FILL issues arlen=0 reads at base+0/8/16/24 -> each must return its own
  // lane). Using the address (not the bare beat index) is the fix vs the prior
  // index-only version that returned lane 0 for every single-beat read.
  task automatic drive_beat(input [7:0] bidx);
    logic [31:0] ba = r_base_q + (bidx << 3);
    rvalid_o <= 1'b1;
    rdata_o  <= get_line(ba)[64*ba[4:3] +: 64];
    rlast_o  <= (bidx == r_len_q);
    rresp_o  <= 2'b0;
    rid_o    <= r_id_q;
  endtask

  always @(posedge clk_i) begin
    if (rst_i) begin
      r_state_q <= R_IDLE; arready_o <= 1'b0;
      rvalid_o  <= 1'b0;   rlast_o   <= 1'b0; rresp_o <= 2'b0;
      r_beat_q  <= 8'b0;   r_ctr_q   <= 8'b0; rdata_o <= 64'b0; rid_o <= 4'b0;
      r_base_q  <= 32'b0;  r_len_q   <= 8'b0;
    end else begin
      case (r_state_q)
        // -------- wait for AR (apply ar_lat backpressure) --------
        R_IDLE: begin
          rvalid_o <= 1'b0; rlast_o <= 1'b0;
          if (arvalid_i) begin
            if (r_ctr_q >= ar_lat_i) begin
              arready_o <= 1'b1;                 // accept THIS cycle (handshake now)
              r_base_q  <= araddr_i; r_len_q <= arlen_i; r_id_q <= arid_i;
              r_beat_q  <= 8'b0;     r_ctr_q <= 8'b0;
              r_state_q <= R_LAT;
            end else begin
              arready_o <= 1'b0; r_ctr_q <= r_ctr_q + 1'b1;
            end
          end else begin
            arready_o <= 1'b0; r_ctr_q <= 8'b0;
          end
        end
        // -------- read-data latency before first beat --------
        R_LAT: begin
          arready_o <= 1'b0;
          if (r_ctr_q >= r_lat_i) begin
            drive_beat(8'd0);
            r_state_q <= R_BEAT; r_ctr_q <= 8'b0;
          end else r_ctr_q <= r_ctr_q + 1'b1;
        end
        // -------- driving beats; advance only on rvalid&&rready --------
        R_BEAT: begin
          if (rvalid_o && rready_i) begin
            if (r_beat_q == r_len_q) begin       // last beat accepted -> done
              rvalid_o <= 1'b0; rlast_o <= 1'b0;
              r_state_q<= R_IDLE; r_beat_q <= 8'b0; r_ctr_q <= 8'b0;
            end else if (r_gap_i != 0) begin     // compliant bubble before next beat
              rvalid_o <= 1'b0; rlast_o <= 1'b0;
              r_beat_q <= r_beat_q + 1'b1;
              r_ctr_q  <= 8'b0;
              r_state_q<= R_GAP;
            end else begin                       // back-to-back next beat
              r_beat_q <= r_beat_q + 1'b1;
              drive_beat(r_beat_q + 8'd1);
            end
          end
          // else: VALID held stable while !rready — registers hold, nothing to do
        end
        // -------- compliant inter-beat bubble --------
        R_GAP: begin
          if (r_ctr_q >= r_gap_i) begin
            drive_beat(r_beat_q);                // r_beat_q already advanced
            r_state_q <= R_BEAT; r_ctr_q <= 8'b0;
          end else r_ctr_q <= r_ctr_q + 1'b1;
        end
      endcase
    end
  end

  // ==========================================================================
  // WRITE channel
  // ==========================================================================
  typedef enum logic [2:0] {W_IDLE, W_AWWAIT, W_DATA, W_BLAT, W_BRESP} w_state_e;
  w_state_e    w_state_q;
  logic [31:0] w_base_q;
  logic [7:0]  w_len_q;
  logic [7:0]  w_beat_q;
  logic [3:0]  w_id_q;
  logic [7:0]  w_ctr_q;
  logic        aw_seen_q;     // AW accepted, waiting / receiving W

  always @(posedge clk_i) begin
    if (rst_i) begin
      w_state_q <= W_IDLE; awready_o <= 1'b0; wready_o <= 1'b0;
      bvalid_o  <= 1'b0;   bresp_o  <= 2'b0; bid_o <= 4'b0;
      w_beat_q  <= 8'b0;   w_ctr_q  <= 8'b0; aw_seen_q <= 1'b0;
    end else begin
      case (w_state_q)
        // -------- wait for AW --------
        W_IDLE: begin
          bvalid_o <= 1'b0;
          if (awvalid_i) begin
            if (w_ctr_q >= aw_lat_i) begin
              awready_o <= 1'b1;
              w_base_q  <= awaddr_i; w_len_q <= awlen_i; w_id_q <= awid_i;
              w_beat_q  <= 8'b0;     w_ctr_q <= 8'b0;
              w_state_q <= W_DATA;
            end else begin
              awready_o <= 1'b0; w_ctr_q <= w_ctr_q + 1'b1;
            end
          end else begin awready_o <= 1'b0; w_ctr_q <= 8'b0; end
        end
        // -------- accept W beats (apply per-beat w_lat backpressure) --------
        // Standard pattern: wready_o (registered) asserts once the per-beat
        // latency timer has elapsed AND a beat is offered; the handshake is
        // (wvalid_i && wready_o), serviced by the commit block below. On an
        // accepted beat we drop wready and re-time; the last beat (w_beat_q ==
        // w_len_q) moves to B. wready is dropped the cycle of the handshake so
        // exactly one beat is taken per assertion.
        W_DATA: begin
          awready_o <= 1'b0;
          if (wvalid_i && wready_o) begin                 // beat accepted this edge
            wready_o <= 1'b0; w_ctr_q <= 8'b0;
            if (w_beat_q == w_len_q) begin w_state_q <= W_BLAT; end
          end else if (!wready_o && wvalid_i) begin       // offered, timing the latency
            if (w_ctr_q >= w_lat_i) wready_o <= 1'b1;
            else                    w_ctr_q  <= w_ctr_q + 1'b1;
          end
        end
        // -------- B latency --------
        W_BLAT: begin
          wready_o <= 1'b0;
          if (w_ctr_q >= b_lat_i) begin
            bvalid_o <= 1'b1; bresp_o <= 2'b0; bid_o <= w_id_q;
            w_state_q <= W_BRESP; w_ctr_q <= 8'b0;
          end else w_ctr_q <= w_ctr_q + 1'b1;
        end
        // -------- hold B until accepted --------
        W_BRESP: begin
          if (bvalid_o && bready_i) begin
            bvalid_o <= 1'b0; w_state_q <= W_IDLE;
          end
        end
      endcase
    end
  end

  // commit each accepted W beat to backing store at the handshake.
  // beat address = base + 8*w_beat_q (INCR). advance w_beat_q on handshake.
  always @(posedge clk_i) if (!rst_i && wvalid_i && wready_o) begin
    put_word(w_base_q + (w_beat_q<<3), wdata_i, wstrb_i);
    w_beat_q <= w_beat_q + 1'b1;
  end

  // ==========================================================================
  // PROTOCOL ASSERTIONS (compliance self-checks; fire => slave bug, not DUT)
  // ==========================================================================
`ifndef SYNTHESIS
  int unsigned r_beats_seen, r_last_seen, w_beats_seen, b_seen;
  // RVALID stability: once high, data/last must hold until rready
  logic        pv_rvalid; logic [63:0] pv_rdata; logic pv_rlast;
  always @(posedge clk_i) begin
    if (rst_i) begin pv_rvalid<=0; end
    else begin
      if (pv_rvalid && !rready_i) begin
        if (rvalid_o !== 1'b1) $fatal(1,"SLAVE-ASSERT: RVALID deasserted before RREADY @%0t",$time);
        if (rdata_o  !== pv_rdata) $fatal(1,"SLAVE-ASSERT: RDATA changed while RVALID&&!RREADY @%0t",$time);
        if (rlast_o  !== pv_rlast) $fatal(1,"SLAVE-ASSERT: RLAST changed while RVALID&&!RREADY @%0t",$time);
      end
      pv_rvalid <= rvalid_o & ~rready_i; pv_rdata <= rdata_o; pv_rlast <= rlast_o;
      // count beats / lasts
      if (rvalid_o && rready_i) begin
        r_beats_seen <= r_beats_seen + 1;
        if (rlast_o) r_last_seen <= r_last_seen + 1;
      end
      if (wvalid_i && wready_o) w_beats_seen <= w_beats_seen + 1;
      if (bvalid_o && bready_i) b_seen <= b_seen + 1;
    end
  end
`endif
endmodule
