`timescale 1ns/1ps
//-----------------------------------------------------------------------------
// axi_behavioral_mem — sim-only fast AXI memory (Plan F C2 scaffold)
//
// Drop-in replacement for `mig_7series_0` for boot-smoke simulations. Mirrors
// the MIG's user-side AXI port set (6-bit IDs, 64-bit data, 32-bit address,
// 8-bit awlen) and exposes `init_calib_complete` so existing TB hooks work.
//
// SIM ONLY — synthesis must NEVER instantiate this. Gated by
// `+define+BEHAVIORAL_DDR` at the soc_top instantiation site (TBD); this file
// itself lives under src/tb/ so it's not in synthesis filelists.
//
// Storage: SystemVerilog associative array (sparse). Memory only allocated
// for written/read addresses, so 128 MB address space at no upfront cost.
// $readmemh-based preload via hierarchical TB hook (tb_mig_top patches the
// TB-side preload to call `init_from_file()` on this instance in BEHAVIORAL_DDR
// mode — see TODO in soc_top.sv integration block).
//
// Behavior:
//   - AR → R: 1-cycle latency per beat; arlen+1 beats; rresp=OKAY.
//   - AW + W → B: write each beat as it arrives; B fires after WLAST; bresp=OKAY.
//   - init_calib_complete deasserted for the first 64 cycles after rst, then
//     held high. Mirrors the MIG's reset-then-calibrate handshake.
//   - Reads of unwritten addresses return 0 (rather than X) so boot software
//     that walks uninitialized DRAM doesn't take spurious access faults.
//
// NOT YET INTEGRATED — see Plan F C2 in CLAUDE.md for the soc_top.sv glue
// (fake ui_clk/mmcm_locked, ddr2_* tie-offs, calib counter, instantiation).
//-----------------------------------------------------------------------------

module axi_behavioral_mem #(
    // Expected clk period in ps. Set to the synthesized MIG's sys_clk_i period
    // (stock-board Nexys A7-100T = 10000 ps / 100 MHz). The model measures the
    // actual clk period after reset and fatals if it doesn't match — mirrors
    // the real MIG's PHASER_REF "Invalid average CLKIN frequency detected"
    // check (mig_7series_0/.../unisims/PHASER_REF.v:155). Set to 0 to disable.
    parameter int EXPECTED_CLK_PERIOD_PS   = 10000,
    parameter int CLK_PERIOD_TOLERANCE_PCT = 5,
    // Phase 12-MIG-LITE timing params (default = previous fast behaviour). When
    // configured at the soc_top instantiation site to realistic values, the model
    // exposes silicon-MIG-shaped timing: long calibration, multi-cycle read/write
    // latency, periodic refresh stalls, and bursty awready/arready back-pressure.
    // This surfaces RTL bugs that hide on the 1-cycle behavioural path (e.g.
    // stores never draining because the LSU assumes 1-cycle bvalid).
    // INIT_CALIB_CYCLES: how many ui_clk cycles before init_calib_complete asserts.
    //   Real MIG ~32k @ 81 MHz; fast default 64.
    parameter int INIT_CALIB_CYCLES        = 64,
    // READ_LATENCY_CYC: cycles from arvalid+arready acceptance to rvalid (first beat).
    //   Real MIG ~5-8; fast default 0 (= 1-cycle assoc-array lookup).
    parameter int READ_LATENCY_CYC         = 0,
    // WRITE_RESP_LATENCY_CYC: cycles from wlast handshake to bvalid.
    //   Real MIG ~4-6; fast default 0 (= same cycle).
    parameter int WRITE_RESP_LATENCY_CYC   = 0,
    // REFRESH_PERIOD_CYC / REFRESH_STALL_CYC: simulate DDR refresh by deasserting
    //   awready/arready for REFRESH_STALL_CYC cycles every REFRESH_PERIOD_CYC.
    //   Real DDR2 refresh ~7.8 µs (≈635 cyc @ 81 MHz) × ~12 cyc stall.
    //   Fast default 0/0 = disabled.
    parameter int REFRESH_PERIOD_CYC       = 0,
    parameter int REFRESH_STALL_CYC        = 0
)(
    input  logic         clk,
    input  logic         rst,                  // active-high; gates calib counter

    output logic         init_calib_complete,

    // Write Address Channel
    input  logic         awvalid,
    output logic         awready,
    input  logic [31:0]  awaddr,
    input  logic [5:0]   awid,
    input  logic [7:0]   awlen,
    input  logic [1:0]   awburst,

    // Write Data Channel
    input  logic         wvalid,
    output logic         wready,
    input  logic [63:0]  wdata,
    input  logic [7:0]   wstrb,
    input  logic         wlast,

    // Write Response Channel
    output logic         bvalid,
    input  logic         bready,
    output logic [1:0]   bresp,
    output logic [5:0]   bid,

    // Read Address Channel
    input  logic         arvalid,
    output logic         arready,
    input  logic [31:0]  araddr,
    input  logic [5:0]   arid,
    input  logic [7:0]   arlen,
    input  logic [1:0]   arburst,

    // Read Data Channel
    output logic         rvalid,
    input  logic         rready,
    output logic [63:0]  rdata,
    output logic [5:0]   rid,
    output logic         rlast,
    output logic [1:0]   rresp
);

    // ==========================================================
    // Sparse memory: assoc array indexed by byte-address.
    // ==========================================================
    bit [7:0] mem [longint];

    // ==========================================================
    // Calibration delay — INIT_CALIB_CYCLES (default 64) after rst deasserts.
    // Real MIG takes ~32k ui_clk cycles for memory training; the lite mode bumps
    // this so RTL paths that touch DRAM during calibration (e.g. premature L2
    // refill, or a debug load before DM has stalled the core) are exercised the
    // same way as on silicon.
    // ==========================================================
    // FAST_DDR (sim-only, 2026-06-23): accelerated-boot variant. The default
    // BEHAVIORAL_DDR path already runs at 0-cycle per-access read/write latency,
    // so the only remaining sim-only calibration cost is INIT_CALIB_CYCLES. Under
    // +define+FAST_DDR we collapse that one-shot calibration window to a single
    // cycle. This is a TB/sim-model-only timing knob (it does NOT touch any RTL
    // logic in src/soc/**) and is fully gated: when FAST_DDR is undefined the
    // calibration window is exactly INIT_CALIB_CYCLES, byte-identical to the
    // canonical model. The EXPECTED_CLK_PERIOD_PS guard below is unaffected.
`ifdef FAST_DDR
    localparam int CALIB_THRESH = 1;
`else
    localparam int CALIB_THRESH = INIT_CALIB_CYCLES;
`endif
    logic [31:0] calib_cnt;
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            calib_cnt <= '0;
            init_calib_complete <= 1'b0;
        end else begin
            if (calib_cnt < CALIB_THRESH) calib_cnt <= calib_cnt + 1;
            // assert exactly when count reaches the threshold (one shot via the
            // < condition above stops counting at that value).
            init_calib_complete <= (calib_cnt >= CALIB_THRESH);
        end
    end

    // ==========================================================
    // Refresh-stall generator (Phase 12-MIG-LITE). Every REFRESH_PERIOD_CYC
    // cycles, deassert awready/arready for REFRESH_STALL_CYC cycles, modelling
    // a DDR refresh. Disabled (period=0) by default.
    // ==========================================================
    logic [31:0] refresh_cnt;
    logic        refresh_stall;
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            refresh_cnt   <= '0;
            refresh_stall <= 1'b0;
        end else if (REFRESH_PERIOD_CYC == 0 || !init_calib_complete) begin
            refresh_cnt   <= '0;
            refresh_stall <= 1'b0;
        end else begin
            if (refresh_cnt + 1 >= REFRESH_PERIOD_CYC + REFRESH_STALL_CYC) begin
                refresh_cnt   <= '0;
                refresh_stall <= 1'b0;
            end else if (refresh_cnt + 1 >= REFRESH_PERIOD_CYC) begin
                refresh_cnt   <= refresh_cnt + 1;
                refresh_stall <= 1'b1;
            end else begin
                refresh_cnt   <= refresh_cnt + 1;
                refresh_stall <= 1'b0;
            end
        end
    end

    // ==========================================================
    // Input-clock-period sanity check (PHASER_REF surrogate).
    // The real MIG's PHASER_REF measures the average CLKIN period
    // during calibration and complains if it falls outside its
    // synthesized expected range; that check is how we caught the
    // stale tb_mig_top CLKIN_PERIOD=3077 ps regression (commit
    // cf76ead). The behavioral model previously had no such check,
    // so the same misconfig would have silently passed Verilator.
    // Measure the period over a handful of cycles after reset and
    // $fatal on a mismatch.
    // ==========================================================
    initial begin : clk_period_check
        realtime t_first, t_last;
        real     measured_ps, lo_ps, hi_ps;
        int      n_samples = 8;

        if (EXPECTED_CLK_PERIOD_PS == 0) begin
            $display("[axi_behavioral_mem] clk-period check disabled (EXPECTED_CLK_PERIOD_PS=0)");
        end else begin
            // Defensive against X-init: explicit equality polls (cf. CLAUDE.md
            // Common Issue #27 — Verilator + tb_mig_top X-init quirk).
            wait (rst === 1'b1);
            wait (rst === 1'b0);
            @(posedge clk);
            @(posedge clk);
            t_first = $realtime;
            repeat (n_samples) @(posedge clk);
            t_last = $realtime;
            // Timescale here is 1ns/1ps → $realtime is in ns; convert to ps.
            measured_ps = (t_last - t_first) * 1000.0 / real'(n_samples);
            lo_ps = real'(EXPECTED_CLK_PERIOD_PS) * (100.0 - real'(CLK_PERIOD_TOLERANCE_PCT)) / 100.0;
            hi_ps = real'(EXPECTED_CLK_PERIOD_PS) * (100.0 + real'(CLK_PERIOD_TOLERANCE_PCT)) / 100.0;
            if (measured_ps < lo_ps || measured_ps > hi_ps) begin
                $display("");
                $display("**********************************************************************");
                $display("[axi_behavioral_mem] FATAL: input clk period out of expected range.");
                $display("                     measured = %0.2f ps  (%0.2f MHz)",
                         measured_ps, 1.0e6/measured_ps);
                $display("                     expected = %0d ps    (%0.2f MHz, +/-%0d%%)",
                         EXPECTED_CLK_PERIOD_PS,
                         1.0e6/real'(EXPECTED_CLK_PERIOD_PS),
                         CLK_PERIOD_TOLERANCE_PCT);
                $display("");
                $display("  Mirrors the real MIG's PHASER_REF 'Invalid average CLKIN");
                $display("  frequency detected' check. Under +define+BEHAVIORAL_DDR the");
                $display("  MIG model is bypassed, so this is the only line of defense");
                $display("  against a stale tb_mig_top.sv CLKIN_PERIOD (cf. commit cf76ead,");
                $display("  CLKIN_PERIOD 3077 -> 10000 ps after MIG regen to stock board).");
                $display("");
                $display("  Fix: align tb_mig_top.sv CLKIN_PERIOD with the synthesized MIG's");
                $display("  sys_clk_i, or override axi_behavioral_mem EXPECTED_CLK_PERIOD_PS");
                $display("  on its instantiation site in soc_top.sv.");
                $display("**********************************************************************");
                $display("");
                $fatal(1, "BEHAVIORAL_DDR clk-period mismatch (measured %0.2f ps, expected %0d ps)",
                       measured_ps, EXPECTED_CLK_PERIOD_PS);
            end else begin
                $display("[axi_behavioral_mem] clk period %0.2f ps (%0.2f MHz) -- OK (expected %0d ps, +/-%0d%%)",
                         measured_ps, 1.0e6/measured_ps,
                         EXPECTED_CLK_PERIOD_PS, CLK_PERIOD_TOLERANCE_PCT);
            end
        end
    end

    // ==========================================================
    // External preload hook — TB calls this to initialize memory
    // from a hex file (e.g. inst_formatted.hex / data_formatted.hex).
    // ==========================================================
    task automatic preload_from_hex(input string path, input longint base);
        int fh;
        int byte_addr;
        bit [7:0] byte_val;
        int rc;
        fh = $fopen(path, "rb");
        if (fh == 0) begin
            $display("[axi_behavioral_mem] FATAL: cannot open %s", path);
            return;
        end
        byte_addr = 0;
        forever begin
            rc = $fread(byte_val, fh);
            if (rc <= 0) break;
            mem[base + byte_addr] = byte_val;
            byte_addr = byte_addr + 1;
        end
        $fclose(fh);
        $display("[axi_behavioral_mem] preload %s -> %h: %0d bytes",
                 path, base, byte_addr);
    endtask

    // ==========================================================
    // WRITE CHANNEL
    // ==========================================================
    typedef enum logic [1:0] { WR_IDLE, WR_BURST, WR_RESP } wr_state_t;
    wr_state_t   wr_state;
    logic [31:0] wr_addr;
    logic [5:0]  wr_id;
    logic [7:0]  wr_beat_cnt;
    logic [7:0]  wr_len;

    assign awready = (wr_state == WR_IDLE) && init_calib_complete && !refresh_stall;
    assign wready  = (wr_state == WR_BURST);

    // Pending write-response delay counter (for WRITE_RESP_LATENCY_CYC).
    logic [31:0] wr_resp_delay_cnt;
    // DDR_FAULTINJ (2026-09-15, sim-only plusargs; all default 0 => original behaviour):
    //   +ddr_commit_at_b      hold W beats, commit to mem only on the B handshake
    //   +ddr_bstall_every=N   every N-th write response delayed by +ddr_bstall_cyc=M extra cycles
    //   +ddr_rstall_every=N   every N-th read delayed by +ddr_rstall_cyc=M extra cycles
    //   +ddr_rsample_at_ar    latch the first read beat's data at AR acceptance (MIG-like snapshot)
    int fi_commit_at_b, fi_bstall_every, fi_bstall_cyc, fi_rstall_every, fi_rstall_cyc, fi_rsample_at_ar;
    int fi_wr_count, fi_rd_count;
    initial begin
        fi_commit_at_b   = $test$plusargs("ddr_commit_at_b");
        fi_rsample_at_ar = $test$plusargs("ddr_rsample_at_ar");
        if (!$value$plusargs("ddr_bstall_every=%d", fi_bstall_every)) fi_bstall_every = 0;
        if (!$value$plusargs("ddr_bstall_cyc=%d",   fi_bstall_cyc))   fi_bstall_cyc   = 0;
        if (!$value$plusargs("ddr_rstall_every=%d", fi_rstall_every)) fi_rstall_every = 0;
        if (!$value$plusargs("ddr_rstall_cyc=%d",   fi_rstall_cyc))   fi_rstall_cyc   = 0;
        if (fi_commit_at_b || fi_bstall_every || fi_rstall_every || fi_rsample_at_ar)
            $display("[DDR_FI] commit_at_b=%0d bstall_every=%0d bstall_cyc=%0d rstall_every=%0d rstall_cyc=%0d rsample_at_ar=%0d",
                     fi_commit_at_b, fi_bstall_every, fi_bstall_cyc, fi_rstall_every, fi_rstall_cyc, fi_rsample_at_ar);
    end
    logic [31:0] fi_pend_addr [0:15];
    logic [63:0] fi_pend_data [0:15];
    logic [7:0]  fi_pend_strb [0:15];
    int          fi_pend_n;
    function automatic int fi_wr_lat(input int cnt);
        int l; l = WRITE_RESP_LATENCY_CYC;
        if (fi_bstall_every > 0 && (cnt % fi_bstall_every) == (fi_bstall_every - 1)) l = l + fi_bstall_cyc;
        return l;
    endfunction
    typedef enum logic [1:0] { WR_IDLE2 = 2'b00, WR_BURST2 = 2'b01, WR_RESP_WAIT2 = 2'b10, WR_RESP2 = 2'b11 } wr_state_ext_t;
    // (Note: keeping the original wr_state_t/wr_state for compatibility — we
    // add a separate response-delay phase by latching WR_RESP only after the
    // delay timer elapses.)

    always_ff @(posedge clk) begin
        if (rst) begin
            wr_state          <= WR_IDLE;
            wr_addr           <= '0;
            wr_id             <= '0;
            wr_beat_cnt       <= '0;
            wr_len            <= '0;
            bvalid            <= 1'b0;
            bresp             <= 2'b00;
            bid               <= '0;
            wr_resp_delay_cnt <= '0;
            fi_pend_n         = 0;
            fi_wr_count       = 0;
        end else begin
            case (wr_state)
                WR_IDLE: begin
                    if (awvalid && awready) begin
                        // AXI awsize=3 (8-byte) transfer: wstrb selects bytes within the
                        // 8-byte-aligned word. Align the base so awaddr bit[2]=1 + wstrb=0xF0
                        // lands in the upper word (a compliant slave/MIG does this). DIAGNOSTIC.
                        wr_addr     <= {awaddr[31:3], 3'b000};
                        wr_id       <= awid;
                        wr_len      <= awlen;
                        wr_beat_cnt <= '0;
                        wr_state    <= WR_BURST;
                    end
                end
                WR_BURST: begin
                    if (wvalid && wready) begin
                        if (fi_commit_at_b && fi_pend_n < 16) begin
                            fi_pend_addr[fi_pend_n] = wr_addr; fi_pend_data[fi_pend_n] = wdata; fi_pend_strb[fi_pend_n] = wstrb;
                            fi_pend_n = fi_pend_n + 1;
                        end else begin
                            for (int b = 0; b < 8; b++) begin
                                if (wstrb[b]) mem[wr_addr + b] = wdata[b*8 +: 8];
                            end
                        end
                        wr_addr     <= wr_addr + 8;
                        wr_beat_cnt <= wr_beat_cnt + 1;
                        if (wlast) begin
                            fi_wr_count = fi_wr_count + 1;
                            if (fi_wr_lat(fi_wr_count - 1) == 0) begin
                                wr_state <= WR_RESP;
                                bvalid   <= 1'b1;
                                bresp    <= 2'b00;
                                bid      <= wr_id;
                            end else begin
                                // Delay bvalid by WRITE_RESP_LATENCY_CYC cycles
                                // — encoded as a transient state holding wr_state
                                // == WR_BURST with bvalid still low; we reuse
                                // wr_beat_cnt as the countdown sentinel by
                                // dropping back into WR_IDLE only when delay done.
                                wr_state          <= WR_RESP;
                                wr_resp_delay_cnt <= fi_wr_lat(fi_wr_count - 1);
                                bvalid            <= 1'b0;
                                bresp             <= 2'b00;
                                bid               <= wr_id;
                            end
                        end
                    end
                end
                WR_RESP: begin
                    if (wr_resp_delay_cnt != 0) begin
                        wr_resp_delay_cnt <= wr_resp_delay_cnt - 1;
                        if (wr_resp_delay_cnt == 1)
                            bvalid <= 1'b1;
                    end else if (bvalid && bready) begin
                        if (fi_commit_at_b) begin
                            for (int k = 0; k < fi_pend_n; k++)
                                for (int b = 0; b < 8; b++)
                                    if (fi_pend_strb[k][b]) mem[fi_pend_addr[k] + b] = fi_pend_data[k][b*8 +: 8];
                            fi_pend_n = 0;
                        end
                        bvalid   <= 1'b0;
                        wr_state <= WR_IDLE;
                    end
                end
            endcase
        end
    end

    // ==========================================================
    // READ CHANNEL
    // ==========================================================
    typedef enum logic { RD_IDLE, RD_BURST } rd_state_t;
    rd_state_t   rd_state;
    logic [31:0] rd_addr;
    logic [7:0]  rd_beat_cnt;
    logic [7:0]  rd_len;

    typedef enum logic [1:0] { RD_IDLE_S = 2'b00, RD_LAT_S = 2'b01, RD_BURST_S = 2'b10 } rd_state_ext_t;
    rd_state_ext_t rd_state2;
    // 2026-09-15: gate on rd_state2 (the true FSM state). rd_state stays RD_IDLE during the
    // READ_LATENCY/stall phase (RD_LAT_S), so arready was high there and a second AR was
    // accepted and silently DROPPED (its R never returned) -> false L2ACK/access-fault "bugs".
    assign arready = (rd_state2 == RD_IDLE_S) && init_calib_complete && !refresh_stall;

    // Read data: gather 8 bytes from sparse mem (default 0 for unwritten).
    function automatic [63:0] read_qword(input longint base);
        bit [63:0] r;
        for (int b = 0; b < 8; b++) begin
            r[b*8 +: 8] = mem.exists(base + b) ? mem[base + b] : 8'h00;
        end
        return r;
    endfunction

    // Read-latency delay counter (READ_LATENCY_CYC > 0). When non-zero, the
    // first beat's rvalid asserts that many cycles after arvalid acceptance.
    logic [31:0] rd_lat_cnt;
    logic [63:0] fi_rsnap;
    function automatic int fi_rd_lat(input int cnt);
        int l; l = READ_LATENCY_CYC;
        if (fi_rstall_every > 0 && (cnt % fi_rstall_every) == (fi_rstall_every - 1)) l = l + fi_rstall_cyc;
        return l;
    endfunction
    // We extend rd_state with a latency state via a second rd_state variable.

    always_ff @(posedge clk) begin
        if (rst) begin
            rd_state    <= RD_IDLE;
            rd_state2   <= RD_IDLE_S;
            rd_addr     <= '0;
            rd_beat_cnt <= '0;
            rd_len      <= '0;
            rvalid      <= 1'b0;
            rid         <= '0;
            rlast       <= 1'b0;
            rresp       <= 2'b00;
            rdata       <= '0;
            rd_lat_cnt  <= '0;
            fi_rd_count  = 0;
        end else begin
            unique case (rd_state2)
                RD_IDLE_S: begin
                    if (arvalid && arready) begin
                        // As for writes above: a beat carries the 8-byte-aligned word, with each
                        // byte in its own lane, whatever the low address bits are (a compliant
                        // slave/MIG does this). Without it an uncached read of DRAM at an address
                        // that is not a multiple of 8 returned the bytes shifted (C1C2 shared window).
                        rd_addr     <= {araddr[31:3], 3'b000};
                        rd_len      <= arlen;
                        rd_beat_cnt <= '0;
                        rid         <= arid;
                        rresp       <= 2'b00;
                        fi_rsnap     = read_qword({araddr[31:3], 3'b000});
                        fi_rd_count  = fi_rd_count + 1;
                        if (fi_rd_lat(fi_rd_count - 1) == 0) begin
                            rdata    <= read_qword({araddr[31:3], 3'b000});
                            rlast    <= (arlen == 8'd0);
                            rvalid   <= 1'b1;
                            rd_state <= RD_BURST;
                            rd_state2 <= RD_BURST_S;
                        end else begin
                            rd_lat_cnt <= fi_rd_lat(fi_rd_count - 1);
                            rd_state2  <= RD_LAT_S;
                            if (fi_rd_lat(fi_rd_count - 1) > READ_LATENCY_CYC)
                                $display("[%0t] [DDR_FI] RSTALL start #%0d araddr=%08h arid=%0d arlen=%0d lat=%0d", $time, fi_rd_count, araddr, arid, arlen, fi_rd_lat(fi_rd_count - 1));
                        end
                    end
                end
                RD_LAT_S: begin
                    if (rd_lat_cnt > 1) begin
                        rd_lat_cnt <= rd_lat_cnt - 1;
                    end else begin
                        if (fi_rstall_every > 0 && ((fi_rd_count - 1) % fi_rstall_every) == (fi_rstall_every - 1))
                            $display("[%0t] [DDR_FI] RSTALL deliver #%0d addr=%08h rid=%0d", $time, fi_rd_count, rd_addr, rid);
                        rdata     <= fi_rsample_at_ar ? fi_rsnap : read_qword(rd_addr);
                        rlast     <= (rd_len == 8'd0);
                        rvalid    <= 1'b1;
                        rd_state  <= RD_BURST;
                        rd_state2 <= RD_BURST_S;
                    end
                end
                RD_BURST_S: begin
                    if (rvalid && rready) begin
                        if (rd_beat_cnt == rd_len) begin
                            rvalid    <= 1'b0;
                            rlast     <= 1'b0;
                            rd_state  <= RD_IDLE;
                            rd_state2 <= RD_IDLE_S;
                        end else begin
                            rd_addr     <= rd_addr + 8;
                            rd_beat_cnt <= rd_beat_cnt + 1;
                            rdata       <= read_qword(rd_addr + 8);
                            rlast       <= ((rd_beat_cnt + 1) == rd_len);
                        end
                    end
                end
            endcase
        end
    end

endmodule
