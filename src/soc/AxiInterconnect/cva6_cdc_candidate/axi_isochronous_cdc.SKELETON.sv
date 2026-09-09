// =============================================================================
// axi_isochronous_cdc  --  *** UNVERIFIED SKELETON ***  (2026-07-30)
// -----------------------------------------------------------------------------
// STATUS: candidate drop-in replacement for `axi_cdc` on the Y2 RAM-slave
//         crossing. This file is a STARTING POINT for review, NOT a validated
//         module. It has NOT been elaborated, linted, Verilated, VCS-compiled,
//         or STA-checked. Do NOT instantiate it in a production build until it
//         has passed the full gate (Verilator 70/70 + custom + VM/sv39, VCS
//         4-state, and post-route STA with the isochronous SDC below GREEN).
//         See /home/ali/yocto-riscv/CDC_INVESTIGATION_2026_07_30.md section E.
//
// WHAT IT DOES DIFFERENTLY vs. the current async gray-FIFO `axi_cdc`:
//   * Replaces each channel's `cdc_fifo_gray` (async gray pointers + 2/3-stage
//     ASYNC_REG synchronizers + `set_false_path -hold` on the crossing) with
//     `isochronous_spill_register` -- a 2-deep dual-clock FIFO with NO
//     synchronizers, correct-by-STA for clocks derived from one source at an
//     integer ratio. On Y2, core_clk = ui_clk/8 (dedicated MMCM, matched-
//     feedback-BUFG deskew, CORE_CLK_MMCM=1) -- exactly this case.
//   * Consequence: the related crossing is TIMED (setup AND hold) by STA
//     instead of waived. This is the whole point -- it converts an unverified
//     (false-pathed) related crossing into a verified one. If STA cannot close
//     it, that is a real finding; if it closes clean, the crossing is further
//     exonerated as a corruption source.
//
// PORT-COMPATIBILITY: identical to `axi_cdc` (same channel/req/resp type
// params + LogDepth), so instantiation in axi_intercon.sv changes only the
// module name. `LogDepth` is ACCEPTED for drop-in symmetry but IGNORED --
// isochronous_spill_register is fixed depth-2. AXI is fully elastic
// (valid/ready), so depth-2 is functionally correct; it only lowers burst
// throughput, which is acceptable under DEBUG_FIRST_POLICY. If throughput
// matters, chain N spill registers or widen the primitive (see the plan).
//
// RESET/PHASE PRECONDITIONS (hard requirements -- verify before building):
//   1. core_clk and mig_clk (clk_pll_i) MUST be phase-related with STA-covered
//      timing: build with CORE_CLK_MMCM=1 and WITHOUT CORE_CLK_MMCM_FBBUF_OFF
//      (the C1 matched-feedback-BUFG deskew MUST be active). The bare fabric
//      /8 divider path (uncompensated ~1.7 ns BUFG skew) is NOT acceptable for
//      an isochronous crossing.
//   2. SDC: declare core_clk as a -source-derived generated clock of mig_clk
//      (both off ui_clk); do NOT set_clock_groups -asynchronous between them
//      and do NOT false_path this instance. Add set_multicycle_path only if a
//      specific fast->slow (mig->core) beat needs it after inspecting STA.
// =============================================================================

