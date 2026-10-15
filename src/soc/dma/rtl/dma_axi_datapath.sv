// Copyright lowRISC contributors (OpenTitan project).
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

// AXI4 data-plane adapter for the DMA.
//
// This module deliberately does not contain CSR logic.  It owns the complete
// AXI4 master port and provides two data paths:
//   * a high-throughput, burst-based MM2S/S2MM path joined by external
//     AXI4-Stream interfaces; and
//   * an intentional narrow single-beat path for 1/2/4-byte AXI system
//     accesses used by the secure-MCU DMA controller.
//
// Stream mode (the MM2S/S2MM burst path) is compiled only with `define DMA_STREAM.
// Without it this module is the narrow single-beat path only: no burst scheduler,
// no MM2S/S2MM engines, the stream ports are tied off, and a stream start (which
// dma.sv already rejects at GO) completes immediately with an error.
//
// Streaming bursts are split at both source and destination 4 KiB boundaries.
// A programmed abort is graceful: the complete current AXI-Stream packet (the
// programmed DMA chunk) is drained so neither AXI4 nor the future crypto
// pipeline is left with a partial packet.
module dma_axi_datapath #(
  parameter int unsigned AxiAddrWidth      = 64,
  parameter int unsigned AxiDataWidth      = 128,
  parameter int unsigned AxiIdWidth        = 4,
  parameter int unsigned AxiUserWidth      = 1,
  parameter int unsigned MaxBurstBeats     = 256,
  // Narrow (single-beat) word size in bytes: 4 (original) or 8 (64-bit build).
  parameter int unsigned NarrowBytes       = 4
) (
  input  logic                         clk_i,
  input  logic                         rst_ni,

  // Complete streaming transfer descriptor.  Addresses and length must be
  // aligned to the AXI data width.
  input  logic                         stream_start_i,
  input  logic                         stream_abort_i,
  input  logic [AxiAddrWidth-1:0]      stream_src_addr_i,
  input  logic [AxiAddrWidth-1:0]      stream_dst_addr_i,
  input  logic [31:0]                  stream_length_i,
  output logic                         stream_busy_o,
  output logic                         stream_done_o,
  output logic                         stream_error_o,
  output logic                         stream_aborted_o,

  // Single-beat narrow read port.
  input  logic                         narrow_read_req_i,
  input  logic [AxiAddrWidth-1:0]      narrow_read_addr_i,
  output logic                         narrow_read_gnt_o,
  output logic                         narrow_read_rsp_valid_o,
  output logic [NarrowBytes*8-1:0]     narrow_read_data_o,
  output logic                         narrow_read_error_o,

  // Single-beat narrow write port.
  input  logic                         narrow_write_req_i,
  input  logic [AxiAddrWidth-1:0]      narrow_write_addr_i,
  input  logic [NarrowBytes*8-1:0]     narrow_write_data_i,
  input  logic [NarrowBytes-1:0]       narrow_write_be_i,
  output logic                         narrow_write_gnt_o,
  output logic                         narrow_write_rsp_valid_o,
  output logic                         narrow_write_error_o,

  AXI_BUS.Master                       axi_m,
  AXI_STREAM_BUS.Tx                    mm2s_axis,
  AXI_STREAM_BUS.Rx                    s2mm_axis
);

  localparam int unsigned AxiDataBytes = AxiDataWidth / 8;
  localparam int unsigned AxiBeatShift = $clog2(AxiDataBytes);
  // Narrow path: the NarrowBytes-byte word sits in one lane of the beat, selected by
  // the address bits above the word (one lane when the word fills the beat).
  localparam int unsigned NarrowBits   = NarrowBytes * 8;
  localparam int unsigned NarrowShift  = $clog2(NarrowBytes);
  localparam int unsigned NumLanes     = AxiDataBytes / NarrowBytes;
  localparam int unsigned LaneW        = (NumLanes > 1) ? $clog2(NumLanes) : 1;
  // (no parameter-width casts here: Vivado 2018.2 xsim sized `N'(x)` wrongly)
  function automatic logic [LaneW-1:0] lane_of(input logic [AxiAddrWidth-1:0] a);
    logic [AxiAddrWidth-1:0] t;
    t = a >> NarrowShift;
    return (NumLanes > 1) ? t[LaneW-1:0] : '0;
  endfunction
  localparam logic [8:0] MaxBurstBeatsValue = 9'(MaxBurstBeats);

  logic narrow_conflict;
  logic stream_select;

