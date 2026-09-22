///////////////////////////////////////////
// ram1p1r2be.sv
// 1 port sram with byte enables
//
// Written: rose@rosethompson.net
// Created: 3 May 2021
// Modified: 20 January 2023
//
// Purpose: Storage and read/write access to data cache data, tag valid, dirty, and replacement.
//          Basic sram with 1 read write port.
//          When clk rises Addr and LineWriteData are sampled.
//          Following the clk edge read data is output from the sampled Addr.
//
// Documentation:
//
// A component of the CORE-V-WALLY configurable RISC-V project.
// https://github.com/openhwgroup/cvw
//
// Copyright (C) 2021-23 Harvey Mudd College & Oklahoma State University
//
// SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
//
// Licensed under the Solderpad Hardware License v 2.1 (the “License”); you may not use this file
// except in compliance with the License, or, at your option, the Apache License version 2.0. You
// may obtain a copy of the License at
//
// https://solderpad.org/licenses/SHL-2.1/
//
// Unless required by applicable law or agreed to in writing, any work distributed under the
// License is distributed on an “AS IS” BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
// either express or implied. See the License for the specific language governing permissions
// and limitations under the License.
////////////////////////////////////////////////////////////////////////////////////////////////

// WIDTH is number of bits in one "word" of the memory, DEPTH is number of such words

module ram1p1rwbe #(parameter USE_SRAM=0, DEPTH=64, WIDTH=44, PRELOAD_ENABLED=0) (
  input logic                     clk,
  input logic                     ce,
  input logic [$clog2(DEPTH)-1:0] addr,
  input logic [WIDTH-1:0]         din,
  input logic                     we,
  input logic [(WIDTH-1)/8:0]     bwe,
  output logic [WIDTH-1:0]        dout
);

  ///////////////////////////////////////////////////////////////////////////////
  // TRUE SRAM macro
  ///////////////////////////////////////////////////////////////////////////////
  if ((USE_SRAM == 1) & (WIDTH == 128) & (DEPTH == 64)) begin // Cache data subarray
    genvar index;
    // 64 x 128-bit SRAM
    logic [WIDTH-1:0] BitWriteMask;
    for (index=0; index < WIDTH; index++)
      assign BitWriteMask[index] = bwe[index/8];
    ram1p1rwbe_64x128 sram1A (.CLK(clk), .CEB(~ce), .WEB(~we),
      .A(addr), .D(din),
      .BWEB(~BitWriteMask), .Q(dout));

  end else if ((USE_SRAM == 1) & (WIDTH == 44)  & (DEPTH == 64)) begin // RV64 cache tag
    genvar index;
    // 64 x 44-bit SRAM
    logic [WIDTH-1:0] BitWriteMask;
    for (index=0; index < WIDTH; index++)
      assign BitWriteMask[index] = bwe[index/8];
    ram1p1rwbe_64x44 sram1B (.CLK(clk), .CEB(~ce), .WEB(~we),
      .A(addr), .D(din),
      .BWEB(~BitWriteMask), .Q(dout));

  end else if ((USE_SRAM == 1) & (WIDTH == 22)  & (DEPTH == 64)) begin // RV32 cache tag
    genvar index;
    // 64 x 22-bit SRAM
    logic [WIDTH-1:0] BitWriteMask;
    for (index=0; index < WIDTH; index++)
      assign BitWriteMask[index] = bwe[index/8];
    ram1p1rwbe_64x22 sram1B (.CLK(clk), .CEB(~ce), .WEB(~we),
      .A(addr), .D(din),
      .BWEB(~BitWriteMask), .Q(dout));

    ///////////////////////////////////////////////////////////////////////////////
    // READ first SRAM model
    ///////////////////////////////////////////////////////////////////////////////
  end else begin: ram
    bit [WIDTH-1:0] RAM[DEPTH-1:0];

    // if (PRELOAD_ENABLED) begin
    //   initial begin
    //     RAM[0] = 64'h00600100d2e3ca40;
    //   end
    // end

    // Concordia-2 vendored (2026-07-28): upstream env/DPI PRELOAD path removed
    // (never used here; PRELOAD_ENABLED is always 0 for the cache) to keep this
    // self-contained (no external env / DPI-C dependency).

    // ANTI-TEAR (Concordia-2, 2026-07-28): use CVW's REGISTERED-DATA read (dout
    // flopped) instead of the default registered-address / COMBINATIONAL-output
    // read. The comb read-out (`assign dout = RAM[addrd]`) is the SAME structural
    // class as our tearing 4-tile cross-tile assembly: registered address, then a
    // COMBINATIONAL multi-tile dout that the downstream way-mux latches during the
    // capture-vs-address-move race. Flopping dout captures all tiles SYNCHRONOUSLY
    // at the clock edge (STA-checkable, DOA_REG-native), curing the race. Same
    // 1-cycle read latency (dout<=RAM[addr] valid next cycle == RAM[addr@N]), so
    // CVW's cache FSM is UNCHANGED. Read-first on same-addr R/W preserved (NBA).
    // See TEMPORARY_FPGA_CHANGES.md. Define CVW_COMB_READ to A/B the old comb read.
