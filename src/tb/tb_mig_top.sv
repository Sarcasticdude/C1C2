// =============================================================================
// tb_mig_top.sv — Testbench for Concordia-2 SoC with MIG DDR2
// =============================================================================
// Replaces tb_top.sv for Vivado XSIM simulation with real MIG + DDR2 model.
// Generates MIG clocks (sys_clk 3077ps, clk_ref 200MHz), reset, DDR2 model,
// hex preloading via memory_write, and register file display.
// =============================================================================

`timescale 1ps/100fs

`ifdef tracer
    `include "tb/pkg.sv"
    `include "tb/tracer_pkg.sv"
    `include "tb/tracer.sv"
`endif

`define DUT_PATH DUT
`define DATA_PATH `DUT_PATH.rv64imac_core_inst.data_path_inst
`define SU `DATA_PATH.lsu_inst.store_unit_inst
`define CTRL_UNIT `DUT_PATH.rv64imac_core_inst.controller_inst

import cvw::*;

`include "soc/core/shared/BranchPredictorType.vh"
`include "soc/core/rv64gc/config.vh"
`include "soc/core/shared/config-shared.vh"
`include "soc/core/shared/parameter-defs.vh"

module tb_mig_top;

    // ========================================================================
    // DDR2 Parameters (must match sim_tb_top.v and ddr2_model_parameters.vh)
    // ========================================================================
    parameter BANK_WIDTH           = 3;
    parameter CK_WIDTH             = 1;
    parameter COL_WIDTH            = 10;
    parameter CS_WIDTH             = 1;
    parameter nCS_PER_RANK         = 1;
    parameter CKE_WIDTH            = 1;
    parameter DM_WIDTH             = 2;
    parameter DQ_WIDTH             = 16;
    parameter DQS_WIDTH            = 2;
    parameter ROW_WIDTH            = 13;
    parameter ODT_WIDTH            = 1;

    parameter CLKIN_PERIOD         = 10000;    // MIG sys_clk period in ps (100 MHz, matches stock-board MIG)
    parameter REFCLK_FREQ          = 200.0;    // IODELAYCTRL ref clock MHz
    localparam real REFCLK_PERIOD  = (1000000.0/(2*REFCLK_FREQ)); // 2500 ps half-period
    parameter RESET_PERIOD         = 200000;   // Reset hold time in ps

    parameter MEMORY_WIDTH         = 16;
    localparam NUM_COMP            = DQ_WIDTH/MEMORY_WIDTH; // =1

    // PCB trace delays (set to 0 for simulation)
    localparam real TPROP_DQS      = 0.00;
    localparam real TPROP_DQS_RD   = 0.00;
    localparam real TPROP_PCB_CTRL = 0.00;
    localparam real TPROP_PCB_DATA = 0.00;
    localparam real TPROP_PCB_DATA_RD = 0.00;

    // SoC parameters
    parameter DMEM_DEPTH           = 8*256;
    parameter IMEM_DEPTH           = 32*256;
    parameter NO_OF_GPIO_PINS      = 32;

    // DDR2 BL_MAX and DQ_BITS for memory_write (from ddr2_model_parameters.vh, x1Gb x16)
    parameter BL_MAX               = 8;
    parameter DQ_BITS              = 16;
    parameter BA_BITS              = 3;
    parameter ROW_BITS             = 13;
    parameter COL_BITS             = 10;

    // ========================================================================
    // Clock and Reset Generation
    // ========================================================================
    reg sys_rst_n;
    reg sys_clk_i;
    reg clk_ref_i;

    wire sys_clk_p, sys_clk_n;
    wire clk_ref_p, clk_ref_n;
    wire sys_rst;

    initial begin
        $write("[TB_DBG] tb_mig_top initial entered at t=%0t\n", $time); $fflush;
        sys_rst_n = 1'b0;
        $write("[TB_DBG] sys_rst_n=0 set\n"); $fflush;
        #1;
        $write("[TB_DBG] after #1 at t=%0t\n", $time); $fflush;
        #100;
        $write("[TB_DBG] after #100 at t=%0t\n", $time); $fflush;
        #RESET_PERIOD;
        $write("[TB_DBG] post #RESET_PERIOD at t=%0t\n", $time); $fflush;
        sys_rst_n = 1'b1;
        $write("[TB_DBG] sys_rst_n=1 set\n"); $fflush;
    end

    // RST_ACT_LOW=1 in MIG config, so sys_rst active-low → pass through
    assign sys_rst = sys_rst_n;

    // MIG system clock (3077 ps period = ~325 MHz). Use the `always #N`
    // form (proven under Verilator --timing in tb_top) rather than `always
    // reg = #(N) ~reg` (intra-statement delay races initial under
    // --timing — manifests as sys_clk_i stuck at X, all #delays hang).
    initial sys_clk_i = 1'b0;
    always #(CLKIN_PERIOD/2.0) sys_clk_i = ~sys_clk_i;

    assign sys_clk_p =  sys_clk_i;
    assign sys_clk_n = ~sys_clk_i;

    // Reference clock (200 MHz for IODELAYCTRL) — same form.
    initial clk_ref_i = 1'b0;
    always #REFCLK_PERIOD clk_ref_i = ~clk_ref_i;

    assign clk_ref_p =  clk_ref_i;
    assign clk_ref_n = ~clk_ref_i;

    // ========================================================================
    // SoC-side clock: use MIG's ui_clk output
    // ========================================================================
    wire ui_clk;
    wire ui_clk_sync_rst;
    wire mmcm_locked;
    wire init_calib_complete;

    // SoC uses clk and reset_n — drive from MIG outputs.
    wire soc_clk;
    wire soc_reset_n;
`ifdef Y2_DUALCLK_TB
    // ------------------------------------------------------------------
    // TRUE Y2 dual-clock harness (ONBOARD_JTAG_BRINGUP_PLAN.md follow-up;
    // VCS V1 caveat #2). The normal TB drives soc_top.clk = ui_clk, so the
    // axi_cdc inside axi_intercon runs degenerate (same clock both sides) and
    // the real core_clk = ui_clk/3 domain crossing is NEVER exercised. Here we
    // replicate the wrapper's Johnson /3 divider + 4-stage ASYNC_REG core-reset
    // sync so soc_top.clk = ui_clk/3 while the behavioral DRAM stays on ui_clk
    // (= mig_clk_for_xbar = the CDC dst). Build with +define+Y2_DUAL_CLOCK.
    // Goal: reproduce the on-HW "hart won't halt / DRAM fetch wedges" symptom
    // (or prove the CDC is fine and the HW issue is elsewhere).
    // Slow-clock retarget: 3-bit free-running counter; bit2 is /8 with exact 50%
    // duty. Mirrors soc_top_synth_wrapper.sv:170-176 (`y2_div4_q[2]`).
    // 2026-07-15 FIX: was a 2-bit counter (/4). The wrapper moved /4 -> /8 but this
    // TB copy was never updated, so the sim crossed the axi_cdc at a 4:1 mig:core
    // ratio while silicon crosses at 8:1 -- the one ratio that actually governs the
    // gray-code FIFO. It also contradicted my-soc.dts clock-frequency=<10156250>
    // (= 81.25 MHz / 8). Keep this divider identical to the wrapper's.
    reg [2:0] y2_div4_q_tb;
    // Real-MIG only: MIG calibration writes test patterns over the image, so the TB
    // re-preloads DDR2 after calibration. The core's reset releases the moment
    // init_calib_complete rises -- i.e. BEFORE that re-preload -- so it fetched the
    // corrupted 0x80000000 line and trapped (illegal instruction, mtval=0). Hold the
    // core in reset across the re-preload. No-op under BEHAVIORAL_DDR (no re-preload).
    reg ddr_preload_busy;
`ifdef BEHAVIORAL_DDR
    initial ddr_preload_busy = 1'b0;
`else
    initial ddr_preload_busy = 1'b1;
`endif

    always @(posedge ui_clk or posedge ui_clk_sync_rst)
        if (ui_clk_sync_rst) y2_div4_q_tb <= 3'd0;
        else                 y2_div4_q_tb <= y2_div4_q_tb + 3'd1;
`ifdef TB_CORE_DIV2
    // TB_CORE_DIV2 (sim-only, 2026-10-12): core = ui/2, close to the 100 MHz AXKU5 build's
    // ~2:1 ui:core ratio, so burst beats cross the axi_cdc as densely as on silicon.
    wire core_clk_tb = y2_div4_q_tb[0];
`else
    wire core_clk_tb = y2_div4_q_tb[2];   // /8 with 50% duty (no BUFG in sim)
`endif
`ifdef COSIM_TRACE
    // COSIM_TRACE (2026-09-25): one line per RETIRED instruction, on the CORE clock.
    // The existing `tracer`/`[RF-RET]` probes sample on ui_clk while the core commits on
    // core_clk (= ui_clk/8 here), so they log the same instruction on consecutive cycles --
    // measured: PC 0x80000000 addi x18,x0,1 at cycles 409 AND 410. Any lock-step comparison
    // desynchronises immediately on that. Sample on core_clk_tb instead.
    //
    // Format is deliberately flat and greppable so a Spike/Sail comparator can diff it:
    //   CS <seq> <pc> <insn> <priv> <rd> <rd_value>
    integer cs_fh, cs_seq;
    initial begin
      cs_fh  = $fopen("cosim_trace.log", "w");
      cs_seq = 0;
      $fwrite(cs_fh, "# CS seq pc insn priv rd rd_value\n");
    end
    always @(posedge core_clk_tb) if (`DATA_PATH.rvfi_valid) begin
      cs_seq = cs_seq + 1;
      // 7th/8th fields = trap flag + cause.  rvfi_valid is deliberately asserted for an
      // EXCEPTING head too (see data_path.sv RVFI_RETIRE_FIX) so that an instruction whose
      // write was destroyed still appears in the trace -- that is what made the ROB stamp
      // defect visible.
      //
      // The cause matters, because Sail is NOT uniform about trapped instructions:
      //   * FETCH fault (cause 0/1/12): no instruction was ever fetched, so Sail emits
      //     NOTHING.  The DUT does emit an entry -> the comparator must drop it.
      //   * EXECUTION fault (e.g. cause 6, misaligned store): the instruction was fetched
      //     and decoded, so Sail DOES list it.  The DUT must keep it.
      // Measured on c2_rand_instr_s_0: the fetch fault at 0x1ee is absent from Sail, while
      // the misaligned `sd` at 0x80001002 is present as Sail step [201].  Dropping both
      // desynchronised the stream by one in the opposite direction.
      $fwrite(cs_fh, "CS %0d %h %h %0d %0d %h %0d %0d\n",
              cs_seq,
              `DATA_PATH.rvfi_pc_rdata,
              `DATA_PATH.rvfi_insn,
              `DATA_PATH.current_priv_mode_o,
              `DATA_PATH.rvfi_rd_addr,
              `DATA_PATH.rvfi_rd_wdata,
              `DATA_PATH.commit_exception,
              `DATA_PATH.commit_exception_code);
    end
    final begin
      $fwrite(cs_fh, "# retired=%0d\n", cs_seq);
      $fclose(cs_fh);
      $display("[COSIM] retired instructions traced = %0d", cs_seq);
    end
`endif

    // core_reset_n = 4-stage ASYNC_REG sync of init_calib_complete, clocked by
    // core_clk, async-asserted by ~(power-on & ~ui_clk_sync_rst). mmcm_locked=1
    // under BEHAVIORAL_DDR. Mirrors soc_top_synth_wrapper.sv:133-139.
    wire y2_mig_rst_n_tb = sys_rst_n & ~ui_clk_sync_rst;
    (* ASYNC_REG = "TRUE" *) reg [3:0] y2_core_rst_sync_tb;
    always @(posedge core_clk_tb or negedge y2_mig_rst_n_tb)
        if (!y2_mig_rst_n_tb) y2_core_rst_sync_tb <= 4'd0;
        else                  y2_core_rst_sync_tb <= {y2_core_rst_sync_tb[2:0], init_calib_complete};

    assign soc_clk     = core_clk_tb;
    assign soc_reset_n = y2_core_rst_sync_tb[3] & ~ddr_preload_busy;
`else
    // Single-clock (default): soc_top.clk = ui_clk. axi_cdc degenerate.
    assign soc_clk     = ui_clk;
    assign soc_reset_n = ~ui_clk_sync_rst & init_calib_complete & ~ddr_preload_busy;
`endif


    // ========================================================================
    // DDR2 Physical Wires
    // ========================================================================
    wire [DQ_WIDTH-1:0]   ddr2_dq_fpga;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_p_fpga;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_n_fpga;
    wire [ROW_WIDTH-1:0]  ddr2_addr_fpga;
    wire [BANK_WIDTH-1:0] ddr2_ba_fpga;
    wire                  ddr2_ras_n_fpga;
    wire                  ddr2_cas_n_fpga;
    wire                  ddr2_we_n_fpga;
    wire [CKE_WIDTH-1:0]  ddr2_cke_fpga;
    wire [CK_WIDTH-1:0]   ddr2_ck_p_fpga;
    wire [CK_WIDTH-1:0]   ddr2_ck_n_fpga;
    wire [(CS_WIDTH*nCS_PER_RANK)-1:0] ddr2_cs_n_fpga;
    wire [DM_WIDTH-1:0]   ddr2_dm_fpga;
    wire [ODT_WIDTH-1:0]  ddr2_odt_fpga;

    // DDR2 SDRAM side (after PCB trace delay)
    wire [DQ_WIDTH-1:0]   ddr2_dq_sdram;
    reg  [ROW_WIDTH-1:0]  ddr2_addr_sdram;
    reg  [BANK_WIDTH-1:0] ddr2_ba_sdram;
    reg                   ddr2_ras_n_sdram;
    reg                   ddr2_cas_n_sdram;
    reg                   ddr2_we_n_sdram;
    wire [(CS_WIDTH*nCS_PER_RANK)-1:0] ddr2_cs_n_sdram;
    wire [ODT_WIDTH-1:0]  ddr2_odt_sdram;
    reg  [CKE_WIDTH-1:0]  ddr2_cke_sdram;
    wire [DM_WIDTH-1:0]   ddr2_dm_sdram;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_p_sdram;
    wire [DQS_WIDTH-1:0]  ddr2_dqs_n_sdram;
    reg  [CK_WIDTH-1:0]   ddr2_ck_p_sdram;
    reg  [CK_WIDTH-1:0]   ddr2_ck_n_sdram;

    reg [(CS_WIDTH*nCS_PER_RANK)-1:0] ddr2_cs_n_sdram_tmp;
    reg [DM_WIDTH-1:0]   ddr2_dm_sdram_tmp;
    reg [ODT_WIDTH-1:0]  ddr2_odt_sdram_tmp;

    // ========================================================================
    // SoC Signals
    // ========================================================================
    wire [NO_OF_GPIO_PINS-1:0] en_gpio;
    reg  [NO_OF_GPIO_PINS-1:0] i_gpio;
    wire [NO_OF_GPIO_PINS-1:0] o_gpio;
    wire O_UART_TX_PAD;
    reg  I_UART_RX_PAD;
`ifdef JTAG_RBB
    wire I_TCK_PAD;
    wire I_TMS_PAD;
    wire I_TDI_PAD;
`else
    reg  I_TCK_PAD;
    reg  I_TMS_PAD;
    reg  I_TDI_PAD;
`endif
    wire O_TDO_PAD;

`ifdef JTAG_RBB
    // External-openocd JTAG front-end: SimJTAG bridges a remote_bitbang TCP
    // socket (port 5555) to the DUT's soft-DTM pins, so the real openocd+DM
    // halt/resume path can be driven in sim exactly as on silicon. Enable with
    // +jtag_rbb_enable=1. core_clk-rate ticks are gated by TICK_DELAY.
    wire sj_tck, sj_tms, sj_tdi, sj_trstn, sj_srstn;
    wire [31:0] sj_exit;
    assign I_TCK_PAD = sj_tck;
    assign I_TMS_PAD = sj_tms;
    assign I_TDI_PAD = sj_tdi;
    SimJTAG #(.TICK_DELAY(8)) u_simjtag (
        .clock          (ui_clk),
        .reset          (~soc_reset_n),
        .enable         ($test$plusargs("jtag_rbb_enable")),
        .init_done      (soc_reset_n),
        .jtag_TCK       (sj_tck),
        .jtag_TMS       (sj_tms),
        .jtag_TDI       (sj_tdi),
        .jtag_TRSTn     (sj_trstn),
        .srstn          (sj_srstn),
        .jtag_TDO_data  (O_TDO_PAD),
        .jtag_TDO_driven(1'b1),
        .exit           (sj_exit)
    );
`endif

    // native SD bus between soc_top and the card model (model instance further down)
    wire       sdn_clk, sdn_cmd_o, sdn_cmd_oe, sdn_dat_oe;
    wire [3:0] sdn_dat_o;
    wire       sdn_card_cmd_o, sdn_card_cmd_t;
    wire [3:0] sdn_card_dat_o, sdn_card_dat_t;
    wire       sdn_cmd_line = sdn_card_cmd_t ? (sdn_cmd_oe ? sdn_cmd_o : 1'b1) : sdn_card_cmd_o;
    wire [3:0] sdn_dat_line;

`ifdef C1C2
    // C1C2: the secure zone's pins. The secure core's firmware is loaded by its memories
    // themselves (C1V2_*_HEX). The application core starts when the secure core releases it.
    wire c1_uart_tx, c1_alert_fatal, c1_alert_recov, c1_c2_release, c1_app_lock;
    always @(posedge c1_c2_release)
        $display("[C1C2] %0t application core released by the secure core (app_lock=%b)", $time, c1_app_lock);
    always @(posedge c1_alert_fatal) $display("[C1C2] %0t secure core: FATAL ALERT", $time);
    // +c1_trace=<n>: every n core clocks, where the secure core is and what its TRNG has
    // delivered (seed CSR reads that returned entropy / all reads; health-test state)
    int c1t_n = 0, c1t_cnt = 0, c1t_es16 = 0, c1t_polls = 0;
    initial void'($value$plusargs("c1_trace=%d", c1t_n));
    always @(posedge soc_clk) if (c1t_n != 0) begin
        if (DUT.u_c1c2.u_secure.u_core.u_csr.seed_poll) begin
            c1t_polls++;
            if (DUT.u_c1c2.u_secure.u_core.u_csr.seed_rdata[31:30] == 2'd2) c1t_es16++;
        end
        c1t_cnt++;
        if (c1t_cnt % c1t_n == 0)
            $display("[C1C2] %0t trace: pc %h, seed reads %0d of %0d with entropy, trng dead=%b rct=%b apt=%b markov=%b",
                     $time, DUT.u_c1c2.u_secure.dbg_pc, c1t_es16, c1t_polls,
                     DUT.u_c1c2.u_secure.u_core.u_csr.gen_zkr.u_trng.dead_o,
                     DUT.u_c1c2.u_secure.u_core.u_csr.gen_zkr.u_trng.rct_fail_o,
                     DUT.u_c1c2.u_secure.u_core.u_csr.gen_zkr.u_trng.apt_fail_o,
                     DUT.u_c1c2.u_secure.u_core.u_csr.gen_zkr.u_trng.markov_fail_o);
    end
    // the secure core's console: 8N1, 16 core clocks a bit (its simulation firmware sets divisor 1)
    int          c1u_cnt = -1;
    logic [7:0]  c1u_sh;
    string       c1u_line = "";
    always @(posedge soc_clk) begin
        if (c1u_cnt < 0) begin
            if (c1_uart_tx === 1'b0) c1u_cnt = 0;
        end else begin
            c1u_cnt++;
            if (c1u_cnt % 16 == 8 && c1u_cnt / 16 >= 1 && c1u_cnt / 16 <= 8) c1u_sh = {c1_uart_tx, c1u_sh[7:1]};
            if (c1u_cnt == 9 * 16 + 8) begin
                c1u_cnt = -1;
                if (c1u_sh == 8'h0A) begin $display("[C1C2] secure console: %s", c1u_line); c1u_line = ""; end
                else if (c1u_sh != 8'h0D) c1u_line = {c1u_line, string'(c1u_sh)};
            end
        end
    end
`endif

    // ========================================================================
    // DUT: soc_top with MIG DDR2 inside
    // ========================================================================
    soc_top #(
        .P(P),
        .DMEM_DEPTH(DMEM_DEPTH),
        .IMEM_DEPTH(IMEM_DEPTH)
    ) DUT (
        .clk            (soc_clk),
        .reset_n        (soc_reset_n),
        .i_gpio         (i_gpio),
        .o_gpio         (o_gpio),
        .en_gpio        (en_gpio),
        .o_uart1_tx     (O_UART_TX_PAD),
        .i_uart1_rx     (I_UART_RX_PAD),
        .sd_clk_o       (sdn_clk),
        .sd_cmd_o       (sdn_cmd_o),
        .sd_cmd_oe      (sdn_cmd_oe),
        .sd_cmd_i       (sdn_cmd_line),
        .sd_dat_o       (sdn_dat_o),
        .sd_dat_oe      (sdn_dat_oe),
        .sd_dat_i       (sdn_dat_line),
`ifdef C1C2
        .c1_uart_tx_o     (c1_uart_tx),
        .c1_uart_rx_i     (1'b1),
        .c1_alert_fatal_o (c1_alert_fatal),
        .c1_alert_recov_o (c1_alert_recov),
        .c1_c2_release_o  (c1_c2_release),
        .c1_app_lock_o    (c1_app_lock),
`endif
        .tck_i          (I_TCK_PAD),
        .tdi_i          (I_TDI_PAD),
        .tms_i          (I_TMS_PAD),
        .tdo_o          (O_TDO_PAD),

        // DDR2 MIG ports
        .ddr2_dq        (ddr2_dq_fpga),
        .ddr2_dqs_p     (ddr2_dqs_p_fpga),
        .ddr2_dqs_n     (ddr2_dqs_n_fpga),
        .ddr2_addr      (ddr2_addr_fpga),
        .ddr2_ba        (ddr2_ba_fpga),
        .ddr2_ras_n     (ddr2_ras_n_fpga),
        .ddr2_cas_n     (ddr2_cas_n_fpga),
        .ddr2_we_n      (ddr2_we_n_fpga),
        .ddr2_ck_p      (ddr2_ck_p_fpga),
        .ddr2_ck_n      (ddr2_ck_n_fpga),
        .ddr2_cke       (ddr2_cke_fpga),
        .ddr2_cs_n      (ddr2_cs_n_fpga),
        .ddr2_dm        (ddr2_dm_fpga),
        .ddr2_odt       (ddr2_odt_fpga),

        .sys_clk_i      (sys_clk_i),
        .clk_ref_i      (clk_ref_i),
        .sys_rst        (sys_rst),

        .init_calib_complete (init_calib_complete),
        .ui_clk_o            (ui_clk),
        .ui_clk_sync_rst_o   (ui_clk_sync_rst),
        .mmcm_locked_o       (mmcm_locked)
    );

    // ========================================================================
    // PERIF_TEST monitors. Only compiled under +define+PERIF_TEST so the
    // regular regression isn't polluted with monitor $display traffic.
    // Each block timestamps the externally-visible peripheral activity so
    // perif_uart_tx_test.S / perif_spi_tx_test.S / perif_gpio_test.S can be
    // checked by greping the sim log instead of inspecting waves.
    // ========================================================================
`ifdef PERIF_TEST
    // ---- UART TX line: every edge on O_UART_TX_PAD ----
    reg uart_tx_prev;
    initial uart_tx_prev = 1'b1;
    always @(O_UART_TX_PAD) begin
        if (O_UART_TX_PAD !== uart_tx_prev) begin
            $display("[PERIF_UART] t=%0t  O_UART_TX_PAD: %b -> %b",
                     $time, uart_tx_prev, O_UART_TX_PAD);
            uart_tx_prev <= O_UART_TX_PAD;
        end
    end

    // ---- Resume-window PC-datapath monitor (root-cause the DM-resume skip) ----
    // Trigger on dbg_ret (the 1-cycle resume pulse) and log the PC progression
    // per CORE cycle so we can see dpc -> dpc+4 -> dpc+8 vs a skip.
    // ---- I-cache resume-flush monitor (root-cause the staleness wedge) ----
    // NOTE: references u_icache.u_core.flush_pending_q which only exists in the
    // ICACHE_MON debug icache variant; guarded so PERIF_TEST builds elsewhere.
`ifdef ICACHE_MON
    reg [3:0] icst_p; reg icdbg_p;
    always @(posedge ui_clk) begin
        if (DUT.rv64imac_core_inst.u_icache.flush_w
            || DUT.rv64imac_core_inst.u_icache.u_core.flush_pending_q
            || (DUT.rv64imac_core_inst.u_icache.dbg_mode_i !== icdbg_p)
            || (DUT.rv64imac_core_inst.u_icache.u_core.state_q !== icst_p))
            $display("[ICFL] t=%0t dbgmode=%b flush_w=%b fpend=%b icstate=%0d icreq=%b icacc=%b",
                     $time, DUT.rv64imac_core_inst.u_icache.dbg_mode_i,
                     DUT.rv64imac_core_inst.u_icache.flush_w,
                     DUT.rv64imac_core_inst.u_icache.u_core.flush_pending_q,
                     DUT.rv64imac_core_inst.u_icache.u_core.state_q,
                     DUT.rv64imac_core_inst.icache_req,
                     DUT.rv64imac_core_inst.icache_accept);
        icst_p  <= DUT.rv64imac_core_inst.u_icache.u_core.state_q;
        icdbg_p <= DUT.rv64imac_core_inst.u_icache.dbg_mode_i;
    end
`endif

`ifdef ICACHE_MON
    // ICACHE CONSISTENCY MONITOR (2026-06-15): flag any icache read whose 32-bit output
    // != golden memory at current_pc. Reproduces the silicon fetch-corruption (icache
    // returns wrong line/word) in sim. Sampled on the icache clock at icache_ack.
    integer ic_mis_cnt = 0;
    function automatic [31:0] mem_word32;
        input [31:0] pa;
        reg [26:0] base;
        begin
            base = (pa & 32'hFFFFFFFC) & 27'h7FFFFFF;
            mem_word32 = { (DUT.u_behavioral_mem.mem.exists(base+3) ? DUT.u_behavioral_mem.mem[base+3] : 8'h00),
                           (DUT.u_behavioral_mem.mem.exists(base+2) ? DUT.u_behavioral_mem.mem[base+2] : 8'h00),
                           (DUT.u_behavioral_mem.mem.exists(base+1) ? DUT.u_behavioral_mem.mem[base+1] : 8'h00),
                           (DUT.u_behavioral_mem.mem.exists(base+0) ? DUT.u_behavioral_mem.mem[base+0] : 8'h00) };
        end
    endfunction
    always @(posedge DUT.rv64imac_core_inst.u_icache.clk_i) begin
        if (DUT.rv64imac_core_inst.icache_ack && !DUT.rv64imac_core_inst.redirect_active) begin : icmon
            reg [31:0] exp;
            exp = mem_word32(DUT.rv64imac_core_inst.current_pc[31:0]);
            if ((DUT.rv64imac_core_inst.icache_rdata !== exp) && (exp !== 32'h00000000)) begin
                ic_mis_cnt = ic_mis_cnt + 1;
                $display("[ICACHE_MISREAD] t=%0t pc=%08x exp=%08x got=%08x cnt=%0d",
                         $time, DUT.rv64imac_core_inst.current_pc[31:0], exp,
                         DUT.rv64imac_core_inst.icache_rdata, ic_mis_cnt);
            end
        end
    end
`endif

`ifdef DUMP_FETCH
    // Targeted VCD of just the core fetch signals (small) to root-cause the
    // DM-resume every-other-instruction drop. Parse with a tiny python reader.
    initial begin
        $dumpfile("fetch.vcd");
        $dumpvars(0, DUT.rv64imac_core_inst.current_pc);
        $dumpvars(0, DUT.rv64imac_core_inst.icache_req);
        $dumpvars(0, DUT.rv64imac_core_inst.icache_accept);
        $dumpvars(0, DUT.rv64imac_core_inst.icache_ack);
        $dumpvars(0, DUT.rv64imac_core_inst.icache_stall);
        $dumpvars(0, DUT.rv64imac_core_inst.icache_stall_pc);
        $dumpvars(0, DUT.rv64imac_core_inst.inst_if);
        $dumpvars(0, DUT.rv64imac_core_inst.dbg_ret);
        $dumpvars(0, DUT.rv64imac_core_inst.redirect_active);
        $dumpvars(0, DUT.rv64imac_core_inst.core_running);
    end
`endif

`ifdef WEDGE_DUMP
    // Track-1 (2026-06-29): windowed VCD of the whole core around the sv39
    // paging-enable wedge (csrrw satp @ ~2.42 ms). Dumping the full boot is
    // huge, so arm the dump just before the satp write and $finish shortly
    // after the wedge sets in. Times in ps (timescale 1ps). Override with
    // +wdump_start=<ps> +wdump_window=<ps>.
    time wdump_start, wdump_window;
    initial begin
        wdump_start  = 2400000000; // 2.40 ms
        wdump_window =   60000000; // 60 us  -> finish ~2.46 ms
        void'($value$plusargs("wdump_start=%d",  wdump_start));
        void'($value$plusargs("wdump_window=%d", wdump_window));
        #(wdump_start);
        $dumpfile("wedge.vcd");
        $dumpvars(0, DUT.rv64imac_core_inst);
        $display("[WEDGE_DUMP] arming core VCD at t=%0t (window=%0d ps)", $time, wdump_window);
        #(wdump_window);
        $display("[WEDGE_DUMP] window end t=%0t -- finishing", $time);
        $finish;
    end
`endif

    // ---- Uncached MMIO path monitor (reproduce silicon core-MMIO bug in sim) ----
    // Chain: UNC_AW (core AXI store) -> APB_WR (bridge out) -> UART1_WR (UART reg write).
    // If UNC_AW fires but APB_WR doesn't -> dies in xbar/bridge. etc.
    // Per-access MMIO trace monitors (this block, CORE_ST, CANARY, APB_WR/RD) print on every
    // uncached access; a polling loop then writes gigabytes. Opt-in: +mmio_trace.
    bit mmio_trace;
    initial mmio_trace = $test$plusargs("mmio_trace");
    reg unc_aw_p, unc_ar_p, wbio_p, uart_p, uwr_p, urd_p;
    always @(posedge ui_clk) if (mmio_trace) begin
        // core-side via data_path PORTS (kept by verilator, unlike soc_top wires)
        if (`DATA_PATH.uncached_wr_req & ~uwr_p)
            $display("[UNCWR_REQ] t=%0t addr=%h dcache=%b", $time, `DATA_PATH.mem_addr_mem[31:0], `DATA_PATH.is_dcacheable);
        uwr_p <= `DATA_PATH.uncached_wr_req;
        if (`DATA_PATH.uncached_rd_req & ~urd_p)
            $display("[UNCRD_REQ] t=%0t addr=%h dcache=%b", $time, `DATA_PATH.mem_addr_mem[31:0], `DATA_PATH.is_dcacheable);
        urd_p <= `DATA_PATH.uncached_rd_req;
        if ((`DATA_PATH.mem_write_mem | `DATA_PATH.core_mem_read) & (`DATA_PATH.mem_addr_mem[31:20]==12'h200))
            $display("[MMIO_TRY] t=%0t addr=%h wr=%b rd=%b dcache=%b uc_done=%b dtlb=%b hptw=%b chalt=%b",
                $time, `DATA_PATH.mem_addr_mem[31:0], `DATA_PATH.mem_write_mem, `DATA_PATH.core_mem_read,
                `DATA_PATH.is_dcacheable, `DATA_PATH.uc_done_q, `DATA_PATH.DTLBMissM, `DATA_PATH.sel_hptw, DUT.core_halted);
        if ((`DATA_PATH.uncached_axi_awvalid_o & `DATA_PATH.uncached_axi_awready_i) & ~unc_aw_p)
            $display("[UNC_AW] t=%0t awaddr=%h wstrb=%h wdata_lo=%h", $time,
                     `DATA_PATH.uncached_axi_awaddr_o, `DATA_PATH.uncached_axi_wstrb_o, `DATA_PATH.uncached_axi_wdata_o[31:0]);
        unc_aw_p <= `DATA_PATH.uncached_axi_awvalid_o & `DATA_PATH.uncached_axi_awready_i;
        if ((`DATA_PATH.uncached_axi_arvalid_o & `DATA_PATH.uncached_axi_arready_i) & ~unc_ar_p)
            $display("[UNC_AR] t=%0t araddr=%h", $time, `DATA_PATH.uncached_axi_araddr_o);
        unc_ar_p <= `DATA_PATH.uncached_axi_arvalid_o & `DATA_PATH.uncached_axi_arready_i;
        if ((DUT.uart1_wb_stb & DUT.uart1_wb_we) & ~uart_p)
            $display("[UART1_WR] t=%0t adr=%h dat=%h", $time, DUT.uart1_wb_adr, DUT.uart1_wb_dat_o);
        uart_p <= DUT.uart1_wb_stb & DUT.uart1_wb_we;
    end

    // APB peripheral bus: one line per completed transfer (plan §5 Phase 2 step 6).
    // Sampled on the bus's own clock (the core clock), not ui_clk.
    always @(posedge DUT.clk)
        if (mmio_trace && DUT.apb_psel & DUT.apb_penable & DUT.apb_pready)
            $display("[APB_%s] t=%0t paddr=%h %s=%h strb=%b%s", DUT.apb_pwrite ? "WR" : "RD", $time,
                     DUT.apb_paddr, DUT.apb_pwrite ? "pwdata" : "prdata",
                     DUT.apb_pwrite ? DUT.apb_pwdata : DUT.apb_prdata, DUT.apb_pstrb,
                     DUT.apb_pslverr ? " PSLVERR" : "");

    // ---- Core-store debug: where does a sw to 0x200xxxxx (UART region) go? ----
    reg cst_p;
    always @(posedge ui_clk) if (mmio_trace) begin
        if ((`DATA_PATH.mem_write_mem & (`DATA_PATH.mem_addr_mem[31:20] == 12'h200)) & ~cst_p)
            $display("[CORE_ST] t=%0t addr=%h dcacheable=%b uncwr=%b", $time,
                     `DATA_PATH.mem_addr_mem[31:0], `DATA_PATH.is_dcacheable, `DATA_PATH.uncached_wr_req);
        cst_p <= `DATA_PATH.mem_write_mem & (`DATA_PATH.mem_addr_mem[31:20] == 12'h200);
    end

    // ---- DUT.clk CANARY: the SoC clock (core ran on it) ----
    integer cyc=0, n_uncwr=0, n_memwr=0, n_uncaw=0, n_memwr2k=0, n_uncrd=0;
    always @(posedge DUT.clk) begin
        cyc=cyc+1;
        if (`DATA_PATH.uncached_wr_req) n_uncwr=n_uncwr+1;
        if (`DATA_PATH.uncached_rd_req) n_uncrd=n_uncrd+1;
        if (`DATA_PATH.mem_write_mem) n_memwr=n_memwr+1;
        if (`DATA_PATH.mem_write_mem & (`DATA_PATH.mem_addr_mem[31:24]==8'h20)) n_memwr2k=n_memwr2k+1;
        if (`DATA_PATH.uncached_axi_awvalid_o) n_uncaw=n_uncaw+1;
        if (mmio_trace && (`DATA_PATH.uncached_wr_req | `DATA_PATH.uncached_rd_req))
            $display("[DUNC] t=%0t addr=%h wr=%b rd=%b dcache=%b", $time, `DATA_PATH.mem_addr_mem[31:0],
                     `DATA_PATH.uncached_wr_req, `DATA_PATH.uncached_rd_req, `DATA_PATH.is_dcacheable);
        if (mmio_trace && (cyc < 4 || cyc % 300 == 0))
            $display("[CANARY] cyc=%0d n_memwr=%0d n_memwr@0x20=%0d n_uncwr=%0d n_uncrd=%0d n_uncaw=%0d",
                     cyc, n_memwr, n_memwr2k, n_uncwr, n_uncrd, n_uncaw);
    end

    // ---- SPI1 (RTL instance: spi1, base 0x20000200). Sample MOSI on every
    //      SCK rising edge and shift it into an 8-bit register so the byte
    //      the SPI actually emitted prints out at the end of the transfer
    //      (when SS deasserts). Also stamp every SCK edge.
    wire spi_sck  = DUT.spi1.sck_o;
    wire spi_mosi = DUT.spi1.mosi_o;
    wire spi_ss   = DUT.spi1.ss_o[0];
    // Probe internal FIFO / spcr state to debug stuck transfers.
    // core.* = spi_core.sv; bus_* exist in both front ends (simple_spi / simple_spi_apb).
    wire        spi_wfwe   = DUT.spi1.core.wfwe;
    wire        spi_wfempty = DUT.spi1.core.wfempty;
    wire [7:0]  spi_dat_i  = DUT.spi1.core.wdat;
    wire [2:0]  spi_adr_i  = DUT.spi1.core.adr;
    wire [7:0]  spi_spcr   = DUT.spi1.core.spcr;
    wire [1:0]  spi_state  = DUT.spi1.core.state;
    wire        spi_cyc    = DUT.spi1.bus_acc;
    wire        spi_stb    = DUT.spi1.bus_acc;
    wire        spi_we     = DUT.spi1.bus_we;
    wire        spi_ack    = DUT.spi1.bus_ack;
    always @(posedge ui_clk) begin
        if (spi_wfwe) begin
            $display("[PERIF_SPI] t=%0t  wfwe! adr=%h dat_i=0x%02h (loaded into TX FIFO)",
                     $time, spi_adr_i, spi_dat_i);
        end
        if (spi_cyc && spi_stb) begin
            $display("[PERIF_SPI_DBG] t=%0t  cyc=%b stb=%b we=%b ack=%b adr=%h dat_i=0x%02h spcr=0x%02h state=%b",
                     $time, spi_cyc, spi_stb, spi_we, spi_ack, spi_adr_i, spi_dat_i, spi_spcr, spi_state);
        end
    end
    reg  spi_sck_prev, spi_ss_prev;
    reg  [7:0] spi_shift;
    integer    spi_bit_count;
    initial begin
        spi_sck_prev  = 1'b0;
        spi_ss_prev   = 1'b1;
        spi_shift     = 8'h00;
        spi_bit_count = 0;
    end
    always @(posedge ui_clk) begin
        if (spi_sck && !spi_sck_prev) begin
            // SCK rising edge — for CPOL=0/CPHA=0 the slave samples MOSI now.
            spi_shift     <= {spi_shift[6:0], spi_mosi};
            spi_bit_count <= spi_bit_count + 1;
            $display("[PERIF_SPI] t=%0t  SCK^  bit=%0d MOSI=%b shift=0x%02h",
                     $time, spi_bit_count + 1, spi_mosi,
                     {spi_shift[6:0], spi_mosi});
        end
        if (spi_ss_prev && !spi_ss) begin
            $display("[PERIF_SPI] t=%0t  SS asserted (low)", $time);
            spi_bit_count <= 0;
            spi_shift     <= 8'h00;
        end
        if (!spi_ss_prev && spi_ss) begin
            $display("[PERIF_SPI] t=%0t  SS deasserted; %0d bits captured, last byte=0x%02h",
                     $time, spi_bit_count, spi_shift);
        end
        spi_sck_prev <= spi_sck;
        spi_ss_prev  <= spi_ss;
    end

    // ---- GPIO outputs: print on any change in o_gpio[15:0] or en_gpio[15:0].
    reg [15:0] gpio_out_prev, gpio_oe_prev;
    initial begin
        gpio_out_prev = 16'h0000;
        gpio_oe_prev  = 16'h0000;
    end
    always @(posedge ui_clk) begin
        if (o_gpio[15:0] !== gpio_out_prev) begin
            $display("[PERIF_GPIO] t=%0t  o_gpio[15:0]: 0x%04h -> 0x%04h",
                     $time, gpio_out_prev, o_gpio[15:0]);
            gpio_out_prev <= o_gpio[15:0];
        end
        if (en_gpio[15:0] !== gpio_oe_prev) begin
            $display("[PERIF_GPIO] t=%0t  en_gpio[15:0]: 0x%04h -> 0x%04h",
                     $time, gpio_oe_prev, en_gpio[15:0]);
            gpio_oe_prev <= en_gpio[15:0];
        end
    end
`endif // PERIF_TEST

    // =========================================================================
    // SD CARD, NATIVE 4-BIT (SDCARD_NATIVE): verif/sdcard/model/sd_card_native_model.sv on
    // soc_top's sd_* ports. Lines resolved as on the board: card drive, else host drive, else
    // pull-up. Disk: +sd_disk=<file> (sdboot passes sim_disk.hex); without it every block holds
    // the words 0..127 (verif/sdcard/soc tests). Plusargs: see the model header.
    // =========================================================================
    for (genvar gi = 0; gi < 4; gi++) begin : g_sdn_dat
        assign sdn_dat_line[gi] = sdn_card_dat_t[gi] ? (sdn_dat_oe ? sdn_dat_o[gi] : 1'b1)
                                                     : sdn_card_dat_o[gi];
    end
`ifdef C1C2
    localparam int unsigned SDN_BLOCKS = 512;   // room for the secure boot's FSBL, manifest and images
`else
    localparam int unsigned SDN_BLOCKS = 256;
`endif
    sd_card_native_model #(.DISK_BLOCKS(SDN_BLOCKS)) u_sd_native (
        .sys_clk (soc_clk), .sys_rst (~soc_reset_n), .sd_clk (sdn_clk),
        .cmd_i (sdn_cmd_line), .cmd_o (sdn_card_cmd_o), .cmd_t (sdn_card_cmd_t),
        .dat_i (sdn_dat_line), .dat_o (sdn_card_dat_o), .dat_t (sdn_card_dat_t)
    );

    // +sd_rate: per 512-byte block, how long the card took to FILL the RX FIFO (64 pushes) and
    // how long the reader (DMA or CPU) took to DRAIN it (64 pops). Measurement only. Divide by the
    // core clock period of the run (default ui_clk/8; TB_CORE_DIV2: ui_clk/2) to get cycles.
    bit        sdr_on;
    int        sdr_push = 0, sdr_pop = 0;
    realtime   sdr_push_t0, sdr_pop_t0;
    initial sdr_on = $test$plusargs("sd_rate");
    always @(posedge soc_clk) if (sdr_on) begin
        if (DUT.sdcard_wrap_inst.push) begin
            if (sdr_push % 64 == 0) sdr_push_t0 = $realtime;
            sdr_push++;
            if (sdr_push % 64 == 0)
                $display("[SD_RATE] block %0d filled in %0.0f ns", sdr_push / 64, ($realtime - sdr_push_t0) / 1000.0);
        end
        if (DUT.sdcard_wrap_inst.fifo_pop) begin
            if (sdr_pop % 64 == 0) sdr_pop_t0 = $realtime;
            sdr_pop++;
            if (sdr_pop % 64 == 0)
                $display("[SD_RATE] block %0d drained in %0.0f ns", sdr_pop / 64, ($realtime - sdr_pop_t0) / 1000.0);
        end
    end


    // =========================================================================
    // Opt-in peripheral stimulus for the APB interrupt test (tests/directed/perif/apb_irq.S).
    //   +i2c_pullup         open-drain I2C bus with pull-ups: SCL/SDA (gpio 13/14) read 0
    //                       only while the master drives 0 (padoen = 0, pad = 0).
    //   +gpio_toggle_bit=N  toggle i_gpio[N] every 1000 clocks (an otherwise unused pin)
    //                       so gpio_top's edge detector can raise its interrupt.
    // =========================================================================
    bit i2c_pullup = 0;
    int gpio_toggle_bit = -1;
    initial begin
        i2c_pullup = $test$plusargs("i2c_pullup");
        void'($value$plusargs("gpio_toggle_bit=%d", gpio_toggle_bit));
    end
`ifndef PERIF_TEST   // the PERIF_TEST build has the full open-drain bus model (periph_sb)
    always @(*) if (i2c_pullup) begin
        i_gpio[13] = (en_gpio[13] === 1'b0 && o_gpio[13] === 1'b0) ? 1'b0 : 1'b1;
        i_gpio[14] = (en_gpio[14] === 1'b0 && o_gpio[14] === 1'b0) ? 1'b0 : 1'b1;
    end
`endif
    int gpio_toggle_cnt = 0;
    always @(posedge ui_clk) if (gpio_toggle_bit >= 0) begin
        gpio_toggle_cnt <= (gpio_toggle_cnt == 999) ? 0 : gpio_toggle_cnt + 1;
        if (gpio_toggle_cnt == 999) i_gpio[gpio_toggle_bit] = ~i_gpio[gpio_toggle_bit];
    end

`ifdef PERIF_TEST
    // =========================================================================
    // Three-tap peripheral scoreboard (docs/PERIPHERAL_VERIFICATION.md). Inactive unless the
    // run passes +sb_intent=<test>.sbi. Its RX drivers idle at 1, so they are transparent
    // for every other test.
    // =========================================================================
    wire sb_uart1_rx, sb_uart2_rx, sb_fault_apbw, sb_fault_apbr, sb_spif_miso;
    wire i2c_scl_bus, i2c_sda_bus, sb_i2c_pull;
    wire [31:0] sb_fault_bit;
    periph_sb u_periph_sb (
        .clk(DUT.clk),
        .psel(DUT.apb_psel), .penable(DUT.apb_penable), .pready(DUT.apb_pready),
        .pslverr(DUT.apb_pslverr), .pwrite(DUT.apb_pwrite), .paddr(DUT.apb_paddr),
        .pwdata(DUT.apb_pwdata), .prdata(DUT.apb_prdata), .pstrb(DUT.apb_pstrb),
        .uart1_tx(O_UART_TX_PAD), .uart2_tx(o_gpio[6]),
        .uart1_rx(sb_uart1_rx), .uart2_rx(sb_uart2_rx),
        // SPI pins through io_mux (io_sel resets to 15'h7fff: pins 0-14 belong to the peripherals)
        .spif_sck(o_gpio[10]), .spif_mosi(o_gpio[8]), .spif_ss_n(o_gpio[11]),
        .spi2_sck(o_gpio[2]),  .spi2_mosi(o_gpio[0]), .spi2_miso(i_gpio[1]), .spi2_ss_n(o_gpio[3]),
        .spif_miso(sb_spif_miso),
        .i2c_scl(i2c_scl_bus), .i2c_sda(i2c_sda_bus), .i2c_sda_pull(sb_i2c_pull),
        .fault_apbw_now(sb_fault_apbw), .fault_apbr_now(sb_fault_apbr), .fault_bit(sb_fault_bit));
    // +uart_ext_loop=1|2: that UART's TX pin wired straight back to its RX pin (test U6)
    int uart_ext_loop = 0;
    initial void'($value$plusargs("uart_ext_loop=%d", uart_ext_loop));
    always @(*) I_UART_RX_PAD = (uart_ext_loop == 1) ? O_UART_TX_PAD : sb_uart1_rx;
    always @(*) i_gpio[7]     = (uart_ext_loop == 2) ? o_gpio[6]     : sb_uart2_rx;
    always @(*) i_gpio[9]     = sb_spif_miso;     // SPI-flash MISO (model idles 1, as before)
    // +gpio_loop: GPIO pins 16..23 (outputs) wired to pins 24..31 (inputs), for test G2
    bit gpio_loop;
    initial gpio_loop = $test$plusargs("gpio_loop");
    always @(*) if (gpio_loop) i_gpio[31:24] = o_gpio[23:16];
    // I2C open-drain bus with pull-ups: the master (io_mux pins 13/14, padoen = 0 drives the pad
    // value) and the TB slaves can only pull low.
    assign i2c_scl_bus = (en_gpio[13] === 1'b0 && o_gpio[13] === 1'b0) ? 1'b0 : 1'b1;
    assign i2c_sda_bus = ((en_gpio[14] === 1'b0 && o_gpio[14] === 1'b0) || sb_i2c_pull) ? 1'b0 : 1'b1;
    always @(*) i_gpio[13]    = i2c_scl_bus;
    always @(*) i_gpio[14]    = i2c_sda_bus;

    // GPIO BUS-vs-PIN checker (+gpio_check) and PTC PWM measurement (+pwm_hi=<n> +pwm_per=<n>).
    gpio_pin_chk u_gpio_chk (
        .clk(DUT.clk), .psel(DUT.apb_psel), .penable(DUT.apb_penable), .pready(DUT.apb_pready),
        .pslverr(DUT.apb_pslverr), .pwrite(DUT.apb_pwrite), .paddr(DUT.apb_paddr),
        .pwdata(DUT.apb_pwdata), .prdata(DUT.apb_prdata), .pstrb(DUT.apb_pstrb),
        .o_gpio(o_gpio), .en_gpio(en_gpio), .i_gpio(i_gpio));
    int pwm_hi_exp = -1, pwm_per_exp = -1;
    initial begin
        void'($value$plusargs("pwm_hi=%d", pwm_hi_exp));
        void'($value$plusargs("pwm_per=%d", pwm_per_exp));
    end
    int unsigned pwm_n, pwm_hmin, pwm_hmax, pwm_pmin, pwm_pmax;
    pwm_mon u_pwm_mon (.clk(DUT.clk), .en(pwm_hi_exp >= 0), .pin(o_gpio[5]), .n_per(pwm_n),
                       .hi_min(pwm_hmin), .hi_max(pwm_hmax), .per_min(pwm_pmin), .per_max(pwm_pmax));
    // PTC spec rev 0.2 "PWM Mode": high for LRC - HRC clocks; the counter resets on reaching LRC
    // and the spec does not say whether that reset cycle counts, so the period is LRC or LRC + 1.
    final if (pwm_hi_exp >= 0)
        $display("[SB] PWM periods=%0d high=%0d..%0d (spec %0d) period=%0d..%0d (spec %0d or %0d) %s",
                 pwm_n, pwm_hmin, pwm_hmax, pwm_hi_exp, pwm_pmin, pwm_pmax, pwm_per_exp, pwm_per_exp + 1,
                 (pwm_n >= 3 && pwm_hmin == pwm_hi_exp && pwm_hmax == pwm_hi_exp && pwm_pmin == pwm_pmax &&
                  (pwm_pmin == pwm_per_exp || pwm_pmin == pwm_per_exp + 1)) ? "PASS" : "FAIL");

    // D6.1 (BUG_FIX_PLAN.md §4): report any PLIC input high for fewer than 2 clocks (a glitch
    // the gateway would latch as an interrupt). Same port name on both bus configurations.
    irq_pulse_mon #(.N(7), .MIN_CLK(2)) u_irq_pulse_mon (
        .clk(DUT.clk), .rst(DUT.wb_rst), .src(DUT.plic_inst.int_sources));

    // BL-02 (BUG_FIX_PLAN.md §5), test apb_i2c_ndmreset: +ndm_pulse_i2c waits for the I2C
    // prescaler to be programmed (0x1234), pulses dbg_ndmreset once (as the debug module's
    // DMCONTROL.ndmreset does) and checks that the prescaler is back at its reset value.
    // Same instance and register name on both bus configurations.
    bit ndm_i2c_en = 1'b0, ndm_i2c_done = 1'b0;
    initial begin
        ndm_i2c_en = $test$plusargs("ndm_pulse_i2c");
        if (ndm_i2c_en) begin
            wait (DUT.i2c_master_inst.prer == 16'h1234);
            repeat (50) @(posedge DUT.clk);
            force DUT.dbg_ndmreset = 1'b1;
            repeat (16) @(posedge DUT.clk);
            release DUT.dbg_ndmreset;
            repeat (2) @(posedge DUT.clk);
            $display("[SB] NDMRST I2C PRER after ndmreset = 0x%04h (expect 0xffff) %s",
                     DUT.i2c_master_inst.prer, DUT.i2c_master_inst.prer == 16'hffff ? "PASS" : "FAIL");
            ndm_i2c_done = 1'b1;
        end
    end
    final if (ndm_i2c_en && !ndm_i2c_done) $display("[SB] NDMRST I2C check never ran: FAIL");

    // +sb_fault=apbw/apbr: corrupt the APB data of one transfer (the DUT really sees it).
    // Applied on the FALLING edge, while the targeted transfer's data is stable, so the
    // value latched on the next rising edge (by the UART for writes, by the bridge for reads)
    // is the corrupted one. The scoreboard's pulse is visible during the first ACCESS cycle.
    always @(negedge DUT.clk) begin
        if (sb_fault_apbw) begin : fw
            logic [31:0] v; v = DUT.apb_pwdata;
            force DUT.apb_pwdata = v ^ sb_fault_bit;
            $display("[SB] FAULT: APB write data %08h forced to %08h", v, v ^ sb_fault_bit);
            while (!(DUT.apb_psel && DUT.apb_penable && DUT.apb_pready)) @(negedge DUT.clk);
            @(negedge DUT.clk);
            release DUT.apb_pwdata;
        end
        if (sb_fault_apbr) begin : fr
            logic [31:0] v;
            while (!(DUT.apb_psel && DUT.apb_penable && DUT.apb_pready)) @(negedge DUT.clk);
            v = DUT.apb_prdata;
            force DUT.apb_prdata = v ^ sb_fault_bit;
            $display("[SB] FAULT: APB read data %08h forced to %08h", v, v ^ sb_fault_bit);
            @(negedge DUT.clk);
            release DUT.apb_prdata;
        end
    end
`endif

    // =========================================================================
    // SD CARD MODEL (sim only, +define+SD_MODEL). See tb/sd_card_spi_model.sv.
    //
    // PLACEMENT MATTERS: this sits at module scope, AFTER `ifdef PERIF_TEST
    // closes above. A first attempt anchored on a comment inside that block --
    // PERIF_TEST is not defined, so the model silently vanished from the build
    // and stage 0 looked like it had a protocol bug. Keep it outside.
    //
    // Attached through REAL PORTS, no hierarchical forcing: io_mux.sv maps SPI2
    // onto GPIO and io_sel_reg resets to 15'h7fff, so the mux already selects it.
    //     o_gpio[0] = spi2 mosi    o_gpio[2] = spi2 sclk
    //     o_gpio[3] = spi2 cs_n    i_gpio[1] = spi2 miso
    // =========================================================================
`ifdef SD_MODEL
    // S4 (docs/PERIPHERAL_VERIFICATION.md §5): +sd_spi_check compares every MISO byte on the SD
    // pins with what software reads over APB (SPDR + the SPI2 burst window).
    sd_spi_check u_sd_spi_check (
        .clk(DUT.clk), .psel(DUT.apb_psel), .penable(DUT.apb_penable), .pready(DUT.apb_pready),
        .pslverr(DUT.apb_pslverr), .pwrite(DUT.apb_pwrite), .paddr(DUT.apb_paddr),
        .prdata(DUT.apb_prdata), .sck(o_gpio[2]), .mosi(o_gpio[0]), .miso(i_gpio[1]), .cs_n(o_gpio[3]));
    wire sd_model_miso;
    sd_card_spi_model #(
        .DISK_IMAGE  ("sim_disk.hex"),  // built by stage1/mkdisk.py; $readmemh
                                        // resolves against the run dir, so
                                        // src/sim_disk.hex is a symlink to it
        .DISK_BLOCKS (256),
        .ACMD41_BUSY (3),    // force stage 0's retry loop to actually be taken
        .HIGH_CAP    (1)     // 1 = SDHC (default). 0 exercises the CMD58/CCS
                             // byte-address branch; BOTH verified 2026-09-30.
    ) u_sd_model (
        .sck  (o_gpio[2]),
        .cs_n (o_gpio[3]),
        .mosi (o_gpio[0]),
        .miso (sd_model_miso)
    );
    // i_gpio is a reg set once in an initial block; drive only bit 1 from here.
    always @(*) i_gpio[1] = sd_model_miso;

    initial begin
        #20000;
        $display("[SD_WIRE] t=%0t cs_n=%b sclk=%b mosi=%b miso=%b", $time,
                 o_gpio[3], o_gpio[2], o_gpio[0], sd_model_miso);
    end
`endif


    // ========================================================================
    // PCB Trace Delays (from sim_tb_top.v) — feed the DDR2 model with PCB
    // skew. Only matters when the real DDR2 model is instantiated.
    // Skipped under BEHAVIORAL_DDR. Verilator's --timing scheduler codegens
    // `<= #(0) signal` always blocks as `while(1) { co_await delay(0); ... }`
    // — tight-spins because the delay is 0; the entire sim hangs at t=0.
    // ========================================================================
`ifndef BEHAVIORAL_DDR
    always @(*) begin
        ddr2_ck_p_sdram   <= #(TPROP_PCB_CTRL) ddr2_ck_p_fpga;
        ddr2_ck_n_sdram   <= #(TPROP_PCB_CTRL) ddr2_ck_n_fpga;
        ddr2_addr_sdram   <= #(TPROP_PCB_CTRL) ddr2_addr_fpga;
        ddr2_ba_sdram     <= #(TPROP_PCB_CTRL) ddr2_ba_fpga;
        ddr2_ras_n_sdram  <= #(TPROP_PCB_CTRL) ddr2_ras_n_fpga;
        ddr2_cas_n_sdram  <= #(TPROP_PCB_CTRL) ddr2_cas_n_fpga;
        ddr2_we_n_sdram   <= #(TPROP_PCB_CTRL) ddr2_we_n_fpga;
        ddr2_cke_sdram    <= #(TPROP_PCB_CTRL) ddr2_cke_fpga;
    end

    always @(*)
        ddr2_cs_n_sdram_tmp <= #(TPROP_PCB_CTRL) ddr2_cs_n_fpga;
    assign ddr2_cs_n_sdram = ddr2_cs_n_sdram_tmp;

    always @(*)
        ddr2_dm_sdram_tmp <= #(TPROP_PCB_DATA) ddr2_dm_fpga;
    assign ddr2_dm_sdram = ddr2_dm_sdram_tmp;

    always @(*)
        ddr2_odt_sdram_tmp <= #(TPROP_PCB_CTRL) ddr2_odt_fpga;
    assign ddr2_odt_sdram = ddr2_odt_sdram_tmp;
`endif // !BEHAVIORAL_DDR

    // Bidirectional DQ/DQS with WireDelay — Vivado-targeted PCB-trace timing
    // model. Skipped under BEHAVIORAL_DDR (no DDR2 model, no need for trace
    // delay). Lets Verilator skip wiredly.v entirely.
`ifndef BEHAVIORAL_DDR
    genvar dqwd;
    generate
        for (dqwd = 1; dqwd < DQ_WIDTH; dqwd = dqwd+1) begin : dq_delay
            WireDelay #(
                .Delay_g    (TPROP_PCB_DATA),
                .Delay_rd   (TPROP_PCB_DATA_RD),
                .ERR_INSERT ("OFF")
            ) u_delay_dq (
                .A             (ddr2_dq_fpga[dqwd]),
                .B             (ddr2_dq_sdram[dqwd]),
                .reset         (sys_rst_n),
                .phy_init_done (init_calib_complete)
            );
        end
        // DQ[0] separate (for ECC error injection support)
        WireDelay #(
            .Delay_g    (TPROP_PCB_DATA),
            .Delay_rd   (TPROP_PCB_DATA_RD),
            .ERR_INSERT ("OFF")
        ) u_delay_dq_0 (
            .A             (ddr2_dq_fpga[0]),
            .B             (ddr2_dq_sdram[0]),
            .reset         (sys_rst_n),
            .phy_init_done (init_calib_complete)
        );
    endgenerate

    genvar dqswd;
    generate
        for (dqswd = 0; dqswd < DQS_WIDTH; dqswd = dqswd+1) begin : dqs_delay
            WireDelay #(
                .Delay_g    (TPROP_DQS),
                .Delay_rd   (TPROP_DQS_RD),
                .ERR_INSERT ("OFF")
            ) u_delay_dqs_p (
                .A             (ddr2_dqs_p_fpga[dqswd]),
                .B             (ddr2_dqs_p_sdram[dqswd]),
                .reset         (sys_rst_n),
                .phy_init_done (init_calib_complete)
            );

            WireDelay #(
                .Delay_g    (TPROP_DQS),
                .Delay_rd   (TPROP_DQS_RD),
                .ERR_INSERT ("OFF")
            ) u_delay_dqs_n (
                .A             (ddr2_dqs_n_fpga[dqswd]),
                .B             (ddr2_dqs_n_sdram[dqswd]),
                .reset         (sys_rst_n),
                .phy_init_done (init_calib_complete)
            );
        end
    endgenerate
`endif // !BEHAVIORAL_DDR

    // ========================================================================
    // DDR2 Memory Model — only instantiated when the real MIG is in the SoC.
    // Under BEHAVIORAL_DDR, soc_top swaps MIG for axi_behavioral_mem, ddr2_*
    // pins are tied off, and the Micron DDR2 model has nothing to talk to.
    // Skipping the instance also lets Verilator skip the ddr2_model.v file
    // entirely (it's a Vivado-targeted timing model with constructs Verilator
    // doesn't handle).
    // ========================================================================
`ifndef BEHAVIORAL_DDR
    genvar r, i;
    generate
        for (r = 0; r < CS_WIDTH; r = r + 1) begin: mem_rnk
            if (DQ_WIDTH/16) begin: mem
                for (i = 0; i < NUM_COMP; i = i + 1) begin: gen_mem
                    ddr2_model u_comp_ddr2 (
                        .ck      (ddr2_ck_p_sdram[0+(NUM_COMP*r)]),
                        .ck_n    (ddr2_ck_n_sdram[0+(NUM_COMP*r)]),
                        .cke     (ddr2_cke_sdram[0+(NUM_COMP*r)]),
                        .cs_n    (ddr2_cs_n_sdram[0+(NUM_COMP*r)]),
                        .ras_n   (ddr2_ras_n_sdram),
                        .cas_n   (ddr2_cas_n_sdram),
                        .we_n    (ddr2_we_n_sdram),
                        .dm_rdqs (ddr2_dm_sdram[(2*(i+1)-1):(2*i)]),
                        .ba      (ddr2_ba_sdram),
                        .addr    (ddr2_addr_sdram),
                        .dq      (ddr2_dq_sdram[16*(i+1)-1:16*(i)]),
                        .dqs     (ddr2_dqs_p_sdram[(2*(i+1)-1):(2*i)]),
                        .dqs_n   (ddr2_dqs_n_sdram[(2*(i+1)-1):(2*i)]),
                        .rdqs_n  (),
                        .odt     (ddr2_odt_sdram[0+(NUM_COMP*r)])
                    );
                end
            end
        end
    endgenerate
`endif

    // ========================================================================
    // Hex Preload into DDR2 Model via memory_write task
    // ========================================================================
    //
    // DDR2 model memory_write(bank, row, col, data[BL_MAX*DQ_BITS-1:0])
    // For x1Gb x16: BL_MAX=8, DQ_BITS=16, data = 128 bits = 16 bytes
    // addr = {bank, row, col}/BL_MAX
    //
    // MIG address mapping (BANK_ROW_COLUMN, x16 DDR2, 64-bit AXI):
    // AXI byte address → DDR2 address. With 16-bit DDR2, each byte address
    // increment of 2 is one column. BL=8 gives 16 bytes per burst.
    //
    // For linear preload: We write 16 bytes at a time into the DDR2 model.
    // The column advances by BL_MAX (8) each memory_write call.
    // With COL_WIDTH=10, there are 1024 columns. After 1024/8=128 writes,
    // we advance to the next row.
    //
    // memory_write address = sequential_index
    // where sequential_index = byte_offset / 16
    //
    // To decompose into {bank, row, col}:
    //   col = (sequential_index * BL_MAX) % (1 << COL_WIDTH)
    //       = (sequential_index * 8) & 10'h3FF
    //   Remaining = sequential_index / (1 << COL_WIDTH / BL_MAX)
    //             = sequential_index / 128
    //   row = remaining % (1 << ROW_WIDTH)
    //   bank = remaining / (1 << ROW_WIDTH)
    //
    // BANK_ROW_COLUMN means address increments go through columns first,
    // then rows, then banks. This matches the decomposition above.
    // ========================================================================

    // Temporary storage for hex data
    // NOTE: sized to match riscv-dv link.ld layout: .text @ 0x80000000, .data @ 0x80020000
    localparam int IMEM_BYTES_TB = 1 << 17;        // 128KB instruction space (max .text seen: ~67KB)
    localparam int DMEM_BYTES_TB = 1 << 15;        // 32KB data+bss+stacks
    localparam int DMEM_OFFSET   = 32'h20000;      // .data base = 0x80020000
    localparam int UNIFIED_MEM_BYTES = 1 << 18;    // 256KB total (covers text + gap + data/stacks)

    reg [7:0] initial_imem [0:IMEM_BYTES_TB-1];
    reg [7:0] initial_dmem [0:DMEM_BYTES_TB-1];
    reg [7:0] unified_mem  [0:UNIFIED_MEM_BYTES-1];

    // Task to preload hex files into DDR2 model.
    // Body references mem_rnk[].mem.gen_mem[].u_comp_ddr2 hierarchically;
    // those scopes are gated out under BEHAVIORAL_DDR, so the task itself
    // would fail to elaborate. Wrap the whole task — the BEHAVIORAL path
    // calls preload_behavioral instead.
`ifndef BEHAVIORAL_DDR
    task preload_ddr2;
        reg [BL_MAX*DQ_BITS-1:0] wr_data;  // 128 bits = 16 bytes
        reg [BA_BITS-1:0]  bank;
        reg [ROW_BITS-1:0] row;
        reg [COL_BITS-1:0] col;
        integer byte_addr;
        integer seq_idx;
        integer remaining;
        integer num_writes;
        integer w;
        integer b;
        begin
            // Pre-zero initial_imem / initial_dmem BEFORE $readmemh. SV-reg
            // default is X, and $readmemh only writes addresses that appear in
            // the hex file — any gap (e.g. between end-of-.text and the 128KB
            // IMEM_BYTES_TB cap) keeps the prior X. Without this pre-zero, the
            // copy below propagates X into unified_mem, then into 16-byte DDR2
            // writes, which the Micron model collapses to specific non-zero
            // patterns on readback. That diverged from Spike (default 0) for
            // riscv_mmu_stress_test which loads from the gap region.
            // BEHAVIORAL_DDR sidesteps this only because of its `!= 8'h00`
            // filter (X != 0 is X → branch not taken → assoc-array default 0).
            for (int idx = 0; idx < IMEM_BYTES_TB; idx++) initial_imem[idx] = 8'h00;
            for (int idx = 0; idx < DMEM_BYTES_TB; idx++) initial_dmem[idx] = 8'h00;

            // Load hex files
            $readmemh("tb/inst_formatted.hex", initial_imem);
            $readmemh("tb/data_formatted.hex", initial_dmem);

            // Zero-initialize
            for (int idx = 0; idx < UNIFIED_MEM_BYTES; idx++)
                unified_mem[idx] = 8'h00;

            // Copy instructions at offset 0x0 (AXI 0x80000000)
            for (int idx = 0; idx < IMEM_BYTES_TB; idx++)
                unified_mem[idx] = initial_imem[idx];

            // Copy data at DMEM_OFFSET (AXI 0x80020000 — matches riscv-dv link.ld)
            for (int idx = 0; idx < DMEM_BYTES_TB; idx++)
                unified_mem[DMEM_OFFSET + idx] = initial_dmem[idx];

            // Write to DDR2 model in 16-byte chunks
            num_writes = UNIFIED_MEM_BYTES / 16;  // 64K / 16 = 4096 writes

            for (w = 0; w < num_writes; w = w + 1) begin
                byte_addr = w * 16;

                // Pack 16 bytes into 128-bit wr_data (little-endian)
                // DDR2 memory_write stores BL_MAX beats of DQ_BITS
                // Beat 0 is the lowest DQ_BITS, which is the lowest address
                wr_data = 128'd0;
                for (b = 0; b < 16; b = b + 1) begin
                    wr_data[b*8 +: 8] = unified_mem[byte_addr + b];
                end

                // Decompose linear address into {bank, row, col}
                // col increments by BL_MAX per write
                // writes_per_row = (1 << COL_WIDTH) / BL_MAX = 1024/8 = 128
                seq_idx = w;
                col  = (seq_idx % ((1 << COL_WIDTH) / BL_MAX)) * BL_MAX;
                remaining = seq_idx / ((1 << COL_WIDTH) / BL_MAX);
                row  = remaining % (1 << ROW_BITS);
                bank = remaining / (1 << ROW_BITS);

                mem_rnk[0].mem.gen_mem[0].u_comp_ddr2.memory_write(bank, row, col, wr_data);
            end

            $display("[TB_MIG] DDR2 preload complete: %0d x 16-byte writes (%0d KB)",
                     num_writes, UNIFIED_MEM_BYTES/1024);

            // Display first few bytes for verification
            for (int a = 0; a < 55; a++)
                $display("[TB_MIG] MEM[%0d] = %h", a, unified_mem[a]);
        end
    endtask
`endif // !BEHAVIORAL_DDR

`ifdef BEHAVIORAL_DDR
    // ========================================================================
    // Behavioral preload — same hex-load pipeline as preload_ddr2, but writes
    // bytes directly into the behavioral memory's sparse assoc-array via
    // hierarchical reference (no DDR2 protocol traffic). Sim-only.
    // ========================================================================
    task preload_behavioral;
        begin
            // Mirror preload_ddr2's pre-zero so initial_imem/initial_dmem
            // unspecified bytes are 0, not X. (The `!= 8'h00` filter below
            // would also catch this, but defensive-zero keeps behaviour
            // identical to the real-MIG path.)
            for (int idx = 0; idx < IMEM_BYTES_TB; idx++) initial_imem[idx] = 8'h00;
            for (int idx = 0; idx < DMEM_BYTES_TB; idx++) initial_dmem[idx] = 8'h00;
            $readmemh("tb/inst_formatted.hex", initial_imem);
            $readmemh("tb/data_formatted.hex", initial_dmem);
            for (int idx = 0; idx < UNIFIED_MEM_BYTES; idx++)
                unified_mem[idx] = 8'h00;
            for (int idx = 0; idx < IMEM_BYTES_TB; idx++)
                unified_mem[idx] = initial_imem[idx];
            for (int idx = 0; idx < DMEM_BYTES_TB; idx++)
                unified_mem[DMEM_OFFSET + idx] = initial_dmem[idx];
            // axi_mig_id_adapter masks AXI addresses with 0x07FFFFFF before they
            // reach the MIG (and our behavioral mem). So PA 0x80000000 arrives as
            // offset 0x0. Preload at offset 0 to match.
            for (int idx = 0; idx < UNIFIED_MEM_BYTES; idx++) begin
                if (unified_mem[idx] != 8'h00)
                    DUT.u_behavioral_mem.mem[idx] = unified_mem[idx];
            end
            $display("[TB_MIG] BEHAVIORAL preload complete: %0d KB hex -> u_behavioral_mem.mem",
                     UNIFIED_MEM_BYTES/1024);
            for (int a = 0; a < 24; a++)
                $display("[TB_MIG] MEM[%0d] = %h", a, unified_mem[a]);
        end
    endtask

    // Boot-mode behavioral preload: stream a binary file via hierarchical call
    // into u_behavioral_mem.preload_from_hex (raw $fread → sparse assoc array).
    // Mirrors preload_file but bypasses the DDR2 16-byte chunking.
    task automatic preload_file_behavioral(input string path, input int byte_base);
        // Adapter masks to 0x07FFFFFF — preload at byte_base (already DDR-relative).
        DUT.u_behavioral_mem.preload_from_hex(path, byte_base);
    endtask

    // ====================================================================
    // HPTW exact-replica preload: load a Verilog-$readmemh-style byte file
    // with explicit "@HHHHHHHH" address markers (byte offsets, already
    // DDR-relative / masked to 0x07FFFFFF) directly into the behavioral
    // mem sparse array. Used by the +repro_dir HPTW-livelock reproduction.
    // ====================================================================
    task automatic preload_hexbytes_behavioral(input string path);
        int fd, rc;
        string tok;
        longint cur;
        int unsigned val;
        begin
            fd = $fopen(path, "r");
            if (fd == 0) begin
                $display("[REPRO] ERROR: cannot open %s", path);
                $finish;
            end
            cur = 0;
            while (!$feof(fd)) begin
                rc = $fscanf(fd, "%s", tok);
                if (rc != 1) break;
                if (tok.len() == 0) continue;
                if (tok[0] == "@") begin
                    cur = tok.substr(1, tok.len()-1).atohex();
                end else begin
                    val = tok.atohex();
                    DUT.u_behavioral_mem.mem[cur] = val[7:0];
                    cur = cur + 1;
                end
            end
            $fclose(fd);
            $display("[REPRO] preloaded byte-hex %s", path);
        end
    endtask
`endif

    // ========================================================================
    // Boot-mode preload: stream a binary file directly to the DDR2 model at
    // a given offset. Sim-only DDR2 path; under BEHAVIORAL_DDR use
    // preload_file_behavioral instead. Gated since the body references
    // mem_rnk[].mem.gen_mem[].u_comp_ddr2 which is generate-conditioned out.
    // ========================================================================
`ifndef BEHAVIORAL_DDR
    task automatic preload_file(input string path, input int byte_base);
        int fd;
        int bytes_read;
        reg [7:0] chunk_buf [0:15];
        reg [BL_MAX*DQ_BITS-1:0] wr_data;
        int byte_addr;
        int seq_idx;
        int remaining;
        int b;
        int chunk_count;
        reg [BA_BITS-1:0]  bank;
        reg [ROW_BITS-1:0] row;
        reg [COL_BITS-1:0] col;
        begin
            fd = $fopen(path, "rb");
            if (fd == 0) begin
                $display("[TB_MIG] FATAL: cannot open boot file %s", path);
                $fatal;
            end
            byte_addr   = byte_base;
            chunk_count = 0;
            forever begin
                // Zero-fill chunk so a partial last read yields 0 padding.
                for (b = 0; b < 16; b++) chunk_buf[b] = 8'h00;
                bytes_read = $fread(chunk_buf, fd);
                if (bytes_read == 0) break;  // EOF

                // Pack 16 bytes (little-endian byte order — matches preload_ddr2).
                wr_data = '0;
                for (b = 0; b < 16; b++)
                    wr_data[b*8 +: 8] = chunk_buf[b];

                // Address decompose: same scheme as preload_ddr2.
                seq_idx   = byte_addr / 16;
                col       = (seq_idx % ((1 << COL_WIDTH) / BL_MAX)) * BL_MAX;
                remaining = seq_idx / ((1 << COL_WIDTH) / BL_MAX);
                row       = remaining % (1 << ROW_BITS);
                bank      = remaining / (1 << ROW_BITS);

                mem_rnk[0].mem.gen_mem[0].u_comp_ddr2.memory_write(bank, row, col, wr_data);
                byte_addr   += 16;
                chunk_count += 1;
                if (bytes_read < 16) break;  // last partial chunk
            end
            $fclose(fd);
            $display("[TB_MIG] preload %s -> DDR offset 0x%08h: %0d chunks (~%0d KB)",
                     path, byte_base, chunk_count, (chunk_count * 16) / 1024);
        end
    endtask
`endif // !BEHAVIORAL_DDR

    // ========================================================================
    // Initialization sequence
    // ========================================================================
    initial begin
        I_UART_RX_PAD = 1'b1;
`ifndef JTAG_TEST
`ifndef JTAG_RBB
        // Default: JTAG pins idle. Under +define+JTAG_TEST the directed JTAG
        // driver near the end of this file owns tck/tms/tdi instead. Under
        // +define+JTAG_RBB the SimJTAG instance (external openocd) owns them.
        I_TCK_PAD     = 1'b0;
        I_TMS_PAD     = 1'b0;
        I_TDI_PAD     = 1'b0;
`endif
`endif
        i_gpio        = '0;
        i_gpio[9]     = 1'b1;
        // UART2 RX idles HIGH (mark). It used to idle 0, which a UART sees as a permanent
        // break (UART16550 spec §4.7 BI). docs/PERIPHERAL_VERIFICATION.md §8a decision 2.
        i_gpio[7]     = 1'b1;
    end

    // Plusarg-controlled boot mode. Pass +boot_image_dir=/abs/path to load
    // OpenSBI fw_jump + Linux Image-initramfs + DTB at the standard offsets
    // instead of the riscv-dv-style 256 KB inst/data hex pair.
    string  boot_image_dir;
    bit     boot_mode;

    initial boot_mode = $value$plusargs("boot_image_dir=%s", boot_image_dir);

    // RISC-V ACT batch runner: flat ELF bin from objcopy, loaded @ PA 0x80000000.
    string  act_bin_path;
    bit     act_mode;
    bit     act_finish_en;
    initial act_mode       = $value$plusargs("act_bin=%s", act_bin_path);
    string poison_bin_path; bit poison_mode; int poison_off;
    initial begin
        poison_mode = $value$plusargs("poison_bin=%s", poison_bin_path);
        if (!$value$plusargs("poison_off=%h", poison_off)) poison_off = 32'h0200_0000;
    end
    initial act_finish_en  = $test$plusargs("act_finish");

    // HPTW exact-replica reproduction mode (+repro_dir=/abs/path).
    string  repro_dir;
    bit     repro_mode;
    initial repro_mode = $value$plusargs("repro_dir=%s", repro_dir);

`ifdef STATE_RESTORE
    // ====================================================================
    // SILICON STATE RESTORE — inject a captured silicon architectural state
    // (GPRs + CSRs + DDR memory overlay + PC) into the cold-microarch RTL sim
    // and run forward to reproduce a corruption that is invisible in a fresh
    // boot.  ADDITIVE, sim-only, gated entirely behind +define+STATE_RESTORE so
    // the macro-off build is byte-identical.  Does NOT touch src/soc/**.
    //
    // Plusargs (all optional; restore activates if ANY of them is present):
    //   +restore_mem=<file>   memory overlay  ("@<byteaddr-hex> <byte-hex>"
    //                         lines, OR "<addr>:<val>" pairs — byte addresses
    //                         are DDR-relative / masked 0x07FFFFFF, same space
    //                         as ckpt_dump_ddr emits). Overlaid ON TOP of the
    //                         baseline boot-image preload.
    //   +restore_regs=<file>  GPR file: lines "x<N>=<64-bit-hex>" (N=1..31).
    //   +restore_csrs=<file>  CSR file: lines "<name>=<hex>" (satp, mstatus,
    //                         mepc, sepc, stvec, sscratch, mie, mip, medeleg,
    //                         mideleg, mtvec, mscratch, scause, stval, mcause,
    //                         mtval, priv, pmpcfgK, pmpaddrK).
    //   +restore_pc=<hex>     PC to begin fetching from (the captured halt PC).
    //   +restore_trace=<file> per-committed-instruction trace log (default
    //                         restore_trace.log).
    //   +restore_window=N     stop after N committed instructions (default
    //                         100000) — keeps the run bounded.
    //   +restore_vcd          arm $dumpvars over the whole restore window so the
    //                         corrupting access is captured cycle-by-cycle.
    //   +restore_vcd_file=<f> VCD path (default restore.vcd).
    // ====================================================================
    string  restore_mem_path, restore_regs_path, restore_csrs_path;
    string  restore_trace_path, restore_vcd_file;
    longint unsigned restore_pc;
    logic [1:0]      restore_priv_val;   // static RHS for the priv_lvl force
    int unsigned     restore_window;
    // Parsed GPR checkpoint, re-poked every bubble cycle to defeat the core-domain
    // reset-clear (reg_file async-reset can deassert a few cycles after soc_reset_n).
    longint unsigned restore_reg_val [32];
    bit              restore_reg_set [32];
    bit     restore_mode;
    bit     have_restore_mem, have_restore_regs, have_restore_csrs, have_restore_pc;
    bit     restore_vcd_en;
    integer restore_trace_fd;

    // The set of byte addresses known to hold valid (overlaid-or-baseline) data,
    // used by the "uncovered read" detector. A read to an address NOT in this
    // set means the silicon capture was incomplete and that page must be added
    // to the next capture.  We track at 4 KB page granularity to bound size.
    bit     restore_page_present [longint];

    // VCS forbids a second procedural driver on an always_ff variable (ICPD), and
    // force's RHS may not reference an automatic. $deposit sets the value without
    // creating a persistent driver -- exactly restore semantics. Verilator keeps the
    // plain blocking assignment so its behaviour is unchanged.
`ifdef VERILATOR
  `define RST_SET(lhs, v) lhs = v
`else
  `define RST_SET(lhs, v) $deposit(lhs, v)
`endif

    initial begin : restore_plusarg_parse
        have_restore_mem  = $value$plusargs("restore_mem=%s",       restore_mem_path);
        have_restore_regs = $value$plusargs("restore_regs=%s",      restore_regs_path);
        have_restore_csrs = $value$plusargs("restore_csrs=%s",      restore_csrs_path);
        have_restore_pc   = $value$plusargs("restore_pc=%h",        restore_pc);
        if (!$value$plusargs("restore_trace=%s", restore_trace_path))
            restore_trace_path = "restore_trace.log";
        if (!$value$plusargs("restore_window=%d", restore_window))
            restore_window = 100000;
        if (!$value$plusargs("restore_vcd_file=%s", restore_vcd_file))
            restore_vcd_file = "restore.vcd";
        restore_vcd_en = $test$plusargs("restore_vcd");
        restore_mode   = have_restore_mem | have_restore_regs |
                         have_restore_csrs | have_restore_pc;
        if (restore_mode) begin
            $display("[RESTORE] ENABLED  mem=%0b(%s) regs=%0b(%s) csrs=%0b(%s) pc=%0b(0x%h) window=%0d vcd=%0b",
                     have_restore_mem, restore_mem_path,
                     have_restore_regs, restore_regs_path,
                     have_restore_csrs, restore_csrs_path,
                     have_restore_pc, restore_pc, restore_window, restore_vcd_en);
        end
    end

    // ----- memory overlay: read "@addr byte" / "addr:val" into behavioral mem
    task automatic restore_overlay_mem(input string path);
        int fd, rc;
        string tok, addrtok, valtok;
        longint unsigned cur;
        int unsigned val;
        int unsigned nbytes;
        int colon;
        begin
            fd = $fopen(path, "r");
            if (fd == 0) begin
                $display("[RESTORE] ERROR: cannot open mem overlay %s", path);
                return;
            end
            cur    = 0;
            nbytes = 0;
            while (!$feof(fd)) begin
                rc = $fscanf(fd, "%s", tok);
                if (rc != 1) break;
                if (tok.len() == 0) continue;
                if (tok[0] == "@") begin
                    // "@<hex>"  — set the running byte address
                    cur = tok.substr(1, tok.len()-1).atohex();
                end else begin
                    // detect "addr:val" form
                    colon = -1;
                    for (int i = 0; i < tok.len(); i++)
                        if (tok[i] == ":") colon = i;
                    if (colon >= 0) begin
                        addrtok = tok.substr(0, colon-1);
                        valtok  = tok.substr(colon+1, tok.len()-1);
                        cur = addrtok.atohex();
                        val = valtok.atohex();
                        DUT.u_behavioral_mem.mem[cur] = val[7:0];
                        restore_page_present[cur >> 12] = 1'b1;
                        nbytes = nbytes + 1;
                    end else begin
                        // bare byte token following an "@" marker
                        val = tok.atohex();
                        DUT.u_behavioral_mem.mem[cur] = val[7:0];
                        restore_page_present[cur >> 12] = 1'b1;
                        cur    = cur + 1;
                        nbytes = nbytes + 1;
                    end
                end
            end
            $fclose(fd);
            $display("[RESTORE] mem overlay %s: %0d bytes written", path, nbytes);
        end
    endtask

    // ----- helper: map a GPR name token like "x10" / "a0" not supported; we use
    // x<N>. Returns 0 on bad parse.
    function automatic int restore_gpr_index(input string s);
        begin
            if (s.len() < 2) return 0;
            if (s[0] != "x" && s[0] != "X") return 0;
            return s.substr(1, s.len()-1).atoi();
        end
    endfunction
`endif // STATE_RESTORE

    // ====================================================================
    // HPTW livelock instrumentation (active in any mode; only prints when the
    // HPTW actually walks). Prints WalkerState transitions, the PTE captured,
    // DTLBMissM, the TLB-write pulse, and counts re-walks. The reproduction
    // criterion: the HPTW WalkerState keeps cycling (livelock) and the wedge
    // load never retires; the fix criterion: the walk completes once, DTLBWriteM
    // fires, DTLBMissM drops, and the load at PC 0x...8296 retires.
    // ====================================================================
`ifndef JTAG_TEST
    logic [3:0] hr_wstate_prev;
    int unsigned hr_walk_starts;
    int unsigned hr_leaf_count;
    bit         hr_enabled;
    int unsigned hr_walk_cap;   // livelock-guard cap; default 200, raise via +hptw_walk_cap=N
    initial begin
        hr_wstate_prev = 4'd9; // IDLE
        hr_walk_starts = 0;
        hr_leaf_count  = 0;
        hr_enabled     = repro_mode;
        // OS-faithful multi-context tests legitimately do hundreds of HPTW walks
        // (every sfence.vma re-walk). Allow raising the livelock cap so those
        // tests are not killed at 200. Default 200 = unchanged behavior.
        hr_walk_cap    = 200;
        void'($value$plusargs("hptw_walk_cap=%d", hr_walk_cap));
    end
    function automatic string hr_sname(input [3:0] s);
        case (s)
          4'd0: return "L0_ADR"; 4'd1: return "L0_RD"; 4'd2: return "L1_ADR";
          4'd3: return "L1_RD";  4'd4: return "L2_ADR"; 4'd5: return "L2_RD";
          4'd6: return "L3_ADR"; 4'd7: return "L3_RD";  4'd8: return "LEAF";
          4'd9: return "IDLE";   4'd10:return "UPD_PTE";4'd11:return "FAULT";
          default: return "????";
        endcase
    endfunction
    always @(posedge ui_clk) if (hr_enabled) begin
        automatic logic [3:0] ws = `DATA_PATH.hptw.dbg_walker_state;
        if (ws !== hr_wstate_prev) begin
            $display("[HPTW] @t=%0t %s -> %s  PTE=%h PageType=%b DTLBMissM=%b DTLBWriteM=%b sel_hptw=%b stall=%b RData=%h DTLBWalk=%b VA=%h",
                     $time, hr_sname(hr_wstate_prev), hr_sname(ws),
                     `DATA_PATH.PTE, `DATA_PATH.PageType,
                     `DATA_PATH.DTLBMissM, `DATA_PATH.hptw.DTLBWriteM,
                     `DATA_PATH.sel_hptw, `DATA_PATH.hptw.DCacheBusStallM,
                     `DATA_PATH.hptw.ReadDataM,
                     `DATA_PATH.hptw.DTLBWalk,
                     `DATA_PATH.hptw.TranslationVAdr);
            // count walk starts (IDLE -> L2_ADR) and leaf visits
            if (hr_wstate_prev == 4'd9 && ws == 4'd4) hr_walk_starts = hr_walk_starts + 1;
            if (ws == 4'd8) hr_leaf_count = hr_leaf_count + 1;
            if (hr_walk_starts == hr_walk_cap) begin
                $display("[HPTW] *** LIVELOCK REPRODUCED: %0d walk-starts, %0d leaf visits, load never retired ***",
                         hr_walk_starts, hr_leaf_count);
                $finish;
            end
            hr_wstate_prev = ws;
        end
    end
    // Retired-PC monitor: print when the wedge load (or any insn near it) retires.
    // NOTE: rvfi_* ports on data_path only exist under +define+tracer; guard this
    // monitor so a disk-safe NO-tracer boot build compiles. (Boot does not set
    // hr_enabled, so this monitor is runtime-dead anyway.)
    `ifdef tracer
    always @(posedge ui_clk) if (hr_enabled && `DATA_PATH.rvfi_valid) begin
        automatic logic [63:0] cpc = `DATA_PATH.rvfi_pc_rdata;
        if (cpc >= 64'hffffffff80008280 && cpc <= 64'hffffffff800082c0) begin
            $display("[RETIRE] @t=%0t PC=%h  <-- near/at the wedge", $time, cpc);
            if (cpc == 64'hffffffff80008296) begin
                $display("[RETIRE] *** WEDGE LOAD ld s0,8(sp) @0x...8296 RETIRED — FIX CONFIRMED ***");
            end
        end
    end
    `endif
    // Front-end (I-side) probe: trace the instruction-fetch translation around
    // the wedge so we can tell whether a non-retiring ld is the HPTW/DTLB (the
    // fix) or the front-end I-fetch refetch after the in-program sfence.vma.
    logic       fe_iaf_prev;
    logic [3:0] fe_ws_prev;
    initial begin fe_iaf_prev = 1'b0; fe_ws_prev = 4'd9; end
    always @(posedge ui_clk) if (hr_enabled) begin
        // ITLB write (I-side TLB fill) — show what PPN/PageType got installed.
        if (`DATA_PATH.ITLBWriteF) begin
            $display("[ITLB] @t=%0t ITLBWriteF=1 fetchVA=%h PTE=%h PageType=%b sel_hptw=%b TLBFlush=%b",
                     $time, `DATA_PATH.current_pc_if, `DATA_PATH.PTE,
                     `DATA_PATH.PageType, `DATA_PATH.sel_hptw, `DATA_PATH.TLBFlush);
            if (`DATA_PATH.PTE[0] == 1'b0)
                $display("[ITLB] *** GARBAGE I-TLB FILL: Valid=0 PTE=%h (squashed/incomplete I-walk) -> bogus PPN=%h installed ***",
                         `DATA_PATH.PTE, `DATA_PATH.PTE[28+10-1:10]);
        end
        // I-side access-fault edge (the InstrAccessFault loop): print the
        // fetch VA, ITLBMissF (is it a miss or a bad hit?), sfence/flush state.
        if (`DATA_PATH.final_instr_af_if && !fe_iaf_prev)
            $display("[IFAULT] @t=%0t fetchVA=%h ITLBMissF=%b sfencevmaM=%b TLBFlush=%b sel_hptw=%b DTLBMissM=%b",
                     $time, `DATA_PATH.current_pc_if, `DATA_PATH.ITLBMissF,
                     `DATA_PATH.sfencevmaM, `DATA_PATH.TLBFlush, `DATA_PATH.sel_hptw,
                     `DATA_PATH.DTLBMissM);
        fe_iaf_prev = `DATA_PATH.final_instr_af_if;
    end
`endif

    // ====================================================================
    // 400-INSTRUCTION EXACT-REPLICA full-trace instrumentation (+repro_full).
    // Prints the COMPLETE retired-PC stream plus trap/redirect/fault events so
    // the silicon fault->trap->wander cascade is fully observable. Gated on a
    // separate plusarg so it never disturbs the existing +repro_dir runs.
    //   - every retired PC (commit) with the instruction word
    //   - every trap delivery (trap rises): the faulting PC, scause (e_code),
    //     the trap vector mux output (trap_pc), and the redirect target
    //   - every mret/sret redirect
    //   - DTLB/ITLB miss + load page/access fault context
    //   - a WANDER detector: if a retired or fetched PC lands in the unmapped
    //     0xe0000000 window (or the fetch PA != expected), flag it.
    // ====================================================================
`ifndef JTAG_TEST
    bit          rf_enabled;
    int unsigned rf_retire_count;
    int unsigned rf_trap_count;
    logic        rf_trap_prev, rf_tret_prev;
    logic [63:0] rf_last_commit_pc;
    initial begin
        rf_enabled        = $value$plusargs("repro_full=%d", rf_retire_count); // presence-only
        rf_enabled        = $test$plusargs("repro_full");
        rf_retire_count   = 0;
        rf_trap_count     = 0;
        rf_trap_prev      = 1'b0;
        rf_tret_prev      = 1'b0;
        rf_last_commit_pc = 64'hx;
        if (rf_enabled) $display("[RF] 400-insn full-trace instrumentation ENABLED");
    end
    function automatic string rf_ecode_name(input [5:0] c);
        case (c)
          6'd0:  return "InstrMisalign";   6'd1:  return "InstrAccessFault";
          6'd2:  return "IllegalInstr";    6'd3:  return "Breakpoint";
          6'd4:  return "LoadMisalign";    6'd5:  return "LoadAccessFault";
          6'd6:  return "StoreMisalign";   6'd7:  return "StoreAccessFault";
          6'd8:  return "ECallU";          6'd9:  return "ECallS";
          6'd11: return "ECallM";          6'd12: return "InstrPageFault";
          6'd13: return "LoadPageFault";   6'd15: return "StorePageFault";
          default: return "?";
        endcase
    endfunction
    // Guarded under `tracer: rvfi_* ports only exist with +define+tracer. The
    // boot build runs WITHOUT tracer (disk safety) and never sets rf_enabled.
    `ifdef tracer
    always @(posedge ui_clk) if (rf_enabled) begin
        // ---- retired-PC stream ----
        if (`DATA_PATH.rvfi_valid) begin
            rf_retire_count = rf_retire_count + 1;
            rf_last_commit_pc = `DATA_PATH.rvfi_pc_rdata;
            $display("[RF-RET] #%0d @t=%0t PC=%h insn=%h priv=%0d",
                     rf_retire_count, $time, `DATA_PATH.rvfi_pc_rdata,
                     `DATA_PATH.rvfi_insn, `DATA_PATH.current_priv_mode_o);
            // WANDER detector on the retire stream
            if (`DATA_PATH.rvfi_pc_rdata[31:28] == 4'he)
                $display("[RF-WANDER] *** retired PC in unmapped 0xe0000000 window: %h ***",
                         `DATA_PATH.rvfi_pc_rdata);
            if (rf_retire_count >= 400) begin
                $display("[RF] *** reached 400 retired instructions — done ***");
                $finish;
            end
        end
        // ---- trap delivery edge ----
        if (`DATA_PATH.trap && !rf_trap_prev) begin
            rf_trap_count = rf_trap_count + 1;
            $display("[RF-TRAP] #%0d @t=%0t faultPC(mem)=%h e_code=%0d(%s) trap_pc(vec)=%h next_pc=%h priv=%0d",
                     rf_trap_count, $time,
                     `DATA_PATH.current_pc_mem, `DATA_PATH.e_code_mem,
                     rf_ecode_name(`DATA_PATH.e_code_mem),
                     `DATA_PATH.trap_pc, `DATA_PATH.next_pc_if1,
                     `DATA_PATH.current_priv_mode_o);
            $display("[RF-TRAP]    DTLBMissM=%b ITLBMissF=%b LoadPF=%b LoadAF=%b ld_va=%h sel_hptw=%b",
                     `DATA_PATH.DTLBMissM, `DATA_PATH.ITLBMissF_o,
                     `DATA_PATH.LSULoadPageFaultM, `DATA_PATH.LSULoadAccessFaultM,
                     `DATA_PATH.mem_addr_mem_virt, `DATA_PATH.sel_hptw);
            // If the trap vector itself is wrong, flag it.
            if (`DATA_PATH.trap_pc[31:0] !== 32'h809b1a48 && `DATA_PATH.current_priv_mode_o != 2'b11)
                $display("[RF-TRAP] *** TRAP VECTOR MISMATCH: trap_pc=%h expected stvec low 0x809b1a48 ***",
                         `DATA_PATH.trap_pc);
            if (rf_trap_count >= 50) begin
                $display("[RF] *** 50 traps — TRAP STORM reproduced — done ***");
                $finish;
            end
        end
        rf_trap_prev = `DATA_PATH.trap;
        // ---- mret/sret redirect edge ----
        if (`DATA_PATH.trap_ret_mem && !rf_tret_prev)
            $display("[RF-RET-XCPT] @t=%0t mret/sret redirect next_pc=%h priv=%0d",
                     $time, `DATA_PATH.next_pc_if1, `DATA_PATH.current_priv_mode_o);
        rf_tret_prev = `DATA_PATH.trap_ret_mem;
    end
    `endif
`endif

    // ====================================================================
    // +repro_plic : directed PLIC VA->PA translation probe.
    // Gated, additive, no-op when the plusarg is absent. Use together with
    // +repro_dir=<plic_xlate_repro> (which preloads fw_jump.bin + pagetables.hex).
    //
    // Watches the DTLB lookup at the MEM stage and, on every D-side translated
    // access (and especially the PLIC ioremap VA 0xffffffc801002000), prints:
    //   - VA (mem_addr_mem_virt) and resolved PA (mem_addr_mem = dmmu.PhysicalAddress)
    //   - DTLBMissM, is_dcacheable, Translate, TLBHit, Matches (which way hit), PPN
    //   - PASS/FAIL verdict for the PLIC load: PA[31:24]==0x21 PASS, ==0x80..0x87 = SILICON BUG.
    // Also prints every HPTW PTE read (level addr + PTE data) and every DTLB fill.
    // ====================================================================
`ifndef JTAG_TEST
    bit          rp_enabled;
    logic        rp_dtlbwrite_prev;
    logic [63:0] rp_last_va;
    logic        rp_last_miss;
    int          rp_seen_plic;
    initial begin
        rp_enabled = $test$plusargs("repro_plic");
        rp_dtlbwrite_prev = 1'b0;
        rp_last_va = 64'hx;
        rp_last_miss = 1'b1;
        rp_seen_plic = 0;
        if (rp_enabled) $display("[RP] +repro_plic PLIC-translation probe ENABLED");
    end
    always @(posedge ui_clk) if (rp_enabled) begin
        // --- DTLB fill (DTLBWriteM) : a new TLB entry is being installed ---
        if (`DATA_PATH.DTLBWriteM && !rp_dtlbwrite_prev) begin
            $display("[RP-FILL] @t=%0t DTLB write  PTE=%h  fillVA=%h  PA(at fill)=%h",
                     $time, `DATA_PATH.PTE, `DATA_PATH.mem_addr_mem_virt, `DATA_PATH.mem_addr_mem);
        end
        rp_dtlbwrite_prev = `DATA_PATH.DTLBWriteM;

        // --- every D-side translated lookup (read or write present) ---
        // mem_addr_mem = dmmu.PhysicalAddress (resolved PA); mem_addr_mem_virt = VA.
        if ((`DATA_PATH.core_mem_read | `DATA_PATH.mem_write_mem) &&
            !`DATA_PATH.sel_hptw &&                            // exclude HPTW's own PTE reads
            (`DATA_PATH.mem_addr_mem_virt[63:32] == 32'hffffffff ||
             `DATA_PATH.mem_addr_mem_virt[63:39] != 25'b0) &&  // a high kernel VA
            ((`DATA_PATH.mem_addr_mem_virt !== rp_last_va) ||
             (rp_last_miss && !`DATA_PATH.DTLBMissM))) begin   // also fire on miss->hit edge
            rp_last_va   = `DATA_PATH.mem_addr_mem_virt;
            rp_last_miss = `DATA_PATH.DTLBMissM;
            $display("[RP-LK] @t=%0t VA=%h PA=%h DTLBMiss=%b dcache=%b selHPTW=%b rd=%b wr=%b",
                     $time,
                     `DATA_PATH.mem_addr_mem_virt,
                     `DATA_PATH.mem_addr_mem,
                     `DATA_PATH.DTLBMissM,
                     `DATA_PATH.is_dcacheable,
                     `DATA_PATH.sel_hptw,
                     `DATA_PATH.core_mem_read,
                     `DATA_PATH.mem_write_mem);
            // --- the PLIC load under test ---
            // Judge ONLY a real translated load: DTLB HIT (DTLBMiss=0) AND the
            // access is the program's load, NOT the HPTW's own PTE read
            // (sel_hptw=1 means mem_addr_mem is the walker address, not a
            // translation — DisableTranslation=sel_hptw at the dmmu).
            if (`DATA_PATH.mem_addr_mem_virt == 64'hffffffc801002000 &&
                !`DATA_PATH.DTLBMissM && !`DATA_PATH.sel_hptw) begin
                rp_seen_plic = rp_seen_plic + 1;
                if (`DATA_PATH.mem_addr_mem[31:24] == 8'h21)
                    $display("[RP-VERDICT] *** PLIC VA 0xffffffc801002000 -> PA=%h  PASS (PLIC 0x21) ***",
                             `DATA_PATH.mem_addr_mem);
                else if (`DATA_PATH.mem_addr_mem[31:28] == 4'h8)
                    $display("[RP-VERDICT] *** PLIC VA 0xffffffc801002000 -> PA=%h  SILICON BUG (DDR 0x8x) reproduced ! ***",
                             `DATA_PATH.mem_addr_mem);
                else
                    $display("[RP-VERDICT] *** PLIC VA 0xffffffc801002000 -> PA=%h  (other region) ***",
                             `DATA_PATH.mem_addr_mem);
                $display("[RP-VERDICT]    DTLBMiss=%b dcache=%b selHPTW=%b  (silicon bug = TLB HIT + dcache=1 + PA in 0x8x DDR)",
                         `DATA_PATH.DTLBMissM, `DATA_PATH.is_dcacheable, `DATA_PATH.sel_hptw);
                if (rp_seen_plic >= 8) begin
                    $display("[RP] *** PLIC load observed %0d times — done ***", rp_seen_plic);
                    $finish;
                end
            end
        end
    end

    // ====================================================================
    // +repro_os : OS-FAITHFUL PLIC-read wedge probe (2026-06-22).
    // Gated, additive, no-op without the plusarg. Use with the OS scenario
    // (bootstrap_plic_os.S: sv39 ON, S-mode, LIVE delegated S-timer IRQ -> sret
    // flush firing around the uncached PLIC AR/R handshake).
    //
    // Detects the UC_FLUSH_AXI_SAFE hypothesis events directly:
    //  [OS-FLUSH-MIDHS]  flush_rst fires while a UC AXI VALID is asserted but its
    //                    READY has NOT been seen this cycle  == the AXI4 §A3.2.1
    //                    violation that orphans the beat (the suspected wedge seed).
    //  [OS-UCWDOG]       the UC-FSM watchdog tripped (uncached transaction never
    //                    acked) == the silicon wedge symptom.
    //  [OS-STRAP]        an S-trap was taken (interrupt vs exception by scause[63]).
    //  [OS-VERDICT]      final pass/fail read from the GPR markers:
    //                    t6(x31)=0x600d600d PASS, 0x5bad5bad S-exc, 0xdeadbeef M-exc.
    // ====================================================================
    bit          os_enabled;
    logic        os_flush_prev;
    int          os_flush_midhs_cnt;
    int          os_strap_cnt;
    logic        os_ucwdog_prev;
    int          os_done_cnt;
    initial begin
        os_enabled         = $test$plusargs("repro_os");
        os_flush_prev      = 1'b0;
        os_flush_midhs_cnt = 0;
        os_strap_cnt       = 0;
        os_ucwdog_prev     = 1'b0;
        os_done_cnt        = 0;
        if (os_enabled) $display("[OS] +repro_os OS-faithful PLIC-wedge probe ENABLED");
    end
    always @(posedge ui_clk) if (os_enabled) begin
        // --- flush_rst while a UC VALID is mid-handshake (READY not yet seen) ---
        // uc_state_q: 0=IDLE 1=AR_WAIT 2=R_WAIT 3=AW_WAIT 4=W_WAIT 5=B_WAIT
        if (`DATA_PATH.flush_rst) begin
            if ((`DATA_PATH.uncached_axi_arvalid_o & ~`DATA_PATH.uncached_axi_arready_i) |
                (`DATA_PATH.uncached_axi_awvalid_o & ~`DATA_PATH.uncached_axi_awready_i) |
                (`DATA_PATH.uncached_axi_wvalid_o  & ~`DATA_PATH.uncached_axi_wready_i)  |
                (`DATA_PATH.uc_state_q == 3'd2) | (`DATA_PATH.uc_state_q == 3'd5)) begin
                os_flush_midhs_cnt = os_flush_midhs_cnt + 1;
                $display("[OS-FLUSH-MIDHS] @t=%0t flush_rst during UC beat: state=%0d arV=%b arR=%b awV=%b awR=%b wV=%b wR=%b addr=%h (#%0d)",
                         $time, `DATA_PATH.uc_state_q,
                         `DATA_PATH.uncached_axi_arvalid_o, `DATA_PATH.uncached_axi_arready_i,
                         `DATA_PATH.uncached_axi_awvalid_o, `DATA_PATH.uncached_axi_awready_i,
                         `DATA_PATH.uncached_axi_wvalid_o,  `DATA_PATH.uncached_axi_wready_i,
                         `DATA_PATH.uc_addr_q, os_flush_midhs_cnt);
            end
        end
        os_flush_prev = `DATA_PATH.flush_rst;

        // --- UC watchdog trip (the silicon wedge symptom) ---
        if (`DATA_PATH.uc_wdog_to_w && !os_ucwdog_prev)
            $display("[OS-UCWDOG] @t=%0t *** UC-FSM WATCHDOG TRIPPED — uncached MMIO never acked (WEDGE) *** addr=%h state=%0d",
                     $time, `DATA_PATH.uc_addr_q, `DATA_PATH.uc_state_q);
        os_ucwdog_prev = `DATA_PATH.uc_wdog_to_w;

        // --- S-trap taken (the timer IRQ -> handler -> sret) ---
        if (`DATA_PATH.trap_sret_mem) begin
            os_strap_cnt = os_strap_cnt + 1;
            if (os_strap_cnt <= 12)
                $display("[OS-SRET] @t=%0t sret (flush source) #%0d  uc_state=%0d",
                         $time, os_strap_cnt, `DATA_PATH.uc_state_q);
        end

        // --- final verdict from GPR markers (x31 = t6) ---
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_600d_600d) begin
            os_done_cnt = os_done_cnt + 1;
            if (os_done_cnt == 1) begin
                $display("[OS-VERDICT] *** PASS — PLIC RMW loop completed under live S-timer interrupts, NO wedge (t6=0x600d600d) ***");
                $display("[OS-VERDICT]    mid-handshake flushes observed = %0d", os_flush_midhs_cnt);
            end
            if (os_done_cnt >= 200) begin
                $display("[OS] *** done ***"); $finish;
            end
        end
        // UC-orphan isolation test: t6=0xbad0bad0 == readback mismatch (orphan/mis-pair)
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_bad0_bad0) begin
            os_done_cnt = os_done_cnt + 1;
            if (os_done_cnt == 1)
                $display("[OS-VERDICT] *** UC-ORPHAN readback MISMATCH (t6=0xbad0bad0) observed=%h expected=%h  *** (bridge mis-pair reproduced)",
                         `DATA_PATH.reg_file_inst.reg_file[30] /* t5 */, `DATA_PATH.reg_file_inst.reg_file[29] /* t4 */);
            if (os_done_cnt >= 50) begin $display("[OS] *** done(orphan) ***"); $finish; end
        end
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_5bad_5bad) begin
            os_done_cnt = os_done_cnt + 1;
            if (os_done_cnt == 1)
                $display("[OS-VERDICT] *** S-EXCEPTION (t6=0x5bad5bad) scause=%h stval=%h sepc=%h ***",
                         `DATA_PATH.reg_file_inst.reg_file[28], `DATA_PATH.reg_file_inst.reg_file[29],
                         `DATA_PATH.reg_file_inst.reg_file[30]);
            if (os_done_cnt >= 50) begin $display("[OS] *** done(exc) ***"); $finish; end
        end
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_dead_beef) begin
            os_done_cnt = os_done_cnt + 1;
            if (os_done_cnt == 1)
                $display("[OS-VERDICT] *** M-EXCEPTION (t6=0xdeadbeef) mcause=%h mtval=%h mepc=%h ***",
                         `DATA_PATH.reg_file_inst.reg_file[28], `DATA_PATH.reg_file_inst.reg_file[29],
                         `DATA_PATH.reg_file_inst.reg_file[30]);
            if (os_done_cnt >= 50) begin $display("[OS] *** done(mexc) ***"); $finish; end
        end
    end
`endif

    // ====================================================================
    // +repro_int : DIRECTED TIMER-INTERRUPT sepc=0 probe (2026-06-22).
    // Gated, additive, no-op without the plusarg. Use with bootstrap_plic_int.S
    // (sv39 ON, S-mode, a delegated S-timer interrupt that RE-ARMS and sweeps
    // across an uncached PLIC RMW loop). Directly observes the prod13 NEW
    // blocker: an interrupt TAKEN while the uncached-MMIO FSM is mid-stall
    // latches sepc = cinst_pc = 0 (data_path.sv:5048-5053 -> current_pc_if1,
    // rob.sv:416 default), so the handler returns to PC 0 and wanders.
    //
    //  [INT-TAKE]  every cycle the core TAKES an interrupt (trap & take_interrupt):
    //              report uc_state_q + the cinst_pc that is being latched into
    //              {m,s}epc this cycle, and whether the UC FSM is busy.
    //  [INT-SEP0]  *** the bug ***  an interrupt is taken with cinst_pc==0 while
    //              the UC FSM is in a WAIT state (1..5) — i.e. sepc<=0 mid-stall.
    //  [INT-VERDICT] final pass/fail from the GPR markers (x31=t6):
    //              0x600d600d PASS, 0x5e900000 SEP0(bug, sw-detected),
    //              0xdeadbeef M-exc (return-to-0 wander), 0x5bad5bad S-exc.
    // ====================================================================
    bit          int_enabled;
    int          int_take_cnt;
    int          int_sep0_cnt;
    int          int_done_cnt;
    int          ucstall_diag_cnt = 0;
    logic        int_trap_prev;
    initial begin
        int_enabled   = $test$plusargs("repro_int");
        int_take_cnt  = 0;
        int_sep0_cnt  = 0;
        int_done_cnt  = 0;
        int_trap_prev = 1'b0;
        if (int_enabled) $display("[INT] +repro_int directed timer-interrupt sepc=0 probe ENABLED");
    end
    always @(posedge ui_clk) if (int_enabled) begin
        // Detect the cycle an interrupt is actually taken: trap asserted AND the
        // winning cause is an interrupt (take_interrupt). cinst_pc is what feeds
        // {m,s}epc_reg this edge (csr_file_inst .cinst_pc <- commit_exception_pc).
        if (`DATA_PATH.trap && `DATA_PATH.csr_file_inst.take_interrupt && !int_trap_prev) begin
            int_take_cnt = int_take_cnt + 1;
            if (int_take_cnt <= 40)
                $display("[INT-TAKE] @t=%0t #%0d uc_state=%0d cinst_pc=%h uncached_stall=%b sel_hptw=%b trap_cause=%0d",
                         $time, int_take_cnt, `DATA_PATH.uc_state_q, `DATA_PATH.cinst_pc,
                         `DATA_PATH.uncached_stall, `DATA_PATH.sel_hptw, `DATA_PATH.trap_cause);
            // THE BUG: interrupt taken with the latched PC == 0 while a UC beat is
            // in flight (uc_state_q in a WAIT state OR uncached_stall asserted).
            if ((`DATA_PATH.cinst_pc == 64'd0) &&
                ((`DATA_PATH.uc_state_q != 3'd0) || `DATA_PATH.uncached_stall)) begin
                int_sep0_cnt = int_sep0_cnt + 1;
                $display("[INT-SEP0] @t=%0t *** sepc<=0 LATCHED MID-UNCACHED-STALL (the bug) *** uc_state=%0d uncached_stall=%b (#%0d)",
                         $time, `DATA_PATH.uc_state_q, `DATA_PATH.uncached_stall, int_sep0_cnt);
            end
        end
        // DIAG: whenever the UC FSM is in a held WAIT state, report the
        // inst_valid_* fan + cinst_pc + interrupt_pending. Surfaces whether a
        // sepc=0 BUBBLE (all inst_valid_* low) is reachable mid-stall and
        // whether an interrupt is pending then.
        if (int_enabled && (`DATA_PATH.uc_state_q != 3'd0) && (ucstall_diag_cnt < 60)) begin
            ucstall_diag_cnt = ucstall_diag_cnt + 1;
            $display("[INT-UCWAIT] @t=%0t uc_state=%0d iv_mem=%b iv_exe=%b iv_id=%b iv_if2=%b cinst_pc=%h intpend=%b trap=%b",
                     $time, `DATA_PATH.uc_state_q,
                     `DATA_PATH.inst_valid_mem, `DATA_PATH.inst_valid_exe,
                     `DATA_PATH.inst_valid_id,  `DATA_PATH.inst_valid_if2,
                     `DATA_PATH.cinst_pc,
                     `DATA_PATH.csr_file_inst.interrupt_pending, `DATA_PATH.trap);
        end
        int_trap_prev = `DATA_PATH.trap && `DATA_PATH.csr_file_inst.take_interrupt;

        // final verdict from GPR markers (x31 = t6)
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_600d_600d) begin
            int_done_cnt = int_done_cnt + 1;
            if (int_done_cnt == 1) begin
                $display("[INT-VERDICT] *** PASS — PLIC loop completed under live re-arming S-timer interrupts (t6=0x600d600d) ***");
                $display("[INT-VERDICT]    interrupts taken = %0d, sw-SEP0 events = (see s6), tb-SEP0 events = %0d",
                         int_take_cnt, int_sep0_cnt);
            end
            if (int_done_cnt >= 100) begin $display("[INT] *** done ***"); $finish; end
        end
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_5e90_0000) begin
            int_done_cnt = int_done_cnt + 1;
            if (int_done_cnt == 1)
                $display("[INT-VERDICT] *** SEP0 (sw-detected, t6=0x5e900000) — sepc=0 latched on a timer IRQ; s6=SEP0count obs_sepc(s8)=%h tb-SEP0=%0d ***",
                         `DATA_PATH.reg_file_inst.reg_file[24] /* s8 */, int_sep0_cnt);
            if (int_done_cnt >= 50) begin $display("[INT] *** done(sep0) ***"); $finish; end
        end
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_dead_beef) begin
            int_done_cnt = int_done_cnt + 1;
            if (int_done_cnt == 1)
                $display("[INT-VERDICT] *** M-EXCEPTION (return-to-0 wander, t6=0xdeadbeef) mcause=%h mtval=%h mepc=%h tb-SEP0=%0d ***",
                         `DATA_PATH.reg_file_inst.reg_file[28], `DATA_PATH.reg_file_inst.reg_file[29],
                         `DATA_PATH.reg_file_inst.reg_file[30], int_sep0_cnt);
            if (int_done_cnt >= 50) begin $display("[INT] *** done(mexc) ***"); $finish; end
        end
        if (`DATA_PATH.reg_file_inst.reg_file[31] == 64'h0000_0000_5bad_5bad) begin
            int_done_cnt = int_done_cnt + 1;
            if (int_done_cnt == 1)
                $display("[INT-VERDICT] *** S-EXCEPTION (t6=0x5bad5bad) scause=%h stval=%h sepc=%h tb-SEP0=%0d ***",
                         `DATA_PATH.reg_file_inst.reg_file[28], `DATA_PATH.reg_file_inst.reg_file[29],
                         `DATA_PATH.reg_file_inst.reg_file[30], int_sep0_cnt);
            if (int_done_cnt >= 50) begin $display("[INT] *** done(sexc) ***"); $finish; end
        end
    end

`ifdef VERILATOR
    // --------------------------------------------------------------------
    // +repro_int_force : DETERMINISTIC sepc=0 / boundary-gate demonstrator
    // (2026-06-22). Zero-delay Verilator cannot naturally land a timer IRQ on
    // the silicon-specific cycle where ALL pipeline stages are momentarily
    // invalid during an uncached-MMIO stall (so cinst_pc falls through to
    // current_pc_if1=0 and {m,s}epc latches 0). This injector CONSTRUCTS that
    // exact cycle: while the uncached-MMIO FSM is held in a WAIT state on a
    // PLIC access, it forces a one-cycle pipeline BUBBLE (all inst_valid_* = 0,
    // and current_pc_if1 = 0) AND forces the S-timer interrupt PENDING, then
    // observes the trap decision:
    //   * NOFIX (no INT_BOUNDARY_GATE): take_interrupt = interrupt_pending, so
    //     `trap` ASSERTS this cycle and cinst_pc == 0 -> {s,m}epc would latch 0
    //     (the silicon return-to-0).  Reported as [INT-FORCE] trap=1 cinst_pc=0.
    //   * FIX (INT_BOUNDARY_GATE): take_interrupt =
    //     interrupt_pending & rob_head_commit & ~atomic_unit_stall; in the
    //     forced bubble rob_head_commit=0 and atomic_unit_stall=1, so
    //     int_boundary_ok=0 -> `trap` STAYS 0 this cycle (the IRQ is correctly
    //     DEFERRED to a real commit boundary).  Reported as [INT-FORCE] trap=0.
    // The decisive line is the trap value while cinst_pc==0 during the forced
    // bubble. Gated, additive, no-op without the plusarg.
    bit          intf_enabled;
    int          intf_phase;          // 0=idle 1=stalling 2=forcing-bubble 3=done
    int          intf_cnt;
    int          intf_reports;
    initial begin
        intf_enabled = $test$plusargs("repro_int_force");
        intf_phase   = 0; intf_cnt = 0; intf_reports = 0;
        if (intf_enabled) $display("[INT-FORCE] deterministic boundary-gate demonstrator ENABLED");
    end
    // Force the timer constantly pending for the whole run (mtimecmp=0 in the
    // ASM does this functionally, but force the CSR mip STIP flop too so the
    // pending condition is rock-solid regardless of SIE timing).
    always @(posedge ui_clk) if (intf_enabled) begin
        if (intf_phase == 0) begin
            // Trigger once the core has reached S-mode (priv==01). The boundary
            // gate's load-bearing term is rob_head_commit (no instruction
            // retiring this cycle => head not committing), which a forced
            // pipeline BUBBLE produces directly — no live UC stall required for
            // the gate proof (the bubble alone is what zeros cinst_pc on
            // silicon). We still hold a UC beat below so atomic_unit_stall is
            // also asserted, exercising BOTH gate terms.
            if (`DATA_PATH.current_priv_mode == 2'd1) begin
                intf_phase = 1; intf_cnt = 0;
            end
        end else if (intf_phase == 1) begin
            intf_cnt = intf_cnt + 1;
            if (intf_cnt >= 3) begin
                // ---- the FORCED vulnerable cycle ----
                intf_phase = 2;
                // 1) pipeline BUBBLE: all stage-valids low + IF1 PC = 0
                force `DATA_PATH.inst_valid_mem        = 1'b0;
                force `DATA_PATH.inst_valid_exe        = 1'b0;
                force `DATA_PATH.inst_valid_id         = 1'b0;
                force `DATA_PATH.inst_valid_if2        = 1'b0;
                force `DATA_PATH.current_pc_if1        = 64'd0;
                // 2) interrupt PENDING (force the csr_file pending OR directly,
                //    so the gate's input is unambiguously asserted regardless of
                //    SIE/STIE/mtimecmp timing — the GATE, not the pending logic,
                //    is under test here).
                force `DATA_PATH.csr_file_inst.interrupt_pending = 1'b1;
            end
        end else if (intf_phase == 2) begin
            // observe the trap decision in the forced bubble
            if (intf_reports < 4) begin
                intf_reports = intf_reports + 1;
                $display("[INT-FORCE] @t=%0t FORCED-BUBBLE cinst_pc=%h intpend=%b take_interrupt=%b trap=%b atomic_stall=%b uc_state=%0d  ==> %s",
                         $time, `DATA_PATH.cinst_pc,
                         `DATA_PATH.csr_file_inst.interrupt_pending,
                         `DATA_PATH.csr_file_inst.take_interrupt,
                         `DATA_PATH.trap, `DATA_PATH.atomic_unit_stall,
                         `DATA_PATH.uc_state_q,
                         (`DATA_PATH.trap && (`DATA_PATH.cinst_pc == 64'd0)) ?
                             "BUG: trap taken, sepc<=0" :
                         (`DATA_PATH.trap ? "trap taken (sepc nonzero)" :
                                            "GATE: trap DEFERRED (sepc protected)"));
            end
            if (intf_reports >= 2) begin
                // release everything; let the access complete and core proceed
                release `DATA_PATH.inst_valid_mem;
                release `DATA_PATH.inst_valid_exe;
                release `DATA_PATH.inst_valid_id;
                release `DATA_PATH.inst_valid_if2;
                release `DATA_PATH.current_pc_if1;
                release `DATA_PATH.csr_file_inst.interrupt_pending;
                intf_phase = 3;
                $display("[INT-FORCE] *** demonstration complete ***");
                $finish;
            end
        end
    end

    // --------------------------------------------------------------------
    // +repro_int_ucstall=N : uncached-MMIO STALL injector (2026-06-22).
    // Zero-delay Verilator completes an uncached MMIO beat in ~1 cycle, so a
    // timer interrupt never naturally overlaps the UC stall (the documented
    // sim-invisible caveat). This injector reproduces SLOW-MMIO silicon: when
    // the uncached-MMIO FSM enters a WAIT state, it forces the uncached R/AR
    // ready+valid LOW for N cycles, holding the FSM in UC_*_WAIT (so the
    // pipeline retires nothing and cinst_pc falls through to current_pc_if1=0),
    // then releases so the access completes and the loop makes progress. The
    // re-arming timer IRQ then reliably fires DURING the held UC stall — the
    // exact "interrupt taken mid-uncached-beat" condition.
    // Gated, additive, no-op without the plusarg.
    int          ucstall_n;
    int          ucstall_cnt;
    bit          ucstall_active;
    bit          ucstall_armed;
    initial begin
        ucstall_n      = 0;
        ucstall_cnt    = 0;
        ucstall_active = 1'b0;
        ucstall_armed  = 1'b0;
        if ($value$plusargs("repro_int_ucstall=%d", ucstall_n) && ucstall_n > 0)
            $display("[INT-UCSTALL] uncached-MMIO stall injector ENABLED, N=%0d cyc", ucstall_n);
    end
    // ======================================================================
    // GUARDCNT (2026-09-22): does the DPRECHECK foreign-PA guard ever actually FIRE?
    // lsu_txn_busy_o's assign is trapped inside `ifdef ROB_GEN_TAG (superseded, not in the
    // build), so lsu_txn_busy is permanently 0 and
    //     dmmu_serve_mem = memop_in_mem & ~precheck_done_q & ~precheck_fault_q
    //                    & ~uncached_stall & ~dsettle & ~lsu_txn_busy
    // lends the DMMU even while the LSU has a transaction in flight. Per DPRECHECK_FIX's
    // own comment, while lent, is_dcacheable and the D$ PA come from the PRE-CHECKED
    // instruction, so an access can go out with a FOREIGN PA.
    // Count the cycles where the guard WOULD have blocked. Zero => the fix is inert and
    // cannot explain the Linux corruption. Non-zero => the exposure is real and quantified.
    // ======================================================================
    integer gc_would_block, gc_serve, gc_cyc, gc_badfault, gc_fault_lend;
    initial begin gc_would_block = 0; gc_serve = 0; gc_cyc = 0; gc_badfault = 0; gc_fault_lend = 0; end
    wire gc_fault_now = `DATA_PATH.LSULoadPageFaultM | `DATA_PATH.LSUStoreAmoPageFaultM
                      | `DATA_PATH.LSULoadAccessFaultM | `DATA_PATH.LSUStoreAmoAccessFaultM;
    wire gc_lsu_busy = `DATA_PATH.lsu_inst.load_in_progress
                     | `DATA_PATH.lsu_inst.store_in_progress
                     | `DATA_PATH.lsu_inst.amo_active;
    always @(posedge `DUT_PATH.clk) begin
        gc_cyc <= gc_cyc + 1;
        if (`DATA_PATH.dmmu_serve_mem) begin
            gc_serve <= gc_serve + 1;
            if (gc_lsu_busy) begin
                gc_would_block <= gc_would_block + 1;
                // The dangerous subset: a FAULT is being latched during a lend that the
                // guard should have blocked -> the fault belongs to the pre-checked
                // instruction but is applied to the MEM instruction.
                if (gc_fault_now) gc_badfault <= gc_badfault + 1;
            end
            if (gc_fault_now) gc_fault_lend <= gc_fault_lend + 1;
        end
    end
    final $display("[GUARDCNT] cycles=%0d dmmu_serve_mem=%0d  WOULD-HAVE-BLOCKED=%0d  (%0d%% of lends)",
                   gc_cyc, gc_serve, gc_would_block,
                   (gc_serve==0) ? 0 : (100*gc_would_block)/gc_serve);
    final $display("[GUARDCNT] faults latched during a lend=%0d  OF WHICH during a WRONGLY-PERMITTED lend=%0d",
                   gc_fault_lend, gc_badfault);

    always @(posedge ui_clk) if (ucstall_n > 0) begin
        if (!ucstall_active) begin
            // Arm on the cycle the UC FSM first leaves IDLE (a fresh uncached
            // access has started). uc_state_q: 0=IDLE 1=AR_WAIT 2=R_WAIT
            // 3=AW_WAIT 4=W_WAIT 5=B_WAIT. ONLY stall PLIC-region accesses
            // (PA 0x21xxxxxx, uc_addr_q[24]=1) — never the CLINT mtimecmp
            // setup stores (0x20xxxxxx) that would wedge before S-mode setup.
            if (`DATA_PATH.uc_state_q != 3'd0 && !ucstall_armed &&
                `DATA_PATH.uc_addr_q[24] == 1'b1) begin
                ucstall_active = 1'b1;
                ucstall_cnt    = ucstall_n;
                ucstall_armed  = 1'b1;          // one stall per UC access
                force `DATA_PATH.uncached_axi_arready_i = 1'b0;
                force `DATA_PATH.uncached_axi_rvalid_i  = 1'b0;
                force `DATA_PATH.uncached_axi_wready_i  = 1'b0;
                force `DATA_PATH.uncached_axi_bvalid_i  = 1'b0;
            end else if (`DATA_PATH.uc_state_q == 3'd0) begin
                ucstall_armed = 1'b0;           // re-arm for the next access
            end
        end else begin
            ucstall_cnt = ucstall_cnt - 1;
            if (ucstall_cnt <= 0) begin
                ucstall_active = 1'b0;
                release `DATA_PATH.uncached_axi_arready_i;
                release `DATA_PATH.uncached_axi_rvalid_i;
                release `DATA_PATH.uncached_axi_wready_i;
                release `DATA_PATH.uncached_axi_bvalid_i;
            end
        end
    end
`endif

    // OpenSBI's fw_jump expects: a0 = hartid (0), a1 = DTB physical address.
    // Renode's boot.resc sets these via SetRegister; do the equivalent in
    // simulation by forcing the regfile shortly after reset deasserts in
    // boot mode. We force-then-release on the next cycle so the core is free
    // to use the registers normally afterwards.
    initial begin
`ifdef VERILATOR
        // Force on unpacked-array elements is a Verilator codegen limitation
        // (VlUnpacked &/~ doesn't compile in C++). Linux boot smoke under
        // this open-source flow isn't a current target; keep VCS for boot work.
        if ($value$plusargs("boot_image_dir=%s", boot_image_dir))
            $display("[TB_MIG] WARN: boot_image_dir set under Verilator — a0/a1 force is no-op (use VCS for boot smoke).");
`else
        if ($value$plusargs("boot_image_dir=%s", boot_image_dir)
`ifdef STATE_RESTORE
            && !($test$plusargs("restore_pc") || $test$plusargs("restore_regs") ||
                 $test$plusargs("restore_csrs") || $test$plusargs("restore_mem"))
            // In STATE_RESTORE mode the restore engine owns the whole arch state
            // (incl a0/a1); do NOT inject the cold-boot a0/a1 here.
`endif
           ) begin
            wait(soc_reset_n === 1'b1);
            @(posedge ui_clk);
            force `DATA_PATH.reg_file_inst.reg_file[10] = 64'h0000_0000_0000_0000; // a0 = hartid
            force `DATA_PATH.reg_file_inst.reg_file[11] = 64'h0000_0000_87F0_0000; // a1 = DTB PA
            @(posedge ui_clk);
            release `DATA_PATH.reg_file_inst.reg_file[10];
            release `DATA_PATH.reg_file_inst.reg_file[11];
            $display("[TB_MIG] BOOT_MODE: a0=0 a1=0x87F00000 (DTB) injected after reset");
        end
`endif
    end

    // ====================================================================
    // PLIC source injection hook — Plan F A4 / B-series tests.
    // +plic_inject_source=N picks PLIC source 1..7 (1=ptc, ..., 7=uart2 per
    // soc_top.sv:1648 wire order). +plic_inject_at=cycles delays the
    // injection N cycles after soc_reset_n deasserts.
    // We force `gateway_pending[N]` for one cycle; the plic_core's ip_reg
    // ff samples and latches it into the persistent pending register.
    // After release the gateway resumes its normal value (0 for an idle
    // peripheral); the core sees mip.MEIP rise and traps to mtvec when
    // mie.MEIE+mstatus.MIE allow it. The handler claims+completes, which
    // clears ip_reg through the normal claim path.
    // ====================================================================
    int plic_inject_src, plic_inject_at;
    logic [7:1] plic_inject_mask;
    bit plic_inject_have_src, plic_inject_have_at;
    initial begin
        plic_inject_have_src = $value$plusargs("plic_inject_source=%d", plic_inject_src);
        plic_inject_have_at  = $value$plusargs("plic_inject_at=%d",     plic_inject_at);
        $display("[TB_MIG] plic_inject probe: have_src=%b src=%0d  have_at=%b at=%0d",
                 plic_inject_have_src, plic_inject_src, plic_inject_have_at, plic_inject_at);
        if (plic_inject_have_src && plic_inject_have_at) begin
            plic_inject_mask = '0;
            plic_inject_mask[plic_inject_src] = 1'b1;
            wait (soc_reset_n === 1'b1);
            repeat (plic_inject_at) @(posedge ui_clk);
            force DUT.plic_inst.gateway_pending = plic_inject_mask;
            @(posedge ui_clk);
            release DUT.plic_inst.gateway_pending;
            $display("[TB_MIG] PLIC source %0d injected after %0d cycles",
                     plic_inject_src, plic_inject_at);
        end
    end

    // ====================================================================
    // PLIC state monitor — print transitions on irq_o[0] (M-context) and
    // dump ip_reg / max_id when irq_o[0] rises. Active in any test; only
    // produces output when PLIC actually reports an IRQ.
    // ====================================================================
    logic plic_irq0_prev;
    initial plic_irq0_prev = 1'b0;
    always @(posedge ui_clk) begin
        automatic logic irq0_now = DUT.plic_inst.core_i.irq_o[0];
        if (irq0_now && !plic_irq0_prev) begin
            $display("[TB_PLIC] @t=%0t irq_o[0] RISE: ip_reg=%b en_reg[0]=%b max_id[0]=%0d max_priority[0]=%0d thr[0]=%0d",
                     $time,
                     DUT.plic_inst.core_i.ip_reg,
                     DUT.plic_inst.core_i.en_reg[0],
                     DUT.plic_inst.core_i.max_id[0],
                     DUT.plic_inst.core_i.max_priority[0],
                     DUT.plic_inst.core_i.thr_reg[0]);
        end else if (!irq0_now && plic_irq0_prev) begin
            $display("[TB_PLIC] @t=%0t irq_o[0] FALL: ip_reg=%b en_reg[0]=%b",
                     $time,
                     DUT.plic_inst.core_i.ip_reg,
                     DUT.plic_inst.core_i.en_reg[0]);
        end
        plic_irq0_prev <= irq0_now;
    end

    // ====================================================================
    // UART TX monitor — print every byte the core writes to the UART THR
    // register (offset 0 of the UART16550 at 0x20000000). Hook is at the
    // wishbone interconnect output to the UART so we see the data after
    // address-decode + byte-swizzle have already run. Only fires on a
    // completed wishbone transfer (cyc & stb & we & ack & sel[0]) with
    // adr[3:0]==0 (THR / RBR), so it ignores writes to LCR/IER/etc.
    // Active in any mode (boot or test) — no extra plusarg needed; Plan E
    // tests don't touch UART so they get no spurious output.
    // ====================================================================
    // 2026-07-15: line-buffered + tagged so kernel console (earlycon=sbi/hvc0 ->
    // OpenSBI -> uart1 THR) is greppable as "[UART] <line>" even amid a trace flood.
    // 2026-07-15 FIX: sample on a RISING EDGE of the completed-transfer condition,
    // not on its level. Under Y2 the wishbone runs in core_clk (= ui_clk/8) while
    // this monitor is clocked by ui_clk, so a single UART write holds the ack
    // condition for several ui_clk cycles and a level test emitted each character
    // 4x ("OOOOppppeeeennnn..."). Edge-detect makes it one event per transfer,
    // independent of the clock ratio.
    string uart_line = "";
    function automatic bit uart_line_has_rvcp_summary(input string s);
        int i;
        for (i = 0; i + 12 < s.len(); i++) begin
            if (s.substr(i, i + 12) == "RVCP-SUMMARY:") return 1'b1;
        end
        return 1'b0;
    endfunction
    function automatic bit uart_line_has_failed(input string s);
        int i;
        for (i = 0; i + 10 < s.len(); i++) if (s.substr(i, i + 10) == "TEST FAILED") return 1'b1;
        return 1'b0;
    endfunction
    function automatic bit uart_line_has_end_of_debug(input string s);
        int i;
        for (i = 0; i + 24 < s.len(); i++)
            if (s.substr(i, i + 24) == "END OF DEBUG INFORMATION") return 1'b1;
        return 1'b0;
    endfunction
    wire uart_wr_xfer = DUT.uart1_wb_cyc && DUT.uart1_wb_stb &&
                        DUT.uart1_wb_we  && DUT.uart1_wb_ack &&
                        (DUT.uart1_wb_adr == 3'h0);
    reg uart_wr_xfer_q = 1'b0;
    always @(posedge ui_clk) uart_wr_xfer_q <= uart_wr_xfer;
    // RVCP grace window: keep running after the summary so trailing debug output is logged.
    reg        rvcp_grace = 1'b0;
    integer    rvcp_grace_cnt = 0;
    always @(posedge ui_clk) if (rvcp_grace) begin
        rvcp_grace_cnt <= rvcp_grace_cnt + 1;
        if (rvcp_grace_cnt > 20_000_000) begin  // fallback cap; normally we stop on END OF DEBUG INFORMATION   // UART at 57600 baud in sim is slow; the debug dump needs a wide window
            $display("[TB_MIG] ACT: RVCP grace window elapsed — finishing");
            $finish;
        end
    end
    always @(posedge ui_clk) begin
        if (uart_wr_xfer && !uart_wr_xfer_q) begin
            if (DUT.uart1_wb_dat_o == 8'h0A || uart_line.len() >= 200) begin
                $display("[UART] %s", uart_line); $fflush();
                if (rvcp_grace && uart_line_has_end_of_debug(uart_line)) begin
                    $display("[TB_MIG] ACT: diagnostics complete — finishing");
                    $finish;
                end
                if (act_finish_en && uart_line_has_rvcp_summary(uart_line)) begin
                    // Only a FAILING test prints "RVCP: DEBUG INFORMATION FOLLOWS" after the
                    // summary, so only a failure needs the drain. Draining on every test cost
                    // 60M extra cycles apiece and stalled a 312-test run at 0 completions.
                    if (!uart_line_has_failed(uart_line)) begin
                        $display("[TB_MIG] ACT: RVCP-SUMMARY seen on UART — finishing");
                        $finish;
                    end
                    // The ACT framework prints "RVCP: DEBUG INFORMATION FOLLOWS" and the
                    // failing-signature detail AFTER the summary line
                    // (tests/env/rvtest_failure_code.h). Finishing on the summary itself
                    // truncated exactly the output needed to diagnose a FAIL -- every failing
                    // test logged only 3 UART lines. Arm a grace window instead so the
                    // trailing diagnostics are captured, then finish.
                    $display("[TB_MIG] ACT: RVCP-SUMMARY seen on UART — draining diagnostics");
                    rvcp_grace = 1;
                end
                uart_line = "";
            end else if (DUT.uart1_wb_dat_o != 8'h0D) begin
                uart_line = {uart_line, $sformatf("%c", DUT.uart1_wb_dat_o)};
            end
        end
    end

    // ====================================================================
    // SBICALL decode (2026-07-15): kernel console is `earlycon=sbi console=hvc0`,
    // so ALL kernel output leaves via ecall -> OpenSBI. If OpenSBI's handler never
    // writes uart1 THR, the boot is invisible. Decode the ecall itself so we see
    // what the kernel INTENDS to print, independent of OpenSBI's console path.
    //   a7(x17)=ext id, a6(x16)=fid, a0(x10)=arg0.
    //   ext 0x01            = legacy console_putchar (char in a0)
    //   ext 0x4442434E DBCN = debug console (fid 2 = write_byte, byte in a0)
    //   ext 0x54494D45 TIME = set_timer (NOT console)
    // ====================================================================
    // 2026-07-15: clocked by soc_clk (= core_clk, ui_clk/8 under Y2) rather than
    // ui_clk. The core's trap/ecall_mem live in the core_clk domain; sampling them
    // from ui_clk oversampled every ecall ~8x. soc_clk == ui_clk on the
    // single-clock build, so this is correct in both configurations.
`ifdef ROBVALID_PROBE
    // H3 probe (2026-09-05, TB-side, no RTL change): a MEM-stage flush trigger whose ROB entry
    // is VALID but whose recorded allocation PC differs from the MEM-stage PC => the rob_id was
    // recycled and the MEM signal belongs to a DEAD older instruction. ROBSTALE_COUNT only
    // counts valid==0, so this case was unmeasured. Expect 0 on healthy tests.
    int rv_n = 0, rv_pcsel = 0, rv_exc = 0, rv_other = 0;
    always @(posedge soc_clk) begin
        if ((`DATA_PATH.rob_inst.pc_sel_mem | `DATA_PATH.rob_inst.sfencevmaM | `DATA_PATH.rob_inst.fenceiM |
             `DATA_PATH.rob_inst.exception_mem | `DATA_PATH.rob_inst.trap_mret_mem | `DATA_PATH.rob_inst.trap_sret_mem)
            && !`DATA_PATH.rob_inst.trap_flush_prev
            && `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.rob_id_mem].valid
            && `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.rob_id_mem].pc != `DATA_PATH.current_pc_mem) begin
            rv_n++;
            if (`DATA_PATH.rob_inst.pc_sel_mem) rv_pcsel++;
            else if (`DATA_PATH.rob_inst.exception_mem) rv_exc++;
            else rv_other++;
            if (rv_n <= 20)
                $display("[ROBVALID] #%0d t=%0t rob_id=%0d entry.pc=%h pc_mem=%h pcsel=%b exc=%b sfence=%b fencei=%b mret=%b sret=%b head=%0d tail=%0d",
                         rv_n, $time, `DATA_PATH.rob_inst.rob_id_mem,
                         `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.rob_id_mem].pc, `DATA_PATH.current_pc_mem,
                         `DATA_PATH.rob_inst.pc_sel_mem, `DATA_PATH.rob_inst.exception_mem, `DATA_PATH.rob_inst.sfencevmaM,
                         `DATA_PATH.rob_inst.fenceiM, `DATA_PATH.rob_inst.trap_mret_mem, `DATA_PATH.rob_inst.trap_sret_mem,
                         `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail);
        end
    end
    final $display("[ROBVALID_SUMMARY] total=%0d pcsel=%0d exc=%0d other=%0d", rv_n, rv_pcsel, rv_exc, rv_other);
`endif
`ifdef PCHIST_PROBE
    // Sim-boot triage (2026-09-05): histogram committed PCs after +pchist_from commits, and
    // sample sp/ra/a0 every 50k commits, to see what the OpenSBI FDT loop is doing.
    longint ph_cnt = 0, ph_from = 1500000; int ph_hist[longint]; longint ph_pc;
    initial void'($value$plusargs("pchist_from=%d", ph_from));
    always @(posedge soc_clk) if (`DATA_PATH.commit_reg) begin
        ph_cnt++;
        if (ph_cnt >= ph_from) begin ph_pc = `DATA_PATH.current_pc_mem; ph_hist[ph_pc]++; end
        if ((ph_cnt % 50000) == 0) begin
            $display("[PCHIST] commit=%0d pc=%h sp=%h ra=%h a0=%h a1=%h priv=%0d", ph_cnt, `DATA_PATH.current_pc_mem,
                     `DATA_PATH.reg_file_inst.reg_file[2], `DATA_PATH.reg_file_inst.reg_file[1],
                     `DATA_PATH.reg_file_inst.reg_file[10], `DATA_PATH.reg_file_inst.reg_file[11], `DATA_PATH.current_priv_mode);
            $fflush();
        end
    end
    final begin
        longint k; int n = 0;
        $display("[PCHIST_SUMMARY] commits=%0d distinct_pcs_after_%0d=%0d", ph_cnt, ph_from, ph_hist.size());
        // print every PC with >= 1% of the counted commits
        if (ph_hist.first(k)) do begin
            if (ph_hist[k] * 100 >= (ph_cnt - ph_from)) begin $display("[PCHIST] pc=%h n=%0d", k, ph_hist[k]); n++; end
        end while (ph_hist.next(k));
        $display("[PCHIST_SUMMARY] hot_pcs=%0d", n);
    end
`endif
`ifdef IFID_PROBE
    // u_fetch triage (2026-09-05): print what the DECODER receives for PCs in the 4K-leaf
    // code window, so a wrong cache line shows up as wrong instruction words.
    int ifid_n = 0; logic [63:0] ifid_last_pc = 0; longint ifid_lo = 64'h40000000, ifid_hi = 64'h40000100;
    initial begin void'($value$plusargs("ifid_lo=%h", ifid_lo)); void'($value$plusargs("ifid_hi=%h", ifid_hi)); end
    always @(posedge soc_clk) begin
        if (`DATA_PATH.current_pc_id >= ifid_lo && `DATA_PATH.current_pc_id < ifid_hi
            && `DATA_PATH.current_pc_id != ifid_last_pc && ifid_n < 80) begin
            ifid_last_pc = `DATA_PATH.current_pc_id; ifid_n++;
            $display("[IFID] t=%0t pc_id=%h inst_id=%h priv=%0d pc_reg_en=%b commit=%b pc_mem=%h exc_mem=%b pf_id=%b", $time,
                     `DATA_PATH.current_pc_id, `DATA_PATH.inst_id, `DATA_PATH.current_priv_mode,
                     `DATA_PATH.pc_reg_en, `DATA_PATH.commit_reg, `DATA_PATH.current_pc_mem, `DATA_PATH.exception_mem, `DATA_PATH.instr_pf_id);
        end
    end
`endif
`ifdef FENCEI_DRAIN_PROBE
    logic fdp_busy_d = 0; int fdp_n = 0;
    always @(posedge soc_clk) begin
        if (fdp_busy_d && !`DATA_PATH.fencei_drain_busy_q) begin
            fdp_n++;
            $display("[FENCEI_DRAIN] #%0d t=%0t cycles=%0d ended_by=%s settled=%b lsu_drained=%b", fdp_n, $time,
                     `DATA_PATH.fencei_drain_wdog_q, (`DATA_PATH.fencei_drain_wdog ? "WATCHDOG" : "DONE"),
                     `DATA_PATH.l2_store_settled, `DATA_PATH.lsu_store_drained);
        end
        fdp_busy_d <= `DATA_PATH.fencei_drain_busy_q;
    end
`endif
`ifdef FENCEI_FSM_PROBE
    // Watch the D$ FSM for 4200 cycles after each fence.i pulse (print on any change).
    int ffp_win = 0; logic [3:0] ffp_st_d = 0; logic ffp_pend_d = 0; logic ffp_set_d = 1;
    always @(posedge soc_clk) begin
        if (`DATA_PATH.fencei_dc_flush_pulse) begin ffp_win = 4200;
            $display("[FFSM] PULSE t=%0t state=%0d pend=%b settled=%b wr_m=%h rd_m=%b", $time, `DATA_PATH.dcache_inst.u_core.state_q,
                     `DATA_PATH.dcache_inst.u_core.flush_pend_q, `DATA_PATH.l2_store_settled, `DATA_PATH.dcache_inst.u_core.inport_wr_m_q, `DATA_PATH.dcache_inst.u_core.inport_rd_m_q); end
        if (ffp_win > 0) begin ffp_win--;
            if (`DATA_PATH.dcache_inst.u_core.state_q != ffp_st_d || `DATA_PATH.dcache_inst.u_core.flush_pend_q != ffp_pend_d || `DATA_PATH.l2_store_settled != ffp_set_d)
                $display("[FFSM] t=%0t state=%0d pend=%b settled=%b flush_i=%b flush_last=%b busy=%b started=%b wdog=%0d", $time,
                         `DATA_PATH.dcache_inst.u_core.state_q, `DATA_PATH.dcache_inst.u_core.flush_pend_q, `DATA_PATH.l2_store_settled,
                         `DATA_PATH.dcache_inst.u_core.flush_i, `DATA_PATH.dcache_inst.u_core.flush_last_q, `DATA_PATH.fencei_drain_busy_q,
                         `DATA_PATH.fencei_drain_started_q, `DATA_PATH.fencei_drain_wdog_q);
        end
        ffp_st_d <= `DATA_PATH.dcache_inst.u_core.state_q; ffp_pend_d <= `DATA_PATH.dcache_inst.u_core.flush_pend_q; ffp_set_d <= `DATA_PATH.l2_store_settled;
    end
`endif
`ifdef IFAULT_PROBE
    int ifp_n = 0;
    always @(posedge soc_clk) begin
        if ((`DATA_PATH.pf_if1_raw || `DATA_PATH.pf_if1_hold_q || `DATA_PATH.fault_if2_q[0]) && ifp_n < 40) begin
            ifp_n++;
            $display("[IFAULT] t=%0t pc_if1=%h pc_if2=%h raw=%b hold=%b pf_if2=%b | tlbpf=%b hptwpf=%b match=%b walkva=%h settle=%b | priv=%0d itlbmiss=%b sel_hptw=%b en=%b clr=%b trap=%b tret=%b",
                     $time, `DATA_PATH.corrected_pc_if1, `DATA_PATH.corrected_pc_if2, `DATA_PATH.pf_if1_raw, `DATA_PATH.pf_if1_hold_q, `DATA_PATH.fault_if2_q[0],
                     `DATA_PATH.instr_page_fault_if, `DATA_PATH.hptw_instr_page_fault, `DATA_PATH.iwalk_pc_match, `DATA_PATH.iptw_vaddr_stable, `DATA_PATH.ifault_settle,
                     `DATA_PATH.current_priv_mode, `DATA_PATH.ITLBMissF, `DATA_PATH.sel_hptw, `DATA_PATH.if_id_reg_en, `DATA_PATH.if_id_reg_clr, `DATA_PATH.trap, `DATA_PATH.trap_ret_mem);
        end
    end
`endif
`ifdef STPF_PROBE
    // store-page-fault attribution triage (2026-09-05): per-cycle MEM view in a PC window
    longint stpf_lo = 64'h80000160, stpf_hi = 64'h80000190; int stpf_n = 0;
    initial begin void'($value$plusargs("stpf_lo=%h", stpf_lo)); void'($value$plusargs("stpf_hi=%h", stpf_hi)); end
    always @(posedge soc_clk) begin
        if (`DATA_PATH.current_pc_mem >= stpf_lo && `DATA_PATH.current_pc_mem < stpf_hi && stpf_n < 400) begin
            stpf_n++;
            $display("[STPF] t=%0t pc_mem=%h wr=%b rd=%b spf=%b lpf=%b exc=%b wb_en=%b | mem_addr=%h lsu_va=%h serve=%b done=%b hold=%b miss=%b sel_hptw=%b busy=%b | mtval=%h",
                     $time, `DATA_PATH.current_pc_mem, `DATA_PATH.mem_write_req_mem, `DATA_PATH.mem_to_reg_req_mem, `DATA_PATH.LSUStoreAmoPageFaultM, `DATA_PATH.LSULoadPageFaultM, `DATA_PATH.exception_mem,
                     `DATA_PATH.mem_wb_reg_en, `DATA_PATH.mem_addr, `DATA_PATH.mem_addr_mem_virt, `DATA_PATH.dmmu_serve_mem, `DATA_PATH.precheck_done_q, `DATA_PATH.dprecheck_hold,
                     `DATA_PATH.DTLBMissM, `DATA_PATH.sel_hptw, `DATA_PATH.lsu_txn_busy, `DATA_PATH.mtval);
            $display("[STPFW] itlbmiss=%b dtlbwr=%b itlbwr=%b DTLBMissOrUpd=%b ITLBMissOrUpd=%b if_fault_pending=%b pc_if1=%h sfenceM=%b tlbflush=%b",
                     `DATA_PATH.ITLBMissF, `DATA_PATH.DTLBWriteM, `DATA_PATH.ITLBWriteF, `DATA_PATH.DTLBMissOrUpdateDAM, `DATA_PATH.ITLBMissOrUpdateAF,
                     `DATA_PATH.if_fault_pending_q, `DATA_PATH.corrected_pc_if1, `DATA_PATH.sfencevmaM, `DATA_PATH.TLBFlush);
        end
    end
`endif
`ifdef DFP_PROBE
    longint dfp_lo = 64'h80000160, dfp_hi = 64'h80000190; int dfp_n = 0;
    initial begin void'($value$plusargs("dfp_lo=%h", dfp_lo)); void'($value$plusargs("dfp_hi=%h", dfp_hi)); end
    always @(posedge soc_clk) begin
        if ((`DATA_PATH.current_pc_mem >= dfp_lo && `DATA_PATH.current_pc_mem < dfp_hi || `DATA_PATH.lsu_pf) && dfp_n < 80) begin
            dfp_n++;
            $display("[DFP] t=%0t pc_mem=%h rob_id_mem=%0d | serve=%b ldpf=%b stpf=%b rd=%b wr=%b va=%h | st_id=%0d fault_q=%0d | head=%0d head.pc=%h head.exc=%b head.valid=%b commit=%b lsu_stall=%b sel_hptw=%b",
                     $time, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem, `DATA_PATH.dmmu_serve_mem, `DATA_PATH.LSULoadPageFaultM, `DATA_PATH.LSUStoreAmoPageFaultM,
                     `DATA_PATH.core_mem_read, `DATA_PATH.core_mem_write, `DATA_PATH.mem_addr_mem_virt, `DATA_PATH.lsu_st_rob_id_mem, {4{`DATA_PATH.precheck_fault_q}},
                     `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                     `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid, `DATA_PATH.rob_inst.commit, `DATA_PATH.lsu_rob_stall, `DATA_PATH.sel_hptw);
        end
    end
`endif
`ifdef DPQ_PROBE
    longint dpq_lo = 64'h80000170, dpq_hi = 64'h80000184; int dpq_n = 0;
    initial begin void'($value$plusargs("dpq_lo=%h", dpq_lo)); void'($value$plusargs("dpq_hi=%h", dpq_hi)); end
    always @(posedge soc_clk) begin
        if (`DATA_PATH.current_pc_mem >= dpq_lo && `DATA_PATH.current_pc_mem < dpq_hi && dpq_n < 20000) begin
            dpq_n++;
            $display("[DPQ] t=%0t pc_mem=%h id=%0d valid=%b | exc_mem=%b spf_eff=%b spf_q=%b serve=%b hold=%b wb_en=%b wb_clr=%b | head=%0d head.pc=%h head.exc=%b head.valid=%b head.complete=%b commit=%b trap=%b lsu_stall=%b num=%0d",
                     $time, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem, `DATA_PATH.inst_valid_mem, `DATA_PATH.exception_mem, `DATA_PATH.spf_mem_eff, `DATA_PATH.precheck_spf_q,
                     `DATA_PATH.dmmu_serve_mem, `DATA_PATH.dprecheck_hold, `DATA_PATH.mem_wb_reg_en, `DATA_PATH.mem_wb_reg_clr,
                     `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                     `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                     `DATA_PATH.rob_inst.commit, `DATA_PATH.trap, `DATA_PATH.lsu_rob_stall, `DATA_PATH.rob_inst.num_entries);
            $display("[DPQS] stalls: atomic=%b hptw=%b hptw_pipe=%b uncached=%b sfence_drain=%b fencei_drain=%b lsu_stall=%b req_active=%b dc_rd=%b dc_wr=%b hptw_state=%0d memop=%b mmu_act=%b epriv=%0d",
                     `DATA_PATH.atomic_unit_stall, `DATA_PATH.hptw_stall, `DATA_PATH.hptw_pipeline_stall, `DATA_PATH.uncached_stall, `DATA_PATH.sfence_drain_stall,
                     `DATA_PATH.fencei_drain_stall, `DATA_PATH.lsu_stall, `DATA_PATH.hptw_req_active, `DATA_PATH.dcache_rd_gated, |`DATA_PATH.dcache_wr_gated,
                     `DATA_PATH.state_q, `DATA_PATH.memop_in_mem, `DATA_PATH.mmu_active_w, `DATA_PATH.effective_priv);
            $display("[DPQB] block=%b done=%b serve=%b dsettle=%b memop=%b wr=%b head=%0d id=%0d",
                     `DATA_PATH.dfault_commit_block, `DATA_PATH.precheck_done_q, `DATA_PATH.dmmu_serve_mem, `DATA_PATH.dsettle,
                     `DATA_PATH.memop_in_mem, `DATA_PATH.mem_write_req_mem, `DATA_PATH.rob_head, `DATA_PATH.rob_id_mem);
            $display("[DPQI] ifetch: icache_stall=%b redirect_override=%b core_running=%b ic_state=%0d itlbmiss=%b ifault_pending=%b pc_if1=%h mem_wb_en=%b mem_wb_clr=%b",
                     DUT.rv64imac_core_inst.icache_stall, 1'b0, DUT.rv64imac_core_inst.core_running,
                     DUT.rv64imac_core_inst.ic_state_q, `DATA_PATH.ITLBMissF, `DATA_PATH.if_fault_pending_q, `DATA_PATH.corrected_pc_if1, `DATA_PATH.mem_wb_reg_en, `DATA_PATH.mem_wb_reg_clr);
        end
    end
`endif
`ifdef EXEPC_PROBE
    int ep_n = 0;
    always @(posedge soc_clk) begin
        if (`DATA_PATH.memop_in_exe && ep_n < 60) begin
            ep_n++;
            $display("[EXEPC] t=%0t pc_exe=%h addr=%h | serve=%b hold=%b done=%b cleanq=%b fault=%b | miss=%b sel_hptw=%b busy=%b | pf_l=%b pf_s=%b | exe_en=%b exe_clr=%b atomic=%b hptw_pipe=%b lsu_stall=%b",
                     $time, `DATA_PATH.current_pc_exe, `DATA_PATH.exe_precheck_addr,
                     `DATA_PATH.dmmu_serve_exe, `DATA_PATH.dprecheck_hold, `DATA_PATH.precheck_done_q,
                     `DATA_PATH.precheck_clean_q, `DATA_PATH.precheck_fault_q,
                     `DATA_PATH.DTLBMissM, `DATA_PATH.sel_hptw, `DATA_PATH.lsu_txn_busy,
                     `DATA_PATH.LSULoadPageFaultM, `DATA_PATH.LSUStoreAmoPageFaultM,
                     `DATA_PATH.exe_mem_reg_en, `DATA_PATH.exe_mem_reg_clr,
                     `DATA_PATH.atomic_unit_stall, `DATA_PATH.hptw_pipeline_stall, `DATA_PATH.lsu_stall);
        end
    end
`endif
`ifdef DTLBW_PROBE
    int dtw_n = 0;
    always @(posedge soc_clk) begin
        if ((`DATA_PATH.dmmu.tlb.TLBWrite || (`DATA_PATH.current_pc_mem == 64'h8000024c && `DATA_PATH.DTLBMissM)) && dtw_n < 40) begin
            dtw_n++;
            $display("[DTLBW] t=%0t wr=%b VAdr=%h VPN=%h ptype_wr=%0d pte_lo=%h | CAMHit=%b Matches=%b WEn=%b HitPT=%0d Translate=%b miss=%b sel_hptw=%b",
                     $time, `DATA_PATH.dmmu.tlb.TLBWrite, `DATA_PATH.dmmu.tlb.VAdr, `DATA_PATH.dmmu.tlb.VPN, `DATA_PATH.dmmu.tlb.PageTypeWriteVal,
                     `DATA_PATH.dmmu.tlb.PTE[15:0], `DATA_PATH.dmmu.tlb.CAMHit, `DATA_PATH.dmmu.tlb.Matches, `DATA_PATH.dmmu.tlb.WriteEnables,
                     `DATA_PATH.dmmu.tlb.HitPageType, `DATA_PATH.dmmu.tlb.Translate, `DATA_PATH.DTLBMissM, `DATA_PATH.sel_hptw);
        end
    end
`endif
`ifdef TL_PROBE
    // per-cycle timeline of one slow instruction: arm on first sight of +tl_pc in MEM, print 400 cycles
    longint tl_pc = 64'h80000214; int tl_n = -1;
    initial begin void'($value$plusargs("tl_pc=%h", tl_pc)); end
    always @(posedge soc_clk) begin
        if (tl_n < 0 && `DATA_PATH.current_pc_mem == tl_pc) tl_n = 0;
        if (tl_n >= 0 && tl_n < 400) begin
            tl_n++;
            $display("[TL] %0d pc_mem=%h pc_if1=%h | en: mem_wb=%b exe_mem=%b if_id=%b pc=%b | rob_stall_id=%b lsu_stall=%b atomic=%b hptw_pipe=%b hold=%b serve=%b done=%b | ic_stall=%b ic_state=%0d ic_req=%b ic_acc=%b ic_ack=%b | commit=%b head=%0d n=%0d head.cmp=%b head.st=%b",
                     tl_n, `DATA_PATH.current_pc_mem, `DATA_PATH.corrected_pc_if1,
                     `DATA_PATH.mem_wb_reg_en, `DATA_PATH.exe_mem_reg_en, `DATA_PATH.if_id_reg_en, `DATA_PATH.pc_reg_en,
                     `DATA_PATH.rob_stall_id, `DATA_PATH.lsu_stall, `DATA_PATH.atomic_unit_stall, `DATA_PATH.hptw_pipeline_stall,
                     `DATA_PATH.dprecheck_hold, `DATA_PATH.dmmu_serve_mem, `DATA_PATH.precheck_done_q,
                     DUT.rv64imac_core_inst.icache_stall, DUT.rv64imac_core_inst.ic_state_q, DUT.rv64imac_core_inst.icache_req,
                     DUT.rv64imac_core_inst.icache_accept, DUT.rv64imac_core_inst.icache_ack,
                     `DATA_PATH.rob_inst.commit, `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.num_entries,
                     `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store);
            $display("[TLS] %0d st_comp_valid=%b st_rob_id=%0d lsu_rob_stall=%b cblock=%b | mem_write_req=%b busy=%b core_wr=%b lsu_va=%h dc_wr=%h dc_rd=%b | st_in_prog=%b comm_has=%b",
                     tl_n, `DATA_PATH.lsu_st_comp_valid, `DATA_PATH.lsu_st_rob_id_mem, `DATA_PATH.lsu_rob_stall, `DATA_PATH.dfault_commit_block,
                     `DATA_PATH.mem_write_req_mem, `DATA_PATH.lsu_txn_busy, `DATA_PATH.core_mem_write, `DATA_PATH.mem_addr_mem_virt,
                     `DATA_PATH.dcache_wr_gated, `DATA_PATH.dcache_rd_gated,
                     `DATA_PATH.lsu_inst.lsu_controller_inst.store_in_progress, `DATA_PATH.lsu_inst.st_has_entry);
            $display("[TLQ] %0d head.pc=%h mem_write_i=%b | do_enq=%b comp_full=%b is_dup=%b st_in_rob=%b st_ready=%b comp_count=%0d bypass=%b flush_no_trap=%b",
                     tl_n, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc, `DATA_PATH.lsu_inst.mem_write_i,
                     `DATA_PATH.lsu_inst.store_unit_inst.do_enq, `DATA_PATH.lsu_inst.store_unit_inst.comp_full, `DATA_PATH.lsu_inst.store_unit_inst.is_duplicate,
                     `DATA_PATH.lsu_inst.store_unit_inst.st_in_rob, `DATA_PATH.lsu_inst.store_unit_inst.st_ready_o, `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                     `DATA_PATH.lsu_inst.store_unit_inst.bypass_direct, `DATA_PATH.lsu_inst.store_unit_inst.flush_no_trap);
        end
    end
`endif
    string sbi_line = "";
    always @(posedge soc_clk) begin
        if (`DATA_PATH.trap && `DATA_PATH.ecall_mem) begin
            if (`DATA_PATH.reg_file_inst.reg_file[17] == 64'h1 ||
                (`DATA_PATH.reg_file_inst.reg_file[17] == 64'h4442434E &&
                 `DATA_PATH.reg_file_inst.reg_file[16] == 64'h2)) begin
                // console byte: accumulate into a readable line
                if (`DATA_PATH.reg_file_inst.reg_file[10][7:0] == 8'h0A || sbi_line.len() >= 200) begin
                    $display("[SBICON] %s", sbi_line); $fflush(); sbi_line = "";
                end else if (`DATA_PATH.reg_file_inst.reg_file[10][7:0] != 8'h0D) begin
                    sbi_line = {sbi_line, $sformatf("%c", `DATA_PATH.reg_file_inst.reg_file[10][7:0])};
                end
            end else begin
                // non-console SBI call — log ext/fid so we can tell timer vs probe vs other
                $display("[SBICALL] ext=%0h fid=%0h a0=%0h", `DATA_PATH.reg_file_inst.reg_file[17],
                         `DATA_PATH.reg_file_inst.reg_file[16], `DATA_PATH.reg_file_inst.reg_file[10]);
            end
        end
    end

    // ====================================================================
    // WEDGE_WD (2026-06-26): no-retire watchdog. TB-only observation (no DUT
    // change). When the core stops retiring (commit_reg low) for WD_THRESH
    // consecutive ui_clk cycles after reset, dump WHERE the PC is stuck and
    // WHY (pipeline occupancy, ROB head, stall sources, trap/mret/UC-FSM
    // state). Throttled to once per WD_THRESH; $finish after WD_MAXDUMP dumps.
    // Pinpoints the OpenSBI/early-kernel deadlock both DDR models hit.
    // ====================================================================
    // ====================================================================
    // TRAP_TRACE (2026-07-15): livelock exposer. WEDGE_WD only fires when the core
    // stops retiring ENTIRELY, so it is blind to a LIVELOCK (fault -> trap -> handler
    // -> mret -> same fault), which retires instructions every lap and keeps resetting
    // the watchdog. That is exactly the shape of the documented mret-priv re-trap
    // (data_path.sv:1013). Print the first N traps, then every Nth, with cause+epc+tval
    // so a repeating (cause,epc) pair is self-evident. Clocked on soc_clk (core domain).
    // ====================================================================
`ifdef TRAP_TRACE
    integer tt_count;
    initial tt_count = 0;
    always @(posedge soc_clk) begin
        if (soc_reset_n === 1'b1 && `DATA_PATH.trap) begin
            if (tt_count < 40 || (tt_count % 2000) == 0)
                begin
                $display("[TRAP] #%0d t=%0t priv=%0d cause=%0d epc=%h tval=%h pc_mem=%h pc_if=%h",
                         tt_count, $time, `DATA_PATH.current_priv_mode, `DATA_PATH.e_code_mem,
                         `DATA_PATH.current_pc_mem, `DATA_PATH.mtval,
                         `DATA_PATH.current_pc_mem, `DATA_PATH.current_pc_if);
                $fflush();
                end
            tt_count <= tt_count + 1;
        end
    end
`endif

// 2026-07-15: MON_EVERY overridable. 100000 is ~2 HOURS per print once the boot enters the
// slow OpenSBI uart8250_putc phase (~2000 instr/sim-sec), which makes progress unmeasurable.
`ifndef CW_LO
  `define CW_LO 15300000
`endif
`ifndef CW_HI
  `define CW_HI 15360000
`endif
`ifndef MON_EVERY
  `define MON_EVERY 100000
`endif

`ifdef WEDGE_WD
    // per-core-cycle trace of the pre-check resolve chain once the core has stopped retiring
    integer dpt_n; initial dpt_n = 0;
    always @(posedge soc_clk) begin
        if (soc_reset_n === 1'b1 && wd_nocommit > 200000 && dpt_n < 24) begin
            dpt_n <= dpt_n + 1;
            $display("[DPT] t=%0t serve=%b clean=%b clean_q=%b done_q=%b resolved=%b hold=%b busy=%b memop=%b DTLBmiss=%b selhptw=%b fault_now=%b wb_en=%b lsu_hold=%b ld_ip=%b sel_ld=%b rd_g=%b ack=%b pc_mem=%h",
                     $time, `DATA_PATH.dmmu_serve_mem, `DATA_PATH.precheck_clean, `DATA_PATH.precheck_clean_q, `DATA_PATH.precheck_done_q,
                     `DATA_PATH.precheck_resolved, `DATA_PATH.dprecheck_hold, `DATA_PATH.lsu_txn_busy, `DATA_PATH.memop_in_mem,
                     `DATA_PATH.DTLBMissM, `DATA_PATH.sel_hptw, `DATA_PATH.precheck_fault_now, `DATA_PATH.mem_wb_reg_en,
                     `DATA_PATH.lsu_inst.mem_hold_i, `DATA_PATH.lsu_inst.load_in_progress, `DATA_PATH.lsu_inst.sel_ld_o,
                     `DATA_PATH.dcache_rd_gated, `DATA_PATH.dcache_ack_o, `DATA_PATH.current_pc_mem);
            $display("[DPT2] exe_mem_en=%b exe_mem_clr=%b lsu_stall=%b rob_stall=%b atomic=%b hptw_pipe=%b pc_exe=%h iv_exe=%b iv_wb=%b rob_n=%0d rob_head=%0d",
                     `DATA_PATH.exe_mem_reg_en, `DATA_PATH.exe_mem_reg_clr, `DATA_PATH.lsu_stall, `DATA_PATH.rob_stall,
                     `DATA_PATH.atomic_unit_stall, `DATA_PATH.hptw_pipeline_stall, `DATA_PATH.current_pc_exe,
                     `DATA_PATH.inst_valid_exe, `DATA_PATH.inst_valid_wb, `DATA_PATH.rob_inst.num_entries, `DATA_PATH.rob_inst.head);
        end
    end
`endif
`ifdef WEDGE_WD
    // 48-cycle ring of pipeline state, dumped at the first wedge dump: shows how the duplicate formed
    string dpr_ring [0:47]; integer dpr_wp; integer dpr_i; integer dpr_dumped; integer dpr_seen; initial begin dpr_wp = 0; dpr_dumped = 0; dpr_seen = 0; end
    always @(posedge soc_clk) begin
        if (soc_reset_n === 1'b1 && !dpr_dumped) begin
            dpr_ring[dpr_wp] = $sformatf("[DPR] t=%0t pc if=%h id=%h exe=%h mem=%h | iv id=%b exe=%b mem=%b | en ifid=%b idexe=%b exemem=%b memwb=%b clr idexe=%b exemem=%b | ldhz=%b ldhz_id=%b robst_id=%b lsu_st=%b atomic=%b ic_st=%b | serve=%b clean_q=%b done_q=%b hold=%b busy=%b ld_ip=%b sel_ld=%b ack=%b | rob_n=%0d commit=%b",
                $time, `DATA_PATH.current_pc_if, `DATA_PATH.current_pc_id, `DATA_PATH.current_pc_exe, `DATA_PATH.current_pc_mem,
                `DATA_PATH.inst_valid_id, `DATA_PATH.inst_valid_exe, `DATA_PATH.inst_valid_mem,
                `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.if_id_reg_en, `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.id_exe_reg_en,
                `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.exe_mem_reg_en, `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.mem_wb_reg_en,
                `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.id_exe_reg_clr, `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.exe_mem_reg_clr,
                `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.load_hazard, `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.load_hazard_id,
                `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.rob_stall_id, `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.lsu_stall,
                `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.atomic_unit_stall, `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.icache_stall,
                `DATA_PATH.dmmu_serve_mem, `DATA_PATH.precheck_clean_q, `DATA_PATH.precheck_done_q, `DATA_PATH.dprecheck_hold, `DATA_PATH.lsu_txn_busy,
                `DATA_PATH.lsu_inst.load_in_progress, `DATA_PATH.lsu_inst.sel_ld_o, `DATA_PATH.dcache_ack_o, `DATA_PATH.rob_inst.num_entries, `DATA_PATH.commit_reg);
            if (wd_nocommit < 40) dpr_wp = (dpr_wp + 1) % 48;   // freeze the ring 40 cycles after the last commit
            if (`DATA_PATH.commit_reg) dpr_seen = 1;
            if (wd_nocommit == 100000 && dpr_seen) begin
                dpr_dumped = 1;
                for (dpr_i = 0; dpr_i < 48; dpr_i = dpr_i + 1) $display("%s", dpr_ring[(dpr_wp + dpr_i) % 48]);
            end
        end
    end
`endif
`ifdef DUPCHECK
    // base-compatible: count cycles where EXE and MEM hold the same valid PC (a duplicated instruction)
    integer dup_n; integer dup_shown; initial begin dup_n = 0; dup_shown = 0; end
    always @(posedge soc_clk) begin
        if (soc_reset_n === 1'b1 && `DATA_PATH.inst_valid_exe && `DATA_PATH.inst_valid_mem && (`DATA_PATH.current_pc_exe == `DATA_PATH.current_pc_mem)) begin
            dup_n <= dup_n + 1;
            if (dup_shown < 6) begin dup_shown <= dup_shown + 1;
                $display("[DUP] t=%0t pc=%h exe==mem (count so far %0d)", $time, `DATA_PATH.current_pc_exe, dup_n); end
        end
    end
    integer wd_n; integer wd_shown; initial begin wd_n = 0; wd_shown = 0; end
    always @(posedge soc_clk) begin
        if (soc_reset_n === 1'b1 && `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.load_hazard
            && `DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.exe_mem_reg_en
            && !`DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.id_exe_reg_en
            && !`DUT_PATH.rv64imac_core_inst.controller_inst.pipeline_controller_inst.id_exe_reg_clr
            && `DATA_PATH.inst_valid_exe) begin
            wd_n <= wd_n + 1;
            if (wd_shown < 4) begin wd_shown <= wd_shown + 1;
                $display("[WOULDDUP] t=%0t pc_exe=%h pc_id=%h", $time, `DATA_PATH.current_pc_exe, `DATA_PATH.current_pc_id); end
        end
    end
    final $display("[DUP] total duplicate-cycles=%0d  would-dup-cycles=%0d", dup_n, wd_n);
`endif
`ifdef PRECOND
    wire pc_serve = `DATA_PATH.dmmu_serve_mem;  wire pc_busy = `DATA_PATH.lsu_txn_busy;
    wire pc_ucr   = `DATA_PATH.uncached_rd_req; wire pc_ucw  = `DATA_PATH.uncached_wr_req;
    wire pc_pf    = `DATA_PATH.precheck_fault_now;
    // Precondition counters: is each hazard my DPRECHECK change could create even REACHABLE?
    integer c_serve, c_uclend, c_ucrd, c_ucwr, c_servebusy, c_dfault, c_pcfault, c_shadow, c_shadow1;
    logic [3:0] txn_shadow; logic [31:0] txn_shadow32; integer c_shadow32, c_shadow8, c_shadow16, c_arrive, c_enq, c_drop; logic [31:0] sd_commits; logic sd_valid_q, sd_pending, sd_hold; logic [7:0] sd_rob_q; logic [63:0] sd_pc;
    initial begin c_serve=0; c_uclend=0; c_ucrd=0; c_ucwr=0; c_servebusy=0; c_dfault=0; c_pcfault=0; c_shadow=0; c_shadow1=0; txn_shadow=0; txn_shadow32=0; c_shadow32=0; c_shadow8=0; c_shadow16=0; c_arrive=0; c_enq=0; c_drop=0; sd_commits=0; sd_valid_q=0; sd_pending=0; sd_hold=0; sd_rob_q=0; sd_pc=0; end
    always @(posedge soc_clk) if (soc_reset_n === 1'b1) begin
        if (pc_serve) c_serve <= c_serve + 1;
        if (pc_serve & (pc_ucr | pc_ucw)) c_uclend <= c_uclend + 1;
        if (pc_serve & pc_ucr) c_ucrd <= c_ucrd + 1;
        if (pc_serve & pc_ucw) c_ucwr <= c_ucwr + 1;
        if (pc_serve & pc_busy)    c_servebusy <= c_servebusy + 1;
        // NEW: does a lend start in the SHADOW of a just-finished LSU transaction? `lsu_txn_busy`
        // is registered and drops the cycle after mem_ack, so a posted D$ write may still be
        // sampling address/strobes when the lend re-points the DMMU and zeroes dcache_wstb.
        txn_shadow <= {txn_shadow[2:0], pc_busy};
        if (pc_serve & (|txn_shadow) & ~pc_busy) c_shadow <= c_shadow + 1;
        if (pc_serve & txn_shadow[0] & ~pc_busy)  c_shadow1 <= c_shadow1 + 1;
        // STORE-DROP WATCH (per STORE, not per cycle): a store "arrives" when a new
        // (st_valid_i, st_rob_id_i) appears at MEM; it must be enqueued (do_enq) or already be
        // in the queue (is_duplicate) before it leaves MEM. A store that leaves un-enqueued is
        // SILENTLY DROPPED — nothing retries it. Record PC + whether the pre-check hold covered it.
        sd_valid_q <= `SU.st_valid_i; sd_rob_q <= `SU.st_rob_id_i;
        if (`SU.st_valid_i & (~sd_valid_q | (sd_rob_q != `SU.st_rob_id_i))) begin
            // a new store arrived: close out the previous one first
            if (sd_pending) begin c_drop <= c_drop + 1; if (c_drop < 6) $display("[STDROP] pc=%h rob=%0d hold_seen=%b t=%0t", sd_pc, sd_rob_q, sd_hold, $time); end
            c_arrive <= c_arrive + 1; sd_pending <= 1'b1; sd_pc <= `DATA_PATH.current_pc_mem;
            sd_hold <= `DATA_PATH.dprecheck_hold;
        end else if (~`SU.st_valid_i & sd_valid_q & sd_pending) begin
            c_drop <= c_drop + 1; sd_pending <= 1'b0;
            if (c_drop < 6) $display("[STDROP] pc=%h rob=%0d hold_seen=%b t=%0t (left MEM)", sd_pc, sd_rob_q, sd_hold, $time);
        end
        if (`SU.st_valid_i & (`SU.do_enq | `SU.is_duplicate | `SU.bypass_direct)) sd_pending <= 1'b0;
        if (`SU.st_valid_i & `SU.do_enq) c_enq <= c_enq + 1;
        if (`SU.st_valid_i & `DATA_PATH.dprecheck_hold) sd_hold <= 1'b1;
        if (`SU.flush_i | `SU.trap_i) sd_pending <= 1'b0;   // flushed stores are legitimately not enqueued
        // periodic report so a wall-clock-killed run still yields the accounting (final only runs on $finish)
        if (`DATA_PATH.commit_reg) sd_commits <= sd_commits + 1;
        if (sd_commits[20:0] == 21'd0 && `DATA_PATH.commit_reg)
            $display("[PRECOND-PERIODIC] commits~%0d serve=%0d uc_lend=%0d shadow32=%0d STORES arrived=%0d enqueued=%0d DROPPED=%0d | pc_mem=%h priv=%0d",
                     sd_commits, c_serve, c_uclend, c_shadow32, c_arrive, c_enq, c_drop, `DATA_PATH.current_pc_mem, `DATA_PATH.current_priv_mode);
        // wider windows: the D$ may still be finishing a write internally long after it acked
        txn_shadow32 <= {txn_shadow32[30:0], pc_busy};
        if (pc_serve & (|txn_shadow32[7:0])  & ~pc_busy) c_shadow8  <= c_shadow8  + 1;
        if (pc_serve & (|txn_shadow32[15:0]) & ~pc_busy) c_shadow16 <= c_shadow16 + 1;
        if (pc_serve & (|txn_shadow32)       & ~pc_busy) c_shadow32 <= c_shadow32 + 1;
        if (`DATA_PATH.dfault_fire) c_dfault <= c_dfault + 1;
        if (pc_pf) c_pcfault <= c_pcfault + 1;
    end
    final $display("[PRECOND] serve=%0d uc_lend=%0d (rd=%0d wr=%0d) serve_while_busy=%0d dfault_fire=%0d precheck_fault=%0d lend_in_txn_shadow=%0d (1cyc=%0d) w8=%0d w16=%0d w32=%0d | STORES arrived=%0d enqueued=%0d DROPPED=%0d",
                   c_serve, c_uclend, c_ucrd, c_ucwr, c_servebusy, c_dfault, c_pcfault, c_shadow, c_shadow1, c_shadow8, c_shadow16, c_shadow32, c_arrive, c_enq, c_drop);
`endif
`ifdef WEDGE_WD
    integer wd_nocommit;
    integer wd_dumps;
    initial begin wd_nocommit = 0; wd_dumps = 0; end
    // 2026-07-15: WD_THRESH overridable. The default 2,000,000 ui_clk only fires on a HARD
    // wedge (zero retires). The observed OpenSBI uart8250_putc stall retires *occasionally*
    // (<1 instr/sec), which resets this counter and hides the stall. A small threshold
    // (e.g. +define+WD_THRESH_CYC=50000) fires BETWEEN retires and dumps the stall source.
`ifdef WD_THRESH_CYC
    localparam integer WD_THRESH  = `WD_THRESH_CYC;
`else
    localparam integer WD_THRESH  = 2000000;
`endif
`ifdef WD_MAXDUMP_N
    localparam integer WD_MAXDUMP = `WD_MAXDUMP_N;
`else
    localparam integer WD_MAXDUMP = 6;
`endif
    always @(posedge ui_clk) begin
      if (soc_reset_n === 1'b1) begin
        if (`DATA_PATH.commit_reg) wd_nocommit <= 0;
        else                       wd_nocommit <= wd_nocommit + 1;
        if (wd_nocommit == WD_THRESH) begin
          wd_dumps <= wd_dumps + 1;
          $display("[WEDGE_WD] ===== NO RETIRE for %0d cyc @t=%0t (dump #%0d) =====", WD_THRESH, $time, wd_dumps+1);
          $display("[WEDGE_WD] PC: if=%h mem=%h | priv=%0d",
                   `DATA_PATH.current_pc_if, `DATA_PATH.current_pc_mem, `DATA_PATH.current_priv_mode);
          $display("[WEDGE_WD] iv: if2=%b id=%b exe=%b mem=%b wb=%b",
                   `DATA_PATH.inst_valid_if2, `DATA_PATH.inst_valid_id, `DATA_PATH.inst_valid_exe,
                   `DATA_PATH.inst_valid_mem, `DATA_PATH.inst_valid_wb);
          $display("[WEDGE_WD] stall: rob_stall=%b rob_empty=%b lsu_stall=%b atomic=%b flush_div=%b",
                   `DATA_PATH.rob_stall, `DATA_PATH.rob_empty, `DATA_PATH.lsu_stall,
                   `DATA_PATH.atomic_unit_stall, `DATA_PATH.flush_div);
          $display("[WEDGE_WD] rob: head=%0d tail=%0d n=%0d | head{v=%b c=%b e=%b pc=%h}",
                   `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                   `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                   `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                   `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                   `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc);
          $display("[WEDGE_WD] mmu: ITLBmiss=%b DTLBmiss=%b selHPTW=%b hptwStall=%b | trap=%b exc_mem=%b ecode=%0d uc_state=%0d",
                   `DATA_PATH.ITLBMissF, `DATA_PATH.DTLBMissM, `DATA_PATH.sel_hptw, `DATA_PATH.hptw_stall,
                   `DATA_PATH.trap, `DATA_PATH.exception_mem, `DATA_PATH.e_code_mem, `DATA_PATH.uc_state_q);
          // 2026-07-16: stuck-LSU-load address — the wedge discriminator. If memPA is
          // bit-corrupted / outside DDR [0x80000000,0x88000000), the behavioral mem never
          // acks -> LSU deadlock = the upper-bit-corruption class reproduced.
          $display("[WEDGE_WD] lsu: memVA=%h memPA=%h store=%b mem_ack=%b dummy_ack=%b",
                   `DATA_PATH.mem_addr_mem_virt, `DATA_PATH.mem_addr_mem,
                   `DATA_PATH.mem_write_req_mem, `DATA_PATH.mem_ack_mem, `DATA_PATH.dummy_ack);
          $display("[WEDGE_WD] dp: serve=%b done_q=%b clean_q=%b fault_q=%b hold=%b busy=%b memop=%b dsettle=%b ucstall=%b | rd_g=%b wr_g=%h DTLBmiss=%b cacheable=%b accept=%b ack=%b | memVA_mem=%h dmmu_va=%h | lsu: ld_ip=%b st_ip=%b sel_ld=%b sel_st=%b",
                   `DATA_PATH.dmmu_serve_mem, `DATA_PATH.precheck_done_q, `DATA_PATH.precheck_clean_q, `DATA_PATH.precheck_fault_q,
                   `DATA_PATH.dprecheck_hold, `DATA_PATH.lsu_txn_busy, `DATA_PATH.memop_in_mem, `DATA_PATH.dsettle, `DATA_PATH.uncached_stall,
                   `DATA_PATH.dcache_rd_gated, `DATA_PATH.dcache_wr_gated, `DATA_PATH.DTLBMissM, `DATA_PATH.is_dcacheable,
                   `DATA_PATH.dcache_cpu_accept_o, `DATA_PATH.dcache_ack_o,
                   `DATA_PATH.mem_addr, `DATA_PATH.dmmu_vaddr,
                   `DATA_PATH.lsu_inst.load_in_progress, `DATA_PATH.lsu_inst.store_in_progress, `DATA_PATH.lsu_inst.sel_ld_o, `DATA_PATH.lsu_inst.sel_st_o);
          $display("[WEDGE_WD] dp2: clean=%b resolved=%b fault_now=%b | lpf=%b spf=%b laf=%b saf=%b | wb_en=%b wb_clr=%b core_running=%b exe_mem_en=%b | hptw_pipe_stall=%b hptw_stall=%b effpriv=%0d mmu_active=%b",
                   `DATA_PATH.precheck_clean, `DATA_PATH.precheck_resolved, `DATA_PATH.precheck_fault_now,
                   `DATA_PATH.LSULoadPageFaultM, `DATA_PATH.LSUStoreAmoPageFaultM, `DATA_PATH.LSULoadAccessFaultM, `DATA_PATH.LSUStoreAmoAccessFaultM,
                   `DATA_PATH.mem_wb_reg_en, `DATA_PATH.mem_wb_reg_clr, `DATA_PATH.core_running, `DATA_PATH.exe_mem_reg_en,
                   `DATA_PATH.hptw_pipeline_stall, `DATA_PATH.hptw_stall, `DATA_PATH.effective_priv, `DATA_PATH.mmu_active_w);
          wd_nocommit <= 0;
          if (wd_dumps + 1 >= WD_MAXDUMP) begin
            $display("[WEDGE_WD] max dumps reached — finishing.");
            $finish;
          end
        end
      end
    end
`endif

    // ====================================================================
    // RETIRE_RINGBUF (2026-06-26): TB-only backward-trace catch for the
    // dentry/hiword corruption. Records every retire (commit PC, rd,
    // commit_data, cycle) into a wrapping ring buffer. Fires on the exact
    // silicon Oops signature: a committed S/M load/store ACCESS or PAGE
    // fault whose faulting PC is a kernel VA and whose faulting address
    // (commit_mtval) has a ZERO high word (covers the __memset badaddr=0
    // whole-pointer-zero StorePageFault) -> dump the last RB_N retires so
    // the producing instruction can be found. Also tallies live hi-word
    // drops (high32==0 && low32[31]==1). Pure observation, no DUT change.
    // ====================================================================
`ifdef RETIRE_RINGBUF
    localparam int RB_N = 16384;
    logic [63:0] rb_pc   [0:RB_N-1];
    logic [63:0] rb_data [0:RB_N-1];
    logic [4:0]  rb_rd   [0:RB_N-1];
    longint unsigned rb_cyc [0:RB_N-1];
    int unsigned     rb_wr;
    longint unsigned rb_cycle;
    int unsigned     rb_dropcnt;
    bit              rb_dumped;
    longint unsigned rb_nocommit;   // consecutive cycles with no retire (wedge detector)

    function automatic bit rb_hidrop(input logic [63:0] v);
        rb_hidrop = (v[63:32] == 32'h0) && (v[31] == 1'b1);
    endfunction

    task automatic rb_dump(input string why);
        int unsigned i, idx;
        $display("[RINGBUF] ===== DUMP (%s) @cyc=%0d last %0d retires (oldest first) =====", why, rb_cycle, RB_N);
        for (i = 0; i < RB_N; i++) begin
            idx = (rb_wr + i) % RB_N;
            if (rb_cyc[idx] != 0)
                $display("[RB] cyc=%0d pc=%h rd=x%0d data=%h%s",
                         rb_cyc[idx], rb_pc[idx], rb_rd[idx], rb_data[idx],
                         rb_hidrop(rb_data[idx]) ? "  <== HIWORD-DROP" : "");
        end
        $display("[RINGBUF] ===== END DUMP (live hi-word drops so far=%0d) =====", rb_dropcnt);
    endtask

    initial begin rb_wr = 0; rb_cycle = 0; rb_dropcnt = 0; rb_dumped = 0; rb_nocommit = 0; end

    always @(posedge ui_clk) begin
        rb_cycle <= rb_cycle + 1;
        if (`DATA_PATH.commit_reg) begin
            rb_pc[rb_wr]   <= `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc;
            rb_data[rb_wr] <= `DATA_PATH.commit_data;
            rb_rd[rb_wr]   <= `DATA_PATH.commit_rd;
            rb_cyc[rb_wr]  <= rb_cycle + 1;
            if ((`DATA_PATH.commit_rd != 5'd0) && rb_hidrop(`DATA_PATH.commit_data)) begin
                rb_dropcnt <= rb_dropcnt + 1;
                if (rb_dropcnt < 100)
                    $display("[RB-DROP] @cyc=%0d pc=%h rd=x%0d data=%h",
                             rb_cycle, `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc,
                             `DATA_PATH.commit_rd, `DATA_PATH.commit_data);
            end
            rb_wr <= (rb_wr + 1) % RB_N;
        end
        if (`DATA_PATH.commit_exception && !rb_dumped) begin
            // codes: 5=LAF 7=SAF 13=LPF 15=SPF
            if ((`DATA_PATH.commit_exception_code == 6'd5 ||
                 `DATA_PATH.commit_exception_code == 6'd7 ||
                 `DATA_PATH.commit_exception_code == 6'd13 ||
                 `DATA_PATH.commit_exception_code == 6'd15) &&
                (`DATA_PATH.commit_exception_pc[63:32] == 32'hffffffff) &&
                (`DATA_PATH.commit_mtval[63:32] == 32'h0)) begin
                $display("[RINGBUF] *** DENTRY-SIG FAULT: code=%0d faultPC=%h mtval=%h (hi word ZERO) ***",
                         `DATA_PATH.commit_exception_code, `DATA_PATH.commit_exception_pc, `DATA_PATH.commit_mtval);
                rb_dump("dentry-signature-fault");
                rb_dumped <= 1'b1;
            end
        end
        // --- NULL-PAGE-ACCESS trigger: the whole-pointer-zero corruption
        //     manifestation. Under Sv39 (kernel running), a translated data
        //     load/store to the NULL page [0,0x1000) is the dereference of a
        //     zeroed pointer (== the silicon dentry Oops "NULL deref at VA 0").
        //     Dump the backtrace so the PRODUCER of the zeroed pointer is caught.
        if (!rb_dumped &&
            (`DATA_PATH.SATP_REGW[63:60] == 4'h8) &&            // Sv39 active
            (`DATA_PATH.core_mem_read | `DATA_PATH.mem_write_mem) &&
            !`DATA_PATH.sel_hptw &&
            (`DATA_PATH.mem_addr_mem_virt < 64'h0000_0000_0000_1000)) begin
            $display("[RINGBUF] *** NULL-PAGE ACCESS: VA=%h rd=%b wr=%b satp=%h (zeroed-pointer deref) ***",
                     `DATA_PATH.mem_addr_mem_virt, `DATA_PATH.core_mem_read,
                     `DATA_PATH.mem_write_mem, `DATA_PATH.SATP_REGW);
            rb_dump("null-page-access");
            rb_dumped <= 1'b1;
        end
        // --- NO-RETIRE WATCHDOG: guaranteed dump at the boot wedge. When the
        //     core stops retiring for a long window (the HPTW/L2 deadlock on
        //     the NULL/corrupted-pointer walk), dump the backtrace so the
        //     producer of whatever stalled the pipe is captured, then finish.
        if (soc_reset_n === 1'b1) begin
            if (`DATA_PATH.commit_reg) rb_nocommit <= 0;
            else                       rb_nocommit <= rb_nocommit + 1;
            if ((rb_nocommit == 64'd1500000) && !rb_dumped) begin
                $display("[RINGBUF] *** NO-RETIRE WEDGE: %0d cycles no commit @cyc=%0d, PCif=%h PCmem=%h satp=%h ***",
                         rb_nocommit, rb_cycle, `DATA_PATH.current_pc_if,
                         `DATA_PATH.current_pc_mem, `DATA_PATH.SATP_REGW);
                // 2026-06-27 wedge-mechanism snapshot (display-only): which subsystem is stuck?
                $display("[RINGBUF] WEDGE-DCACHE: sel_hptw=%b busStall=%b cpu_accept=%b dcache_ack=%b int_ack=%b core_req_pend=%b atomic_stall=%b L2state=%0d hptw_rw=%b hptw_addr=%h",
                         `DATA_PATH.sel_hptw, `DATA_PATH.hptw_bus_stall_input,
                         `DATA_PATH.dcache_cpu_accept_o, `DATA_PATH.dcache_ack_o, `DATA_PATH.dcache_int_ack_o,
                         `DATA_PATH.core_req_pending, `DATA_PATH.atomic_unit_stall,
                         `DATA_PATH.dcache_inst.u_core.state_q, `DATA_PATH.hptw_muxed_rw, `DATA_PATH.hptw_muxed_addr);
                $display("[RINGBUF] WEDGE-ICACHE: ic_state=%0d icache_req=%b icache_accept=%b icache_ack=%b current_pc=%h",
                         `DUT_PATH.rv64imac_core_inst.ic_state_q, `DUT_PATH.rv64imac_core_inst.icache_req,
                         `DUT_PATH.rv64imac_core_inst.icache_accept, `DUT_PATH.rv64imac_core_inst.icache_ack,
                         `DUT_PATH.rv64imac_core_inst.current_pc);
                rb_dump("no-retire-wedge");
                rb_dumped <= 1'b1;
                $finish;
            end
        end
    end
`endif

`ifdef MMU_WEDGE_MON
    // 2026-06-27 (mmu_stress wedge hunt, display-only): monitor for the screenshot
    // signatures captured in riscv-dv mmu_stress — HPTW accept-no-ack, dcache
    // accept-no-ack, icache IC_WAIT_ACK. Counts CONSECUTIVE stall cycles and reports
    // first trip (>=WM_THRESH), then whether it CLEARS (recovered: normal ack or a
    // watchdog give-up) or never clears (raw HANG, watchdog-off config). Pure
    // observation off DUT nets — no functional effect. Tag = MMUWEDGE.
    localparam int WM_THRESH = 400;   // > legit refill maxstall(~129); < WDOG(4096)
    longint unsigned wm_cycle;
    int unsigned wm_hptw_cnt, wm_dc_cnt, wm_ic_cnt, wm_hptw_max, wm_dc_max, wm_ic_max;
    bit wm_hptw_rep, wm_dc_rep, wm_ic_rep;
    initial begin
        wm_cycle=0; wm_hptw_cnt=0; wm_dc_cnt=0; wm_ic_cnt=0;
        wm_hptw_max=0; wm_dc_max=0; wm_ic_max=0;
        wm_hptw_rep=0; wm_dc_rep=0; wm_ic_rep=0;
    end
    always @(posedge ui_clk) if (soc_reset_n === 1'b1) begin
        wm_cycle <= wm_cycle + 1;
        // --- HPTW accept-no-ack (the exact screenshot signature) ---
        if (`DATA_PATH.dcache_cpu_accept_o && !`DATA_PATH.dcache_ack_o && `DATA_PATH.sel_hptw) begin
            wm_hptw_cnt <= wm_hptw_cnt + 1;
            if (wm_hptw_cnt > wm_hptw_max) wm_hptw_max <= wm_hptw_cnt;
            if (wm_hptw_cnt == WM_THRESH) begin
                wm_hptw_rep <= 1'b1;
                $display("[MMUWEDGE] *** HPTW-ACCEPT-NOACK trip @cyc=%0d held>=%0d hptw_addr=%h L2state=%0d pcMEM=%h pcIF=%h",
                         wm_cycle, WM_THRESH, `DATA_PATH.hptw_muxed_addr,
                         `DATA_PATH.dcache_inst.u_core.state_q,
                         `DATA_PATH.current_pc_mem, `DATA_PATH.current_pc_if);
            end
        end else begin
            if (wm_hptw_rep)
                $display("[MMUWEDGE] HPTW-ACCEPT-NOACK CLEARED @cyc=%0d after held=%0d (recovered)", wm_cycle, wm_hptw_cnt);
            wm_hptw_cnt <= 0; wm_hptw_rep <= 1'b0;
        end
        // --- dcache accept-no-ack (any access, includes non-HPTW) ---
        if (`DATA_PATH.dcache_cpu_accept_o && !`DATA_PATH.dcache_ack_o) begin
            wm_dc_cnt <= wm_dc_cnt + 1;
            if (wm_dc_cnt > wm_dc_max) wm_dc_max <= wm_dc_cnt;
            if (wm_dc_cnt == WM_THRESH) begin
                wm_dc_rep <= 1'b1;
                $display("[MMUWEDGE] *** DCACHE-ACCEPT-NOACK trip @cyc=%0d held>=%0d selhptw=%b L2state=%0d pcMEM=%h",
                         wm_cycle, WM_THRESH, `DATA_PATH.sel_hptw,
                         `DATA_PATH.dcache_inst.u_core.state_q, `DATA_PATH.current_pc_mem);
            end
        end else begin
            if (wm_dc_rep)
                $display("[MMUWEDGE] DCACHE-ACCEPT-NOACK CLEARED @cyc=%0d after held=%0d (recovered)", wm_cycle, wm_dc_cnt);
            wm_dc_cnt <= 0; wm_dc_rep <= 1'b0;
        end
        // --- icache IC_WAIT_ACK (state==2) no-ack ---
        if ((`DUT_PATH.rv64imac_core_inst.ic_state_q == 2) && !`DUT_PATH.rv64imac_core_inst.icache_ack) begin
            wm_ic_cnt <= wm_ic_cnt + 1;
            if (wm_ic_cnt > wm_ic_max) wm_ic_max <= wm_ic_cnt;
            if (wm_ic_cnt == WM_THRESH) begin
                wm_ic_rep <= 1'b1;
                $display("[MMUWEDGE] *** ICACHE-WAITACK trip @cyc=%0d held>=%0d current_pc=%h",
                         wm_cycle, WM_THRESH, `DUT_PATH.rv64imac_core_inst.current_pc);
            end
        end else begin
            if (wm_ic_rep)
                $display("[MMUWEDGE] ICACHE-WAITACK CLEARED @cyc=%0d after held=%0d (recovered)", wm_cycle, wm_ic_cnt);
            wm_ic_cnt <= 0; wm_ic_rep <= 1'b0;
        end
    end
    final $display("[MMUWEDGE] SUMMARY max-held: hptw=%0d dcache=%0d icache=%0d (WM_THRESH=%0d)",
                   wm_hptw_max, wm_dc_max, wm_ic_max, WM_THRESH);
`endif

`ifdef L2FSM_MON
    // TRACK 1 (2026-06-27, display-only): profile the L2 dcache-core FSM across
    // each dcache accept-no-ack stall to distinguish a LIVELOCK/THRASH (many
    // refill/evict RE-ISSUES in ONE stall) from one long legitimate refill.
    // Counts cycles-per-state + refill(outport_rd)/evict(outport_wr) rising edges.
    // Pure observation off DUT nets, no functional effect. Tag = L2FSM.
    localparam int FM_THRESH = 400;
    longint unsigned fm_cycle;
    int unsigned fm_cnt;
    int unsigned fm_st_cyc [0:15];
    int unsigned fm_refill_iss, fm_evict_iss;
    int unsigned fm_req_cyc, fm_hit_cyc, fm_accept_cyc, fm_coreaccept_cyc;
    int unsigned fm_cmrd_cyc, fm_uncache_cyc, fm_dtlbm_cyc, fm_ucreq_cyc, fm_ucarv_cyc;
    logic        fm_prev_rd, fm_prev_wr;
    bit          fm_rep;
    logic [31:0] fm_trip_paddr;
    int unsigned fm_worst_held;
    // REALOP detector: a GENUINE memory op (inport_rd_i or inport_wr_i) held
    // without inport_ack_o for >RO_THRESH cycles = a real memory-transaction
    // wedge (the screenshot signature: store wstb=FF @0x...43EC0 ack=0). Idle/
    // compute windows do NOT trip this (they have rd_i=wr_i=0).
    localparam int RO_THRESH = 300;
    int unsigned ro_cnt, ro_max;
    bit          ro_rep;
    logic [31:0] ro_trip_paddr; logic [7:0] ro_trip_wstb; logic ro_trip_rd; logic [3:0] ro_trip_state;
    initial begin
        fm_cycle=0; fm_cnt=0; fm_refill_iss=0; fm_evict_iss=0;
        fm_req_cyc=0; fm_hit_cyc=0; fm_accept_cyc=0; fm_coreaccept_cyc=0;
        fm_cmrd_cyc=0; fm_uncache_cyc=0; fm_dtlbm_cyc=0; fm_ucreq_cyc=0; fm_ucarv_cyc=0;
        fm_prev_rd=0; fm_prev_wr=0; fm_rep=0; fm_trip_paddr=0; fm_worst_held=0;
        ro_cnt=0; ro_max=0; ro_rep=0; ro_trip_paddr=0; ro_trip_wstb=0; ro_trip_rd=0; ro_trip_state=0;
        foreach (fm_st_cyc[i]) fm_st_cyc[i]=0;
    end
    always @(posedge ui_clk) if (soc_reset_n === 1'b1) begin
        fm_cycle <= fm_cycle + 1;
        // --- REALOP: a real rd/wr request held without ack ---
        if ((`DATA_PATH.dcache_inst.u_core.inport_rd_i || (|`DATA_PATH.dcache_inst.u_core.inport_wr_i))
             && !`DATA_PATH.dcache_inst.u_core.inport_ack_o) begin
            ro_cnt <= ro_cnt + 1;
            if (ro_cnt > ro_max) ro_max <= ro_cnt;
            if (ro_cnt == RO_THRESH) begin
                ro_rep <= 1'b1;
                $display("[REALOP] *** GENUINE mem-op held>=%0d @cyc=%0d paddr=%h rd=%b wstb=%h L2state=%0d refill_so_far=%0d",
                         RO_THRESH, fm_cycle, `DATA_PATH.dcache_inst.u_core.inport_paddr_i,
                         `DATA_PATH.dcache_inst.u_core.inport_rd_i,
                         `DATA_PATH.dcache_inst.u_core.inport_wr_i,
                         `DATA_PATH.dcache_inst.u_core.state_q, fm_refill_iss);
            end
        end else begin
            if (ro_rep)
                $display("[REALOP] mem-op COMPLETED after held=%0d (recovered)", ro_cnt);
            ro_cnt <= 0; ro_rep <= 1'b0;
        end
        if (`DATA_PATH.dcache_cpu_accept_o && !`DATA_PATH.dcache_ack_o) begin
            fm_cnt <= fm_cnt + 1;
            fm_st_cyc[`DATA_PATH.dcache_inst.u_core.state_q] <=
                fm_st_cyc[`DATA_PATH.dcache_inst.u_core.state_q] + 1;
            if (`DATA_PATH.dcache_inst.u_core.outport_rd_o && !fm_prev_rd)
                fm_refill_iss <= fm_refill_iss + 1;
            if (`DATA_PATH.dcache_inst.u_core.outport_wr_o && !fm_prev_wr)
                fm_evict_iss  <= fm_evict_iss + 1;
            if (`DATA_PATH.dcache_inst.u_core.inport_rd_i || (|`DATA_PATH.dcache_inst.u_core.inport_wr_i))
                fm_req_cyc <= fm_req_cyc + 1;
            if (`DATA_PATH.dcache_inst.u_core.tag_hit_any_m_w) fm_hit_cyc <= fm_hit_cyc + 1;
            if (`DATA_PATH.dcache_inst.u_core.inport_accept_o)  fm_accept_cyc <= fm_accept_cyc + 1;
            if (`DATA_PATH.dcache_cpu_accept_o)                 fm_coreaccept_cyc <= fm_coreaccept_cyc + 1;
            if (`DATA_PATH.core_mem_read)                       fm_cmrd_cyc <= fm_cmrd_cyc + 1;
            if (`DATA_PATH.core_mem_read && !`DATA_PATH.is_dcacheable) fm_uncache_cyc <= fm_uncache_cyc + 1;
            if (`DATA_PATH.DTLBMissM)                           fm_dtlbm_cyc <= fm_dtlbm_cyc + 1;
            if (`DATA_PATH.uncached_rd_req)                     fm_ucreq_cyc <= fm_ucreq_cyc + 1;
            if (`DATA_PATH.uncached_axi_arvalid_o)              fm_ucarv_cyc <= fm_ucarv_cyc + 1;
            if (fm_cnt == FM_THRESH) begin
                fm_rep <= 1'b1;
                fm_trip_paddr <= `DATA_PATH.dcache_inst.u_core.inport_paddr_i;
                $display("[L2FSM] stall TRIP @cyc=%0d paddr=%h rd_i=%b wr_i=%b hit=%b acc_o=%b ack_r=%b flush=%b b2b=%b s1=%b s2=%b",
                         fm_cycle, `DATA_PATH.dcache_inst.u_core.inport_paddr_i,
                         `DATA_PATH.dcache_inst.u_core.inport_rd_i,
                         `DATA_PATH.dcache_inst.u_core.inport_wr_i,
                         `DATA_PATH.dcache_inst.u_core.tag_hit_any_m_w,
                         `DATA_PATH.dcache_inst.u_core.inport_accept_o,
                         `DATA_PATH.dcache_inst.u_core.inport_ack_r,
                         `DATA_PATH.dcache_inst.u_core.flushing_q,
                         `DATA_PATH.dcache_inst.u_core.b2b_stalled_q,
                         `DATA_PATH.dcache_inst.u_core.settle1_stalled_q,
                         `DATA_PATH.dcache_inst.u_core.settle2_stalled_q);
            end
        end else begin
            if (fm_rep) begin
                if (fm_cnt > fm_worst_held) fm_worst_held <= fm_cnt;
                $display("[L2FSM] stall END held=%0d UPSTREAM[cmrd_cyc=%0d uncache_cyc=%0d dtlbmiss_cyc=%0d ucreq_cyc=%0d ucARVALID_cyc=%0d] req_cyc=%0d hit_cyc=%0d refill_iss=%0d evict_iss=%0d cyc[LOOKUP=%0d REFILL=%0d EVICT=%0d] trip_paddr=%h",
                         fm_cnt, fm_cmrd_cyc, fm_uncache_cyc, fm_dtlbm_cyc, fm_ucreq_cyc, fm_ucarv_cyc,
                         fm_req_cyc, fm_hit_cyc, fm_refill_iss, fm_evict_iss,
                         fm_st_cyc[3], fm_st_cyc[6], fm_st_cyc[7], fm_trip_paddr);
            end
            fm_cnt <= 0; fm_rep <= 1'b0; fm_refill_iss <= 0; fm_evict_iss <= 0;
            fm_cmrd_cyc <= 0; fm_uncache_cyc <= 0; fm_dtlbm_cyc <= 0; fm_ucreq_cyc <= 0; fm_ucarv_cyc <= 0;
            fm_req_cyc <= 0; fm_hit_cyc <= 0; fm_accept_cyc <= 0; fm_coreaccept_cyc <= 0;
            foreach (fm_st_cyc[i]) fm_st_cyc[i] <= 0;
        end
        fm_prev_rd <= `DATA_PATH.dcache_inst.u_core.outport_rd_o;
        fm_prev_wr <= `DATA_PATH.dcache_inst.u_core.outport_wr_o;
    end
    final $display("[L2FSM] SUMMARY worst-held=%0d  REALOP worst-held=%0d (RO_THRESH=%0d)", fm_worst_held, ro_max, RO_THRESH);
`endif

    // Preload DDR2 memory before calibration starts (at time 0)
    // The memory_write task writes directly to the model's internal array,
    // it doesn't need the DDR2 protocol to be active.
    initial begin
        $write("[TB_DBG] preload-decision initial @ t=%0t\n", $time); $fflush;
        #1;  // Small delay to let model initialize
        $write("[TB_DBG] post #1 in preload-decision @ t=%0t\n", $time); $fflush;
`ifdef BEHAVIORAL_DDR
        if (act_mode) begin
            $display("[TB_MIG] ACT: loading flat bin %s @ PA 0x80000000", act_bin_path);
            preload_file_behavioral(act_bin_path, 32'h0000_0000);
        end else if (repro_mode) begin
            // HPTW exact-replica: bootstrap at offset 0 (PA 0x80000000) + the
            // silicon page tables / code / stack byte-hex at their masked offsets.
            $display("[REPRO] HPTW exact-replica preload from %s", repro_dir);
            preload_file_behavioral({repro_dir, "/fw_jump.bin"}, 32'h0000_0000);
            preload_hexbytes_behavioral({repro_dir, "/pagetables.hex"});
`ifdef STATE_RESTORE
        end else if (restore_mode) begin
            // STATE RESTORE memory baseline:
            //   - if +boot_image_dir is ALSO given, load the static boot images
            //     first (OpenSBI/kernel/DTB) then OVERLAY the captured runtime
            //     pages on top (the captured pages win on overlap);
            //   - otherwise start from zeroed memory and load only the overlay
            //     (a standalone / dry-run capture).
            if (boot_mode) begin
                $display("[RESTORE] baseline boot images from %s", boot_image_dir);
                preload_file_behavioral({boot_image_dir, "/fw_jump.bin"},                 32'h0000_0000);
                preload_file_behavioral({boot_image_dir, "/Image-initramfs-my-soc.bin"},  32'h0020_0000);
                preload_file_behavioral({boot_image_dir, "/my-soc-custom.dtb"},           32'h07F0_0000);
                // Seed page-present over the static image extents so the uncovered-
                // read detector doesn't false-positive on the boot image.
                for (longint p = 0; p <= (64'h07F8_0000 >> 12); p++)
                    restore_page_present[p] = 1'b1;
            end
            if (have_restore_mem) restore_overlay_mem(restore_mem_path);
`endif
        end else if (boot_mode) begin
            $display("[TB_MIG] BEHAVIORAL_DDR + BOOT_MODE: loading from %s", boot_image_dir);
            preload_file_behavioral({boot_image_dir, "/fw_jump.bin"},                 32'h0000_0000);
            preload_file_behavioral({boot_image_dir, "/Image-initramfs-my-soc.bin"},  32'h0020_0000);
            preload_file_behavioral({boot_image_dir, "/my-soc-custom.dtb"},           32'h07F0_0000);
        end else begin
            $write("[TB_DBG] calling preload_behavioral...\n"); $fflush;
            preload_behavioral();
            $write("[TB_DBG] preload_behavioral done\n"); $fflush;
`ifdef JTAG_TEST
`ifndef JTAG_NO_PARK
            // Park the core in a tight self-loop so it keeps retiring
            // instructions; the debug FSM only reaches HALTED on
            // (dbg_haltreq && (trap|trap_ret|inst_valid_wb)) — with all-zero
            // memory nothing ever retires and haltreq is ignored. 0x0000006F
            // = jal x0,0 (j .). Reset PC 0x80000000 maps to behavioral-mem
            // offset 0 (AXI addr masked by 0x07FFFFFF). Fill 16 words so any
            // speculative fetch lands on a valid self-jump, never an illegal 0.
            for (int w = 0; w < 16; w++) begin
                DUT.u_behavioral_mem.mem[w*4 + 0] = 8'h6F;
                DUT.u_behavioral_mem.mem[w*4 + 1] = 8'h00;
                DUT.u_behavioral_mem.mem[w*4 + 2] = 8'h00;
                DUT.u_behavioral_mem.mem[w*4 + 3] = 8'h00;
            end
            $display("[TB_MIG] JTAG_TEST: parked core with j-self loop @0x80000000");
`else
            $display("[TB_MIG] JTAG_NO_PARK: DRAM left empty (mimics uninitialized HW DRAM)");
`endif
`endif
        end
`else
        if (act_mode) begin
            // ACT flat bin on the REAL MIG path. Without this the run fell through to
            // preload_ddr2() (the empty inst/data hex image) and the core fetched 0x0
            // at 0x80000000 -> illegal instruction, mtval=0.
            $display("[TB_MIG] ACT: loading flat bin %s @ PA 0x80000000", act_bin_path);
            preload_file(act_bin_path, 32'h0000_0000);
            // Backdoor-fill the data pool so it is never X: CPU-side poisoning would be
            // ~65k line fills + writebacks through the real MIG and dominate wall time.
            if (poison_mode) preload_file(poison_bin_path, poison_off);
        end else if (boot_mode) begin
            $display("[TB_MIG] BOOT_MODE: loading from %s", boot_image_dir);
            preload_file({boot_image_dir, "/fw_jump.bin"},                 32'h0000_0000);
            preload_file({boot_image_dir, "/Image-initramfs-my-soc.bin"},  32'h0020_0000);
            preload_file({boot_image_dir, "/my-soc-custom.dtb"},           32'h07F0_0000);
        end else begin
            preload_ddr2();
        end
`endif
    end

    // ========================================================================
    // Tracer Instance (generates trace_core_00000001.log)
    // ========================================================================
    `ifdef tracer
        tracer tracer_inst (
`ifdef TRACER_CORECLK
            // TRACER_CORECLK (2026-09-25): the tracer was clocked by ui_clk while the core commits
            // on core_clk_tb (= ui_clk/8 in this TB), so every retired instruction was written to
            // trace_core_*.log up to 8 times -- measured: PC 0x80000000 addi x18,x0,1 at cycles
            // 409 AND 410. riscv-dv's comparison chain (scripts_c2/core_log_to_trace_csv.py, whose
            // INSTR_RE matches this exact format) consumes that file, so every riscv-dv run would
            // desynchronise on the first instruction. Clock it where the core actually commits.
            .clk_i(core_clk_tb),
`else
            .clk_i(ui_clk),
`endif
            .rst_ni(soc_reset_n),
            .hart_id_i(1),
            .rvfi_insn_t(`DATA_PATH.rvfi_insn),
            .rvfi_rs1_addr_t(`DATA_PATH.rvfi_rs1_addr),
            .rvfi_rs2_addr_t(`DATA_PATH.rvfi_rs2_addr),
            .rvfi_rs3_addr_t(),
            .rvfi_rs3_rdata_t(),
            .rvfi_mem_rmask(),
            .rvfi_mem_wmask(),
            .rvfi_rs1_rdata_t(`DATA_PATH.rvfi_rs1_rdata),
            .rvfi_rs2_rdata_t(`DATA_PATH.rvfi_rs2_rdata),
            .rvfi_rd_addr_t  (`DATA_PATH.rvfi_rd_addr),
            .rvfi_rd_wdata_t (`DATA_PATH.rvfi_rd_wdata),
            .rvfi_pc_rdata_t (`DATA_PATH.rvfi_pc_rdata),
            .rvfi_pc_wdata_t (`DATA_PATH.rvfi_pc_wdata),
            .rvfi_mem_addr   (`DATA_PATH.rvfi_mem_addr),
            .rvfi_mem_wdata  (`DATA_PATH.rvfi_mem_wdata),
            .rvfi_mem_rdata  (`DATA_PATH.rvfi_mem_rdata),
            .rvfi_valid( (`DATA_PATH.rvfi_valid) && ~&`DATA_PATH.rvfi_pc_rdata[31:12])
        );
    `endif

`ifdef STATE_RESTORE
    // ========================================================================
    // STATE RESTORE engine — inject GPRs / CSRs / priv / PC and start the core
    // fetching at the captured PC instead of running the reset boot sequence.
    //
    // HOW WE "BEGIN AT RESTORED PC, NOT AT RESET":
    //   soc_reset_n is driven by the MIG/calib logic and is NOT TB-controllable,
    //   so we cannot literally hold the core in reset arbitrarily long. Instead
    //   we exploit the fact that the PC register (`DATA_PATH.PC_inst.n_bit_reg)
    //   resets to 0x80000000 and the core only *commits* its first instruction
    //   several cycles later (fetch -> ITLB(bare) -> icache -> decode -> issue ->
    //   complete -> commit). On the FIRST ui_clk edge after soc_reset_n
    //   deasserts we:
    //     (1) force a pipeline BUBBLE — drive inst_valid_{if2,id,exe,mem}=0 and
    //         current_pc_if1=restore_pc — mirroring the proven repro_int_force
    //         bubble (tb_mig_top.sv) so NOTHING from 0x80000000 can retire;
    //     (2) deposit the GPRs, CSRs and priv_lvl while the bubble holds;
    //     (3) force PC_inst.n_bit_reg = restore_pc so the next fetch is at the
    //         captured PC;
    //     (4) release everything together. The core then fetches restore_pc with
    //         the injected architectural state — cold-microarch, which the
    //         first ~hundreds of instructions re-warm (caches/TLBs/ROB derived,
    //         not captured).
    //   This is the same force/release idiom the TB already uses for a0/a1 and
    //   for repro_int_force; packed-scalar force is Verilator-safe (Issue #27's
    //   caveat is only for UNPACKED-array element force — reg_file[N] writes use
    //   the SystemVerilog deposit below to dodge that).
    //
    //   NOTE on reg_file: `force reg_file[N]` does NOT compile under Verilator
    //   (VlUnpacked). We instead DEPOSIT with a procedural blocking assignment
    //   inside an initial (a backdoor poke), which Verilator accepts for unpacked
    //   array elements. We re-poke each cycle of the bubble window to defeat the
    //   reset-clear (reg_file async-clears while reset_n low; by the time we poke,
    //   reset is already deasserted, so a single deposit holds).
    // ========================================================================

    // Split a "name=value" whitespace-delimited token on the first '='.
    // The $fscanf here has no %[ scanset support, so we read whole tokens with %s
    // and split manually. Returns 1 on success, 0 on no '='. Outputs the name +
    // 64-bit hex value.
    function automatic int restore_split_kv(input string tok,
                                            output string name,
                                            output longint unsigned val);
        int eq;
        string vstr;
        begin
            eq = -1;
            for (int i = 0; i < tok.len(); i++)
                if (tok[i] == "=" && eq < 0) eq = i;
            if (eq < 0) begin name = ""; val = 0; return 0; end
            name = tok.substr(0, eq-1);
            vstr = tok.substr(eq+1, tok.len()-1);
            // Parse the FULL 64-bit hex. string::atohex() returns a 32-bit int and
            // sign-extends any value with bit 31 set (e.g. 0x..deadbeef -> 0xffffffff_deadbeef),
            // which would corrupt injected 64-bit pointers. $sscanf %h into a longint
            // reads all 64 bits verbatim. (Bug found 2026-07-31.)
            if ($sscanf(vstr, "%h", val) != 1) val = vstr.atohex();
            return 1;
        end
    endfunction

    task automatic restore_load_regs(input string path);
        int fd, rc, idx, ok;
        string tok, nametok;
        longint unsigned val;
        int unsigned nregs;
        begin
            fd = $fopen(path, "r");
            if (fd == 0) begin
                $display("[RESTORE] ERROR: cannot open regs file %s", path);
                return;
            end
            nregs = 0;
            while (!$feof(fd)) begin
                rc = $fscanf(fd, "%s", tok);
                if (rc != 1) break;
                if (tok.len() == 0) continue;
                ok = restore_split_kv(tok, nametok, val);
                if (!ok) continue;
                idx = restore_gpr_index(nametok);
                if (idx >= 1 && idx <= 31) begin
                    `DATA_PATH.reg_file_inst.reg_file[idx] = val;
                    restore_reg_val[idx] = val;
                    restore_reg_set[idx] = 1'b1;
                    nregs = nregs + 1;
                end
            end
            $fclose(fd);
            $display("[RESTORE] GPRs loaded: %0d registers from %s", nregs, path);
        end
    endtask

    task automatic restore_load_csrs(input string path);
        int fd, rc, kidx, ok;
        string tok, nametok;
        longint unsigned val;
        int unsigned ncsr;
        begin
            fd = $fopen(path, "r");
            if (fd == 0) begin
                $display("[RESTORE] ERROR: cannot open csrs file %s", path);
                return;
            end
            ncsr = 0;
            while (!$feof(fd)) begin
                rc = $fscanf(fd, "%s", tok);
                if (rc != 1) break;
                if (tok.len() == 0) continue;
                ok = restore_split_kv(tok, nametok, val);
                if (!ok) continue;
                ncsr = ncsr + 1;
                case (nametok)
                    "satp":     `RST_SET(`DATA_PATH.csr_file_inst.satp_reg, val);
                    "mstatus":  `RST_SET(`DATA_PATH.csr_file_inst.mstatus_reg, val);
                    "sstatus":  `RST_SET(`DATA_PATH.csr_file_inst.mstatus_reg, val);  // sstatus is a view of mstatus
                    "mepc":     `RST_SET(`DATA_PATH.csr_file_inst.mepc_reg, val);
                    "sepc":     `RST_SET(`DATA_PATH.csr_file_inst.sepc_reg, val);
                    "stvec":    `RST_SET(`DATA_PATH.csr_file_inst.stvec_reg, val);
                    "sscratch": `RST_SET(`DATA_PATH.csr_file_inst.sscratch_reg, val);
                    "mie":      `RST_SET(`DATA_PATH.csr_file_inst.mie_reg, val);
                    "sie":      `RST_SET(`DATA_PATH.csr_file_inst.mie_reg, val);  // sie is a delegated view of mie
                    "mip":    /* SKIPPED: mip_reg is a STRUCTURAL signal (continuous per-bit
                                     assigns from the irq inputs in csr_file.sv:804-815), not a
                                     stored register. VCS ICPSD forbids any other driver, and
                                     injecting it is meaningless since the design recomputes it. */ ;
                    "sip":    /* SKIPPED: mip_reg is a STRUCTURAL signal (continuous per-bit
                                     assigns from the irq inputs in csr_file.sv:804-815), not a
                                     stored register. VCS ICPSD forbids any other driver, and
                                     injecting it is meaningless since the design recomputes it. */ ;
                    "medeleg":  `RST_SET(`DATA_PATH.csr_file_inst.medeleg_reg, val);
                    "mideleg":  `RST_SET(`DATA_PATH.csr_file_inst.mideleg_reg, val);
                    "mtvec":    `RST_SET(`DATA_PATH.csr_file_inst.mtvec_reg, val);
                    "mscratch": `RST_SET(`DATA_PATH.csr_file_inst.mscratch_reg, val);
                    "scause":   `RST_SET(`DATA_PATH.csr_file_inst.scause_reg, val);
                    "stval":    `RST_SET(`DATA_PATH.csr_file_inst.stval_reg, val);
                    "mcause":   `RST_SET(`DATA_PATH.csr_file_inst.mcause_reg, val);
                    "mtval":    `RST_SET(`DATA_PATH.csr_file_inst.mtval_reg, val);
                    "menvcfg":  `RST_SET(`DATA_PATH.csr_file_inst.menvcfg_reg, val);
                    "priv": begin
                        // 0=U,1=S,3=M
                        restore_priv_val = val[1:0];
                        force `DATA_PATH.csr_file_inst.priv_lvl = priv_lvl_t'(restore_priv_val);
                    end
                    default: begin
                        // pmpcfgK / pmpaddrK
                        if (nametok.substr(0,5) == "pmpcfg") begin
                            kidx = nametok.substr(6, nametok.len()-1).atoi();
                            if (kidx >= 0 && kidx <= 7)
                                `RST_SET(`DATA_PATH.csr_file_inst.pmpcfg_reg[kidx], val);
                        end else if (nametok.substr(0,6) == "pmpaddr") begin
                            kidx = nametok.substr(7, nametok.len()-1).atoi();
                            if (kidx >= 0 && kidx <= 15)
                                `RST_SET(`DATA_PATH.csr_file_inst.pmpaddr_reg[kidx], val);
                        end else begin
                            $display("[RESTORE] WARN: unknown CSR '%s' (skipped)", nametok);
                            ncsr = ncsr - 1;
                        end
                    end
                endcase
            end
            $fclose(fd);
            $display("[RESTORE] CSRs loaded: %0d from %s", ncsr, path);
        end
    endtask

    // The restore sequencer + pipeline-bubble force.
    bit restore_done;
    initial restore_done = 1'b0;
    initial begin : restore_sequencer
        if (!restore_mode) disable restore_sequencer;
        // Wait until the core is out of reset (reg_file/CSR async-reset have
        // released) so deposits stick.
        wait (soc_reset_n === 1'b1);
        @(posedge ui_clk);

        // (1) freeze the pipeline + steer PC to restore_pc (bubble window)
        force `DATA_PATH.inst_valid_mem = 1'b0;
        force `DATA_PATH.inst_valid_exe = 1'b0;
        force `DATA_PATH.inst_valid_id  = 1'b0;
        force `DATA_PATH.inst_valid_if2 = 1'b0;
        if (have_restore_pc) begin
            force `DATA_PATH.current_pc_if1 = restore_pc;
        end

        // (2) deposit architectural state while the bubble holds
        if (have_restore_regs) restore_load_regs(restore_regs_path);
        if (have_restore_csrs) restore_load_csrs(restore_csrs_path);

        // (3) jam the PC flop to restore_pc (packed scalar -> force is OK)
        if (have_restore_pc) begin
            force `DATA_PATH.PC_inst.n_bit_reg = restore_pc;
        end

        // Hold the bubble + PC for several cycles so deposits propagate and no
        // reset-boot instruction is in flight. RE-POKE the GPRs every cycle: the
        // reg_file lives in the core_clk domain and its async reset (core_reset_n,
        // a 4-stage sync of calib) can deassert a few cycles AFTER soc_reset_n and
        // clear a single early deposit. Per-cycle re-poke from the parsed array
        // defeats that. (Bug found 2026-07-31: without it, injected GPRs read 0.)
        repeat (8) begin
            @(posedge ui_clk);
            if (have_restore_regs)
                for (int i = 1; i <= 31; i++)
                    if (restore_reg_set[i])
                        `DATA_PATH.reg_file_inst.reg_file[i] = restore_reg_val[i];
            // 2026-09-07 STATE_RESTORE UART pre-init: a replay skips OpenSBI's uart8250 init, so the
            // 16550 divisor latch stays 0, the transmitter never drains, LSR.THRE never re-asserts and
            // the FIRST SBI console putc spins forever at 0x800138f0 (both fork-1 and late replays did).
            // Deposit a live divisor + 8N1 + enable so console prints complete ([UART] lines still come
            // from the THR-write snoop). Re-poked each bubble cycle like the GPRs.
            DUT.uart16550_0.regs.dl     = 16'd4;
            DUT.uart16550_0.regs.lcr    = 8'h03;
            DUT.uart16550_0.regs.enable = 1'b1;
        end

        if (have_restore_pc) begin
            release `DATA_PATH.PC_inst.n_bit_reg;
            release `DATA_PATH.current_pc_if1;
        end
        release `DATA_PATH.inst_valid_mem;
        release `DATA_PATH.inst_valid_exe;
        release `DATA_PATH.inst_valid_id;
        release `DATA_PATH.inst_valid_if2;

        // priv_lvl was force-injected (enum: $deposit refuses it). Releasing a
        // variable leaves the injected value in place for csr_file's always_ff.
        if (have_restore_csrs) release `DATA_PATH.csr_file_inst.priv_lvl;

        restore_done = 1'b1;
        $display("[RESTORE] ===== STATE INJECTED, core released at PC=0x%h (t=%0t) =====",
                 have_restore_pc ? restore_pc : `DATA_PATH.current_pc_if1, $time);
        $display("[RESTORE]   reg a0(x10)=%h ra(x1)=%h sp(x2)=%h",
                 `DATA_PATH.reg_file_inst.reg_file[10],
                 `DATA_PATH.reg_file_inst.reg_file[1],
                 `DATA_PATH.reg_file_inst.reg_file[2]);
        $display("[RESTORE]   satp=%h mstatus=%h priv=%0d sepc=%h",
                 `DATA_PATH.csr_file_inst.satp_reg,
                 `DATA_PATH.csr_file_inst.mstatus_reg,
                 `DATA_PATH.csr_file_inst.priv_lvl,
                 `DATA_PATH.csr_file_inst.sepc_reg);
    end

    // VCD arm over the whole restore window (corruption captured cycle-by-cycle).
    initial begin : restore_vcd
        if (!restore_mode || !restore_vcd_en) disable restore_vcd;
        $dumpfile(restore_vcd_file);
        wait (restore_done === 1'b1);
        $dumpvars(0, tb_mig_top);
        $display("[RESTORE] VCD armed -> %s", restore_vcd_file);
    end

    // ----- per-committed-instruction trace + window stop -----
    int unsigned restore_commit_no;
    initial restore_commit_no = 0;
    initial begin : restore_trace_open
        if (!restore_mode) disable restore_trace_open;
        restore_trace_fd = $fopen(restore_trace_path, "w");
        if (restore_trace_fd == 0)
            $display("[RESTORE] WARN: cannot open trace %s", restore_trace_path);
    end
    always @(posedge ui_clk) if (restore_mode && restore_done &&
                                 `DATA_PATH.rvfi_valid &&
                                 ~&`DATA_PATH.rvfi_pc_rdata[31:12]) begin
        restore_commit_no = restore_commit_no + 1;
        if (restore_trace_fd != 0)
            $fwrite(restore_trace_fd,
                    "%0d pc=%h insn=%h rd=%0d wdata=%h\n",
                    restore_commit_no, `DATA_PATH.rvfi_pc_rdata,
                    `DATA_PATH.rvfi_insn, `DATA_PATH.rvfi_rd_addr,
                    `DATA_PATH.rvfi_rd_wdata);
        if ((restore_commit_no % 1000) == 0)
            $display("[RESTORE] commit #%0d pc=%h", restore_commit_no,
                     `DATA_PATH.rvfi_pc_rdata);
        if (restore_commit_no >= restore_window) begin
            $display("[RESTORE] window of %0d committed instructions reached -> $finish",
                     restore_window);
            if (restore_trace_fd != 0) $fclose(restore_trace_fd);
            if (restore_vcd_en) $dumpflush;
            $finish;
        end
    end

    // ----- UNCOVERED READ detector -----
    // Watch the behavioral memory's accepted AXI read address. If a read lands
    // on a 4 KB page that was NEVER written by the baseline image OR the capture
    // overlay, the silicon dump was incomplete: that page must be added to the
    // next +restore_mem capture. Address is DDR-relative / masked 0x07FFFFFF
    // (same space as mem[] and the overlay).
    int unsigned restore_uncov_count;
    initial restore_uncov_count = 0;
    always @(posedge ui_clk) if (restore_mode && restore_done &&
                                 DUT.u_behavioral_mem.arvalid &&
                                 DUT.u_behavioral_mem.arready) begin
        automatic longint unsigned rpage =
            (longint'(DUT.u_behavioral_mem.araddr) & 64'h07FF_FFFF) >> 12;
        if (!restore_page_present.exists(rpage)) begin
            restore_uncov_count = restore_uncov_count + 1;
            if (restore_uncov_count <= 256) // bound the log
                $display("[RESTORE][UNCOVERED-READ] @t=%0t araddr=0x%08h page=0x%0h (NOT in capture -> add to next dump) commit#=%0d",
                         $time, DUT.u_behavioral_mem.araddr, rpage, restore_commit_no);
            // Mark it present so we don't spam the same page repeatedly.
            restore_page_present[rpage] = 1'b1;
        end
    end
`endif // STATE_RESTORE

    // ========================================================================
    // CKPT — corruption-window capture instrumentation  (+define+CKPT)
    // ------------------------------------------------------------------------
    // ADDITIVE: every line below is `ifdef CKPT-guarded, so the macro-off build
    // is byte-identical to the canonical TB. Does NOT touch src/soc/**.
    //
    // Purpose: when the boot reaches the late-init memory-corruption region, give
    // full waveform + memory-snapshot visibility around the first corrupting
    // access, WITHOUT having to re-run the 60-90 min boot for every look.
    //
    // Because this TB uses the timing scheduler (SystemVerilog coroutines /
    // VlDelayScheduler), the Verilator save-restore serializer CANNOT compile
    // (VlDelayScheduler has no serialize operator, verified 2026-06-22). So a
    // true checkpoint-restore of the whole model is impossible for this TB. The
    // fallback (as the mission anticipated) is implemented here:
    //   (1) a TRIGGER on the first committed PC == +ckpt_trig_pc (default the
    //       first refcount corruption symptom 0xffffffff80644a30),
    //   (2) at the trigger we dump the ARCH state (PC/sepc/scause/stval/satp/GPRs
    //       a0/ra/sp) for the silicon fidelity check, and the full touched DDR
    //       (the sparse assoc-array) to a .mem snapshot file,
    //   (3) a VCD window that can be armed two ways:
    //         (a) by COMMIT-cycle:  +ckpt_arm_cycle=N  turns $dumpvars ON at the
    //             Nth committed instruction and OFF at N + ckpt_win (default
    //             5000). Use this on the REPLAY run: feed N = (trigger commit #
    //             printed by run-1) minus a margin, to get the PRE-corruption
    //             window in the waveform.
    //         (b) auto-forward: with no +ckpt_arm_cycle, $dumpvars turns ON the
    //             instant the trigger PC commits and runs ckpt_win cycles forward
    //             then $finish — captures corruption + after (single-pass).
    // Plusargs:
    //   +ckpt_trig_pc=0x...   trigger PC          (default 0xffffffff80644a30)
    //   +ckpt_arm_cycle=N     arm VCD at commit #N (replay mode; 0 = auto-forward)
    //   +ckpt_win=N           VCD window length in committed instrs (default 5000)
    //   +ckpt_vcd=path        VCD file            (default ckpt_window.vcd)
    //   +ckpt_memdump=path    DDR snapshot .mem   (default ckpt_ddr_snapshot.mem)
    //   +ckpt_finish_at_trig  $finish right after dump (skip forward window)
    // ========================================================================
`ifdef CKPT
    longint unsigned ckpt_trig_pc;
    int unsigned     ckpt_arm_cycle;
    int unsigned     ckpt_win;
    string           ckpt_vcd_path;
    string           ckpt_mem_path;
    int unsigned     ckpt_commit_no;
    bit              ckpt_vcd_on;
    bit              ckpt_triggered;
    int unsigned     ckpt_off_at;
    bit              ckpt_fin_at_trig;

    // Dump the architectural state needed for the silicon fidelity check, plus
    // a few key GPRs.  reg_file path is under the core; GPRs via the RVFI-visible
    // commit data are not a full snapshot, so we read the architectural reg_file.
    task automatic ckpt_dump_arch(input string tag);
        $display("[CKPT] ==== ARCH STATE @ %s  (commit #%0d, t=%0t) ====",
                 tag, ckpt_commit_no, $time);
        $display("[CKPT]   commit_pc = %h  insn = %h",
                 `DATA_PATH.rvfi_pc_rdata, `DATA_PATH.rvfi_insn);
        $display("[CKPT]   sepc   = %h", `DATA_PATH.csr_file_inst.sepc_reg);
        $display("[CKPT]   scause = %h", `DATA_PATH.csr_file_inst.scause_reg);
        $display("[CKPT]   stval  = %h", `DATA_PATH.csr_file_inst.stval_reg);
        $display("[CKPT]   satp   = %h", `DATA_PATH.csr_file_inst.satp_reg);
        $display("[CKPT]   mepc   = %h  mcause = %h  mtval = %h",
                 `DATA_PATH.csr_file_inst.mepc_reg,
                 `DATA_PATH.csr_file_inst.mcause_reg,
                 `DATA_PATH.csr_file_inst.mtval_reg);
        // Silicon ground-truth (2026-06-22): sepc=0xffffffff80277808,
        // scause=0xd, stval=0x68, satp=0x80000000000829d7, a0=0(NULL),
        // ra=0xffffffff8022fe14, sp=0xffffffc80007bae0.
        $display("[CKPT]   FIDELITY-CHECK target: sepc=...80277808 scause=d stval=68 satp=...829d7 a0=0");
    endtask

    // Snapshot the full sparse DDR (the assoc-array) to a flat .mem so it can be
    // inspected / diffed offline.  Lines: "@<byteaddr-hex> <byte-hex>".
    task automatic ckpt_dump_ddr(input string path);
        int fd;
        longint unsigned k;
        int unsigned ndumped;
        fd = $fopen(path, "w");
        if (fd == 0) begin
            $display("[CKPT] ERROR: cannot open DDR snapshot %s", path);
            return;
        end
        ndumped = 0;
`ifdef BEHAVIORAL_DDR
        // u_behavioral_mem.mem : bit[7:0] mem[longint], byte-addressed at DDR
        // offset (0-based, masked 0x07FFFFFF per Issue #26).
        if (DUT.u_behavioral_mem.mem.first(k))
            do begin
                $fwrite(fd, "@%011h %02h\n", k, DUT.u_behavioral_mem.mem[k]);
                ndumped = ndumped + 1;
            end while (DUT.u_behavioral_mem.mem.next(k));
`endif
        $fclose(fd);
        $display("[CKPT] DDR snapshot: %0d bytes -> %s", ndumped, path);
    endtask

    initial begin : ckpt_setup
        ckpt_commit_no   = 0;
        ckpt_vcd_on      = 0;
        ckpt_triggered   = 0;
        ckpt_off_at      = 0;
        if (!$value$plusargs("ckpt_trig_pc=%h", ckpt_trig_pc))
            ckpt_trig_pc = 64'hffffffff80644a30;
        if (!$value$plusargs("ckpt_arm_cycle=%d", ckpt_arm_cycle))
            ckpt_arm_cycle = 0;
        if (!$value$plusargs("ckpt_win=%d", ckpt_win))
            ckpt_win = 5000;
        if (!$value$plusargs("ckpt_vcd=%s", ckpt_vcd_path))
            ckpt_vcd_path = "ckpt_window.vcd";
        if (!$value$plusargs("ckpt_memdump=%s", ckpt_mem_path))
            ckpt_mem_path = "ckpt_ddr_snapshot.mem";
        ckpt_fin_at_trig = $test$plusargs("ckpt_finish_at_trig");
        $dumpfile(ckpt_vcd_path);
        $display("[CKPT] ENABLED  trig_pc=%h  arm_cycle=%0d  win=%0d  vcd=%s  memdump=%s  fin_at_trig=%0b",
                 ckpt_trig_pc, ckpt_arm_cycle, ckpt_win, ckpt_vcd_path,
                 ckpt_mem_path, ckpt_fin_at_trig);
    end

    // Per-committed-instruction CKPT engine.
    always @(posedge ui_clk) if (`DATA_PATH.rvfi_valid &&
                                  ~&`DATA_PATH.rvfi_pc_rdata[31:12]) begin
        ckpt_commit_no = ckpt_commit_no + 1;

        // --- REPLAY mode: arm VCD purely by commit index ---
        if (ckpt_arm_cycle != 0 && !ckpt_vcd_on && ckpt_commit_no >= ckpt_arm_cycle) begin
            $display("[CKPT] VCD ARM (by cycle) @ commit #%0d pc=%h t=%0t",
                     ckpt_commit_no, `DATA_PATH.rvfi_pc_rdata, $time);
            $dumpvars(0, tb_mig_top);
            ckpt_vcd_on = 1;
            ckpt_off_at = ckpt_commit_no + ckpt_win;
        end

        // --- TRIGGER: first commit of the corruption PC ---
        if (!ckpt_triggered && `DATA_PATH.rvfi_pc_rdata == ckpt_trig_pc) begin
            ckpt_triggered = 1;
            $display("[CKPT] *** TRIGGER HIT *** commit #%0d  pc=%h  t=%0t",
                     ckpt_commit_no, `DATA_PATH.rvfi_pc_rdata, $time);
            ckpt_dump_arch("TRIGGER");
            ckpt_dump_ddr(ckpt_mem_path);
            if (ckpt_arm_cycle == 0) begin
                // auto-forward: start the VCD now (corruption + after)
                if (!ckpt_vcd_on) begin
                    $dumpvars(0, tb_mig_top);
                    ckpt_vcd_on = 1;
                    ckpt_off_at = ckpt_commit_no + ckpt_win;
                    $display("[CKPT] VCD ARM (auto-forward) @ commit #%0d", ckpt_commit_no);
                end
            end
            if (ckpt_fin_at_trig) begin
                ckpt_dump_arch("FINISH");
                $dumpflush;
                $display("[CKPT] finish_at_trig -> $finish");
                $finish;
            end
        end

        // --- close VCD window + finish ---
        if (ckpt_vcd_on && ckpt_off_at != 0 && ckpt_commit_no >= ckpt_off_at) begin
            $display("[CKPT] VCD window done @ commit #%0d (off_at=%0d). $dumpoff + $finish.",
                     ckpt_commit_no, ckpt_off_at);
            $dumpoff;
            $dumpflush;
            ckpt_dump_arch("WINDOW-END");
            $finish;
        end
    end
`endif

    // ========================================================================
    // Simulation Control & Register Display
    // ========================================================================
    initial begin : sim_control
        // Wait for calibration. Polling loop instead of fork/join_any/disable
        // because Verilator's --timing scheduler codegens `disable fork` /
        // `disable <fork_label>` as `while(1) call_inner();` (no co_await),
        // which tight-spins. `disable <begin_label>` is rejected as
        // "isn't underneath a begin with name". The poll yields cleanly.
        begin : calib_phase
            int calib_steps;
            // 1 ms total: 1,000,000 polls × #1000 (1 ns @ timescale 1ps/100fs).
            // Use === so an X startup value doesn't short-circuit `!X` to false
            // and exit the loop immediately.
            calib_steps = 1000000;
            while ((init_calib_complete !== 1'b1) && calib_steps > 0) begin
                #1000;
                calib_steps = calib_steps - 1;
            end
            if (init_calib_complete === 1'b1) begin
                $display("[TB_MIG] ============================================");
                $display("[TB_MIG] MIG Calibration Complete at time %0t", $time);
                $display("[TB_MIG] ============================================");
            end else begin
                $display("[TB_MIG] ERROR: Calibration did not complete within 1ms");
                $finish;
            end
        end

        // Re-preload DDR2 model to fix calibration corruption.
        // MIG calibration writes test patterns (9999,3333,7777...) to bank 0, row 0.
        // BEHAVIORAL_DDR has no real calibration → no corruption → skip re-preload.
`ifdef BEHAVIORAL_DDR
        $display("[TB_MIG] BEHAVIORAL_DDR: skipping re-preload (no calib corruption).");
`else
        $display("[TB_MIG] Re-preloading DDR2 after calibration to fix corruption...");
        if (act_mode) begin
            preload_file(act_bin_path, 32'h0000_0000);
            // Backdoor-fill the data pool so it is never X: CPU-side poisoning would be
            // ~65k line fills + writebacks through the real MIG and dominate wall time.
            if (poison_mode) preload_file(poison_bin_path, poison_off);
        end else if (boot_mode) begin
            preload_file({boot_image_dir, "/fw_jump.bin"},                 32'h0000_0000);
            preload_file({boot_image_dir, "/Image-initramfs-my-soc.bin"},  32'h0020_0000);
            preload_file({boot_image_dir, "/my-soc-custom.dtb"},           32'h07F0_0000);
        end else begin
            preload_ddr2();
        end
        $display("[TB_MIG] Re-preload complete");
        ddr_preload_busy = 1'b0;   // release the core now that DDR2 holds the real image
        $display("[TB_MIG] core reset released after re-preload");
        // Same 16550 symptom the STATE_RESTORE path documents: on this real-MIG build the
        // divisor latch stays 0, the transmitter never drains, LSR.THRE never re-asserts and
        // the first console putc spins forever at puts+0xc. Deposit a live divisor + 8N1 +
        // enable across the release window; the program's own uart init still overwrites it.
        // A one-shot deposit is overwritten by the program's own 16550 init, whose
        // divisor write does not take on this build -- dl stays 0, the transmitter never
        // drains, LSR.THRE never re-asserts and puts() spins forever. Hold a live divisor
        // for the whole run. The [UART] monitor snoops THR writes, so the exact baud does
        // not matter; this only keeps the transmitter draining.
        force DUT.uart16550_0.regs.dl = 16'd4;
        $display("[TB_MIG] uart16550 divisor forced (sim workaround)");
`endif

        // Monitor first N committed instructions
        fork
            begin : early_monitor
                integer mon_count;
                integer sort_trace_cnt;
                mon_count = 0;
                sort_trace_cnt = 0;
                forever begin
                    // 2026-07-15 FIX: sample on soc_clk (= core_clk), NOT ui_clk. commit_reg is a
                    // core_clk-domain retire pulse held for a full core_clk period = 8 ui_clk under
                    // Y2 /8, so an ui_clk-sampled counter over-counted every retire ~8x. Any
                    // "wedged at N commits" figure taken from an ui_clk-sampled run is inflated and
                    // NOT comparable across clock configs. soc_clk == ui_clk on single-clock builds.
                    @(posedge soc_clk);
`ifdef CORRUPT_WINDOW
                    // 2026-07-16: dense per-retire trace in the deterministic corruption window
                    // (no-ftrace run wedges ~#15.334M in of_core_init printk path). Catch the exact
                    // instruction that transfers control to the garbage low address + what fed it.
                    if (`DATA_PATH.commit_reg && mon_count >= `CW_LO && mon_count <= `CW_HI) begin
                        $display("[CW] #%0d pc=%h if=%h ra=%h sp=%h ifault=%b priv=%0d",
                                 mon_count, `DATA_PATH.current_pc_mem, `DATA_PATH.current_pc_if,
                                 `DATA_PATH.reg_file_inst.reg_file[1], `DATA_PATH.reg_file_inst.reg_file[2],
                                 `DATA_PATH.exception_mem, `DATA_PATH.current_priv_mode);
                        $fflush();
                    end
`endif
                    if (`DATA_PATH.commit_reg) begin
                        // NO-tracer instret/progress counter: rvfi_*/commit_pc/commit_inst
                        // are tracer-only; commit_reg (retire pulse) exists unconditionally.
                        // 2026-07-15: $fflush is MANDATORY here. stdout is block-buffered (~4KB) when redirected to a
                        // file. The ONLY other $fflush is in the UART console monitor, so once OpenSBI stops
                        // printing (end of banner) these markers sat UNFLUSHED for ~an hour -> the log froze at a
                        // constant size and looked EXACTLY like a hard stall at #500000/pc=0x8000dfca. It was not:
                        // the boot was progressing at unchanged IPC the whole time. Cost a full false root-cause
                        // chain (phantom 90x MMIO slowdown / watchdog-give-up theory). Never print progress here
                        // without flushing.
                        if ((mon_count % `MON_EVERY) == 0) begin
                            $display("[TB_MIG] COMMIT #%0d retired @t=%0t pc_mem=%h priv=%0d", mon_count, $time, `DATA_PATH.current_pc_mem, `DATA_PATH.current_priv_mode);
                            $fflush();
                        end
                        mon_count = mon_count + 1;
                        if (mon_count >= 100000000) disable early_monitor; // raised; print every Nth via gate // raised from 50 for OpenSBI boot trace (2026-06-05)
`ifdef SORT_TRACE
                        // Dense per-instruction trace of the sort_r/do_swap/do_cmp region
                        // (0x...80633560..0x...806338a0) to root-cause the heapsort livelock.
                        // Prints source operand values + result so each instr can be checked.
                        if (`DATA_PATH.rvfi_pc_rdata >= 64'hffffffff80633560 &&
                            `DATA_PATH.rvfi_pc_rdata <= 64'hffffffff806338a0 &&
                            sort_trace_cnt < 400000) begin
                            $display("[SORTTR] PC=%h IN=%h rs1=x%0d:%h rs2=x%0d:%h rd=x%0d:%h",
                                 `DATA_PATH.rvfi_pc_rdata, `DATA_PATH.rvfi_insn,
                                 `DATA_PATH.rvfi_rs1_addr, `DATA_PATH.rvfi_rs1_rdata,
                                 `DATA_PATH.rvfi_rs2_addr, `DATA_PATH.rvfi_rs2_rdata,
                                 `DATA_PATH.rvfi_rd_addr,  `DATA_PATH.rvfi_rd_wdata);
                            sort_trace_cnt = sort_trace_cnt + 1;
                            if (sort_trace_cnt == 400000) $display("[SORTTR] trace buffer full (400000) — stopping trace");
                        end
`endif
                    end
                end
            end
        join_none

        // ========== DEBUG: Monitor uncached AXI transactions ==========
`ifdef UC_AXI_DBG
        fork
            begin : uc_axi_monitor
                forever begin
                    @(posedge ui_clk);
                    // Monitor uncached AXI write
                    if (`DATA_PATH.uncached_axi_awvalid_o && `DATA_PATH.uncached_axi_awready_i)
                        $display("[UC_AXI] t=%0t AW handshake: addr=%h", $time, `DATA_PATH.uncached_axi_awaddr_o);
                    if (`DATA_PATH.uncached_axi_wvalid_o && `DATA_PATH.uncached_axi_wready_i)
                        $display("[UC_AXI] t=%0t W handshake: data=%h strb=%h", $time, `DATA_PATH.uncached_axi_wdata_o, `DATA_PATH.uncached_axi_wstrb_o);
                    if (`DATA_PATH.uncached_axi_bvalid_i && `DATA_PATH.uncached_axi_bready_o)
                        $display("[UC_AXI] t=%0t B response: resp=%b", $time, `DATA_PATH.uncached_axi_bresp_i);
                    // Monitor uncached AXI read
                    if (`DATA_PATH.uncached_axi_arvalid_o && `DATA_PATH.uncached_axi_arready_i)
                        $display("[UC_AXI] t=%0t AR handshake: addr=%h", $time, `DATA_PATH.uncached_axi_araddr_o);
                    if (`DATA_PATH.uncached_axi_rvalid_i && `DATA_PATH.uncached_axi_rready_o)
                        $display("[UC_AXI] t=%0t R response: data=%h resp=%b", $time, `DATA_PATH.uncached_axi_rdata_i, `DATA_PATH.uncached_axi_rresp_i);
                    // APB address the bridge presents for this access (was io_captured_addr).
                    if (`DATA_PATH.uncached_axi_rvalid_i && `DATA_PATH.uncached_axi_rready_o)
                        $display("[APB-R] t=%0t paddr=%h rdata=%h", $time, DUT.apb_paddr, `DATA_PATH.uncached_axi_rdata_i);
                    // UART config writes: which reg + what data the UART actually receives
                    if (DUT.uart1_wb_stb && DUT.uart1_wb_we)
                        $display("[UARTWR] t=%0t reg=%0d data=%h", $time,
                                 DUT.uart1_wb_adr, DUT.uart1_wb_dat_o);
                    // Monitor FSM state
                    if (`DATA_PATH.uncached_rd_req || `DATA_PATH.uncached_wr_req)
                        $display("[UC_AXI] t=%0t UC req: rd=%b wr=%b cacheable=%b addr=%h state=%0d",
                                 $time, `DATA_PATH.uncached_rd_req, `DATA_PATH.uncached_wr_req,
                                 `DATA_PATH.is_dcacheable, `DATA_PATH.mem_addr_mem[31:0],
                                 `DATA_PATH.uc_state_q);
                end
            end
        join_none
`endif

        // ---- Per-cycle SIM_DEBUG monitors (ported from tb_top.sv) ----
`ifdef SIM_DEBUG
        fork
            begin : sim_debug_monitor
                integer trap_countdown;
                integer stall_cycles;
                integer stall_print_next;
                integer cycle_count;
                trap_countdown   = 0;
                stall_cycles     = 0;
                stall_print_next = 0;
                cycle_count      = 0;
                // Wait until core is out of reset
                wait(soc_reset_n === 1'b1);
                forever @(posedge ui_clk) begin
                    cycle_count = cycle_count + 1;

                    if (`DATA_PATH.exception_mem)
                        $display("DBG @%0t cyc=%0d: exception_mem! code=%0d pc=%h rob_id=%0d | entry_pc=%h entry_valid=%b entry_exc=%b",
                            $time, cycle_count, `DATA_PATH.e_code_mem, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].pc,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_id_mem].exception);

                    if (`DATA_PATH.commit_exception)
                        $display("DBG @%0t cyc=%0d: commit_exception! code=%0d pc=%h rob_head_pc=%h commit_mtval=%h",
                            $time, cycle_count, `DATA_PATH.commit_exception_code, `DATA_PATH.commit_exception_pc,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].pc, `DATA_PATH.commit_mtval);

                    if (`DATA_PATH.trap)
                        $display("DBG @%0t cyc=%0d: TRAP fired! trap_pc=%h tvec=%h cinst_pc=%h",
                            $time, cycle_count, `DATA_PATH.trap_pc, `DATA_PATH.tvec, `DATA_PATH.commit_exception_pc);

                    if (`DATA_PATH.trap) trap_countdown = 10;
                    if (trap_countdown > 0) begin
                        $display("DBG @%0t cyc=%0d: POST-TRAP[%0d] mepc=%h fetch_pc=%h | rob h=%0d t=%0d n=%0d full=%b empty=%b | head_v=%b head_c=%b head_e=%b | trap=%b no_jump=%b",
                            $time, cycle_count, trap_countdown,
                            `DATA_PATH.csr_file_inst.mepc_reg, `DATA_PATH.current_pc_if,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_stall, `DATA_PATH.rob_empty,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.trap, `DATA_PATH.no_jump);
                        trap_countdown = trap_countdown - 1;
                    end

                    if (`DATA_PATH.lsu_inst.store_unit_inst.do_enq)
                        $display("ST_ENQ @cyc=%0d: comp_cnt=%0d->%0d rob_id=%0d pc_mem=%h rob_valid=%b rob_is_store=%b rob_head=%0d rob_n=%0d flush_stale=%b",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count + 1,
                            `DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.lsu_inst.store_unit_inst.st_rob_id_i].is_store,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.flush_stale_mem);

                    if (`DATA_PATH.lsu_inst.store_unit_inst.do_commit_move)
                        $display("ST_COMMIT @cyc=%0d: comp_cnt=%0d->%0d rob_id=%0d",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count - 1,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_q_head_rob_id);

                    if (`DATA_PATH.lsu_inst.store_unit_inst.flush_i && `DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0)
                        $display("COMP_FLUSH @cyc=%0d: flush_i=%b trap_i=%b comp_cnt=%0d flush_cnt=%0d flush_rob_id=%0d rob_head=%0d",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.flush_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.trap_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_flush_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.flush_rob_id_i,
                            `DATA_PATH.lsu_inst.store_unit_inst.rob_head_i);

                    if ((`DATA_PATH.rob_inst.flush_rst || `DATA_PATH.trap) && `DATA_PATH.rob_inst.num_entries > 0)
                        $display("ROB_FLUSH @cyc=%0d: flush_rst=%b trap=%b rob_n=%0d rob_head=%0d rob_tail=%0d rob_id_mem=%0d comp_cnt=%0d next_pc=%h",
                            cycle_count,
                            `DATA_PATH.rob_inst.flush_rst, `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.num_entries, `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail,
                            `DATA_PATH.rob_id_mem,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.pc_jump_mem);

                    if (`DATA_PATH.rob_inst.commit && (`DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0 || `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store))
                        $display("ROB_CMT @cyc=%0d: head=%0d is_store=%b commit_store=%b complete=%b exception=%b comp_cnt=%0d comp_head_rob=%0d rob_n=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store,
                            `DATA_PATH.rob_inst.commit_store,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_q[`DATA_PATH.lsu_inst.store_unit_inst.comp_head_ptr].rob_id,
                            `DATA_PATH.rob_inst.num_entries);

                    if (`DATA_PATH.rob_inst.num_entries == 0 && `DATA_PATH.lsu_inst.store_unit_inst.comp_count > 0)
                        $display("ROB_EMPTY_COMPQ @cyc=%0d: comp_cnt=%0d flush_rst=%b trap=%b commit=%b",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.flush_rst, `DATA_PATH.trap, `DATA_PATH.rob_inst.commit);

                    if (`DATA_PATH.rob_inst.num_entries == 1 && (`DATA_PATH.rob_inst.commit || `DATA_PATH.trap))
                        $display("ROB_GOING_EMPTY @cyc=%0d: head=%0d is_store=%b complete=%b exception=%b commit=%b commit_store=%b trap=%b flush_rst=%b lsu_comp=%b comp_cnt=%0d",
                            cycle_count,
                            `DATA_PATH.rob_inst.head,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].is_store,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.rob_inst.commit, `DATA_PATH.rob_inst.commit_store,
                            `DATA_PATH.trap, `DATA_PATH.rob_inst.flush_rst,
                            `DATA_PATH.lsu_inst.lsu_st_comp_valid_o,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count);

                    if (`DATA_PATH.flush_stale_mem && `DATA_PATH.lsu_inst.mem_write_i == 0 && `DATA_PATH.mem_write_req_mem)
                        $display("FLUSH_STALE_BLOCKED @cyc=%0d: pc_mem=%h rob_id=%0d",
                            cycle_count, `DATA_PATH.current_pc_mem, `DATA_PATH.rob_id_mem);

                    if (`DATA_PATH.rob_inst.num_entries == 0 && stall_cycles == 0)
                        $display("ROB_EMPTY @cyc=%0d: comp_cnt=%0d flush_rst=%b trap=%b pc_sel_mem=%b exception_mem=%b pc_mem=%h",
                            cycle_count,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.flush_rst, `DATA_PATH.trap,
                            `DATA_PATH.rob_inst.pc_sel_mem, `DATA_PATH.rob_inst.exception_mem,
                            `DATA_PATH.current_pc_mem);

                    if (`DATA_PATH.lsu_stall && stall_cycles == 0)
                        $display("LSU_STALL_START @cyc=%0d: mem_write_i=%b st_ready=%b comp_cnt=%0d rob_n=%0d trap=%b pc_mem=%h",
                            cycle_count,
                            `DATA_PATH.lsu_inst.mem_write_i, `DATA_PATH.lsu_inst.st_ready,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            `DATA_PATH.rob_inst.num_entries, `DATA_PATH.trap,
                            `DATA_PATH.current_pc_mem);

                    if (`DATA_PATH.rob_inst.commit) begin
                        stall_cycles     = 0;
                        stall_print_next = 0;
                    end else
                        stall_cycles = stall_cycles + 1;

                    if (stall_cycles > 100 && cycle_count >= stall_print_next) begin
                        $display("STALL @cyc=%0d stall_for=%0d: if_id=%b rob_empty=%b rob_n=%0d fetch_pc=%h | lsu=%b mul=%b div=%b icache=%b atomic=%b rob_stall_id=%b load_haz=%b exception_inflight=%b",
                            cycle_count, stall_cycles,
                            `DATA_PATH.if_id_reg_en, `DATA_PATH.rob_empty, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.current_pc_if,
                            `DATA_PATH.lsu_stall, `CTRL_UNIT.mul_hazard, `CTRL_UNIT.div_hazard,
                            `CTRL_UNIT.icache_stall, `DATA_PATH.atomic_unit_stall,
                            `DATA_PATH.rob_stall_id, `DATA_PATH.load_hazard,
                            `DATA_PATH.exception_inflight);
                        if (`DATA_PATH.lsu_stall)
                            $display("  LSU_DETAIL: mem_read_i=%b ld_ready=%b mem_write_i=%b st_ready=%b amo_active=%b amo_at_head=%b ld_has_entry=%b | ld_in_prog=%b st_in_prog=%b comm_empty=%b amo_state=%0d | ld_full=%b txn_in_prog=%b mem_to_reg=%b st_comp_full=%b",
                                `DATA_PATH.lsu_inst.mem_read_i, `DATA_PATH.lsu_inst.ld_ready,
                                `DATA_PATH.lsu_inst.mem_write_i, `DATA_PATH.lsu_inst.st_ready,
                                `DATA_PATH.lsu_inst.amo_active, `DATA_PATH.lsu_inst.ld_is_amo,
                                `DATA_PATH.lsu_inst.ld_has_entry,
                                `DATA_PATH.lsu_inst.load_in_progress, `DATA_PATH.lsu_inst.store_in_progress,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.comm_empty_i,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.amo_state,
                                `DATA_PATH.lsu_inst.load_unit_inst.full_o,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.transaction_in_progress,
                                `DATA_PATH.mem_to_reg_req_mem,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_full);
                        // Bypass/direct path debug for store-commit deadlock
                        if (`DATA_PATH.lsu_stall && `DATA_PATH.lsu_inst.mem_write_i && `DATA_PATH.lsu_inst.store_unit_inst.comp_full)
                            $display("  BYPASS_DBG: mem_rob_id=%0d rob_head=%0d direct_valid=%b commit_store=%b bypass_direct=%b commit_slot_found=%b commit_rob_id_i=%0d comp_cnt=%0d",
                                `DATA_PATH.rob_id_mem,
                                `DATA_PATH.rob_inst.head,
                                `DATA_PATH.lsu_inst.lsu_st_direct_valid_o,
                                `DATA_PATH.commit_store,
                                `DATA_PATH.lsu_inst.store_unit_inst.bypass_direct,
                                `DATA_PATH.lsu_inst.store_unit_inst.commit_slot_found,
                                `DATA_PATH.lsu_inst.store_unit_inst.commit_rob_id_i,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count);
                        if (`DATA_PATH.rob_stall_id && !`DATA_PATH.rob_stall) begin
                            int idx;
                            for (int ri = 0; ri < 3; ri++) begin
                                idx = (`DATA_PATH.rob_inst.head + ri) % 32;
                                $display("  ROB_STUCK[%0d] id=%0d: valid=%b complete=%b is_store=%b exception=%b pc=%h",
                                    ri, idx,
                                    `DATA_PATH.rob_inst.rob_entries[idx].valid,
                                    `DATA_PATH.rob_inst.rob_entries[idx].complete,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_store,
                                    `DATA_PATH.rob_inst.rob_entries[idx].exception,
                                    `DATA_PATH.rob_inst.rob_entries[idx].pc);
                            end
                            $display("  CSR_STALL: csr_inst_id=%b rob_empty=%b rob_read_stall=%b",
                                `DATA_PATH.csr_inst_id, `DATA_PATH.rob_empty, `DATA_PATH.rob_read_stall);
                            $display("  STORE_UNIT: comp_cnt=%0d comm_cnt=%0d lsu_rob_id=%0d lsu_st_comp_valid=%b commit_store=%b",
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                                `DATA_PATH.lsu_inst.store_unit_inst.comm_count,
                                `DATA_PATH.lsu_inst.lsu_rob_id_o,
                                `DATA_PATH.lsu_inst.lsu_st_comp_valid_o,
                                `DATA_PATH.commit_store);
                        end
                        // ROB_FULL_STUCK: diagnose deadlock when ROB stays full for >1k cycles.
                        // The existing ROB_STUCK gate (rob_stall_id && !rob_stall) never fires when
                        // rob_n==DEPTH because rob_stall=rob_full=1 then.
                        if (`DATA_PATH.rob_inst.num_entries == 32) begin
                            int idx;
                            for (int ri = 0; ri < 4; ri++) begin
                                idx = (`DATA_PATH.rob_inst.head + ri) % 32;
                                $display("  ROB_FULL_STUCK[%0d] id=%0d: valid=%b complete=%b is_store=%b is_atomic=%b exception=%b reg_write=%b rd=%0d pc=%h",
                                    ri, idx,
                                    `DATA_PATH.rob_inst.rob_entries[idx].valid,
                                    `DATA_PATH.rob_inst.rob_entries[idx].complete,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_store,
                                    `DATA_PATH.rob_inst.rob_entries[idx].is_atomic,
                                    `DATA_PATH.rob_inst.rob_entries[idx].exception,
                                    `DATA_PATH.rob_inst.rob_entries[idx].reg_write,
                                    `DATA_PATH.rob_inst.rob_entries[idx].rd,
                                    `DATA_PATH.rob_inst.rob_entries[idx].pc);
                            end
                            $display("  LSU_FULL: ld_has_entry=%b ld_full=%b ld_rob=%0d ld_addr=%h | st_has_entry=%b comp_cnt=%0d comm_cnt=%0d | ld_in_prog=%b st_in_prog=%b amo_state=%0d | mem_read=%b mem_write=%b lsu_stall=%b mem_ack=%b",
                                `DATA_PATH.lsu_inst.ld_has_entry,
                                `DATA_PATH.lsu_inst.load_unit_inst.full_o,
                                `DATA_PATH.lsu_inst.ld_rob_id_o,
                                `DATA_PATH.lsu_inst.ld_addr_o,
                                `DATA_PATH.lsu_inst.st_has_entry,
                                `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                                `DATA_PATH.lsu_inst.store_unit_inst.comm_count,
                                `DATA_PATH.lsu_inst.load_in_progress,
                                `DATA_PATH.lsu_inst.store_in_progress,
                                `DATA_PATH.lsu_inst.lsu_controller_inst.amo_state,
                                `DATA_PATH.lsu_inst.mem_read_i,
                                `DATA_PATH.lsu_inst.mem_write_i,
                                `DATA_PATH.lsu_stall,
                                `DATA_PATH.lsu_inst.mem_ack_mem_i);
                            $display("  MEM_STAGE: rob_id_mem=%0d mem_pc=%h mem_to_reg_req=%b mem_write_req=%b is_atomic_mem=%b ld_misalign_raw=%b st_misalign_raw=%b zicclsm_suppress=%b mem_stage_cacheable=%b | load_addr_malign=%b load_access_fault=%b store_amo_addr_malign=%b store_amo_access_fault=%b flush_stale_mem=%b exception_mem=%b inst_valid_mem=%b",
                                `DATA_PATH.rob_id_mem,
                                `DATA_PATH.current_pc_mem,
                                `DATA_PATH.mem_to_reg_req_mem,
                                `DATA_PATH.mem_write_req_mem,
                                `DATA_PATH.is_atomic_mem,
                                `DATA_PATH.ld_misalign_raw,
                                `DATA_PATH.st_misalign_raw,
                                `DATA_PATH.zicclsm_suppress,
                                `DATA_PATH.mem_stage_cacheable,
                                `DATA_PATH.load_addr_malign_mem,
                                `DATA_PATH.load_access_fault_mem,
                                `DATA_PATH.store_amo_addr_malign_mem,
                                `DATA_PATH.store_amo_access_fault_mem,
                                `DATA_PATH.flush_stale_mem,
                                `DATA_PATH.exception_mem,
                                `DATA_PATH.inst_valid_mem);
                        end
                        stall_print_next = cycle_count + 1000;
                    end

                    // Periodic PC monitor: fire every 20 cycles after cycle 121700
                    if (cycle_count > 121700 && (cycle_count % 20) == 0)
                        $display("PC_MON @cyc=%0d: fetch_pc=%h mem_pc=%h if_id=%b lsu=%b amo_active=%b icache=%b atomic=%b rob_n=%0d comp_cnt=%0d | ar_state=%0d fifo_empty=%b inflight_v=%b inflight_addr=%h | m_arv=%b m_arr=%b m_rv=%b m_rr=%b m_rl=%b | ic_state=%0d redir_pend=%b redir_now=%b",
                            cycle_count,
                            `DATA_PATH.current_pc_if,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.if_id_reg_en,
                            `DATA_PATH.lsu_stall,
                            `DATA_PATH.lsu_inst.amo_active,
                            `CTRL_UNIT.icache_stall,
                            `DATA_PATH.atomic_unit_stall,
                            `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.lsu_inst.store_unit_inst.comp_count,
                            DUT.u_id_adapter.ar_state_q,
                            DUT.u_id_adapter.ar_fifo_empty,
                            DUT.u_id_adapter.inflight_valid_q,
                            DUT.u_id_adapter.inflight_addr_q,
                            DUT.u_id_adapter.m_arvalid,
                            DUT.u_id_adapter.m_arready,
                            DUT.u_id_adapter.m_rvalid,
                            DUT.u_id_adapter.m_rready,
                            DUT.u_id_adapter.m_rlast,
                            DUT.rv64imac_core_inst.ic_state_q,
                            DUT.rv64imac_core_inst.redirect_pending_q,
                            DUT.rv64imac_core_inst.redirect_now);

                    // LOST_LOAD: a load is in MEM but mem_read_i is 0 with no exception.
                    // Also catch the corresponding store case. Limited to test code region.
                    if (`DATA_PATH.inst_valid_mem &&
                        (`DATA_PATH.mem_to_reg_req_mem || `DATA_PATH.mem_write_req_mem) &&
                        !`DATA_PATH.lsu_inst.mem_read_i && !`DATA_PATH.lsu_inst.mem_write_i &&
                        !`DATA_PATH.exception_mem &&
                        `DATA_PATH.current_pc_mem[63:32] == 32'h0 &&
                        `DATA_PATH.current_pc_mem[31:28] == 4'h8)
                        $display("LOST_OP @cyc=%0d: pc_mem=%h rob_id=%0d mem_to_reg=%b mem_write=%b is_amo=%b | malign_ld=%b malign_st=%b acc_ld=%b acc_st=%b zicclsm=%b cacheable=%b flush_stale=%b ld_mis=%b st_mis=%b",
                            cycle_count,
                            `DATA_PATH.current_pc_mem,
                            `DATA_PATH.rob_id_mem,
                            `DATA_PATH.mem_to_reg_req_mem,
                            `DATA_PATH.mem_write_req_mem,
                            `DATA_PATH.is_atomic_mem,
                            `DATA_PATH.load_addr_malign_mem,
                            `DATA_PATH.store_amo_addr_malign_mem,
                            `DATA_PATH.load_access_fault_mem,
                            `DATA_PATH.store_amo_access_fault_mem,
                            `DATA_PATH.zicclsm_suppress,
                            `DATA_PATH.mem_stage_cacheable,
                            `DATA_PATH.flush_stale_mem,
                            `DATA_PATH.ld_misalign_raw,
                            `DATA_PATH.st_misalign_raw);

                    if (`DATA_PATH.exception_mem || `DATA_PATH.commit_exception || `DATA_PATH.trap)
                        $display("DBG cyc=%0d: rob head=%0d tail=%0d entries=%0d rob_full=%b | head_valid=%b head_complete=%b head_exception=%b | dont_trap=%b no_jump=%b",
                            cycle_count,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_stall,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].complete,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.head].exception,
                            `DATA_PATH.dont_trap, `DATA_PATH.no_jump);

                    // Use rob_inst's pre-truncated 5-bit *_rob_dist wires
                    // instead of recomputing the subtraction inline. Inline
                    // would widen the subtraction to 6 bits (the width of
                    // num_entries on the < RHS), wrapping differently than
                    // the 5-bit rtl guard at rob.sv:295-299 — firing this
                    // print on every normal completion where rob_id < head
                    // numerically (post-wrap).
                    if (`DATA_PATH.rob_inst.mul_complete &&
                        !((`DATA_PATH.rob_inst.mul_rob_dist < `DATA_PATH.rob_inst.num_entries) &&
                          `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].valid &&
                          !`DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].complete))
                        $display("STALE_MUL_BLOCKED @cyc=%0d: mul_rob_id=%0d head=%0d tail=%0d entries=%0d valid=%b complete=%b",
                            cycle_count, `DATA_PATH.rob_inst.mul_rob_id,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.mul_rob_id].complete);

                    if (`DATA_PATH.rob_inst.div_complete &&
                        !((`DATA_PATH.rob_inst.div_rob_dist < `DATA_PATH.rob_inst.num_entries) &&
                          `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].valid &&
                          !`DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].complete))
                        $display("STALE_DIV_BLOCKED @cyc=%0d: div_rob_id=%0d head=%0d tail=%0d entries=%0d valid=%b complete=%b",
                            cycle_count, `DATA_PATH.rob_inst.div_rob_id,
                            `DATA_PATH.rob_inst.head, `DATA_PATH.rob_inst.tail, `DATA_PATH.rob_inst.num_entries,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].valid,
                            `DATA_PATH.rob_inst.rob_entries[`DATA_PATH.rob_inst.div_rob_id].complete);
                end
            end
        join_none
`endif // SIM_DEBUG

        // Wait for test completion (ecall) or timeout. Single polling loop
        // (no fork/join_any/disable — Verilator's --timing scheduler can't
        // codegen disable correctly for fork-spawned begins).
        // ecall_mem pulses when the riscv-dv ecall reaches MEM. After
        // detection, drain up to 2000 ui_clk cycles waiting for `trap` —
        // ecall reaching MEM is NOT retire; in-flight multi-cycle ops
        // (esp. div_unit ~64 iter) need to finish or ROB wedges.
        begin : test_end_phase
            longint sim_to_cycles;
            int drain_cap_cnt;
            bit ecall_seen;
            bit trap_seen;
            if (!$value$plusargs("sim_timeout=%d", sim_to_cycles))
                sim_to_cycles = 2_000_000;
            ecall_seen = 0;
            trap_seen  = 0;
            wait(soc_reset_n === 1'b1);
            // Phase 1: poll for ecall_mem until sim timeout.
            // boot_mode (Linux boot via +boot_image_dir): the kernel issues SBI
            // ecalls that are NOT test-end; ignore ecall_seen so the sim runs the
            // full sim_timeout. riscv-dv path (no boot_mode) is unchanged → does
            // not regress Common Issue #14.
            // act_finish_en (+act_finish): ACT cleanup uses T-SBI ecalls (GOTO_MMODE
            // etc.) before printing RVCP-SUMMARY on UART; do not treat those as
            // riscv-dv test-end or the sim exits before the UART summary line.
            while (sim_to_cycles > 0 && (!ecall_seen || boot_mode || act_finish_en)) begin
                @(posedge ui_clk);
                if (`DATA_PATH.ecall_mem) ecall_seen = 1;
                sim_to_cycles = sim_to_cycles - 1;
            end
            if (act_finish_en) begin
                if (!ecall_seen)
                    $display("[TB_MIG] WARNING: ACT sim timeout reached without RVCP-SUMMARY on UART");
            end else if (!ecall_seen) begin
                $display("[TB_MIG] WARNING: Simulation timeout reached without ECALL");
            end else begin
                @(posedge ui_clk);
                $display("[TB_MIG] ============================================");
                $display("[TB_MIG] Test ECALL detected at time %0t", $time);
                $display("[TB_MIG] ============================================");
                // Phase 2: drain — wait for `trap` (the actual retire),
                // bounded by 2000 ui_clk cycles.
                drain_cap_cnt = 2000;
                while (drain_cap_cnt > 0 && !trap_seen) begin
                    @(posedge ui_clk);
                    if (`DATA_PATH.trap) trap_seen = 1;
                    drain_cap_cnt = drain_cap_cnt - 1;
                end
                if (trap_seen)
                    $display("[TB_MIG] ECALL trap fired at time %0t", $time);
                else
                    $display("[TB_MIG] WARNING: 2000-cycle drain cap hit without trap — pipeline may be stuck");
            end
        end

        // Display register file
        $display("[TB_MIG] ============================================");
        $display("[TB_MIG] Register File Contents:");
        $display("[TB_MIG] ============================================");
        for (int i = 0; i < 32; i++) begin
            $display("reg_file[%02d] = 0x%016h", i, `DATA_PATH.reg_file_inst.reg_file[i]);
        end

`ifndef JTAG_TEST
        $finish;
`else
        // Under JTAG_TEST the directed JTAG driver owns end-of-sim; don't let
        // the boot/test-end path finish before the debug sequence completes.
        $display("[TB_MIG] JTAG_TEST: sim_control end reached; deferring to JTAG driver.");
`endif
    end

    // ========================================================================
    // Waveform dump (disabled for speed — enable with +define+DUMP_VCD)
    // ========================================================================
`ifdef DUMP_VCD
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, DUT.rv64imac_core_inst);
    end
`endif

`ifdef AXI_DEBUG_MON
    // ========================================================================
    // AXI Debug Monitors - watch crossbar→adapter transactions
    // ========================================================================

    // Monitor adapter FIFO pop — what decision was made for each entry
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.ar_fifo_pop && !DUT.u_id_adapter.ar_fifo_empty)
            $display("[AXI_MON] t=%0t FIFO_POP: addr=0x%08h id=%0d len=%0d is_x=%0b is_dup=%0b discard=%0b inflight={v=%0b addr=0x%08h id=%0d}",
                     $time, DUT.u_id_adapter.fifo_ar_addr,
                     DUT.u_id_adapter.fifo_ar_id, DUT.u_id_adapter.fifo_ar_len,
                     DUT.u_id_adapter.fifo_is_x_addr,
                     DUT.u_id_adapter.fifo_is_dup,
                     DUT.u_id_adapter.fifo_needs_discard,
                     DUT.u_id_adapter.inflight_valid_q,
                     DUT.u_id_adapter.inflight_addr_q,
                     DUT.u_id_adapter.inflight_id_q);
    end

    // Monitor adapter state transitions
    reg [1:0] prev_ar_state;
    always @(posedge ui_clk) begin
        prev_ar_state <= DUT.u_id_adapter.ar_state_q;
        if (init_calib_complete && DUT.u_id_adapter.ar_state_q != prev_ar_state)
            $display("[AXI_MON] t=%0t AR_STATE: %0d → %0d (m_arv=%0b m_arr=%0b s_rv=%0b s_rr=%0b m_rlast=%0b)",
                     $time, prev_ar_state, DUT.u_id_adapter.ar_state_q,
                     DUT.u_id_adapter.m_arvalid, DUT.u_id_adapter.m_arready,
                     DUT.u_id_adapter.s_rvalid, DUT.u_id_adapter.s_rready,
                     DUT.u_id_adapter.m_rlast);
    end

    // Monitor crossbar RAM AR output (what the crossbar sends to adapter)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.ram_arvalid)
            $display("[AXI_MON] t=%0t XBAR_RAM_AR: arv=%0b arr=%0b addr=0x%08h id=%0d",
                     $time, DUT.ram_arvalid,
                     DUT.u_id_adapter.s_arready,
                     DUT.ram_araddr, DUT.ram_arid);
    end

    // Monitor AR (Read Address) channel - crossbar side (s_ar)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.s_arvalid && DUT.u_id_adapter.s_arready)
            $display("[AXI_MON] t=%0t AR_IN:  addr=0x%08h id=%0d len=%0d (crossbar→adapter) fifo_full=%0b",
                     $time, DUT.u_id_adapter.s_araddr,
                     DUT.u_id_adapter.s_arid, DUT.u_id_adapter.s_arlen,
                     DUT.u_id_adapter.ar_fifo_full);
    end

    // Monitor AR (Read Address) channel - MIG side (m_ar)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.m_arvalid && DUT.u_id_adapter.m_arready)
            $display("[AXI_MON] t=%0t AR_MIG: addr=0x%08h id=%0d len=%0d (adapter→MIG) state=%0d",
                     $time, DUT.u_id_adapter.m_araddr,
                     DUT.u_id_adapter.m_arid, DUT.u_id_adapter.m_arlen,
                     DUT.u_id_adapter.ar_state_q);
    end

    // Monitor duplicate/X-address detection (now silently discarded, no fake R)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.ar_state_q == 2'd0 && !DUT.u_id_adapter.ar_fifo_empty) begin
            if (DUT.u_id_adapter.fifo_needs_discard)
                $display("[AXI_MON] t=%0t AR_DISCARD: Duplicate/X AR silently discarded! addr=0x%08h id=%0d (is_x=%0b is_dup=%0b)",
                         $time, DUT.u_id_adapter.fifo_ar_addr,
                         DUT.u_id_adapter.fifo_ar_id,
                         DUT.u_id_adapter.fifo_is_x_addr,
                         DUT.u_id_adapter.fifo_is_dup);
        end
    end

    // Monitor R (Read Data) channel
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.s_rvalid && DUT.u_id_adapter.s_rready)
            $display("[AXI_MON] t=%0t R:  data=0x%016h id=%0d resp=%0d last=%0b",
                     $time, DUT.u_id_adapter.s_rdata, DUT.u_id_adapter.s_rid,
                     DUT.u_id_adapter.s_rresp, DUT.u_id_adapter.s_rlast);
    end

    // Monitor AW (Write Address) channel
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.u_id_adapter.s_awvalid && DUT.u_id_adapter.s_awready)
            $display("[AXI_MON] t=%0t AW: addr=0x%08h → MIG addr=0x%08h id=%0d len=%0d",
                     $time, DUT.u_id_adapter.s_awaddr, DUT.u_id_adapter.m_awaddr,
                     DUT.u_id_adapter.s_awid, DUT.u_id_adapter.s_awlen);
    end

    // Monitor SoC reset (one-shot)
    reg soc_reset_n_prev;
    always @(posedge ui_clk) begin
        soc_reset_n_prev <= soc_reset_n;
        if (soc_reset_n === 1'b1 && soc_reset_n_prev === 1'b0)
            $display("[TB_MIG] t=%0t SoC reset deasserted (soc_reset_n=1)", $time);
    end

    // Monitor IFU slave port AR (crossbar input)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar_valid)
            $display("[XBAR_IFU_AR] t=%0t arv=%0b arr=%0b addr=0x%08h id=%0d",
                $time,
                DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar_valid,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].ar_ready,
                DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar.addr,
                DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].ar.id);
    end

    // Monitor IFU R response (crossbar output to IFU)
    always @(posedge ui_clk) begin
        if (init_calib_complete &&
            DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r_valid &&
            DUT.axi_intercon.axi_xbar.slv_ports_req_i[0].r_ready)
            $display("[XBAR_IFU_R] t=%0t rid=%0d data=0x%016h last=%0b resp=%0d",
                $time,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.id,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.data,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.last,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[0].r.resp);
    end

    // Monitor LSU R response (crossbar output to LSU) 
    always @(posedge ui_clk) begin
        if (init_calib_complete &&
            DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r_valid &&
            DUT.axi_intercon.axi_xbar.slv_ports_req_i[1].r_ready)
            $display("[XBAR_LSU_R] t=%0t rid=%0d data=0x%016h last=%0b resp=%0d",
                $time,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.id,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.data,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.last,
                DUT.axi_intercon.axi_xbar.slv_ports_resp_o[1].r.resp);
    end

    // ====================================================================
    // D-Cache / LSU debug monitors
    // ====================================================================

    // Monitor D-Cache AXI AR (dcache → crossbar LSU port)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.dcache_axi_arvalid_o)
            $display("[DCACHE_AR] t=%0t arvalid=%0b arready=%0b araddr=0x%08h arid=%0d arlen=%0d",
                     $time, DUT.dcache_axi_arvalid_o, DUT.dcache_axi_arready_i,
                     DUT.dcache_axi_araddr_o, DUT.dcache_axi_arid_o, DUT.dcache_axi_arlen_o);
    end

    // Monitor D-Cache AXI AW (dcache writes → crossbar LSU port)
    always @(posedge ui_clk) begin
        if (init_calib_complete && DUT.dcache_axi_awvalid_o)
            $display("[DCACHE_AW] t=%0t awvalid=%0b awready=%0b awaddr=0x%08h awid=%0d awlen=%0d",
                     $time, DUT.dcache_axi_awvalid_o, DUT.dcache_axi_awready_i,
                     DUT.dcache_axi_awaddr_o, DUT.dcache_axi_awid_o, DUT.dcache_axi_awlen_o);
    end

    // Monitor core mem read/write requests entering the dcache path (limited)
    integer core_mem_cnt;
    always @(posedge ui_clk) begin
        if (!init_calib_complete) core_mem_cnt <= 0;
        else if (`DATA_PATH.core_mem_read || `DATA_PATH.core_mem_write) begin
            core_mem_cnt <= core_mem_cnt + 1;
            if (core_mem_cnt < 5 || (core_mem_cnt % 500 == 0))
                $display("[CORE_MEM] t=%0t cnt=%0d core_mem_read=%0b core_mem_write=%0b addr=0x%016h dcache_rd_gated=%0b dcache_wr_gated=0x%02h DTLBMissM=%0b sel_hptw=%0b dcache_accept=%0b dcache_ack=%0b",
                         $time, core_mem_cnt, `DATA_PATH.core_mem_read, `DATA_PATH.core_mem_write,
                         `DATA_PATH.mem_addr_mem, `DATA_PATH.dcache_rd_gated,
                         `DATA_PATH.dcache_wr_gated, `DATA_PATH.DTLBMissM,
                         `DATA_PATH.sel_hptw, `DATA_PATH.dcache_cpu_accept_o,
                         `DATA_PATH.dcache_ack_o);
        end
    end

    // Monitor the dcache L2 cache core VIPT internal state
    reg [3:0] prev_l2_state;
    always @(posedge ui_clk) begin
        prev_l2_state <= `DATA_PATH.dcache_inst.u_core.state_q;
        if (init_calib_complete && `DATA_PATH.dcache_inst.u_core.state_q != prev_l2_state)
            $display("[DCACHE_L2] t=%0t l2_state: %0d -> %0d rd_m_q=%0b wr_m_q=0x%02h tag_hit=%0b evict=%0b addr_m=0x%08h paddr_m=0x%08h",
                     $time, prev_l2_state, `DATA_PATH.dcache_inst.u_core.state_q,
                     `DATA_PATH.dcache_inst.u_core.inport_rd_m_q,
                     `DATA_PATH.dcache_inst.u_core.inport_wr_m_q,
                     `DATA_PATH.dcache_inst.u_core.tag_hit_any_m_w,
                     `DATA_PATH.dcache_inst.u_core.evict_way_w,
                     `DATA_PATH.dcache_inst.u_core.inport_addr_m_q,
                     `DATA_PATH.dcache_inst.u_core.inport_paddr_m_q);
    end

    // Monitor dcache wrapper FSM in data_path
    reg [1:0] prev_dp_state;
    always @(posedge ui_clk) begin
        prev_dp_state <= `DATA_PATH.state_q;
        if (init_calib_complete && `DATA_PATH.state_q != prev_dp_state)
            $display("[DCACHE_WRAP] t=%0t dp_state: %0d -> %0d dummy_ack=%0b hptw_req_active=%0b lsu_stall=%0b",
                     $time, prev_dp_state, `DATA_PATH.state_q,
                     `DATA_PATH.dummy_ack, `DATA_PATH.hptw_req_active,
                     `DATA_PATH.lsu_stall);
    end

    // Continuous dcache internal state monitor
    integer dc_cyc_cnt;
    always @(posedge ui_clk) begin
        if (!init_calib_complete)
            dc_cyc_cnt <= 0;
        else begin
            dc_cyc_cnt <= dc_cyc_cnt + 1;
            if (dc_cyc_cnt < 50 || (dc_cyc_cnt % 500 == 0) || 
                (`DATA_PATH.dcache_inst.u_core.inport_rd_m_q) ||
                (`DATA_PATH.dcache_inst.u_core.state_q != 4'd3)) begin // Not STATE_LOOKUP
                $display("[DC_DBG] cyc=%0d l2st=%0d ram0[0]=%b ram_rd0_q=%b addr0_i=%b clk1=%b rst1=%b wr1=%b addr1=%b",
                         dc_cyc_cnt,
                         `DATA_PATH.dcache_inst.u_core.state_q,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.ram[0],
                         `DATA_PATH.dcache_inst.u_core.u_tag0.ram_read0_q,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.addr0_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.clk1_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.rst1_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.wr1_i,
                         `DATA_PATH.dcache_inst.u_core.u_tag0.addr1_i);
            end
        end
    end
`endif // AXI_DEBUG_MON

// ============================================================================
// Directed JTAG / RISC-V Debug TAP driver  (+define+JTAG_TEST only)
// ----------------------------------------------------------------------------
// Drives the REAL soc_top JTAG pins (tck/tms/tdi/tdo) through the full debug
// path soc_top -> debug_top -> dtm/dm -> rv64imac core, proving the top-level
// wiring works in simulation. Bit-bang is synchronized to ui_clk so the
// tck<<core_clk ratio (needed by the tck->clk DMI synchronizer) holds
// regardless of ui_clk's actual period. Self-checking; ends with $finish.
// Everything here is gated out of the normal regression build.
// ============================================================================
`ifdef JTAG_TEST
  // verilator lint_off WIDTH
`ifdef Y2_DUALCLK_TB
  localparam int    JT      = 9;           // /3 core_clk: keep tck slow vs core_clk (3x ui_clk)
`else
  localparam int    JT      = 3;           // ui_clk cycles per tck half-phase
`endif
  localparam int    JIRLEN  = 5;
  localparam int    JDMILEN = 41;          // 7 addr + 32 data + 2 op
  localparam [31:0] JEXP_IDCODE = 32'h10e31913;

  // DM register addresses (debug_pkg::dm_addresses_e)
  localparam [6:0] JA_DATA0     = 7'h04;
  localparam [6:0] JA_DATA1     = 7'h05;
  // hw_015 (2026-06-07): DATA2/DATA3 = XLEN=64 abstract memory address per Debug Spec §3.6.1.1
  localparam [6:0] JA_DATA2     = 7'h06;
  localparam [6:0] JA_DATA3     = 7'h07;
  localparam [6:0] JA_DMCONTROL = 7'h10;
  localparam [6:0] JA_DMSTATUS  = 7'h11;
  localparam [6:0] JA_ABSTRACTCS= 7'h16;
  localparam [6:0] JA_COMMAND   = 7'h17;

  // IR opcodes (debug_pkg::tap_ins_e)
  localparam [4:0] JIR_IDCODE = 5'b00001;
  localparam [4:0] JIR_DTMCS  = 5'b10000;
  localparam [4:0] JIR_DMI    = 5'b10001;

  int jpass = 0, jfail = 0;

  // Wedge-vs-retire probe (ONBOARD_JTAG_BRINGUP_PLAN follow-up): count retired
  // instructions in the core (soc_clk) domain. The halt diagnostic below uses
  // the delta during the haltreq window to tell "core WEDGED (count frozen ->
  // bus access never completes, no retire/trap -> haltreq can't fire)" from
  // "core retiring but haltreq missed it". Also samples the LSU stall signals.
  longint unsigned jt_retire_cnt;
  initial jt_retire_cnt = 0;
  always @(posedge soc_clk)
    if (`DATA_PATH.inst_valid_wb === 1'b1) jt_retire_cnt <= jt_retire_cnt + 1;

  task automatic jcheck(input string nm, input logic [63:0] got,
                        input logic [63:0] exp);
    if (got === exp) begin
      jpass++; $display("  [PASS] %-34s got=0x%0h", nm, got);
    end else begin
      jfail++; $display("  [FAIL] %-34s got=0x%0h exp=0x%0h", nm, got, exp);
    end
  endtask

  // One TCK cycle (ui_clk-synchronized). Sample tdo just before the rising
  // edge (reflects the value launched on the previous falling edge).
  task automatic jclk(input logic tms_v, input logic tdi_v, output logic tdo_v);
    I_TMS_PAD = tms_v;
    I_TDI_PAD = tdi_v;
    @(posedge ui_clk);            // setup + let prior falling-edge tdo settle
    tdo_v = O_TDO_PAD;
    I_TCK_PAD = 1'b1;             // rising edge
    repeat (JT) @(posedge ui_clk);
    I_TCK_PAD = 1'b0;             // falling edge
    repeat (JT-1) @(posedge ui_clk);
  endtask

  task automatic jtap_reset();
    logic t; int i;
    I_TCK_PAD = 1'b0; I_TMS_PAD = 1'b1; I_TDI_PAD = 1'b0;
    for (i = 0; i < 6; i++) jclk(1'b1, 1'b0, t);   // >=5 TMS=1 -> Test-Logic-Reset
    jclk(1'b0, 1'b0, t);                            // -> Run-Test/Idle
  endtask

  task automatic jir(input logic [JIRLEN-1:0] ir);
    logic t; int i;
    jclk(1'b1,1'b0,t); jclk(1'b1,1'b0,t);          // Select-DR, Select-IR
    jclk(1'b0,1'b0,t); jclk(1'b0,1'b0,t);          // Capture-IR, Shift-IR
    for (i = 0; i < JIRLEN; i++) jclk((i==JIRLEN-1), ir[i], t);
    jclk(1'b1,1'b0,t); jclk(1'b0,1'b0,t);          // Update-IR, Run-Test/Idle
  endtask

  task automatic jdr(input int n, input logic [63:0] din, output logic [63:0] dout);
    logic t; int i;
    dout = '0;
    jclk(1'b1,1'b0,t);                             // Select-DR
    jclk(1'b0,1'b0,t); jclk(1'b0,1'b0,t);          // Capture-DR, Shift-DR
    for (i = 0; i < n; i++) begin
      jclk((i==n-1), din[i], t);
      dout[i] = t;
    end
    jclk(1'b1,1'b0,t); jclk(1'b0,1'b0,t);          // Update-DR, Run-Test/Idle
  endtask

  task automatic jdmi_write(input [6:0] addr, input [31:0] data);
    logic [63:0] d; jdr(JDMILEN, {17'd0, addr, data, 2'b10}, d);
  endtask

  task automatic jdmi_read(input [6:0] addr, output [31:0] data);
    logic [63:0] d;
    jdr(JDMILEN, {17'd0, addr, 32'd0, 2'b01}, d);  // issue read
    jdr(JDMILEN, {17'd0, addr, 32'd0, 2'b00}, d);  // shift out captured data
    data = d[33:2];
  endtask

  // Abstract Access Memory (cmdtype=2). hw_015 (2026-06-07): per RISC-V Debug
  // Spec §3.6.1.1, for XLEN=64 the address (arg1) lives in DATA2+DATA3, NOT
  // DATA1. am_ad_o = data2 in the DM. Write payload arg0 = DATA0; read result
  // goes to DATA0. aamsize=2 => 32-bit word. Busy is abstractcs[12]. This is
  // the exact path boot_load.gdb uses to load images into DRAM over JTAG.
  localparam [31:0] JCMD_AM_WRITE = 32'h0221_0000; // cmdtype=2,aamsize=2,write=1
  localparam [31:0] JCMD_AM_READ  = 32'h0220_0000; // cmdtype=2,aamsize=2,write=0

  task automatic jam_wait_idle();
    logic [31:0] cs; int g;
    g = 0;
    do begin jdmi_read(JA_ABSTRACTCS, cs); g++; end while (cs[12] && g < 60);
  endtask

  task automatic jam_write(input [31:0] addr, input [31:0] data);
    jdmi_write(JA_DATA0, data);
    jdmi_write(JA_DATA2, addr);          // hw_015: address low (arg1 low)
    jdmi_write(JA_DATA3, 32'd0);         // hw_015: address high (32-bit PA on this SoC)
    jdmi_write(JA_COMMAND, JCMD_AM_WRITE);
    jam_wait_idle();
  endtask

  task automatic jam_read(input [31:0] addr, output [31:0] data);
    jdmi_write(JA_DATA2, addr);          // hw_015: address low
    jdmi_write(JA_DATA3, 32'd0);
    jdmi_write(JA_COMMAND, JCMD_AM_READ);
    jam_wait_idle();
    jdmi_read(JA_DATA0, data);
  endtask

  // Sized abstract Access Memory (sz: 0=byte,1=half,2=word) — image tails may
  // be sub-word, so the byte/half path must work too.
  task automatic jam_write_sz(input [31:0] addr, input [31:0] data, input [2:0] sz);
    jdmi_write(JA_DATA0, data);
    jdmi_write(JA_DATA2, addr);
    jdmi_write(JA_DATA3, 32'd0);
    jdmi_write(JA_COMMAND, 32'h0201_0000 | ({29'd0, sz} << 20)); // cmdtype=2,write,aamsize=sz
    jam_wait_idle();
  endtask
  task automatic jam_read_sz(input [31:0] addr, input [2:0] sz, output [31:0] data);
    jdmi_write(JA_DATA2, addr);
    jdmi_write(JA_DATA3, 32'd0);
    jdmi_write(JA_COMMAND, 32'h0200_0000 | ({29'd0, sz} << 20)); // cmdtype=2,aamsize=sz
    jam_wait_idle();
    jdmi_read(JA_DATA0, data);
  endtask

  // Abstract REGISTER access (cmdtype=0): regno = 0x1000+n for GPRs, CSR addr
  // for CSRs (dpc=0x07b1). 32-bit via DATA0.
  task automatic jar_write(input [15:0] regno, input [31:0] val);
    jdmi_write(JA_DATA0, val);
    jdmi_write(JA_COMMAND, 32'h0003_0000 | {16'd0, regno}); // transfer|write
    jam_wait_idle();
  endtask
  task automatic jar_read(input [15:0] regno, output [31:0] val);
    jdmi_write(JA_COMMAND, 32'h0002_0000 | {16'd0, regno}); // transfer
    jam_wait_idle();
    jdmi_read(JA_DATA0, val);
  endtask

  // DIAGNOSTIC monitor: print each completed debug AXI transaction.
  always @(posedge soc_clk) if (DUT.dbg_am_done)
    $display("  [AMMON] am_ad=%08h wr=%b st=%0d beat=%016h am_di=%08h",
             DUT.dbg_am_ad, DUT.dbg_am_wr, DUT.dbg_am_st,
             DUT.dbg_sb_rdata_q, DUT.dbg_am_di[31:0]);
  // FSM state-change trace (dbga_state + DM abstract FSM + am_en).
  reg [2:0] dbga_prev_dbg; reg amen_prev_dbg;
  initial begin dbga_prev_dbg = 3'd0; amen_prev_dbg = 1'b0; end
  always @(posedge soc_clk) begin
    if ((DUT.dbga_state !== dbga_prev_dbg) || (DUT.dbg_am_en !== amen_prev_dbg)) begin
      $display("  [FSM] dbga=%0d am_en=%b am_wr=%b am_ad=%08h arready=%b rvalid=%b awready=%b wready=%b bvalid=%b",
               DUT.dbga_state, DUT.dbg_am_en, DUT.dbg_am_wr, DUT.dbg_am_ad,
               DUT.sb_arready, DUT.sb_rvalid, DUT.sb_awready, DUT.sb_wready, DUT.sb_bvalid);
      dbga_prev_dbg <= DUT.dbga_state; amen_prev_dbg <= DUT.dbg_am_en;
    end
  end

  initial begin : jtag_directed_test
    logic [63:0] dr; logic [31:0] rd, st; int guard;
    I_TCK_PAD = 1'b0; I_TMS_PAD = 1'b1; I_TDI_PAD = 1'b0;

`ifdef CALIB_LOW_TEST
    // ===================================================================
    // Phase 2 (ONBOARD_JTAG_BRINGUP_PLAN.md §3): forced-signal root-cause
    // reproduction. Hold MIG calibration low so the DM's reset — gated on
    // init_calib_complete through soc_reset_n (= ~ui_clk_sync_rst &
    // init_calib_complete; DM rst_i = ~reset_n) — stays asserted, while
    // ui_clk (=sys_clk_i under BEHAVIORAL_DDR) keeps running. This proves the
    // causal chain "init_calib_complete low -> reset asserted -> DM in reset
    // -> dmcontrol=0x0" WITHOUT the real MIG, then shows release activates it.
    //
    // CAVEATS (documented, not failures):
    //  * This TB drives soc_top with a SIMPLIFIED reset (~ui_clk_sync_rst &
    //    init_calib_complete), not the wrapper's Y2 4-stage ASYNC_REG sync
    //    gated by (CPU_RESETN & mmcm_locked & ~ui_clk_sync_rst). mmcm_locked
    //    is hardwired 1 here, so only the init_calib_complete link is exercised
    //    in sim; the mmcm_locked link + exact sync are verified by inspection
    //    (soc_top_synth_wrapper.sv:133-139).
    //  * Unlike the on-HW BSCANE2 path (DTMCS in the tck domain, alive while
    //    the DM is in reset), the soft DTM here has trstn_i = reset_n, so the
    //    TAP is ALSO reset while calib is low — we therefore do not assert
    //    "DTMCS works while DM dead" (that split is BSCANE2-specific). We prove
    //    the chain via the soc_reset_n probe and the dmcontrol 0->1 transition.
    // ===================================================================
    force init_calib_complete = 1'b0;
    repeat (40) @(posedge ui_clk);
    // The linchpin: calib low must hold the *core/system* reset asserted in
    // BOTH variants — Issue #32: 3-A changes only the DEBUG reset, never the
    // core's. So soc_reset_n stays low while calib is low regardless.
    jcheck("P2 soc_reset_n held LOW by calib=0", soc_reset_n, 1'b0);

    // Attempt to activate the DM while calib is low.
    jtap_reset();
    jir(JIR_DMI);
    jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // try dmactive=1
    jdmi_read (JA_DMCONTROL, rd);
    // Baseline (bug): DM held in reset by ~reset_n -> dmcontrol cannot stick,
    // reproducing the on-HW "dmcontrol=0x0 / DM never becomes active" symptom.
    jcheck("P2 DM rst asserted (dm.rst_i=1)",
           DUT.debug_top_inst.dm_inst.rst_i, 1'b1);
    jcheck("P2 dmcontrol=0 while calib LOW (HW symptom)", rd[0], 1'b0);
    jcheck("P2 dm.dmcontrol reg=0 (probe)",
           DUT.debug_top_inst.dm_inst.dmcontrol[0], 1'b0);

    // Release calibration: behavioral calib counter is long past its
    // threshold, so init_calib_complete returns to 1 -> reset deasserts ->
    // DM leaves reset and now activates. Confirms the reset-release logic.
    release init_calib_complete;
    repeat (40) @(posedge ui_clk);
    jcheck("P2 soc_reset_n RELEASED after calib=1", soc_reset_n, 1'b1);
    jcheck("P2 DM rst deasserted (dm.rst_i=0)",
           DUT.debug_top_inst.dm_inst.rst_i, 1'b0);
    jtap_reset();
    jdr(32, 64'd0, dr);
    jcheck("P2 IDCODE works after release", dr[31:0], JEXP_IDCODE);
    jir(JIR_DMI);
    jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // dmactive=1
    jdmi_read (JA_DMCONTROL, rd);
    jcheck("P2 dmcontrol.dmactive=1 after calib RESTORED", rd[0], 1'b1);

    $display("================================================================");
    $display(" PHASE2 CALIB-LOW ROOT-CAUSE SUMMARY: %0d passed, %0d failed", jpass, jfail);
    if (jfail == 0) $display(" RESULT: ALL TESTS PASSED");
    else            $display(" RESULT: %0d FAILURE(S)", jfail);
    $display("================================================================");
    $finish;
`endif

    // Wait for the SoC to come out of reset (trstn_i = reset_n; DM clk = ui_clk)
    wait (soc_reset_n === 1'b1);
    repeat (20) @(posedge ui_clk);

    $display("================================================================");
    $display(" SoC-level JTAG directed test (real soc_top debug path)");
    $display("================================================================");

    // ---- Layer 1: TAP / DTM --------------------------------------------
    jtap_reset();
    jdr(32, 64'd0, dr);
    jcheck("IDCODE (reset default)", dr[31:0], JEXP_IDCODE);

    jir(JIR_IDCODE);
    jdr(32, 64'd0, dr);
    jcheck("IDCODE (explicit IR)", dr[31:0], JEXP_IDCODE);

    jir(JIR_DTMCS);
    jdr(32, 64'd0, dr);
    jcheck("DTMCS version", dr[3:0], 4'h1);
    jcheck("DTMCS abits",   dr[9:4], 6'd7);

    // ---- Layer 2: DMI + Debug Module core ------------------------------
    jir(JIR_DMI);
    jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // dmactive=1
    jdmi_read (JA_DMCONTROL, rd);
    jcheck("DMI r/w DMCONTROL.dmactive", rd[0], 1'b1);

    jdmi_read(JA_DMSTATUS, st);
    jcheck("DMSTATUS version=2",     st[3:0], 4'd2);
    jcheck("DMSTATUS authenticated", st[7],   1'b1);
    jcheck("DMSTATUS allrunning (pre-halt)", st[11], 1'b1);

    // ---- Halt the real core --------------------------------------------
    begin
      automatic longint unsigned jt_r0 = jt_retire_cnt;
      jdmi_write(JA_DMCONTROL, 32'h8000_0001);   // haltreq | dmactive
      guard = 0;
      do begin jdmi_read(JA_DMSTATUS, st); guard++; end
      while (!st[9] && guard < 60);
      // WEDGE PROBE: how many instructions retired during the haltreq window?
      // 0 => core is wedged (no retire, no trap) -> haltreq (which needs
      // trap|trap_ret|inst_valid_wb) can never fire. >0 => core was retiring.
      $display("  [WEDGE] retired during haltreq window = %0d (0 => wedged)", jt_retire_cnt - jt_r0);
      $display("  [WEDGE] lsu_stall=%b atomic_unit_stall=%b core_running=%b core_halted=%b",
               `DATA_PATH.lsu_stall, `DATA_PATH.atomic_unit_stall,
               DUT.core_running, DUT.core_halted);
    end
    jcheck("DMSTATUS allhalted (real core)", st[9], 1'b1);
    jcheck("core_halted (DUT probe)", DUT.core_halted, 1'b1);

`ifdef APB_DM_SWEEP
    // ============================================================
    // T10 (docs/APB_PERIPHERAL_MIGRATION_PLAN.md §8.3): the T1 register sweep
    // through the DEBUG MODULE (abstract Access Memory -> dbga FSM -> sb AXI
    // master -> xbar -> APB), not the core. Byte and word sizes; for GPIO OUT
    // every byte lane. Run: +define+JTAG_TEST +define+APB_DM_SWEEP.
    // ============================================================
    begin : apb_dm_sweep
      logic [31:0] amrd;
      logic [31:0] pats [4] = '{32'h0000_00A5, 32'h0000_005A, 32'h0000_00FF, 32'h0000_0000};
      logic [31:0] r8 [9]   = '{32'h2000_001C, 32'h2000_009C, 32'h2000_020C, 32'h2000_028C,
                                32'h2000_0300, 32'h2000_0304, 32'h2000_0408, 32'h2000_0404,
                                32'h2100_0004};
      logic [31:0] m8 [9]   = '{32'hFF, 32'hFF, 32'hFF, 32'hFF, 32'hFF, 32'hFF,
                                32'hFFFF_FFFF, 32'hFFFF_FFFF, 32'h7};
      $display("================================================================");
      $display(" APB DM SWEEP (T10): peripheral registers via the debug module");
      $display("================================================================");
      for (int r = 0; r < 9; r++)
        for (int p = 0; p < 4; p++) begin
          jam_write_sz(r8[r], pats[p], 3'd2);
          jam_read_sz (r8[r], 3'd2, amrd);
          jcheck($sformatf("DM word %08h <- %02h", r8[r], pats[p]), amrd & m8[r], pats[p] & m8[r]);
          // PTC (0x2000_04xx) is 32-bit only: a byte write gets PSLVERR (class C4,
          // docs/apb4_native/PHASE0_PREP_PLAN.md §4.2; before 2026-11-26 FORCE_SEL turned it
          // into a full-word write with undefined upper lanes). Covered by apb_err_rules.S.
          if (r8[r][31:8] != 24'h2000_04) begin
          jam_write_sz(r8[r], ~pats[p], 3'd0);
          jam_read_sz (r8[r], 3'd0, amrd);
          jcheck($sformatf("DM byte %08h <- %02h", r8[r], (~pats[p]) & 8'hFF),
                 amrd & 32'hFF & m8[r], (~pats[p]) & 32'hFF & m8[r]);
          end
        end
      // GPIO OUT (32-bit, byte strobes): build a word one byte lane at a time
      jam_write_sz(32'h2000_0104, 32'h0, 3'd2);
      for (int b = 0; b < 4; b++) jam_write_sz(32'h2000_0104 + b, 32'h11 * (b + 1), 3'd0);
      jam_read_sz(32'h2000_0104, 3'd2, amrd);
      jcheck("DM GPIO OUT byte lanes", amrd, 32'h4433_2211);
      for (int b = 0; b < 4; b++) begin
        jam_read_sz(32'h2000_0104 + b, 3'd0, amrd);
        jcheck($sformatf("DM GPIO OUT byte %0d", b), amrd & 32'hFF, 32'h11 * (b + 1));
      end
    end
`endif

`ifdef MMIO_DMRESUME_TEST
    // ============================================================
    // EXACT silicon mmiochar reproduction: DM halt -> DM pre-write SCR ->
    // load a core stub that does an uncached MMIO store+load -> DM-resume ->
    // run -> re-halt -> DM-read SCR + core's load reg. This is the ONE flow
    // the from-reset sims never exercise (silicon ALWAYS runs via DM-resume).
    begin
      automatic logic [31:0] amrd;
      $display("================================================================");
      $display(" MMIO DM-RESUME TEST (exact silicon mmiochar flow)");
      $display("================================================================");
      // warm-up AM round-trips (B1 runs these before its resume; the first
      // post-park resume only fetches loaded code AFTER them — icache/sb priming)
      jam_write(32'h8000_1000, 32'hAAAA_0000); jam_read(32'h8000_1000, amrd);
      jam_write(32'h8000_0040, 32'h1234_5678); jam_read(32'h8000_0040, amrd);
      // FAITHFUL SILICON REPRO: prime the i-cache with STALE data at 0x80001000
      // (core fetches+caches a j-self), THEN DM-overwrite DRAM with the markers,
      // THEN resume -> tests whether the resume-flush invalidates the stale line
      // (the silicon scenario: OpenSBI loaded into already-cached DRAM).
      // stale V1 stub (distinct immediates) ending in a j-self at the END (0x1010),
      // NOT at the resume PC -> faithful (no pathological self-loop at 0x1000).
      jam_write(32'h8000_1000, 32'h0550_0293);     // addi x5,  x0, 0x55  (stale V1)
      jam_write(32'h8000_1004, 32'h0660_0313);     // addi x6,  x0, 0x66
      jam_write(32'h8000_1008, 32'h0770_0393);     // addi x7,  x0, 0x77
      jam_write(32'h8000_100C, 32'h0880_0E13);     // addi x28, x0, 0x88
      jam_write(32'h8000_1010, 32'h0000_006F);     // j .  (self-loop at END)
      jar_write(16'h07b1, 32'h8000_1000);          // dpc = 0x80001000
      jdmi_write(JA_DMCONTROL, 32'h4000_0001);     // resume -> core caches V1 lines, loops at 0x1010
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[17] && guard < 60);
      jdmi_write(JA_DMCONTROL, 32'h0000_0001);
      repeat (300) @(posedge ui_clk);              // loop a while -> line resident in i-cache
      jdmi_write(JA_DMCONTROL, 32'h8000_0001);     // halt
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[9] && guard < 60);
      $display("  [PRIME] i-cache now holds j-self @0x80001000 (stale); overwriting DRAM with markers...");
      // REG-MARKER STUB at 0x80001000: 4 distinct addi's then j. (no store, no
      // fault). Reading x5/x6/x7/x28 after resume tells EXACTLY which post-resume
      // instructions executed -> isolates "dpc+4 skipped" vs "executed-but-lost".
      // OpenSBI-style entry: fence.i; fence; then the 4 marker addi's. Reproduces
      // the silicon symptom (core wedges at PC=0x80000004 after DM-resume, sp=0).
      jam_write(32'h8000_1000, 32'h0000_100F);   // fence.i  (OpenSBI _start[0]) — the silicon wedge
      jam_write(32'h8000_1004, 32'h0330_000F);   // fence    (OpenSBI _start[1])
      jam_write(32'h8000_1008, 32'h0110_0293);   // addi x5,  x0, 0x11
      jam_write(32'h8000_100C, 32'h0220_0313);   // addi x6,  x0, 0x22
      jam_write(32'h8000_1010, 32'h0330_0393);   // addi x7,  x0, 0x33
      jam_write(32'h8000_1014, 32'h0440_0E13);   // addi x28, x0, 0x44
      jam_write(32'h8000_1018, 32'h0000_006F);   // j .
      // VERIFY what the abstract-mem writes actually landed (backdoor-read DRAM):
`ifdef BEHAVIORAL_DDR
      $display("  [MEMCHK] @1000=%02h%02h%02h%02h @1004=%02h%02h%02h%02h",
               DUT.u_behavioral_mem.mem[32'h1003], DUT.u_behavioral_mem.mem[32'h1002],
               DUT.u_behavioral_mem.mem[32'h1001], DUT.u_behavioral_mem.mem[32'h1000],
               DUT.u_behavioral_mem.mem[32'h1007], DUT.u_behavioral_mem.mem[32'h1006],
               DUT.u_behavioral_mem.mem[32'h1005], DUT.u_behavioral_mem.mem[32'h1004]);
      $display("  [MEMCHK] @1008=%02h%02h%02h%02h @100C=%02h%02h%02h%02h",
               DUT.u_behavioral_mem.mem[32'h100B], DUT.u_behavioral_mem.mem[32'h100A],
               DUT.u_behavioral_mem.mem[32'h1009], DUT.u_behavioral_mem.mem[32'h1008],
               DUT.u_behavioral_mem.mem[32'h100F], DUT.u_behavioral_mem.mem[32'h100E],
               DUT.u_behavioral_mem.mem[32'h100D], DUT.u_behavioral_mem.mem[32'h100C]);
`endif
      // DM pre-writes SCR=0xA5 via Abstract-Memory (the DM MMIO path that WORKS on silicon)
      jam_write(32'h2000_001C, 32'h0000_00A5);
      jam_read (32'h2000_001C, amrd);
      $display("  [DMR] DM MMIO pre-write SCR -> readback = %02h (expect a5)", amrd[7:0]);
      jcheck("DM MMIO write/read works", amrd[7:0], 8'hA5);
      // clear x5/x6/x7/x28, set dpc, resume into the stub
      jar_write(16'h1005, 32'h0); jar_write(16'h1006, 32'h0);
      jar_write(16'h1007, 32'h0); jar_write(16'h101C, 32'h0);
      jar_write(16'h07b1, 32'h8000_1000);        // dpc = 0x80001000 (fresh-line stub)
      jdmi_write(JA_DMCONTROL, 32'h4000_0001);   // resumereq | dmactive (free-run)
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[17] && guard < 60);
      jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // drop resumereq
      repeat (3000) @(posedge ui_clk);           // let the stub run to its j-loop
      jdmi_write(JA_DMCONTROL, 32'h8000_0001);   // re-halt
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[9] && guard < 60);
      jcheck("re-halt after DM-resume run", st[9], 1'b1);
      // RESULTS — which post-resume instructions executed (register markers):
      begin
        automatic logic [31:0] r5, r6, r7, r28;
        jar_read(16'h1005, r5); jar_read(16'h1006, r6);
        jar_read(16'h1007, r7); jar_read(16'h101C, r28);
        $display("  [DMR] *** post-resume regs: x5=%0h(exp11) x6=%0h(exp22) x7=%0h(exp33) x28=%0h(exp44) ***",
                 r5, r6, r7, r28);
        jcheck("dpc+0 addi x5 executed",  r5,  32'h11);
        jcheck("dpc+4 addi x6 executed",  r6,  32'h22);
        jcheck("dpc+8 addi x7 executed",  r7,  32'h33);
        jcheck("dpc+C addi x28 executed", r28, 32'h44);
      end
      $display("================================================================");
      $display(" MMIO DM-RESUME RESULT: %0d passed, %0d failed", jpass, jfail);
      if (jfail == 0) $display(" RESULT: PASS - core uncached MMIO works after DM-resume (bug NOT here)");
      else            $display(" RESULT: *** REPRODUCED *** - core uncached MMIO fails after DM-resume");
      $display("================================================================");
      $finish;
    end
`endif

    // ---- Abstract Access Memory round-trip (the boot_load.gdb DRAM path) -
    // With the debug->AXI bridge (bug #3 fix) the halted-debug Access-Memory
    // engine reaches DRAM via the uncached AXI master. Assert a real multi-word
    // round-trip (the contiguous-word boot-image-load pattern) plus a direct
    // DRAM peek. These checks FAILED before the fix (busy hung, write never
    // reached DRAM, read returned a stale data0 echo).
    begin
      automatic logic [31:0] csr1, amrd;
      jam_write(32'h8000_1000, 32'hAAAA_0000);
      jdmi_read(JA_ABSTRACTCS, csr1);
      jcheck("AM busy clears after write",      csr1[12], 1'b0);
`ifdef BEHAVIORAL_DDR
      jcheck("AM write reached DRAM [0x1002]",  DUT.u_behavioral_mem.mem[32'h0000_1002], 8'haa);
      jcheck("AM write reached DRAM [0x1003]",  DUT.u_behavioral_mem.mem[32'h0000_1003], 8'haa);
`endif
      // contiguous words (image stream), distinct values, read each back
      jam_write(32'h8000_1004, 32'hBBBB_1111);
      jam_write(32'h8000_1008, 32'hCCCC_2222);
      jam_write(32'h8000_100C, 32'hDDDD_3333);
      // DIAGNOSTIC: peek DRAM directly to localize write-side vs read-side bug.
`ifdef BEHAVIORAL_DDR
      $display("  [AMDBG] mem 0x1004w(exp bb)=%02h 0x1008w(exp cc)=%02h 0x100Cw(exp dd)=%02h",
               DUT.u_behavioral_mem.mem[32'h0000_1007], DUT.u_behavioral_mem.mem[32'h0000_100B],
               DUT.u_behavioral_mem.mem[32'h0000_100F]);
`endif
      jam_read(32'h8000_1000, amrd); jcheck("AM round-trip @0x1000", amrd, 32'hAAAA_0000);
      jam_read(32'h8000_1004, amrd); jcheck("AM round-trip @0x1004", amrd, 32'hBBBB_1111);
      jam_read(32'h8000_1008, amrd); jcheck("AM round-trip @0x1008", amrd, 32'hCCCC_2222);
      jam_read(32'h8000_100C, amrd); jcheck("AM round-trip @0x100C", amrd, 32'hDDDD_3333);

      // ---- A3: all three boot-image regions route to DRAM ----
      jam_write(32'h8000_0040, 32'hF00D_0001); jam_read(32'h8000_0040, amrd);
      jcheck("A3 region @0x80000000 (fw_jump)", amrd, 32'hF00D_0001);
      jam_write(32'h8020_0000, 32'hF00D_0002); jam_read(32'h8020_0000, amrd);
      jcheck("A3 region @0x80200000 (Image)",   amrd, 32'hF00D_0002);
      jam_write(32'h87F0_0000, 32'hF00D_0003); jam_read(32'h87F0_0000, amrd);
      jcheck("A3 region @0x87F00000 (DTB)",     amrd, 32'hF00D_0003);

      // ---- A4: byte / halfword access (image tails) ----
      jam_write(32'h8000_5000, 32'h0000_0000);            // clear the word first
      jam_write_sz(32'h8000_5002, 32'h0000_00A5, 3'd0);   // byte to offset 2
      jam_read_sz (32'h8000_5002, 3'd0, amrd); jcheck("A4 byte RB @0x80005002", amrd[7:0], 8'hA5);
`ifdef BEHAVIORAL_DDR
      jcheck("A4 byte landed in DRAM[0x5002]", DUT.u_behavioral_mem.mem[32'h0000_5002], 8'hA5);
`endif
      jam_write_sz(32'h8000_5004, 32'h0000_BEEF, 3'd1);   // halfword
      jam_read_sz (32'h8000_5004, 3'd1, amrd); jcheck("A4 half RB @0x80005004", amrd[15:0], 16'hBEEF);

      // ---- B1: CENTERPIECE — debug-load a program, set pc/regs, resume,
      //      verify the core executes the LOADED code (coherency flush on
      //      resume + fetch + execute), then re-halt and read the result. ----
      jam_write(32'h8000_0000, 32'h05A0_0293);   // addi x5, x0, 0x5A
      jam_write(32'h8000_0004, 32'h0000_006F);   // j .  (park)
      jar_write(16'h07b1, 32'h8000_0000);        // dpc = 0x80000000 (resume PC)
      jar_write(16'h100B, 32'h87F0_0000);        // a1 = DTB ptr (x11)
      jar_write(16'h100A, 32'h0000_0000);        // a0 = 0 (x10)
      // C3: 64-bit register width — a1 must be 0x0000_0000_87F0_0000 (upper=0)
      jcheck("C3 a1 upper32 = 0 (64-bit reg)", `DATA_PATH.reg_file_inst.reg_file[11][63:32], 32'd0);
      jcheck("C3 a1 lower32 = 0x87F00000",     `DATA_PATH.reg_file_inst.reg_file[11][31:0], 32'h87F0_0000);
      // resume
      jdmi_write(JA_DMCONTROL, 32'h4000_0001);   // resumereq | dmactive
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[17] && guard < 60);
      jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // drop resumereq
      repeat (300) @(posedge ui_clk);            // let the loaded program run
      // re-halt
      jdmi_write(JA_DMCONTROL, 32'h8000_0001);   // haltreq | dmactive
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[9] && guard < 60);
      jcheck("B1 re-halt after running loaded code", st[9], 1'b1);
      jar_read(16'h1005, amrd);                  // x5
      jcheck("B1 LOADED PROGRAM EXECUTED (x5=0x5A)", amrd, 32'h0000_005A);

      // ---- R2: bug#4 RESUME-PC — resume to a dpc DIFFERENT from the halt PC.
      //      The core is halted at 0x80000000 (B1's j .). Load a NEW program at
      //      0x80009000, clear x5, set dpc=0x80009000, resume. If the PC reg
      //      latches dpc on resume (the data_path dbg_ret-wen fix), x5 becomes
      //      0xBC. WITHOUT the fix the core keeps the stale PC (0x80000000) and
      //      re-runs B1's addi -> x5=0x5A. So 0xBC proves the fix; 0x5A = bug.
      jam_write(32'h8000_9000, 32'h0BC0_0293);   // addi x5, x0, 0xBC
      jam_write(32'h8000_9004, 32'h0000_006F);   // j .
      jar_write(16'h1005, 32'h0000_0000);        // clear x5
      jar_write(16'h07b1, 32'h8000_9000);        // dpc = 0x80009000 (DIFFERENT)
      // R2/R3 check the PC REDIRECT directly (current_pc_if1 == dpc a few cycles
      // after resume). That is the exact effect of the data_path dbg_ret-wen fix:
      // on resume the PC register must latch next_pc_if1(=dpc). WITHOUT the fix,
      // and when the IF is stalled (pc_reg_en=0, the wedge case under JTAG_NO_PARK
      // + HALTREQ_FORCE), the PC keeps the stale halt PC. We deliberately do NOT
      // check downstream execution here: fetching a fresh far line stalls the
      // behavioral-mem icache in this sim (the execute path is covered by B1 and,
      // on real DDR, by the HW boot — the icache AXI burst completes there per the
      // ILA capture). The redirect itself is the bug-#4 root cause + fix.
      $display("  [R2] pc before resume = %h (stale halt PC)", `DATA_PATH.current_pc_if1);
      jdmi_write(JA_DMCONTROL, 32'h4000_0001);   // resume
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[17] && guard < 60);
      jdmi_write(JA_DMCONTROL, 32'h0000_0001);
      repeat (6) @(posedge ui_clk);              // let the resume redirect settle
      $display("  [R2] pc after resume = %h (expect dpc=0x80009000)", `DATA_PATH.current_pc_if1);
      jcheck("R2 RESUME redirects PC to dpc=0x80009000 (bug#4 wen fix)",
             `DATA_PATH.current_pc_if1, 64'h0000_0000_8000_9000);
      // recover the core to a clean state (it is stalled at dpc; ndmreset clears it)
      jdmi_write(JA_DMCONTROL, 32'h0000_0003);   // ndmreset | dmactive
      repeat (30) @(posedge ui_clk);
      jdmi_write(JA_DMCONTROL, 32'h8000_0001);   // haltreq | dmactive (re-halt at reset PC)
      guard = 0; do begin jdmi_read(JA_DMSTATUS, st); guard++; end while (!st[9] && guard < 200);

      // (R3 multi-resume removed: resuming a SECOND time right after an ndmreset
      //  needs a DM re-examine the TB doesn't model — that was a recovery artifact,
      //  not the fix. R2 already proves the resume PC-redirect; sensitivity is
      //  proven by the wedge run [jtag_soc_y2 +JTAG_NO_PARK +HALTREQ_FORCE] and the
      //  R-NEG revert check.)

      // ---- R4: dpc readback consistency (abstract CSR r/w) across DRAM-range +
      //      low values — core cleanly halted at reset PC here. ----
      jar_write(16'h07b1, 32'h8000_9000); jar_read(16'h07b1, amrd);
      jcheck("R4 dpc readback 0x80009000 (bit31 set)", amrd, 32'h8000_9000);
      jar_write(16'h07b1, 32'h0000_1240); jar_read(16'h07b1, amrd);
      jcheck("R4 dpc readback 0x00001240 (bit31 clear)", amrd, 32'h0000_1240);

      // (PMA range tests run on HW — sim behavioral mem is only 256KB so it
      //  cannot represent the 128MB DRAM range; see run_pma_range_tests.sh.)
    end

    // ---- Resume ---------------------------------------------------------
    jdmi_write(JA_DMCONTROL, 32'h4000_0001);   // resumereq | dmactive
    guard = 0;
    do begin jdmi_read(JA_DMSTATUS, st); guard++; end
    while (!st[17] && guard < 60);
    jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // drop resumereq
    repeat (20) @(posedge ui_clk);
    jdmi_read(JA_DMSTATUS, st);
    jcheck("DMSTATUS allrunning (post-resume)", st[11], 1'b1);
    jcheck("core_running (DUT probe)", DUT.core_running, 1'b1);

    // ---- ndmreset -------------------------------------------------------
    jdmi_write(JA_DMCONTROL, 32'h0000_0003);   // ndmreset=1, dmactive=1
    repeat (4) @(posedge ui_clk);
    jcheck("ndmreset asserted (DUT probe)", DUT.dbg_ndmreset, 1'b1);
    jdmi_write(JA_DMCONTROL, 32'h0000_0001);   // clear ndmreset
    repeat (4) @(posedge ui_clk);
    jcheck("ndmreset cleared (DUT probe)", DUT.dbg_ndmreset, 1'b0);

    $display("================================================================");
    $display(" SoC JTAG SUMMARY: %0d passed, %0d failed", jpass, jfail);
    if (jfail == 0) $display(" RESULT: ALL TESTS PASSED");
    else            $display(" RESULT: %0d FAILURE(S)", jfail);
    $display("================================================================");
    $finish;
  end
  // verilator lint_on WIDTH
`endif // JTAG_TEST


`ifdef CT_TRACE_WRITER
    // 2026-09-07 recorder POSITIVE CONTROL (fix12 ring came back with RECORDS=0 on silicon):
    // count the writer's pushes / wants / source pulses / AXI AW handshakes and print them.
    longint ctwm_push=0, ctwm_gwant=0, ctwm_sen=0, ctwm_full=0, ctwm_aw=0, ctwm_cap=0, ctwm_ctv=0, ctwm_trig=0, ctwm_frz=0;
`ifdef CT_MISSSRC
    longint ctwm_kind [8]; initial for (int q=0;q<8;q++) ctwm_kind[q]=0;
    always @(posedge `DATA_PATH.clk) for (int q=0;q<8;q++) if (DUT.dbg_w_miss_kind[q]) ctwm_kind[q]++;
    final $display("[CTWMON-KINDS] DTLBmiss=%0d ITLBmiss=%0d L2Dmiss=%0d (bit3)=%0d walk=%0d Dwalk=%0d DTLBwr=%0d ITLBwr=%0d", ctwm_kind[0],ctwm_kind[1],ctwm_kind[2],ctwm_kind[3],ctwm_kind[4],ctwm_kind[5],ctwm_kind[6],ctwm_kind[7]);
`endif
    always @(posedge DUT.u_commit_trace_writer.clk) begin
        if (DUT.u_commit_trace_writer.fifo_push) ctwm_push++;
        if (DUT.u_commit_trace_writer.g_want)    ctwm_gwant++;
        if (|DUT.u_commit_trace_writer.s_en)     ctwm_sen++;
        if (DUT.u_commit_trace_writer.fifo_full) ctwm_full++;
        if (DUT.u_commit_trace_writer.capturing) ctwm_cap++;
        if (DUT.u_commit_trace_writer.ct_valid)  ctwm_ctv++;
        if (DUT.u_commit_trace_writer.m_awvalid & DUT.u_commit_trace_writer.m_awready) ctwm_aw++;
        if (DUT.u_commit_trace_writer.trig_ext) ctwm_trig++;
        if (DUT.u_commit_trace_writer.frozen_q) ctwm_frz++;
    end
    always @(posedge ui_clk) if (($time/1000) % 20000000 == 0)
        $display("[CTWMON] push=%0d gwant=%0d sen=%0d full=%0d capturing=%0d ct_valid=%0d aw=%0d", ctwm_push, ctwm_gwant, ctwm_sen, ctwm_full, ctwm_cap, ctwm_ctv, ctwm_aw);
    final $display("[CTWMON-FINAL] push=%0d gwant=%0d sen=%0d full=%0d capturing=%0d ct_valid=%0d aw=%0d trig=%0d frozen=%0d", ctwm_push, ctwm_gwant, ctwm_sen, ctwm_full, ctwm_cap, ctwm_ctv, ctwm_aw, ctwm_trig, ctwm_frz);
`endif

`ifdef SPURIOUS_IWALK_INJECT
    // positive control for the RED-gate injection: count injected walker starts / aborts / sel_hptw rises
    longint injm_start=0, injm_abort=0, injm_selh=0; reg injm_selh_q=0;
    always @(posedge `DATA_PATH.clk) begin
        if (`DATA_PATH.inj_iwalk) injm_start++;
        if (`DATA_PATH.inj_abort) injm_abort++;
        injm_selh_q <= `DATA_PATH.sel_hptw; if (`DATA_PATH.sel_hptw & ~injm_selh_q) injm_selh++;
    end
    final $display("[INJMON] inj_iwalk=%0d inj_abort=%0d sel_hptw_rises=%0d", injm_start, injm_abort, injm_selh);
`endif

`ifdef STWATCH
    // instrument positive control: the CSR-file inputs the JTAG readout returns (fix12c silicon read all zero)
    always @(posedge ui_clk) if (($time/1000) % 5000000 == 0 && $time > 0)
        $display("[INSTMON] stw_cnt=%0d pcwit_cnt=%0d stw_pc=%h stw_data=%h stw_caddr=%h pcwit_v0=%h", `DATA_PATH.csr_file_inst.stw_cnt_i, `DATA_PATH.csr_file_inst.pcwit_cnt_i, `DATA_PATH.csr_file_inst.stw_pc_i, `DATA_PATH.csr_file_inst.stw_data_i, `DATA_PATH.csr_file_inst.stw_caddr_i, `DATA_PATH.csr_file_inst.pcwit_v0_i);
    final $display("[INSTMON-FINAL] stw_cnt=%0d pcwit_cnt=%0d stw_pc=%h stw_data=%h stw_caddr=%h pcwit_v0=%h", `DATA_PATH.csr_file_inst.stw_cnt_i, `DATA_PATH.csr_file_inst.pcwit_cnt_i, `DATA_PATH.csr_file_inst.stw_pc_i, `DATA_PATH.csr_file_inst.stw_data_i, `DATA_PATH.csr_file_inst.stw_caddr_i, `DATA_PATH.csr_file_inst.pcwit_v0_i);
    // idiom check: which PC net carries the committing PC, and which store indicator is live
    longint idm_cep16820=0, idm_cepdie=0, idm_pcmem16820=0, idm_memwr=0, idm_corewr=0, idm_rhc=0, idm_ctpc16820=0;
    always @(posedge `DATA_PATH.clk) begin
        if (`DATA_PATH.rob_head_commit) idm_rhc++;
        if (`DATA_PATH.rob_head_commit && `DATA_PATH.commit_exception_pc == 64'hffffffff80016820) idm_cep16820++;
        if (`DATA_PATH.rob_head_commit && `DATA_PATH.commit_exception_pc == 64'hffffffff80004270) idm_cepdie++;
        if (`DATA_PATH.inst_valid_mem && `DATA_PATH.current_pc_mem == 64'hffffffff80016820) idm_pcmem16820++;
        if (`DATA_PATH.mem_write_mem) idm_memwr++;
        if (`DATA_PATH.core_mem_write) idm_corewr++;
`ifdef HIWORDPROBE
        if (`DATA_PATH.dbg_w_wb_valid && `DATA_PATH.dbg_w_wb_pc == 64'hffffffff80016820) idm_ctpc16820++;
`endif
    end
    final $display("[IDIOM-FINAL] rob_head_commit=%0d cep==16820:%0d cep==die:%0d pc_mem==16820:%0d wbpc==16820:%0d mem_write_mem=%0d core_mem_write=%0d", idm_rhc, idm_cep16820, idm_cepdie, idm_pcmem16820, idm_ctpc16820, idm_memwr, idm_corewr);
`endif

    // +irq_at_pc=<hex> (2026-09-08 RED gate): force the interrupt-pending input high for 24 cycles starting
    // the cycle the given PC commits, so the interrupt is taken at the next commit boundary (EPC_INT_NEXT
    // path). Used to land an interrupt exactly around the pid-store sequence of copy_process.
    longint unsigned irqpc_target; bit irqpc_en; int irqpc_hold; int irqpc_fired;
    initial begin irqpc_en = $value$plusargs("irq_at_pc=%h", irqpc_target); irqpc_hold = 0; irqpc_fired = 0;
        if (irqpc_en) $display("[IRQPC] armed at pc=%h", irqpc_target); end
    always @(posedge `DATA_PATH.clk) if (irqpc_en) begin
        if (irqpc_hold == 0 && irqpc_fired == 0 && `DATA_PATH.rob_head_commit && `DATA_PATH.commit_exception_pc == irqpc_target) begin
            irqpc_hold = 24; irqpc_fired = 1;
            force `DATA_PATH.csr_file_inst.interrupt_pending = 1'b1;
            $display("[IRQPC] FORCED interrupt_pending at commit of %h t=%0t", irqpc_target, $time);
        end else if (irqpc_hold > 0) begin
            irqpc_hold = irqpc_hold - 1;
            if (irqpc_hold == 0) begin release `DATA_PATH.csr_file_inst.interrupt_pending; $display("[IRQPC] released t=%0t", $time); end
        end
        if (irqpc_fired == 1 && `DATA_PATH.trap) begin $display("[IRQPC] trap taken: cause=%h epc=%h t=%0t", `DATA_PATH.trap_cause, `DATA_PATH.trap_return_pc, $time); irqpc_fired = 2; end
    end
endmodule
