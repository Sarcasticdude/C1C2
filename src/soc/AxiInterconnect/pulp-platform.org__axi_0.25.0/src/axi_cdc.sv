// Copyright (c) 20192-2020 ETH Zurich, University of Bologna
//
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License.  You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.

// Andreas Kurth <akurth@iis.ee.ethz.ch>
// Fabian Schuiki <fschuiki@iis.ee.ethz.ch>
// Florian Zaruba <zarubaf@iis.ee.ethz.ch>

`include "axi/assign.svh"

/// A clock domain crossing on an AXI interface.
///
/// For each of the five AXI channels, this module instantiates a CDC FIFO, whose push and pop
/// ports are in separate clock domains.  IMPORTANT: For each AXI channel, you MUST properly
/// constrain three paths through the FIFO; see the header of `cdc_fifo_gray` for instructions.
module axi_cdc #(
  parameter type aw_chan_t  = logic, // AW Channel Type
  parameter type w_chan_t   = logic, //  W Channel Type
  parameter type b_chan_t   = logic, //  B Channel Type
  parameter type ar_chan_t  = logic, // AR Channel Type
  parameter type r_chan_t   = logic, //  R Channel Type
  parameter type axi_req_t  = logic, // encapsulates request channels
  parameter type axi_resp_t = logic, // encapsulates request channels
  /// Depth of the FIFO crossing the clock domain, given as 2**LOG_DEPTH.
  parameter int unsigned  LogDepth  = 1
) (
  // slave side - clocked by `src_clk_i`
  input  logic      src_clk_i,
  input  logic      src_rst_ni,
  input  axi_req_t  src_req_i,
  output axi_resp_t src_resp_o,
  // master side - clocked by `dst_clk_i`
  input  logic      dst_clk_i,
  input  logic      dst_rst_ni,
  output axi_req_t  dst_req_o,
  input  axi_resp_t dst_resp_i
);

    // CDC_RDATA_SYNC_FIX (2026-07-22): deepen ONLY the mig->core R-data FIFO's
    // destination-side write-pointer synchronizer from 2 to 3 stages. Silicon ILA
    // (REFILL_DATA_PROBE) measured the 64-bit read beat losing its upper 32 bits
    // AT this axi_cdc DST output (dbg_rd_cdc_hidrop fired) while the MIG source was
    // clean, and the CDCPROBE `cdcp_gray_glitch` detector fired on multi-bit synced
    // write-pointer jumps (the physical condition under which dst_data =
    // async_data[rptr] is sampled while the far upper-word RAMB tiles are still
    // settling). The extra sync stage lowers that gray-pointer metastability
    // probability AND delays dst_valid one core-clk period, giving the wide
    // async_data bus a full additional ~98 ns to settle before the spill register
    // captures it. R-channel only (upper 32b of read data is the silicon target);
    // all other FIFOs keep 2 stages -> byte-identical when off. Load-bearing CDC
    // location/constraints (CLAUDE.md #33/#37) untouched: the max_delay/false_path
    // targets are gen_sync*/i_sync/reg_q_reg[0] (still the async endpoint at any
    // depth), and REFILL_DATA_PROBE / CDCP_DEBUG taps are unchanged.
    // CDC_RDATA_COTIMED (2026-07-22): the STRONGER, correct-by-construction R-data
    // settle fix. Composes on top of / supersedes CDC_RDATA_SYNC_FIX. When ON it
    //   (a) deepens the mig->core write-pointer synchronizer to DEEPSYNC_STAGES
    //       (default 4; override with +define+DEEPSYNC_STAGES=N to sweep 4/5/...),
    //   (b) sets RDataCotimed=1, which axi_cdc passes ONLY to i_cdc_fifo_gray_r so the
    //       R FIFO enables the source-side write-pointer lag (pointer-advance lags the
    //       data-write by one mig cycle -> the wide upper-word bus is provably settled
    //       before the destination can see the pointer) AND the destination-side extra
    //       registered settle stage (one more core-clk flop before the output spill
    //       register). See cdc_fifo_gray.sv COTIMED param. R-channel ONLY; all other
    //       FIFOs keep 2-stage sync / no cotimed logic -> byte-identical.
    // The load-bearing CDC constraints are unchanged in spirit: the deepened sync is
    // core_clk->core_clk (synchronous), and the async endpoint the impl scripts
    // constrain is still gen_sync*/i_sync/reg_q_reg[0] at any depth. The source
    // pointer-lag moves the async pointer *source* flop from wptr_q_reg to
    // wptr_hold_q_reg on THIS FIFO only; cotimed_synth.tcl extends the -from cell set
    // accordingly so the gray-pointer crossing stays fully constrained.
    // CDC_RDATA_DSTREG (2026-07-26, candidate #5): the STRUCTURAL dst-register fix.
    // Registers the mig->core R-data at the CDC boundary — an extra lossless
    // spill_register settle stage in cdc_fifo_gray_dst captures the wide
    // combinational async_data mux into a real core_clk flop before the output
    // spill register, so the core samples a CLEANLY-REGISTERED value, not the raw
    // settling async bus. Unlike COTIMED it does NOT enable the source-side write-
    // pointer lag (RDataCotimed stays 0) — it isolates the pure dst-register lever.
    // Also deepens the R-FIFO write-pointer synchronizer to 3 stages for
    // metastability margin (async endpoint still gen_sync*/i_sync/reg_q_reg[0], so
    // the impl CDC max_delay/false_path constraints are unchanged). R-channel ONLY;
    // all other FIFOs keep 2-stage sync / plain spill -> byte-identical when off.
`ifdef CDC_RDATA_COTIMED
  `ifdef DEEPSYNC_STAGES
    localparam int RDataWptrSync = `DEEPSYNC_STAGES;
  `else
    localparam int RDataWptrSync = 4;
  `endif
    localparam bit RDataCotimed  = 1'b1;
    localparam bit RDataDstReg   = 1'b0;
