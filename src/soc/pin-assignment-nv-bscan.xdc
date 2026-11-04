## ============================================================================
## pin-assignment-nv-bscan.xdc — Digilent Nexys Video (XC7A200T-1SBG484C),
## ONBOARD-JTAG (BSCANE2) build. Counterpart of pin-assignment-bscan.xdc (A7-100T).
##
## DDR3 pins are NOT here: they come from the regenerated MIG's own
## constraints/mig_7series_0.xdc (read by run_synthesis_y2.tcl via $MIG_DIR).
##
## Pins taken from Digilent's Nexys-Video-Master.xdc. Diff once before trusting:
##   https://github.com/Digilent/digilent-xdc/blob/master/Nexys-Video-Master.xdc
## ============================================================================

## ---- 100 MHz system clock (bank 34, 3.3 V) --------------------------------
## Wrapper owns the IBUF (MIG regenerated with SystemClock = No Buffer).
set_property -dict {PACKAGE_PIN R4 IOSTANDARD LVCMOS33} [get_ports sys_clk_i]
create_clock -name sys_clk_pin -period 10.000 [get_ports sys_clk_i]

## sys_clk_i is in bank 34; the DDR3 (and the MIG's MMCM) sit in bank 35.
## If placement errors with "sub-optimal placement for a clock-capable IO pin
## and MMCM pair", uncomment this (same column, so the backbone route is legal):
# set_property CLOCK_DEDICATED_ROUTE BACKBONE [get_nets sys_clk_ibuf]

## ---- CPU reset button (bank 35 = DDR3 bank, 1.5 V), active low -------------
set_property -dict {PACKAGE_PIN G4 IOSTANDARD LVCMOS15} [get_ports CPU_RESETN]

## ---- USB-UART (FT232R, NOT the JTAG FT2232) --------------------------------
## Master XDC names are from the FTDI's point of view:
##   AA19 = uart_rx_out (FPGA TX -> host)  => o_uart_tx
##   V18  = uart_tx_in  (host -> FPGA RX)  => i_uart_rx
## Matches litex_boards digilent_nexys_video "serial" (tx AA19, rx V18).
## Verified on silicon by the nv_smoke UART loopback, 2026-11-04.
set_property -dict {PACKAGE_PIN AA19 IOSTANDARD LVCMOS33} [get_ports o_uart_tx]
set_property -dict {PACKAGE_PIN V18  IOSTANDARD LVCMOS33} [get_ports i_uart_rx]

## ---- LEDs (8, bank 13, 2.5 V) -----------------------------------------------
set_property -dict {PACKAGE_PIN T14 IOSTANDARD LVCMOS25} [get_ports {LED[0]}]
set_property -dict {PACKAGE_PIN T15 IOSTANDARD LVCMOS25} [get_ports {LED[1]}]
set_property -dict {PACKAGE_PIN T16 IOSTANDARD LVCMOS25} [get_ports {LED[2]}]
set_property -dict {PACKAGE_PIN U16 IOSTANDARD LVCMOS25} [get_ports {LED[3]}]
set_property -dict {PACKAGE_PIN V15 IOSTANDARD LVCMOS25} [get_ports {LED[4]}]
set_property -dict {PACKAGE_PIN W16 IOSTANDARD LVCMOS25} [get_ports {LED[5]}]
set_property -dict {PACKAGE_PIN W15 IOSTANDARD LVCMOS25} [get_ports {LED[6]}]
set_property -dict {PACKAGE_PIN Y13 IOSTANDARD LVCMOS25} [get_ports {LED[7]}]

## ---- Slide switches (8, bank 16 = VADJ, default 1.2 V) ----------------------
## If you move the VADJ jumper (JP6) off 1.2 V, change LVCMOS12 to match.
set_property -dict {PACKAGE_PIN E22 IOSTANDARD LVCMOS12} [get_ports {SW[0]}]
set_property -dict {PACKAGE_PIN F21 IOSTANDARD LVCMOS12} [get_ports {SW[1]}]
set_property -dict {PACKAGE_PIN G21 IOSTANDARD LVCMOS12} [get_ports {SW[2]}]
set_property -dict {PACKAGE_PIN G22 IOSTANDARD LVCMOS12} [get_ports {SW[3]}]
set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS12} [get_ports {SW[4]}]
set_property -dict {PACKAGE_PIN J16 IOSTANDARD LVCMOS12} [get_ports {SW[5]}]
set_property -dict {PACKAGE_PIN K13 IOSTANDARD LVCMOS12} [get_ports {SW[6]}]
set_property -dict {PACKAGE_PIN M17 IOSTANDARD LVCMOS12} [get_ports {SW[7]}]

## ---- microSD, SPI mode (SPI2), bank 14, 3.3 V -------------------------------
##   port      pin   master-XDC name   card pad
##   sd_sck    W19   sd_cclk           CLK
##   sd_cmd    W20   sd_cmd            CMD / DI   (MOSI)
##   sd_dat0   V19   sd_d[0]           DAT0 / DO  (MISO)
##   sd_dat3   U18   sd_d[3]           DAT3 / CS
##   sd_reset  V20   sd_reset          slot power enable
##   sd_cd     T18   sd_cd             card detect
## DAT1 (T21) and DAT2 (T20) unused in SPI mode.
set_property -dict {PACKAGE_PIN W19 IOSTANDARD LVCMOS33} [get_ports sd_sck]
set_property -dict {PACKAGE_PIN W20 IOSTANDARD LVCMOS33} [get_ports sd_cmd]
set_property -dict {PACKAGE_PIN V19 IOSTANDARD LVCMOS33} [get_ports sd_dat0]
set_property -dict {PACKAGE_PIN U18 IOSTANDARD LVCMOS33} [get_ports sd_dat3]
set_property -dict {PACKAGE_PIN V20 IOSTANDARD LVCMOS33} [get_ports sd_reset]
set_property -dict {PACKAGE_PIN T18 IOSTANDARD LVCMOS33} [get_ports sd_cd]
set_property PULLUP true [get_ports sd_dat0]
set_property PULLUP true [get_ports sd_cd]
## SD_RESET: check the Nexys Video reference manual (microSD section) for the
## power-enable polarity before the first SD boot. GPIO[9] resets LOW, as on A7.

## ---- Configuration ----------------------------------------------------------
set_property CFGBVS VCCO        [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33  [current_design]
