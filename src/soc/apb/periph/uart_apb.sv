// =============================================================================
// uart_apb.sv -- native APB4 completer for the 16550 UART core (uart_regs.v)
// (APB4_NATIVE_PLAN.md N4, step I5; analysis docs/apb4_native/UART.md §7). ChipXPRT in-house.
// Replaces apb2wb_classic + uart_top/uart_wb; uart_regs and everything below it are unchanged
// (LGPL OpenCores core). Instance name `regs` kept, so DUT.uart16550_0.regs.* still resolves.
//
//  * zero wait states: PREADY = 1, SETUP + 1 ACCESS = 2 PCLK (the Wishbone path took 4);
//  * we/re are 1-clock pulses in the ACCESS cycle: one TX push per THR write, one RX pop per
//    RBR read, one IIR/LSR/MSR clear-on-read per read (uart_wb's wre gave the same 1 pulse);
//  * read data comes combinationally from uart_regs' read mux in the ACCESS cycle, i.e. before
//    the registered side effect of that read lands (as uart_wb sampled it);
//  * write data = the lowest strobed byte (PSTRB = 0 -> byte 0), as apb2wb_classic #(.DW(8));
//  * that byte is held after the ACCESS cycle: uart_regs registers tf_push, so the TX FIFO
//    takes wb_dat_i one clock AFTER a THR write, when the bus may already carry the next
//    transfer or idle values (finding F1; uart_wb held it in wb_dat_is);
//  * 0x20-0x7F alias the registers (paddr[6:5] ignored), as today;
//  * PSLVERR = 0 here; apb_slot_port answers the illegal accesses (LSR/MSR writes, aliases);
//  * PPROT unused.
// =============================================================================
module uart_apb #(
    parameter SIM = 0
)(
    input  logic        pclk,
    input  logic        rst,             // asynchronous active high (wb_rst)
    input  logic        psel,
    input  logic        penable,
    input  logic        pwrite,
    input  logic [4:2]  paddr,
    input  logic [31:0] pwdata,
    input  logic [3:0]  pstrb,
    output logic [31:0] prdata,
    output logic        pready,
    output logic        pslverr,

    output logic        int_o,
    output logic        stx_pad_o,
    input  logic        srx_pad_i,
    output logic        rts_pad_o,
    input  logic        cts_pad_i,
    output logic        dtr_pad_o,
    input  logic        dsr_pad_i,
    input  logic        ri_pad_i,
    input  logic        dcd_pad_i
);
    wire access = psel & penable;               // PREADY = 1: exactly one ACCESS clock

    logic [7:0] dat8_i, dat8_o;
    always_comb begin
        if      (pstrb[0]) dat8_i = pwdata[7:0];
        else if (pstrb[1]) dat8_i = pwdata[15:8];
        else if (pstrb[2]) dat8_i = pwdata[23:16];
        else if (pstrb[3]) dat8_i = pwdata[31:24];
        else               dat8_i = pwdata[7:0];
    end

    // uart_regs sees the live byte in the ACCESS cycle (register writes) and the byte of the
    // last write in every other clock (the tf_push clock of a THR write).
    wire        wr_acc = access & pwrite;
    logic [7:0] dat8_q;
    always_ff @(posedge pclk or posedge rst)
        if (rst)         dat8_q <= 8'h00;
        else if (wr_acc) dat8_q <= dat8_i;
    wire [7:0] dat8_regs = wr_acc ? dat8_i : dat8_q;

    assign pready  = 1'b1;
    assign pslverr = 1'b0;
    assign prdata  = psel ? {24'h0, dat8_o} : 32'h0;

    uart_regs #(.SIM(SIM)) regs (
        .clk         (pclk),
        .wb_rst_i    (rst),
        .wb_addr_i   (paddr),
        .wb_dat_i    (dat8_regs),
        .wb_dat_o    (dat8_o),
        .wb_we_i     (wr_acc),
        .wb_re_i     (access & ~pwrite),
        .modem_inputs({cts_pad_i, dsr_pad_i, ri_pad_i, dcd_pad_i}),
        .stx_pad_o   (stx_pad_o),
        .srx_pad_i   (srx_pad_i),
        .rts_pad_o   (rts_pad_o),
        .dtr_pad_o   (dtr_pad_o),
        .int_o       (int_o)
    );
endmodule