`elsif CDC_RDATA_DSTREG
    localparam int RDataWptrSync = 3;
    localparam bit RDataCotimed  = 1'b0;
    localparam bit RDataDstReg   = 1'b1;
`elsif CDC_RDATA_SYNC_FIX
    localparam int RDataWptrSync = 3;
    localparam bit RDataCotimed  = 1'b0;
    localparam bit RDataDstReg   = 1'b0;
`else
    localparam int RDataWptrSync = 2;
    localparam bit RDataCotimed  = 1'b0;
    localparam bit RDataDstReg   = 1'b0;
`endif

    // FIX A2 (CDC_DATA_MEMFIFO, 2026-07-26) — the DEFINITIVE structural read-tear fix.
    // Enable the memory-based, dst-clk read-synchronous FIFO (dual-clock BRAM, read
    // port registered in the destination domain) on the two WIDE data-bearing FIFOs:
    // R (confirmed load-return tear path) and W (write data, identical topology). This
    // removes the wide combinational cross-die async_data mux entirely -> the R/W
    // payload becomes an intra-dst_clk reg->reg path (huge hold margin), curing the
    // isochronous-hold read tear at its root. AW/AR/B keep the baseline gray FIFO
    // (narrow, not tearing). Default ON; +define+CDC_DATA_MEMFIFO_OFF -> byte-identical
    // baseline. When ON, the per-FIFO combinational-path probes/settle levers
    // (CDCPROBE/VALDROP/COTIMED/DSTREG) are inert on R/W (the memfifo branch replaces
    // that path) but remain wired for the OFF baseline.
`ifdef CDC_DATA_MEMFIFO_OFF
    localparam bit RWDataMemFifo = 1'b0;
`else
    localparam bit RWDataMemFifo = 1'b1;
