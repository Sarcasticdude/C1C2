// =============================================================================
// wb_axi_slave.sv -- parameterised AXI4 slave front end for a classic Wishbone
// peripheral. Generalises the FSM proven on silicon in spi2_axi.sv (SPI2) and
// uart_axi.sv (UART1); both of those are left untouched because they work.
//
// WHY THIS EXISTS
//   MEASURED on silicon 2026-10-01: every Wishbone write reaches its register
//   carrying ZERO DATA, from the core AND from the debug module (which uses a
//   different data path), so the fault is in the shared bridge/wb_intercon
//   path. Consequences measured directly:
//       PLIC prio[1] <- 0x7   reads back 0
//       GPIO out     <- 0x5A  reads back 0
//       UART LCR     <- 0x83  left LCR at 0x00 (its reset value is 0x03,
//                             so the write landed with zero data)
//   Linux therefore hangs at local_irq_enable(), between kfence_init() and
//   console_init(): it takes its first interrupt and cannot claim or complete
//   it at the PLIC. Two root-cause attempts were wrong (the hw071 STB-hold
//   block, then a multi-driven/GND collapse of bridge_wb_data_eff -- removing
//   that warning changed nothing), so this stops trying to repair the bridge
//   and takes the peripherals off it instead, which is the remedy already
//   proven twice on this hardware.
//
// DATA WIDTH
//   DW = 64 -> CLINT  (clint_top: adr[31:0], sel[7:0], dat[63:0])
//   DW = 32 -> PLIC   (plic_top:  adr[23:0], sel[3:0], dat[31:0])
//   A 32-bit slave sees only the low word, which is why the old Wishbone path
//   swizzled the 64-bit bus by addr[2]. Here the word is selected explicitly
//   from the AXI beat instead, so there is no swizzle to get wrong.
//
// READ DATA is replicated across the full 64-bit AXI beat, so a load of any
// width at any offset inside the register finds the value in its own lane.
//
// AWLEN/ARLEN ARE HONOURED. Ignoring them is an AXI protocol violation the
// moment a master bursts: surplus W beats are never accepted, or the master
// waits for arlen+1 R beats and gets one, and the channel wedges with the
// initiating core stalled inside the access.
// =============================================================================

