//////////////////////////////////////////////////////////////////////
////                                                              ////
////  WISHBONE General-Purpose I/O with Interrupt Support         ////
////                                                              ////
////  Modified from the OpenCores GPIO core                       ////
////  Since 2026-11-26: Wishbone front end around gpio_core.sv    ////
////  (the debug path, CX_GPIO_BUS_WB); same behaviour as before.  ////
////  Adds per-pin interrupt enable, status, edge_-detect & mask  ////
//////////////////////////////////////////////////////////////////////

module gpio_top #(
  parameter NO_OF_GPIO_PINS   = 32,
  parameter NO_OF_SHARED_PINS = 15
)(
  // Wishbone Interface
  input                         wb_clk_i,
  input                         wb_rst_i,
  input                         wb_cyc_i,
  input      [4: 0]             wb_adr_i,
  input      [31:0]             wb_dat_i,
  input      [3: 0]             wb_sel_i,
  input                         wb_we_i,
  input                         wb_stb_i,
  output logic [31:0]           wb_dat_o,
  output logic                  wb_ack_o,
  output                        wb_err_o,

  // GPIO Interface
  input  [NO_OF_GPIO_PINS-1:0]  i_gpio,
  output [NO_OF_GPIO_PINS-1:0]  o_gpio,
  output [NO_OF_GPIO_PINS-1:0]  en_gpio,
  output [NO_OF_SHARED_PINS-1:0] io_sel,

  // Interrupt output
  output                        wb_inta_o
);

// Wishbone front end: classic single access; the register write is applied while CYC&STB&WE
// (both cycles of the access: idempotent), ACK one clock after STB.
logic wb_acc;
assign wb_acc = wb_stb_i & wb_cyc_i;

gpio_core #(
  .NO_OF_GPIO_PINS  (NO_OF_GPIO_PINS),
  .NO_OF_SHARED_PINS(NO_OF_SHARED_PINS)
) core (
  .clk    (wb_clk_i),
  .rst    (wb_rst_i),
  .wr     (wb_acc & wb_we_i),
  .adr    (wb_adr_i[4:2]),
  .wdata  (wb_dat_i),
  .be     (wb_sel_i),
  .rdata  (wb_dat_o),
  .i_gpio (i_gpio),
  .o_gpio (o_gpio),
  .en_gpio(en_gpio),
  .io_sel (io_sel),
  .irq    (wb_inta_o)
);

// Acknowledge_ logic
always @(posedge wb_clk_i or posedge wb_rst_i) begin
  if (wb_rst_i)
    wb_ack_o <= 1'b0;
  else
    wb_ack_o <= wb_acc & ~wb_ack_o;
end

assign wb_err_o  = 1'b0;

endmodule
