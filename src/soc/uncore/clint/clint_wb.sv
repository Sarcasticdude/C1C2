module clint_wb #(
  // ACLINT layout (RISC-V ACLINT spec: MSWI block + MTIMER block).
  // CLINT_BASE = 0x20010000 (per wb_intercon.sv MATCH_ADDR/MASK 0xffff0000).
  // MSIP    @ base + 0x0000   (MSWI block, 1 hart)
  // MTIMECMP @ base + 0x4000/0x4004 (low/high)
  // MTIME    @ base + 0xBFF8/0xBFFC (low/high)
  parameter MSIP               = 32'h20010000,
  parameter MTIMECMP_LOW_ADDR  = 32'h20014000,
  parameter MTIMECMP_HIGH_ADDR = 32'h20014004,
  parameter MTIME_LOW_ADDR     = 32'h2001BFF8,
  parameter MTIME_HIGH_ADDR    = 32'h2001BFFC
)(
  // Core (Wishbone) interface using core clock clk_i
  input  wire        clk_i,    // Core clock
  input  wire        rst_i,    // Synchronous reset (active high)
  input  wire        cyc_i,    // Cycle valid
  input  wire        stb_i,    // Strobe valid
  input  wire [31:0] adr_i,    // Address (in the CLINT region)
  input  wire        we_i,     // Write enable
`ifdef CLINT_WB64
  // CLINT_WB64 (2026-09-14): full 64-bit lanes so an 8-byte store (sd mtimecmp / mtime)
  // updates both halves in ONE access; 32-bit accesses keep working (sel[7:4]=0).
  input  wire [7:0]  sel_i,    // Byte select (8 lanes)
  input  wire [63:0] dat_i,    // Write data (64-bit)
  output reg  [63:0] dat_o,    // Read data (64-bit)
`else
  input  wire [3:0]  sel_i,    // Byte select
  input  wire [31:0] dat_i,    // Write data
  output reg  [31:0] dat_o,    // Read data
`endif
  output reg         ack_o,    // Wishbone acknowledge

  input wire         halt,
  // Timer interrupt output: asserted when mtime >= mtimecmp
  output wire        timer_irq,
  output wire        msip_out,
  // 64-bit mtime value, routed up to the core's csr_file for the
  // `time` CSR (0xC01 / rdtime). Lets S/U-mode rdtime read the CLINT
  // mtime directly instead of trapping to M-mode (OpenSBI emulation).
  output wire [63:0] mtime_o
`ifdef SIM_INT_GEN
  // SIM_INT_GEN (2026-09-14, SIMULATION/TEST ONLY): software-controlled external interrupt lines
  // for ACT (RVMODEL_SET/CLR_MEXT_INT). base+0x8000 bit0 = force MEIP, base+0x8004 bit0 = force SEIP.
  ,output wire       sim_meip,
  output wire        sim_seip
`endif
);

  // 64-bit mtime registers (split into two 32-bit registers)
  reg [31:0] mtime_lo;
  reg [31:0] mtime_hi;
  
  // 64-bit mtimecmp registers (split into two 32-bit registers)
  reg [31:0] mtimecmp_lo;
  reg [31:0] mtimecmp_hi;
  wire mtime_tick;
  wire mtime_we;      // VCS-parse: declared before use at line ~137 (def below)
  reg [31:0] msip;    // Software interruts reg
`ifdef SIM_INT_GEN
  localparam SIM_MEIP_ADDR = 32'h20018000;
  localparam SIM_SEIP_ADDR = 32'h20018004;
  reg sim_meip_q, sim_seip_q;
  assign sim_meip = sim_meip_q;
  assign sim_seip = sim_seip_q;
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      sim_meip_q <= 1'b0;
      sim_seip_q <= 1'b0;
    end else if (cyc_i && stb_i && we_i && sel_i[0]) begin
      if (adr_i == SIM_MEIP_ADDR) sim_meip_q <= dat_i[0];
      if (adr_i == SIM_SEIP_ADDR) sim_seip_q <= dat_i[0];
    end
  end
`endif

`ifdef Y2_DUAL_CLOCK
  // Y2 (N=4 slow-clock 2026-06-07): core_clk = 20.3125 MHz (ui_clk / 4).
  // Mod-3 single-cycle pulse → mtime ticks at 6.7708 MHz. DTS
  // timebase-frequency must be <6770833> when rebuilding for Y2.
  // See CLAUDE.md Common Issue #35 and
  // SLOW_CLOCK_N4_ANALYSIS_2026_06_07.md §1.2.
  reg [1:0] tick_cnt;
  reg       tick_pulse;
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      tick_cnt   <= 2'd0;
      tick_pulse <= 1'b0;
    end else if (tick_cnt == 2'd2) begin
      tick_cnt   <= 2'd0;
      tick_pulse <= 1'b1;
    end else begin
      tick_cnt   <= tick_cnt + 2'd1;
      tick_pulse <= 1'b0;
    end
  end
  assign mtime_tick = tick_pulse;
`else
  // ÷2 prescaler: core clock is 20 MHz; mtime ticks at 10 MHz to match
  // the DTS timebase-frequency = 10000000 advertised to OpenSBI/Linux.
  reg tick_div;
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) tick_div <= 1'b0;
    else       tick_div <= ~tick_div;
  end
  assign mtime_tick = tick_div;
`endif

  //-------------------------------------------------------------------------
  // Core clock domain: Update mtime and mtimecmp registers and handle Wishbone accesses.
  //-------------------------------------------------------------------------
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      mtime_lo    <= 32'd0;
      mtime_hi    <= 32'd0;
      // AUDIT-FIX CLINT-B1 (cvw clint_apb.sv:82,118): reset MTIMECMP to all-ones so
      // (mtime >= mtimecmp) is FALSE out of reset. With a 0 reset, 0 >= 0 asserted
      // MTIP at t0 (spurious timer interrupt / non-zero mip readback at reset).
      mtimecmp_lo <= 32'hFFFFFFFF;
      mtimecmp_hi <= 32'hFFFFFFFF;
      msip        <= 32'd0;
    end else begin
      // Process Wishbone write accesses.
      // When a write is enabled (cyc_i, stb_i, we_i) the corresponding register
      // is updated according to the address and byte select.
      // AUDIT-FIX CLINT-B2 (cvw clint_apb.sv:103,147): MTIME is free-running; only a
      // write to MTIME itself suppresses the auto-increment that cycle. The old code
      // gated the increment on the `else` of "any block write", so a write to MSIP or
      // MTIMECMP (frequent under IPI traffic) also dropped a mtime tick -> bounded
      // mtime drift. Decouple: process writes always, and increment unless THIS write
      // targets a MTIME register.
      if (cyc_i && stb_i && we_i) begin
        case (adr_i)
          MTIMECMP_LOW_ADDR: begin
            if (sel_i[0]) mtimecmp_lo[7:0]   <= dat_i[7:0];
            if (sel_i[1]) mtimecmp_lo[15:8]  <= dat_i[15:8];
            if (sel_i[2]) mtimecmp_lo[23:16] <= dat_i[23:16];
            if (sel_i[3]) mtimecmp_lo[31:24] <= dat_i[31:24];
          end
          MTIMECMP_HIGH_ADDR: begin
            if (sel_i[0]) mtimecmp_hi[7:0]   <= dat_i[7:0];
            if (sel_i[1]) mtimecmp_hi[15:8]  <= dat_i[15:8];
            if (sel_i[2]) mtimecmp_hi[23:16] <= dat_i[23:16];
            if (sel_i[3]) mtimecmp_hi[31:24] <= dat_i[31:24];
          end
          MTIME_LOW_ADDR: begin
            if (sel_i[0]) mtime_lo[7:0]   <= dat_i[7:0];
            if (sel_i[1]) mtime_lo[15:8]  <= dat_i[15:8];
            if (sel_i[2]) mtime_lo[23:16] <= dat_i[23:16];
            if (sel_i[3]) mtime_lo[31:24] <= dat_i[31:24];
          end
          MTIME_HIGH_ADDR: begin
            if (sel_i[0]) mtime_hi[7:0]   <= dat_i[7:0];
            if (sel_i[1]) mtime_hi[15:8]  <= dat_i[15:8];
            if (sel_i[2]) mtime_hi[23:16] <= dat_i[23:16];
            if (sel_i[3]) mtime_hi[31:24] <= dat_i[31:24];
          end
          MSIP: begin
            if (sel_i[0]) msip[7:0]   <= dat_i[7:0];
            if (sel_i[1]) msip[15:8]  <= dat_i[15:8];
            if (sel_i[2]) msip[23:16] <= dat_i[23:16];
            if (sel_i[3]) msip[31:24] <= dat_i[31:24];
          end
        endcase
`ifdef CLINT_WB64
        // Upper lanes of an 8-byte store at the LOW address write the HIGH register.
        // (A 32-bit store to +4 arrives lane-swapped on sel[3:0] at the HIGH address above.)
        case (adr_i)
          MTIMECMP_LOW_ADDR: begin
            if (sel_i[4]) mtimecmp_hi[7:0]   <= dat_i[39:32];
            if (sel_i[5]) mtimecmp_hi[15:8]  <= dat_i[47:40];
            if (sel_i[6]) mtimecmp_hi[23:16] <= dat_i[55:48];
            if (sel_i[7]) mtimecmp_hi[31:24] <= dat_i[63:56];
          end
          MTIME_LOW_ADDR: begin
            if (sel_i[4]) mtime_hi[7:0]   <= dat_i[39:32];
            if (sel_i[5]) mtime_hi[15:8]  <= dat_i[47:40];
            if (sel_i[6]) mtime_hi[23:16] <= dat_i[55:48];
            if (sel_i[7]) mtime_hi[31:24] <= dat_i[63:56];
          end
          default: ;
        endcase
`endif
      end

      // Increment the mtime counter on a mtime_tick, unless THIS cycle has a write to
      // a MTIME register (which takes priority over the increment for that cycle).
      if (mtime_tick & ~halt & ~mtime_we) begin
        if (mtime_lo == 32'hFFFFFFFF) begin
          mtime_lo <= 32'd0;
          mtime_hi <= mtime_hi + 1;
        end else begin
          mtime_lo <= mtime_lo + 1;
        end
      end
    end
  end

  // AUDIT-FIX CLINT-B2: a write specifically targeting a MTIME register this cycle.
  assign mtime_we = cyc_i && stb_i && we_i &&
                  ((adr_i == MTIME_LOW_ADDR) || (adr_i == MTIME_HIGH_ADDR));

  //-------------------------------------------------------------------------
  // Combinational read logic for the Wishbone interface.
  //-------------------------------------------------------------------------
  always @(*) begin
`ifdef CLINT_WB64
    // LOW address returns the full 64-bit register; HIGH address returns the upper half in
    // the low lanes (the bridge de-swaps addr[2]=1 reads, the load aligner picks the bytes).
    case (adr_i)
      MTIMECMP_LOW_ADDR:  dat_o = {mtimecmp_hi, mtimecmp_lo};
      MTIMECMP_HIGH_ADDR: dat_o = {32'd0, mtimecmp_hi};
      MTIME_LOW_ADDR:     dat_o = {mtime_hi, mtime_lo};
      MTIME_HIGH_ADDR:    dat_o = {32'd0, mtime_hi};
      MSIP :              dat_o = {32'd0, msip};
`ifdef SIM_INT_GEN
      SIM_MEIP_ADDR:      dat_o = {63'd0, sim_meip_q};
      SIM_SEIP_ADDR:      dat_o = {63'd0, sim_seip_q};
`endif
      default:            dat_o = 64'd0;
    endcase
`else
    case (adr_i)
      MTIMECMP_LOW_ADDR:  dat_o = mtimecmp_lo;
      MTIMECMP_HIGH_ADDR: dat_o = mtimecmp_hi;
      MTIME_LOW_ADDR:     dat_o = mtime_lo;
      MTIME_HIGH_ADDR:    dat_o = mtime_hi;
      MSIP :              dat_o = msip;
      default:            dat_o = 32'd0;
    endcase
`endif
  end

  // Generate Wishbone acknowledge signal.
  always @(*) begin
    ack_o = cyc_i && stb_i;
  end

  //-------------------------------------------------------------------------
  // Timer Interrupt Generation
  //-------------------------------------------------------------------------
  // Combine the 32-bit registers into a 64-bit value for comparison.
  wire [63:0] mtime_val    = {mtime_hi, mtime_lo};
  wire [63:0] mtimecmp_val = {mtimecmp_hi, mtimecmp_lo};
  assign msip_out = msip[0];
  assign mtime_o  = mtime_val;

  // The timer interrupt is asserted when mtime is greater than or equal to mtimecmp.
  assign timer_irq = (mtime_val >= mtimecmp_val);

endmodule