module wb_axi_slave #(
    parameter int unsigned ID_WIDTH  = 6,   // AxiIdWidthMasters + $clog2(NoMasters)
    parameter int unsigned DW        = 64,  // Wishbone data width: 32 or 64
    parameter int unsigned ADDR_BITS = 32   // Wishbone address bits the slave takes
)(
    input  logic                 clk,
    input  logic                 rst,       // active high

    // ---- AXI4 slave ----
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
    output logic [1:0]           rresp,

    // ---- classic Wishbone master ----
    output logic [ADDR_BITS-1:0] wb_adr,     // BYTE address, as the old io bus carried
    output logic [DW-1:0]        wb_dat_o,
    input  logic [DW-1:0]        wb_dat_i,
    output logic [DW/8-1:0]      wb_sel,
    output logic                 wb_we,
    output logic                 wb_cyc,
    output logic                 wb_stb,
    input  logic                 wb_ack
);

    typedef enum logic [2:0] {
        S_IDLE,
        S_WR_WAIT_W,   // AW taken, consuming W beats
        S_WR_ACCESS,   // driving the WB write, holding until ACK
        S_WR_RESP,     // B channel
        S_RD_ACCESS,   // driving the WB read, holding until ACK
        S_RD_RESP      // R channel
    } state_e;

    state_e state;

    logic [31:0]         addr_q;
    logic [63:0]         wdata_q;
    logic [7:0]          wstrb_q;
    logic [DW-1:0]       rd_q;
    logic [ID_WIDTH-1:0] id_q;
    logic [7:0]          len_q;
    logic [7:0]          beat;

    // Word select for a 32-bit slave: addr[2] picks which half of the 64-bit
    // AXI beat the register lives in. For DW==64 the beat passes through.
    wire hi = addr_q[2];

    generate
      if (DW == 32) begin : g_dw32
        assign wb_dat_o = hi ? wdata_q[63:32] : wdata_q[31:0];
        assign wb_sel   = hi ? wstrb_q[7:4]   : wstrb_q[3:0];
        assign rdata    = {2{rd_q}};              // replicate into both halves
      end else begin : g_dw64
        // MEASURED on silicon 2026-10-02: passing the beat through UNSHIFTED
        // silently drops every sub-8-byte write to a +4 register.
        //
        // AXI places a sub-8-byte access in the byte lanes picked by addr[2:0],
        // so a 4-byte access at +4 arrives on wdata[63:32] / wstrb[7:4]. But
        // clint_wb.sv's MTIMECMP_HIGH_ADDR and MTIME_HIGH_ADDR cases test only
        // sel_i[3:0] (its own comment: "a 32-bit store to +4 arrives
        // lane-swapped on sel[3:0] at the HIGH address"), and the second case
        // block that consumes sel_i[7:4] exists only at the LOW addresses.
        // The old Wishbone bridge did that swizzle; this front end must too.
        //
        // Consequence when it was missing: OpenSBI's aclint_mtimer writes
        // mtimecmp as writel(-1U, hi); writel(lo); writel(hi) -- the two 32-bit
        // writes to +4 were dropped, so mtimecmp kept the 0xFFFFFFFF guard in
        // its high half, (mtime >= mtimecmp) never became true, MTIP never
        // asserted, jiffies never advanced, and Linux spun forever in
        // check_unaligned_access (cpufeature.c:610) at 57 kernel lines.
        // Measured: mtimecmp = ffffffff0376dd4b with mtime = 212dc614 and
        // mip = 0; an 8-byte write to the LOW address (the path clint_wb.sv
        // does implement) landed both halves and the kernel resumed booting
        // immediately.
        //
        // An 8-byte access is 8-byte aligned, so addr[2] is 0 and it still
        // passes through untouched. Byte and halfword accesses above +4 shift
        // by the same amount and land on the right lane.
        assign wb_dat_o = hi ? {32'b0, wdata_q[63:32]} : wdata_q;
        assign wb_sel   = hi ? {4'b0,  wstrb_q[7:4]}   : wstrb_q;
        // Reverse swizzle on the way back: clint_wb.sv returns a +4 register as
        // {32'd0, value}, but an AXI master reading 4 bytes at +4 expects it on
        // rdata[63:32].
        assign rdata    = hi ? {rd_q[31:0], 32'b0}     : rd_q;
      end
    endgenerate

    assign wb_adr  = addr_q[ADDR_BITS-1:0];

    assign awready = (state == S_IDLE);
    assign wready  = (state == S_WR_WAIT_W);
    assign bvalid  = (state == S_WR_RESP);
    assign bresp   = 2'b00;
    assign bid     = id_q;

    assign arready = (state == S_IDLE) && !awvalid;   // writes win a tie
    assign rvalid  = (state == S_RD_RESP);
    assign rresp   = 2'b00;
    assign rlast   = (beat == len_q);
    assign rid     = id_q;

    // CYC and STB asserted together and HELD until ACK -- the whole point.
    // ADR/DAT/SEL/WE are registered, so they cannot move either.
    assign wb_cyc = (state == S_WR_ACCESS) || (state == S_RD_ACCESS);
    assign wb_stb = wb_cyc;
    assign wb_we  = (state == S_WR_ACCESS);

    always_ff @(posedge clk) begin
        if (rst) begin
            state   <= S_IDLE;
            addr_q  <= '0;
            wdata_q <= '0;
            wstrb_q <= '0;
            rd_q    <= '0;
            id_q    <= '0;
            len_q   <= '0;
            beat    <= '0;
        end else begin
            case (state)
                S_IDLE: begin
                    beat <= '0;
                    if (awvalid) begin
                        addr_q <= awaddr;
                        id_q   <= awid;
                        len_q  <= awlen;
                        state  <= S_WR_WAIT_W;
                    end else if (arvalid) begin
                        addr_q <= araddr;
                        id_q   <= arid;
                        len_q  <= arlen;
                        state  <= S_RD_ACCESS;
                    end
                end

                // Consume EVERY W beat, but issue ONE Wishbone write carrying
                // the FIRST beat's data. Correct for the CLINT and PLIC, whose
                // registers are only ever accessed single-beat (confirmed: the
                // debug module's 4-byte write to mtimecmp+4 arrives as a single
                // beat). A master that bursts WOULD lose beats 1..N here --
                // writing them needs a Wishbone access per beat with the
                // address advanced, which this FSM does not do. Left as is
                // deliberately: no master on this SoC bursts to these slaves,
                // and the fix above is the one the measurement supports.
                S_WR_WAIT_W: if (wvalid) begin
                    if (beat == '0) begin
                        wdata_q <= wdata;
                        wstrb_q <= wstrb;
                    end
                    if (wlast) state <= S_WR_ACCESS;
                    else       beat  <= beat + 8'd1;
                end

                S_WR_ACCESS: if (wb_ack) state <= S_WR_RESP;

                S_WR_RESP:   if (bready) state <= S_IDLE;

                S_RD_ACCESS: if (wb_ack) begin
                    rd_q  <= wb_dat_i;     // sampled ON the ACK cycle, as a
                    state <= S_RD_RESP;    // classic WB slave requires
                end

                S_RD_RESP:   if (rready) begin
                    if (beat == len_q) state <= S_IDLE;
                    else begin
                        beat  <= beat + 8'd1;
                        state <= S_RD_ACCESS;   // fresh read per beat
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule
