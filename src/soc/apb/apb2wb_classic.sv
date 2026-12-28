// =============================================================================
// apb2wb_classic.sv -- APB4 slave -> classic Wishbone master, combinational.
// docs/APB_PERIPHERAL_MIGRATION_PLAN.md §4.3.
//
// The OpenCores peripherals stay untouched; this adapter is the only thing they
// see. It is correct because APB already gives the classic-Wishbone guarantees
// the old pipelined axim2wbsp bridge broke (the hw071 root cause):
//   * PADDR/PWRITE/PWDATA/PSTRB are stable from SETUP until PREADY, and the
//     bridge registers them (axi_apb_bridge.sv), so ADR/DAT/SEL/WE never move
//     during an access;
//   * CYC/STB = PSEL & PENABLE is held until ACK, then PENABLE drops for at
//     least one cycle, so every `ack <= cyc & stb & ~ack` slave sees exactly
//     one access per APB transfer.
//
// 8-bit slaves (DW = 8):
//   * write data is the LOWEST strobed byte of the 32-bit word, so sb/sh/sw at
//     the register's address all land the right byte (as uart_axi.sv did);
//   * read data is ZERO-EXTENDED, as a 16550 on a 32-bit bus and the original
//     Wishbone path returned it. uart_axi.sv replicated the byte into every
//     lane, so `lwu` of UART1 SCR=0x42 read 0x42424242 (mmio_bus_test failed).
//     A byte load at the register's own offset is unaffected: the bridge puts
//     the 32-bit word in both AXI halves, and the byte sits in lane 0 of it.
// =============================================================================

module apb2wb_classic #(
    parameter int unsigned DW        = 32,       // slave data width: 8 or 32
    parameter int unsigned ADR_LO    = 2,        // first PADDR bit the slave decodes
    parameter int unsigned ADR_W     = 3,        // number of address bits the slave takes
    parameter logic [3:0]  FORCE_SEL = 4'b0000   // non-zero: drive this instead of PSTRB (PTC)
)(
    // ---- APB4 slave ----
    input  logic              psel,
    input  logic              penable,
    input  logic              pwrite,
    /* verilator lint_off UNUSEDSIGNAL */  // each slave decodes only its own address bits
    input  logic [31:0]       paddr,
    /* verilator lint_on UNUSEDSIGNAL */
    input  logic [31:0]       pwdata,
    input  logic [3:0]        pstrb,
    output logic [31:0]       prdata,
    output logic              pready,
    output logic              pslverr,

    // ---- classic Wishbone master ----
    output logic [ADR_W-1:0]  wb_adr,
    output logic [DW-1:0]     wb_dat_o,
    input  logic [DW-1:0]     wb_dat_i,
    output logic [DW/8-1:0]   wb_sel,
    output logic              wb_we,
    output logic              wb_cyc,
    output logic              wb_stb,
    input  logic              wb_ack,
    input  logic              wb_err
);

    assign wb_cyc  = psel & penable;          // ACCESS phase only
    assign wb_stb  = wb_cyc;                  // held until PREADY by the APB rules
    assign wb_we   = pwrite;
    assign wb_adr  = paddr[ADR_LO +: ADR_W];
    assign pready  = wb_ack | wb_err;
    assign pslverr = wb_err;

    generate
      if (DW == 8) begin : g_dw8
        always_comb begin
            if      (pstrb[0]) wb_dat_o = pwdata[7:0];
            else if (pstrb[1]) wb_dat_o = pwdata[15:8];
            else if (pstrb[2]) wb_dat_o = pwdata[23:16];
            else if (pstrb[3]) wb_dat_o = pwdata[31:24];
            else               wb_dat_o = pwdata[7:0];
        end
        assign wb_sel = (FORCE_SEL != 4'b0000) ? FORCE_SEL[0] : |pstrb;
        assign prdata = {24'h0, wb_dat_i};
      end else begin : g_dw32
        assign wb_dat_o = pwdata;
        assign wb_sel   = (FORCE_SEL != 4'b0000) ? FORCE_SEL : pstrb;
        assign prdata   = wb_dat_i;
      end
    endgenerate

endmodule
