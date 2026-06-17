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
  input  wire [3:0]  sel_i,    // Byte select
  input  wire [31:0] dat_i,    // Write data
  output reg  [31:0] dat_o,    // Read data
  output reg         ack_o,    // Wishbone acknowledge

  input wire         halt,
  // Timer interrupt output: asserted when mtime >= mtimecmp
  output wire        timer_irq,
  output wire        msip_out,
  // 64-bit mtime value, routed up to the core's csr_file for the
  // `time` CSR (0xC01 / rdtime). Lets S/U-mode rdtime read the CLINT
  // mtime directly instead of trapping to M-mode (OpenSBI emulation).
  output wire [63:0] mtime_o
);

  // 64-bit mtime registers (split into two 32-bit registers)
  reg [31:0] mtime_lo;
  reg [31:0] mtime_hi;
  
  // 64-bit mtimecmp registers (split into two 32-bit registers)
  reg [31:0] mtimecmp_lo;
  reg [31:0] mtimecmp_hi;
  wire mtime_tick;
  reg [31:0] msip;    // Software interruts reg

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
      mtimecmp_lo <= 32'd0;
      mtimecmp_hi <= 32'd0;
      msip        <= 32'd0;
    end else begin
      // Process Wishbone write accesses.
      // When a write is enabled (cyc_i, stb_i, we_i) the corresponding register
      // is updated according to the address and byte select.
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
      end else begin 

      // Increment the mtime counter only on a mtime_tick,
      // and only if there is no simultaneous write to mtime registers.
      // (You may choose the priority here; in this design, writes override the tick.)
      if (mtime_tick & ~halt) begin
        if (mtime_lo == 32'hFFFFFFFF) begin
          mtime_lo <= 32'd0;
          mtime_hi <= mtime_hi + 1;
        end else begin
          mtime_lo <= mtime_lo + 1;
        end
      end
    end
    end
  end

  //-------------------------------------------------------------------------
  // Combinational read logic for the Wishbone interface.
  //-------------------------------------------------------------------------
  always @(*) begin
    case (adr_i)
      MTIMECMP_LOW_ADDR:  dat_o = mtimecmp_lo;
      MTIMECMP_HIGH_ADDR: dat_o = mtimecmp_hi;
      MTIME_LOW_ADDR:     dat_o = mtime_lo;
      MTIME_HIGH_ADDR:    dat_o = mtime_hi;
      MSIP :              dat_o = msip;
      default:            dat_o = 32'd0;
    endcase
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
