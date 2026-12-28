// Board top for the Xilinx VC707 (XC7VX485T-2FFG1761): the Concordia-2 SoC (and, with C1C2,
// the secure zone) with the 1 GB DDR3 SODIMM on a 7-series MIG (DDR3_VC707, mig_vc707), the
// USB-UART (CP2103), the SD slot in native 4-bit mode, the on-board JTAG through BSCANE2
// and the 8 user LEDs. Pins and MIG project as the Concordia-2 multicore VC707 build, whose
// bitstream boots Linux on this board (checked 2026-12-28).
//
//   clocks  the MIG takes the 200 MHz differential system clock (E19 / E18) and makes
//           ui_clk (200 MHz). Core clock: MMCM on ui_clk, VCO 1000 MHz / VC707_CORE_CDIV
//           (default 20: 50 MHz). Names as in the Nexys Video top: the build flow looks for
//           u_core_clk_mmcm, y2_core_rst_sync and init_calib_settled.
//   reset   CPU_RESET (AV40, active high) resets the MIG; the SoC leaves reset after
//           calibration, both MMCM locks and a settle count, synchronized to the core clock.
//   UART    the board has one USB-UART. Without C1C2 it is Concordia-2's UART1. With C1C2
//           it carries both consoles (same baud rate): the secure core's until that core
//           releases the application core, Concordia-2's afterwards; whenever the secure
//           core transmits after that (a fatal message), its bytes take the line until it
//           has been idle for about 160 us. Receive follows the release bit.
//           The secure console alone is also on USER_SMA_GPIO_P (AN31), 1.8 V.
//   LEDs    0 DDR3 calibrated, 1 SoC out of reset, 2 GPIO[4], 3 application core released,
//           4 MIG MMCM locked, 5 core MMCM locked, 6 secure core locked out of the
//           application zone, 7 secure zone fatal alert (3, 6, 7 off without C1C2).
//           With ETH_NV: 4 SGMII link up, 5 SGMII link synchronized instead of the MMCM locks.
//   ETH_NV (+ ETH_GMII)  the NIC (c2_eth_nic) to the on-board Marvell 88E1111 over SGMII: the
//           Xilinx 1G/2.5G PCS/PMA IP sgmii_vc707 (made by run_synthesis_y2.tcl: SGMII,
//           auto-negotiation, GTX and its clocking inside the core). Its userclk2 (125 MHz) is
//           the NIC's GMII clock; 10/100 Mb/s go through sgmii_clk_en. Block and pins as the
//           Concordia-2 multicore VC707 build (feat/ace-interconnect).
`timescale 1ns/1ps
`ifdef BEHAVIORAL_DDR
  `error "BEHAVIORAL_DDR is sim-only: it must not be defined for FPGA synthesis."
`endif
`ifndef DDR3_VC707
  `error "soc_top_synth_wrapper_vc707.sv needs DDR3_VC707 (set ::BOARD_VC707 1 in the wrap)."
`endif
`ifndef USE_FPGA_JTAG
  `error "The VC707 build supports only the BSCANE2 (on-board JTAG) debug path: define USE_FPGA_JTAG."
`endif
`ifdef ETH_NV
`ifndef ETH_GMII
  `error "VC707 Ethernet is SGMII only: ETH_NV needs ETH_GMII (the NIC's GMII side on the PCS/PMA)."
`endif
`endif
`ifndef VC707_CORE_CDIV
  `define VC707_CORE_CDIV 20.0
`endif
module soc_top_synth_wrapper
    import cvw::*;
