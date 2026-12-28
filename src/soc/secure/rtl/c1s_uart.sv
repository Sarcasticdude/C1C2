// c1s_uart: 16550 console UART of the secure zone on the register port of
// c1s_axil_regs. It drives the register block of the 16550 already in this
// tree (uart_regs) directly; there is no bus bridge in between.
//
// Registers are 4 bytes apart (register n at offset 4*n, data in bits 7:0),
// as the C1 firmware and a Linux "reg-shift = 2" node use them. A write must
// include byte lane 0. Each access is one strobe cycle on uart_regs, so a
// read of RBR / LSR / IIR / MSR has its side effect exactly once.
module c1s_uart (
    input  logic        clk,
    input  logic        rst_n,

    input  logic        reg_req_i,
    input  logic        reg_we_i,
    input  logic [7:0]  reg_addr_i,
    input  logic [31:0] reg_wdata_i,
    input  logic [3:0]  reg_wstrb_i,
    output logic        reg_ack_o,
    output logic [31:0] reg_rdata_o,
    output logic        reg_err_o,

    output logic        tx_o,
    input  logic        rx_i,
    output logic        irq_o
);
  logic [7:0] rbyte;
  logic       bad;

  // 8 registers: offsets 0x00..0x1C
  assign bad = (reg_addr_i[7:5] != 3'h0) || (reg_we_i && !reg_wstrb_i[0]);

  assign reg_ack_o   = reg_req_i;
  assign reg_err_o   = reg_req_i && bad;
  assign reg_rdata_o = {24'h0, rbyte};

  uart_regs u_regs (
      .clk          (clk),
      .wb_rst_i     (!rst_n),
      .wb_addr_i    (reg_addr_i[4:2]),
      .wb_dat_i     (reg_wdata_i[7:0]),
      .wb_dat_o     (rbyte),
      .wb_we_i      (reg_req_i &&  reg_we_i && !bad),
      .wb_re_i      (reg_req_i && !reg_we_i && !bad),
      .modem_inputs (4'b0000),
      .stx_pad_o    (tx_o),
      .srx_pad_i    (rx_i),
      .rts_pad_o    (),
      .dtr_pad_o    (),
      .int_o        (irq_o)
  );
endmodule