`endif

    // CDC_VALDROP_PROBE (observation-only): bit offset of the 64-bit read-data field's
    // UPPER word (data[63:32]) within the packed r_chan_t struct. Computed GENERICALLY
    // from a hi-word mask (find the lowest set bit) so the generic cdc_fifo_gray can
    // part-select the source/destination hi-word VALUE without knowing the struct
    // layout. Elaboration-time constant; passed to i_cdc_fifo_gray_r only. Harmless /
    // folds away when CDC_VALDROP_PROBE is off (the FIFO never references it).
    // Gated behind CDC_VALDROP_PROBE: this constant function declares an automatic
    // variable of the `r_chan_t` TYPE PARAMETER, which VCS X-2025.06 rejects
    // ([DTNS] "Data type 'type parameter' is not supported in constant function").
    // HIWORD_LSB is referenced by cdc_fifo_gray ONLY under CDC_VALDROP_PROBE, so
    // when the probe is off we pass a harmless 0 (the FIFO never uses it) --
    // byte-identical for the probe-off silicon-mirror config, exact computation
    // preserved for the Verilator probe-on path.
`ifdef CDC_VALDROP_PROBE
    function automatic int unsigned cdcp_rhi_lsb();
        r_chan_t     m;
        int unsigned lsb;
        m   = '0;
        m.data[63:32] = '1;
        lsb = 0;
        for (int k = 0; k < $bits(r_chan_t); k++) begin
            if (m[k]) begin lsb = k; break; end
        end
        return lsb;
    endfunction
    localparam int unsigned CdcpRHiLsb = cdcp_rhi_lsb();
`else
    localparam int unsigned CdcpRHiLsb = 0;   // unused when CDC_VALDROP_PROBE off
`endif

    cdc_fifo_gray #(
        //  We need to cast to bits here because of some arbitrary bug in Synopsys.
        .WIDTH       ( $bits(aw_chan_t)    ),
        .LOG_DEPTH   ( LogDepth            )
    ) i_cdc_fifo_gray_aw (
        .src_rst_ni,
        .src_clk_i,
        .src_data_i  ( src_req_i.aw        ),
        .src_valid_i ( src_req_i.aw_valid  ),
        .src_ready_o ( src_resp_o.aw_ready ),
        .dst_rst_ni,
        .dst_clk_i,
        .dst_data_o  ( dst_req_o.aw        ),
        .dst_valid_o ( dst_req_o.aw_valid  ),
        .dst_ready_i ( dst_resp_i.aw_ready )
    );

    cdc_fifo_gray #(
        .WIDTH       ( $bits(w_chan_t)    ),
        .LOG_DEPTH   ( LogDepth           ),
        // FIX A2: memory-based read-synchronous FIFO on the wide W (write-data) channel.
        .MEMFIFO     ( RWDataMemFifo      )
    ) i_cdc_fifo_gray_w (
        .src_rst_ni,
        .src_clk_i,
        .src_data_i  ( src_req_i.w        ),
        .src_valid_i ( src_req_i.w_valid  ),
        .src_ready_o ( src_resp_o.w_ready ),
        .dst_rst_ni,
        .dst_clk_i,
        .dst_data_o  ( dst_req_o.w        ),
        .dst_valid_o ( dst_req_o.w_valid  ),
        .dst_ready_i ( dst_resp_i.w_ready )
    );

    cdc_fifo_gray #(
        .WIDTH       ( $bits(b_chan_t)    ),
        .LOG_DEPTH   ( LogDepth           )
    ) i_cdc_fifo_gray_b (
        .src_rst_ni  ( dst_rst_ni         ),
        .src_clk_i   ( dst_clk_i          ),
        .src_data_i  ( dst_resp_i.b       ),
        .src_valid_i ( dst_resp_i.b_valid ),
        .src_ready_o ( dst_req_o.b_ready  ),
        .dst_rst_ni  ( src_rst_ni         ),
        .dst_clk_i   ( src_clk_i          ),
        .dst_data_o  ( src_resp_o.b       ),
        .dst_valid_o ( src_resp_o.b_valid ),
        .dst_ready_i ( src_req_i.b_ready  )
    );

    cdc_fifo_gray #(
        .WIDTH       ( $bits(ar_chan_t)    ),
        .LOG_DEPTH   ( LogDepth            )
    ) i_cdc_fifo_gray_ar (
        .src_rst_ni,
        .src_clk_i,
        .src_data_i  ( src_req_i.ar        ),
        .src_valid_i ( src_req_i.ar_valid  ),
        .src_ready_o ( src_resp_o.ar_ready ),
        .dst_rst_ni,
        .dst_clk_i,
        .dst_data_o  ( dst_req_o.ar        ),
        .dst_valid_o ( dst_req_o.ar_valid  ),
        .dst_ready_i ( dst_resp_i.ar_ready )
    );

    cdc_fifo_gray #(
        .WIDTH            ( $bits(r_chan_t)    ),
        .LOG_DEPTH        ( LogDepth           ),
        // CDC_RDATA_SYNC_FIX: 3-stage write-pointer sync on this (mig->core)
        // R-data crossing; 2 elsewhere. See localparam above.
        .WPTR_SYNC_STAGES ( RDataWptrSync      ),
        // CDCPROBE: enable the gray-pointer metastability / beat-tear detector
        // ONLY on the read-data (mig->core) crossing — the silicon hiword-tear
        // target. No-op unless +define+CDCPROBE. Byte-identical otherwise.
        .CDCP_DEBUG       ( 1'b1               ),
        // CDC_VALDROP_PROBE: bit offset of read-data[63:32] within r_chan_t, so the
        // R FIFO can part-select the upper-word VALUE at both source and destination.
        .HIWORD_LSB       ( CdcpRHiLsb         ),
        // CDC_RDATA_COTIMED: enable the source pointer-lag + destination settle stage
        // on THIS (mig->core R-data) FIFO only. 1'b0 for all other channels.
        .COTIMED          ( RDataCotimed       ),
        // CDC_RDATA_DSTREG (candidate #5): enable the destination-domain read-data
        // register (extra lossless settle spill stage) on THIS FIFO only. 1'b0 for
        // all other channels.
        .DSTREG           ( RDataDstReg        ),
        // FIX A2 (DEFINITIVE): memory-based read-synchronous FIFO on the wide R
        // (read-data / load-return) channel — removes the combinational cross-die bus.
        .MEMFIFO          ( RWDataMemFifo      )
    ) i_cdc_fifo_gray_r (
        .src_rst_ni  ( dst_rst_ni         ),
        .src_clk_i   ( dst_clk_i          ),
        .src_data_i  ( dst_resp_i.r       ),
        .src_valid_i ( dst_resp_i.r_valid ),
        .src_ready_o ( dst_req_o.r_ready  ),
        .dst_rst_ni  ( src_rst_ni         ),
        .dst_clk_i   ( src_clk_i          ),
        .dst_data_o  ( src_resp_o.r       ),
        .dst_valid_o ( src_resp_o.r_valid ),
        .dst_ready_i ( src_req_i.r_ready  )
    );

