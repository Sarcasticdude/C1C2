// Copyright 2018-2019 ETH Zurich and University of Bologna.
//
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.
//
// Fabian Schuiki <fschuiki@iis.ee.ethz.ch>
// Florian Zaruba <zarubaf@iis.ee.ethz.ch>

/// A clock domain crossing FIFO, using gray counters.
///
/// # Architecture
///
/// The design is split into two parts, each one being clocked and reset
/// separately.
/// 1. The data to be transferred  over the clock domain boundary is
///    is stored in a FIFO. The corresponding write pointer is managed
///    (incremented) in the source clock domain.
/// 2. The entire FIFO content is exposed over the `async_data` port.
///    The destination clock domain increments its read pointer
///    in its destination clock domain.
///
/// Read and write pointers are then gray coded, communicated
/// and synchronized using a classic multi-stage FF synchronizer
/// in the other clock domain. The gray coding ensures that only
/// one bit changes at each pointer increment, preventing the
/// synchronizer to accidentally latch an inconsistent state
/// on a multi-bit bus.
///
/// The not full signal e.g. `src_ready_o` (on the sending side)
/// is generated using the local write pointer and the pessimistic
/// read pointer from the destination clock domain (pessimistic
/// because it is delayed at least two cycles because of the synchronizer
/// stages). This prevents the FIFO from overflowing.
///
/// The not empty signal e.g. `dst_valid_o` is generated using
/// the pessimistic write pointer and the local read pointer in
/// the destination clock domain. This means the FIFO content
/// does not need to be synchronized as we are sure we are reading
/// data which has been written at least two cycles earlier.
/// Furthermore, the read select logic into the FIFO is completely
/// clocked by the destination clock domain which avoids
/// inefficient data synchronization.
///
/// The FIFO size must be powers of two, which is why its depth is
/// given as 2**LOG_DEPTH. LOG_DEPTH must be at least 1.
///
/// # Constraints
///
/// We need to make sure that the propagation delay of the
/// data, read and write pointer is bound to the minimum of
/// either the sending or receiving clock period to prevent
/// an inconsistent state to be latched (if for example the one
/// bit of the read/write pointer have an excessive delay).
/// Furthermore, we should deactivate setup and hold checks on
/// the asynchronous signals.
///
/// ```
/// set_ungroup [get_designs cdc_fifo_gray*] false
/// set_boundary_optimization [get_designs cdc_fifo_gray*] false
/// set_max_delay min(T_src, T_dst) \
///     -through [get_pins -hierarchical -filter async] \
///     -through [get_pins -hierarchical -filter async]
/// set_false_path -hold \
///     -through [get_pins -hierarchical -filter async] \
///     -through [get_pins -hierarchical -filter async]
/// ```

`include "soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/include/axi/registers.svh"

`default_nettype wire


