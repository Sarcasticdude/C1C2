///////////////////////////////////////////
// ram1p1rwe.sv
// 1 port sram.
//
// Written: avercruysse@hmc.edu (Modified from ram1p1rwbe, by rose@rosethompson.net)
// Created: 04 April 2023
//
// Purpose: ram1p1wre, but without byte-enable. Used for icache data.
//          Be careful using this module, since coverage is turned off for (ce & we).
//          In read-only caches, we never get (we=1, ce=0), so this waiver is needed.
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

module ram1p1rwe #(parameter USE_SRAM=0, DEPTH=64, WIDTH=44) (
  input logic                     clk,
  input logic                     ce,
  input logic [$clog2(DEPTH)-1:0] addr,
  input logic [WIDTH-1:0]         din,
  input logic                     we,
  output logic [WIDTH-1:0]        dout
);

  //////////////////////////////////////////////////////////////////////////////
  // TRUE SRAM macro
  //////////////////////////////////////////////////////////////////////////////
  if ((USE_SRAM == 1) & (WIDTH == 128) & (DEPTH == 64)) begin // Cache data subarray
    // 64 x 128-bit SRAM
    ram1p1rwbe_64x128 sram1A (.CLK(clk), .CEB(~ce), .WEB(~we),
      .A(addr), .D(din),
      .BWEB('0), .Q(dout));

  end else if ((USE_SRAM == 1) & (WIDTH == 44)  & (DEPTH == 64)) begin // RV64 cache tag
    // 64 x 44-bit SRAM
    ram1p1rwbe_64x44 sram1B (.CLK(clk), .CEB(~ce), .WEB(~we),
      .A(addr), .D(din),
      .BWEB('0), .Q(dout));

  end else if ((USE_SRAM == 1) & (WIDTH == 22)  & (DEPTH == 64)) begin // RV32 cache tag
    // 64 x 22-bit SRAM
    ram1p1rwbe_64x22 sram1 (.CLK(clk), .CEB(~ce), .WEB(~we),
      .A(addr), .D(din),
      .BWEB('0), .Q(dout));

    //////////////////////////////////////////////////////////////////////////////
    // READ first SRAM model
    //////////////////////////////////////////////////////////////////////////////
  end else begin: ram
    // Vivado is not implementing this as block ram for some reason.
    // The version with byte write enables it correctly infers block ram.

    bit [WIDTH-1:0]               RAM[DEPTH-1:0];

    // ANTI-TEAR (Concordia-2, 2026-07-28): REGISTERED-DATA read (dout flopped)
    // instead of the default registered-address / COMBINATIONAL-output read. The
    // comb read-out is the same structural class as our tearing 4-tile cross-tile
    // read-out (registered addr -> comb multi-tile dout -> way-mux capture race).
    // Flopping dout captures all tiles SYNCHRONOUSLY at the clock edge, curing the
    // capture-vs-address-move race. Same 1-cycle read latency (CVW FSM unchanged).
    // See TEMPORARY_FPGA_CHANGES.md. Define CVW_COMB_READ to A/B the old comb read.
`ifdef CVW_COMB_READ
    logic [$clog2(DEPTH)-1:0] addrd;
    flopen #($clog2(DEPTH)) adrreg(clk, ce, addr, addrd);
    assign dout = RAM[addrd];
`else
 `ifdef CVW_DATA_DOREG
    // ANTI-TEAR (Concordia-2, 2026-07-30): DOA_REG two-stage registered read, but
    // ONLY for the DATA arrays (WIDTH>=64 => the 128-bit I$ CacheDataMem). The tag
    // arrays (WIDTH=TAGLEN=26) MUST stay latency-1 so Hit/cachefsm sequencing is
    // byte-identical; DO_REG'ing the tag would desync Hit vs data (the DOA_REG
    // regression class). See ram1p1rwbe.sv for the mechanism. +1 read latency on
    // the I$ data; cvw_core_adapter absorbs it on the hit path.
    if (WIDTH >= 64) begin : doreg_data
      // Stage 2 UNGATED to match L2_BRAM_OUTREG (reliable DOA_REG merge); ce~=1 here.
      logic [WIDTH-1:0] dout_pre;
      always @(posedge clk) if (ce) dout_pre <= RAM[addr];
      always @(posedge clk)         dout     <= dout_pre;
    end else begin : reg_tag
      always @(posedge clk) if (ce) dout <= RAM[addr];
    end
 `else
`ifdef CVW_RW_EXCL
    // CVW_RW_EXCL (2026-09-17): make the read and write MUTUALLY EXCLUSIVE.
    // This module is named ram1p1rwe -- "RAM, 1 PORT" -- but because the read and the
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
`endif

    // Write divided into part for bytes and part for extra msbs
    // Questa sim version 2022.3_2 does not allow multiple drivers for RAM when using always_ff.
    // Therefore these always blocks use the older always @(posedge clk)
    always @(posedge clk)
      // coverage off
      // ce only goes low when cachefsm is in READY state and Flush is asserted.
      // for read-only caches, we only goes high in the STATE_WRITE_LINE cachefsm state.
      // so we can never get we=1, ce=0 for I$.
      if (ce & we)
        // coverage on
        RAM[addr] <= din;
  end
endmodule
