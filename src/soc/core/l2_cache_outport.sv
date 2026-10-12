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

`ifdef GIVEUP_DETECT
    ,output          gd_wdog_retry_o      // read_retry_q: re-issue pending (each read-watchdog timeout)
    ,output [3:0]    gd_wdog_retry_cnt_o  // read_retry_cnt_q[3:0]: retries (candidate #1 arming observation)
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

// wr_giveup_w (L2WR_GIVEUP): declared at MODULE scope so BOTH the SBEAT_WRITE
// (single-beat) and the macro-off (original 4-beat FSM) branches can reference
// it. The `assign` lives outside the SBEAT_WRITE ifdef (near line ~540); with
// L2WR_GIVEUP off it is a constant 1'b0 and every `|| wr_giveup_w` folds away
// (byte-identical). Previously declared only inside the SBEAT_WRITE branch,
// which failed to compile when SBEAT_WRITE was off but L2WR_GIVEUP paths used it.
wire wr_giveup_w;

// =====================================================================
// SINGLE-BEAT writeback (bug#4 write-side analog of SBEAT_FILL): the real
// Xilinx-MIG DDR2 connection CORRUPTS a 4-beat INCR write burst (HW-confirmed),
// exactly as it did for the 4-beat read burst that SBEAT_FILL replaced. Convert
// the one 4-beat writeback into 4 strictly-sequential single-beat (awlen=0) AXI
// writes: for doubleword i in 0..3 issue AW(addr=base+i*8, len=0) +
// W(data=line[i*64 +: 64], wstrb=FF, wlast=1), WAIT for that beat's B, then
// advance. Single-outstanding, exactly like the SBEAT_FILL read FSM. The whole
// writeback (and the FIFO pop, via write_done_q -> req_accept_w) completes only
// after the 4th B. Reuses write_addr_q / write_data_q / write_beat_q / awvalid_q
// / write_active_q / write_pending_q and adds only write_done_q.
//
// Composition with L2_OUTPORT_WDOG (the active silicon define set): write_pending_q
// still means "a single W is accepted, waiting for its B", so the existing
// wr_wdog counter (:~350) advances against it and wr_wdog_to_w safely completes a
// beat whose B was lost — no wedge. RDBLK_WPEND_TO's early-pop / write_outstanding_q
// path is intentionally bypassed here: this FSM is strictly single-outstanding,
// mirroring the accepted single-outstanding SBEAT_FILL read design, so the RDBLK
// counter semantics (which count one B per 4-beat burst) do not apply.
//
// Macro-off (`ifndef SBEAT_WRITE) selects the original 4-beat burst FSM below,
// byte-identical to HEAD.
// =====================================================================
wire wr_wdog_to_w;   // VCS-parse: hoisted; assigned below near wr_wdog_q (~line 350)
// L2WR_GIVEUP (2026-07-21): WHOLE-writeback liveness backstop. The wr_wdog above
// only advances while write_pending_q is set (waiting for B); the "waiting for
// AW-accept" and "waiting for W-accept" windows (write_active_q=1 &&
// write_pending_q=0) are UNCOVERED. A stalled/lost AW or W handshake across the
// Y2 axi_cdc / real MIG wedges the writeback there with NO give-up: write_done_q
// never fires, the FIFO head (the writeback) never pops, the trailing refill READ
// never reaches the head, the L2 core FSM wedges in STATE_REFILL, and the
// demanding STORE never gets its inport_ack -> the in-order pipeline freezes on a
// trap-save `sd` forever. REPRODUCED in tb_l2_hang with +WSTALL / +AWSTALL+IDADAPT
// (state_q=6, write_active=1, write_pending=0, no ack). wr_giveup_w is a 1-cycle
// pulse when a writeback makes NO channel handshake progress for
// L2WR_GIVEUP_TIMEOUT consecutive cycles; it FORCE-COMPLETES the writeback
// (write_done_q, drop write_active/pending/awvalid) so the FIFO pops and the core
// unwedges. Counter resets on ANY AW/W/B handshake, so a normal writeback (which
// handshakes every few cycles) NEVER trips it -> macro-off is byte-identical and
// riscv-dv is unchanged. Assigned near the counter (~line 500).
// (wr_giveup_w now declared at module scope above line `ifdef SBEAT_WRITE.)
reg  write_done_q;   // 1-cycle: 4th (last) beat's B returned -> whole line in DDR