(* no_ungroup *)
(* no_boundary_optimization *)
module cdc_fifo_gray #(
  /// The width of the default logic type.
  parameter int unsigned WIDTH = 1,
  /// The data type of the payload transported by the FIFO.
  parameter type T = logic [WIDTH-1:0],
  /// The FIFO's depth given as 2**LOG_DEPTH.
  parameter int LOG_DEPTH = 3,
  /// The number of synchronization registers to insert on the async pointers.
  parameter int SYNC_STAGES = 2,
  /// CDC_RDATA_SYNC_FIX: extra depth for the write-pointer synchronizer in the
  /// destination domain (see cdc_fifo_gray_dst). Defaults to SYNC_STAGES.
  parameter int WPTR_SYNC_STAGES = SYNC_STAGES,
  /// CDCPROBE: instantiate the (observation-only) gray-pointer metastability /
  /// beat-tear detector in the destination domain. Default off -> byte-identical.
  parameter bit CDCP_DEBUG = 1'b0,
  /// CDC_VALDROP_PROBE: bit offset of the 64-bit read-data field's UPPER word
  /// (data[63:32]) within the payload T. Used only where CDCP_DEBUG=1 (the R FIFO) to
  /// part-select the upper-word VALUE at source and destination. Default 0 (unused).
  parameter int unsigned HIWORD_LSB = 0,
  /// CDC_RDATA_COTIMED: correct-by-construction FUNCTIONAL data-settle strengthening,
  /// applied ONLY to the mig->core R-data FIFO (i_cdc_fifo_gray_r). When 1:
  ///  (SOURCE) the exported write pointer lags the true wptr_q by one src (mig) cycle
  ///           (cdc_fifo_gray_src gen_cotimed_wptr_hold), so the destination can only
  ///           observe the pointer advancing PAST a slot a full mig cycle after that
  ///           slot's data_q flop was written -> the wide 64-bit word (upper 32b in
  ///           physically-far tiles) is provably settled+held before it is exposed;
  ///  (DEST)   an extra registered settle stage (a lossless spill_register) samples
  ///           async_data_i[rptr] into a real core-clk flop for one additional cycle
  ///           before it reaches the output spill register (cdc_fifo_gray_dst
  ///           gen_cotimed_settle), giving the wide bus one more provable settle cycle
  ///           and raising metastability MTBF. Pure +1/+1-cycle latency on ONE FIFO;
  ///           depth-16 gray FIFO has ample slack, ordering/overflow cannot change.
  /// Default 0 -> generate blocks fold away -> byte-identical (other FIFOs / define off).
  parameter bit COTIMED = 1'b0,
  /// CDC_RDATA_DSTREG (candidate #5): destination-domain (core_clk) read-data
  /// REGISTER at the CDC boundary. When 1 (R FIFO only) the wide combinational
  /// async_data mux is captured into a real core_clk flop — an extra lossless
  /// spill_register "settle" stage — before the output spill register, so the core
  /// samples a CLEANLY-REGISTERED value instead of the raw settling async bus.
  /// Unlike COTIMED it does NOT add the source-side write-pointer lag; it isolates
  /// the pure dst-register lever. +1 core-clk read latency; two spill_registers in
  /// series stay lossless (no beat loss/dup, ordering preserved). Only the DST side
  /// is affected (source unchanged). Default 0 -> byte-identical.
  parameter bit DSTREG = 1'b0,
  /// FIX A2 (CDC_DATA_MEMFIFO, 2026-07-26): the DEFINITIVE STRUCTURAL fix for the
  /// silicon read-tear. When 1 (applied ONLY to the wide data-bearing R and W FIFOs)
  /// the storage becomes a **dual-clock RAM whose read port is REGISTERED in the
  /// destination (read) clock domain** — Cummings' canonical dual-port-RAM FIFO. The
  /// ~70-bit payload NEVER crosses the clock boundary combinationally (the eliminated
  /// deviation from Cummings rule-2); only the gray pointers cross (via `sync`). The
  /// read data emerges from a BRAM output register clocked by dst_clk, so the payload
  /// path is an ordinary intra-dst_clk reg->reg with huge hold margin — no wide
  /// cross-die combinational `async_data` mux, no isochronous-hold race for the tool
  /// to bank to +0.05. Read is a lossless registered-output FWFT controller (+~1
  /// dst-clk latency; AXI R/W are fully elastic so no beat is lost/duplicated).
  /// Default 0 -> the gray/async_data path (byte-identical baseline) is used.
  parameter bit MEMFIFO = 1'b0
) (
  input  logic src_rst_ni,
  input  logic src_clk_i,
  input  T     src_data_i,
  input  logic src_valid_i,
  output logic src_ready_o,

  input  logic dst_rst_ni,
  input  logic dst_clk_i,
  output T     dst_data_o,
  output logic dst_valid_o,
  input  logic dst_ready_i
);

