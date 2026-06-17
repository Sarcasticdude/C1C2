// ============================================================================
// jtag_bscan_tb.sv — onboard-JTAG (BSCAN) front-end verification
// ----------------------------------------------------------------------------
// Verifies the RTL that the +define+USE_FPGA_JTAG bitstream uses: bscan_tap.sv
// (the BSCANE2 -> DMI bridge) feeding the real Debug Module. Compiled with
// +define+USE_FPGA_JTAG so debug_top selects bscan_tap (not the soft dtm).
//
// BSCANE2 is modelled by tb/bscane2_stub.sv (real one can't be Verilated).
// Instead of a TAP/IR bit-bang, the TB drives BSCAN data-register scans
// directly on the USER chains (BSCANE2 abstracts the TAP FSM):
//   USER2 (JTAG_CHAIN 2) -> IDCODE   (reads 0x00000001; jtag_id tied 0)
//   USER3 (JTAG_CHAIN 3) -> DMI      (41-bit addr+wdata+op)
//   USER4 (JTAG_CHAIN 4) -> DTMCS    (version=1, abits=7)
// The DM + core side reuse the same real core_dbg_fsm + TB responders as
// jtag_tb.sv. Self-checking; ends with $finish.
//
// Build/run:  make -f verilator.mk jtag_bscan
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

import common_pkg::*;
import debug_pkg::*;

