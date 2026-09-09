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
module l2_cache_data_ram_32
(
    // Inputs
     input           clk0_i
    ,input           rst0_i
    ,input  [ 10:0]  addr0_i
    ,input  [ 31:0]  data0_i
    ,input  [  3:0]  wr0_i
    ,input           clk1_i
    ,input           rst1_i
    ,input  [ 10:0]  addr1_i
    ,input  [ 31:0]  data1_i
    ,input  [  3:0]  wr1_i

    // Outputs
    ,output [ 31:0]  data0_o
    ,output [ 31:0]  data1_o
);



//-----------------------------------------------------------------
// Dual Port RAM 8KB
// Mode: Read First
//-----------------------------------------------------------------
`ifdef L2_SDP_DEPTHSPLIT
//-----------------------------------------------------------------
// L2_SDP_DEPTHSPLIT — depth-split Simple-Dual-Port ICACHE data RAM (2026-07-28)
//
// Same structural cure as the 64-bit D-cache l2_cache_data_ram.sv, applied to
// the 32-bit I-cache data RAM. Macro-off infers 2x RAMB36 x18 WIDTH-split (a
// 32-bit access assembled across 2 tiles). DEPTH-split into 4 banks of 512x32,
// each a single RAMB (SDP x36) tile: addr[10:9]=bank, addr[8:0]=row. A 32-bit
// read AND byte-write each touch ONE tile -> no cross-tile assembly on the
// instruction-fetch/refill path. 1-cycle latency, I-cache core FSM unchanged.
//-----------------------------------------------------------------
(* ram_style = "block", cascade_height = 1 *) reg [31:0] sdp_bank0 [0:511];
(* ram_style = "block", cascade_height = 1 *) reg [31:0] sdp_bank1 [0:511];
(* ram_style = "block", cascade_height = 1 *) reg [31:0] sdp_bank2 [0:511];
(* ram_style = "block", cascade_height = 1 *) reg [31:0] sdp_bank3 [0:511];

integer si_dr32;
initial begin
    for (si_dr32 = 0; si_dr32 < 512; si_dr32 = si_dr32 + 1) begin
        sdp_bank0[si_dr32] = 32'd0; sdp_bank1[si_dr32] = 32'd0;
        sdp_bank2[si_dr32] = 32'd0; sdp_bank3[si_dr32] = 32'd0;
    end
end

`ifdef verilator
/* verilator lint_off MULTIDRIVEN */
reg [31:0]   ram [2047:0] /*verilator public*/;
/* verilator lint_on MULTIDRIVEN */
integer mi_dr32;
initial begin
    for (mi_dr32 = 0; mi_dr32 < 2048; mi_dr32 = mi_dr32 + 1) ram[mi_dr32] = 32'd0;
end
`endif

reg [31:0] rdb0_q, rdb1_q, rdb2_q, rdb3_q;
reg [ 1:0] rbank_q;
initial begin rdb0_q = 32'd0; rdb1_q = 32'd0; rdb2_q = 32'd0; rdb3_q = 32'd0; rbank_q = 2'b0; end

reg [31:0] ram_read0_q;   // combinational 4:1 depth-mux of the registered bank reads
reg [31:0] ram_read1_q;   // Port1 read (data1_o) — unconnected on all instantiations
initial begin ram_read0_q = 32'd0; ram_read1_q = 32'd0; end

`ifdef BRAMCOLFIX
reg        col0_q;
reg [ 3:0] wr1c_q;
reg [31:0] data1c_q;
initial begin col0_q = 1'b0; wr1c_q = 4'b0; data1c_q = 32'd0; end
`endif

// PORT0 — read-only: register each bank read + the bank select (+ collision ctx).
always @ (posedge clk0_i)
begin
    rdb0_q  <= sdp_bank0[addr0_i[8:0]];
    rdb1_q  <= sdp_bank1[addr0_i[8:0]];
    rdb2_q  <= sdp_bank2[addr0_i[8:0]];
    rdb3_q  <= sdp_bank3[addr0_i[8:0]];
    rbank_q <= addr0_i[10:9];
`ifdef BRAMCOLFIX
    col0_q   <= (addr0_i == addr1_i);
    wr1c_q   <= wr1_i;
    data1c_q <= data1_i;
