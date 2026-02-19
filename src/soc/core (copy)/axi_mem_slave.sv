`timescale 1ns/1ps
//-----------------------------------------------------------------------------
// AXI4 Slave Memory
// - Supports single-beat transactions (awlen=0, arlen=0)
// - Proper AXI4 handshake compliance
// - 256-bit data bus (32 bytes per beat)
//-----------------------------------------------------------------------------
module axi_mem_slave #(
    parameter MEM_BYTES = 1 << 14
)(
    input  logic clk,
    input  logic rst,

    // -----------------------------
    // AXI WRITE ADDRESS CHANNEL
    // -----------------------------
    input  logic         awvalid,
    output logic         awready,
    input  logic [31:0]  awaddr,
    input  logic  [3:0]  awid,
    input  logic  [7:0]  awlen,
    input  logic  [1:0]  awburst,

    // -----------------------------
    // AXI WRITE DATA CHANNEL
    // -----------------------------
    input  logic         wvalid,
    output logic         wready,
    input  logic [255:0] wdata,
    input  logic [31:0]  wstrb,
    input  logic         wlast,

    // -----------------------------
    // AXI WRITE RESPONSE CHANNEL
    // -----------------------------
    output logic         bvalid,
    input  logic         bready,
    output logic [1:0]   bresp,
    output logic [3:0]   bid,

    // -----------------------------
    // AXI READ ADDRESS CHANNEL
    // -----------------------------
    input  logic         arvalid,
    output logic         arready,
    input  logic [31:0]  araddr,
    input  logic [3:0]   arid,
    input  logic [7:0]   arlen,
    input  logic [1:0]   arburst,

    // -----------------------------
    // AXI READ DATA CHANNEL
    // -----------------------------
    output logic         rvalid,
    input  logic         rready,
    output logic [255:0] rdata,
    output logic [3:0]   rid,
    output logic         rlast,
    output logic [1:0]   rresp
);

    // ==========================================================
    // MEMORY STORAGE
    // ==========================================================
    byte mem [0:MEM_BYTES-1];
    bit  written_mask [0:MEM_BYTES-1];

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
    // WRITE CHANNEL STATE MACHINE
    // ==========================================================
    typedef enum logic [1:0] {
        WR_IDLE,
        WR_WAIT_W,
        WR_WAIT_AW,
        WR_RESP
    } wr_state_t;

    wr_state_t wr_state_q, wr_state_next;

    // Latched write address channel
    logic [31:0] awaddr_q;
    logic [3:0]  awid_q;
    logic [7:0]  awlen_q;
    logic [1:0]  awburst_q;

    // Latched write data channel
    logic [255:0] wdata_q;
    logic [31:0]  wstrb_q;

    // Write state machine - sequential
    always_ff @(posedge clk) begin
        if (rst) begin
            wr_state_q <= WR_IDLE;
            awaddr_q   <= '0;
            awid_q     <= '0;
            awlen_q    <= '0;
            awburst_q  <= '0;
            wdata_q    <= '0;
            wstrb_q    <= '0;
        end else begin
            wr_state_q <= wr_state_next;

            // Latch AW channel when handshake occurs
            if (awvalid && awready) begin
                awaddr_q  <= awaddr;
                awid_q    <= awid;
                awlen_q   <= awlen;
                awburst_q <= awburst;
            end

            // Latch W channel when handshake occurs
            if (wvalid && wready) begin
                wdata_q <= wdata;
                wstrb_q <= wstrb;
            end
        end
    end

    // Write state machine - combinational next state
    always_comb begin
        wr_state_next = wr_state_q;

        case (wr_state_q)
            WR_IDLE: begin
                if (awvalid && wvalid) begin
                    // Both arrive same cycle - go directly to response
                    wr_state_next = WR_RESP;
                end else if (awvalid) begin
                    // Only AW arrived - wait for W
                    wr_state_next = WR_WAIT_W;
                end else if (wvalid) begin
                    // Only W arrived - wait for AW
                    wr_state_next = WR_WAIT_AW;
                end
            end

            WR_WAIT_W: begin
                if (wvalid) begin
                    wr_state_next = WR_RESP;
                end
            end

            WR_WAIT_AW: begin
                if (awvalid) begin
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

    // AW ready - accept when idle or waiting for AW
    assign awready = (wr_state_q == WR_IDLE) || (wr_state_q == WR_WAIT_AW);

    // W ready - accept when idle or waiting for W
    assign wready = (wr_state_q == WR_IDLE) || (wr_state_q == WR_WAIT_W);

    // Determine write address and data sources
    wire [31:0]  wr_addr_w  = (wr_state_q == WR_IDLE || wr_state_q == WR_WAIT_AW) ? awaddr  : awaddr_q;
    wire [3:0]   wr_id_w    = (wr_state_q == WR_IDLE || wr_state_q == WR_WAIT_AW) ? awid    : awid_q;
    wire [255:0] wr_data_w  = (wr_state_q == WR_IDLE || wr_state_q == WR_WAIT_W)  ? wdata   : wdata_q;
    wire [31:0]  wr_strb_w  = (wr_state_q == WR_IDLE || wr_state_q == WR_WAIT_W)  ? wstrb   : wstrb_q;

    // Perform memory write when transitioning to WR_RESP
    wire do_write_w = (wr_state_next == WR_RESP) && (wr_state_q != WR_RESP);

    always_ff @(posedge clk) begin
        if (do_write_w) begin
            for (int b = 0; b < 32; b++) begin
                if (wr_strb_w[b]) begin
                    mem[(wr_addr_w + b) & (MEM_BYTES - 1)] <= wr_data_w[b*8 +: 8];
                    written_mask[(wr_addr_w + b) & (MEM_BYTES - 1)] <= 1;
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
            if (do_write_w) begin
                bvalid <= 1'b1;
                bresp  <= 2'b00;  // OKAY
                bid    <= wr_id_w;
            end else if (bvalid && bready) begin
                bvalid <= 1'b0;
            end
        end
    end

    // ==========================================================
    // READ CHANNEL STATE MACHINE
    // ==========================================================
    typedef enum logic [1:0] {
        RD_IDLE,
        RD_DATA
    } rd_state_t;

    rd_state_t rd_state_q;

    logic [31:0] araddr_q;
    logic [3:0]  arid_q;

    // Compute read data combinationally
    logic [31:0]  rd_line_addr;
    logic [255:0] rd_line_data;

    always_comb begin
        rd_line_addr = araddr & 32'hFFFF_FFE0;
        for (int b = 0; b < 32; b++) begin
            rd_line_data[b*8 +: 8] = mem[(rd_line_addr + b) & (MEM_BYTES - 1)];
        end
    end

    // Read state machine
    always_ff @(posedge clk) begin
        if (rst) begin
            rd_state_q <= RD_IDLE;
            araddr_q   <= '0;
            arid_q     <= '0;
            rvalid     <= 1'b0;
            rdata      <= '0;
            rid        <= '0;
            rlast      <= 1'b0;
            rresp      <= 2'b00;
        end else begin
            case (rd_state_q)
                RD_IDLE: begin
                    if (arvalid && arready) begin
                        // Accept read address and prepare response
                        araddr_q   <= araddr;
                        arid_q     <= arid;
                        rd_state_q <= RD_DATA;

                        // Capture read data
                        rdata  <= rd_line_data;
                        rid    <= arid;
                        rresp  <= 2'b00;  // OKAY
                        rvalid <= 1'b1;
                        rlast  <= 1'b1;   // Single beat, always last
                    end
                end

                RD_DATA: begin
                    if (rvalid && rready) begin
                        rvalid     <= 1'b0;
                        rlast      <= 1'b0;
                        rd_state_q <= RD_IDLE;
                    end
                end
            endcase
        end
    end

    // AR ready - only accept when idle
    assign arready = (rd_state_q == RD_IDLE);

    // ==========================================================
    // DEBUG MONITORING
    // ==========================================================
    // synthesis translate_off
    always @(posedge clk) begin
        if (rvalid && !rready) begin
            $display("[%0t][axi_mem_slave] WARNING: rvalid high but rready low - potential stall", $time);
        end
        if (bvalid && !bready) begin
            $display("[%0t][axi_mem_slave] WARNING: bvalid high but bready low - potential stall", $time);
        end
    end
    // synthesis translate_on

    // ==========================================================
    // DEBUG MEMORY DUMP (for waveform viewing)
    // ==========================================================
    genvar n;
    generate
        for (n = 0; n < MEM_BYTES; n++) begin: dump_mem
            wire [7:0] mem_;
            assign mem_ = mem[n];
        end
    endgenerate

endmodule

