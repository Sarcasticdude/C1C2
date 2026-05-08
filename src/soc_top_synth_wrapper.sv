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

    // JTAG (via Pmod)
    input  logic        tck_i,
    input  logic        tdi_i,
    input  logic        tms_i,
    output logic        tdo_o,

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

    // MIG clocks — pin-assigned by mig_7series_0.xdc, no constraints needed here
    input  wire         sys_clk_p,
    input  wire         sys_clk_n,
    input  wire         clk_ref_p,
    input  wire         clk_ref_n
);

    `include "BranchPredictorType.vh"
    `include "config.vh"
    `include "config-shared.vh"
    `include "parameter-defs.vh"

    // MIG outputs
    wire ui_clk_w, ui_clk_sync_rst_w, mmcm_locked_w, init_calib_complete_w;

    // Core clock is the MIG UI clock so core and AXI are in the same domain
    wire core_clk   = ui_clk_w;
    // Hold reset until MIG MMCM is locked; MIG sys_rst is active-high
    wire core_reset_n = CPU_RESETN & mmcm_locked_w;
    wire sys_rst_w    = ~CPU_RESETN;

    // Switches → GPIO[15:0] input; LED[14:1] ← GPIO[14:1]; LED[0] = DDR2 calib done
    wire [31:0] i_gpio_w = {16'b0, SW};
    wire [31:0] o_gpio_w;
    assign LED = {o_gpio_w[15:1], init_calib_complete_w};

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

        .tck_i                  (tck_i),
        .tdi_i                  (tdi_i),
        .tms_i                  (tms_i),
        .tdo_o                  (tdo_o),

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

        .sys_clk_p              (sys_clk_p),
        .sys_clk_n              (sys_clk_n),
        .clk_ref_p              (clk_ref_p),
        .clk_ref_n              (clk_ref_n),
        .sys_rst                (sys_rst_w),

        .init_calib_complete    (init_calib_complete_w),
        .ui_clk_o               (ui_clk_w),
        .ui_clk_sync_rst_o      (ui_clk_sync_rst_w),
        .mmcm_locked_o          (mmcm_locked_w)
    );

endmodule
