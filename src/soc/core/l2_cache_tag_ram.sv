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
module l2_cache_tag_ram
(
    // Inputs
     input           clk0_i
    ,input           rst0_i
    ,input  [ 10:0]  addr0_i
    ,input           clk1_i
    ,input           rst1_i
    ,input  [ 10:0]  addr1_i
    ,input  [ 21:0]  data1_i
    ,input           wr1_i

    // Outputs
    ,output [ 21:0]  data0_o
);



//-----------------------------------------------------------------
// Tag RAM 4KB (2048 x 22)
// Mode: Write First
//-----------------------------------------------------------------
/* verilator lint_off MULTIDRIVEN */
reg [21:0]   ram [2047:0] /*verilator public*/;
/* verilator lint_on MULTIDRIVEN */

// 2026-06-09 SILICON FIX: Force BRAM power-up content to 0 so that the
// valid bit (bit 21) and dirty bit (bit 20) are NOT random on cold-boot.
// Without this, on real FPGA silicon the cache "hits" on random addresses
// with garbage data → wild JALR jumps in OpenSBI (PC observed at UART MMIO
// 0x20000004). Verilator/VCS sim hide this because their BRAM defaults to 0.
// Vivado recognises this `initial` block and emits INIT_xx bitstream
// attributes so BRAM powers up zeroed.
integer ii;
initial begin
    for (ii = 0; ii < 2048; ii++) ram[ii] = 22'd0;
end

reg [21:0] ram_read0_q;
initial ram_read0_q = 22'd0; // 4-state: match silicon BRAM power-up (sim faithfulness)

always @ (posedge clk1_i)
begin
    if (wr1_i)
        ram[addr1_i] <= data1_i;

    ram_read0_q <= ram[addr0_i];
end


reg data0_wr_q;
always @ (posedge clk1_i )
if (rst1_i)
    data0_wr_q <= 1'b0;
else
    data0_wr_q <= (|wr1_i) && (addr1_i == addr0_i);

reg [21:0] data0_bypass_q;
always @ (posedge clk1_i)
    data0_bypass_q <= data1_i;

assign data0_o = data0_wr_q ? data0_bypass_q : ram_read0_q;



endmodule

