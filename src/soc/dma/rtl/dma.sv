// Copyright lowRISC contributors (OpenTitan project).
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

`include "prim_assert.sv"

module dma
  import dma_pkg::*;
  import dma_reg_pkg::*;
#(
  parameter logic [NumAlerts-1:0]           AlertAsyncOn              = {NumAlerts{1'b1}},
  // Number of cycles of differential skew to be tolerated on the alert signal
  parameter int unsigned                    AlertSkewCycles           = 1,
  parameter int unsigned                    AxiAddrWidth              = DMA_AXI_ADDR_WIDTH,
  parameter int unsigned                    AxiDataWidth              = DMA_AXI_DATA_WIDTH,
  parameter int unsigned                    AxiIdWidth                = DMA_AXI_ID_WIDTH,
  parameter int unsigned                    AxiUserWidth              = DMA_AXI_USER_WIDTH,
  parameter int unsigned                    AxiMaxBurstBeats          = DMA_AXI_MAX_BURST_BEATS,
  parameter bit                             EnableRacl                = 1'b0,
  parameter bit                             RaclErrorRsp              = EnableRacl,
  parameter top_racl_pkg::racl_policy_sel_t RaclPolicySelVec[NumRegs] = '{NumRegs{0}}
) (
  input logic                                       clk_i,
  input logic                                       rst_ni,
  // DMA interrupts
  output  logic                                     intr_dma_done_o,
  output  logic                                     intr_dma_chunk_done_o,
  output  logic                                     intr_dma_error_o,
  // Alerts
  input  prim_alert_pkg::alert_rx_t [NumAlerts-1:0] alert_rx_i,
  output prim_alert_pkg::alert_tx_t [NumAlerts-1:0] alert_tx_o,
  // RACL interface
  input  top_racl_pkg::racl_policy_vec_t            racl_policies_i,
  input  top_racl_pkg::racl_role_t                  racl_role_i,
  input  top_racl_pkg::ctn_uid_t                    racl_container_uid_i,
  output top_racl_pkg::racl_error_log_t             racl_error_o,
  // AXI4-Lite device/control port (PULP AXI_LITE interface)
  AXI_LITE.Slave                                    axi_lite_s,
  // AXI4 system-memory master port (PULP AXI_BUS interface)
  AXI_BUS.Master                                    axi_m,
  // MM2S output towards the crypto pipeline and S2MM return from it
  AXI_STREAM_BUS.Tx                                 mm2s_axis,
  AXI_STREAM_BUS.Rx                                 s2mm_axis
);
  import prim_mubi_pkg::*;

  dma_reg2hw_t reg2hw;
  dma_hw2reg_t hw2reg;

  localparam int unsigned TRANSFER_BYTES_WIDTH    = $bits(reg2hw.total_data_size.q);
  // Narrow copy engine width: 8 bytes (64-bit word) without DMA_STREAM, 4 with it.
  localparam int unsigned NB  = DMA_NARROW_BYTES;
  localparam int unsigned NW  = NB * 8;
  localparam int unsigned NBS = $clog2(NB);

  // AXI4 narrow-transfer requests used for 1/2/4-byte system-memory accesses.
  logic                       dma_axi_narrow_write, dma_axi_narrow_read;

  // AXI4 single-beat narrow path intentionally retained for 1/2/4-byte transfers.
  logic                       axi_narrow_read_gnt, axi_narrow_read_rsp_valid;
  logic [NW-1:0]              axi_narrow_read_data;
  logic                       axi_narrow_read_error;
  logic                       axi_narrow_write_gnt, axi_narrow_write_rsp_valid;
  logic                       axi_narrow_write_error;

  // Burst MM2S/S2MM path used for native 128-bit crypto-stream transfers.
  logic                       axi_stream_start;
  logic                       axi_stream_busy;
  logic                       axi_stream_done;
  logic                       axi_stream_error;
  logic                       axi_stream_aborted;

  logic                       capture_return_data;
  logic [NW-1:0]              read_return_data_q, read_return_data_d, dma_rsp_data;
  logic [AxiAddrWidth-1:0]    new_src_addr, new_dst_addr;

  logic dma_state_error;
  // SEC_CM: FSM.SPARSE
  dma_ctrl_state_e ctrl_state_q, ctrl_state_d;
  logic set_error_code, clear_go, clear_status, chunk_done;

  // STATUS.error one cycle ago: ERROR_CODE is cleared on its falling edge (software W1C).
  logic status_error_q;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) status_error_q <= 1'b0;
    else         status_error_q <= reg2hw.status.error.q;
  end

  logic [DmaErrLast-1:0] next_error;

  // Read request grant
  logic read_gnt;
  // Read response
  logic read_rsp_valid;
  // Read error occurred
  //   (Note: in use `read_rsp_error` must be qualified with `read_rsp_valid`)
  logic read_rsp_error;

  // Write request grant
  logic write_gnt;
  // Write response
  logic write_rsp_valid;
  // Write error occurred
  //   (Note: in use `write_rsp_error` must be qualified with `write_rsp_valid`)
  logic write_rsp_error;

  logic cfg_abort_en;
  assign cfg_abort_en = reg2hw.control.abort.q;

  logic [TRANSFER_BYTES_WIDTH-1:0] remaining_bytes;
  logic [AxiAddrWidth-1:0] src_addr_q, src_addr_d;
  logic [AxiAddrWidth-1:0] dst_addr_q, dst_addr_d;
  logic [NB-1:0] req_src_be_q, req_src_be_d;
  logic [NB-1:0] req_dst_be_q, req_dst_be_d;
  logic abort_pending_q, abort_pending, abort_complete;
  logic transfer_done;
  assign abort_pending = abort_pending_q || cfg_abort_en;

  // Software may change CONTROL while AXI is stalled. Remember an abort until
  // all traffic owned by the controller has retired, even if software clears it.
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      abort_pending_q <= 1'b0;
    end else if (abort_complete) begin
      abort_pending_q <= 1'b0;
    end else if (cfg_abort_en) begin
      abort_pending_q <= 1'b1;
    end
  end

  // Use a single ungated clock for the controller and all AXI protocol engines.
  // This avoids protocol-visible clock skew between the DMA controller and the AXI slave.

  logic reg_intg_error;
  // Register-file write-enable fault detection remains active. AXI4-Lite bus
  // integrity, if required, must be supplied by the SoC interconnect.
  // SEC_CM: RANGE.CONFIG.REGWEN_MUBI
  dma_reg_top #(
    .EnableRacl       ( EnableRacl       ),
    .RaclErrorRsp     ( RaclErrorRsp     ),
    .RaclPolicySelVec ( RaclPolicySelVec )
  ) u_dma_reg (
    .clk_i,
    .rst_ni,
    .axi_lite_s,
    .reg2hw,
    .hw2reg,
    .racl_policies_i,
    .racl_role_i,
    .racl_ctn_uid_i (racl_container_uid_i),
    .racl_error_o,
    .intg_err_o( reg_intg_error )
  );

  // AXI4 memory data plane.  The burst path moves native 128-bit beats through
  // the external stream pair; the narrow path intentionally provides 1/2/4-byte
  // transfers without entering the external crypto stream.
  dma_axi_datapath #(
    .AxiAddrWidth  ( AxiAddrWidth     ),
    .AxiDataWidth  ( AxiDataWidth     ),
    .AxiIdWidth    ( AxiIdWidth       ),
    .AxiUserWidth  ( AxiUserWidth     ),
    .MaxBurstBeats ( AxiMaxBurstBeats ),
    .NarrowBytes   ( NB               )
  ) u_dma_axi_datapath (
    .clk_i                    ( clk_i                     ),
    .rst_ni                   ( rst_ni                    ),
    .stream_start_i           ( axi_stream_start          ),
    .stream_abort_i           ( abort_pending             ),
    .stream_src_addr_i        ( src_addr_q                ),
    .stream_dst_addr_i        ( dst_addr_q                ),
    .stream_length_i          ( remaining_bytes           ),
    .stream_busy_o            ( axi_stream_busy           ),
    .stream_done_o            ( axi_stream_done           ),
    .stream_error_o           ( axi_stream_error          ),
    .stream_aborted_o         ( axi_stream_aborted        ),
    .narrow_read_req_i        ( dma_axi_narrow_read       ),
    .narrow_read_addr_i       ( (src_addr_q >> NBS) << NBS ),   // aligned to the narrow word
    .narrow_read_gnt_o        ( axi_narrow_read_gnt        ),
    .narrow_read_rsp_valid_o  ( axi_narrow_read_rsp_valid  ),
    .narrow_read_data_o       ( axi_narrow_read_data       ),
    .narrow_read_error_o      ( axi_narrow_read_error      ),
    .narrow_write_req_i       ( dma_axi_narrow_write      ),
    .narrow_write_addr_i      ( (dst_addr_q >> NBS) << NBS ),
    .narrow_write_data_i      ( read_return_data_q         ),
    .narrow_write_be_i        ( req_dst_be_q               ),
    .narrow_write_gnt_o       ( axi_narrow_write_gnt       ),
    .narrow_write_rsp_valid_o ( axi_narrow_write_rsp_valid ),
    .narrow_write_error_o     ( axi_narrow_write_error     ),
    .axi_m,
    .mm2s_axis,
    .s2mm_axis
  );

  // Alerts
  logic [NumAlerts-1:0] alert_test, alerts;
  assign alert_test = {reg2hw.alert_test.q & reg2hw.alert_test.qe};
  assign alerts[0]  = reg_intg_error || dma_state_error;

  for (genvar i = 0; i < NumAlerts; i++) begin : gen_alert_tx
    prim_alert_sender #(
      .AsyncOn(AlertAsyncOn[i]),
      .SkewCycles(AlertSkewCycles),
      .IsFatal(1'b1)
    ) u_prim_alert_sender (
      .clk_i,
      .rst_ni,
      .alert_test_i (alert_test[i]),
      .alert_req_i  (alerts[i]),
      .alert_ack_o  (),
      .alert_state_o(),
      .alert_rx_i   (alert_rx_i[i]),
      .alert_tx_o   (alert_tx_o[i])
    );
  end

  // OpenTitan Host/CTN TileLink ports were removed for the crypto-engine
  // integration. All payload memory traffic now uses the AXI4 system port.
  // Firmware starts transfers through AXI4-Lite; the original LSIO hardware
  // trigger / interrupt-clear path is intentionally not part of this integration.

  // During the active DMA operation, most of the DMA registers are locked with a hardware-
  // controlled REGWEN. However, this mechanism is not possible for all registers. For example,
  // some registers already have a different REGWEN attached (range locking) or the CONTROL
  // register, which needs to be partly writable. To lock those registers, we capture their value
  // during the start of the operation and, later on, only use the captured value in the state
  // machine. The captured state is stored in control_q.
  control_state_t control_d, control_q;
  logic           capture_state;

  // Fiddle out control bits into captured state
  always_comb begin
    control_d.opcode                     = opcode_e'(reg2hw.control.opcode.q);
  end

  prim_flop_en #(
    .Width($bits(control_state_t))
  ) u_opcode (
    .clk_i  ( clk_i         ),
    .rst_ni ( rst_ni        ),
    .en_i   ( capture_state ),
    .d_i    ( control_d     ),
    .q_o    ( control_q     )
  );

  `PRIM_FLOP_SPARSE_FSM(aff_ctrl_state_q, ctrl_state_d, ctrl_state_q, dma_ctrl_state_e, DmaIdle,
                        clk_i, rst_ni)

  logic [TRANSFER_BYTES_WIDTH-1:0] transfer_byte_q, transfer_byte_d;
  logic [TRANSFER_BYTES_WIDTH-1:0] transfer_remaining_bytes;
  logic [TRANSFER_BYTES_WIDTH-1:0] chunk_remaining_bytes;
  logic [TRANSFER_BYTES_WIDTH-1:0] narrow_bytes_this_txn;
  logic                            capture_transfer_byte;
  prim_flop_en #(
    .Width(TRANSFER_BYTES_WIDTH)
  ) aff_transfer_byte (
    .clk_i  ( clk_i                 ),
    .rst_ni ( rst_ni                ),
    .en_i   ( capture_transfer_byte ),
    .d_i    ( transfer_byte_d       ),
    .q_o    ( transfer_byte_q       )
  );

  logic [TRANSFER_BYTES_WIDTH-1:0] chunk_byte_q, chunk_byte_d;
  logic                            capture_chunk_byte;
  prim_flop_en #(
    .Width(TRANSFER_BYTES_WIDTH)
  ) aff_chunk_byte (
    .clk_i  ( clk_i              ),
    .rst_ni ( rst_ni             ),
    .en_i   ( capture_chunk_byte ),
    .d_i    ( chunk_byte_d       ),
    .q_o    ( chunk_byte_q       )
  );

  logic       capture_transfer_width;
  logic [4:0] transfer_width_q, transfer_width_d;
  prim_flop_en #(
    .Width(5)
  ) aff_transfer_width (
    .clk_i ( clk_i                  ),
    .rst_ni( rst_ni                 ),
    .en_i  ( capture_transfer_width ),
    .d_i   ( transfer_width_d       ),
    .q_o   ( transfer_width_q       )
  );

  logic                      capture_addr;
  prim_flop_en #(
    .Width(AxiAddrWidth)
  ) aff_src_addr (
    .clk_i ( clk_i        ),
    .rst_ni( rst_ni       ),
    .en_i  ( capture_addr ),
    .d_i   ( src_addr_d   ),
    .q_o   ( src_addr_q   )
  );

  prim_flop_en #(
    .Width(AxiAddrWidth)
  ) aff_dst_addr (
    .clk_i ( clk_i        ),
    .rst_ni( rst_ni       ),
    .en_i  ( capture_addr ),
    .d_i   ( dst_addr_d   ),
    .q_o   ( dst_addr_q   )
  );

  logic                       capture_be;
  prim_flop_en #(
    .Width(NB)
  ) aff_req_src_be (
    .clk_i ( clk_i        ),
    .rst_ni( rst_ni       ),
    .en_i  ( capture_be   ),
    .d_i   ( req_src_be_d ),
    .q_o   ( req_src_be_q )
  );

  prim_flop_en #(
    .Width(NB)
  ) aff_req_dst_be (
    .clk_i ( clk_i        ),
    .rst_ni( rst_ni       ),
    .en_i  ( capture_be   ),
    .d_i   ( req_dst_be_d ),
    .q_o   ( req_dst_be_q )
  );

  // Dedicated inline SHA-2 hardware was intentionally removed from the DMA.
  // Transform accelerators (AES/Camellia/ASCON-style data paths) can sit between
  // MM2S and S2MM. Hash-only accelerators such as HMAC/KMAC need a future
  // source-only MM2S mode because they consume a message without returning one
  // output beat for every input beat. This avoids duplicating SHA-2 hardware in
  // the DMA while keeping the ownership boundary clean.

  // The crypto-engine DMA has one payload address space: the AXI4 system map.
  // The legacy OpenTitan ADDR_SPACE_ID CSR remains in the generated register
  // block for compatibility but is intentionally ignored by this RTL profile.

  always_comb begin
    dma_axi_narrow_write = (ctrl_state_q == DmaSendWrite);
    dma_axi_narrow_read  = (ctrl_state_q == DmaSendRead);
  end

  // All 1/2/4-byte accesses use the AXI4 narrow path.
  assign write_gnt       = axi_narrow_write_gnt;
  assign write_rsp_valid = axi_narrow_write_rsp_valid;
  assign write_rsp_error = axi_narrow_write_error;
  assign read_gnt        = axi_narrow_read_gnt;
  assign read_rsp_valid  = axi_narrow_read_rsp_valid;
  assign read_rsp_error  = axi_narrow_read_error;

  always_comb begin
    ctrl_state_d = ctrl_state_q;

    capture_transfer_byte  = 1'b0;
    transfer_byte_d        = transfer_byte_q;
    capture_chunk_byte     = 1'b0;
    chunk_byte_d           = chunk_byte_q;
    capture_transfer_width = 1'b0;
    transfer_width_d       = '0;
    capture_return_data    = 1'b0;
    capture_state          = 1'b0;

    next_error   = '0;
    capture_addr = 1'b0;
    src_addr_d   = '0;
    dst_addr_d   = '0;

    capture_be   = '0;
    req_src_be_d = '0;
    req_dst_be_d = '0;

    clear_go       = 1'b0;
    chunk_done     = 1'b0;
    abort_complete = 1'b0;
    transfer_done  = 1'b0;
    axi_stream_start = 1'b0;

    dma_state_error = 1'b0;

    // These states have not presented AXI traffic, or have already retired it.
    // Once a narrow request is being sent, finish its address/data/response
    // handshakes. A stream operation drains the whole current crypto packet.
    if (abort_pending &&
        (ctrl_state_q inside {DmaIdle, DmaAddrSetup, DmaStreamStart, DmaError})) begin
      ctrl_state_d = DmaIdle;
      clear_go     = 1'b1;
      abort_complete = 1'b1;
    end else begin
      unique case (ctrl_state_q)
        DmaIdle: begin
          chunk_byte_d       = '0;
          capture_chunk_byte = 1'b1;

          // Wait for `go` bit to be set to proceed with data movement
          if (reg2hw.control.go.q || reg2hw.status.busy.q) begin
            // Clear the transferred bytes only on the very first iteration
            if (reg2hw.control.initial_transfer.q && !reg2hw.status.busy.q) begin
              transfer_byte_d       = '0;
              capture_transfer_byte = 1'b1;
              // Capture unlocked state when starting the transfer.
              capture_state = 1'b1;
            end
            // Firmware-controlled transfer start.
            ctrl_state_d = DmaAddrSetup;
          end
        end

        DmaAddrSetup: begin
          capture_transfer_width = 1'b1;
          capture_addr           = 1'b1;
          capture_be             = 1'b1;

          // Convert the `transfer_width` encoding to bytes per transaction
          unique case (reg2hw.transfer_width.q)
            DmaXfer1BperTxn:  transfer_width_d = 5'b0_0001; // 1 byte
            DmaXfer2BperTxn:  transfer_width_d = 5'b0_0010; // 2 bytes
            DmaXfer4BperTxn:  transfer_width_d = 5'b0_0100; // 4 bytes
