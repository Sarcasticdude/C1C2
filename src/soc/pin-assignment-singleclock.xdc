## ============================================================================
## pin-assignment-singleclock.xdc
## Trimmed pin constraints for the SINGLE-CLOCK, NO-MIG BRAM-boot diagnostic
## (top = soc_top_singleclock_bram). Only the 100 MHz clock, the CPU reset
## button, and UART1 are used. Every DDR2 / MIG / Pmod-JTAG / GPIO pin is
## intentionally absent (those ports do not exist on this top).
##
## Pins verified against pin-assignment.xdc + the Digilent Nexys A7-100T master:
##   CLK100MHZ -> E3 (100 MHz oscillator)
##   CPU_RESETN -> C12 (active-low push button)
##   o_uart_tx -> D4 (uart_rxd_out, FPGA TX -> host RX)
##   i_uart_rx -> C4 (uart_txd_in,  host TX -> FPGA RX)
## ============================================================================

## ---- 100 MHz board clock ----
set_property PACKAGE_PIN E3       [get_ports CLK100MHZ]
set_property IOSTANDARD  LVCMOS33 [get_ports CLK100MHZ]
create_clock -period 10.000 -name clk100_pin [get_ports CLK100MHZ]

## ---- core_clk = CLK100MHZ / 5 = 20 MHz, generated off the divider BUFG ----
## The BUFG instance is u_core_clk_bufg in soc_top_singleclock_bram. Vivado does
## NOT auto-infer a generated clock through a fabric (counter) divider, so create
## it explicitly. divide_by 5 -> 20.0 MHz, 50 ns period.
create_generated_clock -name core_clk -source [get_pins u_core_clk_bufg/I] \
    -divide_by 5 [get_pins u_core_clk_bufg/O]

## ---- CPU reset button (active low) ----
set_property PACKAGE_PIN C12      [get_ports CPU_RESETN]
set_property IOSTANDARD  LVCMOS33 [get_ports CPU_RESETN]

## ---- UART1 (host serial via USB-UART bridge) ----
## D4 = uart_rxd_out (FPGA TX) ; C4 = uart_txd_in (FPGA RX). (hw061 pin-swap fix.)
set_property PACKAGE_PIN D4       [get_ports o_uart_tx]
set_property IOSTANDARD  LVCMOS33 [get_ports o_uart_tx]
set_property PACKAGE_PIN C4       [get_ports i_uart_rx]
set_property IOSTANDARD  LVCMOS33 [get_ports i_uart_rx]

## ---- Bank 0 config voltage (Nexys A7-100T, 3.3 V) ----
set_property CFGBVS VCCO         [current_design]
set_property CONFIG_VOLTAGE 3.3  [current_design]

## ---- Bitstream config (match the board's QSPI flash settings) ----
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 50  [current_design]