`ifdef TRACE_RTL
    //-----------------------------------------------------------------
    // TRACE_RTL (instrumentation, gated): AXI clock-domain-crossing trace.
    // Tag = CDC. For each channel (AW/W/B/AR/R) prints the PUSH (src side:
    // valid&ready in the source domain) and the POP (dst side: valid&ready in
    // the destination domain), so we can confirm data actually crosses each
    // FIFO correctly rather than assuming "constrained == correct". Note: this
    // module is only elaborated under +define+Y2_DUAL_CLOCK; in the single-
    // clock default build axi_cdc is not instantiated and this trace is inert.
    // Each PUSH/POP is sampled in its own clock domain. Macro-off folds away.
    //
    // AW/W/AR cross src_clk_i (push) -> dst_clk_i (pop).
    // B/R cross dst_clk_i (push) -> src_clk_i (pop) (response direction).
    //-----------------------------------------------------------------
    // ---- src_clk_i domain edges (AW/W/AR push, B/R pop) ----
    always @(posedge src_clk_i) if (src_rst_ni) begin
        if (src_req_i.aw_valid && src_resp_o.aw_ready)
            $display("[%0t] CDC AW push (src) addr=%08h id=%0d len=%0d",
                     $time, src_req_i.aw.addr, src_req_i.aw.id, src_req_i.aw.len);
        if (src_req_i.w_valid && src_resp_o.w_ready)
            $display("[%0t] CDC W  push (src) data=%016h strb=%0h last=%0d",
                     $time, src_req_i.w.data, src_req_i.w.strb, src_req_i.w.last);
        if (src_req_i.ar_valid && src_resp_o.ar_ready)
            $display("[%0t] CDC AR push (src) addr=%08h id=%0d len=%0d",
                     $time, src_req_i.ar.addr, src_req_i.ar.id, src_req_i.ar.len);
        if (src_resp_o.b_valid && src_req_i.b_ready)
            $display("[%0t] CDC B  pop  (src) resp=%0d id=%0d",
                     $time, src_resp_o.b.resp, src_resp_o.b.id);
        if (src_resp_o.r_valid && src_req_i.r_ready)
            $display("[%0t] CDC R  pop  (src) data=%016h id=%0d resp=%0d last=%0d",
                     $time, src_resp_o.r.data, src_resp_o.r.id, src_resp_o.r.resp, src_resp_o.r.last);
    end
    // ---- dst_clk_i domain edges (AW/W/AR pop, B/R push) ----
    always @(posedge dst_clk_i) if (dst_rst_ni) begin
        if (dst_req_o.aw_valid && dst_resp_i.aw_ready)
            $display("[%0t] CDC AW pop  (dst) addr=%08h id=%0d len=%0d",
                     $time, dst_req_o.aw.addr, dst_req_o.aw.id, dst_req_o.aw.len);
        if (dst_req_o.w_valid && dst_resp_i.w_ready)
            $display("[%0t] CDC W  pop  (dst) data=%016h strb=%0h last=%0d",
                     $time, dst_req_o.w.data, dst_req_o.w.strb, dst_req_o.w.last);
        if (dst_req_o.ar_valid && dst_resp_i.ar_ready)
            $display("[%0t] CDC AR pop  (dst) addr=%08h id=%0d len=%0d",
                     $time, dst_req_o.ar.addr, dst_req_o.ar.id, dst_req_o.ar.len);
        if (dst_resp_i.b_valid && dst_req_o.b_ready)
            $display("[%0t] CDC B  push (dst) resp=%0d id=%0d",
                     $time, dst_resp_i.b.resp, dst_resp_i.b.id);
        if (dst_resp_i.r_valid && dst_req_o.r_ready)
            $display("[%0t] CDC R  push (dst) data=%016h id=%0d resp=%0d last=%0d",
                     $time, dst_resp_i.r.data, dst_resp_i.r.id, dst_resp_i.r.resp, dst_resp_i.r.last);
    end
`endif

