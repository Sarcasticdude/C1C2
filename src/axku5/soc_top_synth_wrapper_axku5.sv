`timescale 1ns/1ps

// Alinx AXKU5 V1.1 (xcku5p-ffvb676-2-i) top level for Concordia-2.
//
// Read INSTEAD of src/soc_top_synth_wrapper.sv when the flow sets ::BOARD_AXKU5
// (run_synthesis_y2.tcl). Same module name, so every hierarchy-based constraint
// in run_synth_then_impl_y2.tcl (u_core_clk_mmcm, soc_inst/..., debug_top_inst)
// still matches. Port of the SD-proven Nexys build (commit 8f25d1f, bit a29dfce2);
// everything below the memory controller is unchanged.
//
// Differences from the Nexys wrapper:
//   * DDR4 (ddr4_v2_2 IP inside soc_top, DDR4_AXKU5) replaces the DDR2 MIG. The IP
//     owns the 200 MHz K22/K23 IBUFDS, so the wrapper's IBUF + 200 MHz IDELAYCTRL
//     refclk PLLE2 are gone.
//   * core_clk MMCM is an MMCME4 fed by the DDR4 ui_clk (200 MHz):
//     200 * 6.5 = 1300 MHz VCO (MMCME4 range 800-1600), /128 = 10.15625 MHz --
//     IDENTICAL to the Nexys core_clk (81.25 * 8 / 64), so the DTB timebase, the
//     57600 UART divisor and the SD SPI dividers are unchanged. The ui_clk <-> core_clk
//     crossing is the async axi_cdc, constrained datapath-only in the flow.
//   * The calibration settle counts 16384 ui_clk cycles (82 us at 200 MHz) instead of
//     4096 (50 us at 81.25 MHz): same-or-longer wall time for the axi_cdc to settle.
//   * KEY1 (active low) is CPU_RESETN. No switches; 4 LEDs; no SD power-enable pin.

`ifdef BEHAVIORAL_DDR
  `error "BEHAVIORAL_DDR is sim-only — must NOT be defined for FPGA synthesis."
`endif
`ifndef DDR4_AXKU5
  `error "soc_top_synth_wrapper_axku5.sv needs +define+DDR4_AXKU5 (set ::BOARD_AXKU5 in the wrap)."
`endif
`ifndef USE_FPGA_JTAG
  `error "AXKU5 build supports only the BSCANE2 (onboard JTAG) debug path: define USE_FPGA_JTAG."
`endif
// AXKU5_CORE_CDIV: MMCM CLKOUT0 divide (VCO 1300 MHz). Default 128 = 10.15625 MHz, the
// value every SD-card software constant is computed for. Other values are for fmax
// probing (wrap var ::AXKU5_CORE_CDIV) and need DTB/OpenSBI/stage1/ROM-divider changes.
`ifndef AXKU5_CORE_CDIV
`define AXKU5_CORE_CDIV 128
`endif
`ifndef CORE_CLK_MMCM
  `error "AXKU5 build needs CORE_CLK_MMCM (the fabric divider would not give 10.15625 MHz from a 200 MHz ui_clk)."
`endif

module soc_top_synth_wrapper
    import cvw::*;
