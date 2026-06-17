`timescale 1ns/1ps
//-----------------------------------------------------------------------------
// AXI4 Slave Memory
// - Supports burst transactions (awlen/arlen up to 3 for 4-beat bursts)
// - Proper AXI4 handshake compliance
// - 64-bit data bus (8 bytes per beat, 32 bytes per 4-beat burst)
//-----------------------------------------------------------------------------
module axi_mem_slave #(
    parameter MEM_BYTES = 1 << 14,
    // Optional synthesis-time BRAM preload. When non-empty, $readmemh loads the
    // file (byte-wide hex with @addr markers, e.g. produced by bin2mem.py) into
    // `mem` at elaboration. Vivado uses this to initialize the inferred BRAM at
    // bitstream-gen so the core boots from BRAM at reset with no JTAG load.
    // Default "" keeps the original (uninitialized) behavior for sim/MIG flows.
    parameter MEM_INIT_FILE = ""
)(
    input  logic clk,
    input  logic rst,

    // -----------------------------
    // AXI WRITE ADDRESS CHANNEL
    // -----------------------------
    input  logic         awvalid,
    output logic         awready,
    input  logic [31:0]  awaddr,
    input  logic  [5:0]  awid,
    input  logic  [7:0]  awlen,
    input  logic  [1:0]  awburst,

    // -----------------------------
    // AXI WRITE DATA CHANNEL
    // -----------------------------
    input  logic         wvalid,
    output logic         wready,
    input  logic [63:0]  wdata,
    input  logic [7:0]   wstrb,
    input  logic         wlast,

    // -----------------------------
    // AXI WRITE RESPONSE CHANNEL
    // -----------------------------
    output logic         bvalid,
    input  logic         bready,
    output logic [1:0]   bresp,
    output logic [5:0]   bid,

    // -----------------------------
    // AXI READ ADDRESS CHANNEL
    // -----------------------------
    input  logic         arvalid,
    output logic         arready,
    input  logic [31:0]  araddr,
    input  logic [5:0]   arid,
    input  logic [7:0]   arlen,
    input  logic [1:0]   arburst,

    // -----------------------------
    // AXI READ DATA CHANNEL
    // -----------------------------
    output logic         rvalid,
    input  logic         rready,
    output logic [63:0]  rdata,
    output logic [5:0]   rid,
    output logic         rlast,
    output logic [1:0]   rresp
);

    // ==========================================================
    // MEMORY STORAGE
    // ==========================================================
    // The read path (rd_beat_data) is combinational/asynchronous, so Vivado
    // cannot infer block RAM here — it builds distributed (LUT) RAM. That is
    // fine for the small single-clock BRAM-boot diagnostic memory (a few KB),
    // but would be enormous at the 256KB sim default, hence MEM_BYTES is kept
    // small for the FPGA diagnostic. ram_style="distributed" makes the intent
    // explicit and silences the inference-failed warning.
    (* ram_style = "distributed" *) byte mem [0:MEM_BYTES-1];
`ifndef SYNTH_BRAM
    // Sim-only write-tracking shadow (used by waveform debug). Excluded from the
    // single-clock FPGA diagnostic synthesis (SYNTH_BRAM) so it doesn't bloat
    // into registers / block BRAM inference of `mem`.
    bit  written_mask [0:MEM_BYTES-1];
`endif

    // ----------------------------------------------------------------
    // Optional synthesis-time BRAM preload (single-clock BRAM-boot
    // diagnostic). $readmemh is synthesizable for BRAM init in Vivado.
    // The .mem is byte-wide (one byte per entry) with @addr markers, so
    // it maps 1:1 onto the `byte mem[]` array. Address in the .mem is the
    // byte offset from the start of the image (i.e. 0 == 0x80000000 after
    // the & (MEM_BYTES-1) mask), which matches bin2mem.py's output.
    // ----------------------------------------------------------------
    initial begin
        if (MEM_INIT_FILE != "") begin
            $readmemh(MEM_INIT_FILE, mem);
        end
    end

    // ------------------------------------------------------------
    // DEBUG FUNCTION — read one byte from internal memory
    // ------------------------------------------------------------
    function automatic [7:0] dbg_read_byte(input int addr);
        if (addr >= 0 && addr < MEM_BYTES)
            return mem[addr];
        else
            return 8'h00;
    endfunction

    // ==========================================================
    // WRITE CHANNEL STATE MACHINE - Burst Support
    // ==========================================================
    typedef enum logic [1:0] {
        WR_IDLE,
        WR_BURST,
        WR_RESP
    } wr_state_t;

    wr_state_t wr_state_q, wr_state_next;

    // Latched write address channel
    logic [31:0] awaddr_q;
    logic [5:0]  awid_q;
    logic [7:0]  awlen_q;
    logic [1:0]  awburst_q;
    logic [7:0]  wr_beat_cnt_q;  // Current beat counter
    logic [31:0] wr_curr_addr_q; // Current burst address

    // Write state machine - sequential
    always_ff @(posedge clk) begin
        if (rst) begin
            wr_state_q    <= WR_IDLE;
            awaddr_q      <= '0;
            awid_q        <= '0;
            awlen_q       <= '0;
            awburst_q     <= '0;
            wr_beat_cnt_q <= '0;
            wr_curr_addr_q <= '0;
        end else begin
            wr_state_q <= wr_state_next;

            // Latch AW channel when handshake occurs
            if (awvalid && awready) begin
                awaddr_q      <= awaddr;
                awid_q        <= awid;
                awlen_q       <= awlen;
                awburst_q     <= awburst;
                wr_beat_cnt_q <= '0;
                wr_curr_addr_q <= awaddr;
            end

            // Increment address and beat count on each W handshake
            if (wvalid && wready && wr_state_q == WR_BURST) begin
                wr_beat_cnt_q  <= wr_beat_cnt_q + 1;
                wr_curr_addr_q <= wr_curr_addr_q + 8; // 8 bytes per beat (64-bit)
            end
        end
    end

    // Write state machine - combinational next state
    always_comb begin
        wr_state_next = wr_state_q;

        case (wr_state_q)
            WR_IDLE: begin
                if (awvalid && awready) begin
                    wr_state_next = WR_BURST;
                end
            end

            WR_BURST: begin
                if (wvalid && wready && wlast) begin
                    wr_state_next = WR_RESP;
                end
            end

            WR_RESP: begin
                if (bvalid && bready) begin
                    wr_state_next = WR_IDLE;
                end
            end
        endcase
    end

    // AW ready - only accept when idle
    assign awready = (wr_state_q == WR_IDLE);

    // W ready - accept during burst phase
    assign wready = (wr_state_q == WR_BURST);

    // Perform memory write on each W handshake during burst
    wire do_write_w = (wr_state_q == WR_BURST) && wvalid && wready;

    always_ff @(posedge clk) begin
        if (do_write_w) begin
            for (int b = 0; b < 8; b++) begin
                if (wstrb[b]) begin
                    mem[(wr_curr_addr_q + b) & (MEM_BYTES - 1)] <= wdata[b*8 +: 8];
`ifndef SYNTH_BRAM
                    written_mask[(wr_curr_addr_q + b) & (MEM_BYTES - 1)] <= 1;