if (MEMFIFO) begin : gen_memfifo
  // ==========================================================================
  // FIX A2 — memory-based, read-synchronous data FIFO (Cummings dual-port RAM).
  // Storage is a dual-clock RAM: WRITE port in src_clk_i, READ port REGISTERED in
  // dst_clk_i. The payload never crosses the boundary combinationally — only the
  // gray pointers cross (via `sync`, ASYNC_REG). The destination read data emerges
  // from a BRAM output register clocked by dst_clk_i => intra-dst_clk reg->reg with
  // huge hold margin; the wide cross-die combinational async_data mux is gone.
  // Read handshake = lossless registered-output FWFT controller (no beat drop/dup/
  // reorder; +~1 dst-clk latency, absorbed by the elastic AXI valid/ready).
  // Reuses the proven gray full/empty logic verbatim.
  // ==========================================================================
  localparam int PtrWidth = LOG_DEPTH + 1;
  localparam logic [PtrWidth-1:0] PtrFull  = (1 << LOG_DEPTH);
  localparam logic [PtrWidth-1:0] PtrEmpty = '0;

  // ---- all declarations first (single block scope) ----
  (* ram_style = "block" *) T mem [2**LOG_DEPTH-1:0];   // dual-clock storage

  // source (write) domain : src_clk_i
  logic [PtrWidth-1:0] wptr_q, wptr_d, wptr_bin, wptr_next;
  logic [PtrWidth-1:0] rptr_gray_s, rptr_bin_s;   // rptr synchronized into src
  logic                push;

  // destination (read) domain : dst_clk_i
  logic [PtrWidth-1:0] rptr_q, rptr_d, rptr_bin, rptr_next;
  logic [PtrWidth-1:0] wptr_gray_d, wptr_bin_d;   // wptr synchronized into dst
  logic                not_empty, issue_read, out_valid_q;
  T                    out_data_q;

  // -------------------- SOURCE (write) domain : src_clk_i --------------------
  assign push = src_valid_i & src_ready_o;
  // registered RAM WRITE (source domain)
  always_ff @(posedge src_clk_i) begin
    if (push) mem[wptr_bin[LOG_DEPTH-1:0]] <= src_data_i;
  end
  // write pointer (gray)
  assign wptr_next = wptr_bin + 1;
  gray_to_binary #(PtrWidth) i_wptr_g2b (.A(wptr_q),    .Z(wptr_bin));
  binary_to_gray #(PtrWidth) i_wptr_b2g (.A(wptr_next), .Z(wptr_d));
  `FFLARN(wptr_q, wptr_d, push, '0, src_clk_i, src_rst_ni)
  // synchronize the destination read pointer into the source domain
  for (genvar i = 0; i < PtrWidth; i++) begin : gen_rsync
    sync #(.STAGES(SYNC_STAGES)) i_sync (
      .clk_i    ( src_clk_i     ),
      .rst_ni   ( src_rst_ni    ),
      .serial_i ( rptr_q[i]     ),
      .serial_o ( rptr_gray_s[i])
    );
  end
  gray_to_binary #(PtrWidth) i_rptr_s_g2b (.A(rptr_gray_s), .Z(rptr_bin_s));
  // not-full (pessimistic read pointer): identical to the baseline gray FIFO
  assign src_ready_o = ((wptr_bin ^ rptr_bin_s) != PtrFull);

  // ----------------- DESTINATION (read) domain : dst_clk_i -------------------
  // synchronize the source write pointer into the destination domain
  for (genvar i = 0; i < PtrWidth; i++) begin : gen_wsync
    sync #(.STAGES(WPTR_SYNC_STAGES)) i_sync (
      .clk_i    ( dst_clk_i      ),
      .rst_ni   ( dst_rst_ni     ),
      .serial_i ( wptr_q[i]      ),
      .serial_o ( wptr_gray_d[i] )
    );
  end
  gray_to_binary #(PtrWidth) i_wptr_d_g2b (.A(wptr_gray_d), .Z(wptr_bin_d));
  // not-empty (pessimistic write pointer): identical to the baseline gray FIFO
  assign not_empty  = ((wptr_bin_d ^ rptr_bin) != PtrEmpty);
  // FWFT registered-read: read the head into the output reg when the output slot is
  // free (~out_valid_q) OR is being consumed this cycle (dst_ready_i). One entry is
  // removed from the RAM per issue_read; the output reg is never overwritten while
  // holding an unconsumed beat -> lossless, no dup.
  assign issue_read = not_empty & (dst_ready_i | ~out_valid_q);
  // read pointer (gray) — advances on issue_read (slot freed once safely registered)
  assign rptr_next = rptr_bin + 1;
  gray_to_binary #(PtrWidth) i_rptr_g2b (.A(rptr_q),    .Z(rptr_bin));
  binary_to_gray #(PtrWidth) i_rptr_b2g (.A(rptr_next), .Z(rptr_d));
  `FFLARN(rptr_q, rptr_d, issue_read, '0, dst_clk_i, dst_rst_ni)
  // REGISTERED RAM READ — the destination-domain output register (no reset: BRAM
  // output reg; out_valid_q gates any use of out_data_q, so an uninit value is never
  // presented as valid).
  always_ff @(posedge dst_clk_i) begin
    if (issue_read) out_data_q <= mem[rptr_bin[LOG_DEPTH-1:0]];
  end
  always_ff @(posedge dst_clk_i or negedge dst_rst_ni) begin
    if (!dst_rst_ni)      out_valid_q <= 1'b0;
    else if (issue_read)  out_valid_q <= 1'b1;
    else if (dst_ready_i) out_valid_q <= 1'b0;
  end
  assign dst_data_o  = out_data_q;
  assign dst_valid_o = out_valid_q;

end else begin : gen_gray
  T [2**LOG_DEPTH-1:0] async_data;
  logic [LOG_DEPTH:0]  async_wptr;
  logic [LOG_DEPTH:0]  async_rptr;
  // CDC_VALDROP_PROBE: per-slot SOURCE high-word VALUE bus. srchi_q[slot] = the upper
  // 32 bits of src_data_i latched on the mig_clk WRITE into that slot (a stable
  // source-domain flop, captured at write time from data_q's own source value), read
  // combinationally in the core_clk destination domain at the same rptr as async_data.
  // It is the GROUND TRUTH of what the source wrote — NOT a re-derivation of the
  // settling wide async_data bus — so comparing it against the destination-committed
  // upper word detects ANY same-beat upper-word change (drop-to-zero OR corrupt-to-
  // garbage). Tied '0 (folds away) unless the probe is compiled in on this FIFO.
  logic [2**LOG_DEPTH-1:0][31:0] async_srchi;

  cdc_fifo_gray_src #(
    .T          ( T          ),
    .LOG_DEPTH  ( LOG_DEPTH  ),
    .CDCP_DEBUG ( CDCP_DEBUG ),
    .HIWORD_LSB ( HIWORD_LSB ),
    .COTIMED    ( COTIMED    )
  ) i_src (
    .src_rst_ni,
    .src_clk_i,
    .src_data_i,
    .src_valid_i,
    .src_ready_o,

    (* async *) .async_data_o ( async_data ),
    (* async *) .async_wptr_o ( async_wptr ),
    (* async *) .async_rptr_i ( async_rptr ),

    (* async *) .async_srchi_o ( async_srchi )
  );

  cdc_fifo_gray_dst #(
    .T                ( T                ),
    .LOG_DEPTH        ( LOG_DEPTH        ),
    .WPTR_SYNC_STAGES ( WPTR_SYNC_STAGES ),
    .CDCP_DEBUG       ( CDCP_DEBUG       ),
    .HIWORD_LSB       ( HIWORD_LSB       ),
    .COTIMED          ( COTIMED          ),
    .DSTREG           ( DSTREG           )
  ) i_dst (
    .dst_rst_ni,
    .dst_clk_i,
    .dst_data_o,
    .dst_valid_o,
    .dst_ready_i,

    (* async *) .async_data_i ( async_data ),
    (* async *) .async_wptr_i ( async_wptr ),
    (* async *) .async_rptr_o ( async_rptr ),

    (* async *) .async_srchi_i ( async_srchi )
  );