(
    input  logic        CPU_RESETN,     // KEY1, active low

    // USB-UART (CP2102GM), 57600 8N1 from the SoC's 16550
    output logic        o_uart_tx,      // AD15
    input  logic        i_uart_rx,      // AE15

    output logic [3:0]  LED,            // LED1..LED4, active high

`ifdef SDCARD_NATIVE
    // micro-SD in native 4-bit mode (LiteSDCard, sdcard_wrap). Pins and pull-ups:
    // src/axku5/axku5_sd_native.xdc. The IOBUFs are below.
    output logic        sd_clk,
    inout  wire         sd_cmd,
    inout  wire  [3:0]  sd_dat,
    input  logic        sd_cd,
`else
    // micro-SD in SPI mode (SPI2), same mapping as the Nexys build:
    //   sd_sck <- SPI2 sck, sd_cmd <- MOSI, sd_dat0 -> MISO, sd_dat3 <- CS (active low)
    output logic        sd_sck,
    output logic        sd_cmd,
    input  logic        sd_dat0,
    output logic        sd_dat3,
    input  logic        sd_cd,
`endif

    // DDR4 (2x MT40A512M16LY-062E, 32-bit)
    output wire         c0_ddr4_act_n,
    output wire [16:0]  c0_ddr4_adr,
    output wire [1:0]   c0_ddr4_ba,
    output wire [0:0]   c0_ddr4_bg,
    output wire [0:0]   c0_ddr4_cke,
    output wire [0:0]   c0_ddr4_odt,
    output wire [0:0]   c0_ddr4_cs_n,
    output wire [0:0]   c0_ddr4_ck_t,
    output wire [0:0]   c0_ddr4_ck_c,
    output wire         c0_ddr4_reset_n,
    inout  wire [3:0]   c0_ddr4_dm_dbi_n,
    inout  wire [31:0]  c0_ddr4_dq,
    inout  wire [3:0]   c0_ddr4_dqs_t,
    inout  wire [3:0]   c0_ddr4_dqs_c,

    input  wire         c0_sys_clk_p,   // 200 MHz, K22 (bank 66)
    input  wire         c0_sys_clk_n    //          K23
);

    `include "BranchPredictorType.vh"
    `include "config.vh"
    `include "config-shared.vh"
    `include "parameter-defs.vh"

    wire ui_clk_w, ui_clk_sync_rst_w, mmcm_locked_w, init_calib_complete_w;

    // ---------------------------------------------------------------------------
    // core_clk: MMCME4 on the DDR4 ui_clk. Feedback topology follows the Nexys
    // build: CORE_CLK_MMCM_FBBUF_OFF (set by the SD-proven wrap) = bare loop.
    // ---------------------------------------------------------------------------
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) wire core_clk;
    wire core_mmcm_clkout0, core_mmcm_fb, core_mmcm_fbout, core_mmcm_locked;
`ifdef CORE_CLK_MMCM_FBBUF_OFF
    assign core_mmcm_fb = core_mmcm_fbout;
`else
    (* keep = "true" *) BUFG u_core_mmcm_fb_bufg (.I(core_mmcm_fbout), .O(core_mmcm_fb));
`endif
    MMCME4_BASE #(
        .BANDWIDTH          ("OPTIMIZED"),
        .CLKIN1_PERIOD      (5.000),      // 200 MHz DDR4 ui_clk
        .DIVCLK_DIVIDE      (1),
        .CLKFBOUT_MULT_F    (6.500),      // VCO = 1300 MHz
        .CLKFBOUT_PHASE     (0.000),
        .CLKOUT0_DIVIDE_F   (`AXKU5_CORE_CDIV), // default 1300/128 = 10.15625 MHz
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

    // ---------------------------------------------------------------------------
    // core reset: identical structure to the Nexys wrapper (settle counter in
    // ui_clk, 6-stage ASYNC_REG chain into core_clk, direct release).
    // ---------------------------------------------------------------------------
    wire y2_mig_rst_n = mmcm_locked_w & ~ui_clk_sync_rst_w & core_mmcm_locked;

    reg [14:0] init_calib_settle_cnt = 15'b0;
    reg        init_calib_settled    = 1'b0;
    always @(posedge ui_clk_w or posedge ui_clk_sync_rst_w) begin
        if (ui_clk_sync_rst_w) begin
            init_calib_settle_cnt <= 15'b0;
            init_calib_settled    <= 1'b0;
        end else if (init_calib_complete_w) begin
            if (~init_calib_settle_cnt[14])
                init_calib_settle_cnt <= init_calib_settle_cnt + 15'b1;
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

    // ---------------------------------------------------------------------------
    // GPIO / SD. Bit assignments match the Nexys build (io_mux taps i_gpio[1] as
    // SPI2 MISO; o_gpio[0]/[2]/[3] are SPI2 MOSI/SCK/CS; sd_cd at GPIO[16]).
    // No switches on this board: the switch inputs read 0.
    // ---------------------------------------------------------------------------
    wire [31:0] o_gpio_w;
    assign LED = {o_gpio_w[5:4], core_reset_n, init_calib_complete_w};
`ifdef SDCARD_NATIVE
    // SD on the native controller: pin = oe ? o : Z (pull-ups in the XDC). SPI2 has no card:
    // its MISO input (GPIO[1]) reads idle-high. Card detect stays on GPIO[16].
    wire        sdn_cmd_o, sdn_cmd_oe, sdn_cmd_i, sdn_dat_oe;
    wire [3:0]  sdn_dat_o, sdn_dat_i;
    IOBUF u_sd_cmd_iobuf (.IO (sd_cmd), .I (sdn_cmd_o), .T (~sdn_cmd_oe), .O (sdn_cmd_i));
    for (genvar gi = 0; gi < 4; gi++) begin : g_sd_dat_iobuf
        IOBUF u_iobuf (.IO (sd_dat[gi]), .I (sdn_dat_o[gi]), .T (~sdn_dat_oe), .O (sdn_dat_i[gi]));
    end
    wire [31:0] i_gpio_w = {15'b0, sd_cd, 14'b0, 1'b1, 1'b0};
`else
    wire [31:0] i_gpio_w = {15'b0, sd_cd, 14'b0, sd_dat0, 1'b0};

    assign sd_cmd  = o_gpio_w[0];
    assign sd_sck  = o_gpio_w[2];
    assign sd_dat3 = o_gpio_w[3];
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
`ifdef SDCARD_NATIVE
        .sd_clk_o               (sd_clk),
        .sd_cmd_o               (sdn_cmd_o),
        .sd_cmd_oe              (sdn_cmd_oe),
        .sd_cmd_i               (sdn_cmd_i),
        .sd_dat_o               (sdn_dat_o),
        .sd_dat_oe              (sdn_dat_oe),
        .sd_dat_i               (sdn_dat_i),
`endif

        .c0_ddr4_act_n          (c0_ddr4_act_n),
        .c0_ddr4_adr            (c0_ddr4_adr),
        .c0_ddr4_ba             (c0_ddr4_ba),
        .c0_ddr4_bg             (c0_ddr4_bg),
        .c0_ddr4_cke            (c0_ddr4_cke),
        .c0_ddr4_odt            (c0_ddr4_odt),
        .c0_ddr4_cs_n           (c0_ddr4_cs_n),
        .c0_ddr4_ck_t           (c0_ddr4_ck_t),
        .c0_ddr4_ck_c           (c0_ddr4_ck_c),
        .c0_ddr4_reset_n        (c0_ddr4_reset_n),
        .c0_ddr4_dm_dbi_n       (c0_ddr4_dm_dbi_n),
        .c0_ddr4_dq             (c0_ddr4_dq),
        .c0_ddr4_dqs_t          (c0_ddr4_dqs_t),
        .c0_ddr4_dqs_c          (c0_ddr4_dqs_c),

        .c0_sys_clk_p           (c0_sys_clk_p),
        .c0_sys_clk_n           (c0_sys_clk_n),
        .ddr4_sys_rst           (~CPU_RESETN),   // DDR4 IP sys_rst is ACTIVE HIGH

        .init_calib_complete    (init_calib_complete_w),
        .ui_clk_o               (ui_clk_w),
        .ui_clk_sync_rst_o      (ui_clk_sync_rst_w),
        .mmcm_locked_o          (mmcm_locked_w)
    );

endmodule
