`timescale 1ns/1ps

// FPGA synthesis MUST use the real MIG DDR2 controller. The behavioral AXI
// memory at src/tb/axi_behavioral_mem.sv is sim-only — it uses SystemVerilog
// associative arrays and unbounded `longint` keys that don't synthesize.
// `error fires at preprocessing time before any module elab, so a stray
// +define+BEHAVIORAL_DDR in run_synthesis.tcl stops the build hard.
`ifdef BEHAVIORAL_DDR
  `error "BEHAVIORAL_DDR is sim-only — must NOT be defined for FPGA synthesis. Drop +define+BEHAVIORAL_DDR and rebuild against the real MIG."
`endif

module soc_top_synth_wrapper
    import cvw::*;
(
    input  logic        CPU_RESETN,

    // UART
    output logic        o_uart_tx,
    input  logic        i_uart_rx,

    // JTAG (via Pmod) — soft DTM path. Under +define+USE_FPGA_JTAG the soft DTM
    // is replaced by the BSCANE2 bridge (bscan_tap.sv) attached to the Xilinx
    // config TAP, so these external Pmod pins disappear. See BSCAN_ONBOARD_JTAG_PLAN.md.
`ifndef USE_FPGA_JTAG
    input  logic        tck_i,
    input  logic        tdi_i,
    input  logic        tms_i,
    output logic        tdo_o,