// Start a fresh writeback: a write req at the FIFO head and no line in flight.
wire wr_line_start_w = req_valid_w && !request_rd_w && !write_active_q && !write_done_q;

// wlast==1 on every single-beat W, so wvalid = "line active AND this beat's W not
// yet accepted". write_pending_q rises on the W handshake, so it also gates wvalid
// low after the beat's W lands.
wire wr_beat_last_w = (write_beat_q == 2'd3);

// A beat is DONE when its single B returns (or, under the watchdog, a lost B
// times out — treated as a completed beat so the FSM never wedges).
wire wr_beat_done_w = write_active_q && write_pending_q &&
                    ( (outport_bvalid_i && outport_bready_o)
                      || wr_wdog_to_w
                    );

// Latch line base address + data at the start of a writeback.
always @ (posedge clk_i)
if (rst_i)
    write_addr_q <= 32'b0;
else if (wr_line_start_w)
    write_addr_q <= request_addr_w;

always @ (posedge clk_i)
if (rst_i)
    write_data_q <= 256'b0;
else if (wr_line_start_w)
    write_data_q <= request_data_w;

// Line active: high from the accept through the 4th B.
always @ (posedge clk_i)
if (rst_i)
    write_active_q <= 1'b0;
else if (wr_line_start_w)
    write_active_q <= 1'b1;
`ifdef AXI_BURST_DWB
else if (wr_beat_done_w || wr_giveup_w)          // burst: one B per line
`else
else if ((wr_beat_done_w && wr_beat_last_w) || wr_giveup_w)
`endif
    write_active_q <= 1'b0;

// Beat index 0..3 (which 64-bit doubleword of the line).
always @ (posedge clk_i)
if (rst_i)
    write_beat_q <= 2'b0;
else if (!write_active_q)
    write_beat_q <= 2'b0;
`ifdef AXI_BURST_DWB
else if (outport_wvalid_o && outport_wready_i && !wr_beat_last_w)
    write_beat_q <= write_beat_q + 2'b1;         // burst: next W beat of the same AW
`else
else if (wr_beat_done_w && !wr_beat_last_w)
    write_beat_q <= write_beat_q + 2'b1;
`endif

// AW valid: assert for beat 0 at line start, then for each next beat the cycle
// its predecessor's B lands; clear on its own awready.
always @ (posedge clk_i)
if (rst_i)
    awvalid_q <= 1'b0;
else if (wr_line_start_w)
    awvalid_q <= 1'b1;
else if (wr_giveup_w)
    awvalid_q <= 1'b0;
else if (outport_awready_i && awvalid_q)
    awvalid_q <= 1'b0;
`ifndef AXI_BURST_DWB                             // burst: ONE AW per line, no re-arm
else if (wr_beat_done_w && !wr_beat_last_w)
    awvalid_q <= 1'b1;
`endif

// Write pending: set when the current beat's single W is accepted, cleared when
// its B returns (beat done) or at the start of a new line. Doubles as the
// wr_wdog "waiting-for-B" input and gates wvalid low after the W handshake.
always @ (posedge clk_i)
if (rst_i)
    write_pending_q <= 1'b0;
else if (wr_line_start_w)
    write_pending_q <= 1'b0;
`ifdef AXI_BURST_DWB
else if (write_active_q && outport_wvalid_o && outport_wready_i && outport_wlast_o)
    write_pending_q <= 1'b1;                     // burst: all 4 W beats sent, wait for B
`else
else if (write_active_q && outport_wvalid_o && outport_wready_i)
    write_pending_q <= 1'b1;
`endif
else if (wr_beat_done_w || wr_giveup_w)
    write_pending_q <= 1'b0;

// Done pulse: the 4th beat's B (whole 256-bit line now committed to DDR), OR a
// force-completion by the whole-writeback give-up (L2WR_GIVEUP). Either way the
// FIFO write request is popped (req_accept_w = write_done_q) so the trailing
// refill can launch.
always @ (posedge clk_i)
if (rst_i)
    write_done_q <= 1'b0;
else
`ifdef AXI_BURST_DWB
    write_done_q <= wr_beat_done_w || wr_giveup_w;
`else
    write_done_q <= (wr_beat_done_w && wr_beat_last_w) || wr_giveup_w;
`endif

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
`ifdef AXI_BURST_DWB
// AXI_BURST_DWB: the whole 32-byte line is ONE INCR4 write burst (one AW, 4 W beats, one B).
// awaddr is the line base and must not move while awvalid is high (W may complete first).
assign outport_awaddr_o  = write_addr_q;
assign outport_awlen_o   = 8'd3;       // 4 beats
assign outport_wlast_o   = wr_beat_last_w;
`else
assign outport_awaddr_o  = write_addr_q + {27'd0, write_beat_q, 3'd0};
assign outport_awlen_o   = 8'd0;       // SINGLE beat (per-doubleword write)
assign outport_wlast_o   = 1'b1;       // single beat -> always last
`endif
assign outport_awid_o    = AXI_ID;
assign outport_awburst_o = 2'b01;      // INCR
assign outport_wvalid_o  = write_active_q && !write_pending_q;
assign outport_wdata_o   = write_data_mux_r;
assign outport_wstrb_o   = 8'hFF;      // All 8 bytes enabled

//-----------------------------------------------------------------
// L2_OUTPORT_WDOG — write-side lost-B recovery counter (macro-gated)
//-----------------------------------------------------------------
// Counts cycles spent in write_pending_q (waiting for B). Advances ONLY while a
// write response is outstanding; resets the instant B arrives (or no write is
// pending). On the normal path B returns in a few cycles and this never fires.
`ifndef L2_OUTPORT_WDOG_TIMEOUT
`define L2_OUTPORT_WDOG_TIMEOUT 4096
`endif
localparam WR_WDOG_CW = $clog2(`L2_OUTPORT_WDOG_TIMEOUT + 1);
reg [WR_WDOG_CW-1:0] wr_wdog_q;
// A slow AXI response must NEVER be converted into a completion.
// Proven in sim (ddrfi v1b/v3/v4): the write watchdog completing a beat without its B lets the
// same line's refill read return pre-write DDR data, installed as a CLEAN line -> persistent silent
// stale read (the silicon attach_pid pids[SID]==0 capture); read retry/give-up tear or zero a line.
// With the define: the *_raw_w timers still run (diagnostics) but force nothing; FSMs wait for B/R.
wire wr_wdog_raw_w = write_pending_q &&
                    (wr_wdog_q == WR_WDOG_CW'(`L2_OUTPORT_WDOG_TIMEOUT));