end

  // Check the invariants.
  // pragma translate_off
  `ifndef VERILATOR
  initial assert(LOG_DEPTH > 0);
  initial assert(SYNC_STAGES >= 2);
  `endif
  // pragma translate_on

endmodule


(* no_ungroup *)
(* no_boundary_optimization *)
module cdc_fifo_gray_src #(
  parameter type T = logic,
  parameter int LOG_DEPTH = 3,
  parameter int SYNC_STAGES = 2,
  // CDC_VALDROP_PROBE: instantiate the per-slot source high-word VALUE capture (only on
  // the R FIFO, where CDCP_DEBUG=1). Default off -> no flops, async_srchi_o tied '0.
  parameter bit CDCP_DEBUG = 1'b0,
  parameter int unsigned HIWORD_LSB = 0,
  // CDC_RDATA_COTIMED source-side pointer-lag (R FIFO only). Default off -> byte-identical.
  parameter bit COTIMED = 1'b0
)(
  input  logic src_rst_ni,
  input  logic src_clk_i,
  input  T     src_data_i,
  input  logic src_valid_i,
  output logic src_ready_o,

  output T [2**LOG_DEPTH-1:0] async_data_o,
  output logic [LOG_DEPTH:0]  async_wptr_o,
  input  logic [LOG_DEPTH:0]  async_rptr_i,

  // CDC_VALDROP_PROBE: per-slot SOURCE high-word VALUE output (data[63:32] as written).
  output logic [2**LOG_DEPTH-1:0][31:0] async_srchi_o
);

  localparam int PtrWidth = LOG_DEPTH+1;
  localparam logic [PtrWidth-1:0] PtrFull = (1 << LOG_DEPTH);

  T [2**LOG_DEPTH-1:0] data_q;
  logic [PtrWidth-1:0] wptr_q, wptr_d, wptr_bin, wptr_next, rptr, rptr_bin;

  // Data FIFO.
  assign async_data_o = data_q;
  for (genvar i = 0; i < 2**LOG_DEPTH; i++) begin : gen_word
    `FFLNR(data_q[i], src_data_i,
          src_valid_i & src_ready_o & (wptr_bin[LOG_DEPTH-1:0] == i), src_clk_i)
  end

`ifdef CDC_VALDROP_PROBE
  // --------------------------------------------------------------------------
  // CDC_VALDROP_PROBE — SOURCE-side per-slot high-word VALUE (source-tagged).
  // For each FIFO slot, latch the upper 32 bits of the payload (src_data_i[HIWORD_LSB
  // +: 32]) on the SAME write-enable and at the SAME slot index (wptr_bin) as
  // data_q[i], entirely in the source (mig_clk) domain. srchi_q[slot] therefore holds
  // EXACTLY the upper word the MIG wrote into that slot — captured from the source at
  // write time, NOT re-read from the settling combinational async_data bus. It is the
  // stable reference the destination detector compares its committed upper word
  // against, so ANY same-beat upper-word change (to zero OR to garbage) is caught.
  // Instantiated only where CDCP_DEBUG=1 (the R FIFO); other FIFOs tie async_srchi_o '0.
  if (CDCP_DEBUG) begin : gen_srchi
    logic [2**LOG_DEPTH-1:0][31:0] srchi_q;
    for (genvar i = 0; i < 2**LOG_DEPTH; i++) begin : gen_val
      `FFLNR(srchi_q[i], src_data_i[HIWORD_LSB +: 32],
            src_valid_i & src_ready_o & (wptr_bin[LOG_DEPTH-1:0] == i), src_clk_i)
    end
    assign async_srchi_o = srchi_q;
  end else begin : gen_no_srchi
    assign async_srchi_o = '0;
  end
`else
  assign async_srchi_o = '0;