(
    input  wire         sys_rst,        // CPU_RESET, AV40, active high (the MIG's port name)
    output logic        o_uart_tx,      // AU36, to the CP2103's RXD
    input  logic        i_uart_rx,      // AU33, from the CP2103's TXD
    output logic [7:0]  LED,
    output logic        sd_clk,
    inout  wire         sd_cmd,
    inout  wire  [3:0]  sd_dat,
    input  logic        sd_cd,          // card detect, low when a card is in
`ifdef C1C2
    output wire         c1_uart_tx_mon, // AN31 USER_SMA_GPIO_P: secure console only
`endif
`ifdef ETH_NV
    output wire         sgmii_txp,      // AN2   88E1111 SGMII (GTX)
    output wire         sgmii_txn,      // AN1
    input  wire         sgmii_rxp,      // AM8
    input  wire         sgmii_rxn,      // AM7
    input  wire         sgmii_clk_p,    // AH8   SGMIICLK_Q0, 125 MHz (GTX reference)
    input  wire         sgmii_clk_n,    // AH7
    output wire         phy_mdc,        // AH31
    inout  wire         phy_mdio,       // AK33
    output wire         phy_rst_n,      // AJ33
`endif
    inout  wire [63:0]  ddr3_dq,
    inout  wire [7:0]   ddr3_dqs_p,
    inout  wire [7:0]   ddr3_dqs_n,
    output wire [13:0]  ddr3_addr,
    output wire [2:0]   ddr3_ba,
    output wire         ddr3_ras_n,
    output wire         ddr3_cas_n,
    output wire         ddr3_we_n,
    output wire         ddr3_reset_n,
    output wire [0:0]   ddr3_ck_p,
    output wire [0:0]   ddr3_ck_n,
    output wire [0:0]   ddr3_cke,
    output wire [0:0]   ddr3_cs_n,
    output wire [7:0]   ddr3_dm,
    output wire [0:0]   ddr3_odt,
    input  wire         sys_clk_p,      // 200 MHz, E19 (bank 38)
    input  wire         sys_clk_n       //          E18
);
    `include "BranchPredictorType.vh"
    `include "config.vh"
    `include "config-shared.vh"
    `include "parameter-defs.vh"

    wire ui_clk_w, ui_clk_sync_rst_w, mmcm_locked_w, init_calib_complete_w;

    // ---------------------------------------------------------------- core clock: MMCM on ui_clk
    (* keep = "true", dont_touch = "true" *) wire core_clk;
    wire core_mmcm_clkout0, core_mmcm_fb, core_mmcm_fbout, core_mmcm_locked;
`ifdef CORE_CLK_MMCM_FBBUF_OFF
    assign core_mmcm_fb = core_mmcm_fbout;
`else
    (* keep = "true" *) BUFG u_core_mmcm_fb_bufg (.I(core_mmcm_fbout), .O(core_mmcm_fb));
`endif
    MMCME2_BASE #(
        .BANDWIDTH          ("OPTIMIZED"),
        .CLKIN1_PERIOD      (5.000),            // 200 MHz ui_clk
        .DIVCLK_DIVIDE      (1),
        .CLKFBOUT_MULT_F    (5.000),            // VCO = 1000 MHz
        .CLKFBOUT_PHASE     (0.000),
        .CLKOUT0_DIVIDE_F   (`VC707_CORE_CDIV), // default 1000 / 20 = 50 MHz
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

    // ---------------------------------------------------------------- core reset
    wire y2_mig_rst_n = mmcm_locked_w & ~ui_clk_sync_rst_w & core_mmcm_locked;
    reg [14:0] init_calib_settle_cnt = 15'b0;
    reg        init_calib_settled    = 1'b0;
    always @(posedge ui_clk_w or posedge ui_clk_sync_rst_w) begin
        if (ui_clk_sync_rst_w) begin
            init_calib_settle_cnt <= 15'b0;
            init_calib_settled    <= 1'b0;
        end else if (init_calib_complete_w) begin
            if (~init_calib_settle_cnt[14]) init_calib_settle_cnt <= init_calib_settle_cnt + 15'b1;
            else                            init_calib_settled    <= 1'b1;
        end
    end
    (* ASYNC_REG = "TRUE", DONT_TOUCH = "true" *) reg [5:0] y2_core_rst_sync = 6'b0;
    always @(posedge core_clk or negedge y2_mig_rst_n) begin
        if (!y2_mig_rst_n) y2_core_rst_sync <= 6'b0;
        else               y2_core_rst_sync <= {y2_core_rst_sync[4:0], init_calib_settled};
    end
    wire core_reset_n = y2_core_rst_sync[5];

    // ---------------------------------------------------------------- GPIO, SD card
    wire [31:0] o_gpio_w;
    wire [31:0] i_gpio_w = {15'b0, sd_cd, 16'b0};      // card detect on GPIO 16, as on the other boards
    wire        sd_clk_o, sd_cmd_o, sd_cmd_oe, sd_cmd_i, sd_dat_oe;
    wire [3:0]  sd_dat_o, sd_dat_i;
    assign sd_clk = sd_clk_o;
    IOBUF u_sd_cmd_iobuf (.IO(sd_cmd), .I(sd_cmd_o), .T(~sd_cmd_oe), .O(sd_cmd_i));
    for (genvar gi = 0; gi < 4; gi++) begin : g_sd_dat
        IOBUF u_sd_dat_iobuf (.IO(sd_dat[gi]), .I(sd_dat_o[gi]), .T(~sd_dat_oe), .O(sd_dat_i[gi]));
    end

