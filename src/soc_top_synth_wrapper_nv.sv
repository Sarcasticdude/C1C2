`timescale 1ns/1ps

// =============================================================================
// soc_top_synth_wrapper_nv.sv — Concordia-2 on the Digilent Nexys Video
// (XC7A200T-1SBG484C, 512 MB DDR3). Selected by ::BOARD_NV in run_synthesis_y2.tcl,
// which also defines DDR3_NV (soc_top's DDR3 port/MIG branch) and reads
// pin-assignment-nv-bscan.xdc + src/soc/mig_nv.
//
// Differences from the A7 wrapper (soc_top_synth_wrapper.sv):
//   * 8 switches / 8 LEDs (was 16/16).
//   * DDR3 ports (15-bit address, reset_n, no CS) instead of DDR2.
//   * SD card in NATIVE 4-bit mode (sdcard_wrap / LiteSDCard), as on the AXKU5:
//     IOBUFs on CMD and DAT[3:0], card detect on GPIO[16]. SPI2 no longer reaches
//     the card, so SW[1] is a plain switch again.
//   * ui_clk is 100 MHz (DDR3-800, 4:1), so the core MMCM is re-parameterised:
//       core_clk = 100 MHz * NV_CORE_MULT / NV_CORE_CDIV
//     default 6.5 / 64 = 10.15625 MHz (VCO 650 MHz), the same frequency every
//     A7 software constant (DTB timebase, UART divisor) was built for.
//     run_synth_then_impl_y2.tcl derives the core_clk constraint from the same
//     two numbers (::NV_CORE_MULT / ::NV_CORE_CDIV), so they cannot disagree.
//   * The 128:13 ui:core ratio is NOT an integer, so the core-reset synchronizer
//     is a true async crossing; the impl script constrains it as on the AXKU5.
//
// Verified so far on this board (2026-11-04): clock R4, LEDs, switches, reset,
// UART pins (nv_smoke), DDR3 calibration + 512 MB AXI test (nv_ddr3_test).
// =============================================================================

`ifdef BEHAVIORAL_DDR
  `error "BEHAVIORAL_DDR is sim-only — must NOT be defined for FPGA synthesis."
`endif
`ifndef DDR3_NV
  `error "soc_top_synth_wrapper_nv.sv needs DDR3_NV (set ::BOARD_NV 1 in the wrap)."
`endif
`ifndef CORE_CLK_MMCM
  `error "soc_top_synth_wrapper_nv.sv supports only the CORE_CLK_MMCM core clock (set ::CORE_CLK_MMCM 1)."
`endif
`ifndef USE_FPGA_JTAG
  `error "soc_top_synth_wrapper_nv.sv supports only the onboard-JTAG (BSCAN) build."
`endif

`ifndef NV_CORE_MULT
  `define NV_CORE_MULT 6.500
`endif
`ifndef NV_CORE_CDIV
  `define NV_CORE_CDIV 64.000