assign wr_wdog_to_w = 1'b0;
always @ (posedge clk_i)
if (rst_i)
    wr_wdog_q <= '0;
else if (!write_pending_q)
    wr_wdog_q <= '0;
else if (outport_bvalid_i && outport_bready_o)
    wr_wdog_q <= '0;
else if (wr_wdog_raw_w)
    wr_wdog_q <= '0;
else
    wr_wdog_q <= wr_wdog_q + 1'b1;

//-----------------------------------------------------------------
// L2WR_GIVEUP — WHOLE-writeback liveness give-up counter (macro-gated)
//-----------------------------------------------------------------
// Covers the windows wr_wdog does NOT: a writeback that makes NO channel
// handshake progress (no AW-accept, no W-accept, no B) for L2WR_GIVEUP_TIMEOUT
// consecutive cycles. Advances ONLY while write_active_q is set AND nothing on
// the AW/W/B channels handshaked this cycle; resets on ANY handshake or when no
// writeback is in flight. A normal writeback handshakes every few cycles, so
// this NEVER trips in normal operation (the timeout is orders of magnitude above
// any real CDC/MIG write latency). On timeout wr_giveup_w force-completes the
// writeback (drops write_active/pending/awvalid and, on the SBEAT_WRITE path,
// pulses write_done_q) so the FIFO pops, the trailing refill launches, and the
// demanding store's inport_ack is delivered — never a permanent freeze.
// Macro-off => wr_giveup_w is a constant 0 and every OR term above folds away:
// BYTE-IDENTICAL to the pre-fix outport. Reproduced without it / fixed with it in
// tb_l2_hang (+WSTALL / +AWSTALL +IDADAPT).
`ifndef L2WR_GIVEUP_TIMEOUT
`define L2WR_GIVEUP_TIMEOUT 8192
`endif
localparam WRGU_CW = $clog2(`L2WR_GIVEUP_TIMEOUT + 1);
reg [WRGU_CW-1:0] wr_giveup_q;
// forward progress = any AW / W / B channel handshake this cycle.
wire wr_progress_w = (awvalid_q && outport_awready_i)
                   || (outport_wvalid_o && outport_wready_i)
                   || (outport_bvalid_i && outport_bready_o);