`ifdef ETH_NV
    // ---------------------------------------------------------------- Ethernet: SGMII PCS/PMA + MDIO
    // The PCS/PMA's independent (DRP / reset-timer) clock is the MIG's 200 MHz ui_clk; the IP is
    // held in reset until the MIG's MMCM has locked. gmii_rst: the PCS reset (or the GTX not yet
    // done) synchronized to userclk2.
    wire [15:0] sgmii_status;
    wire        eth_gmii_clk, eth_gmii_clk_en, eth_mmcm_locked, eth_resetdone;
    wire [7:0]  eth_gmii_txd, eth_gmii_rxd;
    wire        eth_gmii_tx_en, eth_gmii_tx_er, eth_gmii_rx_dv, eth_gmii_rx_er;
    wire        eth_mdc, eth_mdio_o, eth_mdio_oe, eth_mdio_i, eth_phy_rst_n;
    wire        eth_pcs_rst = ui_clk_sync_rst_w | ~mmcm_locked_w;
    // SGMII speed from the auto-negotiation result (status_vector[11:10]: 10 1000, 01 100, 00 10 Mb/s)
    wire [1:0]  eth_speed = sgmii_status[11:10];

    sgmii_vc707 u_sgmii (
        .gtrefclk_p             (sgmii_clk_p),
        .gtrefclk_n             (sgmii_clk_n),
        .gtrefclk_out           (),
        .gtrefclk_bufg_out      (),
        .txp                    (sgmii_txp),
        .txn                    (sgmii_txn),
        .rxp                    (sgmii_rxp),
        .rxn                    (sgmii_rxn),
        .independent_clock_bufg (ui_clk_w),
        .userclk_out            (),
        .userclk2_out           (eth_gmii_clk),
        .rxuserclk_out          (),
        .rxuserclk2_out         (),
        .resetdone              (eth_resetdone),
        .pma_reset_out          (),
        .mmcm_locked_out        (eth_mmcm_locked),
        .sgmii_clk_r            (),
        .sgmii_clk_f            (),
        .sgmii_clk_en           (eth_gmii_clk_en),
        .gmii_txd               (eth_gmii_txd),
        .gmii_tx_en             (eth_gmii_tx_en),
        .gmii_tx_er             (eth_gmii_tx_er),
        .gmii_rxd               (eth_gmii_rxd),
        .gmii_rx_dv             (eth_gmii_rx_dv),
        .gmii_rx_er             (eth_gmii_rx_er),
        .gmii_isolate           (),
        .configuration_vector   (5'b10000),           // auto-negotiation on; no isolate / power-down / loopback
        .an_interrupt           (),
        .an_adv_config_vector   (16'h0001),           // SGMII (MAC side)
        .an_restart_config      (1'b0),
        .speed_is_10_100        (eth_speed != 2'b10),
        .speed_is_100           (eth_speed == 2'b01),
        .status_vector          (sgmii_status),
        .reset                  (eth_pcs_rst),
        .signal_detect          (1'b1),
        .gt0_qplloutclk_out     (),
        .gt0_qplloutrefclk_out  ()
    );

    (* ASYNC_REG = "TRUE" *) reg [3:0] eth_gmii_rst_sync = 4'hF;
    wire eth_gmii_rst_a = eth_pcs_rst | ~eth_resetdone | ~eth_mmcm_locked;
    always @(posedge eth_gmii_clk or posedge eth_gmii_rst_a) begin
        if (eth_gmii_rst_a) eth_gmii_rst_sync <= 4'hF;
        else                eth_gmii_rst_sync <= {eth_gmii_rst_sync[2:0], 1'b0};
    end
    wire eth_gmii_rst = eth_gmii_rst_sync[3];

    IOBUF u_phy_mdio_iobuf (.IO (phy_mdio), .I (eth_mdio_o), .T (~eth_mdio_oe), .O (eth_mdio_i));
    assign phy_mdc   = eth_mdc;
    assign phy_rst_n = eth_phy_rst_n;
    wire [1:0] led_45 = {sgmii_status[1], sgmii_status[0]};      // link synchronized, link up
`else
    wire [1:0] led_45 = {core_mmcm_locked, mmcm_locked_w};