`ifdef DMA_STREAM
  // --------------------------------------------------------------------------
  // Streaming transfer scheduler
  // --------------------------------------------------------------------------

  typedef enum logic [1:0] {
    StreamIdle,
    StreamIssueBurst,
    StreamWaitBurst
  } stream_state_e;

  stream_state_e                 stream_state_q;
  logic [AxiAddrWidth-1:0]       stream_src_addr_q;
  logic [AxiAddrWidth-1:0]       stream_dst_addr_q;
  logic [31:0]                   stream_beats_left_q;
  logic [8:0]                    burst_beats_q;
  logic                          read_done_seen_q;
  logic                          write_done_seen_q;
  logic                          stream_error_q;
  logic                          stream_abort_q;

  logic [8:0] source_page_beats;
  logic [8:0] dest_page_beats;
  logic [8:0] burst_beats_calc;
  logic [31:0] burst_bytes_q;
  logic burst_is_last;
  logic burst_start;

  logic mm2s_busy;
  logic mm2s_done;
  logic mm2s_error;
  logic mm2s_ar_valid;
  logic mm2s_ar_ready;
  logic [AxiAddrWidth-1:0] mm2s_ar_addr;
  logic [7:0] mm2s_ar_len;
  logic mm2s_r_valid;
  logic mm2s_r_ready;

  logic s2mm_busy;
  logic s2mm_done;
  logic s2mm_error;
  logic s2mm_aw_valid;
  logic s2mm_aw_ready;
  logic [AxiAddrWidth-1:0] s2mm_aw_addr;
  logic [7:0] s2mm_aw_len;
  logic s2mm_w_valid;
  logic s2mm_w_ready;
  logic [AxiDataWidth-1:0] s2mm_w_data;
  logic [AxiDataBytes-1:0] s2mm_w_strb;
  logic s2mm_w_last;
  logic s2mm_b_valid;
  logic s2mm_b_ready;

  logic read_burst_complete;
  logic write_burst_complete;
  logic stream_start_accepted;
  logic descriptor_invalid;
  logic [AxiAddrWidth:0] stream_src_end;
  logic [AxiAddrWidth:0] stream_dst_end;

  always_comb begin
    // A 4 KiB page contains 256 16-byte beats.  The explicit zero-offset
    // cases preserve 256 in the 9-bit result instead of truncating it to zero.
    if (stream_src_addr_q[11:0] == 12'h000) begin
      source_page_beats = 9'd256;
    end else begin
      source_page_beats = 9'((13'h1000 - {1'b0, stream_src_addr_q[11:0]}) >>
                             AxiBeatShift);
    end

    if (stream_dst_addr_q[11:0] == 12'h000) begin
      dest_page_beats = 9'd256;
    end else begin
      dest_page_beats = 9'((13'h1000 - {1'b0, stream_dst_addr_q[11:0]}) >>
                           AxiBeatShift);
    end

    burst_beats_calc = MaxBurstBeatsValue;
    if (stream_beats_left_q < 32'(burst_beats_calc)) begin
      burst_beats_calc = stream_beats_left_q[8:0];
    end
    if (source_page_beats < burst_beats_calc) begin
      burst_beats_calc = source_page_beats;
    end
    if (dest_page_beats < burst_beats_calc) begin
      burst_beats_calc = dest_page_beats;
    end
  end

  assign burst_start          = (stream_state_q == StreamIssueBurst);
  assign burst_is_last        = (stream_beats_left_q == 32'(burst_beats_calc));
  assign burst_bytes_q        = 32'(burst_beats_q) << AxiBeatShift;
  assign read_burst_complete  = read_done_seen_q  || mm2s_done;
  assign write_burst_complete = write_done_seen_q || s2mm_done;
  assign stream_busy_o        = (stream_state_q != StreamIdle);

  assign stream_src_end = {1'b0, stream_src_addr_i} +
                          (AxiAddrWidth + 1)'(stream_length_i);
  assign stream_dst_end = {1'b0, stream_dst_addr_i} +
                          (AxiAddrWidth + 1)'(stream_length_i);

  assign descriptor_invalid = (stream_length_i == 32'd0) ||
                              (stream_length_i[AxiBeatShift-1:0] != '0) ||
                              (stream_src_addr_i[AxiBeatShift-1:0] != '0) ||
                              (stream_dst_addr_i[AxiBeatShift-1:0] != '0) ||
                              stream_src_end[AxiAddrWidth] ||
                              stream_dst_end[AxiAddrWidth] ||
                              (MaxBurstBeats == 0) || (MaxBurstBeats > 256) ||
                              (AxiDataWidth != 128);

  dma_axi_mm2s #(
    .AxiAddrWidth (AxiAddrWidth),
    .AxiDataWidth (AxiDataWidth),
    .AxiIdWidth   (AxiIdWidth)
  ) u_dma_axi_mm2s (
    .clk_i,
    .rst_ni,
    .start_i         (burst_start),
    .addr_i          (stream_src_addr_q),
    .beats_i         (burst_beats_calc),
    .transfer_last_i (burst_is_last),
    .busy_o          (mm2s_busy),
    .done_o          (mm2s_done),
    .error_o         (mm2s_error),
    .ar_valid_o      (mm2s_ar_valid),
    .ar_ready_i      (mm2s_ar_ready),
    .ar_addr_o       (mm2s_ar_addr),
    .ar_len_o        (mm2s_ar_len),
    .r_valid_i       (mm2s_r_valid),
    .r_ready_o       (mm2s_r_ready),
    .r_id_i          (axi_m.r_id),
    .r_data_i        (axi_m.r_data),
    .r_resp_i        (axi_m.r_resp),
    .r_last_i        (axi_m.r_last),
    .axis_m          (mm2s_axis)
  );

  dma_axi_s2mm #(
    .AxiAddrWidth (AxiAddrWidth),
    .AxiDataWidth (AxiDataWidth),
    .AxiIdWidth   (AxiIdWidth)
  ) u_dma_axi_s2mm (
    .clk_i,
    .rst_ni,
    .start_i         (burst_start),
    .addr_i          (stream_dst_addr_q),
    .beats_i         (burst_beats_calc),
    .transfer_last_i (burst_is_last),
    .busy_o          (s2mm_busy),
    .done_o          (s2mm_done),
    .error_o         (s2mm_error),
    .aw_valid_o      (s2mm_aw_valid),
    .aw_ready_i      (s2mm_aw_ready),
    .aw_addr_o       (s2mm_aw_addr),
    .aw_len_o        (s2mm_aw_len),
    .w_valid_o       (s2mm_w_valid),
    .w_ready_i       (s2mm_w_ready),
    .w_data_o        (s2mm_w_data),
    .w_strb_o        (s2mm_w_strb),
    .w_last_o        (s2mm_w_last),
    .b_valid_i       (s2mm_b_valid),
    .b_ready_o       (s2mm_b_ready),
    .b_id_i          (axi_m.b_id),
    .b_resp_i        (axi_m.b_resp),
    .axis_s          (s2mm_axis)
  );

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      stream_state_q      <= StreamIdle;
      stream_src_addr_q   <= '0;
      stream_dst_addr_q   <= '0;
      stream_beats_left_q <= '0;
      burst_beats_q       <= '0;
      read_done_seen_q    <= 1'b0;
      write_done_seen_q   <= 1'b0;
      stream_error_q      <= 1'b0;
      stream_abort_q      <= 1'b0;
      stream_done_o       <= 1'b0;
      stream_error_o      <= 1'b0;
      stream_aborted_o    <= 1'b0;
    end else begin
      stream_done_o    <= 1'b0;
      stream_error_o   <= 1'b0;
      stream_aborted_o <= 1'b0;

      if (stream_busy_o && stream_abort_i) begin
        stream_abort_q <= 1'b1;
      end

      unique case (stream_state_q)
        StreamIdle: begin
          if (stream_start_i) begin
            if (descriptor_invalid || narrow_conflict) begin
              stream_done_o    <= 1'b1;
              stream_error_o   <= 1'b1;
              stream_aborted_o <= stream_abort_i;
            end else begin
              stream_src_addr_q   <= stream_src_addr_i;
              stream_dst_addr_q   <= stream_dst_addr_i;
              stream_beats_left_q <= stream_length_i >> AxiBeatShift;
              stream_error_q      <= 1'b0;
              stream_abort_q      <= stream_abort_i;
              stream_state_q      <= StreamIssueBurst;
            end
          end
        end

        StreamIssueBurst: begin
          burst_beats_q     <= burst_beats_calc;
          read_done_seen_q  <= 1'b0;
          write_done_seen_q <= 1'b0;
          stream_state_q    <= StreamWaitBurst;
        end

        StreamWaitBurst: begin
          if (mm2s_done) begin
            read_done_seen_q <= 1'b1;
          end
          if (s2mm_done) begin
            write_done_seen_q <= 1'b1;
          end
          if (mm2s_error || s2mm_error) begin
            stream_error_q <= 1'b1;
          end

          if (read_burst_complete && write_burst_complete) begin
            if (stream_beats_left_q == 32'(burst_beats_q)) begin
              stream_done_o    <= 1'b1;
              stream_error_o   <= stream_error_q || mm2s_error || s2mm_error;
              stream_aborted_o <= stream_abort_q || stream_abort_i;
              stream_state_q   <= StreamIdle;
            end else begin
              stream_src_addr_q   <= stream_src_addr_q + AxiAddrWidth'(burst_bytes_q);
              stream_dst_addr_q   <= stream_dst_addr_q + AxiAddrWidth'(burst_bytes_q);
              stream_beats_left_q <= stream_beats_left_q - 32'(burst_beats_q);
              stream_state_q      <= StreamIssueBurst;
            end
          end
        end

        default: begin
          stream_state_q <= StreamIdle;
          stream_error_q <= 1'b1;
        end
      endcase
    end
  end

  // A valid stream descriptor takes ownership immediately, preventing a
  // narrow request from being accepted in the same cycle.  An invalid
  // descriptor or a descriptor presented while a narrow transaction is
  // already active does not steal the bus; the active AXI transaction can
  // therefore retire cleanly while the stream request reports an error.
  assign stream_start_accepted = stream_start_i && !descriptor_invalid && !narrow_conflict;
  assign stream_select         = stream_busy_o || stream_start_accepted;
`else
  // ---- stream mode compiled out ----
  // The narrow path owns the AXI port permanently. A stream start cannot happen
  // (dma.sv rejects TRANSFER_WIDTH = 3 at GO); if one ever did, it completes at
  // once with an error instead of hanging.
  assign stream_select = 1'b0;
  assign stream_busy_o = 1'b0;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      stream_done_o    <= 1'b0;
      stream_error_o   <= 1'b0;
      stream_aborted_o <= 1'b0;
    end else begin
      stream_done_o    <= stream_start_i;
      stream_error_o   <= stream_start_i;
      stream_aborted_o <= stream_start_i & stream_abort_i;
    end
  end
  // stream ports: MM2S never sends, S2MM never accepts
  assign mm2s_axis.tvalid = 1'b0;
  assign mm2s_axis.tdata  = '0;
  assign mm2s_axis.tstrb  = '0;
  assign mm2s_axis.tkeep  = '0;
  assign mm2s_axis.tlast  = 1'b0;
  assign mm2s_axis.tid    = '0;
  assign mm2s_axis.tdest  = '0;
  assign mm2s_axis.tuser  = '0;
  assign s2mm_axis.tready = 1'b0;