module jtag_bscan_tb;

  // --------------------------------------------------------------------------
  // Shared BSCAN drive bus (read by the BSCANE2 stubs via hierarchical refs)
  // --------------------------------------------------------------------------
  logic [3:0] jbus_sel     = 4'd0;   // active USER JTAG_CHAIN (0 = none)
  logic       jbus_tck     = 1'b0;
  logic       jbus_tdi     = 1'b0;
  logic       jbus_capture = 1'b0;
  logic       jbus_shift   = 1'b0;
  logic       jbus_update  = 1'b0;

  // --------------------------------------------------------------------------
  // Core clock / reset
  // --------------------------------------------------------------------------
  logic clk = 1'b0;
  logic rst = 1'b1;
  always #5 clk = ~clk;              // 100 MHz DM clock (free-running)

  // --------------------------------------------------------------------------
  // DM-side status / abstract ports (same wiring as jtag_tb.sv)
  // --------------------------------------------------------------------------
  wire onebit_sig_e haltreq, resumereq, ndmreset;
  logic core_resumeack, core_running, core_halted;

  wire onebit_sig_e ar_en, ar_wr;
  wire [15:0]       ar_ad;
  wire [63:0]       ar_do;                  // Issue 11
  logic [63:0]      ar_di;
  logic             ar_done;

  wire onebit_sig_e am_en, am_wr;
  wire [2:0]        am_st;
  wire [31:0]       am_ad;
  wire [63:0]       am_do;
  logic [63:0]      am_di;
  logic             am_done;

  // --------------------------------------------------------------------------
  // DUT: debug_top with USE_FPGA_JTAG -> bscan_tap + BSCANE2 stubs + dm.
  // Under USE_FPGA_JTAG the tck/tms/tdi/tdo/trstn ports do not exist.
  // --------------------------------------------------------------------------
  debug_top dut (
    .rst_i        (rst),
    .clk_i        (clk),

    .resumeack_i  (onebit_sig_e'(core_resumeack)),
    .running_i    (onebit_sig_e'(core_running)),
    .halted_i     (onebit_sig_e'(core_halted)),

    .haltreq_o    (haltreq),
    .resumereq_o  (resumereq),
    .ndmreset_o   (ndmreset),

    .ar_en_o      (ar_en),
    .ar_wr_o      (ar_wr),
    .ar_ad_o      (ar_ad),
    .ar_done_i    (onebit_sig_e'(ar_done)),
    .ar_di_i      (ar_di),
    .ar_do_o      (ar_do),

    .am_en_o      (am_en),
    .am_wr_o      (am_wr),
    .am_st_o      (am_st),
    .am_ad_o      (am_ad),
    .am_di_i      (am_di),
    .am_do_o      (am_do),
    .am_done_i    (onebit_sig_e'(am_done))
  );

  // Real core-side halt/resume + dcsr/dpc FSM (one instr/cycle retiring).
  wire [63:0] dcsr_o, dpc_o;
  core_dbg_fsm u_core_dbg (
    .clk_i           (clk),
    .reset_i         (rst),
    .ebreak_inst_mem (1'b0),
    .dbg_resumereq_i (logic'(resumereq)),
    .dbg_haltreq_i   (logic'(haltreq)),
    .trap            (1'b0),
    .trap_ret        (1'b0),
    .inst_valid_wb   (1'b1),
    .core_resumeack_o(core_resumeack),
    .core_running_o  (core_running),
    .core_halted_o   (core_halted),
    .dbg_ret         (),
    .dont_trap       (),
    .cinst_pc        (64'd0),
    .next_pc_if1     (64'd0),
    .dcsr_o          (dcsr_o),
    .dpc_o           (dpc_o),
    .dbg_ar_en       (logic'(ar_en)),
    .dbg_ar_wr       (logic'(ar_wr)),
    .dbg_ar_ad       (ar_ad),
    .dbg_ar_do       (ar_do)
  );

  // TB responder: abstract register file (GPR/CSR), dcsr/dpc from core_dbg_fsm.
  localparam REG_N = 1 << 16;
  logic [31:0] reg_model [0:REG_N-1];
  always_comb begin
    ar_done = logic'(ar_en);
    case (ar_ad)
      16'h07b0: ar_di = {32'd0, dcsr_o[31:0]};
      16'h07b1: ar_di = dpc_o;
      default : ar_di = {32'd0, reg_model[ar_ad]};
    endcase
  end
  always_ff @(posedge clk)
    if (ar_en == TRUE && ar_wr == TRUE) reg_model[ar_ad] <= ar_do[31:0];

  // TB responder: abstract memory, single-cycle ack, gated on core_halted.
  localparam MEM_WORDS = 4096;
  logic [31:0] mem_model [0:MEM_WORDS-1];
  wire  [11:0] mem_idx = am_ad[13:2];
  logic am_inflight, am_done_q;
  always_ff @(posedge clk) begin
    am_done_q <= 1'b0;
    if ((am_en == TRUE) && core_halted) begin
      if (!am_inflight) begin
        am_inflight <= 1'b1;
        am_done_q   <= 1'b1;
        if (am_wr == TRUE) mem_model[mem_idx] <= am_do[31:0];
      end
    end else begin
      am_inflight <= 1'b0;
    end
  end
  always_comb begin
    am_di   = {32'd0, mem_model[mem_idx]};
    am_done = am_done_q;
  end

  // --------------------------------------------------------------------------
  // Score-keeping
  // --------------------------------------------------------------------------
  int pass_cnt = 0, fail_cnt = 0;
  task automatic check(input string name, input logic [63:0] got,
                       input logic [63:0] exp);
    if (got === exp) begin
      pass_cnt++; $display("  [PASS] %-34s got=0x%0h", name, got);
    end else begin
      fail_cnt++; $display("  [FAIL] %-34s got=0x%0h exp=0x%0h", name, got, exp);
    end
  endtask

  // --------------------------------------------------------------------------
  // BSCAN data-register bit-bang (BSCANE2 gives CAPTURE/SHIFT/UPDATE directly).
  // TDO is sampled from bscan_tap's shift register LSB for the active chain.
  // --------------------------------------------------------------------------
  localparam realtime TPH = 40.0;    // tck half-phase (ns); >> clk for the CDC

  function automatic logic sample_tdo(input [3:0] chain);
    case (chain)
      4'd2:    sample_tdo = dut.tap_u.idcode[0];   // USER2 IDCODE
      4'd3:    sample_tdo = dut.tap_u.dtmcs[0];    // USER3 DMI register
      4'd4:    sample_tdo = dut.tap_u.dmi[0];      // USER4 DTMCS register
      default: sample_tdo = 1'b0;
    endcase
  endfunction

  task automatic tck_pulse();
    #(TPH) jbus_tck = 1'b1;          // rising edge: bscan_tap captures/shifts
    #(TPH) jbus_tck = 1'b0;
  endtask

  // One BSCAN DR scan of `n` bits on USER `chain`. Returns shifted-out data.
  task automatic bscan_dr(input [3:0] chain, input int n,
                          input logic [63:0] din, output logic [63:0] dout);
    int i;
    dout = '0;
    jbus_sel = chain; jbus_tdi = 1'b0;
    jbus_capture = 1'b0; jbus_shift = 1'b0; jbus_update = 1'b0;
    #(TPH);
    // Capture
    jbus_capture = 1'b1; tck_pulse(); jbus_capture = 1'b0;
    // Shift (LSB first); sample current LSB before each shifting edge
    jbus_shift = 1'b1;
    for (i = 0; i < n; i++) begin
      jbus_tdi = din[i];
      dout[i]  = sample_tdo(chain);
      tck_pulse();
    end
    jbus_shift = 1'b0;
    // Update
    jbus_update = 1'b1; tck_pulse(); jbus_update = 1'b0;
    jbus_sel = 4'd0;
    #(TPH);
  endtask

  // DMI register (USER3): {addr[6:0], data[31:0], wr_en, rd_en}; op 10=wr 01=rd
  task automatic dmi_write(input [6:0] addr, input [31:0] data);
    logic [63:0] d; bscan_dr(4'd3, 41, {17'd0, addr, data, 2'b10}, d);
  endtask
  task automatic dmi_read(input [6:0] addr, output [31:0] data);
    logic [63:0] d;
    bscan_dr(4'd3, 41, {17'd0, addr, 32'd0, 2'b01}, d);   // issue read
    bscan_dr(4'd3, 41, {17'd0, addr, 32'd0, 2'b00}, d);   // capture rdata
    data = d[33:2];
  endtask

  // DM register addresses
  localparam [6:0] A_DATA0=7'h04, A_DATA1=7'h05, A_DMCONTROL=7'h10,
                   A_DMSTATUS=7'h11, A_ABSTRACTCS=7'h16, A_COMMAND=7'h17;

  task automatic abs_reg_write(input [15:0] regno, input [31:0] val);
    dmi_write(A_DATA0, val);
    dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd2, 1'b0, 1'b0, 1'b1, 1'b1, regno});
  endtask
  task automatic abs_reg_read(input [15:0] regno, output [31:0] val);
    dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd2, 1'b0, 1'b0, 1'b1, 1'b0, regno});
    dmi_read(A_DATA0, val);
  endtask

  // --------------------------------------------------------------------------
  // Test sequence
  // --------------------------------------------------------------------------
  logic [63:0] dr; logic [31:0] rd, st; int guard, i;
  initial begin
    for (i = 0; i < REG_N; i++)     reg_model[i] = 32'd0;
    for (i = 0; i < MEM_WORDS; i++) mem_model[i] = 32'd0;

    repeat (10) @(posedge clk);
    rst = 1'b0;
    repeat (10) @(posedge clk);

    $display("================================================================");
    $display(" Onboard JTAG (BSCAN) front-end test — bscan_tap.sv via BSCANE2 stub");
    $display("================================================================");

    // ---- USER2: IDCODE (jtag_id tied 0 -> reads 0x00000001) ----
    bscan_dr(4'd2, 32, 64'd0, dr);
    check("USER2 IDCODE", dr[31:0], 32'h0000_0001);

    // ---- USER4: DTMCS (version=1, abits=7) ----
    bscan_dr(4'd4, 32, 64'd0, dr);
    check("DTMCS version", dr[3:0], 4'd1);
    check("DTMCS abits",   dr[9:4], 6'd7);

    // ---- USER3: DMI round-trip via DMCONTROL ----
    dmi_write(A_DMCONTROL, 32'h0000_0001);   // dmactive=1
    dmi_read (A_DMCONTROL, rd);
    check("DMI r/w DMCONTROL.dmactive", rd[0], 1'b1);

    dmi_read(A_DMSTATUS, st);
    check("DMSTATUS version=2",     st[3:0], 4'd2);
    check("DMSTATUS authenticated", st[7],   1'b1);
    check("DMSTATUS allrunning",    st[11],  1'b1);

    // ---- Halt the (modelled) core via DMI ----
    dmi_write(A_DMCONTROL, 32'h8000_0001);   // haltreq | dmactive
    guard = 0;
    do begin dmi_read(A_DMSTATUS, st); guard++; end while (!st[9] && guard < 40);
    check("DMSTATUS allhalted", st[9], 1'b1);
    check("core_halted (probe)", core_halted, 1'b1);

    // ---- Abstract register access through the BSCAN DMI ----
    abs_reg_write(16'h1005, 32'hDEAD_BEEF);  // GPR x5
    abs_reg_read (16'h1005, rd);
    check("GPR x5 write/readback", rd, 32'hDEAD_BEEF);

    dmi_read(A_ABSTRACTCS, st);
    check("ABSTRACTCS cmderr==0",    st[10:8], 3'd0);
    check("ABSTRACTCS datacount==1", st[3:0],  4'd1);

    // ---- Resume ----
    dmi_write(A_DMCONTROL, 32'h4000_0001);   // resumereq | dmactive
    guard = 0;
    do begin dmi_read(A_DMSTATUS, st); guard++; end while (!st[17] && guard < 40);
    dmi_write(A_DMCONTROL, 32'h0000_0001);
    repeat (20) @(posedge clk);
    dmi_read(A_DMSTATUS, st);
    check("DMSTATUS allrunning (post-resume)", st[11], 1'b1);
    check("core_running (probe)", core_running, 1'b1);

    $display("================================================================");
    $display(" BSCAN JTAG SUMMARY: %0d passed, %0d failed", pass_cnt, fail_cnt);
    if (fail_cnt == 0) $display(" RESULT: ALL TESTS PASSED");
    else               $display(" RESULT: %0d FAILURE(S)", fail_cnt);
    $display("================================================================");
    $finish;
  end

  initial begin
    #20_000_000;
    $display(" RESULT: TIMEOUT");
    $finish;
  end

endmodule

`default_nettype wire