`endif

module soc_top_synth_wrapper
    import cvw::*;
(
    input  logic        CPU_RESETN,

    // UART (FT232R on J13; AA19 = FPGA TX, V18 = FPGA RX)
    output logic        o_uart_tx,
    input  logic        i_uart_rx,

    // GPIO — 8 switches in, 8 LEDs out
    input  logic [7:0]  SW,
    output logic [7:0]  LED,

    // microSD, native 4-bit
    output logic        sd_clk,
    inout  wire         sd_cmd,
    inout  wire  [3:0]  sd_dat,
    output logic        sd_reset,   // slot power enable, driven LOW (see below)
    input  logic        sd_cd,      // card detect -> GPIO[16]

    // DDR3
    inout  wire [15:0]  ddr3_dq,
    inout  wire [1:0]   ddr3_dqs_p,
    inout  wire [1:0]   ddr3_dqs_n,
    output wire [14:0]  ddr3_addr,
    output wire [2:0]   ddr3_ba,
    output wire         ddr3_ras_n,
    output wire         ddr3_cas_n,
    output wire         ddr3_we_n,
    output wire         ddr3_reset_n,
    output wire [0:0]   ddr3_ck_p,
    output wire [0:0]   ddr3_ck_n,
    output wire [0:0]   ddr3_cke,
    output wire [1:0]   ddr3_dm,
    output wire [0:0]   ddr3_odt,

    // 100 MHz board clock on R4 (bank 34). MIG SystemClock = No Buffer.
    input  wire         sys_clk_i
`ifdef ETH_NV
    ,
    // Gigabit Ethernet, RTL8211E-VL, RGMII (bank 13, 2.5 V); pins in src/soc/eth/eth_nv.xdc
    input  wire         eth_rx_clk,
    input  wire [3:0]   eth_rxd,
    input  wire         eth_rx_ctl,
    output wire         eth_tx_clk,
    output wire [3:0]   eth_txd,
    output wire         eth_tx_ctl,
    output wire         eth_mdc,
    inout  wire         eth_mdio,
    output wire         eth_rst_n
`endif
`ifdef C1C2
    ,
    // C1C2 secure zone, Pmod JA (3.3 V); pins in src/soc/c1c2/c1c2_nv.xdc.
    // Top row takes a PmodUSBUART as it is: pin 2 = our TX, pin 3 = our RX.
    output wire         c1_uart_tx,       // JA2  secure core console
    input  wire         c1_uart_rx,       // JA3
    // Bottom row: status, for a scope or a Pmod LED strip
    output wire         c1_c2_release,    // JA7  application core out of reset
    output wire         c1_app_lock,      // JA8  secure core locked out of the application zone
    output wire         c1_alert_fatal,   // JA9
    output wire         c1_alert_recov    // JA10
`endif
);

    `include "BranchPredictorType.vh"
    `include "config.vh"
    `include "config-shared.vh"
    `include "parameter-defs.vh"

    // MIG outputs
    wire ui_clk_w, ui_clk_sync_rst_w, mmcm_locked_w, init_calib_complete_w;

    // -------------------------------------------------------------------
    // Shared IBUF on sys_clk_i + 200 MHz IDELAYCTRL refclk PLLE2.
    // Identical to the A7 wrapper and to nv_ddr3_test (silicon-proven on this
    // board: calibration + 512 MB test pass).
    // -------------------------------------------------------------------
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

    // -------------------------------------------------------------------
    // Core clock: dedicated MMCM off ui_clk (100 MHz).
    //   VCO = 100 * NV_CORE_MULT   must be in [600, 1200] MHz (-1 grade)
    //   core = VCO / NV_CORE_CDIV  (0.125 steps on both)
    // Instance / net names match the A7 wrapper: run_synth_then_impl_y2.tcl
    // finds u_core_clk_mmcm, and the reset-sync constraint finds
    // y2_core_rst_sync / init_calib_settled.
    // -------------------------------------------------------------------
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) wire core_clk;
    wire core_mmcm_clkout0, core_mmcm_fb, core_mmcm_locked, core_mmcm_fbout;
`ifdef CORE_CLK_MMCM_FBBUF_OFF
    assign core_mmcm_fb = core_mmcm_fbout;                                 // bare feedback loop