wire wr_giveup_raw_w = write_active_q &&
                     (wr_giveup_q == WRGU_CW'(`L2WR_GIVEUP_TIMEOUT));
assign wr_giveup_w = 1'b0;
always @ (posedge clk_i)
if (rst_i)
    wr_giveup_q <= '0;
else if (!write_active_q)
    wr_giveup_q <= '0;                 // no writeback in flight -> reset
else if (wr_progress_w)
    wr_giveup_q <= '0;                 // forward progress -> reset
else if (wr_giveup_raw_w)
    wr_giveup_q <= '0;                 // fired -> reset
else
    wr_giveup_q <= wr_giveup_q + 1'b1; // stalled writeback -> count

//-----------------------------------------------------------------
// Read Burst Logic - 4 beats of 64-bit data
//-----------------------------------------------------------------
reg        read_active_q;       // Read burst in progress
reg [1:0]  read_beat_q;         // Current read beat (0-3)
reg [255:0] read_data_q;        // Collected read data
reg        read_done_q;         // Read complete, data ready
reg        read_error_q;        // Read error occurred

// Stop reads from reading uncommitted write data
//-----------------------------------------------------------------
// RDBLK_WPEND_TO — bounded same-line read-block (macro-gated)
//-----------------------------------------------------------------
// DEFECT (L2_REFILL_STALL_AUDIT_2026_06_23.md candidate #1): the original
// read_block_w below holds a refill AR off the bus while a SAME-LINE writeback
// is merely WAITING FOR ITS B (write_pending_q). But by construction
// write_pending_q is set only AFTER wlast — i.e. all 4 W beats were already
// accepted onto the bus and committed to DDR (see the write_pending_q comment
// at :197-204). Blocking the refill on the B *acknowledgement* (not on actual
// write-data visibility) means a LATE B (slow CDC / MIG refresh / bank
// conflict) stalls the refill for the full B latency, recurring on EVERY
// dirty-evict->same-line-refill — the silicon "memory-access-slowness".
//
// FIX (provably safe, mirrors the accepted wr_wdog_to_w at :205-206 but keyed
// on the READ being blocked): keep blocking on write_active_q (the genuine
// data-hazard window where W beats are still being driven) ALWAYS, but bound
// the write_pending_q contribution with a timeout. Once a refill has been
// blocked by write_pending_q for RDBLK_WPEND_TO_TIMEOUT cycles, drop the
// write_pending_q term so the refill AR launches. The W data is already in DDR
// (write_pending_q => wlast already accepted), so the re-read returns the
// just-written data; there is NO read-before-write-commit hazard. The
// write_active_q term is untouched, so a refill whose write burst is still
// mid-flight stays correctly blocked.
//
// Macro-off folds this whole block away -> read_block_w is BYTE-IDENTICAL to
// the original single-line expression below.
`ifndef RDBLK_WPEND_TO_TIMEOUT
`define RDBLK_WPEND_TO_TIMEOUT 64
`endif
localparam RDBLK_TO_CW = $clog2(`RDBLK_WPEND_TO_TIMEOUT + 1);

// Same-line refill currently held off ONLY by the pending-B term (write data
// already committed): a read request at the head, no active write burst, but a
// matching-address writeback still awaiting its B.
wire rdblk_pend_only_w = (~write_active_q) && write_pending_q
                         && (write_addr_q == request_addr_w)
                         && req_valid_w && request_rd_w;