`endif
                end
            end
        end
    end

    // Write response channel
    always_ff @(posedge clk) begin
        if (rst) begin
            bvalid <= 1'b0;
            bresp  <= 2'b00;
            bid    <= '0;
        end else begin
            if (wr_state_q == WR_BURST && wvalid && wready && wlast) begin
                bvalid <= 1'b1;
                bresp  <= 2'b00;  // OKAY
                bid    <= awid_q;
            end else if (bvalid && bready) begin
                bvalid <= 1'b0;
            end
        end
    end

    // ==========================================================
    // READ CHANNEL STATE MACHINE - Burst Support
    // ==========================================================
    typedef enum logic [1:0] {
        RD_IDLE,
        RD_BURST
    } rd_state_t;

    rd_state_t rd_state_q;

    logic [31:0] araddr_q;
    logic [5:0]  arid_q;
    logic [7:0]  arlen_q;
    logic [7:0]  rd_beat_cnt_q;  // Current beat counter
    logic [31:0] rd_curr_addr_q; // Current burst address

    // Compute read data combinationally for current address
    logic [63:0] rd_beat_data;

    always_comb begin
        for (int b = 0; b < 8; b++) begin
            rd_beat_data[b*8 +: 8] = mem[(rd_curr_addr_q + b) & (MEM_BYTES - 1)];
        end
    end

    // Read state machine
    always_ff @(posedge clk) begin
        if (rst) begin
            rd_state_q    <= RD_IDLE;
            araddr_q      <= '0;
            arid_q        <= '0;
            arlen_q       <= '0;
            rd_beat_cnt_q <= '0;
            rd_curr_addr_q <= '0;
            rvalid        <= 1'b0;
            rid           <= '0;
            rlast         <= 1'b0;
            rresp         <= 2'b00;
        end else begin
            case (rd_state_q)
                RD_IDLE: begin
                    if (arvalid && arready) begin
                        // Accept read address and start burst
                        araddr_q      <= araddr;
                        arid_q        <= arid;
                        arlen_q       <= arlen;
                        rd_beat_cnt_q <= '0;
                        rd_curr_addr_q <= araddr;
                        rd_state_q    <= RD_BURST;

                        // Output first beat
                        rvalid <= 1'b1;
                        rid    <= arid;
                        rresp  <= 2'b00;  // OKAY
                        rlast  <= (arlen == 8'd0);  // Last if single beat
                        // rdata will be driven combinationally
                    end
                end

                RD_BURST: begin
                    if (rvalid && rready) begin
                        if (rd_beat_cnt_q == arlen_q) begin
                            // Last beat accepted, go back to idle
                            rvalid     <= 1'b0;
                            rlast      <= 1'b0;
                            rd_state_q <= RD_IDLE;
                        end else begin
                            // More beats to send
                            rd_beat_cnt_q  <= rd_beat_cnt_q + 1;
                            rd_curr_addr_q <= rd_curr_addr_q + 8; // 8 bytes per beat
                            rlast          <= ((rd_beat_cnt_q + 1) == arlen_q);
                        end
                    end
                end
            endcase
        end
    end

    // Drive rdata combinationally from current address
    assign rdata = rd_beat_data;

    // AR ready - only accept when idle
    assign arready = (rd_state_q == RD_IDLE);



    // ==========================================================
    // DEBUG MEMORY DUMP (for waveform viewing)
    // Cap at 1024 bytes to avoid huge generate unroll with large MEM_BYTES
    // ==========================================================
`ifndef SYNTH_BRAM
    localparam int DUMP_LIMIT = (MEM_BYTES < 1024) ? MEM_BYTES : 1024;
    genvar n;
    generate
        for (n = 0; n < DUMP_LIMIT; n++) begin: dump_mem
            wire [7:0] mem_;
            assign mem_ = mem[n];
        end
    endgenerate
`endif

endmodule