`endif

  // Read pointer.
  for (genvar i = 0; i < PtrWidth; i++) begin : gen_sync
    sync #(.STAGES(SYNC_STAGES)) i_sync (
      .clk_i    ( src_clk_i       ),
      .rst_ni   ( src_rst_ni      ),
      .serial_i ( async_rptr_i[i] ),
      .serial_o ( rptr[i]         )
    );
  end
  gray_to_binary #(PtrWidth) i_rptr_g2b (.A(rptr), .Z(rptr_bin));

  // Write pointer.
  assign wptr_next = wptr_bin+1;
  gray_to_binary #(PtrWidth) i_wptr_g2b (.A(wptr_q), .Z(wptr_bin));
  binary_to_gray #(PtrWidth) i_wptr_b2g (.A(wptr_next), .Z(wptr_d));
  `FFLARN(wptr_q, wptr_d, src_valid_i & src_ready_o, '0, src_clk_i, src_rst_ni)

  // CDC_RDATA_COTIMED (R FIFO only): expose a write pointer that lags the true
  // wptr_q by one src (mig) cycle. wptr_q is gray-coded and only ever changes ONE
  // bit per write, so a whole-word one-cycle delay is itself a legal gray sequence
  // (single-bit transitions preserved) — safe for the destination synchronizer.
  // Because the destination now observes "slot i written" a full mig cycle after
  // data_q[i] was clocked, the wide 64-bit word (upper 32b in far tiles) is provably
  // settled and held before the pointer is even exposed to the CDC. src_ready_o below
  // still uses the LIVE wptr_bin, so source throughput is unchanged and the FIFO can
  // never overflow; delaying only the exported pointer makes the destination strictly
  // MORE pessimistic (sees fewer entries) -> no over-read, +1 cycle latency only.
  if (COTIMED) begin : gen_cotimed_wptr_hold
    logic [PtrWidth-1:0] wptr_hold_q;
    `FFLARN(wptr_hold_q, wptr_q, 1'b1, '0, src_clk_i, src_rst_ni)
    assign async_wptr_o = wptr_hold_q;
  end else begin : gen_wptr_direct
    assign async_wptr_o = wptr_q;
  end

  // The pointers into the FIFO are one bit wider than the actual address into
  // the FIFO. This makes detecting critical states very simple: if all but the
  // topmost bit of rptr and wptr agree, the FIFO is in a critical state. If the
  // topmost bit is equal, the FIFO is empty, otherwise it is full.
  assign src_ready_o = ((wptr_bin ^ rptr_bin) != PtrFull);

endmodule


(* no_ungroup *)
(* no_boundary_optimization *)
module cdc_fifo_gray_dst #(
  parameter type T = logic,
  parameter int LOG_DEPTH = 3,
  parameter int SYNC_STAGES = 2,
  // CDC_RDATA_SYNC_FIX: number of synchronizer stages on the *write* pointer as
  // seen in this destination domain. Defaults to SYNC_STAGES (2). Deepening this
  // (to 3) for the mig->core R-data FIFO both (a) lowers the gray-pointer
  // metastability probability that the CDCPROBE `cdcp_gray_glitch` detector fires
  // on, and (b) delays `dst_valid` one extra dst clock, giving the wide
  // `async_data` bus (whose upper 32b live in physically-far RAMB/slice tiles) a
  // full additional core-clk period to settle before the spill register captures
  // it. Pure latency/pessimism increase — cannot corrupt FIFO ordering or cause
  // over/underflow. See CLAUDE.md Issues #32/#33/#37.
  parameter int WPTR_SYNC_STAGES = SYNC_STAGES,
  parameter bit CDCP_DEBUG = 1'b0,
  parameter int unsigned HIWORD_LSB = 0,
  // CDC_RDATA_COTIMED destination-side settle stage (R FIFO only). Default off ->
  // byte-identical (single output spill register, as the upstream baseline).
  parameter bit COTIMED = 1'b0,
  // CDC_RDATA_DSTREG (candidate #5, R FIFO only): enable the SAME extra lossless
  // registered settle stage as COTIMED's destination side, but WITHOUT the source
  // pointer-lag — the pure dst-register lever. Default off -> byte-identical.
  parameter bit DSTREG = 1'b0
)(
  input  logic dst_rst_ni,
  input  logic dst_clk_i,
  output T     dst_data_o,
  output logic dst_valid_o,
  input  logic dst_ready_i,

  input  T [2**LOG_DEPTH-1:0] async_data_i,
  input  logic [LOG_DEPTH:0]  async_wptr_i,
  output logic [LOG_DEPTH:0]  async_rptr_o,

  // CDC_VALDROP_PROBE: per-slot SOURCE high-word VALUE bus (from the source domain).
  input  logic [2**LOG_DEPTH-1:0][31:0] async_srchi_i
);

  localparam int PtrWidth = LOG_DEPTH+1;
  localparam logic [PtrWidth-1:0] PtrEmpty = '0;

  T dst_data;
  logic [PtrWidth-1:0] rptr_q, rptr_d, rptr_bin, rptr_bin_d, rptr_next, wptr, wptr_bin;
  logic dst_valid, dst_ready;
  // Data selector and register.
  assign dst_data = async_data_i[rptr_bin[LOG_DEPTH-1:0]];

  // Read pointer.
  assign rptr_next = rptr_bin+1;
  gray_to_binary #(PtrWidth) i_rptr_g2b (.A(rptr_q), .Z(rptr_bin));
  binary_to_gray #(PtrWidth) i_rptr_b2g (.A(rptr_next), .Z(rptr_d));
  `FFLARN(rptr_q, rptr_d, dst_valid & dst_ready, '0, dst_clk_i, dst_rst_ni)
  assign async_rptr_o = rptr_q;

  // Write pointer.
  for (genvar i = 0; i < PtrWidth; i++) begin : gen_sync
    sync #(.STAGES(WPTR_SYNC_STAGES)) i_sync (
      .clk_i    ( dst_clk_i       ),
      .rst_ni   ( dst_rst_ni      ),
      .serial_i ( async_wptr_i[i] ),
      .serial_o ( wptr[i]         )
    );
  end
  gray_to_binary #(PtrWidth) i_wptr_g2b (.A(wptr), .Z(wptr_bin));

  // The pointers into the FIFO are one bit wider than the actual address into
  // the FIFO. This makes detecting critical states very simple: if all but the
  // topmost bit of rptr and wptr agree, the FIFO is in a critical state. If the
  // topmost bit is equal, the FIFO is empty, otherwise it is full.
  assign dst_valid = ((wptr_bin ^ rptr_bin) != PtrEmpty);

`ifdef CDCPROBE
  // ---------------------------------------------------------------------------
  // CDCPROBE — OBSERVATION-ONLY gray-pointer metastability / beat-tear detector.
  // Instantiated only where CDCP_DEBUG=1 (the R-channel FIFO, i_cdc_fifo_gray_r),
  // so production (no +define+CDCPROBE) is byte-identical and even with the define
  // only the read-data crossing carries the extra logic. It taps existing nets and
  // drives ONLY mark_debug'd ILA probes — it cannot change functional behavior.
  //
  // Detector 1 (PRIMARY TRIGGER) — GRAY-POINTER METASTABILITY:
  //   `wptr` is the 2-stage-synchronized, gray-coded write pointer as seen in the
  //   DESTINATION (core_clk) domain. A legal source increment flips EXACTLY ONE
  //   bit of the gray code. If the synchronizer resolves one pointer bit on a
  //   different dst edge than its siblings (metastability / async_data-bus skew),
  //   `wptr` momentarily shows a MULTI-bit change between consecutive dst edges —
  //   an ILLEGAL gray transition. That is precisely the physical condition under
  //   which `dst_data = async_data[rptr]` is sampled while a far RAMB tile (the
  //   upper 32b) is still settling => the silicon upper-word ("hiword") tear.
  //   cdcp_gray_glitch pulses on any >1-bit synced-pointer jump. Arm the ILA on it.
  //
  // Detector 2 (SECONDARY) — HELD-BEAT MUTATION:
  //   Once a beat is presented (dst_valid_o) but not yet consumed (!dst_ready_i),
  //   its data must stay byte-stable. cdcp_held_change flags a captured R beat that
  //   mutates before consumption (spill/async_data instability).
  if (CDCP_DEBUG) begin : gen_cdcprobe
    (* mark_debug = "true", dont_touch = "true" *) logic [PtrWidth-1:0] cdcp_wptr;
    (* mark_debug = "true", dont_touch = "true" *) logic [PtrWidth-1:0] cdcp_wptr_q;
    (* mark_debug = "true", dont_touch = "true" *) logic [PtrWidth-1:0] cdcp_rptr;
    (* mark_debug = "true", dont_touch = "true" *) logic                cdcp_gray_glitch;
    (* mark_debug = "true", dont_touch = "true" *) logic                cdcp_dst_valid;
    (* mark_debug = "true", dont_touch = "true" *) logic                cdcp_dst_ready;
    (* mark_debug = "true", dont_touch = "true" *) T                    cdcp_dst_data;
    (* mark_debug = "true", dont_touch = "true" *) T                    cdcp_r_data_q;
    (* mark_debug = "true", dont_touch = "true" *) logic                cdcp_held_change;

    assign cdcp_wptr      = wptr;      // synced write ptr (core-domain view)
    assign cdcp_rptr      = rptr_q;    // local read ptr (context)
    assign cdcp_dst_valid = dst_valid; // pre-spill not-empty
    assign cdcp_dst_ready = dst_ready; // spill accept
    assign cdcp_dst_data  = dst_data;  // beat about to be captured (async_data[rptr])

    // popcount of the synced-gray-pointer delta
    logic [PtrWidth-1:0] cdcp_wptr_delta;
    assign cdcp_wptr_delta = wptr ^ cdcp_wptr_q;
    function automatic int unsigned cdcp_popcnt(input logic [PtrWidth-1:0] v);
      int unsigned c;
      c = 0;
      for (int k = 0; k < PtrWidth; k++) c += v[k];
      return c;
    endfunction

    always_ff @(posedge dst_clk_i or negedge dst_rst_ni) begin
      if (!dst_rst_ni) begin
        cdcp_wptr_q      <= '0;
        cdcp_gray_glitch <= 1'b0;
        cdcp_r_data_q    <= '0;
        cdcp_held_change <= 1'b0;
      end else begin
        cdcp_wptr_q      <= wptr;
        // >1 synced gray bit changed in a single dst edge = metastable multi-bit jump
        cdcp_gray_glitch <= (cdcp_popcnt(cdcp_wptr_delta) > 1);
        // held-beat mutation (upper word must not change while valid & !ready)
        cdcp_r_data_q    <= dst_data_o;
        cdcp_held_change <= dst_valid_o & ~dst_ready_i & (dst_data_o != cdcp_r_data_q);
      end
    end
  end
`endif

`ifdef CDC_VALDROP_PROBE
  // ---------------------------------------------------------------------------
  // CDC_VALDROP_PROBE — DESTINATION-side SAME-BEAT upper-word VALUE-MISMATCH detector.
  // Instantiated only where CDCP_DEBUG=1 (the R FIFO). Observation-only: taps existing
  // nets + the source-domain reference value, drives ONLY mark_debug'd registers, has
  // NO fan-out into functional logic -> byte-identical when the define is off.
  //
  // WHAT IT PROVES: whether the axi_cdc changes the upper 32 bits of a read beat while
  // crossing. cdc_src_hi = async_srchi_i[rptr] = the upper word the SOURCE (mig) wrote
  // into this exact slot, latched at write time (stable source flop). cdc_dst_hi =
  // dst_data[HIWORD_LSB +: 32] = the upper word the DESTINATION actually commits — the
  // value the spill register latches at the pop edge (dst_valid & dst_ready). If they
  // differ for the SAME beat/slot, the upper word was corrupted crossing the CDC — to
  // ZERO (the old hidrop case) OR to ANY GARBAGE value (the observed silicon signature
  // epc/ra upper words = 0x94a790f6 / ...f5). dbg_cdc_valdrop is that mismatch.
  //
  // WHY IT CANNOT FALSE-FIRE ON BENIGN DATA: benign traffic that crosses intact has
  // cdc_src_hi == cdc_dst_hi (the CDC preserved the word), so valdrop stays 0 — this is
  // true for EVERY value, including a legitimately-zero high word (unlike the hi==0
  // detector). It fires ONLY when the destination-committed upper word differs from what
  // the source wrote for that same slot — a genuine hardware change. The reference is a
  // source-latched value read at a slot written many cycles earlier (pointer already
  // synchronized), physically a SEPARATE flop array from the wide async_data mux, so the
  // mechanism that tears the data path cannot equally corrupt the reference.
  if (CDCP_DEBUG) begin : gen_valdrop
    (* mark_debug = "true", dont_touch = "true" *) logic                dbg_cdc_valdrop;
    (* mark_debug = "true", dont_touch = "true" *) logic [31:0]         dbg_cdc_src_hi;
    (* mark_debug = "true", dont_touch = "true" *) logic [31:0]         dbg_cdc_dst_hi;
    (* mark_debug = "true", dont_touch = "true" *) logic                dbg_cdc_beat_pop;
    (* mark_debug = "true", dont_touch = "true" *) logic [PtrWidth-1:0] dbg_cdc_rptr;

    logic [31:0] src_hi_now, dst_hi_now;
    logic        pop_now;
    // source truth (upper word) for the slot the destination is about to pop
    assign src_hi_now = async_srchi_i[rptr_bin[LOG_DEPTH-1:0]];
    // upper word the destination actually samples/commits for this beat (settling bus)
    assign dst_hi_now = dst_data[HIWORD_LSB +: 32];
    // the pop edge = exactly when the spill register latches dst_data downstream
    assign pop_now    = dst_valid & dst_ready;

    always_ff @(posedge dst_clk_i or negedge dst_rst_ni) begin
      if (!dst_rst_ni) begin
        dbg_cdc_valdrop  <= 1'b0;
        dbg_cdc_src_hi   <= 32'b0;
        dbg_cdc_dst_hi   <= 32'b0;
        dbg_cdc_beat_pop <= 1'b0;
        dbg_cdc_rptr     <= '0;
      end else begin
        dbg_cdc_beat_pop <= pop_now;
        dbg_cdc_src_hi   <= src_hi_now;
        dbg_cdc_dst_hi   <= dst_hi_now;
        dbg_cdc_rptr     <= rptr_bin;
        // SAME-BEAT UPPER-WORD VALUE MISMATCH on a committed beat (drop OR garbage).
        dbg_cdc_valdrop  <= pop_now & (src_hi_now != dst_hi_now);
      end
    end
  end
`endif

  // Cut the combinatorial path with a spill register.
  // COTIMED (source pointer-lag + dst settle) OR DSTREG (candidate #5: dst settle
  // register only) both take the two-spill (settle + output) registered structure.
  if (COTIMED || DSTREG) begin : gen_cotimed_settle
    // CDC_RDATA_COTIMED (R FIFO only): insert an EXTRA registered settle stage
    // between the wide async_data mux and the output spill register. The settle
    // stage is a full lossless elastic buffer (a spill_register), so ordering and
    // no-drop/no-dup are guaranteed by construction; two spill_registers in series
    // remain a lossless FIFO. Its internal A-register is a real core-clk flop that
    // captures dst_data (= async_data_i[rptr], the physically-far upper-word bus) on
    // the pop edge (dst_valid & dst_ready) and holds it for one extra core cycle
    // before the output spill register uses it. Combined with the deepened write-
    // pointer synchronizer (WPTR_SYNC_STAGES) this means the wide bus is only ever
    // sampled after it is provably settled, and adds one flop of metastability MTBF
    // margin. rptr advance is gated by this stage's ready_o (unchanged handshake).
    logic settle_valid, settle_ready;
    T     settle_data;
    spill_register #(
      .T       ( T            )
    ) i_settle_register (
      .clk_i   ( dst_clk_i    ),
      .rst_ni  ( dst_rst_ni   ),
      .valid_i ( dst_valid    ),
      .ready_o ( dst_ready    ),
      .data_i  ( dst_data     ),
      .valid_o ( settle_valid ),
      .ready_i ( settle_ready ),
      .data_o  ( settle_data  )
    );
    spill_register #(
      .T       ( T            )
    ) i_spill_register (
      .clk_i   ( dst_clk_i    ),
      .rst_ni  ( dst_rst_ni   ),
      .valid_i ( settle_valid ),
      .ready_o ( settle_ready ),
      .data_i  ( settle_data  ),
      .valid_o ( dst_valid_o  ),
      .ready_i ( dst_ready_i  ),
      .data_o  ( dst_data_o   )
    );
  end else begin : gen_plain_spill
    spill_register #(
      .T       ( T           )
    ) i_spill_register (
      .clk_i   ( dst_clk_i   ),
      .rst_ni  ( dst_rst_ni  ),
      .valid_i ( dst_valid   ),
      .ready_o ( dst_ready   ),
      .data_i  ( dst_data    ),
      .valid_o ( dst_valid_o ),
      .ready_i ( dst_ready_i ),
      .data_o  ( dst_data_o  )
    );
  end

endmodule