endmodule

`include "axi/assign.svh"
`include "axi/typedef.svh"

// interface wrapper
module axi_cdc_intf #(
  parameter int unsigned AXI_ID_WIDTH   = 0,
  parameter int unsigned AXI_ADDR_WIDTH = 0,
  parameter int unsigned AXI_DATA_WIDTH = 0,
  parameter int unsigned AXI_USER_WIDTH = 0,
  /// Depth of the FIFO crossing the clock domain, given as 2**LOG_DEPTH.
  parameter int unsigned LOG_DEPTH = 1
) (
   // slave side - clocked by `src_clk_i`
  input  logic      src_clk_i,
  input  logic      src_rst_ni,
  AXI_BUS.Slave     src,
  // master side - clocked by `dst_clk_i`
  input  logic      dst_clk_i,
  input  logic      dst_rst_ni,
  AXI_BUS.Master    dst
);

  typedef logic [AXI_ID_WIDTH-1:0]     id_t;
  typedef logic [AXI_ADDR_WIDTH-1:0]   addr_t;
  typedef logic [AXI_DATA_WIDTH-1:0]   data_t;
  typedef logic [AXI_DATA_WIDTH/8-1:0] strb_t;
  typedef logic [AXI_USER_WIDTH-1:0]   user_t;
  `AXI_TYPEDEF_AW_CHAN_T(aw_chan_t, addr_t, id_t, user_t)
  `AXI_TYPEDEF_W_CHAN_T(w_chan_t, data_t, strb_t, user_t)
  `AXI_TYPEDEF_B_CHAN_T(b_chan_t, id_t, user_t)
  `AXI_TYPEDEF_AR_CHAN_T(ar_chan_t, addr_t, id_t, user_t)
  `AXI_TYPEDEF_R_CHAN_T(r_chan_t, data_t, id_t, user_t)
  `AXI_TYPEDEF_REQ_T(req_t, aw_chan_t, w_chan_t, ar_chan_t)
  `AXI_TYPEDEF_RESP_T(resp_t, b_chan_t, r_chan_t)

  req_t  src_req,  dst_req;
  resp_t src_resp, dst_resp;

  `AXI_ASSIGN_TO_REQ(src_req, src)
  `AXI_ASSIGN_FROM_RESP(src, src_resp)

  `AXI_ASSIGN_FROM_REQ(dst, dst_req)
  `AXI_ASSIGN_TO_RESP(dst_resp, dst)

  axi_cdc #(
    .aw_chan_t  ( aw_chan_t ),
    .w_chan_t   ( w_chan_t  ),
    .b_chan_t   ( b_chan_t  ),
    .ar_chan_t  ( ar_chan_t ),
    .r_chan_t   ( r_chan_t  ),
    .axi_req_t  ( req_t     ),
    .axi_resp_t ( resp_t    ),
    .LogDepth   ( LOG_DEPTH )
  ) i_axi_cdc (
    .src_clk_i,
    .src_rst_ni,
    .src_req_i  ( src_req  ),
    .src_resp_o ( src_resp ),
    .dst_clk_i,
    .dst_rst_ni,
    .dst_req_o  ( dst_req  ),
    .dst_resp_i ( dst_resp )
  );

endmodule

module axi_lite_cdc_intf #(
  parameter int unsigned AXI_ADDR_WIDTH = 0,
  parameter int unsigned AXI_DATA_WIDTH = 0,
  /// Depth of the FIFO crossing the clock domain, given as 2**LOG_DEPTH.
  parameter int unsigned LOG_DEPTH = 1
) (
   // slave side - clocked by `src_clk_i`
  input  logic      src_clk_i,
  input  logic      src_rst_ni,
  AXI_LITE.Slave    src,
  // master side - clocked by `dst_clk_i`
  input  logic      dst_clk_i,
  input  logic      dst_rst_ni,
  AXI_LITE.Master   dst
);

  typedef logic [AXI_ADDR_WIDTH-1:0]   addr_t;
  typedef logic [AXI_DATA_WIDTH-1:0]   data_t;
  typedef logic [AXI_DATA_WIDTH/8-1:0] strb_t;
  `AXI_LITE_TYPEDEF_AW_CHAN_T(aw_chan_t, addr_t)
  `AXI_LITE_TYPEDEF_W_CHAN_T(w_chan_t, data_t, strb_t)
  `AXI_LITE_TYPEDEF_B_CHAN_T(b_chan_t)
  `AXI_LITE_TYPEDEF_AR_CHAN_T(ar_chan_t, addr_t)
  `AXI_LITE_TYPEDEF_R_CHAN_T(r_chan_t, data_t)
  `AXI_LITE_TYPEDEF_REQ_T(req_t, aw_chan_t, w_chan_t, ar_chan_t)
  `AXI_LITE_TYPEDEF_RESP_T(resp_t, b_chan_t, r_chan_t)

  req_t  src_req,  dst_req;
  resp_t src_resp, dst_resp;

  `AXI_LITE_ASSIGN_TO_REQ(src_req, src)
  `AXI_LITE_ASSIGN_FROM_RESP(src, src_resp)

  `AXI_LITE_ASSIGN_FROM_REQ(dst, dst_req)
  `AXI_LITE_ASSIGN_TO_RESP(dst_resp, dst)

  axi_cdc #(
    .aw_chan_t  ( aw_chan_t ),
    .w_chan_t   ( w_chan_t  ),
    .b_chan_t   ( b_chan_t  ),
    .ar_chan_t  ( ar_chan_t ),
    .r_chan_t   ( r_chan_t  ),
    .axi_req_t  ( req_t     ),
    .axi_resp_t ( resp_t    ),
    .LogDepth   ( LOG_DEPTH )
  ) i_axi_cdc (
    .src_clk_i,
    .src_rst_ni,
    .src_req_i  ( src_req  ),
    .src_resp_o ( src_resp ),
    .dst_clk_i,
    .dst_rst_ni,
    .dst_req_o  ( dst_req  ),
    .dst_resp_i ( dst_resp )
  );

endmodule
