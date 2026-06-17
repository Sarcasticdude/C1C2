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
  // hw_015 (2026-06-07): DATA2/DATA3 hold the XLEN=64 abstract memory address
  // (arg1 low+high). Per RISC-V Debug Spec §3.6.1.1.
  localparam [6:0] A_DATA2      = 7'h06;
  localparam [6:0] A_DATA3      = 7'h07;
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
  wire [63:0]       ar_do;                  // Issue 11: RV64 abstract data path
  logic [63:0]      ar_di;
  logic             ar_done;

  // abstract memory access port (debug_top <-> TB memory model)
  wire onebit_sig_e am_en, am_wr;
  wire [2:0]        am_st;
  wire [31:0]       am_ad;
  wire [63:0]       am_do;                  // widened for port match; mem model 32-bit
  logic [63:0]      am_di;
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
    .dbg_ar_do       (ar_do)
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
      16'h07b0: ar_di = {32'd0, dcsr_o[31:0]};      // dcsr (32-bit per spec)
      16'h07b1: ar_di = dpc_o;                      // dpc (XLEN=64)
      default : ar_di = {32'd0, reg_model[ar_ad]};  // 32-bit reg model
    endcase
  end

  always_ff @(posedge clk) begin
    if (ar_en == TRUE && ar_wr == TRUE)
      reg_model[ar_ad] <= ar_do[31:0];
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

  // 64-bit variants — aarsize=3. Required for OpenOCD RV64 examine.
  // (Silicon bring-up 2026-06-06: dm.sv:136 hardcoded aasize=2 only → cmderr=2;
  //  fixed to also accept aasize=3. This task gates that fix from regressing.)
  task automatic abs_reg_write64(input [15:0] regno, input [63:0] val);
    dmi_write(A_DATA0, val[31:0]);
    dmi_write(A_DATA1, val[63:32]);
    dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd3, 1'b0, 1'b0, 1'b1, 1'b1, regno});
  endtask

  task automatic abs_reg_read64(input [15:0] regno, output [63:0] val);
    logic [31:0] lo, hi;
    dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd3, 1'b0, 1'b0, 1'b1, 1'b0, regno});
    dmi_read(A_DATA0, lo);
    dmi_read(A_DATA1, hi);
    val = {hi, lo};
  endtask

  // Abstract memory access: cmdtype=2
  //   command = {8'h02, 1'b0, aamsize[2:0], 1'b0, postinc, 1'b0, write, 16'd0}
  // hw_015 (2026-06-07): XLEN=64 memory address goes in data2 (low) + data3 (high).
  // Updated to match the spec-compliant DM register layout. (See dm.sv hw_015.)
  task automatic abs_mem_write(input [31:0] addr, input [31:0] val);
    dmi_write(A_DATA2, addr);       // arg1 low (address low 32)
    dmi_write(A_DATA3, 32'd0);      // arg1 high (PA is 32-bit on this SoC)
    dmi_write(A_DATA0, val);        // arg0 low (data low 32)
    dmi_write(A_COMMAND, {8'h02, 1'b0, 3'd2, 1'b0, 1'b0, 1'b0, 1'b1, 16'd0});
  endtask

  task automatic abs_mem_read(input [31:0] addr, output [31:0] val);
    dmi_write(A_DATA2, addr);       // arg1 low
    dmi_write(A_DATA3, 32'd0);      // arg1 high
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

    // abstractcs: cmderr clean, datacount=2 (post-2026-06-05 patch enabling RV64 abstract CSR R/W via OpenOCD)
    dmi_read(A_ABSTRACTCS, s);
    check("ABSTRACTCS cmderr==0", s[10:8], 3'd0);
    // hw_015 (2026-06-07): datacount=4 now (data0..data3) to expose data2/data3
    // for XLEN=64 abstract memory address per Debug Spec §3.6.1.1.
    check("ABSTRACTCS datacount==4", s[3:0], 4'd4);

    // ----------------------------------------------------------------
    // Layer 3b: aarsize=3 (RV64) abstract reads/writes — Issue 11 Part 2.
    // Silicon-discovered bug (2026-06-06): dm.sv hardcoded a check rejecting
    // anything but aasize=2 with cmderr=Not-Supported. OpenOCD examine uses
    // aarsize=3 for RV64 misa read → cmderr=2 → mis-detects XLEN=32. Fixed
    // by allowing aasize=3. These checks verify both:
    //   1) aarsize=3 command does NOT set cmderr=2 (the regression target)
    //   2) The full 64-bit value round-trips through data0 + data1.
    // ----------------------------------------------------------------
    $display("-- Layer 3b: aarsize=3 (RV64 abstract) --");
    begin
      logic [63:0] dr64;

      // Clear any prior cmderr by writing 1s into abstractcs[10:8] (W1C semantics)
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      dmi_read(A_ABSTRACTCS, s);
      check("aarsize3.precondition cmderr cleared", s[10:8], 3'd0);

      // Round-trip dpc (XLEN=64 via core_dbg_fsm) using aarsize=3
      abs_reg_write64(16'h07b1, 64'hDEAD_BEEF_CAFE_F00D);
      abs_reg_read64 (16'h07b1, dr64);
      check("aarsize3.dpc roundtrip (full 64)", dr64, 64'hDEAD_BEEF_CAFE_F00D);

      // No cmderr from the aarsize=3 command — proves dm.sv:136 fix
      dmi_read(A_ABSTRACTCS, s);
      check("aarsize3.cmderr==0", s[10:8], 3'd0);

      // Sanity: aarsize=1 (16-bit, illegal for our RV64) must still set cmderr=2
      // to prove the gate still rejects truly unsupported sizes.
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd1, 1'b0, 1'b0, 1'b1, 1'b0, 16'h07b1});
      dmi_read(A_ABSTRACTCS, s);
      check("aarsize=1 rejected (cmderr==2)", s[10:8], 3'd2);

      // Reset cmderr for any tests that follow
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
    end

    // ----------------------------------------------------------------
    // Layer 3c: OpenOCD-flavor scenarios — Priv Spec §3.5 / Debug Spec §3.7
    // Exercises edges that OpenOCD examine + runtime hammer in real use.
    // ----------------------------------------------------------------
    $display("-- Layer 3c: OpenOCD-flavor scenarios --");
    begin
      logic [63:0] dr64;
      logic ok_back2back;
      int i_b2b;

      // 1) Back-to-back abstract reads (OpenOCD does this during exam to read
      // misa, then dpc, then dcsr in rapid succession). Each command must
      // complete before the next is issued — verify cmderr stays clean.
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      ok_back2back = 1'b1;
      for (i_b2b = 0; i_b2b < 4; i_b2b++) begin
        abs_reg_read(16'h1005, rd);
        dmi_read(A_ABSTRACTCS, s);
        if (s[10:8] !== 3'd0) ok_back2back = 1'b0;
      end
      check("4x back-to-back abs_reg_read cmderr clean", ok_back2back, 1'b1);

      // 2) Abstract write then immediate read (OpenOCD GDB session pattern)
      abs_reg_write(16'h1005, 32'h11223344);
      abs_reg_read (16'h1005, rd);
      check("abs write→read round-trip", rd, 32'h11223344);
      dmi_read(A_ABSTRACTCS, s);
      check("post write→read cmderr==0", s[10:8], 3'd0);

      // 3) DPC aarsize=3 vs aarsize=2 — OpenOCD examines mixed-width during boot.
      // Spec: abstract command behavior with valid sizes both work without
      // sticky cmderr from prior aarsize-1 attempt.
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      abs_reg_write64(16'h07b1, 64'hF1F2_F3F4_A1A2_A3A4);
      abs_reg_read64 (16'h07b1, dr64);
      check("dpc aarsize3 round-trip clean state", dr64, 64'hF1F2_F3F4_A1A2_A3A4);
      // Now read same dpc with aarsize=2 — should return low 32 only
      abs_reg_read(16'h07b1, rd);
      check("dpc aarsize2 sees low 32", rd, 32'hA1A2_A3A4);
    end

    // ----------------------------------------------------------------
    // Layer 3d: Preemptive failure tests (silicon never hit these, but
    // OpenOCD edge paths could). Added 2026-06-06 per user directive: "add
    // additional tests that can cause failure or causing failure in this
    // bitstream and everytime rtl should pass all of them".
    // ----------------------------------------------------------------
    $display("-- Layer 3d: preemptive failure-mode tests --");
    begin
      // Test B: sticky cmderr requires W1C to clear.
      // (1) Cause a cmderr=2 by issuing aarsize=1 (illegal for RV64).
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);   // W1C any prior cmderr
      dmi_read(A_ABSTRACTCS, s);
      check("3d.B1 cmderr cleared after W1C", s[10:8], 3'd0);
      dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd1, 1'b0, 1'b0, 1'b1, 1'b0, 16'h07b1});
      dmi_read(A_ABSTRACTCS, s);
      check("3d.B2 cmderr=2 after aarsize=1", s[10:8], 3'd2);
      // (2) Issue valid aarsize=2 — must FAIL because cmderr is sticky.
      // Spec: "If cmderr != 0, the command does not execute."
      dmi_write(A_COMMAND, {8'h00, 1'b0, 3'd2, 1'b0, 1'b0, 1'b1, 1'b0, 16'h1005});
      dmi_read(A_ABSTRACTCS, s);
      check("3d.B3 valid cmd blocked while cmderr sticky", s[10:8], 3'd2);
      // (3) Clear via W1C and retry — must succeed.
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      dmi_read(A_ABSTRACTCS, s);
      check("3d.B4 cmderr cleared by W1C", s[10:8], 3'd0);
      abs_reg_read(16'h1005, rd);
      dmi_read(A_ABSTRACTCS, s);
      check("3d.B5 valid cmd succeeds after W1C clear", s[10:8], 3'd0);

      // Test C: aamsize=3 (64-bit memory access) — DM policy varies.
      // Our DM should either accept (cmderr=0) or reject with cmderr=2.
      // The hang case (cmderr stays busy) is the bug we guard against.
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      dmi_write(A_DATA1, 32'h0000_0040);            // dummy address
      dmi_write(A_COMMAND, {8'h02, 1'b0, 3'd3, 1'b0, 1'b0, 1'b0, 1'b0, 16'd0});
      dmi_read(A_ABSTRACTCS, s);
      check("3d.C aamsize=3 does not hang (cmderr in {0,2})",
            (s[10:8] === 3'd0) || (s[10:8] === 3'd2), 1'b1);
      check("3d.C abstractcs busy bit clear", s[12], 1'b0);
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);       // cleanup

      // Test E: DMI access during DM-reset cycle.
      // Clear dmactive (dmcontrol=0), then re-enable, then re-issue an
      // abstract read — must produce clean state, not stale data.
      dmi_write(A_DMCONTROL, 32'h0000_0000);        // dmactive=0
      dmi_write(A_DMCONTROL, 32'h0000_0001);        // dmactive=1
      // After dmactive cycle, halt the hart again for abstract access
      dm_halt();
      dmi_write(A_ABSTRACTCS, 32'h0000_0700);
      abs_reg_write(16'h1005, 32'hFEEDFACE);
      abs_reg_read (16'h1005, rd);
      check("3d.E abs cmd clean after DM-reset cycle", rd, 32'hFEEDFACE);
      dmi_read(A_ABSTRACTCS, s);
      check("3d.E cmderr clean after DM-reset cycle", s[10:8], 3'd0);
    end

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
