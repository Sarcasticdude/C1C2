`timescale 1ns/1ps
module axi_mem_slave #(
    parameter MEM_BYTES = 1 << 14
)(
    input  logic clk,
    input  logic rst,

    // -----------------------------
    // AXI WRITE ADDRESS
    // -----------------------------
    input  logic         awvalid,
    output logic         awready,
    input  logic [31:0]  awaddr,
    input  logic  [3:0]  awid,
    input  logic  [7:0]  awlen,
    input  logic  [1:0]  awburst,

    // -----------------------------
    // AXI WRITE DATA
    // -----------------------------
    input  logic         wvalid,
    output logic         wready,
    input  logic [255:0] wdata,
    input  logic [31:0]  wstrb,
    input  logic         wlast,

    // -----------------------------
    // AXI WRITE RESPONSE
    // -----------------------------
    output logic         bvalid,
    input  logic         bready,
    output logic [1:0]   bresp,
    output logic [3:0]   bid,

    // -----------------------------
    // AXI READ ADDRESS
    // -----------------------------
    input  logic         arvalid,
    output logic         arready,
    input  logic [31:0]  araddr,
    input  logic [3:0]   arid,

    // -----------------------------
    // AXI READ DATA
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
    // INITIALIZE MEMORY
    // ==========================================================
    // TODO: commented by qamar on Dec 8, as we are initializing in the tb
    // initial begin
    //     for (int i = 0; i < MEM_BYTES; i++) begin
    //         mem[i] = (i[7:0] ^ 8'hA5);
    //         written_mask[i] = 0;
    //     end

    //     $display("[axi_mem_slave] Memory initialized.");
    // end

    // ==========================================================
    // INTERNAL STATE
    // ==========================================================
    logic have_aw_q;
    logic [31:0] awaddr_q;
    logic [7:0]  awlen_q;
    logic [1:0]  awburst_q;

    // Latch W channel data when it arrives
    logic have_w_q;
    logic [255:0] wdata_q;
    logic [31:0]  wstrb_q;
    logic         wlast_q;

    // ==========================================================
    // WRITE CHANNEL
    // ==========================================================
    // Handle AW and W arriving on the same cycle or different cycles
    always @(posedge clk) begin
        if (rst) begin
            awready   <= 1;  // Ready immediately after reset
            wready    <= 1;  // Ready immediately after reset
            bvalid    <= 0;
            have_aw_q <= 0;
            have_w_q  <= 0;
            awaddr_q  <= 32'b0;
            wdata_q   <= 256'b0;
            wstrb_q   <= 32'b0;
            wlast_q   <= 1'b0;
        end else begin
            // Default ready unless we have pending data
            awready <= !have_aw_q || (have_aw_q && have_w_q);
            wready  <= !have_w_q  || (have_aw_q && have_w_q);

            // Latch AW channel
            if (awvalid && awready) begin
                awaddr_q  <= awaddr;
                awlen_q   <= awlen;
                awburst_q <= awburst;
                bid       <= awid;
                have_aw_q <= 1;
            end

            // Latch W channel
            if (wvalid && wready) begin
                wdata_q  <= wdata;
                wstrb_q  <= wstrb;
                wlast_q  <= wlast;
                have_w_q <= 1;
            end

            // Process write when we have both AW and W
            if (have_aw_q && have_w_q) begin
                for (int b = 0; b < 32; b++) begin
                    if (wstrb_q[b] && ((awaddr_q + b) < MEM_BYTES)) begin
                        mem[awaddr_q + b] = wdata_q[b*8 +:8];
                        written_mask[awaddr_q + b] = 1;
                    end
                end

                bvalid <= 1;
                bresp  <= 2'b00;

                have_aw_q <= 0;
                have_w_q  <= 0;
            end
            else if (bvalid && bready) begin
                bvalid <= 0;
            end
        end
    end

    // ==========================================================
    // READ CHANNEL
    // ==========================================================
    // State for tracking pending read
    logic read_pending_q;
    logic [31:0] araddr_q;
    logic [3:0]  arid_q;

    always @(posedge clk) begin
        if (rst) begin
            arready        <= 1;  // Ready immediately after reset
            rvalid         <= 0;
            rlast          <= 0;
            read_pending_q <= 0;
        end else begin
            // Default: always ready to accept new read address unless we have one pending
            arready <= !read_pending_q || (rvalid && rready);

            // Accept new read address
            if (arvalid && arready) begin
                araddr_q       <= araddr;
                arid_q         <= arid;
                read_pending_q <= 1;
            end

            // Process pending read and generate response
            if (read_pending_q && (!rvalid || rready)) begin
                // Compute line-aligned address and read 32 bytes
                automatic logic [31:0] ar_line_addr_local;
                automatic logic [31:0] tmp_addr_local;
                automatic logic [255:0] line_local;
                automatic byte val_local;

                ar_line_addr_local = araddr_q & 32'hFFFF_FFE0;

                for (int b = 0; b < 32; b++) begin
                    tmp_addr_local = (ar_line_addr_local + b) & (MEM_BYTES - 1);
                    val_local = mem[tmp_addr_local];
                    line_local[b*8 +: 8] = val_local;
                end

                rdata  <= line_local;
                rid    <= arid_q;
                rresp  <= 2'b00;
                rvalid <= 1;
                rlast  <= 1;
                read_pending_q <= 0;
            end
            else if (rvalid && rready) begin
                // Response accepted, deassert rvalid
                rvalid <= 0;
                rlast  <= 0;
            end
        end
    end
always @(posedge clk)
    if (rvalid && !rready)
        $display("[MEM] WARNING: DUT not asserting rready! Deadlock risk.");



     // TODO: DUMPING FOR DEBUGGING
     genvar n;

     generate
         for (n = 0; n < MEM_BYTES; n++) begin: dump_mem
            wire [7:0] mem_;
            assign mem_ = mem[n];
         end
     endgenerate

endmodule