`ifdef DMA_STREAM
            DmaXfer16BperTxn: transfer_width_d = 5'b1_0000; // one 128-bit crypto-stream beat
`else
            DmaXfer8BperTxn:  transfer_width_d = 5'b0_1000; // 8 bytes (64-bit narrow word)
`endif
            default: next_error[DmaSizeErr] = 1'b1;
          endcase

          // Use start address on first byte of transaction
          if ((transfer_byte_q == '0) ||
              // or when in the fixed address mode
              reg2hw.src_config.increment.q == AddrNoIncrement ||
              // or when transferring the first byte of a chunk and in wrapped increment mode
              (chunk_byte_q == '0 && reg2hw.src_config.wrap.q == AddrWrapChunk)) begin
            src_addr_d = {reg2hw.src_addr_hi.q, reg2hw.src_addr_lo.q};
          end else begin
            // Advance from the previous transaction within this chunk
            src_addr_d = src_addr_q + AxiAddrWidth'(transfer_width_d);
          end

          // Native AXI streaming moves a complete chunk rather than one narrow
          // transaction.  Derive each chunk address directly from the original
          // descriptor and global byte count so multi-chunk transfers do not
          // accumulate a one-beat offset.
`ifdef DMA_STREAM
          if (reg2hw.transfer_width.q == DmaXfer16BperTxn) begin
            src_addr_d = {reg2hw.src_addr_hi.q, reg2hw.src_addr_lo.q} +
                         AxiAddrWidth'(transfer_byte_q);
          end
