## ============================================================================
## pin-assignment-bscan.xdc — Nexys A7-100T pin constraints, ONBOARD-JTAG build
## ----------------------------------------------------------------------------
## DERIVED FROM pin-assignment.xdc. Identical EXCEPT the Pmod JTAG pin block
## (tck_i/tms_i/tdi_i/tdo_o + the tck create_clock / CLOCK_DEDICATED_ROUTE) is
## removed: under +define+USE_FPGA_JTAG the soft DTM and its Pmod ports do not
## exist, and the BSCANE2 bridge (bscan_tap.sv) attaches to the dedicated Xilinx
## config TAP, which needs NO pin constraints. The BSCAN↔core_clk CDC timing
## exceptions live in the impl scripts (run_impl_y2.tcl / run_synth_then_impl_y2.tcl).
##
## KEEP IN SYNC with pin-assignment.xdc for every NON-JTAG pin.
## See BSCAN_ONBOARD_JTAG_PLAN.md.
## ============================================================================

## Clock signal — E3 (100 MHz CLK100MHZ) drives sys_clk_i. (See Common Issue #41:
## the wrapper owns the sys_clk_i IBUF, so the constraint lives here, not in the
## MIG xdc.)
set_property PACKAGE_PIN E3       [get_ports sys_clk_i]
set_property IOSTANDARD  LVCMOS33 [get_ports sys_clk_i]
create_clock -period 10.000 -name sys_clk_i_pin [get_ports sys_clk_i]

# ##Switches
set_property -dict {PACKAGE_PIN J15 IOSTANDARD LVCMOS33} [get_ports {SW[0]}]
set_property -dict {PACKAGE_PIN L16 IOSTANDARD LVCMOS33} [get_ports {SW[1]}]
set_property -dict {PACKAGE_PIN M13 IOSTANDARD LVCMOS33} [get_ports {SW[2]}]
set_property -dict {PACKAGE_PIN R15 IOSTANDARD LVCMOS33} [get_ports {SW[3]}]
set_property -dict {PACKAGE_PIN R17 IOSTANDARD LVCMOS33} [get_ports {SW[4]}]
set_property -dict {PACKAGE_PIN T18 IOSTANDARD LVCMOS33} [get_ports {SW[5]}]
set_property -dict {PACKAGE_PIN U18 IOSTANDARD LVCMOS33} [get_ports {SW[6]}]
set_property -dict {PACKAGE_PIN R13 IOSTANDARD LVCMOS33} [get_ports {SW[7]}]
set_property -dict {PACKAGE_PIN T8 IOSTANDARD LVCMOS18} [get_ports {SW[8]}]
set_property -dict {PACKAGE_PIN U8 IOSTANDARD LVCMOS18} [get_ports {SW[9]}]
set_property -dict {PACKAGE_PIN R16 IOSTANDARD LVCMOS33} [get_ports {SW[10]}]
set_property -dict {PACKAGE_PIN T13 IOSTANDARD LVCMOS33} [get_ports {SW[11]}]
set_property -dict {PACKAGE_PIN H6 IOSTANDARD LVCMOS33} [get_ports {SW[12]}]
set_property -dict {PACKAGE_PIN U12 IOSTANDARD LVCMOS33} [get_ports {SW[13]}]
set_property -dict {PACKAGE_PIN U11 IOSTANDARD LVCMOS33} [get_ports {SW[14]}]
set_property -dict {PACKAGE_PIN V10 IOSTANDARD LVCMOS33} [get_ports {SW[15]}]

## LEDs
set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS33} [get_ports {LED[0]}]
set_property -dict {PACKAGE_PIN K15 IOSTANDARD LVCMOS33} [get_ports {LED[1]}]
set_property -dict {PACKAGE_PIN J13 IOSTANDARD LVCMOS33} [get_ports {LED[2]}]
set_property -dict {PACKAGE_PIN N14 IOSTANDARD LVCMOS33} [get_ports {LED[3]}]
set_property -dict {PACKAGE_PIN R18 IOSTANDARD LVCMOS33} [get_ports {LED[4]}]
set_property -dict {PACKAGE_PIN V17 IOSTANDARD LVCMOS33} [get_ports {LED[5]}]
set_property -dict {PACKAGE_PIN U17 IOSTANDARD LVCMOS33} [get_ports {LED[6]}]
set_property -dict {PACKAGE_PIN U16 IOSTANDARD LVCMOS33} [get_ports {LED[7]}]
set_property -dict {PACKAGE_PIN V16 IOSTANDARD LVCMOS33} [get_ports {LED[8]}]
set_property -dict {PACKAGE_PIN T15 IOSTANDARD LVCMOS33} [get_ports {LED[9]}]
set_property -dict {PACKAGE_PIN U14 IOSTANDARD LVCMOS33} [get_ports {LED[10]}]
set_property -dict {PACKAGE_PIN T16 IOSTANDARD LVCMOS33} [get_ports {LED[11]}]
set_property -dict {PACKAGE_PIN V15 IOSTANDARD LVCMOS33} [get_ports {LED[12]}]
set_property -dict {PACKAGE_PIN V14 IOSTANDARD LVCMOS33} [get_ports {LED[13]}]
set_property -dict {PACKAGE_PIN V12 IOSTANDARD LVCMOS33} [get_ports {LED[14]}]
set_property -dict {PACKAGE_PIN V11 IOSTANDARD LVCMOS33} [get_ports {LED[15]}]

##CPU Reset Button
set_property -dict {PACKAGE_PIN C12 IOSTANDARD LVCMOS33} [get_ports CPU_RESETN]

## ---------------------------------------------------------------------------
## Pmod JTAG pin block intentionally OMITTED (onboard-JTAG build).
## In the Pmod soft-DTM build (pin-assignment.xdc) this is where tdi_i (C17),
## tms_i (E18), tdo_o (G17), and tck_i (F16, with create_clock tck_clk_pin +
## CLOCK_DEDICATED_ROUTE FALSE) are constrained. Not present here — BSCANE2
## uses the dedicated config TAP.
## ---------------------------------------------------------------------------

##USB-RS232 Interface (UART0 console)
## CORRECTED 2026-06-11 against the AUTHORITATIVE Digilent Nexys-A7-100T-Master.xdc
## (github.com/Digilent/digilent-xdc). Verbatim from that file:
##   C4 = uart_txd_in   (FT2232H ch B TXD -> FPGA RX)  => i_uart_rx
##   D4 = uart_rxd_out  (FPGA TX -> FT2232H ch B RXD -> host reads on ttyUSB1) => o_uart_tx
## hw061 had these BACKWARDS (o_uart_tx on C4, the host->FPGA line) so the host NEVER
## saw the banner. Sim-invisible: the TB reads stx_pad_o directly, never through a pin.
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports o_uart_tx]
set_property -dict {PACKAGE_PIN C4 IOSTANDARD LVCMOS33} [get_ports i_uart_rx]

set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 50 [current_design]
