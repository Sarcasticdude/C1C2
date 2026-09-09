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
    // Y2 dual-clock (N=4 slow-clock variant 2026-06-07): core_clk = ui_clk_w / 4
    // via 2-bit free-running counter + BUFG. MSB toggles every 2 ui_clk cycles
    // giving exact 50% duty by construction (no neg-edge re-time needed for
    // even N). core_reset_n is async-asserted from MIG locked & init_calib,
    // sync-deasserted through a 4-stage ASYNC_REG shift register clocked by
    // core_clk. See Y2_PLAN.md / CLAUDE.md Common Issues #32, #36 and
    // SLOW_CLOCK_N4_ANALYSIS_2026_06_07.md §1.1.
    // 2026-06-13: retargeted /4 -> /8 (core_clk ~10.16 MHz) to add timing margin
    // to the marginal ROB-PC-CE critical path (production +1.127ns, 97% of /4 period)
    // suspected of causing the silicon-only uncached-store PC corruption. DEBUG-FIRST:
    // trade speed for working silicon until the banner prints.
    // hw048: preserve core_clk net name through synthesis for ILA discovery
    (* keep = "true", dont_touch = "true", mark_debug = "true" *) wire core_clk;
`ifdef CORE_CLK_MMCM
    // 2026-06-19: CLEAN core_clk via a dedicated MMCM, replacing the fabric /8
    // counter + BUFG. ui_clk_w (81.25 MHz) * 8 / 64 = 10.156 MHz — IDENTICAL
    // frequency to the /8 divider (DTB timebase + UART divisor unchanged) but
    // with guaranteed 50% duty, deterministic phase, and MMCM jitter filtering.
    // Rationale: an exhaustive functional + STA audit (setup/hold/CDC/timing-
    // exceptions all clean) left the fabric-divided clock's duty/phase/jitter as
    // the only non-ideal clock element; the silicon-only stale cached store is
    // the suspected consequence. core reset is additionally gated on this lock.
    wire core_mmcm_clkout0, core_mmcm_fb, core_mmcm_locked;
    // 2026-07-26 FIX C1: MATCHED-FEEDBACK BUFG (zero-delay-buffer deskew).
    // The bare feedback loop (.CLKFBOUT/.CLKFBIN tied to the same net) left the
    // CLKOUT0->core_clk BUFG (u_core_clk_bufg) insertion delay UNCOMPENSATED, so
    // core_clk arrived ~1.719 ns LATER than ui_clk_w. That inter-BUFG skew was the
    // measured limiter of the axi_cdc mig->core isochronous read-data hold (R
    // crossing hold WHS +0.071 ns; DATAPATH 2.186 - SKEW 1.719 - unc = +0.07).
    // Routing CLKFBOUT through a BUFG that matches u_core_clk_bufg makes the MMCM
    // phase-align core_clk to its input ui_clk_w (=clk_pll_i) -> skew collapses to
    // ~jitter -> the isochronous read-data hold gains ~+1.72 ns of margin.
    // Frequency is UNCHANGED (CLKFBOUT_MULT/DIVCLK/CLKOUT0 divides identical;
    // core_clk still ui_clk/8 = 10.156 MHz) -> NO DTB/timebase/UART/CLINT retune.
    // See CDC_FIX_C1_MMCM_DESKEW_2026_07_26.md. Default ON; define
    // CORE_CLK_MMCM_FBBUF_OFF for the byte-identical bare-loop baseline.
    wire core_mmcm_fbout;
`ifdef CORE_CLK_MMCM_FBBUF_OFF
    assign core_mmcm_fb = core_mmcm_fbout;                                // baseline: bare feedback loop (uncompensated)
`else
    (* keep = "true" *) BUFG u_core_mmcm_fb_bufg (.I(core_mmcm_fbout), .O(core_mmcm_fb)); // C1: matched-feedback deskew
`endif
    MMCME2_BASE #(
        .BANDWIDTH          ("OPTIMIZED"),