`endif

          // Use start address on first byte of transaction
          if ((transfer_byte_q == '0) ||
              // or when in the fixed address mode
              reg2hw.dst_config.increment.q == AddrNoIncrement ||
              // or when transferring the first byte of a chunk and in wrapped increment mode
              (chunk_byte_q == '0 && reg2hw.dst_config.wrap.q == AddrWrapChunk)) begin
            dst_addr_d = {reg2hw.dst_addr_hi.q, reg2hw.dst_addr_lo.q};
          end else begin
            // Advance from the previous transaction within this chunk
            dst_addr_d = dst_addr_q + AxiAddrWidth'(transfer_width_d);
          end

`ifdef DMA_STREAM
          if (reg2hw.transfer_width.q == DmaXfer16BperTxn) begin
            dst_addr_d = {reg2hw.dst_addr_hi.q, reg2hw.dst_addr_lo.q} +
                         AxiAddrWidth'(transfer_byte_q);
          end
`endif

`ifdef DMA_STREAM
          unique case (transfer_width_d)
            5'b0_0001: begin
              req_dst_be_d = 4'b0001 << dst_addr_d[1:0];
              req_src_be_d = 4'b0001 << src_addr_d[1:0];
            end
            5'b0_0010: begin
              if (remaining_bytes >= TRANSFER_BYTES_WIDTH'(transfer_width_d)) begin
                req_dst_be_d = 4'b0011 << dst_addr_d[1:0];
                req_src_be_d = 4'b0011 << src_addr_d[1:0];
              end else begin
                req_dst_be_d = 4'b0001 << dst_addr_d[1:0];
                req_src_be_d = 4'b0001 << src_addr_d[1:0];
              end
            end
            5'b0_0100: begin
              if (remaining_bytes >= TRANSFER_BYTES_WIDTH'(transfer_width_d)) begin
                req_dst_be_d = 4'b1111;
              end else begin
                unique case (remaining_bytes)
                  TRANSFER_BYTES_WIDTH'('h1): req_dst_be_d = 4'b0001;
                  TRANSFER_BYTES_WIDTH'('h2): req_dst_be_d = 4'b0011;
                  TRANSFER_BYTES_WIDTH'('h3): req_dst_be_d = 4'b0111;
                  default:                    req_dst_be_d = 4'b1111;
                endcase
              end

              req_src_be_d = req_dst_be_d;  // in the case of 4B src should always = dst
            end
            default: begin
              req_dst_be_d = 4'b0000;
              req_src_be_d = 4'b0000;
            end
          endcase
`else
          // Generic narrow word (NB bytes): this transaction moves n = min(width, remaining)
          // bytes (a 1..width-1 byte tail on the final transaction). The enables are n low
          // bytes shifted to each address's offset inside the NB-byte word; the addresses
          // are aligned to the width (checked below), so the n bytes never cross the word.
          begin
            logic [NB-1:0] n_mask;
            n_mask = '0;
            for (int unsigned i = 0; i < NB; i++) begin
              if (TRANSFER_BYTES_WIDTH'(i) < remaining_bytes &&
                  i < int'(transfer_width_d)) n_mask[i] = 1'b1;
            end
            req_dst_be_d = n_mask << dst_addr_d[NBS-1:0];
            req_src_be_d = n_mask << src_addr_d[NBS-1:0];
          end
`endif

          // Error checking. An invalid configuration triggers one or more errors
          // and does not start the DMA transfer
          if ((reg2hw.chunk_data_size.q == '0) ||         // No empty transactions
              (reg2hw.total_data_size.q == '0)) begin     // No empty transactions
            next_error[DmaSizeErr] = 1'b1;
          end

          // For a multi-chunk narrow transfer, each non-final chunk must end on
          // a transaction boundary. This prevents bytes from being skipped when
          // firmware resumes the next chunk. A final/single chunk may still have
          // a 1/2/3-byte tail, which is handled by the write strobes.
          if (reg2hw.chunk_data_size.q < reg2hw.total_data_size.q) begin
            unique case (reg2hw.transfer_width.q)
              DmaXfer1BperTxn: ;
              DmaXfer2BperTxn: if (reg2hw.chunk_data_size.q[0])
                                 next_error[DmaSizeErr] = 1'b1;
              DmaXfer4BperTxn: if (|reg2hw.chunk_data_size.q[1:0])
                                 next_error[DmaSizeErr] = 1'b1;
`ifdef DMA_STREAM
              DmaXfer16BperTxn: if (|reg2hw.chunk_data_size.q[3:0])
                                  next_error[DmaSizeErr] = 1'b1;
`else
              DmaXfer8BperTxn:  if (|reg2hw.chunk_data_size.q[2:0])
                                  next_error[DmaSizeErr] = 1'b1;
`endif
              default: next_error[DmaSizeErr] = 1'b1;
            endcase
          end

          // The DMA itself performs data movement only. Any cryptographic
          // operation is external to the DMA on the AXI4-Stream path.
          if (control_q.opcode != OpcCopy) begin
            next_error[DmaOpcodeErr] = 1'b1;
          end

          // The high-throughput crypto path is intentionally strict: it never
          // over-reads or over-writes a partial 128-bit stream beat.  Smaller or partial
          // transfers remain available through the 1/2/4-byte narrow-transfer
          // encodings above.
`ifdef DMA_STREAM
          if (reg2hw.transfer_width.q == DmaXfer16BperTxn) begin
            if ((reg2hw.src_config.increment.q != AddrIncrement) ||
                (reg2hw.dst_config.increment.q != AddrIncrement) ||
                (reg2hw.src_config.wrap.q != AddrNoWrapChunk) ||
                (reg2hw.dst_config.wrap.q != AddrNoWrapChunk) ||
                (|reg2hw.total_data_size.q[3:0]) ||
                (|reg2hw.chunk_data_size.q[3:0])) begin
              next_error[DmaSizeErr] = 1'b1;
            end
          end
`endif

          // In 4-byte transfers, source and destination address must be 4-byte aligned
          if (reg2hw.transfer_width.q == DmaXfer4BperTxn && |reg2hw.src_addr_lo.q[1:0]) begin
            next_error[DmaSrcAddrErr] = 1'b1;
          end
          if (reg2hw.transfer_width.q == DmaXfer4BperTxn && |reg2hw.dst_addr_lo.q[1:0]) begin
            next_error[DmaDstAddrErr] = 1'b1;
          end

          // In 2-byte transfers, source and destination address must be 2-byte aligned
          if (reg2hw.transfer_width.q == DmaXfer2BperTxn && reg2hw.src_addr_lo.q[0]) begin
            next_error[DmaSrcAddrErr] = 1'b1;
          end
          if (reg2hw.transfer_width.q == DmaXfer2BperTxn &&
              reg2hw.dst_addr_lo.q[0]) begin
            next_error[DmaDstAddrErr] = 1'b1;
          end


`ifdef DMA_STREAM
          // Native 128-bit stream transfers must be aligned to one 16-byte beat.
          if (reg2hw.transfer_width.q == DmaXfer16BperTxn &&
              |reg2hw.src_addr_lo.q[3:0]) begin
            next_error[DmaSrcAddrErr] = 1'b1;
          end
          if (reg2hw.transfer_width.q == DmaXfer16BperTxn &&
              |reg2hw.dst_addr_lo.q[3:0]) begin
            next_error[DmaDstAddrErr] = 1'b1;
          end
`else
          // In 8-byte transfers, source and destination address must be 8-byte aligned
          if (reg2hw.transfer_width.q == DmaXfer8BperTxn && |reg2hw.src_addr_lo.q[2:0]) begin
            next_error[DmaSrcAddrErr] = 1'b1;
          end
          if (reg2hw.transfer_width.q == DmaXfer8BperTxn && |reg2hw.dst_addr_lo.q[2:0]) begin
            next_error[DmaDstAddrErr] = 1'b1;
          end
`endif

          // If one or more errors occurred, transition to the error state.
          if (|next_error) begin
            ctrl_state_d = DmaError;
          end else begin
`ifdef DMA_STREAM
            if (reg2hw.transfer_width.q == DmaXfer16BperTxn) begin
              ctrl_state_d = DmaStreamStart;
            end else begin
              ctrl_state_d = DmaSendRead;
            end
`else
            ctrl_state_d = DmaSendRead;
`endif
          end
        end

        DmaStreamStart: begin
          // The descriptor and locked configuration are stable for the entire
          // transfer.  The data-plane adapter captures them on this pulse.
          axi_stream_start = 1'b1;
          ctrl_state_d     = DmaStreamWait;
        end

        DmaStreamWait: begin
          if (axi_stream_done) begin
            abort_complete = axi_stream_aborted || abort_pending;
            if (axi_stream_error) begin
              next_error[DmaBusErr] = 1'b1;
              ctrl_state_d          = DmaError;
            end else begin
              // The streaming engine completes the whole current chunk in one
              // operation rather than retiring one narrow transaction at a
              // time.
              transfer_byte_d = transfer_byte_q + TRANSFER_BYTES_WIDTH'(remaining_bytes);
              chunk_byte_d    = chunk_byte_q + TRANSFER_BYTES_WIDTH'(remaining_bytes);
              capture_transfer_byte = 1'b1;
              capture_chunk_byte    = 1'b1;

              if (abort_complete) begin
                // AXI and AXI-Stream were drained cleanly; report ABORTED rather
                // than DONE even though all outstanding traffic was retired.
                clear_go     = 1'b1;
                ctrl_state_d = DmaIdle;
              end else if (transfer_byte_d >= reg2hw.total_data_size.q) begin
                clear_go     = 1'b1;
                transfer_done = 1'b1;
                ctrl_state_d = DmaIdle;
              end else if (chunk_byte_d >= reg2hw.chunk_data_size.q) begin
                clear_go     = 1'b1;
                chunk_done   = 1'b1;
                ctrl_state_d = DmaIdle;
              end else begin
                ctrl_state_d = DmaAddrSetup;
              end
            end
          end
        end

        DmaSendRead,
        DmaWaitReadResponse: begin
          if (read_rsp_valid) begin
            abort_complete = abort_pending;
            if (read_rsp_error) begin
              next_error[DmaBusErr] = 1'b1;
              ctrl_state_d          = DmaError;
            end else if (abort_pending) begin
              // The read is retired; do not issue a new destination write.
              clear_go     = 1'b1;
              ctrl_state_d = DmaIdle;
            end else begin
              capture_return_data = 1'b1;
              ctrl_state_d = DmaSendWrite;
            end
          end else if (read_gnt) begin
            // Only Request handled
            ctrl_state_d = DmaWaitReadResponse;
          end
        end

        DmaSendWrite,
        DmaWaitWriteResponse: begin
          if (write_rsp_valid) begin
            abort_complete = abort_pending;
            if (write_rsp_error) begin
              next_error[DmaBusErr] = 1'b1;
              ctrl_state_d          = DmaError;
            end else begin
              // Advance by the number of bytes just transferred.
              transfer_byte_d       = transfer_byte_q + narrow_bytes_this_txn;
              chunk_byte_d          = chunk_byte_q + narrow_bytes_this_txn;
              capture_transfer_byte = 1'b1;
              capture_chunk_byte    = 1'b1;

              if (abort_pending) begin
                clear_go     = 1'b1;
                ctrl_state_d = DmaIdle;
              end else if (transfer_byte_d >= reg2hw.total_data_size.q) begin
                clear_go     = 1'b1;
                transfer_done = 1'b1;
                ctrl_state_d = DmaIdle;
              end else if (chunk_byte_d >= reg2hw.chunk_data_size.q) begin
                // Firmware-controlled chunk complete: raise chunk_done and release GO.
                clear_go     = 1'b1;
                chunk_done   = 1'b1;
                ctrl_state_d = DmaIdle;
              end else begin
                ctrl_state_d = DmaAddrSetup;
              end
            end
          end else if (write_gnt) begin
            ctrl_state_d = DmaWaitWriteResponse;
          end
        end

        // Wait here until the error is cleared
        DmaError: begin
          if (!reg2hw.status.error.q) begin
            ctrl_state_d = DmaIdle;
            clear_go     = 1'b1;
          end
        end

        default: begin
          // Should not be reachable
          dma_state_error = 1'b1;
        end
      endcase
    end

    // Configuration faults and retired AXI errors terminate the operation.
    // An error while draining an abort records both ERROR and ABORTED.
    if ((ctrl_state_q != DmaError) && (ctrl_state_d == DmaError)) begin
      clear_go = 1'b1;
    end
  end

  // All narrow reads return from the AXI4 system-memory port.
  assign dma_rsp_data = axi_narrow_read_data;

  // Sub-word selection and replication across the bus width, such that it is available to the
  // destination for any address alignment.
`ifdef DMA_STREAM
  always_comb begin
    unique case (transfer_width_q)
      // 1B/txn - steer the selected byte to all byte lanes
      5'b0_0001:
        unique casez (req_src_be_q)
          4'b1???: read_return_data_d = {4{dma_rsp_data[31:24]}};
          4'b01??: read_return_data_d = {4{dma_rsp_data[23:16]}};
          4'b001?: read_return_data_d = {4{dma_rsp_data[15:8]}};
          default: read_return_data_d = {4{dma_rsp_data[7:0]}};
        endcase
      // 2B/txn - select and duplicate the appropriate half-word
      // Note that for the final transaction of a transfer, there may be only a single strobe set.
      5'b0_0010: read_return_data_d = {2{|req_src_be_q[1:0] ? dma_rsp_data[15:0]
                                                          : dma_rsp_data[31:16]}};
      default: read_return_data_d = dma_rsp_data;
    endcase
  end
`else
  // Generic NB-byte word: shift the source bytes down from the source offset, then
  // replicate the 1/2/4-byte element across the word so the destination write can
  // take it at any (width-aligned) offset; an 8-byte element is the word itself.
  always_comb begin
    logic [NW-1:0] src_shifted;
    src_shifted = dma_rsp_data >> (8 * src_addr_q[NBS-1:0]);
    unique case (transfer_width_q)
      5'b0_0001: read_return_data_d = {(NB    ){src_shifted[7:0]}};
      5'b0_0010: read_return_data_d = {(NB / 2){src_shifted[15:0]}};
      5'b0_0100: read_return_data_d = {(NB / 4){src_shifted[31:0]}};
      default:   read_return_data_d = src_shifted;
    endcase
  end
`endif


  prim_flop_en #(
    .Width(NW)
  ) aff_read_return_data (
    .clk_i ( clk_i                 ),
    .rst_ni( rst_ni                ),
    .en_i  ( capture_return_data   ),
    .d_i   ( read_return_data_d    ),
    .q_o   ( read_return_data_q    )
  );

  // Interrupt logic
  prim_intr_hw #(
    .IntrT ( "Status" )
  ) u_intr_dma_done (
    .clk_i                  ( clk_i                         ),
    .rst_ni                 ( rst_ni                        ),
    .event_intr_i           ( reg2hw.status.done.q          ),
    .reg2hw_intr_enable_q_i ( reg2hw.intr_enable.dma_done.q ),
    .reg2hw_intr_test_q_i   ( reg2hw.intr_test.dma_done.q   ),
    .reg2hw_intr_test_qe_i  ( reg2hw.intr_test.dma_done.qe  ),
    .reg2hw_intr_state_q_i  ( reg2hw.intr_state.dma_done.q  ),
    .hw2reg_intr_state_de_o ( hw2reg.intr_state.dma_done.de ),
    .hw2reg_intr_state_d_o  ( hw2reg.intr_state.dma_done.d  ),
    .intr_o                 ( intr_dma_done_o               )
  );

  prim_intr_hw #(
    .IntrT ( "Status" )
  ) u_intr_chunk_dma_done (
    .clk_i                  ( clk_i                               ),
    .rst_ni                 ( rst_ni                              ),
    .event_intr_i           ( reg2hw.status.chunk_done.q          ),
    .reg2hw_intr_enable_q_i ( reg2hw.intr_enable.dma_chunk_done.q ),
    .reg2hw_intr_test_q_i   ( reg2hw.intr_test.dma_chunk_done.q   ),
    .reg2hw_intr_test_qe_i  ( reg2hw.intr_test.dma_chunk_done.qe  ),
    .reg2hw_intr_state_q_i  ( reg2hw.intr_state.dma_chunk_done.q  ),
    .hw2reg_intr_state_de_o ( hw2reg.intr_state.dma_chunk_done.de ),
    .hw2reg_intr_state_d_o  ( hw2reg.intr_state.dma_chunk_done.d  ),
    .intr_o                 ( intr_dma_chunk_done_o               )
  );

  prim_intr_hw #(
    .IntrT ( "Status" )
  ) u_intr_error (
    .clk_i                  ( clk_i                          ),
    .rst_ni                 ( rst_ni                         ),
    .event_intr_i           ( reg2hw.status.error.q          ),
    .reg2hw_intr_enable_q_i ( reg2hw.intr_enable.dma_error.q ),
    .reg2hw_intr_test_q_i   ( reg2hw.intr_test.dma_error.q   ),
    .reg2hw_intr_test_qe_i  ( reg2hw.intr_test.dma_error.qe  ),
    .reg2hw_intr_state_q_i  ( reg2hw.intr_state.dma_error.q  ),
    .hw2reg_intr_state_de_o ( hw2reg.intr_state.dma_error.de ),
    .hw2reg_intr_state_d_o  ( hw2reg.intr_state.dma_error.d  ),
    .intr_o                 ( intr_dma_error_o               )
  );

  logic data_move_state;
  logic update_dst_addr_reg, update_src_addr_reg;

  assign data_move_state = (ctrl_state_q == DmaSendWrite)         ||
                           (ctrl_state_q == DmaWaitWriteResponse) ||
                           (ctrl_state_q == DmaStreamStart)       ||
                           (ctrl_state_q == DmaStreamWait);



  // Calculate the number of bytes remaining until the end of the current chunk.
  // Note that the total transfer size may be a non-integral multiple of the programmed chunk size,
  // so we must consider the `total_data_size` here too; this is important in determining the
  // correct write strobes for the final word of the transfer.
  assign transfer_remaining_bytes = reg2hw.total_data_size.q - transfer_byte_q;
  assign chunk_remaining_bytes = reg2hw.chunk_data_size.q - chunk_byte_q;
`ifdef DMA_REMAIN_Q
  // DMA_REMAIN_Q (Concordia-2 Nexys Video fmax round 2, 2026-10-16): remaining_bytes is a register,
  // computed from the byte counters' NEXT values, so it equals the combinational form below on every
  // cycle in which the size registers did not change on the previous cycle. Cuts the chain
  // chunk_data_size - chunk_byte_q -> min -> narrow_bytes -> chunk_byte_q + n -> >= chunk_data_size
  // -> FSM -> src/dst address register enables (34 levels, -6.28 ns @100 MHz) in half. Sizes are
  // written by firmware with the DMA idle, several MMIO cycles before `go`; a_dma_remain_q checks.
  logic [TRANSFER_BYTES_WIDTH-1:0] remaining_bytes_q, remaining_bytes_live;
  wire  [TRANSFER_BYTES_WIDTH-1:0] transfer_byte_nx = capture_transfer_byte ? transfer_byte_d : transfer_byte_q;
  wire  [TRANSFER_BYTES_WIDTH-1:0] chunk_byte_nx    = capture_chunk_byte    ? chunk_byte_d    : chunk_byte_q;
  wire  [TRANSFER_BYTES_WIDTH-1:0] transfer_rem_nx  = reg2hw.total_data_size.q - transfer_byte_nx;
  wire  [TRANSFER_BYTES_WIDTH-1:0] chunk_rem_nx     = reg2hw.chunk_data_size.q - chunk_byte_nx;
  always_ff @(posedge clk_i or negedge rst_ni)
    if (!rst_ni) remaining_bytes_q <= '0;
    else         remaining_bytes_q <= (transfer_rem_nx < chunk_rem_nx) ? transfer_rem_nx : chunk_rem_nx;
  assign remaining_bytes_live = (transfer_remaining_bytes < chunk_remaining_bytes) ?
                                 transfer_remaining_bytes : chunk_remaining_bytes;
  assign remaining_bytes = remaining_bytes_q;
`ifndef SYNTHESIS
  logic [TRANSFER_BYTES_WIDTH-1:0] tds_q, cds_q;
  always_ff @(posedge clk_i) begin tds_q <= reg2hw.total_data_size.q; cds_q <= reg2hw.chunk_data_size.q; end
  a_dma_remain_q: assert property (@(posedge clk_i) disable iff (!rst_ni)
    (ctrl_state_q != DmaIdle) && (tds_q == reg2hw.total_data_size.q) && (cds_q == reg2hw.chunk_data_size.q)
    |-> (remaining_bytes_q == remaining_bytes_live));
`endif
`else
  assign remaining_bytes = (transfer_remaining_bytes < chunk_remaining_bytes) ?
                            transfer_remaining_bytes : chunk_remaining_bytes;
`endif

  // Narrow transfers may legitimately finish with fewer bytes than the
  // programmed 1/2/4-byte transaction width (for example a 3-byte tail in
  // 4-byte mode). Count only the bytes actually transferred.
  assign narrow_bytes_this_txn =
      (remaining_bytes < TRANSFER_BYTES_WIDTH'(transfer_width_q)) ?
      remaining_bytes : TRANSFER_BYTES_WIDTH'(transfer_width_q);

  always_comb begin
    // Because of using the primitives for interrupt handling, the hw2reg registers cannot be
    // collectively assigned a default value since that would create a second driver to the
    // interrupt registers.
    // Thus we must ensure that all registers are initialized manually to avoid creating latches.

    // Clear the `go` bit if we are in a single transfer and finished the DMA operation,
    // the transfer is complete, or when aborting the transfer.
    hw2reg.control.go.de = clear_go;
    hw2reg.control.go.d  = 1'b0;

    // Unlock the register set when not busy. IDLE is not the right indicator,
    // since multi-chunked transfers roundtrip via IDLE.
    hw2reg.cfg_regwen.d = prim_mubi_pkg::mubi4_bool_to_mubi(~reg2hw.status.busy.q);

    // When we would update the register, we would update it with the current transferred number of
    // bytes of the current chunk
    new_dst_addr = {reg2hw.dst_addr_hi.q, reg2hw.dst_addr_lo.q} +
                    AxiAddrWidth'(reg2hw.chunk_data_size.q);
    new_src_addr = {reg2hw.src_addr_hi.q, reg2hw.src_addr_lo.q} +
                    AxiAddrWidth'(reg2hw.chunk_data_size.q);

    // For fixed-address-within-chunk mode (increment=0, wrap=0), advance the
    // programmed base by one chunk when returning to IDLE. Other addressing
    // modes either advance src_addr_q/dst_addr_q transaction-by-transaction or
    // deliberately wrap back to the programmed chunk base.
    update_dst_addr_reg = 1'b0;
    update_src_addr_reg = 1'b0;
    if (data_move_state && (ctrl_state_d == DmaIdle) && !abort_complete) begin
      if (reg2hw.src_config.increment.q == AddrNoIncrement &&
          reg2hw.src_config.wrap.q == AddrNoWrapChunk) begin
        update_src_addr_reg = 1'b1;
      end
      if (reg2hw.dst_config.increment.q == AddrNoIncrement &&
          reg2hw.dst_config.wrap.q == AddrNoWrapChunk) begin
        update_dst_addr_reg = 1'b1;
      end
    end

    hw2reg.dst_addr_hi.de = update_dst_addr_reg;
    hw2reg.dst_addr_hi.d  = new_dst_addr[63:32];

    hw2reg.dst_addr_lo.de = update_dst_addr_reg;
    hw2reg.dst_addr_lo.d  = new_dst_addr[31:0];

    hw2reg.src_addr_hi.de = update_src_addr_reg;
    hw2reg.src_addr_hi.d  = new_src_addr[63:32];

    hw2reg.src_addr_lo.de = update_src_addr_reg;
    hw2reg.src_addr_lo.d  = new_src_addr[31:0];

    hw2reg.control.initial_transfer.de = 1'b0;
    hw2reg.control.initial_transfer.d  = 1'b0;
    // Clear the `initial transfer` flag when leaving the DmaIdle state the first time.
    if ((ctrl_state_q == DmaIdle) && (ctrl_state_d != DmaIdle) &&
        reg2hw.control.initial_transfer.q) begin
      hw2reg.control.initial_transfer.de = 1'b1;
    end

    // Assert busy write enable on
    // - transitions from IDLE out
    // - clearing the `go` bit (going back to idle)
    // An abort request alone never clears BUSY: clear_go is asserted only
    // after the outstanding narrow transaction or stream packet has retired.
    hw2reg.status.busy.de = ((ctrl_state_q == DmaIdle) && (ctrl_state_d != DmaIdle)) ||
                            clear_go;
    // If transitioning from IDLE, set busy, otherwise clear it
    hw2reg.status.busy.d  = ((ctrl_state_q == DmaIdle) && (ctrl_state_d != DmaIdle)) ? 1'b1 : 1'b0;

    // Status is cleared when leaving the IDLE state the first time, i.e., when busy is not yet set
    clear_status = (ctrl_state_q == DmaIdle) && (ctrl_state_d != DmaIdle) && !reg2hw.status.busy.q;

    // Sticky completion/error status. These hardware writes are what feed the
    // interrupt block below; without them the data plane can finish correctly
    // while software waits forever for DONE.
    hw2reg.status.done.de = transfer_done | abort_complete | clear_status;
    hw2reg.status.done.d  = transfer_done;

    hw2reg.status.error.de = ((ctrl_state_q != DmaError) && (ctrl_state_d == DmaError)) |
                             clear_status;
    hw2reg.status.error.d  = clear_status ? 1'b0 : 1'b1;

    // ABORTED acknowledges completion, not receipt, of the abort request.
    hw2reg.status.aborted.de = abort_complete | clear_status;
    hw2reg.status.aborted.d  = abort_complete;

    hw2reg.status.chunk_done.de = chunk_done | abort_complete | clear_status;
    hw2reg.status.chunk_done.d  = chunk_done;

    // Legacy inline-SHA CSRs remain in the generated register map until the
    // register HJSON is regenerated. The dedicated SHA engine is not present,
    // so these hardware-write ports are permanently inactive.
    hw2reg.status.sha2_digest_valid.de = 1'b0;
    hw2reg.status.sha2_digest_valid.d  = 1'b0;
    for (int i = 0; i < 16; i++) begin
      hw2reg.sha2_digest[i].de = 1'b0;
      hw2reg.sha2_digest[i].d  = '0;
    end

    // Set the error code only when entering the error state
    set_error_code = (ctrl_state_q != DmaError) && (ctrl_state_d == DmaError);

    // Fiddle out error signals
    hw2reg.error_code.src_addr_error.de    = set_error_code | clear_status;
    hw2reg.error_code.dst_addr_error.de    = set_error_code | clear_status;
    hw2reg.error_code.opcode_error.de      = set_error_code | clear_status;
    hw2reg.error_code.size_error.de        = set_error_code | clear_status;
    hw2reg.error_code.bus_error.de         = set_error_code | clear_status;
    hw2reg.error_code.base_limit_error.de  = set_error_code | clear_status;
    hw2reg.error_code.range_valid_error.de = set_error_code | clear_status;
    hw2reg.error_code.asid_error.de        = set_error_code | clear_status;

    hw2reg.error_code.src_addr_error.d     = clear_status? '0 : next_error[DmaSrcAddrErr];
    hw2reg.error_code.dst_addr_error.d     = clear_status? '0 : next_error[DmaDstAddrErr];
    hw2reg.error_code.opcode_error.d       = clear_status? '0 : next_error[DmaOpcodeErr];
    hw2reg.error_code.size_error.d         = clear_status? '0 : next_error[DmaSizeErr];
    hw2reg.error_code.bus_error.d          = clear_status? '0 : next_error[DmaBusErr];
    hw2reg.error_code.base_limit_error.d   = clear_status? '0 : next_error[DmaBaseLimitErr];
    hw2reg.error_code.range_valid_error.d  = clear_status? '0 : next_error[DmaRangeValidErr];
    hw2reg.error_code.asid_error.d         = clear_status? '0 : next_error[DmaAsidErr];

    // Clear the `control.abort` bit once we have handled the abort request
    hw2reg.control.abort.de = abort_complete;
    hw2reg.control.abort.d  = 1'b0;

    // Clear the error code when the error flag is cleared (RW1C): on the falling edge of
    // STATUS.error. The original test, `status.error.qe & status.error.q`, never fired after
    // a W1C (qe is a registered copy of the write, by then q is already 0) and did fire on
    // writes that cleared other STATUS bits while error was still set. A new error being
    // latched in the same cycle (e.g. a config error right after the next GO cleared STATUS)
    // wins over the clear.
    if (status_error_q && !reg2hw.status.error.q && !set_error_code) begin
      // Clear all errors
      hw2reg.error_code.src_addr_error.de = 1'b1;
      hw2reg.error_code.dst_addr_error.de = 1'b1;
      hw2reg.error_code.opcode_error.de      = 1'b1;
      hw2reg.error_code.size_error.de        = 1'b1;
      hw2reg.error_code.bus_error.de         = 1'b1;
      hw2reg.error_code.base_limit_error.de  = 1'b1;
      hw2reg.error_code.range_valid_error.de = 1'b1;
      hw2reg.error_code.asid_error.de        = 1'b1;

      hw2reg.error_code.src_addr_error.d  = 1'b0;
      hw2reg.error_code.dst_addr_error.d  = 1'b0;
      hw2reg.error_code.opcode_error.d       = 1'b0;
      hw2reg.error_code.size_error.d         = 1'b0;
      hw2reg.error_code.bus_error.d          = 1'b0;
      hw2reg.error_code.base_limit_error.d   = 1'b0;
      hw2reg.error_code.range_valid_error.d  = 1'b0;
      hw2reg.error_code.asid_error.d         = 1'b0;
    end
  end

  //////////////////////////////////////////////////////////////////////////////
  // Unused signals
  //////////////////////////////////////////////////////////////////////////////
  logic unused_signals;
  // These generated CSRs are intentionally retained for register-map
  // compatibility in this stage, but they no longer control DMA behavior:
  // OpenTitan ASID selection, LSIO handshake controls, inline-SHA controls and
  // the old 32-bit DMA-enabled-memory window.
  assign unused_signals = ^{reg2hw.addr_space_id,
                            reg2hw.control.hardware_handshake_enable.q,
                            reg2hw.control.digest_swap.q,
                            reg2hw.status.sha2_digest_valid.q,
                            reg2hw.handshake_intr_enable.q,
                            reg2hw.clear_intr_src.q,
                            reg2hw.clear_intr_bus.q,
                            reg2hw.intr_src_addr,
                            reg2hw.intr_src_wr_val,
                            reg2hw.enabled_memory_range_base.q,
                            reg2hw.enabled_memory_range_base.qe,
                            reg2hw.enabled_memory_range_limit.q,
                            reg2hw.enabled_memory_range_limit.qe,
                            reg2hw.range_valid.q,
                            reg2hw.range_regwen.q,
                            axi_stream_busy};

  //////////////////////////////////////////////////////////////////////////////
  // Assertions
  //////////////////////////////////////////////////////////////////////////////

  // All outputs should be known values after reset
  `ASSERT_KNOWN(AlertsKnown_A, alert_tx_o)
  `ASSERT_KNOWN_IF(RaclErrorOKnown_A, racl_error_o, racl_error_o.valid)
  `ASSERT_KNOWN(IntrDmaDoneKnown_A, intr_dma_done_o)
  `ASSERT_KNOWN(IntrDmaChunkDoneKnown_A, intr_dma_chunk_done_o)
  `ASSERT_KNOWN(IntrDmaErrorKnown_A, intr_dma_error_o)

  `ASSERT_KNOWN(AxiAwReadyKnownO_A, axi_lite_s.aw_ready)
  `ASSERT_KNOWN(AxiWReadyKnownO_A,  axi_lite_s.w_ready)
  `ASSERT_KNOWN(AxiBValidKnownO_A,  axi_lite_s.b_valid)
  `ASSERT_KNOWN_IF(AxiBRespKnownO_A, axi_lite_s.b_resp, axi_lite_s.b_valid)
  `ASSERT_KNOWN(AxiArReadyKnownO_A, axi_lite_s.ar_ready)
  `ASSERT_KNOWN(AxiRValidKnownO_A,  axi_lite_s.r_valid)
  `ASSERT_KNOWN_IF(AxiRDataKnownO_A, axi_lite_s.r_data, axi_lite_s.r_valid)
  `ASSERT_KNOWN_IF(AxiRRespKnownO_A, axi_lite_s.r_resp, axi_lite_s.r_valid)

  `ASSERT_KNOWN(AxiMasterAwValidKnownO_A, axi_m.aw_valid)
  `ASSERT_KNOWN_IF(AxiMasterAwPayloadKnownO_A,
                   {axi_m.aw_id, axi_m.aw_addr, axi_m.aw_len, axi_m.aw_size,
                    axi_m.aw_burst, axi_m.aw_atop}, axi_m.aw_valid)
  `ASSERT_KNOWN(AxiMasterWValidKnownO_A, axi_m.w_valid)
  `ASSERT_KNOWN_IF(AxiMasterWPayloadKnownO_A,
                   {axi_m.w_data, axi_m.w_strb, axi_m.w_last}, axi_m.w_valid)
  `ASSERT_KNOWN(AxiMasterBReadyKnownO_A, axi_m.b_ready)
  `ASSERT_KNOWN(AxiMasterArValidKnownO_A, axi_m.ar_valid)
  `ASSERT_KNOWN_IF(AxiMasterArPayloadKnownO_A,
                   {axi_m.ar_id, axi_m.ar_addr, axi_m.ar_len, axi_m.ar_size,
                    axi_m.ar_burst}, axi_m.ar_valid)
  `ASSERT_KNOWN(AxiMasterRReadyKnownO_A, axi_m.r_ready)

  `ASSERT_KNOWN(Mm2sAxisValidKnownO_A, mm2s_axis.tvalid)
  `ASSERT_KNOWN_IF(Mm2sAxisPayloadKnownO_A,
                   {mm2s_axis.tdata, mm2s_axis.tkeep, mm2s_axis.tstrb,
                    mm2s_axis.tlast}, mm2s_axis.tvalid)
  `ASSERT_KNOWN(S2mmAxisReadyKnownO_A, s2mm_axis.tready)

  // Alert assertions for reg_we onehot check
  `ASSERT_PRIM_REG_WE_ONEHOT_ERROR_TRIGGER_ALERT(RegWeOnehotCheck_A, u_dma_reg, alert_tx_o[0])

  // The generated CSR map still contains the legacy hardware-handshake bit.
  // The crypto DMA has no LSIO trigger interface, so this mode must remain disabled.
  `ASSERT_NEVER(HardwareHandshakeDisabled_A, reg2hw.control.hardware_handshake_enable.q)

  // The current high-throughput crypto data plane is 128 bits per AXI-Stream beat.
  `ASSERT_NEVER(AxiAddrWidthMustBe64_A, AxiAddrWidth != 64)