`include "axi/assign.svh"

module axi_isochronous_cdc #(
  parameter type aw_chan_t  = logic,
  parameter type w_chan_t   = logic,
  parameter type b_chan_t   = logic,
  parameter type ar_chan_t  = logic,
  parameter type r_chan_t   = logic,
  parameter type axi_req_t  = logic,
  parameter type axi_resp_t = logic,
  /// Accepted for drop-in symmetry with axi_cdc; IGNORED (spill reg is depth-2).
  parameter int unsigned LogDepth = 1
) (
  // slave side - clocked by `src_clk_i` (Y2: core_clk)
  input  logic      src_clk_i,
  input  logic      src_rst_ni,
  input  axi_req_t  src_req_i,
  output axi_resp_t src_resp_o,
  // master side - clocked by `dst_clk_i` (Y2: mig_clk / clk_pll_i)
  input  logic      dst_clk_i,
  input  logic      dst_rst_ni,
  output axi_req_t  dst_req_o,
  input  axi_resp_t dst_resp_i
);

  // Silence unused-param lint for LogDepth (intentionally ignored).
  if (LogDepth == 0) begin : gen_unused end

  // ---- AW : core_clk (src) -> mig_clk (dst) ----
  isochronous_spill_register #( .T ( aw_chan_t ) ) i_iso_aw (
    .src_clk_i  ( src_clk_i           ),
    .src_rst_ni ( src_rst_ni          ),
    .src_valid_i( src_req_i.aw_valid  ),
    .src_ready_o( src_resp_o.aw_ready ),
    .src_data_i ( src_req_i.aw        ),
    .dst_clk_i  ( dst_clk_i           ),
    .dst_rst_ni ( dst_rst_ni          ),
    .dst_valid_o( dst_req_o.aw_valid  ),
    .dst_ready_i( dst_resp_i.aw_ready ),
    .dst_data_o ( dst_req_o.aw        )
  );

  // ---- W : core_clk (src) -> mig_clk (dst) ----
  isochronous_spill_register #( .T ( w_chan_t ) ) i_iso_w (
    .src_clk_i  ( src_clk_i          ),
    .src_rst_ni ( src_rst_ni         ),
    .src_valid_i( src_req_i.w_valid  ),
    .src_ready_o( src_resp_o.w_ready ),
    .src_data_i ( src_req_i.w        ),
    .dst_clk_i  ( dst_clk_i          ),
    .dst_rst_ni ( dst_rst_ni         ),
    .dst_valid_o( dst_req_o.w_valid  ),
    .dst_ready_i( dst_resp_i.w_ready ),
    .dst_data_o ( dst_req_o.w        )
  );

  // ---- AR : core_clk (src) -> mig_clk (dst) ----
  isochronous_spill_register #( .T ( ar_chan_t ) ) i_iso_ar (
    .src_clk_i  ( src_clk_i           ),
    .src_rst_ni ( src_rst_ni          ),
    .src_valid_i( src_req_i.ar_valid  ),
    .src_ready_o( src_resp_o.ar_ready ),
    .src_data_i ( src_req_i.ar        ),
    .dst_clk_i  ( dst_clk_i           ),
    .dst_rst_ni ( dst_rst_ni          ),
    .dst_valid_o( dst_req_o.ar_valid  ),
    .dst_ready_i( dst_resp_i.ar_ready ),
    .dst_data_o ( dst_req_o.ar        )
  );

  // ---- B : mig_clk (src) -> core_clk (dst)  [response direction] ----
  isochronous_spill_register #( .T ( b_chan_t ) ) i_iso_b (
    .src_clk_i  ( dst_clk_i           ),
    .src_rst_ni ( dst_rst_ni          ),
    .src_valid_i( dst_resp_i.b_valid  ),
    .src_ready_o( dst_req_o.b_ready   ),
    .src_data_i ( dst_resp_i.b        ),
    .dst_clk_i  ( src_clk_i           ),
    .dst_rst_ni ( src_rst_ni          ),
    .dst_valid_o( src_resp_o.b_valid  ),
    .dst_ready_i( src_req_i.b_ready   ),
    .dst_data_o ( src_resp_o.b        )
  );

  // ---- R : mig_clk (src) -> core_clk (dst)  [response direction] ----
  // This is THE load-return crossing (the suspected tear path).
  isochronous_spill_register #( .T ( r_chan_t ) ) i_iso_r (
    .src_clk_i  ( dst_clk_i           ),
    .src_rst_ni ( dst_rst_ni          ),
    .src_valid_i( dst_resp_i.r_valid  ),
    .src_ready_o( dst_req_o.r_ready   ),
    .src_data_i ( dst_resp_i.r        ),
    .dst_clk_i  ( src_clk_i           ),
    .dst_rst_ni ( src_rst_ni          ),
    .dst_valid_o( src_resp_o.r_valid  ),
    .dst_ready_i( src_req_i.r_ready   ),
    .dst_data_o ( src_resp_o.r        )
  );

endmodule
