// ============================================================================
// jtag_tb.sv  -  Directed JTAG / RISC-V Debug TAP-driver testbench
// ----------------------------------------------------------------------------
// Self-contained, Verilator-friendly testbench that bit-bangs the JTAG TAP
// (tck/tms/tdi/tdo) the same way OpenOCD's remote_bitbang driver would, and
// verifies the on-chip debug stack:
//
//     dtm  (TAP FSM + IDCODE/DTMCS/DMI scan registers)
//       -> dmi_to_dm_sync  (tck->clk pulse synchronizer)
//          -> dm  (Debug Module registers + abstract-command FSM)
//             -> ar_* / am_* abstract access ports
//
// The core side is modelled with the REAL core_dbg_fsm (halt/resume + dcsr/dpc)
// plus lightweight TB responders for the abstract register-file and memory
// ports, wired the way soc_top.sv connects them (am_done gated on core_halted).
//
// No OpenOCD, no DPI, no sockets -> fully automated PASS/FAIL, runs fast
// under Verilator in timing/binary mode.
//
// Build/run:  make -f verilator.mk jtag
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

import common_pkg::*;
import debug_pkg::*;

module jtag_tb;

  // --------------------------------------------------------------------------
  // Parameters / timing
  // --------------------------------------------------------------------------
  localparam realtime CLK_HALF  =  5.0;   // core clock  : 10 ns period (100 MHz)
  localparam realtime TCK_HALF  = 50.0;   // JTAG clock  : 100 ns period (10 MHz)
                                          // TCK must be >> CLK so the tck->clk
                                          // DMI pulse synchronizer catches it.

  // DTM constants (from dtm.sv)
  localparam [31:0] EXP_IDCODE  = 32'h10e31913;
  localparam [3:0]  EXP_VERSION = 4'h1;
  localparam [5:0]  EXP_ABITS   = 6'd7;

  // IR opcodes (debug_pkg::tap_ins_e)
  localparam [4:0] IR_IDCODE = 5'b00001;
  localparam [4:0] IR_DTMCS  = 5'b10000;
  localparam [4:0] IR_DMI    = 5'b10001;
  localparam [4:0] IR_BYPASS = 5'b11111;

  // DM register addresses (debug_pkg::dm_addresses_e), 7-bit DMI address field
  localparam [6:0] A_DATA0      = 7'h04;
  localparam [6:0] A_DATA1      = 7'h05;
  localparam [6:0] A_DMCONTROL  = 7'h10;
  localparam [6:0] A_DMSTATUS   = 7'h11;
  localparam [6:0] A_ABSTRACTCS = 7'h16;
  localparam [6:0] A_COMMAND    = 7'h17;
  localparam [6:0] A_ABSTAUTO   = 7'h18;

  localparam IRLEN = 5;
  localparam DMILEN = 41;  // 7 addr + 32 data + 2 op

  // --------------------------------------------------------------------------
  // DUT I/O
  // --------------------------------------------------------------------------
  logic clk;
  logic rst;       // active high (dm rst_i / core_dbg_fsm reset_i)
  logic tck, tms, tdi;
  logic trstn;
  wire  tdo;

  // DM <-> core_dbg_fsm status
  wire onebit_sig_e haltreq, resumereq, ndmreset;
  logic core_resumeack, core_running, core_halted;

  // abstract register access port (debug_top <-> core_dbg_fsm + TB regfile)
  wire onebit_sig_e ar_en, ar_wr;
  wire [15:0]       ar_ad;
  wire [31:0]       ar_do;
  logic [31:0]      ar_di;
  logic             ar_done;

  // abstract memory access port (debug_top <-> TB memory model)
  wire onebit_sig_e am_en, am_wr;
  wire [2:0]        am_st;
  wire [31:0]       am_ad;
  wire [31:0]       am_do;
  logic [31:0]      am_di;
  logic             am_done;

  // --------------------------------------------------------------------------
  // DUT: debug_top (dtm + dmi_to_dm_sync + dm)
  // --------------------------------------------------------------------------
  debug_top dut (
    .tms_i        (tms),
    .tck_i        (tck),
    .trstn_i      (trstn),
    .tdi_i        (tdi),
    .tdo_o        (tdo),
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

  // --------------------------------------------------------------------------
  // Core side: real core_dbg_fsm for halt/resume + dcsr/dpc
  // (pipeline retires one instr/cycle; no traps/ebreak in this unit test)
  // --------------------------------------------------------------------------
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
    .dbg_ar_do       ({32'd0, ar_do})
  );

  // --------------------------------------------------------------------------
  // TB responder: abstract register file (GPRs/CSRs the core would expose)
  //   - read  : ar_di = reg_model[ar_ad]   (dcsr/dpc routed from core_dbg_fsm)
  //   - write : reg_model[ar_ad] <= ar_do
  //   - ar_done asserted while ar_en (dm assumes 1-cycle register access)
  // --------------------------------------------------------------------------
  localparam REG_N = 1 << 16;
  logic [31:0] reg_model [0:REG_N-1];

  always_comb begin
    ar_done = logic'(ar_en);
    case (ar_ad)
      16'h07b0: ar_di = dcsr_o[31:0];   // dcsr
      16'h07b1: ar_di = dpc_o[31:0];    // dpc
      default : ar_di = reg_model[ar_ad];
    endcase
  end

  always_ff @(posedge clk) begin
    if (ar_en == TRUE && ar_wr == TRUE)
      reg_model[ar_ad] <= ar_do;
  end

  // --------------------------------------------------------------------------
  // TB responder: abstract memory (the WB-attached RAM, accessible when halted)
  //   - am_done = registered am_en, gated on core_halted (mirrors soc_top)
  //   - word granular model (size field exercised; data path is 32-bit)
  // --------------------------------------------------------------------------
  localparam MEM_WORDS = 4096;          // 16 KB window
  logic [31:0] mem_model [0:MEM_WORDS-1];
  wire  [11:0] mem_idx = am_ad[13:2];

  // Single-cycle ack one-shot (mirrors wb_s2m_io_ack: am_done is a 1-cycle
  // pulse, NOT level). A multi-cycle am_done would let the DM re-capture
  // data0 in its POST state where am_ad=0.
  logic am_inflight, am_done_q;
  always_ff @(posedge clk) begin
    am_done_q <= 1'b0;
    if ((am_en == TRUE) && core_halted) begin
      if (!am_inflight) begin
        am_inflight <= 1'b1;
        am_done_q   <= 1'b1;                 // assert ack for exactly 1 cycle
        if (am_wr == TRUE) mem_model[mem_idx] <= am_do;
      end
    end else begin
      am_inflight <= 1'b0;
    end
  end
  always_comb begin
    am_di   = mem_model[mem_idx];
    am_done = am_done_q;
  end

  // --------------------------------------------------------------------------
  // Clock + reset
  // --------------------------------------------------------------------------
  initial clk = 1'b0;
  always #(CLK_HALF) clk = ~clk;

  // --------------------------------------------------------------------------
  // Score-keeping
  // --------------------------------------------------------------------------
  int pass_cnt = 0;
  int fail_cnt = 0;

  task automatic check(input string name, input logic [63:0] got,
                       input logic [63:0] exp);
    if (got === exp) begin
      pass_cnt++;
      $display("  [PASS] %-34s got=0x%0h", name, got);
    end else begin
      fail_cnt++;
      $display("  [FAIL] %-34s got=0x%0h exp=0x%0h", name, got, exp);
    end
  endtask

  // ==========================================================================
  // Low-level JTAG bit-bang
  // ==========================================================================
  // One TCK cycle: drive tms/tdi while tck low, sample tdo (launched on the
  // previous falling edge), then rising edge (TAP samples + shifts), then
  // falling edge (tdo updates).
  task automatic jtag_clk(input logic tms_v, input logic tdi_v,
                          output logic tdo_v);
    tms = tms_v;
    tdi = tdi_v;
    #1 tdo_v = tdo;             // settle: let prior falling-edge NBA on tdo_o
                               // commit before sampling (avoids delta race)
    #(TCK_HALF-1) tck = 1'b1;   // rising edge: TAP samples tms/tdi, shifts
    #(TCK_HALF)   tck = 1'b0;   // falling edge: tdo_o updates for next bit
  endtask

  // Force TAP to Test-Logic-Reset then park in Run-Test/Idle.
  task automatic tap_reset();
    logic t;
    trstn = 1'b0;               // async TAP reset
    tck = 1'b0; tms = 1'b1; tdi = 1'b0;
    #(TCK_HALF*2);
    trstn = 1'b1;
    repeat (6) jtag_clk(1'b1, 1'b0, t);  // >=5 TMS=1 -> Test-Logic-Reset
    jtag_clk(1'b0, 1'b0, t);             // -> Run-Test/Idle
  endtask

  // Shift an IR scan (Run-Test/Idle -> ... -> Run-Test/Idle).
  task automatic ir_scan(input logic [IRLEN-1:0] ir);
    logic t;
    int i;
    jtag_clk(1'b1, 1'b0, t);   // Select-DR-Scan
    jtag_clk(1'b1, 1'b0, t);   // Select-IR-Scan
    jtag_clk(1'b0, 1'b0, t);   // Capture-IR
    jtag_clk(1'b0, 1'b0, t);   // -> Shift-IR (capture loaded on this edge)
    for (i = 0; i < IRLEN; i++)
      jtag_clk((i==IRLEN-1), ir[i], t);  // LSB first; last bit -> Exit1-IR
    jtag_clk(1'b1, 1'b0, t);   // Update-IR
    jtag_clk(1'b0, 1'b0, t);   // Run-Test/Idle
  endtask

  // Shift a DR scan of `n` bits; returns captured/shifted-out value.
  task automatic dr_scan(input int n, input logic [63:0] din,
                         output logic [63:0] dout);
    logic t;
    int i;
    dout = '0;
    jtag_clk(1'b1, 1'b0, t);   // Select-DR-Scan
    jtag_clk(1'b0, 1'b0, t);   // Capture-DR
    jtag_clk(1'b0, 1'b0, t);   // -> Shift-DR (capture loaded on this edge)
    for (i = 0; i < n; i++) begin
      jtag_clk((i==n-1), din[i], t);     // LSB first; last bit -> Exit1-DR
      dout[i] = t;
    end
    jtag_clk(1'b1, 1'b0, t);   // Update-DR
    jtag_clk(1'b0, 1'b0, t);   // Run-Test/Idle
  endtask

  // ==========================================================================
  // DMI access (assumes IR == DMI already)
  // ==========================================================================
  // DMI scan layout (41b): {addr[6:0], data[31:0], op[1:0]}  op: 1=read 2=write
  task automatic dmi_write(input [6:0] addr, input [31:0] data);
    logic [63:0] d;
    dr_scan(DMILEN, {17'd0, addr, data, 2'b10}, d);
  endtask

  task automatic dmi_read(input [6:0] addr, output [31:0] data);
    logic [63:0] d;
    dr_scan(DMILEN, {17'd0, addr, 32'd0, 2'b01}, d);  // issue read
    dr_scan(DMILEN, {17'd0, addr, 32'd0, 2'b00}, d);  // shift out captured data
    data = d[33:2];
  endtask

  // ==========================================================================
  // Higher-level debug operations
  // ==========================================================================
  // Abstract register access: cmdtype=0
  //   command = {8'h00, 1'b0, aarsize[2:0], 1'b0, 1'b0, transfer, write, regno}
  task automatic abs_reg_write(input [15:0] regno, input [31:0] val);
    dmi_write(A_DATA0, val);
    dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd2, 1'b0, 1'b0, 1'b1, 1'b1, regno});
  endtask

  task automatic abs_reg_read(input [15:0] regno, output [31:0] val);
    dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd2, 1'b0, 1'b0, 1'b1, 1'b0, regno});
    dmi_read(A_DATA0, val);
  endtask

  // Abstract memory access: cmdtype=2
  //   command = {8'h02, 1'b0, aamsize[2:0], 1'b0, postinc, 1'b0, write, 16'd0}
  task automatic abs_mem_write(input [31:0] addr, input [31:0] val);
    dmi_write(A_DATA1, addr);
    dmi_write(A_DATA0, val);
    dmi_write(A_COMMAND, {8'h02, 1'b0, 3'd2, 1'b0, 1'b0, 1'b0, 1'b1, 16'd0});
  endtask

  task automatic abs_mem_read(input [31:0] addr, output [31:0] val);
    dmi_write(A_DATA1, addr);
    dmi_write(A_COMMAND, {8'h02, 1'b0, 3'd2, 1'b0, 1'b0, 1'b0, 1'b0, 16'd0});
    dmi_read(A_DATA0, val);
  endtask

  task automatic dm_halt();
    int guard;
    logic [31:0] s;
    dmi_write(A_DMCONTROL, 32'h8000_0001);   // haltreq | dmactive
    guard = 0;
    do begin
      dmi_read(A_DMSTATUS, s);
      guard++;
    end while (!s[9] && guard < 50);          // allhalted
  endtask

  task automatic dm_resume();
    int guard;
    logic [31:0] s;
    dmi_write(A_DMCONTROL, 32'h4000_0001);   // resumereq | dmactive
    guard = 0;
    do begin
      dmi_read(A_DMSTATUS, s);
      guard++;
    end while (!s[17] && guard < 50);         // allresumeack
    dmi_write(A_DMCONTROL, 32'h0000_0001);   // drop resumereq, stay dmactive
  endtask

  // ==========================================================================
  // Test sequence
  // ==========================================================================
  logic [63:0] dr;
  logic [31:0] rd, s;
  logic [31:0] image [0:7];
  int i;

  initial begin
    // init models
    for (i = 0; i < REG_N; i++)  reg_model[i] = 32'd0;
    for (i = 0; i < MEM_WORDS; i++) mem_model[i] = 32'd0;
    for (i = 0; i < 8; i++) image[i] = 32'hA5A50000 + i;

    tck = 0; tms = 1; tdi = 0; trstn = 1;
    rst = 1'b1;
    repeat (8) @(posedge clk);
    rst = 1'b0;
    repeat (4) @(posedge clk);

    $display("============================================================");
    $display(" JTAG / RISC-V Debug TAP directed test");
    $display("============================================================");

    // ----------------------------------------------------------------
    // Layer 1: TAP / DTM
    // ----------------------------------------------------------------
    $display("-- Layer 1: TAP FSM + DTM registers --");
    tap_reset();

    // After TAP reset, IR defaults to IDCODE -> DR scan reads IDCODE.
    dr_scan(32, 64'd0, dr);
    check("IDCODE (reset default)", dr[31:0], EXP_IDCODE);

    // Explicit IR=IDCODE
    ir_scan(IR_IDCODE);
    dr_scan(32, 64'd0, dr);
    check("IDCODE (explicit IR)", dr[31:0], EXP_IDCODE);

    // DTMCS: version[3:0], abits[9:4]
    ir_scan(IR_DTMCS);
    dr_scan(32, 64'd0, dr);
    check("DTMCS version", dr[3:0],  EXP_VERSION);
    check("DTMCS abits",   dr[9:4],  EXP_ABITS);

    // BYPASS: single 0 register; shifting 1 in/out delayed by 1 bit
    ir_scan(IR_BYPASS);
    dr_scan(8, 64'h00000000000000AA, dr);  // through 1-bit bypass -> 0xAA<<1 sampled
    check("BYPASS shifts (capture=0)", dr[0], 1'b0);

    // ----------------------------------------------------------------
    // Layer 2 setup: DMI round-trip via DMCONTROL
    // ----------------------------------------------------------------
    $display("-- Layer 2: DMI read/write + Debug Module core --");
    ir_scan(IR_DMI);

    dmi_write(A_DMCONTROL, 32'h0000_0001);   // dmactive=1
    dmi_read(A_DMCONTROL, rd);
    check("DMI r/w DMCONTROL.dmactive", rd[0], 1'b1);

    dmi_read(A_DMSTATUS, s);
    check("DMSTATUS version=2", s[3:0], 4'd2);
    check("DMSTATUS authenticated", s[7], 1'b1);
    check("DMSTATUS allrunning (pre-halt)", s[11], 1'b1);

    // ----------------------------------------------------------------
    // Halt
    // ----------------------------------------------------------------
    dm_halt();
    dmi_read(A_DMSTATUS, s);
    check("DMSTATUS allhalted", s[9], 1'b1);
    check("DMSTATUS anyhalted", s[8], 1'b1);
    check("core_halted (probe)", core_halted, 1'b1);

    // ----------------------------------------------------------------
    // Layer 3: abstract register access (GPR + CSR)
    // ----------------------------------------------------------------
    $display("-- Layer 3: abstract command register access --");
    abs_reg_write(16'h1005, 32'hDEAD_BEEF);  // x5
    abs_reg_read (16'h1005, rd);
    check("GPR x5 write/readback", rd, 32'hDEAD_BEEF);

    abs_reg_write(16'h100a, 32'h1234_5678);  // x10
    abs_reg_read (16'h100a, rd);
    check("GPR x10 write/readback", rd, 32'h1234_5678);

    // CSR dpc (0x7b1) routed through real core_dbg_fsm
    abs_reg_write(16'h07b1, 32'h8000_0040);
    abs_reg_read (16'h07b1, rd);
    check("CSR dpc write/readback", rd, 32'h8000_0040);

    // abstractcs: cmderr clean, datacount=1
    dmi_read(A_ABSTRACTCS, s);
    check("ABSTRACTCS cmderr==0", s[10:8], 3'd0);
    check("ABSTRACTCS datacount==1", s[3:0], 4'd1);

    // ----------------------------------------------------------------
    // Layer 4: abstract memory access + image load
    // ----------------------------------------------------------------
    $display("-- Layer 4: abstract memory access / image load --");
    abs_mem_write(32'h0000_0100, 32'hCAFE_F00D);
    abs_mem_read (32'h0000_0100, rd);
    check("MEM word write/readback", rd, 32'hCAFE_F00D);

    // load an 8-word image, then read back and verify
    for (i = 0; i < 8; i++)
      abs_mem_write(32'h0000_0200 + (i*4), image[i]);
    begin
      logic ok;
      ok = 1'b1;
      for (i = 0; i < 8; i++) begin
        abs_mem_read(32'h0000_0200 + (i*4), rd);
        if (rd !== image[i]) ok = 1'b0;
      end
      check("8-word image load + verify", ok, 1'b1);
    end

    // ----------------------------------------------------------------
    // Resume
    // ----------------------------------------------------------------
    $display("-- Resume --");
    dm_resume();
    dmi_read(A_DMSTATUS, s);
    check("DMSTATUS allrunning (post-resume)", s[11], 1'b1);
    check("core_running (probe)", core_running, 1'b1);

    // ----------------------------------------------------------------
    // ndmreset toggle (DMCONTROL.ndmreset)
    // ----------------------------------------------------------------
    $display("-- ndmreset --");
    dmi_write(A_DMCONTROL, 32'h0000_0003);   // ndmreset=1, dmactive=1
    check("ndmreset asserted", logic'(ndmreset), 1'b1);
    dmi_write(A_DMCONTROL, 32'h0000_0001);   // clear ndmreset
    check("ndmreset cleared", logic'(ndmreset), 1'b0);

    // ----------------------------------------------------------------
    // Summary
    // ----------------------------------------------------------------
    $display("============================================================");
    $display(" JTAG TEST SUMMARY: %0d passed, %0d failed", pass_cnt, fail_cnt);
    if (fail_cnt == 0) $display(" RESULT: ALL TESTS PASSED");
    else               $display(" RESULT: %0d FAILURE(S)", fail_cnt);
    $display("============================================================");
    $finish;
  end

  // Global watchdog
  initial begin
    #5_000_000;
    $display(" RESULT: TIMEOUT - test did not finish");
    $finish;
  end

endmodule

`default_nettype wire
