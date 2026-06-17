//-----------------------------------------------------------------
// Copyright (c) 2021, admin@ultra-embedded.com
// All rights reserved.
// 
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions 
// are met:
//   - Redistributions of source code must retain the above copyright
//     notice, this list of conditions and the following disclaimer.
//   - Redistributions in binary form must reproduce the above copyright
//     notice, this list of conditions and the following disclaimer 
//     in the documentation and/or other materials provided with the 
//     distribution.
//   - Neither the name of the author nor the names of its contributors 
//     may be used to endorse or promote products derived from this 
//     software without specific prior written permission.
// 
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS 
// "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT 
// LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR 
// A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR BE 
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR 
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF 
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR 
// BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF 
// LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF 
// THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF 
// SUCH DAMAGE.
//-----------------------------------------------------------------
`timescale 1ns/1ps
module l2_cache_data_ram
(
    // Inputs
     input           clk0_i
    ,input           rst0_i
    ,input  [ 10:0]  addr0_i
    ,input  [ 63:0]  data0_i
    ,input  [  7:0]  wr0_i
    ,input           clk1_i
    ,input           rst1_i
    ,input  [ 10:0]  addr1_i
    ,input  [ 63:0]  data1_i
    ,input  [  7:0]  wr1_i

    // Outputs
    ,output [ 63:0]  data0_o
    ,output [ 63:0]  data1_o
);



//-----------------------------------------------------------------
// Dual Port RAM 8KB
// Mode: Read First
//-----------------------------------------------------------------
/* verilator lint_off MULTIDRIVEN */
reg [63:0]   ram [2047:0] /*verilator public*/;
/* verilator lint_on MULTIDRIVEN */

// 2026-06-09 SILICON FIX: defense-in-depth companion to tag-RAM fix.
// Force BRAM power-up to 0 via Vivado-recognised `initial` block (emits
// INIT_xx attrs in bitstream). Even if tag valid bit prevented false hits,
// any stale residual data would be benign.
integer ii;
initial begin
    for (ii = 0; ii < 2048; ii++) ram[ii] = 64'd0;
end

reg [63:0] ram_read0_q;
reg [63:0] ram_read1_q;

`ifdef BRAMCOLFIX
//-----------------------------------------------------------------
// BRAMCOLFIX — silicon dual-port BRAM cross-port collision fix
//
// PORT0 is read-only (addr0_i = data_addr_x_r, the X/next-stage index).
// PORT1 is the write port (addr1_i = data_addr_m_r, the M-stage index).
// During a line REFILL the cache core (l2_cache_core_vipt.sv:672-676) drives
// data_addr_x_r == data_addr_m_r while PORT1 actively writes the refill beat
// (wr1_i != 0). On a Xilinx 7-series TDP BRAM a same-address cross-port
// read-during-write returns UNDEFINED data on the read port, so PORT0 emits
// garbage on silicon. That garbage propagates through data0..3_data_out_m_w ->
// evict_data_w -> pmem_write_data_w into the next line written back to DRAM,
// corrupting evicted lines (silicon symptom: trailing record bytes duplicated
// in DRAM). Behavioral sim never sees it (the NBA read samples a clean array).
//
// The PORT0 read value during the refill collision cycles is a FUNCTIONAL
// DON'T-CARE (the evicted line was already captured during STATE_EVICT, where
// PORT1 is NOT writing; the data returned to the core on a hit comes from
// STATE_READ with a different index). So the fix only needs to make PORT0
// DETERMINISTIC, not match the (unused) old value. We byte-merge the PORT1
// write data into the PORT0 read on a same-address collision (Xilinx-native
// WRITE_FIRST bypass), eliminating the undefined cross-port read with ZERO
// added latency (still one synchronous read into ram_read0_q on the same
// edge) and no FSM/handshake change. With no collision rd0_d == ram[addr0_i],
// byte-identical to the original read, so it is inert in simulation.
// OUTPUT-side bypass form (Xilinx-recommended): keep the BRAM read CLEAN
// (ram_read0_q <= ram[addr0_i]) so Vivado still infers the dual-port BRAM,
// and register the cross-port collision context for a fabric WRITE_FIRST
// bypass applied on the registered read output below (data0_o). Functionally
// identical timing to a pre-register bypass (bypassed value appears at T+1),
// but does NOT break RAM inference (the prior in-read merge gave Synth 8-2914).
reg        col0_q;
reg [ 7:0] wr1c_q;
reg [63:0] data1c_q;

