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
module l2_cache_outport
//-----------------------------------------------------------------
// Params
//-----------------------------------------------------------------
#(
     parameter AXI_ID           = 0
)
//-----------------------------------------------------------------
// Ports
//-----------------------------------------------------------------
(
    // Inputs
     input           clk_i
    ,input           rst_i

    // Cache-side interface (256-bit wide)
    ,output          inport_accept_o
    ,output          inport_ack_o
    ,output          inport_error_o
    ,output [255:0]  inport_read_data_o
    ,input           inport_wr_i
    ,input           inport_rd_i
    ,input [ 31:0]   inport_addr_i
    ,input [255:0]   inport_write_data_i

    // AXI interface (64-bit wide, 4-beat bursts)
    ,input           outport_awready_i
    ,input           outport_wready_i
    ,input           outport_bvalid_i
    ,input  [  1:0]  outport_bresp_i
    ,input  [  3:0]  outport_bid_i
    ,input           outport_arready_i
    ,input           outport_rvalid_i
    ,input  [ 63:0]  outport_rdata_i
    ,input  [  1:0]  outport_rresp_i
    ,input  [  3:0]  outport_rid_i
    ,input           outport_rlast_i

    // Outputs
    ,output          outport_awvalid_o
    ,output [ 31:0]  outport_awaddr_o
    ,output [  3:0]  outport_awid_o
    ,output [  7:0]  outport_awlen_o
    ,output [  1:0]  outport_awburst_o
    ,output          outport_wvalid_o
    ,output [ 63:0]  outport_wdata_o
    ,output [  7:0]  outport_wstrb_o
    ,output          outport_wlast_o
    ,output          outport_bready_o
    ,output          outport_arvalid_o
    ,output [ 31:0]  outport_araddr_o
    ,output [  3:0]  outport_arid_o
    ,output [  7:0]  outport_arlen_o
    ,output [  1:0]  outport_arburst_o
    ,output          outport_rready_o

`ifdef RFLPROBE
    // RFLPROBE (2026-06-18): pure-observation taps of the REFILL/READ path so an
    // ILA can read off the stuck refill transaction at the create_linear silicon
    // hang. Combinational copies of existing FSM regs / AXI handshake wires — no
    // functional effect. Threaded up data_path -> rv64imac_top -> soc_top.
    ,output [ 31:0]  dbg_rf_araddr_o     // AR address the refill is fetching (= request_addr_w / read_addr_q)
    ,output          dbg_rf_arvalid_o    // outport_arvalid_o (we are asking for the refill)
    ,output          dbg_rf_arready_o    // outport_arready_i (was AR accepted this cycle)
    ,output          dbg_rf_rvalid_o     // outport_rvalid_i (an R beat is present)
    ,output          dbg_rf_rready_o     // outport_rready_o (always 1; sanity)
    ,output          dbg_rf_rlast_o      // outport_rlast_i (last beat of the burst)
    ,output [  1:0]  dbg_rf_rresp_o      // outport_rresp_i (R response code)
    ,output          dbg_rf_read_active_o// read_active_q (a read burst is in progress / stuck)
    ,output [  1:0]  dbg_rf_read_beat_o  // read_beat_q (how many R beats collected, 0-3)
    ,output          dbg_rf_read_done_o  // read_done_q (refill ack pulse = pmem_ack to the core)
    ,output          dbg_rf_read_error_o // read_error_q (bus error on the refill)
    ,output          dbg_rf_read_block_o // read_block_w (read held off by an in-flight write to same addr)
    ,output          dbg_rf_req_valid_o  // req_valid_w (a request is at the FIFO head)
    ,output          dbg_rf_req_rd_o     // request_rd_w (the head request is a READ)
    ,output          dbg_rf_req_accept_o // req_accept_w (the head request popped this cycle)
    ,output          dbg_rf_wr_active_o  // write_active_q (a write burst is in progress)
    ,output          dbg_rf_wr_pending_o // write_pending_q (waiting for B of a write)
    ,output [ 13:0]  dbg_rf_wdog_o       // read watchdog counter (low 14b; 0 if L2_OUTPORT_WDOG off)
    ,output          dbg_rf_retry_o      // read_retry_q (a re-issue is pending; 0 if WDOG off)
    ,output [  3:0]  dbg_rf_retry_cnt_o  // read_retry_cnt_q (0 if WDOG off)
    ,output          dbg_rf_giveup_o     // read_giveup_q (forced error completion; 0 if WDOG off)
`endif
);