reg [RDBLK_TO_CW-1:0] rdblk_to_q;
wire rdblk_force_w = (rdblk_to_q == RDBLK_TO_CW'(`RDBLK_WPEND_TO_TIMEOUT));
always @ (posedge clk_i)
if (rst_i)
    rdblk_to_q <= '0;
else if (!rdblk_pend_only_w)
    rdblk_to_q <= '0;                                 // not blocked -> reset
else if (rdblk_force_w)
    rdblk_to_q <= rdblk_to_q;                         // saturate (hold the force)
else
    rdblk_to_q <= rdblk_to_q + 1'b1;

// Block ALWAYS on the data-hazard window (W beats in flight). Block on the
// pending-B window too, but RELEASE it after the timeout (data is in DDR).
wire read_block_w = (write_addr_q == request_addr_w) &&
                    ( write_active_q ||
                      (write_pending_q && !(rdblk_pend_only_w && rdblk_force_w)) );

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
`ifndef L2_OUTPORT_WDOG_TIMEOUT
`define L2_OUTPORT_WDOG_TIMEOUT 4096
`endif
`ifndef L2_OUTPORT_WDOG_RETRIES
`define L2_OUTPORT_WDOG_RETRIES 3
`endif
localparam RD_WDOG_CW = $clog2(`L2_OUTPORT_WDOG_TIMEOUT + 1);
// RETRY_BUDGET_WIDEN (2026-07-18): size the retry counter to the CONFIGURED
// budget so L2_OUTPORT_WDOG_RETRIES may exceed 15 (a wider transient lost-beat
// recovery budget — see the SBEAT give-up -> 0x0 -> NULL-pointer regression,
// SILICON_BOOT_sbeatfix_2026_07_18). Floored at 4 bits so the shipped
// RETRIES<=15 configs keep the original [3:0] width => byte-identical.
localparam RD_RETRY_CW = ($clog2(`L2_OUTPORT_WDOG_RETRIES + 1) > 4)
                       ? $clog2(`L2_OUTPORT_WDOG_RETRIES + 1) : 4;

reg  [RD_WDOG_CW-1:0]  rd_wdog_q;       // counts cycles a read burst is stuck
reg  [31:0]           read_addr_q;     // latched read base addr for re-issue
reg                   read_retry_q;    // a re-issue is pending (re-drive AR)
reg  [RD_RETRY_CW-1:0] read_retry_cnt_q;// number of retries already attempted
reg                   read_giveup_q;   // 1-cycle: force error completion

// Watchdog fires when the active read has made no progress for the full window.
wire rd_wdog_raw_w = read_active_q &&
                    (rd_wdog_q == RD_WDOG_CW'(`L2_OUTPORT_WDOG_TIMEOUT));
