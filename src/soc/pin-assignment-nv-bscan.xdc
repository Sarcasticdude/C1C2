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
## The same IBUF feeds the MIG MMCM (bank-35 clock region) AND the 200 MHz refclk
## PLL, so dedicated routing cannot reach both. Same topology as nv_ddr3_test,
## which placed, routed and calibrated with this on silicon.
set_property CLOCK_DEDICATED_ROUTE BACKBONE [get_nets sys_clk_ibuf]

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

## ---- microSD, NATIVE 4-bit mode (sdcard_wrap / LiteSDCard), bank 14, 3.3 V ----
## Ports are declared in soc_top_synth_wrapper_nv.sv; the wrapper owns the IOBUFs.
##   port        pin   master-XDC name
##   sd_clk      W19   sd_cclk
##   sd_cmd      W20   sd_cmd
##   sd_dat[0]   V19   sd_d[0]
##   sd_dat[1]   T21   sd_d[1]
##   sd_dat[2]   T20   sd_d[2]
##   sd_dat[3]   U18   sd_d[3]
##   sd_reset    V20   sd_reset   (slot power enable, driven LOW by the wrapper)
##   sd_cd       T18   sd_cd      (-> GPIO[16])
## Not yet exercised on silicon -- first checked by the Step 7 SD boot.
set_property -dict {PACKAGE_PIN W19 IOSTANDARD LVCMOS33} [get_ports sd_clk]
set_property -dict {PACKAGE_PIN W20 IOSTANDARD LVCMOS33} [get_ports sd_cmd]
set_property -dict {PACKAGE_PIN V19 IOSTANDARD LVCMOS33} [get_ports {sd_dat[0]}]
set_property -dict {PACKAGE_PIN T21 IOSTANDARD LVCMOS33} [get_ports {sd_dat[1]}]
set_property -dict {PACKAGE_PIN T20 IOSTANDARD LVCMOS33} [get_ports {sd_dat[2]}]
set_property -dict {PACKAGE_PIN U18 IOSTANDARD LVCMOS33} [get_ports {sd_dat[3]}]
set_property -dict {PACKAGE_PIN V20 IOSTANDARD LVCMOS33} [get_ports sd_reset]
set_property -dict {PACKAGE_PIN T18 IOSTANDARD LVCMOS33} [get_ports sd_cd]
## Open-drain-style bus: pull-ups on CMD and DAT (SD spec), and on CD (floats with no card).
set_property PULLUP true [get_ports sd_cmd]
set_property PULLUP true [get_ports {sd_dat[*]}]
set_property PULLUP true [get_ports sd_cd]

## ---- Configuration ----------------------------------------------------------
set_property CFGBVS VCCO        [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33  [current_design]
## Match LiteX's digilent_nexys_video "sdcard": fast edges on every SD pin. Without it,
## data reads at a 25 MHz card clock failed CRC (50 MHz core build, 2026-11-05).
set_property SLEW FAST [get_ports {sd_clk sd_cmd sd_dat[*]}]