//-----------------------------------------------------------------
// Request FIFO
//-----------------------------------------------------------------
wire         req_valid_w;
wire [31:0]  request_addr_w;
wire [255:0] request_data_w;
wire         request_rd_w;
wire         req_accept_w;

l2_cache_outport_fifo2
#(
     .WIDTH(256+32+1)
    ,.DEPTH(2)
    ,.ADDR_W(1)
)
u_req
(
     .clk_i(clk_i)
    ,.rst_i(rst_i)
    
    ,.push_i(inport_wr_i | inport_rd_i)
    ,.data_in_i({inport_rd_i, inport_write_data_i, inport_addr_i})
    ,.accept_o(inport_accept_o)

    ,.valid_o(req_valid_w)
    ,.data_out_o({request_rd_w, request_data_w, request_addr_w})
    ,.pop_i(req_accept_w)
);

//-----------------------------------------------------------------
// Write Burst Logic - 4 beats of 64-bit data
//-----------------------------------------------------------------
reg        awvalid_q;
reg        write_active_q;      // Write burst in progress
reg [1:0]  write_beat_q;        // Current write beat (0-3)
reg        write_pending_q;     // Waiting for write response
reg [31:0] write_addr_q;
reg [255:0] write_data_q;       // Latched write data for burst

// Latch write address for hazard detection
always @ (posedge clk_i)
if (rst_i)
    write_addr_q <= 32'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    write_addr_q <= request_addr_w;

// Latch write data when starting burst
always @ (posedge clk_i)
if (rst_i)
    write_data_q <= 256'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    write_data_q <= request_data_w;

// Write active - burst in progress
always @ (posedge clk_i)
if (rst_i)
    write_active_q <= 1'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    write_active_q <= 1'b1;
