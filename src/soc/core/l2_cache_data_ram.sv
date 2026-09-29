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
initial begin ram_read0_q = 64'd0; ram_read1_q = 64'd0; end // 4-state: match silicon BRAM power-up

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
    // HPTW_STORE_ORDER_FIX (Layer 2, 2026-06-20): generalise the BRAMCOLFIX
    // cross-port WRITE_FIRST bypass to ANY same-row store-vs-read collision, not
    // just the refill context. PORT0 is the read port (the HPTW walk / load), PORT1
    // is the M-stage write port (the PTE store). On a same-address collision where
    // PORT1 is actually writing (|wr1_i), arm the bypass so the registered PORT0
    // read output delivers the freshly-stored bytes (WRITE_FIRST) instead of the
    // pre-store (READ-FIRST) value the silicon TDP BRAM emits. This kills the
    // spurious STALE external ack on a SelHPTW read of a just-stored line (the
    // create_linear_mapping hazard: stale-acks-seen). Zero added latency (still one
    // synchronous read into ram_read0_q on the same edge; the bypass merges on the
    // registered output below). Gating on (|wr1_i) means a pure same-row read-read
    // collision (no write) is NOT armed, so the read is byte-identical to the plain
    // BRAM read in that case. Macro-off keeps the BRAMCOLFIX arm = (addr0_i==addr1_i).
    col0_q   <= (addr0_i == addr1_i) && (|wr1_i);
    wr1c_q   <= wr1_i;
    data1c_q <= data1_i;
end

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


//-----------------------------------------------------------------
// L2_BRAM_OUTREG — BRAM output-register (DOA_REG) read stage (2026-07-28)
//
// SILICON FIX for the L2 load-return high-word drop. Vivado maps each 2Kx64
// data RAM to FOUR RAMB36 tiles x16 bits and (Synth 8-4480) does NOT merge an
// output register (DOA_REG=0) — so the RAMB read output is COMBINATIONAL and
// the 4 tiles' outputs skew tile-to-tile at the fabric capture edge, zeroing
// the upper 32 bits of a 64-bit load intermittently. Adding a SECOND read
// register stage (ram_read0_qq) that Vivado absorbs into the hard RAMB output
// register makes the 64-bit read launch from per-tile FLOPS (fast, consistent
// CLK-to-OUT), converting the un-timed comb skew into an STA-checkable
// register->mux->register path. Cost: +1 read latency on PORT0, threaded
// through the L2 core FSM in l2_cache_core_vipt.sv (see the L2_BRAM_OUTREG
// blocks there: registered way/word selects + a +1-delayed read-hit consume).
//
// PORT1 read output (ram_read1_q / data1_o) is left at 1-cycle: data1_o is
// unconnected on every instantiation in l2_cache_core_vipt.sv (evict data is
// read through PORT0's data0_o way-mux, not PORT1), so no PORT1 output register
// is needed and data1_o stays byte-identical.
//
// MACRO-OFF (L2_BRAM_OUTREG not defined): the *_eff aliases collapse to the
// original 1-cycle ram_read0_q / col0_q / wr1c_q / data1c_q and the output
// block is BYTE-IDENTICAL to the pre-fix source. The live HPTW_STORE_ORDER_FIX
// same-cycle bypass is only valid at the 1-cycle output timing, so it is gated
// OFF under L2_BRAM_OUTREG; the registered (col0_qq) WRITE_FIRST bypass carries
// the cross-port collision correctness at the +1 timing instead.
//-----------------------------------------------------------------

wire [63:0] ram_read0_eff = ram_read0_q;
wire        col0_eff      = col0_q;
wire [ 7:0] wr1c_eff      = wr1c_q;
wire [63:0] data1c_eff    = data1c_q;
// Fabric WRITE_FIRST cross-port bypass on the (possibly +1-registered) read
// output. On a same-address collision (registered as col0_eff) the bytes PORT1
// wrote (data1c_eff, masked by wr1c_eff) replace the undefined-on-silicon BRAM
// read, making PORT0 deterministic. Inert when col0_eff==0 (== plain read).
reg [63:0] data0_byp;
always @ *
begin
    data0_byp = ram_read0_eff;
    // HPTW_STORE_ORDER_FIX (Layer 2 corrected, 2026-06-20): SAME-CYCLE (combinational)
    // WRITE_FIRST cross-port bypass using the LIVE PORT1 write inputs, NOT the
    // registered col0_q/data1c_q. ROOT CAUSE the registered BRAMCOLFIX bypass missed
    // (tb_storewalk_latency probe): on a store-hit-vs-walk collision the PORT0 read
    // HITS and is CONSUMED (ack_r=1 -> data_rd_q latches data_r) on the SAME cycle
    // PORT1 presents the store write. The registered bypass (col0_q flopped) only
    // makes data0_o fresh the NEXT cycle, one cycle AFTER the stale data_r was already
    // latched -> stale external ack. Merging the LIVE data1_i (masked by the LIVE
    // wr1_i, gated on addr0_i==addr1_i) makes the PORT0 read output reflect PORT1's
    // store on the very cycle of the collision (true WRITE_FIRST), so the consume
    // edge captures the fresh PTE. Pure fabric logic on the BRAM read-output reg +
    // the live write inputs (does NOT touch the ram[] array, so no Synth-8-2914 BRAM
    // inference break). Composes with the registered bypass below (this takes
    // precedence on its bytes). Macro-off keeps only the registered bypass.
    // Under L2_BRAM_OUTREG the read output is +1-delayed, so this SAME-cycle live
    // merge would be one cycle ahead of the read it must correct -> it is gated off
    // and the registered col0_qq bypass (delayed to match) carries the WRITE_FIRST.
    if (addr0_i == addr1_i)
    begin
        if (wr1_i[0]) data0_byp[7:0]   = data1_i[7:0];
        if (wr1_i[1]) data0_byp[15:8]  = data1_i[15:8];
        if (wr1_i[2]) data0_byp[23:16] = data1_i[23:16];
        if (wr1_i[3]) data0_byp[31:24] = data1_i[31:24];
        if (wr1_i[4]) data0_byp[39:32] = data1_i[39:32];
        if (wr1_i[5]) data0_byp[47:40] = data1_i[47:40];
        if (wr1_i[6]) data0_byp[55:48] = data1_i[55:48];
        if (wr1_i[7]) data0_byp[63:56] = data1_i[63:56];
    end
    if (col0_eff)
    begin
        if (wr1c_eff[0]) data0_byp[7:0]   = data1c_eff[7:0];
        if (wr1c_eff[1]) data0_byp[15:8]  = data1c_eff[15:8];
        if (wr1c_eff[2]) data0_byp[23:16] = data1c_eff[23:16];
        if (wr1c_eff[3]) data0_byp[31:24] = data1c_eff[31:24];
        if (wr1c_eff[4]) data0_byp[39:32] = data1c_eff[39:32];
        if (wr1c_eff[5]) data0_byp[47:40] = data1c_eff[47:40];
        if (wr1c_eff[6]) data0_byp[55:48] = data1c_eff[55:48];
        if (wr1c_eff[7]) data0_byp[63:56] = data1c_eff[63:56];
    end
end
assign data0_o = data0_byp;
assign data1_o = ram_read1_q;



endmodule