`endif

    // GPIO — 16 switches in, 16 LEDs out
    input  logic [15:0] SW,
    output logic [15:0] LED,

    // DDR2 memory interface
    inout  wire [15:0]  ddr2_dq,
    inout  wire [1:0]   ddr2_dqs_p,
    inout  wire [1:0]   ddr2_dqs_n,
    output wire [12:0]  ddr2_addr,
    output wire [2:0]   ddr2_ba,
    output wire         ddr2_ras_n,
    output wire         ddr2_cas_n,
    output wire         ddr2_we_n,
    output wire [0:0]   ddr2_ck_p,
    output wire [0:0]   ddr2_ck_n,
    output wire [0:0]   ddr2_cke,
    output wire [0:0]   ddr2_cs_n,
    output wire [1:0]   ddr2_dm,
    output wire [0:0]   ddr2_odt,

    // MIG system clock — single-ended on E3 (board's 100 MHz CLK100MHZ).
    // MIG IP is regenerated with <SystemClock>No Buffer</SystemClock> +
    // <ReferenceClock>No Buffer</ReferenceClock>, so this wrapper owns BOTH
    // the IBUF on sys_clk_i AND the 200 MHz IDELAYCTRL refclk (via PLLE2 +
    // BUFG below). The IBUF'd sys_clk and the PLLE2's 200 MHz output are
    // passed down to soc_top as .sys_clk_i and .clk_ref_i. This closes the
    // WPWS = -4.736 ns the "Use System Clock" mode caused (MIG's IDELAYCTRL
    // needs 200 MHz; sys_clk_i is 100 MHz). See Common Issues #29, #41.
    input  wire         sys_clk_i
);

    `include "BranchPredictorType.vh"
    `include "config.vh"
    `include "config-shared.vh"
    `include "parameter-defs.vh"

    // MIG outputs
    wire ui_clk_w, ui_clk_sync_rst_w, mmcm_locked_w, init_calib_complete_w;

    wire sys_rst_w    = ~CPU_RESETN;

    // -------------------------------------------------------------------
    // Shared IBUF on sys_clk_i + 200 MHz refclk PLLE2.
    //
    // After the MIG regen with SystemClock=NO_BUFFER, MIG no longer puts an
    // IBUF on sys_clk_i internally, so the wrapper owns it. The same IBUF
    // output is fanned out to: (a) soc_top.sys_clk_i (→ MIG), and
    // (b) a 200 MHz PLLE2 that drives soc_top.clk_ref_i (→ MIG IDELAYCTRL).
    //
    // PLLE2: CLKIN=100, MULT=10 → VCO=1000 MHz (∈ [800,1600] OK),
    // DIVCLK_DIVIDE=1, CLKOUT0_DIVIDE=5 → 200 MHz.
    // Pin LOC + IOSTANDARD for sys_clk_i now lives in pin-assignment.xdc
    // (MIG XDC dropped them under SystemClock=NO_BUFFER).
    // See Common Issues #29, #41.
    wire sys_clk_ibuf;
    wire clk_ref_200_pre, clk_ref_200, refclk_pll_fb, refclk_pll_locked;

    IBUF u_sys_clk_ibuf (.I(sys_clk_i), .O(sys_clk_ibuf));

    PLLE2_BASE #(
        .BANDWIDTH         ("OPTIMIZED"),
        .CLKFBOUT_MULT     (10),
        .CLKFBOUT_PHASE    (0.0),
        .CLKIN1_PERIOD     (10.0),
        .CLKOUT0_DIVIDE    (5),
        .CLKOUT0_DUTY_CYCLE(0.5),
        .CLKOUT0_PHASE     (0.0),
        .DIVCLK_DIVIDE     (1),
        .REF_JITTER1       (0.010),
        .STARTUP_WAIT      ("FALSE")
    ) u_refclk_pll (
        .CLKOUT0  (clk_ref_200_pre),
        .CLKOUT1  (), .CLKOUT2(), .CLKOUT3(), .CLKOUT4(), .CLKOUT5(),
        .CLKFBOUT (refclk_pll_fb),
        .LOCKED   (refclk_pll_locked),
        .CLKIN1   (sys_clk_ibuf),
        .PWRDWN   (1'b0),
        .RST      (~CPU_RESETN),
        .CLKFBIN  (refclk_pll_fb)
    );

    BUFG u_clk_ref_200_bufg (.I(clk_ref_200_pre), .O(clk_ref_200));

`ifdef Y2_DUAL_CLOCK
    // Y2 dual-clock: core_clk = ui_clk_w / 3 via Johnson-style fabric divider
    // + BUFG. core_reset_n is async-asserted from MIG locked & init_calib,
    // sync-deasserted through a 4-stage ASYNC_REG shift register clocked by
    // core_clk. See Y2_PLAN.md / CLAUDE.md Common Issues #32, #36.
    reg [1:0] y2_div3_q_pos;
    reg       y2_div3_q_neg;
    always @(posedge ui_clk_w or posedge ui_clk_sync_rst_w) begin
        if (ui_clk_sync_rst_w) y2_div3_q_pos <= 2'b00;
        else                   y2_div3_q_pos <= (y2_div3_q_pos == 2'd2) ? 2'd0 : (y2_div3_q_pos + 2'd1);
    end
    always @(negedge ui_clk_w or posedge ui_clk_sync_rst_w) begin
        if (ui_clk_sync_rst_w) y2_div3_q_neg <= 1'b0;
        else                   y2_div3_q_neg <= (y2_div3_q_pos == 2'd1);
    end
    wire y2_core_clk_pre = y2_div3_q_pos[1] | y2_div3_q_neg;
    wire core_clk;
    BUFG u_core_clk_bufg (.I(y2_core_clk_pre), .O(core_clk));

    wire y2_mig_rst_n = CPU_RESETN & mmcm_locked_w & ~ui_clk_sync_rst_w;
    (* ASYNC_REG = "TRUE" *) reg [3:0] y2_core_rst_sync;
    always @(posedge core_clk or negedge y2_mig_rst_n) begin
        if (!y2_mig_rst_n) y2_core_rst_sync <= 4'b0;
        else               y2_core_rst_sync <= {y2_core_rst_sync[2:0], init_calib_complete_w};
    end
    wire core_reset_n = y2_core_rst_sync[3];
`else
    // Single clock domain: core_clk == ui_clk.
    wire core_clk     = ui_clk_w;
    wire core_reset_n = CPU_RESETN & mmcm_locked_w;
`endif

    // Switches → GPIO[15:0] input; LED[14:1] ← GPIO[14:1]; LED[0] = DDR2 calib done
    wire [31:0] i_gpio_w = {16'b0, SW};
    wire [31:0] o_gpio_w;
`ifdef BSCAN_LED_DEBUG
    // Throwaway debug build: the sticky-LED DMI-request probe overrides the GPIO
    // LEDs. LED[7:0] = probe chain (see BSCAN_STICKY_LED_PROBE.md / bscan_tap.sv);
    // LED[15] = init_calib_complete (board-alive sanity).
    wire [7:0] dbg_led_w8;
    assign LED = {init_calib_complete_w, 7'd0, dbg_led_w8};
`else
    assign LED = {o_gpio_w[15:1], init_calib_complete_w};
`endif

    soc_top #(
        .P               (P),
        .DMEM_DEPTH      (8*256),
        .IMEM_DEPTH      (32*256),
        .NO_OF_GPIO_PINS (32),
        .NO_OF_SHARED_PINS(15)
    ) soc_inst (
        .clk                    (core_clk),
        .reset_n                (core_reset_n),

        .i_gpio                 (i_gpio_w),
        .o_gpio                 (o_gpio_w),
        .en_gpio                (),

        .o_uart1_tx             (o_uart_tx),
        .i_uart1_rx             (i_uart_rx),

`ifndef USE_FPGA_JTAG
        .tck_i                  (tck_i),
        .tdi_i                  (tdi_i),
        .tms_i                  (tms_i),
        .tdo_o                  (tdo_o),
`endif

        .ddr2_dq                (ddr2_dq),
        .ddr2_dqs_p             (ddr2_dqs_p),
        .ddr2_dqs_n             (ddr2_dqs_n),
        .ddr2_addr              (ddr2_addr),
        .ddr2_ba                (ddr2_ba),
        .ddr2_ras_n             (ddr2_ras_n),
        .ddr2_cas_n             (ddr2_cas_n),
        .ddr2_we_n              (ddr2_we_n),
        .ddr2_ck_p              (ddr2_ck_p),
        .ddr2_ck_n              (ddr2_ck_n),
        .ddr2_cke               (ddr2_cke),
        .ddr2_cs_n              (ddr2_cs_n),
        .ddr2_dm                (ddr2_dm),
        .ddr2_odt               (ddr2_odt),

        .sys_clk_i              (sys_clk_ibuf),
        .clk_ref_i              (clk_ref_200),
        .sys_rst                (sys_rst_w),

        .init_calib_complete    (init_calib_complete_w),
        .ui_clk_o               (ui_clk_w),
        .ui_clk_sync_rst_o      (ui_clk_sync_rst_w),
        .mmcm_locked_o          (mmcm_locked_w)
`ifdef BSCAN_LED_DEBUG
        , .dbg_led_o            (dbg_led_w8)
`endif
    );

endmodule
