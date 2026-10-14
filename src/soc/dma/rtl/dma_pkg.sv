// Copyright lowRISC contributors (OpenTitan project).
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// Crypto-engine DMA package.
//
// This profile keeps the hardened OpenTitan controller concepts that are still
// useful in the secure MCU, while removing Host/CTN/LSIO and the dedicated
// inline SHA-2 engine. Transform-style crypto processing is performed by external
// accelerators over AXI4-Stream. A source-only stream mode for HMAC/KMAC is a
// planned extension; the current stream engine is a read-transform-write path.

package dma_pkg;

  // Possible error bits the DMA can raise.
  //
  // The final three entries are retained for register-map compatibility with
  // the current generated CSR block. In this profile, system-memory access
  // protection is expected from the SoC interconnect/firewall until the DMA CSR
  // map is regenerated with native 64-bit access-window registers.
  typedef enum logic [4:0] {
    DmaSrcAddrErr,
    DmaDstAddrErr,
    DmaOpcodeErr,
    DmaSizeErr,
    DmaBusErr,
    DmaBaseLimitErr,
    DmaRangeValidErr,
    DmaAsidErr,
    DmaErrLast
  } dma_error_e;

  // Transfer width encoded in TRANSFER_WIDTH.
  //
  // 1/2/4-byte modes are intentionally retained for general secure-MCU data
  // movement and partial-word handling. With DMA_STREAM, encoding 3 is the 16-byte
  // AXI4-Stream crypto path; without it (the default), encoding 3 is an 8-byte
  // narrow copy on the 64-bit bus.
  typedef enum logic [1:0] {
    DmaXfer1BperTxn  = 2'h0,
    DmaXfer2BperTxn  = 2'h1,
    DmaXfer4BperTxn  = 2'h2,
`ifdef DMA_STREAM
    DmaXfer16BperTxn = 2'h3
`else
    DmaXfer8BperTxn  = 2'h3
`endif
  } dma_transfer_width_e;

  // Only COPY is implemented inside the DMA. Cryptographic algorithms are
  // intentionally owned by external crypto accelerators rather than duplicated
  // in the DMA. Non-zero legacy SHA opcodes are rejected by dma.sv.
  typedef enum logic [3:0] {
    OpcCopy = 4'h0
  } opcode_e;

  // Source/destination addressing behavior.
  parameter bit AddrIncrement   = 1'b1;
  parameter bit AddrNoIncrement = 1'b0;
  parameter bit AddrWrapChunk   = 1'b1;
  parameter bit AddrNoWrapChunk = 1'b0;

  // Control fields captured when a transfer begins.
  typedef struct packed {
    opcode_e opcode;
  } control_state_t;

  // Sparse controller-state encodings.
  //
  // Host/CTN interrupt-clear states and SHA-specific states were removed.
  // The remaining codes retain a minimum pairwise Hamming distance of 3.
  typedef enum logic [7:0] {
    DmaIdle                 = 8'b11110111,
    DmaAddrSetup            = 8'b11110000,
    DmaSendRead             = 8'b01000011,
    DmaWaitReadResponse     = 8'b00011111,
    DmaSendWrite            = 8'b10010100,
    DmaWaitWriteResponse    = 8'b11011001,
    DmaError                = 8'b01010110,
    DmaStreamStart          = 8'b10001010,
    DmaStreamWait           = 8'b11000101
  } dma_ctrl_state_e;

  /////////////////////////
  // AXI data interfaces //
  /////////////////////////

  parameter int unsigned DMA_AXI_ADDR_WIDTH      = 64;
  // AXI4 master data width. Stream mode moves native 128-bit beats and needs 128;
  // without it (the default) only the narrow 1/2/4-byte path exists and 64 bits
  // is enough. The narrow path supports either width.
`ifdef DMA_STREAM
  parameter int unsigned DMA_AXI_DATA_WIDTH      = 128;
`else
  parameter int unsigned DMA_AXI_DATA_WIDTH      = 64;
`endif
  // Width of the narrow (single-beat) copy engine: the largest TRANSFER_WIDTH it
  // handles. 8 bytes without DMA_STREAM; the original 4 bytes with it.
`ifdef DMA_STREAM
  parameter int unsigned DMA_NARROW_BYTES        = 4;
`else
  parameter int unsigned DMA_NARROW_BYTES        = 8;
`endif
  parameter int unsigned DMA_AXI_ID_WIDTH        = 4;
  parameter int unsigned DMA_AXI_USER_WIDTH      = 1;
  parameter int unsigned DMA_AXIS_DATA_WIDTH     = 128;
  parameter int unsigned DMA_AXIS_ID_WIDTH       = 1;
  parameter int unsigned DMA_AXIS_DEST_WIDTH     = 1;
  parameter int unsigned DMA_AXIS_USER_WIDTH     = 1;
  parameter int unsigned DMA_AXI_MAX_BURST_BEATS = 256;

endpackage