else if (write_active_q && outport_wready_i && outport_wvalid_o && (write_beat_q == 2'd3))
    write_active_q <= 1'b0;

// Write beat counter
always @ (posedge clk_i)
if (rst_i)
    write_beat_q <= 2'b0;
else if (!write_active_q)
    write_beat_q <= 2'b0;
else if (write_active_q && outport_wready_i && outport_wvalid_o)
    write_beat_q <= write_beat_q + 2'b1;

// Write pending - waiting for B channel response
always @ (posedge clk_i)
if (rst_i)
    write_pending_q <= 1'b0;
else if (write_active_q && outport_wready_i && outport_wvalid_o && (write_beat_q == 2'd3))
    write_pending_q <= 1'b1;
else if (outport_bvalid_i && outport_bready_o)
    write_pending_q <= 1'b0;
`ifdef L2_OUTPORT_WDOG
// Lost-B recovery: the W data has already been fully driven onto the bus (all 4
// beats accepted, wlast seen) before write_pending_q was set, so the write IS in
// flight to DDR. A lost B response only stalls the NEXT AW/W (write_pending_q
// gates the next burst). Timing out and safely COMPLETING the write here (drop
// write_pending_q) is correct: the data reached memory; only the acknowledgement
// was lost. The core was already early-acked (early_wr_ack_q) when the write was
// accepted, so no core-visible ack is fabricated — this purely unblocks the
// outport's next write.
else if (wr_wdog_to_w)
    write_pending_q <= 1'b0;
`endif

// AW channel valid - assert once at start of write
always @ (posedge clk_i)
if (rst_i)
    awvalid_q <= 1'b0;
else if (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q)
    awvalid_q <= 1'b1;
else if (outport_awready_i && awvalid_q)
    awvalid_q <= 1'b0;

// Write data mux - select 64-bit chunk based on beat counter
reg [63:0] write_data_mux_r;
always @ (*) begin
    case (write_beat_q)
        2'd0: write_data_mux_r = write_data_q[63:0];
        2'd1: write_data_mux_r = write_data_q[127:64];
        2'd2: write_data_mux_r = write_data_q[191:128];
        2'd3: write_data_mux_r = write_data_q[255:192];
    endcase
end

assign outport_awvalid_o = awvalid_q;
assign outport_awaddr_o  = write_addr_q;
assign outport_awid_o    = AXI_ID;
assign outport_awlen_o   = 8'd3;       // 4 beats (len = N-1)
assign outport_awburst_o = 2'b01;      // INCR
assign outport_wvalid_o  = write_active_q;
assign outport_wdata_o   = write_data_mux_r;
assign outport_wstrb_o   = 8'hFF;      // All 8 bytes enabled
assign outport_wlast_o   = (write_beat_q == 2'd3);

//-----------------------------------------------------------------
// L2_OUTPORT_WDOG — write-side lost-B recovery counter (macro-gated)
//-----------------------------------------------------------------
// Counts cycles spent in write_pending_q (waiting for B). Advances ONLY while a
// write response is outstanding; resets the instant B arrives (or no write is
// pending). On the normal path B returns in a few cycles and this never fires.
`ifdef L2_OUTPORT_WDOG
`ifndef L2_OUTPORT_WDOG_TIMEOUT
`define L2_OUTPORT_WDOG_TIMEOUT 4096
`endif
localparam WR_WDOG_CW = $clog2(`L2_OUTPORT_WDOG_TIMEOUT + 1);
reg [WR_WDOG_CW-1:0] wr_wdog_q;
wire wr_wdog_to_w = write_pending_q &&
                    (wr_wdog_q == WR_WDOG_CW'(`L2_OUTPORT_WDOG_TIMEOUT));
always @ (posedge clk_i)
if (rst_i)
    wr_wdog_q <= '0;
else if (!write_pending_q)
    wr_wdog_q <= '0;
else if (outport_bvalid_i && outport_bready_o)
    wr_wdog_q <= '0;
else if (wr_wdog_to_w)
    wr_wdog_q <= '0;
else
    wr_wdog_q <= wr_wdog_q + 1'b1;
`endif

//-----------------------------------------------------------------
// Read Burst Logic - 4 beats of 64-bit data
//-----------------------------------------------------------------
reg        read_active_q;       // Read burst in progress
reg [1:0]  read_beat_q;         // Current read beat (0-3)
reg [255:0] read_data_q;        // Collected read data
reg        read_done_q;         // Read complete, data ready
reg        read_error_q;        // Read error occurred

// Stop reads from reading uncommitted write data
wire read_block_w = (write_active_q || write_pending_q) && (write_addr_q == request_addr_w);

//-----------------------------------------------------------------
// L2_OUTPORT_WDOG — read-side lost-beat recovery (macro-gated)
//-----------------------------------------------------------------
// PROBLEM: this read FSM is strictly single-outstanding. read_active_q sets on
// the AR accept and clears ONLY on rlast; read_done_q (the cache's refill ack,
// pmem_ack) pulses ONLY on rlast. If ANY refill R beat (esp. the rlast beat) is
// lost on the L2<->CDC<->MIG path, read_active_q sticks high forever, the cache
// stays in STATE_REFILL forever -> the silicon create_linear boot wedge.
//
// RECOVERY (provably correct, NOT masking): a lost READ refill beat is safely
// recovered by RE-ISSUING the read. The refilled line is only committed to the
// cache RAM on the single read_done_q pulse (l2_cache_core_vipt.sv: the whole
// 256-bit line is written when pmem_ack_w pulses in STATE_REFILL). So as long as
// we NEVER pulse read_done_q on a partial/aborted burst and DO collect a full,
// fresh 4-beat burst before pulsing it, the re-fetched data is authoritative and
// correct. On timeout we: clear read_active_q, reset the beat counter and the
// partially-collected read_data_q, re-drive AR from the LATCHED read address
// (the FIFO has already popped the request at the first AR accept, so we cannot
// rely on the FIFO head), and try again — up to L2_OUTPORT_WDOG_RETRIES times.
// After the retry budget is exhausted we FORCE a completion with read_error_q=1
// so the core takes a VISIBLE bus fault instead of a silent permanent hang.
//
// Cost when no fault: the watchdog counter advances ONLY while read_active_q is
// set and a beat is overdue; on the normal path rlast clears read_active_q in a
// handful of cycles and the counter resets — zero steady-state / fast-path cost.
`ifdef L2_OUTPORT_WDOG
`ifndef L2_OUTPORT_WDOG_TIMEOUT
`define L2_OUTPORT_WDOG_TIMEOUT 4096
`endif
`ifndef L2_OUTPORT_WDOG_RETRIES
`define L2_OUTPORT_WDOG_RETRIES 3
`endif
localparam RD_WDOG_CW = $clog2(`L2_OUTPORT_WDOG_TIMEOUT + 1);

reg  [RD_WDOG_CW-1:0] rd_wdog_q;       // counts cycles a read burst is stuck
reg  [31:0]           read_addr_q;     // latched read base addr for re-issue
reg                   read_retry_q;    // a re-issue is pending (re-drive AR)
reg  [3:0]            read_retry_cnt_q;// number of retries already attempted
reg                   read_giveup_q;   // 1-cycle: force error completion

// Watchdog fires when the active read has made no progress for the full window.
wire rd_wdog_to_w = read_active_q &&
                    (rd_wdog_q == RD_WDOG_CW'(`L2_OUTPORT_WDOG_TIMEOUT));
// Retry budget still available?
wire rd_retry_ok_w = (read_retry_cnt_q < 4'(`L2_OUTPORT_WDOG_RETRIES));

always @ (posedge clk_i)
if (rst_i)
    rd_wdog_q <= '0;
else if (!read_active_q)
    rd_wdog_q <= '0;                                  // not in a burst -> reset
else if (read_active_q && outport_rvalid_i)
    rd_wdog_q <= '0;                                  // progress -> reset
else if (rd_wdog_to_w)
    rd_wdog_q <= '0;
else
    rd_wdog_q <= rd_wdog_q + 1'b1;

// Latch the read base address whenever an AR is accepted, so a retry can
// re-drive AR after the request FIFO has popped.
always @ (posedge clk_i)
if (rst_i)
    read_addr_q <= 32'b0;
else if (outport_arvalid_o && outport_arready_i)
    read_addr_q <= outport_araddr_o;

// Pending-retry flag: set on a timeout when retries remain, cleared when the
// re-issued AR is accepted (read_active_q goes high again).
always @ (posedge clk_i)
if (rst_i)
    read_retry_q <= 1'b0;
else if (rd_wdog_to_w && rd_retry_ok_w)
    read_retry_q <= 1'b1;
else if (read_retry_q && outport_arready_i)        // re-issued AR accepted
    read_retry_q <= 1'b0;

// Count retries; clear when a burst COMPLETES (rlast) or is given up.
always @ (posedge clk_i)
if (rst_i)
    read_retry_cnt_q <= 4'b0;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_retry_cnt_q <= 4'b0;                        // clean completion
else if (read_giveup_q)
    read_retry_cnt_q <= 4'b0;                        // gave up -> reset for next
else if (rd_wdog_to_w && rd_retry_ok_w)
    read_retry_cnt_q <= read_retry_cnt_q + 4'b1;     // count this retry

// Give-up: 1-cycle pulse when the watchdog fires with no retries left. Forces a
// completion with read_error_q=1 (visible bus fault).
always @ (posedge clk_i)
if (rst_i)
    read_giveup_q <= 1'b0;
else
    read_giveup_q <= rd_wdog_to_w && !rd_retry_ok_w;
`endif

`ifdef SBEAT_FILL
// =====================================================================
// SINGLE-BEAT line fill (bug#4: the real Xilinx-MIG DDR2 returns CORRUPT
// data on a 4-beat INCR burst read on silicon — HW-confirmed, documented
// at run_synthesis_y2.tcl:90-94. Single-beat reads are proven good.) The
// icache outport (l2_cache_outport_32.v) already does this; this is the
// IDENTICAL scheme adapted to the 64-bit D-outport: the 256-bit line is
// 4 x 64-bit beats, so the 4 single-beat ARs are at base+0/8/16/24 — the
// SAME base+beat*8 arithmetic as the icache.
//
// We issue 4 separate arlen=0 (single-beat) reads. read_active_q tracks a
// single AR outstanding: it sets on the AR accept and clears on THAT AR's
// single R beat (rvalid). read_beat_q (0-3) persists across the 4 ARs and
// selects both which 64-bit slot of read_data_q gets the beat AND the AR
// address offset (base + {read_beat_q,3'b0}). read_done_q pulses when the
// 4th (read_beat_q==3) beat lands, assembling the full 256-bit line. AR
// re-issues for the next beat when not active and not done. rlast is
// ignored (each single beat is implicitly its own last). The L2_OUTPORT_WDOG
// read-side retry/give-up logic is NOT used in this path (single-beat reads
// don't have the lost-rlast wedge mode the watchdog targets); the watchdog
// counter regs still exist but the SBEAT FSM never consults them.
// =====================================================================

// AR outstanding: set on accept, clear on its single R beat.
always @ (posedge clk_i)
if (rst_i)
    read_active_q <= 1'b0;
else if (outport_arvalid_o && outport_arready_i)
    read_active_q <= 1'b1;
else if (read_active_q && outport_rvalid_i)
    read_active_q <= 1'b0;

// Beat index 0-3, persists across the 4 single-beat ARs of one line fill.
always @ (posedge clk_i)
if (rst_i)
    read_beat_q <= 2'b0;
else if (read_done_q || !req_valid_w || !request_rd_w)
    read_beat_q <= 2'b0;
else if (read_active_q && outport_rvalid_i)
    read_beat_q <= read_beat_q + 2'b1;

// Collect each single beat into its 64-bit slot (base+0/8/16/24).
always @ (posedge clk_i)
if (rst_i)
    read_data_q <= 256'b0;
else if (read_active_q && outport_rvalid_i && outport_rready_o) begin
    case (read_beat_q)
        2'd0: read_data_q[63:0]    <= outport_rdata_i;
        2'd1: read_data_q[127:64]  <= outport_rdata_i;
        2'd2: read_data_q[191:128] <= outport_rdata_i;
        2'd3: read_data_q[255:192] <= outport_rdata_i;
    endcase
end

// Done: pulse when the 4th (last) single beat lands.
always @ (posedge clk_i)
if (rst_i)
    read_done_q <= 1'b0;
else
    read_done_q <= (read_active_q && outport_rvalid_i && (read_beat_q == 2'd3));

// Error tracking: sticky across the 4 beats of one fill, cleared at idle.
always @ (posedge clk_i)
if (rst_i)
    read_error_q <= 1'b0;
else if (!req_valid_w || !request_rd_w)
    read_error_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && (|outport_rresp_i))
    read_error_q <= 1'b1;

// AR for the NEXT beat: re-issue when not active and the line isn't done.
assign outport_arvalid_o = req_valid_w & request_rd_w & ~read_active_q & ~read_done_q & ~read_block_w;
assign outport_araddr_o  = request_addr_w + {27'd0, read_beat_q, 3'd0};
assign outport_arid_o    = AXI_ID;
assign outport_arlen_o   = 8'd0;       // SINGLE beat
assign outport_arburst_o = 2'b01;      // INCR (len 0 -> single transfer)

//-----------------------------------------------------------------
// Request Pop
//-----------------------------------------------------------------
// single-beat fill: pop the read request only when the whole 256-bit line
// is assembled (read_done_q), NOT per-AR (the request stays at the FIFO
// head across all 4 ARs so request_addr_w is stable for the address math).
assign req_accept_w = request_rd_w ? read_done_q :
                                     (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q);
`else
// Read active - burst in progress
always @ (posedge clk_i)
if (rst_i)
    read_active_q <= 1'b0;
`ifdef L2_OUTPORT_WDOG
// Re-issue path: when a retry is pending and the AR is (re-)accepted, restart
// the burst. (The request is no longer in the FIFO; we re-drive AR ourselves.)
else if (read_retry_q && outport_arready_i)
    read_active_q <= 1'b1;
else if (req_valid_w && request_rd_w && !read_active_q && !read_done_q && !read_retry_q && outport_arready_i && !read_block_w)
    read_active_q <= 1'b1;
// Watchdog timeout: abort the stuck burst (do NOT pulse read_done_q). Whether we
// retry or give up, read_active_q drops here; a retry re-asserts it next cycle.
else if (read_active_q && rd_wdog_to_w)
    read_active_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_active_q <= 1'b0;
`else
else if (req_valid_w && request_rd_w && !read_active_q && !read_done_q && outport_arready_i && !read_block_w)
    read_active_q <= 1'b1;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_active_q <= 1'b0;
`endif

// Read beat counter
always @ (posedge clk_i)
if (rst_i)
    read_beat_q <= 2'b0;
else if (!read_active_q)
    read_beat_q <= 2'b0;
else if (read_active_q && outport_rvalid_i)
    read_beat_q <= read_beat_q + 2'b1;

// Collect read data - shift in 64-bit chunks
always @ (posedge clk_i)
if (rst_i)
    read_data_q <= 256'b0;
`ifdef L2_OUTPORT_WDOG
// On a watchdog abort, discard the partially-collected line so a retry starts
// clean (no stale beats can survive into the re-fetched line).
else if (read_active_q && rd_wdog_to_w)
    read_data_q <= 256'b0;
`endif
// changes by ali
// else if (read_active_q && outport_rvalid_i) begin
else if (read_active_q && outport_rvalid_i && outport_rready_o) begin
    case (read_beat_q)
        2'd0: read_data_q[63:0]    <= outport_rdata_i;
        2'd1: read_data_q[127:64]  <= outport_rdata_i;
        2'd2: read_data_q[191:128] <= outport_rdata_i;
        2'd3: read_data_q[255:192] <= outport_rdata_i;
    endcase
end

// Read done - pulse when last beat received
always @ (posedge clk_i)
if (rst_i)
    read_done_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_done_q <= 1'b1;
`ifdef L2_OUTPORT_WDOG
// Give-up completion: retry budget exhausted. Force a single ack so the core
// sees a VISIBLE bus error (read_error_q below) instead of wedging forever.
else if (read_giveup_q)
    read_done_q <= 1'b1;
`endif
else
    read_done_q <= 1'b0;

// Read error tracking
always @ (posedge clk_i)
if (rst_i)
    read_error_q <= 1'b0;
`ifdef L2_OUTPORT_WDOG
// Raise error on give-up so the forced read_done_q completion is flagged as a
// bus error to the core; hold it through the read_done_q pulse, then clear.
else if (read_giveup_q)
    read_error_q <= 1'b1;
else if (read_done_q)
    read_error_q <= 1'b0;
`endif
else if (!read_active_q)
    read_error_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && (|outport_rresp_i))
    read_error_q <= 1'b1;

`ifdef L2_OUTPORT_WDOG
// AR is driven for (a) the normal first request straight from the FIFO head, OR
// (b) a re-issue from the latched read address after a watchdog abort. A retry
// AR must NOT be gated by read_done_q (it isn't a fresh FIFO request).
assign outport_arvalid_o = read_retry_q ? 1'b1 :
                           (req_valid_w & request_rd_w & ~read_active_q & ~read_done_q & ~read_block_w);
assign outport_araddr_o  = read_retry_q ? read_addr_q : request_addr_w;
`else
assign outport_arvalid_o = req_valid_w & request_rd_w & ~read_active_q & ~read_done_q & ~read_block_w;
assign outport_araddr_o  = request_addr_w;
`endif
assign outport_arid_o    = AXI_ID;
assign outport_arlen_o   = 8'd3;       // 4 beats (len = N-1)
assign outport_arburst_o = 2'b01;      // INCR

//-----------------------------------------------------------------
// Request Pop
//-----------------------------------------------------------------
// Pop read request when AR is accepted
// Pop write request when AW is accepted (beginning of write burst)
`ifdef L2_OUTPORT_WDOG
// A RETRY AR (read_retry_q) re-drives the bus from the latched address; the
// request was already popped on the first AR accept, so it must NOT pop again.
assign req_accept_w = request_rd_w ? (outport_arvalid_o & outport_arready_i & ~read_retry_q) :
                                     (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q);
`else
assign req_accept_w = request_rd_w ? (outport_arvalid_o & outport_arready_i) :
                                     (req_valid_w && !request_rd_w && !write_active_q && !write_pending_q);
`endif
`endif

//--------------------------------------------------------------------
// Response
//--------------------------------------------------------------------
assign outport_rready_o = 1'b1;
assign outport_bready_o = 1'b1;

// Early write ack - ack write when burst starts (posted write)
reg early_wr_ack_q;
always @ (posedge clk_i)
if (rst_i)
    early_wr_ack_q <= 1'b0;
else
    early_wr_ack_q <= inport_wr_i & inport_accept_o;

assign inport_ack_o       = read_done_q | early_wr_ack_q;
assign inport_error_o     = read_done_q ? read_error_q : 1'b0;
assign inport_read_data_o = read_data_q;

`ifdef RFLPROBE
//-----------------------------------------------------------------
// RFLPROBE — refill/read-path observation taps (no functional effect)
//-----------------------------------------------------------------
assign dbg_rf_araddr_o      = outport_araddr_o;
assign dbg_rf_arvalid_o     = outport_arvalid_o;
assign dbg_rf_arready_o     = outport_arready_i;
assign dbg_rf_rvalid_o      = outport_rvalid_i;
assign dbg_rf_rready_o      = outport_rready_o;
assign dbg_rf_rlast_o       = outport_rlast_i;
assign dbg_rf_rresp_o       = outport_rresp_i;
assign dbg_rf_read_active_o = read_active_q;
assign dbg_rf_read_beat_o   = read_beat_q;
assign dbg_rf_read_done_o   = read_done_q;
assign dbg_rf_read_error_o  = read_error_q;
assign dbg_rf_read_block_o  = read_block_w;
assign dbg_rf_req_valid_o   = req_valid_w;
assign dbg_rf_req_rd_o      = request_rd_w;
assign dbg_rf_req_accept_o  = req_accept_w;
assign dbg_rf_wr_active_o   = write_active_q;
assign dbg_rf_wr_pending_o  = write_pending_q;
`ifdef L2_OUTPORT_WDOG
// rd_wdog_q is RD_WDOG_CW bits ($clog2(TIMEOUT+1)); zero-extend to the 14b probe.
assign dbg_rf_wdog_o        = 14'(rd_wdog_q);
assign dbg_rf_retry_o       = read_retry_q;
assign dbg_rf_retry_cnt_o   = read_retry_cnt_q;
assign dbg_rf_giveup_o      = read_giveup_q;
`else
assign dbg_rf_wdog_o        = 14'b0;
assign dbg_rf_retry_o       = 1'b0;
assign dbg_rf_retry_cnt_o   = 4'b0;
assign dbg_rf_giveup_o      = 1'b0;
`endif
`endif

endmodule

//-----------------------------------------------------------------
// FIFO
//-----------------------------------------------------------------
module l2_cache_outport_fifo2

//-----------------------------------------------------------------
// Params
//-----------------------------------------------------------------
#(
    parameter WIDTH   = 8,
    parameter DEPTH   = 4,
    parameter ADDR_W  = 2
)
//-----------------------------------------------------------------
// Ports
//-----------------------------------------------------------------
(
    // Inputs
     input               clk_i
    ,input               rst_i
    ,input  [WIDTH-1:0]  data_in_i
    ,input               push_i
    ,input               pop_i

    // Outputs
    ,output [WIDTH-1:0]  data_out_o
    ,output              accept_o
    ,output              valid_o
);

//-----------------------------------------------------------------
// Local Params
//-----------------------------------------------------------------
localparam COUNT_W = ADDR_W + 1;

//-----------------------------------------------------------------
// Registers
//-----------------------------------------------------------------
reg [WIDTH-1:0]         ram [DEPTH-1:0];
reg [ADDR_W-1:0]        rd_ptr;
reg [ADDR_W-1:0]        wr_ptr;
reg [COUNT_W-1:0]       count;

//-----------------------------------------------------------------
// Sequential
//-----------------------------------------------------------------
always @ (posedge clk_i )
if (rst_i)
begin
    count   <= {(COUNT_W) {1'b0}};
    rd_ptr  <= {(ADDR_W) {1'b0}};
    wr_ptr  <= {(ADDR_W) {1'b0}};
end
else
begin
    // Push
    if (push_i & accept_o)
    begin
        ram[wr_ptr] <= data_in_i;
        wr_ptr      <= wr_ptr + 1;
    end

    // Pop
    if (pop_i & valid_o)
        rd_ptr      <= rd_ptr + 1;

    // Count up
    if ((push_i & accept_o) & ~(pop_i & valid_o))
        count <= count + 1;
    // Count down
    else if (~(push_i & accept_o) & (pop_i & valid_o))
        count <= count - 1;
end

//-------------------------------------------------------------------
// Combinatorial
//-------------------------------------------------------------------
/* verilator lint_off WIDTH */
assign accept_o   = (count != DEPTH);
assign valid_o    = (count != 0);
/* verilator lint_on WIDTH */

assign data_out_o = ram[rd_ptr];



endmodule