`ifdef MIGMARGIN_250MHZ
        // DDR2 read-margin build (2026-07-24): mem clock 325->250 MHz => ui_clk
        // 81.25->62.5 MHz (period 16 ns). Retune the core MMCM so VCO stays in
        // the [600,1200] MHz MMCME2 lock window: 62.5*10 = 625 MHz. core_clk
        // ratio kept at ui_clk/8 (10/80 = 1/8) so the create_generated_clock
        // (-multiply_by 8 -divide_by 64 = 1/8) still describes it exactly.
        .CLKIN1_PERIOD      (16.000),     // 62.5 MHz ui_clk (mem-250MHz margin build)
        .DIVCLK_DIVIDE      (1),
        .CLKFBOUT_MULT_F    (10.000),     // VCO = 62.5*10 = 625 MHz (in [600,1200])
`else
        .CLKIN1_PERIOD      (12.308),     // 81.25 MHz ui_clk
        .DIVCLK_DIVIDE      (1),
        .CLKFBOUT_MULT_F    (8.000),      // VCO = 81.25*8 = 650 MHz (in [600,1200], -1 grade)
`endif
        .CLKFBOUT_PHASE     (0.000),
`ifdef CORE_CLK_MMCM_DIV16
        // 2026-06-26 Track B slow-clock physical discriminator: ui_clk/16 = 5.078 MHz.
        // VCO unchanged (650 MHz); only CLKOUT0 divider doubled 64->128 (MMCME2 max).
        // ifdef-gated => byte-identical to the /8 production build when undefined.
        .CLKOUT0_DIVIDE_F   (128.000),    // 650/128 = 5.078 MHz (Track B /16)
`elsif MIGMARGIN_250MHZ
        .CLKOUT0_DIVIDE_F   (80.000),     // 625/80 = 7.8125 MHz (= ui_clk/8, mem-250MHz margin)
`else
        .CLKOUT0_DIVIDE_F   (64.000),     // 650/64 = 10.156 MHz
`endif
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
    wire core_clk_extra_lock = core_mmcm_locked;
`else
    // Fabric /8 divider (legacy): 3-bit free-running counter, bit2 = /8, 50% duty.
    reg [2:0] y2_div4_q;
    always @(posedge ui_clk_w or posedge ui_clk_sync_rst_w) begin
        if (ui_clk_sync_rst_w) y2_div4_q <= 3'b000;
        else                   y2_div4_q <= y2_div4_q + 3'b001;
    end
    wire y2_core_clk_pre = y2_div4_q[2];   // bit2 toggles every 4 ui_clk cycles -> /8, 50% duty
    BUFG u_core_clk_bufg (.I(y2_core_clk_pre), .O(core_clk));
    wire core_clk_extra_lock = 1'b1;