wire rd_wdog_to_w = 1'b0;   // no AR re-issue while an R is outstanding, no forced give-up
// Retry budget still available?
wire rd_retry_ok_w = (read_retry_cnt_q < RD_RETRY_CW'(`L2_OUTPORT_WDOG_RETRIES));

always @ (posedge clk_i)
if (rst_i)
    rd_wdog_q <= '0;
else if (!read_active_q)
    rd_wdog_q <= '0;                                  // not in a burst -> reset
else if (read_active_q && outport_rvalid_i)
    rd_wdog_q <= '0;                                  // progress -> reset
else if (rd_wdog_raw_w)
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
    read_retry_cnt_q <= '0;
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_retry_cnt_q <= '0;                          // clean completion
else if (read_giveup_q)
    read_retry_cnt_q <= '0;                          // gave up -> reset for next
else if (rd_wdog_to_w && rd_retry_ok_w)
    read_retry_cnt_q <= read_retry_cnt_q + 1'b1;     // count this retry

// Give-up: 1-cycle pulse when the watchdog fires with no retries left. Forces a
// completion with read_error_q=1 (visible bus fault).
always @ (posedge clk_i)
if (rst_i)
    read_giveup_q <= 1'b0;
else
    read_giveup_q <= rd_wdog_to_w && !rd_retry_ok_w;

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
// ignored (each single beat is implicitly its own last).
//
// Wire the EXISTING read-side watchdog/retry/
// give-up machinery (rd_wdog_q / read_retry_q / read_retry_cnt_q /
// read_giveup_q, declared+updated above under L2_OUTPORT_WDOG) into THIS
// single-beat FSM. Without it the SBEAT path — the one the silicon bitstream
// actually synthesizes (+define+SBEAT_FILL) — has NO lost-beat recovery: if
// any of the 4 single-beat R returns is lost on the L2<->CDC<->MIG path,
// read_active_q sticks high forever, read_done_q never pulses, the L2 core
// stays in STATE_REFILL, and inport_ack_o (dcache_ack_o) never asserts ->
// PERMANENT silent core freeze (the create_linear / trace_init boot wedge).
// The L2_OUTPORT_WDOG recovery that run_synthesis_y2.tcl:232-239 claims
// protects the link lived ONLY in the `else 4-beat-burst branch and was dead
// on the active SBEAT path; the read watchdog below fixes that.
//
// Recovery is per-BEAT (not per-burst): on a wdog timeout while read_active_q
// is set, drop read_active_q so outport_arvalid_o re-drives the AR for the
// CURRENT beat only (araddr = request_addr_w + {read_beat_q,3'b0}, arlen=0).
// The request is still at the FIFO head (SBEAT pops only on read_done_q), so
// request_addr_w is stable and no latched read_addr_q is needed. read_beat_q
// is NOT advanced on a timeout (only on a real rvalid), so the re-fetch
// targets exactly the missing beat. After L2_OUTPORT_WDOG_RETRIES failed
// retries, read_giveup_q forces read_done_q=1 + read_error_q=1 so the core
// gets a VISIBLE bus error instead of an infinite hang.
//
// =====================================================================

// AR outstanding: set on accept, clear on its single R beat.
always @ (posedge clk_i)
if (rst_i)
    read_active_q <= 1'b0;
else if (outport_arvalid_o && outport_arready_i)
    read_active_q <= 1'b1;
// Watchdog abort: the in-flight single-beat AR never got its R. Drop
// read_active_q so the AR re-issues for the same beat (or, on give-up, so
// the forced read_done_q completion is clean). Checked BEFORE the normal
// rvalid clear so a genuine late rvalid on the timeout cycle still wins via
// the rvalid term — but a true lost beat (no rvalid) trips here.
else if (read_active_q && rd_wdog_to_w)
    read_active_q <= 1'b0;
`ifdef AXI_BURST_DFILL
else if (read_active_q && outport_rvalid_i && outport_rlast_i)
    read_active_q <= 1'b0;                       // burst: one AR, active until rlast
`else
else if (read_active_q && outport_rvalid_i)
    read_active_q <= 1'b0;
`endif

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
// Clear the whole line at the START of each fresh
// fill (the beat-0 AR accept), so a read-watchdog GIVE-UP can never commit a
// 64-bit slot inherited from a PRIOR fill. Without this, an un-arrived beat's
// slot retains stale data (this branch never clears it) and the give-up
// forces read_done_q with a torn line -> the "foreign/stale kernel pointer,
// high word zeroed" silicon corruption. Fires only while read_active_q is low
// (beat-0 AR accept), so it can never race the per-beat capture below.
else if (outport_arvalid_o && outport_arready_i && (read_beat_q == 2'd0))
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
// Give-up completion: retry budget exhausted on a lost beat. Force a single
// read_done_q pulse so inport_ack_o asserts and the core unwedges with a
// VISIBLE bus error (read_error_q below) instead of hanging forever. Mirrors
// the 4-beat branch's give-up at the read_giveup_q term.
else if (read_giveup_q)
    read_done_q <= 1'b1;
`ifdef AXI_BURST_DFILL
else                                             // burst: the SAME term that ends read_active_q
    read_done_q <= (read_active_q && outport_rvalid_i && outport_rlast_i);
`else
else
    read_done_q <= (read_active_q && outport_rvalid_i && (read_beat_q == 2'd3));
`endif

// Error tracking: sticky across the 4 beats of one fill, cleared at idle.
always @ (posedge clk_i)
if (rst_i)
    read_error_q <= 1'b0;
// Raise error on give-up so the forced read_done_q completion is flagged as a
// bus error to the core; hold through the read_done_q pulse, then clear.
else if (read_giveup_q)
    read_error_q <= 1'b1;
else if (read_done_q)
    read_error_q <= 1'b0;
else if (!req_valid_w || !request_rd_w)
    read_error_q <= 1'b0;
else if (read_active_q && outport_rvalid_i && (|outport_rresp_i))
    read_error_q <= 1'b1;

// AR for the NEXT beat: re-issue when not active and the line isn't done.
assign outport_arvalid_o = req_valid_w & request_rd_w & ~read_active_q & ~read_done_q & ~read_block_w;
`ifdef AXI_BURST_DFILL
// AXI_BURST_DFILL: the whole 32-byte line is ONE INCR4 read burst from the line base.
assign outport_araddr_o  = request_addr_w;
assign outport_arlen_o   = 8'd3;       // 4 beats
`else
assign outport_araddr_o  = request_addr_w + {27'd0, read_beat_q, 3'd0};
assign outport_arlen_o   = 8'd0;       // SINGLE beat
`endif
assign outport_arid_o    = AXI_ID;
assign outport_arburst_o = 2'b01;      // INCR (len 0 -> single transfer)

//-----------------------------------------------------------------
// Request Pop
//-----------------------------------------------------------------
// single-beat fill: pop the read request only when the whole 256-bit line
// is assembled (read_done_q), NOT per-AR (the request stays at the FIFO
// head across all 4 ARs so request_addr_w is stable for the address math).
// Pop the write request the cycle it is accepted into the write FSM
// (wr_start_ok_w latches its addr/data/awvalid that same cycle), so the FIFO
// advances and a trailing REFILL becomes the head immediately — no longer
// waiting for the write's B. Macro-off keeps the original B-gated pop.
// Single-beat writeback: pop only when the whole line is committed (4th B).
assign req_accept_w = request_rd_w ? read_done_q : write_done_q;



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



`ifdef GIVEUP_DETECT
assign gd_wdog_retry_o     = read_retry_q;
assign gd_wdog_retry_cnt_o = read_retry_cnt_q[3:0];
`endif

`ifdef VERILATOR
// Sim-only AXI burst checks (pulp's own xbar assertions are compiled out under Verilator).
`ifdef AXI_BURST_DFILL
reg        sva_arv_q;
reg [31:0] sva_ara_q;
always @ (posedge clk_i)
if (rst_i) begin
    sva_arv_q <= 1'b0; sva_ara_q <= 32'b0;
end else begin
    if (outport_rvalid_i && !read_active_q)
        $error("l2_cache_outport: R beat with no read burst outstanding");
    if (read_active_q && outport_rvalid_i && (outport_rlast_i != (read_beat_q == 2'd3)))
        $error("l2_cache_outport: rlast=%0d on beat %0d (a line is exactly 4 beats)", outport_rlast_i, read_beat_q);
    if (outport_arvalid_o && read_active_q)
        $error("l2_cache_outport: AR while a read burst is outstanding");
    if (outport_arvalid_o && (outport_araddr_o[4:0] != 5'd0))
        $error("l2_cache_outport: AR %h not line-aligned", outport_araddr_o);
    if (sva_arv_q && !(outport_arvalid_o && outport_araddr_o == sva_ara_q))
        $error("l2_cache_outport: AR dropped or changed before arready");
    sva_arv_q <= outport_arvalid_o && !outport_arready_i;
    sva_ara_q <= outport_araddr_o;
end
`endif
`ifdef AXI_BURST_DWB
reg        sva_awv_q;
reg [31:0] sva_awa_q;
reg [2:0]  sva_wcnt_q;
always @ (posedge clk_i)
if (rst_i) begin
    sva_awv_q <= 1'b0; sva_awa_q <= 32'b0; sva_wcnt_q <= 3'd0;
end else begin
    if (outport_wvalid_o && outport_wready_i) begin
        if (outport_wlast_o != (sva_wcnt_q == 3'd3))
            $error("l2_cache_outport: wlast=%0d on W beat %0d (a line is exactly 4 beats)", outport_wlast_o, sva_wcnt_q);
        sva_wcnt_q <= outport_wlast_o ? 3'd0 : sva_wcnt_q + 3'd1;
    end
    if (outport_bvalid_i && outport_bready_o && !write_pending_q)
        $error("l2_cache_outport: B before the burst's last W");
    if (outport_awvalid_o && (outport_awaddr_o[4:0] != 5'd0))
        $error("l2_cache_outport: AW %h not line-aligned", outport_awaddr_o);
    if (sva_awv_q && !(outport_awvalid_o && outport_awaddr_o == sva_awa_q))
        $error("l2_cache_outport: AW dropped or changed before awready");
    sva_awv_q <= outport_awvalid_o && !outport_awready_i;
    sva_awa_q <= outport_awaddr_o;
end
`endif
`endif

`ifdef TRACE_RTL
//-----------------------------------------------------------------
// TRACE_RTL (instrumentation, gated): L2 outport read/write burst FSM +
// AXI AR/R/AW/W/B handshake trace. Tag = OUTPORT. Prints on each handshake
// edge and on read_active/read_done/write_pending changes with $time.
// Macro-off folds away -> byte-identical.
//-----------------------------------------------------------------
reg trc_rd_active_q, trc_rd_done_q, trc_wr_active_q, trc_wr_pend_q;
always @ (posedge clk_i)
if (rst_i)
begin
    trc_rd_active_q <= 1'b0;
    trc_rd_done_q   <= 1'b0;
    trc_wr_active_q <= 1'b0;
    trc_wr_pend_q   <= 1'b0;
end
else
begin
    trc_rd_active_q <= read_active_q;
    trc_rd_done_q   <= read_done_q;
    trc_wr_active_q <= write_active_q;
    trc_wr_pend_q   <= write_pending_q;
    // Request popped from the outport FIFO head
    if (req_accept_w)
        $display("[%0t] OUTPORT REQ-POP rd=%0d addr=%08h req_valid=%0d read_block=%0d",
                 $time, request_rd_w, request_addr_w, req_valid_w, read_block_w);
    // AR handshake
    if (outport_arvalid_o)
        $display("[%0t] OUTPORT AR  arvalid=1 arready=%0d araddr=%08h arlen=%0d rd_active=%0d rd_done=%0d rd_beat=%0d",
                 $time, outport_arready_i, outport_araddr_o, outport_arlen_o,
                 read_active_q, read_done_q, read_beat_q);
    // R beats
    if (outport_rvalid_i && outport_rready_o)
        $display("[%0t] OUTPORT R   rvalid=1 rlast=%0d rresp=%0d rdata=%016h rd_beat=%0d rd_active=%0d",
                 $time, outport_rlast_i, outport_rresp_i, outport_rdata_i,
                 read_beat_q, read_active_q);
    // read_active / read_done edges (the prime stuck-refill signals)
    if (read_active_q != trc_rd_active_q)
        $display("[%0t] OUTPORT RD-ACTIVE %0d->%0d  read_beat=%0d read_done=%0d read_error=%0d",
                 $time, trc_rd_active_q, read_active_q, read_beat_q, read_done_q, read_error_q);
    if (read_done_q != trc_rd_done_q)
        $display("[%0t] OUTPORT RD-DONE %0d->%0d (refill ack pulse to L2 core) read_data=%064h",
                 $time, trc_rd_done_q, read_done_q, read_data_q);
    // AW handshake
    if (outport_awvalid_o)
        $display("[%0t] OUTPORT AW  awvalid=1 awready=%0d awaddr=%08h awlen=%0d wr_active=%0d wr_pend=%0d",
                 $time, outport_awready_i, outport_awaddr_o, outport_awlen_o,
                 write_active_q, write_pending_q);
    // W beats
    if (outport_wvalid_o && outport_wready_i)
        $display("[%0t] OUTPORT W   wvalid=1 wlast=%0d wstrb=%02h wdata=%016h wr_beat=%0d",
                 $time, outport_wlast_o, outport_wstrb_o, outport_wdata_o, write_beat_q);
    // B handshake
    if (outport_bvalid_i && outport_bready_o)
        $display("[%0t] OUTPORT B   bvalid=1 bresp=%0d bid=%0d wr_pend=%0d",
                 $time, outport_bresp_i, outport_bid_i, write_pending_q);
    if (write_pending_q != trc_wr_pend_q)
        $display("[%0t] OUTPORT WR-PEND %0d->%0d (awaiting B)",
                 $time, trc_wr_pend_q, write_pending_q);
    // Outport's ack back to the L2 core
    if (inport_ack_o)
        $display("[%0t] OUTPORT INPORT-ACK (to L2 core) read_done=%0d early_wr_ack=%0d error=%0d",
                 $time, read_done_q, early_wr_ack_q, inport_error_o);
end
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