`else
    (* keep = "true" *) BUFG u_core_mmcm_fb_bufg (.I(core_mmcm_fbout), .O(core_mmcm_fb)); // matched-feedback deskew
`endif
    MMCME2_BASE #(
        .BANDWIDTH          ("OPTIMIZED"),
        .CLKIN1_PERIOD      (10.000),           // 100 MHz ui_clk
        .DIVCLK_DIVIDE      (1),
        .CLKFBOUT_MULT_F    (`NV_CORE_MULT),
        .CLKFBOUT_PHASE     (0.000),
        .CLKOUT0_DIVIDE_F   (`NV_CORE_CDIV),
        .CLKOUT0_DUTY_CYCLE (0.500),
        .CLKOUT0_PHASE      (0.000),
        .STARTUP_WAIT       ("FALSE")
    ) u_core_clk_mmcm (
        .CLKIN1   (ui_clk_w),
        .CLKFBIN  (core_mmcm_fb),
        .CLKFBOUT (core_mmcm_fbout),
        .CLKFBOUTB(),
        .CLKOUT0  (core_mmcm_clkout0),
        .CLKOUT0B (), .CLKOUT1(), .CLKOUT1B(), .CLKOUT2(), .CLKOUT2B(),
        .CLKOUT3  (), .CLKOUT3B(), .CLKOUT4(), .CLKOUT5(), .CLKOUT6(),
        .LOCKED   (core_mmcm_locked),
        .PWRDWN   (1'b0),
        .RST      (ui_clk_sync_rst_w)
    );
    BUFG u_core_clk_bufg (.I(core_mmcm_clkout0), .O(core_clk));

    // -------------------------------------------------------------------
    // Core reset: unchanged from the A7 wrapper (hw040 settle + 6-stage sync).
    // -------------------------------------------------------------------
    wire y2_mig_rst_n = mmcm_locked_w & ~ui_clk_sync_rst_w & core_mmcm_locked;

    reg [12:0] init_calib_settle_cnt = 13'b0;
    reg        init_calib_settled    = 1'b0;
    always @(posedge ui_clk_w or posedge ui_clk_sync_rst_w) begin
        if (ui_clk_sync_rst_w) begin
            init_calib_settle_cnt <= 13'b0;
            init_calib_settled    <= 1'b0;
        end else if (init_calib_complete_w) begin
            if (~init_calib_settle_cnt[12])
                init_calib_settle_cnt <= init_calib_settle_cnt + 13'b1;
            else
                init_calib_settled <= 1'b1;
        end
    end

    (* ASYNC_REG = "TRUE", DONT_TOUCH = "true" *) reg [5:0] y2_core_rst_sync = 6'b0;
    always @(posedge core_clk or negedge y2_mig_rst_n) begin
        if (!y2_mig_rst_n) y2_core_rst_sync <= 6'b0;
        else               y2_core_rst_sync <= {y2_core_rst_sync[4:0], init_calib_settled};
    end
    wire core_reset_n = y2_core_rst_sync[5];

    // -------------------------------------------------------------------
    // GPIO: SW[7:0] -> GPIO[7:0], sd_cd -> GPIO[16] (same bit as the A7).
    // LED[7:1] <- GPIO[7:1], LED[0] = DDR3 calibration done.
    // -------------------------------------------------------------------
    wire [31:0] i_gpio_w = {15'b0, sd_cd, 8'b0, SW[7:0]};
    wire [31:0] o_gpio_w;
    assign LED = {o_gpio_w[7:1], init_calib_complete_w};

    // -------------------------------------------------------------------
    // microSD, native 4-bit. pin = oe ? o : Z; pull-ups on CMD/DAT in the XDC.
    // -------------------------------------------------------------------
    wire       sd_clk_o, sd_cmd_o, sd_cmd_oe, sd_cmd_i, sd_dat_oe;
    wire [3:0] sd_dat_o, sd_dat_i;

    assign sd_clk = sd_clk_o;
    IOBUF u_sd_cmd_iobuf (.IO(sd_cmd), .I(sd_cmd_o), .T(~sd_cmd_oe), .O(sd_cmd_i));
    genvar gi;
    generate for (gi = 0; gi < 4; gi++) begin : g_sd_dat
        IOBUF u_sd_dat_iobuf (.IO(sd_dat[gi]), .I(sd_dat_o[gi]), .T(~sd_dat_oe), .O(sd_dat_i[gi]));
    end endgenerate

    // SD_RESET (V20) is the slot power switch enable. Driven LOW = slot powered,
    // which is what LiteX's add_sdcard does for this board (pads.rst = 0) and what
    // the A7 reference manual specifies for the same circuit. Constant: native mode
    // has no software reason to cut card power.
    assign sd_reset = 1'b0;

`ifdef ETH_NV
    // -------------------------------------------------------------------
    // Ethernet clocks: MMCM off the 100 MHz board clock (as in Forencich's NexysVideo
    // example): VCO 1000 MHz, 125 MHz and 125 MHz @ 90 deg for the RGMII TX path.
    // -------------------------------------------------------------------
    wire eth_mmcm_fb, eth_mmcm_locked, eth_clk125_pre, eth_clk90_pre, eth_gtx_clk, eth_gtx_clk90;
    MMCME2_BASE #(
        .BANDWIDTH         ("OPTIMIZED"),
        .CLKIN1_PERIOD     (10.000),
        .DIVCLK_DIVIDE     (1),
        .CLKFBOUT_MULT_F   (10.000),
        .CLKOUT0_DIVIDE_F  (8.000),
        .CLKOUT0_PHASE     (0.000),
        .CLKOUT1_DIVIDE    (8),
        .CLKOUT1_PHASE     (90.000),
        .REF_JITTER1       (0.010),
        .STARTUP_WAIT      ("FALSE")
    ) u_eth_mmcm (
        .CLKIN1   (sys_clk_ibuf),
        .CLKFBIN  (eth_mmcm_fb),
        .CLKFBOUT (eth_mmcm_fb),
        .CLKFBOUTB(),
        .CLKOUT0  (eth_clk125_pre), .CLKOUT0B (),
        .CLKOUT1  (eth_clk90_pre),  .CLKOUT1B (),
        .CLKOUT2  (), .CLKOUT2B (), .CLKOUT3 (), .CLKOUT3B (), .CLKOUT4 (), .CLKOUT5 (), .CLKOUT6 (),
        .LOCKED   (eth_mmcm_locked),
        .PWRDWN   (1'b0),
        .RST      (~CPU_RESETN)
    );
    BUFG u_eth_clk125_bufg (.I(eth_clk125_pre), .O(eth_gtx_clk));
    BUFG u_eth_clk90_bufg  (.I(eth_clk90_pre),  .O(eth_gtx_clk90));

    // gtx_rst: active high, synchronous to gtx_clk, released 4 cycles after MMCM lock
    (* ASYNC_REG = "TRUE" *) reg [3:0] eth_gtx_rst_sync = 4'hF;
    always @(posedge eth_gtx_clk or negedge eth_mmcm_locked) begin
        if (!eth_mmcm_locked) eth_gtx_rst_sync <= 4'hF;
        else                  eth_gtx_rst_sync <= {eth_gtx_rst_sync[2:0], 1'b0};
    end
    wire eth_gtx_rst = eth_gtx_rst_sync[3];

    // RX IDELAYs: FIXED, tap 0 (the RTL8211E adds the RX clock skew itself), as in
    // Forencich's NexysVideo example. Own IDELAYCTRL on the 200 MHz refclk (bank 13).
    IDELAYCTRL u_eth_idelayctrl (.REFCLK(clk_ref_200), .RST(~refclk_pll_locked), .RDY());
    wire [4:0] eth_rx_in  = {eth_rx_ctl, eth_rxd};
    wire [4:0] eth_rx_dly;
    generate for (gi = 0; gi < 5; gi++) begin : g_eth_idelay
        IDELAYE2 #(
            .IDELAY_TYPE           ("FIXED"),
            .IDELAY_VALUE          (0),
            .DELAY_SRC             ("IDATAIN"),
            .REFCLK_FREQUENCY      (200.0),
            .HIGH_PERFORMANCE_MODE ("TRUE"),
            .SIGNAL_PATTERN        ("DATA")
        ) u_idelay (
            .IDATAIN (eth_rx_in[gi]), .DATAOUT (eth_rx_dly[gi]),
            .DATAIN (1'b0), .C (1'b0), .CE (1'b0), .INC (1'b0), .CINVCTRL (1'b0),
            .CNTVALUEIN (5'd0), .CNTVALUEOUT (), .LD (1'b0), .LDPIPEEN (1'b0), .REGRST (1'b0)
        );
    end endgenerate

    // MDIO: bit-banged by the NIC's MDIO register; pin = oe ? o : Z (pull-up in the XDC)
    wire eth_mdio_o, eth_mdio_oe, eth_mdio_i;
    IOBUF u_eth_mdio_iobuf (.IO(eth_mdio), .I(eth_mdio_o), .T(~eth_mdio_oe), .O(eth_mdio_i));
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

        .sd_clk_o               (sd_clk_o),
        .sd_cmd_o               (sd_cmd_o),
        .sd_cmd_oe              (sd_cmd_oe),
        .sd_cmd_i               (sd_cmd_i),
        .sd_dat_o               (sd_dat_o),
        .sd_dat_oe              (sd_dat_oe),
        .sd_dat_i               (sd_dat_i),
`ifdef C1C2
        .c1_uart_tx_o           (c1_uart_tx),
        .c1_uart_rx_i           (c1_uart_rx),
        .c1_alert_fatal_o       (c1_alert_fatal),
        .c1_alert_recov_o       (c1_alert_recov),
        .c1_c2_release_o        (c1_c2_release),
        .c1_app_lock_o          (c1_app_lock),
`endif
`ifdef ETH_NV
        .eth_gtx_clk            (eth_gtx_clk),
        .eth_gtx_clk90          (eth_gtx_clk90),
        .eth_gtx_rst            (eth_gtx_rst),
        .eth_rgmii_rx_clk       (eth_rx_clk),
        .eth_rgmii_rxd          (eth_rx_dly[3:0]),
        .eth_rgmii_rx_ctl       (eth_rx_dly[4]),
        .eth_rgmii_tx_clk       (eth_tx_clk),
        .eth_rgmii_txd          (eth_txd),
        .eth_rgmii_tx_ctl       (eth_tx_ctl),
        .eth_mdc                (eth_mdc),
        .eth_mdio_o             (eth_mdio_o),
        .eth_mdio_oe            (eth_mdio_oe),
        .eth_mdio_i             (eth_mdio_i),
        .eth_phy_rst_n          (eth_rst_n),
`endif

        .ddr3_dq                (ddr3_dq),
        .ddr3_dqs_p             (ddr3_dqs_p),
        .ddr3_dqs_n             (ddr3_dqs_n),
        .ddr3_addr              (ddr3_addr),
        .ddr3_ba                (ddr3_ba),
        .ddr3_ras_n             (ddr3_ras_n),
        .ddr3_cas_n             (ddr3_cas_n),
        .ddr3_we_n              (ddr3_we_n),
        .ddr3_reset_n           (ddr3_reset_n),
        .ddr3_ck_p              (ddr3_ck_p),
        .ddr3_ck_n              (ddr3_ck_n),
        .ddr3_cke               (ddr3_cke),
        .ddr3_dm                (ddr3_dm),
        .ddr3_odt               (ddr3_odt),

        .sys_clk_i              (sys_clk_ibuf),
        .clk_ref_i              (clk_ref_200),
        // MIG reset is active-low; held until the 200 MHz refclk PLL locks (UG586).
        .sys_rst                (CPU_RESETN & refclk_pll_locked),

        .init_calib_complete    (init_calib_complete_w),
        .ui_clk_o               (ui_clk_w),
        .ui_clk_sync_rst_o      (ui_clk_sync_rst_w),
        .mmcm_locked_o          (mmcm_locked_w)
    );

endmodule