`endif

    // ---------------------------------------------------------------- the console UART
    wire c2_uart_tx, c2_uart_rx;
`ifdef C1C2
    wire c1_uart_tx, c1_uart_rx, c1_c2_release, c1_app_lock, c1_alert_fatal, c1_alert_recov;
    // the secure core holds the line while it transmits and for 2^13 core cycles after its
    // last low bit (longer than a character at 115200 baud and 50 MHz: 4340 cycles)
    reg [13:0] c1_tx_hold = 14'h3FFF;
    reg        c1_tx_q = 1'b1, uart_sel_c2 = 1'b0, uart_tx_q = 1'b1;
    always @(posedge core_clk) begin
        c1_tx_q <= c1_uart_tx;
        if (!core_reset_n)       c1_tx_hold <= 14'h3FFF;
        else if (!c1_tx_q)       c1_tx_hold <= 14'h2000;
        else if (c1_tx_hold[13]) c1_tx_hold <= c1_tx_hold + 14'd1;      // 0x2000 .. 0x3FFF, then 0 = idle
        uart_sel_c2 <= core_reset_n & c1_c2_release & ~c1_tx_hold[13];
        uart_tx_q   <= uart_sel_c2 ? c2_uart_tx : c1_tx_q;
    end
    assign o_uart_tx      = uart_tx_q;
    assign c1_uart_rx     = c1_c2_release ? 1'b1 : i_uart_rx;
    assign c2_uart_rx     = c1_c2_release ? i_uart_rx : 1'b1;
    assign c1_uart_tx_mon = c1_uart_tx;
    assign LED = {c1_alert_fatal, c1_app_lock, led_45, c1_c2_release, o_gpio_w[4],
                  core_reset_n, init_calib_complete_w};
`else
    assign o_uart_tx  = c2_uart_tx;
    assign c2_uart_rx = i_uart_rx;
    assign LED = {2'b00, led_45, 1'b0, o_gpio_w[4], core_reset_n, init_calib_complete_w};
`endif

    soc_top #(
        .P                (P),
        .DMEM_DEPTH       (8*256),
        .IMEM_DEPTH       (32*256),
        .NO_OF_GPIO_PINS  (32),
        .NO_OF_SHARED_PINS(15)
    ) soc_inst (
        .clk                 (core_clk),
        .reset_n             (core_reset_n),
        .i_gpio              (i_gpio_w),
        .o_gpio              (o_gpio_w),
        .en_gpio             (),
        .o_uart1_tx          (c2_uart_tx),
        .i_uart1_rx          (c2_uart_rx),
        .sd_clk_o            (sd_clk_o),
        .sd_cmd_o            (sd_cmd_o),
        .sd_cmd_oe           (sd_cmd_oe),
        .sd_cmd_i            (sd_cmd_i),
        .sd_dat_o            (sd_dat_o),
        .sd_dat_oe           (sd_dat_oe),
        .sd_dat_i            (sd_dat_i),
`ifdef ETH_NV
        .eth_gmii_clk        (eth_gmii_clk),
        .eth_gmii_rst        (eth_gmii_rst),
        .eth_gmii_clk_en     (eth_gmii_clk_en),
        .eth_gmii_rxd        (eth_gmii_rxd),
        .eth_gmii_rx_dv      (eth_gmii_rx_dv),
        .eth_gmii_rx_er      (eth_gmii_rx_er),
        .eth_gmii_txd        (eth_gmii_txd),
        .eth_gmii_tx_en      (eth_gmii_tx_en),
        .eth_gmii_tx_er      (eth_gmii_tx_er),
        .eth_gmii_speed      (eth_speed),
        .eth_mdc             (eth_mdc),
        .eth_mdio_o          (eth_mdio_o),
        .eth_mdio_oe         (eth_mdio_oe),
        .eth_mdio_i          (eth_mdio_i),
        .eth_phy_rst_n       (eth_phy_rst_n),
`endif
`ifdef C1C2
        .c1_uart_tx_o        (c1_uart_tx),
        .c1_uart_rx_i        (c1_uart_rx),
        .c1_alert_fatal_o    (c1_alert_fatal),
        .c1_alert_recov_o    (c1_alert_recov),
        .c1_c2_release_o     (c1_c2_release),
        .c1_app_lock_o       (c1_app_lock),
`endif
        .ddr3_dq             (ddr3_dq),
        .ddr3_dqs_p          (ddr3_dqs_p),
        .ddr3_dqs_n          (ddr3_dqs_n),
        .ddr3_addr           (ddr3_addr),
        .ddr3_ba             (ddr3_ba),
        .ddr3_ras_n          (ddr3_ras_n),
        .ddr3_cas_n          (ddr3_cas_n),
        .ddr3_we_n           (ddr3_we_n),
        .ddr3_reset_n        (ddr3_reset_n),
        .ddr3_ck_p           (ddr3_ck_p),
        .ddr3_ck_n           (ddr3_ck_n),
        .ddr3_cke            (ddr3_cke),
        .ddr3_cs_n           (ddr3_cs_n),
        .ddr3_dm             (ddr3_dm),
        .ddr3_odt            (ddr3_odt),
        .sys_clk_p           (sys_clk_p),
        .sys_clk_n           (sys_clk_n),
        .sys_rst             (sys_rst),
        .init_calib_complete (init_calib_complete_w),
        .ui_clk_o            (ui_clk_w),
        .ui_clk_sync_rst_o   (ui_clk_sync_rst_w),
        .mmcm_locked_o       (mmcm_locked_w)
    );
endmodule