`ifdef DMA_STREAM
  `ASSERT_NEVER(AxiDataWidthMustBe128_A, AxiDataWidth != 128)
  `ASSERT_NEVER(Mm2sDataWidthMustMatch_A, $bits(mm2s_axis.tdata) != AxiDataWidth)
  `ASSERT_NEVER(S2mmDataWidthMustMatch_A, $bits(s2mm_axis.tdata) != AxiDataWidth)
`else
  // narrow path only: one NB-byte word per beat of a 64- or 128-bit bus
  `ASSERT_NEVER(AxiDataWidthMustBe64or128_A, !(AxiDataWidth inside {64, 128}))
  `ASSERT_NEVER(NarrowWordFitsBeat_A, NB * 8 > AxiDataWidth)
`endif

  // The DMA enabled memory should not be changed after lock
  `ASSERT_NEVER(NoDmaEnabledMemoryChangeAfterLock_A,
                prim_mubi_pkg::mubi4_test_false_loose(
                  prim_mubi_pkg::mubi4_t'(reg2hw.range_regwen.q)) &&
                  (reg2hw.enabled_memory_range_base.qe ||
                   reg2hw.enabled_memory_range_limit.qe))

  // Alert assertion for sparse FSM.
  `ASSERT_PRIM_FSM_ERROR_TRIGGER_ALERT(CtrlStateFsmCheck_A, aff_ctrl_state_q, alert_tx_o[0])
endmodule