// Synchronous write + clean synchronous read (infers BRAM)
always @ (posedge clk0_i)
begin
     if (wr0_i[0]) ram[addr0_i][7:0]   <= data0_i[7:0];
    if (wr0_i[1]) ram[addr0_i][15:8]  <= data0_i[15:8];
    if (wr0_i[2]) ram[addr0_i][23:16] <= data0_i[23:16];
    if (wr0_i[3]) ram[addr0_i][31:24] <= data0_i[31:24];
    if (wr0_i[4]) ram[addr0_i][39:32] <= data0_i[39:32];
    if (wr0_i[5]) ram[addr0_i][47:40] <= data0_i[47:40];
    if (wr0_i[6]) ram[addr0_i][55:48] <= data0_i[55:48];
    if (wr0_i[7]) ram[addr0_i][63:56] <= data0_i[63:56];
    ram_read0_q <= ram[addr0_i];
    col0_q   <= (addr0_i == addr1_i);
    wr1c_q   <= wr1_i;
    data1c_q <= data1_i;
end
`else
// Synchronous write
always @ (posedge clk0_i)
begin
     if (wr0_i[0]) ram[addr0_i][7:0]   <= data0_i[7:0];
    if (wr0_i[1]) ram[addr0_i][15:8]  <= data0_i[15:8];
    if (wr0_i[2]) ram[addr0_i][23:16] <= data0_i[23:16];
    if (wr0_i[3]) ram[addr0_i][31:24] <= data0_i[31:24];
    if (wr0_i[4]) ram[addr0_i][39:32] <= data0_i[39:32];
    if (wr0_i[5]) ram[addr0_i][47:40] <= data0_i[47:40];
    if (wr0_i[6]) ram[addr0_i][55:48] <= data0_i[55:48];
    if (wr0_i[7]) ram[addr0_i][63:56] <= data0_i[63:56];
    ram_read0_q <= ram[addr0_i];
end
`endif

always @ (posedge clk1_i)
begin
      if (wr1_i[0]) ram[addr1_i][7:0]   <= data1_i[7:0];
    if (wr1_i[1]) ram[addr1_i][15:8]  <= data1_i[15:8];
    if (wr1_i[2]) ram[addr1_i][23:16] <= data1_i[23:16];
    if (wr1_i[3]) ram[addr1_i][31:24] <= data1_i[31:24];
    if (wr1_i[4]) ram[addr1_i][39:32] <= data1_i[39:32];
    if (wr1_i[5]) ram[addr1_i][47:40] <= data1_i[47:40];
    if (wr1_i[6]) ram[addr1_i][55:48] <= data1_i[55:48];
    if (wr1_i[7]) ram[addr1_i][63:56] <= data1_i[63:56];


    ram_read1_q <= ram[addr1_i];
end


`ifdef BRAMCOLFIX
// Fabric WRITE_FIRST cross-port bypass on the registered read output.
// On a same-address collision (registered as col0_q) the bytes PORT1 wrote
// (data1c_q, masked by wr1c_q) replace the undefined-on-silicon BRAM read,
// making PORT0 deterministic. Inert when col0_q==0 (== plain ram_read0_q).
reg [63:0] data0_byp;
always @ *
begin
    data0_byp = ram_read0_q;
    if (col0_q)
    begin
        if (wr1c_q[0]) data0_byp[7:0]   = data1c_q[7:0];
        if (wr1c_q[1]) data0_byp[15:8]  = data1c_q[15:8];
        if (wr1c_q[2]) data0_byp[23:16] = data1c_q[23:16];
        if (wr1c_q[3]) data0_byp[31:24] = data1c_q[31:24];
        if (wr1c_q[4]) data0_byp[39:32] = data1c_q[39:32];
        if (wr1c_q[5]) data0_byp[47:40] = data1c_q[47:40];
        if (wr1c_q[6]) data0_byp[55:48] = data1c_q[55:48];
        if (wr1c_q[7]) data0_byp[63:56] = data1c_q[63:56];
    end
end
assign data0_o = data0_byp;
`else
assign data0_o = ram_read0_q;
`endif
assign data1_o = ram_read1_q;



endmodule
