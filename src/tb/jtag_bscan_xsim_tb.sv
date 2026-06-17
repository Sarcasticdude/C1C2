// ============================================================================
// jtag_bscan_xsim_tb.sv — onboard BSCAN DMI verification with the REAL Xilinx
// BSCANE2 unisim (Vivado xsim only; Verilator can't elaborate BSCANE2).
// ----------------------------------------------------------------------------
// Drives the actual BSCANE2 primitives (inside bscan_tap, inside debug_top with
// USE_FPGA_JTAG) by stimulating the glbl.JTAG_*_GLBL TAP signals with IEEE-1149.1
// timing: the Update strobe lives in the FALLING-edge window of TCK in Update-DR
// (where DRCK is gated off and the canonical update register latches). This is
// the timing my hand-written Verilator stub got wrong, which masked the bug.
//
// A/B: build WITHOUT BSCAN_UPDATE_FIX -> reproduces the HW failure (DMI dead,
//      DTMCS ok). Build WITH BSCAN_UPDATE_FIX -> DMI works.
//
// Elaborate with glbl as a second top:  xelab ... jtag_bscan_xsim_tb glbl
// ============================================================================
`timescale 1ns/1ps

import common_pkg::*;
import debug_pkg::*;

module jtag_bscan_xsim_tb;

  // ---- core clock / reset ----
  logic clk = 1'b0;
  logic rst = 1'b1;
  always #5 clk = ~clk;                  // 100 MHz DM clock

  localparam realtime H = 50.0;          // TCK quarter-step (ns); TCK ~3.3 MHz << clk

  // ---- DM status / abstract ports ----
  wire onebit_sig_e haltreq, resumereq, ndmreset;
  logic core_resumeack, core_running, core_halted;
  wire onebit_sig_e ar_en, ar_wr;  wire [15:0] ar_ad;  wire [63:0] ar_do;   // Issue 11
  logic [63:0] ar_di;  logic ar_done;
  wire onebit_sig_e am_en, am_wr;  wire [2:0] am_st;  wire [31:0] am_ad;  wire [63:0] am_do;
  logic [63:0] am_di;  logic am_done;

  // ---- DUT: debug_top (USE_FPGA_JTAG) -> bscan_tap + REAL BSCANE2 + dm ----
  debug_top dut (
    .rst_i(rst), .clk_i(clk),
    .resumeack_i(onebit_sig_e'(core_resumeack)),
    .running_i(onebit_sig_e'(core_running)),
    .halted_i(onebit_sig_e'(core_halted)),
    .haltreq_o(haltreq), .resumereq_o(resumereq), .ndmreset_o(ndmreset),
    .ar_en_o(ar_en), .ar_wr_o(ar_wr), .ar_ad_o(ar_ad),
    .ar_done_i(onebit_sig_e'(ar_done)), .ar_di_i(ar_di), .ar_do_o(ar_do),
    .am_en_o(am_en), .am_wr_o(am_wr), .am_st_o(am_st), .am_ad_o(am_ad),
    .am_di_i(am_di), .am_do_o(am_do), .am_done_i(onebit_sig_e'(am_done))
  );

  wire [63:0] dcsr_o, dpc_o;
  core_dbg_fsm u_core_dbg (
    .clk_i(clk), .reset_i(rst), .ebreak_inst_mem(1'b0),
    .dbg_resumereq_i(logic'(resumereq)), .dbg_haltreq_i(logic'(haltreq)),
    .trap(1'b0), .trap_ret(1'b0), .inst_valid_wb(1'b1),
    .core_resumeack_o(core_resumeack), .core_running_o(core_running),
    .core_halted_o(core_halted), .dbg_ret(), .dont_trap(),
    .cinst_pc(64'd0), .next_pc_if1(64'd0), .dcsr_o(dcsr_o), .dpc_o(dpc_o),
    .dbg_ar_en(logic'(ar_en)), .dbg_ar_wr(logic'(ar_wr)),
    .dbg_ar_ad(ar_ad), .dbg_ar_do(ar_do)
  );

  // ---- responders (abstract reg-file + memory), as in jtag_bscan_tb ----
  localparam REG_N = 1<<16;
  logic [31:0] reg_model [0:REG_N-1];
  always_comb begin
    ar_done = logic'(ar_en);
    case (ar_ad)
      16'h07b0: ar_di = {32'd0, dcsr_o[31:0]};
      16'h07b1: ar_di = dpc_o;
      default : ar_di = {32'd0, reg_model[ar_ad]};
    endcase
  end
  always_ff @(posedge clk) if (ar_en==TRUE && ar_wr==TRUE) reg_model[ar_ad] <= ar_do[31:0];

  localparam MEM_WORDS=4096;
  logic [31:0] mem_model [0:MEM_WORDS-1];
  wire [11:0] mem_idx = am_ad[13:2];
  logic am_inflight, am_done_q;
  always_ff @(posedge clk) begin
    am_done_q <= 1'b0;
    if (am_en==TRUE && core_halted) begin
      if (!am_inflight) begin am_inflight<=1'b1; am_done_q<=1'b1;
        if (am_wr==TRUE) mem_model[mem_idx] <= am_do[31:0]; end
    end else am_inflight <= 1'b0;
  end
  always_comb begin am_di = {32'd0, mem_model[mem_idx]}; am_done = am_done_q; end

  // ---- scoreboard ----
  int pass_cnt=0, fail_cnt=0;
  task automatic check(input string nm, input logic [63:0] got, input logic [63:0] exp);
    if (got===exp) begin pass_cnt++; $display("  [PASS] %-30s got=0x%0h", nm, got); end
    else begin fail_cnt++; $display("  [FAIL] %-30s got=0x%0h exp=0x%0h", nm, got, exp); end
  endtask

  // ============================================================
  // Drive the real BSCANE2 via glbl.JTAG_*_GLBL (IEEE-1149.1 timing)
  // ============================================================
  task automatic jtck(input logic v);
    if (v) force glbl.JTAG_TCK_GLBL = 1'b1; else force glbl.JTAG_TCK_GLBL = 1'b0;
  endtask
  task automatic jtdi(input logic v);
    if (v) force glbl.JTAG_TDI_GLBL = 1'b1; else force glbl.JTAG_TDI_GLBL = 1'b0;
  endtask

  task automatic sel_chain(input int ch);
    glbl.JTAG_SEL2_GLBL = (ch==2);
    glbl.JTAG_SEL3_GLBL = (ch==3);
    glbl.JTAG_SEL4_GLBL = (ch==4);
  endtask

  function automatic logic tdo_of(input int ch);
    case (ch)
      2: tdo_of = glbl.JTAG_USER_TDO2_GLBL;
      3: tdo_of = glbl.JTAG_USER_TDO3_GLBL;
      4: tdo_of = glbl.JTAG_USER_TDO4_GLBL;
      default: tdo_of = 1'b0;
    endcase
  endfunction

  // One BSCAN DR scan on USER<ch>, n bits, IEEE update timing.
  task automatic bscan_dr(input int ch, input int n, input logic [63:0] din,
                          output logic [63:0] dout);
    int i;
    dout = '0;
    sel_chain(ch);
    glbl.JTAG_CAPTURE_GLBL=0; glbl.JTAG_SHIFT_GLBL=0; glbl.JTAG_UPDATE_GLBL=0;
    jtdi(1'b0);
    // settle SEL (BSCANE2 latches SEL on negedge TCK)
    jtck(1'b1); #(H*2); jtck(1'b0); #(H*2);
    // CAPTURE-DR : one rising edge with CAPTURE high
    glbl.JTAG_CAPTURE_GLBL=1;
    jtck(1'b1); #(H*2); jtck(1'b0); #(H*2);
    glbl.JTAG_CAPTURE_GLBL=0;
    // SHIFT-DR : n bits, sample TDO before each rising edge
    glbl.JTAG_SHIFT_GLBL=1;
    for (i=0;i<n;i++) begin
      jtdi(din[i]);
      #(H);                     // let TDO settle
      dout[i] = tdo_of(ch);
      jtck(1'b1); #(H*2); jtck(1'b0); #(H);
    end
    glbl.JTAG_SHIFT_GLBL=0; #(H*2);  // deassert SHIFT and settle (no stray shift)
    // UPDATE-DR : IEEE update strobe in the FALLING-edge window
    jtck(1'b1); #(H*2);             // posedge ENTER Update-DR (UPDATE still 0)
    glbl.JTAG_UPDATE_GLBL=1;        // assert during the high phase
    #(H); jtck(1'b0); #(H*2);       // NEGEDGE with UPDATE=1  -> canonical latch point
    glbl.JTAG_UPDATE_GLBL=0;        // deassert before the next rising edge
    #(H); jtck(1'b1); #(H*2);       // posedge LEAVE (UPDATE already 0)
    jtck(1'b0); #(H*2);
    sel_chain(0);
  endtask

  // ---- DMI helpers (USER3) + DM addrs ----
  localparam [6:0] A_DATA0=7'h04, A_DMCONTROL=7'h10, A_DMSTATUS=7'h11,
                   A_ABSTRACTCS=7'h16, A_COMMAND=7'h17;
  task automatic dmi_write(input [6:0] a, input [31:0] d);
    logic [63:0] x; bscan_dr(3,41,{17'd0,a,d,2'b10},x);
  endtask
  task automatic dmi_read(input [6:0] a, output [31:0] d);
    logic [63:0] x;
    bscan_dr(3,41,{17'd0,a,32'd0,2'b01},x);
    bscan_dr(3,41,{17'd0,a,32'd0,2'b00},x);
    d = x[33:2];
  endtask

  logic [63:0] dr; logic [31:0] rd, st; int guard;
  initial begin
    for (int i=0;i<REG_N;i++) reg_model[i]=0;
    for (int i=0;i<MEM_WORDS;i++) mem_model[i]=0;
    glbl.JTAG_RESET_GLBL=0; glbl.JTAG_RUNTEST_GLBL=0;
    sel_chain(0); jtck(1'b0); jtdi(1'b0);
    repeat (12) @(posedge clk); rst=1'b0; repeat (12) @(posedge clk);

    $display("================================================================");
    $display(" xsim BSCAN test (REAL BSCANE2 unisim)  FIX=%0s",
`ifdef BSCAN_UPDATE_FIX "ON" `else "OFF(repro)" `endif );
    $display("================================================================");

    bscan_dr(4,32,64'd0,dr);
    check("DTMCS version", dr[3:0], 4'd1);
    check("DTMCS abits",   dr[9:4], 6'd7);

    dmi_write(A_DMCONTROL, 32'h0000_0001);
    dmi_read (A_DMCONTROL, rd);
    check("DMCONTROL.dmactive r/w", rd[0], 1'b1);

    dmi_read(A_DMSTATUS, st);
    check("DMSTATUS version=2", st[3:0], 4'd2);

    dmi_write(A_DMCONTROL, 32'h8000_0001);
    guard=0; do begin dmi_read(A_DMSTATUS,st); guard++; end while(!st[9] && guard<40);
    check("DMSTATUS allhalted", st[9], 1'b1);
    check("core_halted (probe)", core_halted, 1'b1);

    $display("================================================================");
    $display(" xsim BSCAN SUMMARY: %0d passed, %0d failed", pass_cnt, fail_cnt);
    $display(" RESULT: %0s", (fail_cnt==0)?"ALL TESTS PASSED":"FAILURE(S)");
    $display("================================================================");
    $finish;
  end

  initial begin #50_000_000; $display(" RESULT: TIMEOUT"); $finish; end

`ifdef BSCAN_DBG
  always @(dut.tap_u.dtmcs) $display("[DBG] %0t dtmcs(shift)=%h", $time, dut.tap_u.dtmcs);
 `ifdef BSCAN_UPDATE_FIX
  always @(dut.tap_u.dtmcs_r) $display("[DBG] %0t dtmcs_r=%h wr=%b rd=%b", $time,
            dut.tap_u.dtmcs_r, dut.tap_u.dtmcs_r[1], dut.tap_u.dtmcs_r[0]);
  always @(dut.tap_u.req_tgl) $display("[DBG] %0t req_tgl=%b", $time, dut.tap_u.req_tgl);
 `endif
  always @(posedge clk) if (dut.dmi_wr_sync==TRUE)
     $display("[DBG] %0t dmi_wr_sync ad=%h do=%h", $time, dut.dmi_ad, dut.dmi_do);
  always @(dut.dm_inst.dmcontrol) $display("[DBG] %0t dmcontrol=%h", $time, dut.dm_inst.dmcontrol);
  // BSCANE2 update/sel observed by the bridge
  always @(dut.tap_u.dtmcs_update or dut.tap_u.dtmcs_sel)
     $display("[DBG] %0t UPDATE=%b SEL3=%b", $time, dut.tap_u.dtmcs_update, dut.tap_u.dtmcs_sel);
`endif

endmodule
