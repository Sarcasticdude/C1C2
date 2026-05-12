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
    parameter int CLK_PERIOD_TOLERANCE_PCT = 5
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
    // Calibration delay — 64 cycles after rst deasserts, then high.
    // ==========================================================
    logic [6:0] calib_cnt;
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            calib_cnt <= '0;
            init_calib_complete <= 1'b0;
        end else begin
            if (calib_cnt < 7'd64) calib_cnt <= calib_cnt + 1;
            init_calib_complete <= (calib_cnt >= 7'd50);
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

    assign awready = (wr_state == WR_IDLE) && init_calib_complete;
    assign wready  = (wr_state == WR_BURST);

    always_ff @(posedge clk) begin
        if (rst) begin
            wr_state    <= WR_IDLE;
            wr_addr     <= '0;
            wr_id       <= '0;
            wr_beat_cnt <= '0;
            wr_len      <= '0;
            bvalid      <= 1'b0;
            bresp       <= 2'b00;
            bid         <= '0;
        end else begin
            case (wr_state)
                WR_IDLE: begin
                    if (awvalid && awready) begin
                        wr_addr     <= awaddr;
                        wr_id       <= awid;
                        wr_len      <= awlen;
                        wr_beat_cnt <= '0;
                        wr_state    <= WR_BURST;
                    end
                end
                WR_BURST: begin
                    if (wvalid && wready) begin
                        for (int b = 0; b < 8; b++) begin
                            if (wstrb[b]) mem[wr_addr + b] = wdata[b*8 +: 8];
                        end
                        wr_addr     <= wr_addr + 8;
                        wr_beat_cnt <= wr_beat_cnt + 1;
                        if (wlast) begin
                            wr_state <= WR_RESP;
                            bvalid   <= 1'b1;
                            bresp    <= 2'b00;
                            bid      <= wr_id;
                        end
                    end
                end
                WR_RESP: begin
                    if (bvalid && bready) begin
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

    assign arready = (rd_state == RD_IDLE) && init_calib_complete;

    // Read data: gather 8 bytes from sparse mem (default 0 for unwritten).
    function automatic [63:0] read_qword(input longint base);
        bit [63:0] r;
        for (int b = 0; b < 8; b++) begin
            r[b*8 +: 8] = mem.exists(base + b) ? mem[base + b] : 8'h00;
        end
        return r;
    endfunction

    always_ff @(posedge clk) begin
        if (rst) begin
            rd_state    <= RD_IDLE;
            rd_addr     <= '0;
            rd_beat_cnt <= '0;
            rd_len      <= '0;
            rvalid      <= 1'b0;
            rid         <= '0;
            rlast       <= 1'b0;
            rresp       <= 2'b00;
            rdata       <= '0;
        end else begin
            case (rd_state)
                RD_IDLE: begin
                    if (arvalid && arready) begin
                        rd_addr     <= araddr;
                        rd_len      <= arlen;
                        rd_beat_cnt <= '0;
                        rid         <= arid;
                        rresp       <= 2'b00;
                        rdata       <= read_qword(araddr);
                        rlast       <= (arlen == 8'd0);
                        rvalid      <= 1'b1;
                        rd_state    <= RD_BURST;
                    end
                end
                RD_BURST: begin
                    if (rvalid && rready) begin
                        if (rd_beat_cnt == rd_len) begin
                            rvalid   <= 1'b0;
                            rlast    <= 1'b0;
                            rd_state <= RD_IDLE;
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