`endif

  // --------------------------------------------------------------------------
  // Narrow single-beat narrow path
  // --------------------------------------------------------------------------

  logic narrow_path_busy;

  typedef enum logic [1:0] {
    NarrowReadIdle,
    NarrowReadSend,
    NarrowReadResponse
  } narrow_read_state_e;

  typedef enum logic [1:0] {
    NarrowWriteIdle,
    NarrowWriteSend,
    NarrowWriteResponse
  } narrow_write_state_e;

  narrow_read_state_e  narrow_read_state_q;
  narrow_write_state_e narrow_write_state_q;

  assign narrow_path_busy = (narrow_read_state_q != NarrowReadIdle) ||
                            (narrow_write_state_q != NarrowWriteIdle);
  assign narrow_conflict  = narrow_path_busy || narrow_read_req_i || narrow_write_req_i;

  logic [LaneW-1:0] narrow_read_lane_q;
  logic [AxiAddrWidth-1:0] narrow_read_addr_q;
  logic [AxiAddrWidth-1:0] narrow_write_addr_q;
  logic [NarrowBits-1:0]  narrow_write_data_q;
  logic [NarrowBytes-1:0] narrow_write_be_q;
  logic narrow_aw_pending_q;
  logic narrow_w_pending_q;

  logic narrow_ar_valid;
  logic narrow_ar_ready;
  logic narrow_r_valid;
  logic narrow_r_ready;
  logic narrow_aw_valid;
  logic narrow_aw_ready;
  logic narrow_w_valid;
  logic narrow_w_ready;
  logic narrow_b_valid;
  logic narrow_b_ready;
  logic narrow_aw_handshake;
  logic narrow_w_handshake;
  logic [AxiDataWidth-1:0] narrow_w_data;
  logic [AxiDataBytes-1:0] narrow_w_strb;

  // Capture the request before presenting it to AXI. Once ARVALID is asserted,
  // neither withdrawing the request nor changing its address can cancel it.
  assign narrow_ar_valid = (narrow_read_state_q == NarrowReadSend);
  assign narrow_r_ready  = (narrow_read_state_q == NarrowReadResponse);
  assign narrow_read_gnt_o = narrow_ar_valid && narrow_ar_ready;

  assign narrow_aw_valid = (narrow_write_state_q == NarrowWriteSend) && narrow_aw_pending_q;
  assign narrow_w_valid  = (narrow_write_state_q == NarrowWriteSend) && narrow_w_pending_q;
  assign narrow_b_ready  = (narrow_write_state_q == NarrowWriteResponse);
  assign narrow_aw_handshake = narrow_aw_valid && narrow_aw_ready;
  assign narrow_w_handshake  = narrow_w_valid && narrow_w_ready;

  always_comb begin
    narrow_w_data = '0;
    narrow_w_strb = '0;
    narrow_w_data[lane_of(narrow_write_addr_q) * NarrowBits  +: NarrowBits]  = narrow_write_data_q;
    narrow_w_strb[lane_of(narrow_write_addr_q) * NarrowBytes +: NarrowBytes] = narrow_write_be_q;
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      narrow_read_state_q       <= NarrowReadIdle;
      narrow_read_lane_q        <= '0;
      narrow_read_addr_q        <= '0;
      narrow_read_rsp_valid_o   <= 1'b0;
      narrow_read_data_o        <= '0;
      narrow_read_error_o       <= 1'b0;
    end else begin
      narrow_read_rsp_valid_o <= 1'b0;
      narrow_read_error_o     <= 1'b0;

      unique case (narrow_read_state_q)
        NarrowReadIdle: begin
          if (narrow_read_req_i && !stream_select) begin
            narrow_read_addr_q  <= narrow_read_addr_i;
            narrow_read_lane_q  <= lane_of(narrow_read_addr_i);
            narrow_read_state_q <= NarrowReadSend;
          end
        end

        NarrowReadSend: begin
          if (narrow_read_gnt_o) begin
            narrow_read_state_q <= NarrowReadResponse;
          end
        end

        NarrowReadResponse: begin
          if (narrow_r_valid && narrow_r_ready) begin
            narrow_read_rsp_valid_o <= 1'b1;
            narrow_read_data_o <= axi_m.r_data[narrow_read_lane_q * NarrowBits +: NarrowBits];
            narrow_read_error_o <= (axi_m.r_resp != axi_pkg::RESP_OKAY) ||
                                   (axi_m.r_id != '0) || !axi_m.r_last;
            narrow_read_state_q <= NarrowReadIdle;
          end
        end

        default: narrow_read_state_q <= NarrowReadIdle;
      endcase
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      narrow_write_state_q       <= NarrowWriteIdle;
      narrow_write_addr_q        <= '0;
      narrow_write_data_q        <= '0;
      narrow_write_be_q          <= '0;
      narrow_aw_pending_q        <= 1'b0;
      narrow_w_pending_q         <= 1'b0;
      narrow_write_gnt_o         <= 1'b0;
      narrow_write_rsp_valid_o   <= 1'b0;
      narrow_write_error_o       <= 1'b0;
    end else begin
      narrow_write_gnt_o       <= 1'b0;
      narrow_write_rsp_valid_o <= 1'b0;
      narrow_write_error_o     <= 1'b0;

      unique case (narrow_write_state_q)
        NarrowWriteIdle: begin
          if (narrow_write_req_i && !stream_select) begin
            narrow_write_addr_q  <= narrow_write_addr_i;
            narrow_write_data_q  <= narrow_write_data_i;
            narrow_write_be_q    <= narrow_write_be_i;
            narrow_aw_pending_q  <= 1'b1;
            narrow_w_pending_q   <= 1'b1;
            narrow_write_state_q <= NarrowWriteSend;
          end
        end

        NarrowWriteSend: begin
          if (narrow_aw_handshake) begin
            narrow_aw_pending_q <= 1'b0;
          end
          if (narrow_w_handshake) begin
            narrow_w_pending_q <= 1'b0;
          end

          if ((!narrow_aw_pending_q || narrow_aw_handshake) &&
              (!narrow_w_pending_q  || narrow_w_handshake)) begin
            narrow_write_gnt_o   <= 1'b1;
            narrow_write_state_q <= NarrowWriteResponse;
          end
        end

        NarrowWriteResponse: begin
          if (narrow_b_valid && narrow_b_ready) begin
            narrow_write_rsp_valid_o <= 1'b1;
            narrow_write_error_o <= (axi_m.b_resp != axi_pkg::RESP_OKAY) ||
                                    (axi_m.b_id != '0);
            narrow_write_state_q <= NarrowWriteIdle;
          end
        end

        default: narrow_write_state_q <= NarrowWriteIdle;
      endcase
    end
  end

  // --------------------------------------------------------------------------
  // AXI4 channel ownership and payloads
  // --------------------------------------------------------------------------

  always_comb begin
    axi_m.aw_id     = '0;
    axi_m.aw_addr   = narrow_write_addr_q;
    axi_m.aw_len    = 8'd0;
    axi_m.aw_size   = axi_pkg::size_t'(NarrowShift); // one NarrowBytes-byte narrow access
    axi_m.aw_burst  = axi_pkg::BURST_INCR;
    axi_m.aw_lock   = 1'b0;
    axi_m.aw_cache  = axi_pkg::CACHE_MODIFIABLE | axi_pkg::CACHE_BUFFERABLE;
    axi_m.aw_prot   = 3'b000;
    axi_m.aw_qos    = '0;
    axi_m.aw_region = '0;
    axi_m.aw_atop   = '0;
    axi_m.aw_user   = '0;
    axi_m.aw_valid  = narrow_aw_valid;
    narrow_aw_ready = !stream_select && axi_m.aw_ready;
`ifdef DMA_STREAM
    s2mm_aw_ready   = 1'b0;