`endif

    // 2026-06-08 Fix B: removed CPU_RESETN from sync-chain async reset.
    // Silicon ILA across hw019 + hw021 (silicon_FINAL_ROOT_CAUSE_2026_06_08_1125.md)
    // proved: mmcm_locked=1 const + ui_clk_sync_rst=0 const but core_reset_n=0
    // const → async reset must be asserted; only remaining variable is
    // CPU_RESETN. Hypothesis: CPU_RESETN glitches/stuck low on this board
    // after re-plug. Decoupling here releases the sync chain. CPU_RESETN
    // still routes to wrapper's sys_rst_w upstream → user can still reset
    // the board via the button (resets MIG + everything else).
    wire y2_mig_rst_n = mmcm_locked_w & ~ui_clk_sync_rst_w & core_clk_extra_lock;
    // 2026-06-08 silicon-root-cause fix: extend CDC sync chain 4->6 stages,
    // explicit initial value 0, DONT_TOUCH so Vivado cannot collapse it.
    // Silicon evidence (DEEP-C ILA): with the 4-stage chain and missing
    // CDC constraints on init_calib_complete_w (ui_clk) -> sync[0] (core_clk),
    // y2_core_rst_sync stayed at 4'b0 forever -> core never released from
    // reset -> wedge across all bitstreams. Pair with set_max_delay
    // -datapath_only + set_false_path -hold in run_impl_y2.tcl.
    // 2026-06-09 hw040 axi_cdc-settle FIX:
    // hw038 proved: AND-gate `sync[5] & hold_cnt[12]` was broken on silicon
    //              (both = 1 but output stuck at 0; Vivado replication issue).
    // hw039 proved: bypassing hold_cnt releases core_reset_n correctly,
    //              core executes, BUT memory accesses are extremely slow
    //              (axi_cdc bridge between core_clk and mig_clk not settled).
    //
    // hw040 approach: DELAY init_calib_complete_w by 4096 ui_clk cycles
    //                 INSIDE ui_clk domain BEFORE feeding to sync chain.
    //                 This gives axi_cdc 4096 mig-clk cycles to settle BEFORE
    //                 sync[5] ever rises. After sync[5]=1, core releases ASAP.
    // Benefits over prior hold_cnt approach:
    //   - No final AND gate (the buggy pattern is eliminated)
    //   - core_reset_n = sync[5] alone (proven to work in hw039)
    //   - Settle delay is added pre-chain, in ui_clk domain (where init_calib lives)
    //   - 4096 cycles * ~12.3 ns = ~50 µs settling time for axi_cdc gray FIFO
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

    // CDC sync chain: 6 stages from ui_clk → core_clk on init_calib_settled.
    // Async reset still gated by y2_mig_rst_n (mmcm_locked & ~ui_sync_rst).
    (* ASYNC_REG = "TRUE", DONT_TOUCH = "true" *) reg [5:0] y2_core_rst_sync = 6'b0;
    always @(posedge core_clk or negedge y2_mig_rst_n) begin
        if (!y2_mig_rst_n) y2_core_rst_sync <= 6'b0;
        else               y2_core_rst_sync <= {y2_core_rst_sync[4:0], init_calib_settled};
    end

    // Simple direct release — no AND gate (avoids the high-fanout Vivado-replication bug).
    wire core_reset_n = y2_core_rst_sync[5];
`else
    // Single clock domain: core_clk == ui_clk.
    wire core_clk     = ui_clk_w;
    wire core_reset_n = CPU_RESETN & mmcm_locked_w;
`endif

    // Switches → GPIO[15:0] input; LED[14:1] ← GPIO[14:1]; LED[0] = DDR2 calib done
    wire [31:0] i_gpio_w = {16'b0, SW};
    wire [31:0] o_gpio_w;
`ifdef LIVENESS_STATUS
    // ===================================================================
    // Phase 0 free-running-domain liveness probe (THROWAWAY diagnostic;
    // ONBOARD_JTAG_BRINGUP_PLAN.md §2). Every readout lives in the raw
    // sys_clk_ibuf (100 MHz, always-on) domain or is a level synchronized
    // INTO that domain, and is cleared ONLY by CPU_RESETN (sys_rst_w) —
    // never by core_reset_n — so the instrument stays alive even if the
    // MMCM / MIG / core_clk are dead (the prior sticky-LED probe was blind
    // precisely because it sat in the held-reset core_clk domain). Strip
    // before any production bitstream (Plan §7).
    //
    // Readout (see plan §2 truth table for interpretation):
    //   LED0  = raw 100 MHz heartbeat  (board + input clock + fabric alive)
    //   LED1  = mmcm_locked            (MIG MMCM lock asserted?)
    //   LED2  = init_calib_complete    (DDR2 calibration done?)  <-- linchpin
    //   LED3  = ui_clk heartbeat       (MIG producing ui_clk?)
    //   LED4  = core_clk heartbeat     (Johnson /3 + BUFG running?)
    //   LED5  = core_reset_n           (system reset ever deasserts?)
    //   LED6  = ui_clk_sync_rst
    //   LED15 = init_calib_complete    (kept as the existing board-alive marker)
    // MSB of a 26-bit counter @100 MHz toggles ~0.75 Hz (clearly visible).
    reg [25:0] hb_sys, hb_ui, hb_core;
    always @(posedge sys_clk_ibuf or posedge sys_rst_w)
        if (sys_rst_w) hb_sys  <= 26'd0; else hb_sys  <= hb_sys  + 26'd1;
    always @(posedge ui_clk_w   or posedge sys_rst_w)
        if (sys_rst_w) hb_ui   <= 26'd0; else hb_ui   <= hb_ui   + 26'd1;
    always @(posedge core_clk   or posedge sys_rst_w)
        if (sys_rst_w) hb_core <= 26'd0; else hb_core <= hb_core + 26'd1;

    // 2-FF synchronizers of the suspect levels into the always-on domain so
    // the readout survives even if core_clk is dead.
    (* ASYNC_REG = "TRUE" *) reg [1:0] s_lock, s_calib, s_crstn, s_uisr;
    always @(posedge sys_clk_ibuf or posedge sys_rst_w) begin
        if (sys_rst_w) begin
            s_lock <= 2'd0; s_calib <= 2'd0; s_crstn <= 2'd0; s_uisr <= 2'd0;
        end else begin
            s_lock  <= {s_lock [0], mmcm_locked_w};
            s_calib <= {s_calib[0], init_calib_complete_w};
            s_crstn <= {s_crstn[0], core_reset_n};
            s_uisr  <= {s_uisr [0], ui_clk_sync_rst_w};
        end
    end

    assign LED = { init_calib_complete_w,   // LED15  board-alive marker
                   8'd0,                     // LED14..7 unused
                   s_uisr[1],                // LED6   ui_clk_sync_rst
                   s_crstn[1],               // LED5   core_reset_n
                   hb_core[25],              // LED4   core_clk heartbeat
                   hb_ui[25],                // LED3   ui_clk heartbeat
                   s_calib[1],               // LED2   init_calib_complete
                   s_lock[1],                // LED1   mmcm_locked
                   hb_sys[25] };             // LED0   raw 100 MHz heartbeat
`elsif BSCAN_LED_DEBUG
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
        // POLARITY FIX (2026-06-04): soc_top.sys_rst feeds the MIG, which is
        // RST_ACT_LOW=1 -> ACTIVE-LOW (0 = reset). CPU_RESETN is also active-low
        // (Nexys A7 button, released = 1). Pass it through directly. The prior
        // `.sys_rst(sys_rst_w)` fed ~CPU_RESETN (active-HIGH), so during normal
        // operation (CPU_RESETN=1) the MIG saw sys_rst=0 = reset and was HELD IN
        // RESET forever -> MMCM never locked, no ui_clk/core_clk, core_reset_n
        // never released, DM stuck in reset (dmcontrol=0x0). The Verilator TB
        // drove this port active-low (sys_rst_n=1 in run), so every sim passed
        // while HW never came up. Confirmed by the LIVENESS_STATUS LED probe:
        // LD1 mmcm_locked=0, LD3 ui_clk dead, LD6 ui_clk_sync_rst=1.
        // (sys_rst_w stays active-high for the PLLE2 RST and the LED probe.)
        // 2026-06-12 (4-dim audit fix C): the 200 MHz IDELAYCTRL refclk is driven
        // by u_refclk_pll, and the MIG's own iodelay_ctrl.v requires the refclk
        // PLL LOCKED to be folded into the IDELAYCTRL/MIG reset (UG586). Hold the
        // MIG in reset (active-low) until refclk_pll_locked so IODELAY taps don't
        // calibrate against an unstable 200 MHz clock -> marginal DQ/DQS capture
        // (silicon-only at-speed memory failures). refclk_pll_locked was generated
        // but previously unused.
        .sys_rst                (CPU_RESETN & refclk_pll_locked),

        .init_calib_complete    (init_calib_complete_w),
        .ui_clk_o               (ui_clk_w),
        .ui_clk_sync_rst_o      (ui_clk_sync_rst_w),
        .mmcm_locked_o          (mmcm_locked_w)
`ifdef BSCAN_LED_DEBUG
        , .dbg_led_o            (dbg_led_w8)
`endif
    );

endmodule
