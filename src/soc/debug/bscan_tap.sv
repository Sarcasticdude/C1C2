// SPDX-License-Identifier: Apache-2.0
// Copyright 2019 Western Digital Corporation or its affiliates.
// 
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
// 
// http://www.apache.org/licenses/LICENSE-2.0
// 
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License
`default_nettype none
module bscan_tap
  #(
    parameter AWIDTH = 7
    )
   (
    input wire 		     clk,
    input wire 		     rst,
    output wire [31:0] 	     dmi_reg_wdata,
    output wire [AWIDTH-1:0] dmi_reg_addr,
    output wire 	     dmi_reg_wr_en,
    output wire 	     dmi_reg_en,

    input wire [31:0] 	     dmi_reg_rdata,
    input wire [1:0] 	     rd_status,

    output reg 		     dmi_hard_reset,
    input wire [2:0] 	     idle,
    input wire [1:0] 	     dmi_stat,
    input wire [31:1] 	     jtag_id,
    input wire [3:0] 	     version,
    output wire [7:0]        dbg_led_o);   // BSCAN_LED_DEBUG sticky probes (0 otherwise)

   wire 		idcode_capture;
   wire 		idcode_tck;
   wire 		idcode_sel;
   wire 		idcode_shift;
   reg [31:0] 		idcode;

   BSCANE2
     #(.JTAG_CHAIN(2))
   tap_idcode
     (.CAPTURE (idcode_capture),
      .DRCK    (idcode_tck),
      .RESET   (),
      .RUNTEST (),
      .SEL     (idcode_sel),
      .SHIFT   (idcode_shift),
      .TCK     (),
      .TDI     (),
      .TMS     (),
      .TDO     (idcode[0]),
      .UPDATE  ());

   always @(posedge idcode_tck) begin
      if (idcode_sel)
	if (idcode_capture)
	  idcode <= {jtag_id, 1'b1};
	else
	  idcode <= {1'b0,idcode[31:1]};
   end
   
   wire dmi_capture;
   wire dmi_tck;
   reg [31:0] dmi;
   wire       dmi_sel;
   wire       dmi_shift;
   wire dmi_tdi;
   wire dmi_update;

   BSCANE2
     #(.JTAG_CHAIN(4))
   tap_dmi
     (.CAPTURE (dmi_capture),
      .DRCK    (),
      .RESET   (),
      .RUNTEST (),
      .SEL     (dmi_sel),
      .SHIFT   (dmi_shift),
      .TCK     (dmi_tck),
      .TDI     (dmi_tdi),
      .TMS     (),
      .TDO     (dmi[0]),
      .UPDATE  (dmi_update));

   // F-A13 (2026-06-06): DTMCS dmistat[11:10] must reflect real DMI busy,
   // not the constant 0 wired in from debug_top.sv:81. OpenOCD's rv13 driver
   // reads DTMCS.dmistat to gate retries; with constant 0 it never throttles.
   // The actual busy signal is computed inside the BSCAN_UPDATE_FIX block
   // (see line ~199); forward it here so the DTMCS scan-out advertises it.
`ifdef BSCAN_UPDATE_FIX
   // Forward declaration so dmi_busy (driven below inside the same `ifdef) is
   // visible here. SystemVerilog allows forward use of a wire declared later
   // in the same module/scope.
   wire dmi_busy_dtmcs;
