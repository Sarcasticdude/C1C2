// Boot ROM as a read-only AXI4 slave.  2026-09-29.
//
// WHY THIS EXISTS INSTEAD OF axi_mem_slave:
//   axi_mem_slave declares its storage as `byte mem [0:N-1]`. Vivado rejects that
//   as a $readmemh target -- "[Synth 8-2898] ignoring malformed $readmem task:
//   invalid memory name" -- so MEM_INIT_FILE is SILENTLY DROPPED in synthesis and
//   the memory comes up all zeros. In sim it works, so the divergence is invisible
//   until the board traps at reset. rom.sv's `logic [31:0] rom [0:1023]` IS accepted
//   ("[Synth 8-3876] $readmem data file 'rom.mem' is read successfully"), so this
//   module uses that pattern and reuses soc/core/rom.mem unchanged.
//
// Read-only by construction: there is no write path into `rom`. Writes are answered
// with OKAY and discarded rather than stalled, so a stray AW can never wedge the
// fabric -- adrdecs.sv marks the region AccessRX, so a core store faults at the PMA
// check and never arrives here anyway.
//
// 64-bit data bus (the xbar's width) over 32-bit storage: each beat returns
// {rom[2i+1], rom[2i]}, little-endian, matching how rom.mem is written.

module boot_rom_axi #(
    parameter int unsigned WORDS     = 1024,          // 32-bit words -> 4 KB
    parameter              INIT_FILE = "rom.mem",
    parameter int unsigned ID_WIDTH  = 6
)(
    input  logic                 clk,
    input  logic                 rst,                 // active high

    input  logic                 awvalid,
    output logic                 awready,
    input  logic [31:0]          awaddr,
    input  logic [ID_WIDTH-1:0]  awid,
    input  logic [7:0]           awlen,
    input  logic [1:0]           awburst,

    input  logic                 wvalid,
    output logic                 wready,
    input  logic [63:0]          wdata,
    input  logic [7:0]           wstrb,
    input  logic                 wlast,

    output logic                 bvalid,
    input  logic                 bready,
    output logic [1:0]           bresp,
    output logic [ID_WIDTH-1:0]  bid,

    input  logic                 arvalid,
    output logic                 arready,
    input  logic [31:0]          araddr,
    input  logic [ID_WIDTH-1:0]  arid,
    input  logic [7:0]           arlen,
    input  logic [1:0]           arburst,

    output logic                 rvalid,
    input  logic                 rready,
    output logic [63:0]          rdata,
    output logic [ID_WIDTH-1:0]  rid,
    output logic                 rlast,
    output logic [1:0]           rresp
);

    localparam int unsigned IDX_BITS = $clog2(WORDS);

    (* rom_style = "distributed" *) logic [31:0] rom [0:WORDS-1];

    // Zero-fill before $readmemh: INIT_FILE is shorter than the array is deep, and
    // unwritten entries are X in simulation but 0 after synthesis. 32'h00000000 is an
    // illegal RV instruction, so running off the end of the boot program traps loudly.
    initial begin
        for (int i = 0; i < WORDS; i++) rom[i] = 32'h00000000;
        $readmemh(INIT_FILE, rom);
    end

    // ---------------- read channel ----------------
    // Index a DOUBLEWORD (64-bit beat), not a word: araddr[2] never selects anything
    // because a beat always covers an even 32-bit word pair. Carrying the dword index
    // keeps every expression exactly IDX_BITS-1 wide, with no masking.
    logic [IDX_BITS-2:0]  rd_dw;        // dword index of the NEXT beat
    logic [7:0]           rd_beats;     // beats remaining after the current one
    logic [ID_WIDTH-1:0]  rd_id;
    logic                 rd_active;

    wire [IDX_BITS-2:0] ar_dw0 = araddr[IDX_BITS+1:3];

    assign arready = ~rd_active;
    assign rvalid  = rd_active;
    assign rid     = rd_id;
    assign rresp   = 2'b00;                                   // OKAY
    assign rlast   = rd_active & (rd_beats == 8'd0);
    assign rdata   = {rom[{rd_dw, 1'b1}], rom[{rd_dw, 1'b0}]};  // little-endian pair

    always_ff @(posedge clk) begin
        if (rst) begin
            rd_active <= 1'b0;
            rd_dw     <= '0;
            rd_beats  <= 8'd0;
            rd_id     <= '0;
        end else if (!rd_active) begin
            if (arvalid) begin
                rd_active <= 1'b1;
                rd_dw     <= ar_dw0;
                rd_beats  <= arlen;
                rd_id     <= arid;
            end
        end else if (rready) begin
            if (rd_beats == 8'd0) begin
                rd_active <= 1'b0;                            // burst done
            end else begin
                rd_beats <= rd_beats - 8'd1;
                rd_dw    <= rd_dw + 1'b1;                     // next 64-bit beat
            end
        end
    end

    // ---------------- write channel: accept and discard ----------------
    logic                wr_addr_seen, wr_data_done;
    logic [ID_WIDTH-1:0] wr_id;

    assign awready = ~wr_addr_seen;
    assign wready  = wr_addr_seen & ~wr_data_done;
    assign bvalid  = wr_data_done;
    assign bresp   = 2'b00;                                   // OKAY, not DECERR: never stall the fabric
    assign bid     = wr_id;

    always_ff @(posedge clk) begin
        if (rst) begin
            wr_addr_seen <= 1'b0;
            wr_data_done <= 1'b0;
            wr_id        <= '0;
        end else begin
            if (!wr_addr_seen && awvalid) begin
                wr_addr_seen <= 1'b1;
                wr_id        <= awid;
            end
            if (wr_addr_seen && !wr_data_done && wvalid && wlast) wr_data_done <= 1'b1;
            if (wr_data_done && bready) begin
                wr_data_done <= 1'b0;
                wr_addr_seen <= 1'b0;
            end
        end
    end

endmodule