`ifdef CVW_COMB_READ
    logic [$clog2(DEPTH)-1:0] addrd;
    flopen #($clog2(DEPTH)) adrreg(clk, ce, addr, addrd);
    assign dout = RAM[addrd];
`elsif CVW_DATA_DOREG
    // ANTI-TEAR (Concordia-2, 2026-07-30): TWO-STAGE registered read so Vivado
    // MERGES the second stage into the BRAM's internal output register (DOA_REG).
    // The prior single-flop `dout<=RAM[addr]` could NOT be merged ([Synth 8-4480]),
    // so it was a FABRIC flop capturing the 4-tile RAMB36E1 COMBINATIONAL output ->
    // cross-tile clk-to-out skew zeroed the far/high word on a read-addr transition
    // (the residual silicon tear). With DOA_REG all tiles latch on ONE internal edge.
    // Cost: +1 read latency (dout valid at addr@N+2); cvw_core_adapter absorbs it on
    // the hit path. ram1p1rwbe is cache DATA only, so this is unconditional here.
    // Stage 2 is UNGATED (no ce) to match the L2_BRAM_OUTREG precedent, which
    // Vivado reliably absorbs into the RAMB DOA_REG. ce is ~always 1 here
    // (CacheEn, Stall tied 0), so ungating is functionally identical but maximizes
    // the merge (a ce-gated output register can block [Synth 8-4480] resolution).
    logic [WIDTH-1:0] dout_pre;
    always @(posedge clk) if (ce) dout_pre <= RAM[addr];
    always @(posedge clk)         dout     <= dout_pre;
`else
`ifdef CVW_RW_EXCL
    // CVW_RW_EXCL (2026-09-17): make the read and write MUTUALLY EXCLUSIVE.
    // This module is named ram1p1rwbe -- "RAM, 1 PORT" -- but because the read and the
    // write sit in separate always blocks with no mutual exclusion, Vivado gives each
    // its own port and infers a DUAL-PORT RAMB36E1 (RAM_MODE=SDP, verified on the
    // routed checkpoint). Both ports then carry the SAME address on the SAME clock, so
    // EVERY store is a same-address read/write collision by construction -- benign in
    // zero-delay RTL simulation, real on silicon.
    // Gating the read with ~we removes the collision and lets the tool infer the
    // single-port RAM the module always intended. Safe because the read output is not
    // used on a write cycle: a store hit writes, and that cycle's ReadDataLine is
    // discarded (loads and writeback reads all have we=0).
    always @(posedge clk)
      if (ce & ~we) dout <= RAM[addr];
`else
    always @(posedge clk)
      if (ce) dout <= RAM[addr];
`endif
`endif

    // Write divided into part for bytes and part for extra msbs
    // Questa sim version 2022.3_2 does not allow multiple drivers for RAM when using always_ff.
    // Therefore these always blocks use the older always @(posedge clk)
    if(WIDTH >= 8) begin
      integer i;
      always @(posedge clk)
        if (ce & we)
          for(i = 0; i < WIDTH/8; i++)
            if(bwe[i]) RAM[addr][i*8 +: 8] <= din[i*8 +: 8];
    end

    if (WIDTH%8 != 0) // handle msbs if width not a multiple of 8
      always @(posedge clk)
        if (ce & we & bwe[WIDTH/8])
          RAM[addr][WIDTH-1:WIDTH-WIDTH%8] <= din[WIDTH-1:WIDTH-WIDTH%8];
  end

endmodule