`endif

    axi_m.w_data    = narrow_w_data;
    axi_m.w_strb    = narrow_w_strb;
    axi_m.w_last    = 1'b1;
    axi_m.w_user    = '0;
    axi_m.w_valid   = narrow_w_valid;
    narrow_w_ready  = !stream_select && axi_m.w_ready;
`ifdef DMA_STREAM
    s2mm_w_ready    = 1'b0;
`endif

    axi_m.b_ready   = narrow_b_ready;
    narrow_b_valid  = !stream_select && axi_m.b_valid;
`ifdef DMA_STREAM
    s2mm_b_valid    = 1'b0;
`endif

    axi_m.ar_id     = '0;
    axi_m.ar_addr   = narrow_read_addr_q;
    axi_m.ar_len    = 8'd0;
    axi_m.ar_size   = axi_pkg::size_t'(NarrowShift); // one NarrowBytes-byte narrow access
    axi_m.ar_burst  = axi_pkg::BURST_INCR;
    axi_m.ar_lock   = 1'b0;
    axi_m.ar_cache  = axi_pkg::CACHE_MODIFIABLE | axi_pkg::CACHE_BUFFERABLE;
    axi_m.ar_prot   = 3'b000;
    axi_m.ar_qos    = '0;
    axi_m.ar_region = '0;
    axi_m.ar_user   = '0;
    axi_m.ar_valid  = narrow_ar_valid;
    narrow_ar_ready = !stream_select && axi_m.ar_ready;
`ifdef DMA_STREAM
    mm2s_ar_ready   = 1'b0;