`endif
   always @(posedge dmi_tck) begin
      if (dmi_sel)
	if (dmi_capture)
`ifdef BSCAN_UPDATE_FIX
	  dmi <= {17'd0, idle, dmi_busy_dtmcs ? 2'b11 : 2'b00, AWIDTH[5:0], version};
`else
	  dmi <= {17'd0, idle, dmi_stat, AWIDTH[5:0], version};
`endif
	else if (dmi_shift)
	  dmi <= {dmi_tdi,dmi[31:1]};
      dmi_hard_reset <= 1'b0;
      if (dmi_update & dmi_sel)
	dmi_hard_reset <= dmi[17];
   end

   reg [40:0] dtmcs;
   reg [40:0] dtmcs_r;
   wire       dtmcs_capture;
   wire       dtmcs_tck;
   wire       dtmcs_sel;
   wire       dtmcs_shift;
   wire       dtmcs_tdi;
   wire       dtmcs_update;
   wire       dtmcs_reset;

   BSCANE2
     #(.JTAG_CHAIN(3))
   tap_dtmcs
     (.CAPTURE (dtmcs_capture),
      .DRCK    (),
      .RESET   (dtmcs_reset),
      .RUNTEST (),
      .SEL     (dtmcs_sel),
      .SHIFT   (dtmcs_shift),
      .TCK     (dtmcs_tck),
      .TDI     (dtmcs_tdi),
      .TMS     (),
      .TDO     (dtmcs[0]),
      .UPDATE  (dtmcs_update));

   wire wr_en, rd_en;

`ifdef BSCAN_UPDATE_FIX
   // ======================================================================
   // FIXED USER3 (DMI) front-end.
   // The original latched the request on `posedge dtmcs_tck` gated by UPDATE
   // — the WRONG edge. Per IEEE 1149.1 the update register latches on the
   // FALLING edge of TCK in Update-DR (DRCK is gated off there and UPDATE is
   // not aligned to a rising edge), so on real BSCANE2 silicon dtmcs_r never
   // captured -> DMI dead (DTMCS/USER4 still worked: it uses only CAPTURE/
   // SHIFT, which have abundant rising edges). Speed-independent, exactly the
   // observed HW symptom.
   // Fix: read/shift on posedge (unchanged); latch the request on NEGEDGE TCK
   // gated by UPDATE&SEL; cross to core_clk with a TOGGLE (TCK-speed-
   // independent, correct for back-to-back ops); clear on Test-Logic-Reset
   // (BSCANE2 RESET); report real busy until the core_clk side acks.
   // ======================================================================
   wire bscan_rst = rst | dtmcs_reset;          // core reset OR TLR
   wire dmi_busy;                               // (driven below) busy until core acks

   // Read path (capture DM rdata / shift) on posedge TCK — same as USER4.
   always @(posedge dtmcs_tck or posedge bscan_rst) begin
      if (bscan_rst)
        dtmcs <= '0;
      else if (dtmcs_sel) begin
        if (dtmcs_capture)
          dtmcs <= {7'd0, dmi_reg_rdata, dmi_busy ? 2'b11 : 2'b00};
        else if (dtmcs_shift)
          dtmcs <= {dtmcs_tdi, dtmcs[40:1]};
      end
   end

   // Request latch clocked on the UPDATE signal's own rising edge (canonical
   // Xilinx BSCANE2 update-register idiom). UPDATE rises when the TAP enters
   // Update-DR, so this fires once per DR update independent of any TCK-edge
   // alignment — unlike `posedge TCK & UPDATE` (WD original) or
   // `negedge TCK & UPDATE`, both of which assume UPDATE overlaps a TCK edge
   // and DO NOT fire on real silicon. dtmcs_sel qualifies the chain (UPDATE is
   // global across all USER chains). dtmcs holds the final shifted value at
   // this point (last shift was in Shift-DR).
   reg req_tgl;
   always @(posedge dtmcs_update or posedge bscan_rst) begin
      if (bscan_rst) begin
        dtmcs_r <= '0;
        req_tgl <= 1'b0;
      end else if (dtmcs_sel) begin
        dtmcs_r <= dtmcs;
        req_tgl <= ~req_tgl;
      end
   end
   assign {dmi_reg_addr, dmi_reg_wdata, wr_en, rd_en} = dtmcs_r;

   // hw057 FIX (2026-06-10): reset ALL FOUR handshake flops (req_tgl, ack_sync,
   // tgl_sync, ack_tgl) from the SAME reset so the req/ack toggle PARITY can
   // never be half-cleared. BUG: req_tgl/ack_sync reset on `bscan_rst`
   // (= rst | dtmcs_reset, i.e. also a JTAG Test-Logic-Reset), but tgl_sync and
   // ack_tgl reset on `rst` ONLY. A TLR (or a metastable/short BSCANE2 UPDATE)
   // then cleared req_tgl/ack_sync but NOT tgl_sync/ack_tgl -> the toggle
   // parity desynced -> dmi_busy = req_tgl ^ ack_sync[2] latched HIGH forever ->
   // DTMCS scanned out dmistat=2'b11 (busy) on every read -> the DM became
   // unrecoverable (examine + all DMI ops fail) until a full reprogram (the only
   // thing that asserts `rst` and resets ack_tgl). Matches the silicon signature
   // exactly (works once, then stuck; survives JTAG reset).
   // Fix: synchronize bscan_rst into core_clk (async-assert / sync-deassert) and
   // reset tgl_sync + ack_tgl from it, matching req_tgl/ack_sync.
   reg [1:0] bscan_rst_sync_q;
   always @(posedge clk or posedge bscan_rst) begin
      if (bscan_rst) bscan_rst_sync_q <= 2'b11;
      else           bscan_rst_sync_q <= {bscan_rst_sync_q[0], 1'b0};
   end
   wire bscan_rst_core = bscan_rst_sync_q[1];

   // Toggle synchronizer into core_clk -> one clean request pulse per UPDATE.
   reg [2:0] tgl_sync;
   always @(posedge clk or posedge bscan_rst_core) begin
      if (bscan_rst_core) tgl_sync <= '0;
      else                tgl_sync <= {tgl_sync[1:0], req_tgl};
   end
   wire req_pulse = tgl_sync[2] ^ tgl_sync[1];
   assign dmi_reg_en    = req_pulse & (wr_en | rd_en);   // only real r/w ops
   assign dmi_reg_wr_en = wr_en;

   // Ack toggle (core_clk) -> sync back to TCK -> busy until request consumed.
   reg ack_tgl;
   always @(posedge clk or posedge bscan_rst_core) begin
      if (bscan_rst_core) ack_tgl <= 1'b0;
      else if (req_pulse) ack_tgl <= ~ack_tgl;
   end
   reg [2:0] ack_sync;
   always @(posedge dtmcs_tck or posedge bscan_rst) begin
      if (bscan_rst) ack_sync <= '0;
      else           ack_sync <= {ack_sync[1:0], ack_tgl};
   end
   assign dmi_busy = req_tgl ^ ack_sync[2];

   // F-A13 (2026-06-06): expose dmi_busy to the DTMCS scan path (line ~93).
   // CDC note: dmi_busy is on the tck domain (`dtmcs_tck`); the DTMCS capture
   // (line ~93) is also clocked by dmi_tck (same JTAG tck domain via BSCANE2),
   // so this alias does not cross clock domains.
   assign dmi_busy_dtmcs = dmi_busy;

`else
   // ---- ORIGINAL (buggy on real BSCANE2) — kept for the xsim A/B repro ----
   always @(posedge dtmcs_tck) begin
      if (dtmcs_sel)
	if (dtmcs_capture)
	  dtmcs <= {7'd0, dmi_reg_rdata, rd_status};
	else if (dtmcs_shift)
	  dtmcs <= {dtmcs_tdi,dtmcs[40:1]};
      dtmcs_r[1:0] <= 2'b00;
      if (dtmcs_update & dtmcs_sel)
	dtmcs_r <= dtmcs;
   end

assign {dmi_reg_addr, dmi_reg_wdata, wr_en, rd_en} = dtmcs_r;

  reg [2:0] rden, wren;
   wire     c_rd_en = rden[1] & ~rden[2];
   wire     c_wr_en = wren[1] & ~wren[2];
   always @ ( posedge clk or posedge rst) begin
      if(rst) begin
	 rden <= '0;
	 wren <= '0;
      end else begin
	 rden <= {rden[1:0], rd_en};
	 wren <= {wren[1:0], wr_en};
      end
   end
  assign dmi_reg_en    = c_wr_en | c_rd_en;
  assign dmi_reg_wr_en = c_wr_en;
`endif

// ----------------------------------------------------------------------------
// Sticky-LED probe (throwaway debug; BSCAN_LED_DEBUG implies BSCAN_UPDATE_FIX).
// Follows the USER3 DMI request downstream; each bit latches on first firing.
// All sampled in `clk` (core_clk): the JTAG pulses (~66 ns @15 MHz) are wider
// than core_clk (~37 ns), so a single firing is caught. See BSCAN_STICKY_LED_PROBE.md.
//   [0] dtmcs_update           — does UPDATE assert at ALL on silicon?
//   [1] dtmcs_sel              — chain-3 selected (sanity; reads prove this)
//   [2] dtmcs_update&dtmcs_sel — UPDATE seen while chain-3 selected (capture cond.)
//   [3] wr_en|rd_en            — a non-nop op decoded from dtmcs_r
//   [4] req_tgl changed        — TCK->core_clk toggle handoff initiated
//   [5] dmi_reg_en             — core_clk enable pulse generated
//   [6],[7] reserved (0)
// ----------------------------------------------------------------------------
`ifdef BSCAN_LED_DEBUG
  reg req_tgl_d;
  always @(posedge clk or posedge rst) if (rst) req_tgl_d <= 1'b0; else req_tgl_d <= req_tgl;
  wire [7:0] dbg_ev = {
      2'b00,
      dmi_reg_en,
      (req_tgl ^ req_tgl_d),
      (wr_en | rd_en),
      (dtmcs_update & dtmcs_sel),
      dtmcs_sel,
      dtmcs_update
  };
  genvar gi;
  generate for (gi = 0; gi < 8; gi = gi + 1) begin : g_sticky
      sticky_flag u_sf (.clk(clk), .clr(rst), .ev(dbg_ev[gi]), .flag(dbg_led_o[gi]));
  end endgenerate
`else
  assign dbg_led_o = 8'd0;
`endif

endmodule
`default_nettype wire