`endif
end

// 4:1 depth mux on the REGISTERED bank reads -> the 32-bit read comes from ONE tile.
always @ *
begin
    case (rbank_q)
    2'd0:    ram_read0_q = rdb0_q;
    2'd1:    ram_read0_q = rdb1_q;
    2'd2:    ram_read0_q = rdb2_q;
    2'd3:    ram_read0_q = rdb3_q;
    default: ram_read0_q = rdb0_q;
    endcase
end

// PORT1 — write-only, byte-granular, into the ONE bank selected by addr1[10:9].
always @ (posedge clk1_i)
begin
    case (addr1_i[10:9])
    2'd0: begin
        if (wr1_i[0]) sdp_bank0[addr1_i[8:0]][ 7: 0] <= data1_i[ 7: 0];
        if (wr1_i[1]) sdp_bank0[addr1_i[8:0]][15: 8] <= data1_i[15: 8];
        if (wr1_i[2]) sdp_bank0[addr1_i[8:0]][23:16] <= data1_i[23:16];
        if (wr1_i[3]) sdp_bank0[addr1_i[8:0]][31:24] <= data1_i[31:24];
    end
    2'd1: begin
        if (wr1_i[0]) sdp_bank1[addr1_i[8:0]][ 7: 0] <= data1_i[ 7: 0];
        if (wr1_i[1]) sdp_bank1[addr1_i[8:0]][15: 8] <= data1_i[15: 8];
        if (wr1_i[2]) sdp_bank1[addr1_i[8:0]][23:16] <= data1_i[23:16];
        if (wr1_i[3]) sdp_bank1[addr1_i[8:0]][31:24] <= data1_i[31:24];
    end
    2'd2: begin
        if (wr1_i[0]) sdp_bank2[addr1_i[8:0]][ 7: 0] <= data1_i[ 7: 0];
        if (wr1_i[1]) sdp_bank2[addr1_i[8:0]][15: 8] <= data1_i[15: 8];
        if (wr1_i[2]) sdp_bank2[addr1_i[8:0]][23:16] <= data1_i[23:16];
        if (wr1_i[3]) sdp_bank2[addr1_i[8:0]][31:24] <= data1_i[31:24];
    end
    2'd3: begin
        if (wr1_i[0]) sdp_bank3[addr1_i[8:0]][ 7: 0] <= data1_i[ 7: 0];
        if (wr1_i[1]) sdp_bank3[addr1_i[8:0]][15: 8] <= data1_i[15: 8];
        if (wr1_i[2]) sdp_bank3[addr1_i[8:0]][23:16] <= data1_i[23:16];
        if (wr1_i[3]) sdp_bank3[addr1_i[8:0]][31:24] <= data1_i[31:24];
    end
    endcase
`ifdef verilator
    if (wr1_i[0]) ram[addr1_i][ 7: 0] <= data1_i[ 7: 0];
    if (wr1_i[1]) ram[addr1_i][15: 8] <= data1_i[15: 8];
    if (wr1_i[2]) ram[addr1_i][23:16] <= data1_i[23:16];
    if (wr1_i[3]) ram[addr1_i][31:24] <= data1_i[31:24];
`endif
    ram_read1_q <= 32'd0;   // data1_o unused on all instantiations
end
`else
/* verilator lint_off MULTIDRIVEN */
reg [31:0]   ram [2047:0] /*verilator public*/;
/* verilator lint_on MULTIDRIVEN */

// SILICON FIX (2026-06-15, ported from D-cache l2_cache_data_ram.sv:62-68, 2026-06-09):
// Force BRAM power-up to 0 via a Vivado-recognised `initial` block (emits INIT_xx bitstream
// attributes). Without it the icache data BRAM powers up to undefined values on the FPGA;
// combined with un-zeroed tag VALID bits this yields false hits returning a foreign line's
// data. Sim defaults reg arrays to 0/X so this divergence is silicon-only.
integer ii_dr32;
initial begin
    for (ii_dr32 = 0; ii_dr32 < 2048; ii_dr32 = ii_dr32 + 1) ram[ii_dr32] = 32'd0;
end