`endif

    axi_m.r_ready   = narrow_r_ready;
    narrow_r_valid  = !stream_select && axi_m.r_valid;
`ifdef DMA_STREAM
    mm2s_r_valid    = 1'b0;
`endif

`ifdef DMA_STREAM
    if (stream_select) begin
      axi_m.aw_addr   = s2mm_aw_addr;
      axi_m.aw_len    = s2mm_aw_len;
      axi_m.aw_size   = axi_pkg::size_t'(AxiBeatShift);
      axi_m.aw_valid  = s2mm_aw_valid;
      s2mm_aw_ready   = axi_m.aw_ready;

      axi_m.w_data    = s2mm_w_data;
      axi_m.w_strb    = s2mm_w_strb;
      axi_m.w_last    = s2mm_w_last;
      axi_m.w_valid   = s2mm_w_valid;
      s2mm_w_ready    = axi_m.w_ready;

      axi_m.b_ready   = s2mm_b_ready;
      s2mm_b_valid    = axi_m.b_valid;

      axi_m.ar_addr   = mm2s_ar_addr;
      axi_m.ar_len    = mm2s_ar_len;
      axi_m.ar_size   = axi_pkg::size_t'(AxiBeatShift);
      axi_m.ar_valid  = mm2s_ar_valid;
      mm2s_ar_ready   = axi_m.ar_ready;

      axi_m.r_ready   = mm2s_r_ready;
      mm2s_r_valid    = axi_m.r_valid;
    end
`endif
  end

  logic unused_signals;
  assign unused_signals = ^{AxiUserWidth,
`ifdef DMA_STREAM
                            mm2s_busy,
                            s2mm_busy,
`else
                            narrow_conflict,
                            stream_abort_i,
                            stream_src_addr_i,
                            stream_dst_addr_i,
                            stream_length_i,
                            mm2s_axis.tready,
                            s2mm_axis.tvalid,
`endif
                            axi_m.b_user,
                            axi_m.r_user};

endmodule
