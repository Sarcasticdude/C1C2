// =============================================================================
// gpio_apb.sv -- native APB4 completer for gpio_core (APB4_NATIVE_PLAN.md N1 / §4 rules).
// ChipXPRT in-house. Zero wait states: SETUP + 1 ACCESS = 2 PCLK per transfer.
//  * write commits on PSEL & PENABLE & PWRITE (one clock, PREADY = 1), byte lanes from PSTRB;
//  * PRDATA is gpio_core's combinational read mux, driven only while PSEL;
//  * PSLVERR = 0: illegal accesses are answered by apb_slot_port in front of this block;
//  * PPROT is not used here (apb_slot_port's optional C7 check).
// =============================================================================
module gpio_apb #(
    parameter int NO_OF_GPIO_PINS   = 32,
    parameter int NO_OF_SHARED_PINS = 15
)(
    input  logic                         pclk,
    input  logic                         rst,       // active high (wb_rst in soc_top)
    input  logic                         psel,
    input  logic                         penable,
    input  logic                         pwrite,
    input  logic [4:2]                   paddr,
    input  logic [31:0]                  pwdata,
    input  logic [3:0]                   pstrb,
    output logic [31:0]                  prdata,
    output logic                         pready,
    output logic                         pslverr,
    input  logic [NO_OF_GPIO_PINS-1:0]   i_gpio,
    output logic [NO_OF_GPIO_PINS-1:0]   o_gpio,
    output logic [NO_OF_GPIO_PINS-1:0]   en_gpio,
    output logic [NO_OF_SHARED_PINS-1:0] io_sel,
    output logic                         irq
);
    logic [31:0] rdata;
    gpio_core #(.NO_OF_GPIO_PINS(NO_OF_GPIO_PINS), .NO_OF_SHARED_PINS(NO_OF_SHARED_PINS)) core (
        .clk(pclk), .rst(rst),
        .wr(psel & penable & pwrite), .adr(paddr), .wdata(pwdata), .be(pstrb), .rdata(rdata),
        .i_gpio(i_gpio), .o_gpio(o_gpio), .en_gpio(en_gpio), .io_sel(io_sel), .irq(irq));
    assign prdata  = psel ? rdata : 32'h0;
    assign pready  = 1'b1;
    assign pslverr = 1'b0;
endmodule