reg [31:0] ram_read0_q;
reg [31:0] ram_read1_q;
initial begin ram_read0_q = 32'd0; ram_read1_q = 32'd0; end // 4-state: match silicon BRAM power-up

`ifdef BRAMCOLFIX
//-----------------------------------------------------------------
// BRAMCOLFIX — silicon dual-port BRAM cross-port collision fix (I-cache).
//
// Same root cause as the D-cache (l2_cache_data_ram.sv): PORT0 read
// (addr0_i = data_addr_x_r) collides with PORT1 write (addr1_i = data_addr_m_r)
// when the I-cache core (l2_cache_core_32_vipt.v:702-706) drives them equal
// during a line REFILL while PORT1 writes the refill beat. The 7-series TDP
// BRAM same-address cross-port read-during-write is UNDEFINED on silicon, so
// PORT0 emits garbage that can feed the eviction/return path. The PORT0 read
// value during the collision cycles is a FUNCTIONAL DON'T-CARE, so the fix only
// makes PORT0 DETERMINISTIC by byte-merging the PORT1 write data into the read
// on a same-address collision (Xilinx-native WRITE_FIRST bypass) with ZERO
// added latency and no FSM/handshake change. With no collision rd0_d ==
// ram[addr0_i], byte-identical to the original read -> inert in simulation.
// OUTPUT-side bypass form (Xilinx-recommended): keep the BRAM read CLEAN so
// Vivado still infers the dual-port BRAM, and register the cross-port collision
// context for a fabric WRITE_FIRST bypass on the registered read output below.
reg        col0_q;
reg [ 3:0] wr1c_q;
reg [31:0] data1c_q;

// Synchronous write + clean synchronous read (infers BRAM)
always @ (posedge clk0_i)
begin
    if (wr0_i[0])
        ram[addr0_i][7:0] <= data0_i[7:0];
    if (wr0_i[1])
        ram[addr0_i][15:8] <= data0_i[15:8];
    if (wr0_i[2])
        ram[addr0_i][23:16] <= data0_i[23:16];
    if (wr0_i[3])
        ram[addr0_i][31:24] <= data0_i[31:24];

    ram_read0_q <= ram[addr0_i];
    col0_q   <= (addr0_i == addr1_i);
    wr1c_q   <= wr1_i;
    data1c_q <= data1_i;
end
`else
// Synchronous write
always @ (posedge clk0_i)
begin
    if (wr0_i[0])
        ram[addr0_i][7:0] <= data0_i[7:0];
    if (wr0_i[1])
        ram[addr0_i][15:8] <= data0_i[15:8];
    if (wr0_i[2])
        ram[addr0_i][23:16] <= data0_i[23:16];
    if (wr0_i[3])
        ram[addr0_i][31:24] <= data0_i[31:24];

    ram_read0_q <= ram[addr0_i];
end
`endif

always @ (posedge clk1_i)
begin
    if (wr1_i[0])
        ram[addr1_i][7:0] <= data1_i[7:0];
    if (wr1_i[1])
        ram[addr1_i][15:8] <= data1_i[15:8];
    if (wr1_i[2])
        ram[addr1_i][23:16] <= data1_i[23:16];
    if (wr1_i[3])
        ram[addr1_i][31:24] <= data1_i[31:24];

    ram_read1_q <= ram[addr1_i];
end
`endif // L2_SDP_DEPTHSPLIT (else = macro-off original 2Kx32 TDP storage block)


`ifdef BRAMCOLFIX
// Fabric WRITE_FIRST cross-port bypass on the registered read output.
reg [31:0] data0_byp;
always @ *
begin
    data0_byp = ram_read0_q;
    if (col0_q)
    begin
        if (wr1c_q[0]) data0_byp[7:0]   = data1c_q[7:0];
        if (wr1c_q[1]) data0_byp[15:8]  = data1c_q[15:8];
        if (wr1c_q[2]) data0_byp[23:16] = data1c_q[23:16];
        if (wr1c_q[3]) data0_byp[31:24] = data1c_q[31:24];
    end
end
assign data0_o = data0_byp;
`else
assign data0_o = ram_read0_q;
`endif
assign data1_o = ram_read1_q;



endmodule
