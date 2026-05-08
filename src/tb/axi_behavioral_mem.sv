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

module axi_behavioral_mem (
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
