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

## ---------------------------------------------------------------------------
## Micro SD Connector — SPI mode (SPI2 -> SD card)
## Added 2026-09-29. The SD socket is unaffected by which JTAG path is built, so
## the pin/PULLUP lines below MUST stay identical to the block in
## pin-assignment.xdc — that file carries the full commentary; this one is kept
## short on purpose. Full mapping and plan: docs/SD_BOOT_PLAN.md
##
## Ports are declared in soc_top_synth_wrapper.sv (sd_sck, sd_cmd, sd_dat0,
## sd_dat3, sd_reset, sd_cd), so every get_ports below resolves.
##
##   SPI2 signal    gpio bit       pin   port      card pad     SD-spec alt name
##   o_sclk         o_gpio[2]      B1    sd_sck    sd_sck       CLK
##   o_mosi         o_gpio[0]      C1    sd_cmd    sd_cmd       CMD / DI
##   i_miso         i_gpio[1]      C2    sd_dat0   sd_dat[0]    DAT0 / DO
##   o_cs_n[0]      o_gpio[3]      D2    sd_dat3   sd_dat[3]    DAT3 / CS
##
## Support pins are plain GPIO, not on the SPI2 datapath:
##   sd_reset  <- o_gpio[9]   software-driven, see note below
##   sd_cd     -> i_gpio[16]  readable at RGPIO_IN (0x20000100) bit 16
##
## GPIO[1] is now SPI2 MISO, so SW[1] is displaced and no longer readable.
## DAT1 (E1) and DAT2 (F1) are unused in SPI mode and intentionally unrouted.
## All six pins are bank 35, LVCMOS33 — same bank/standard as the working UART.
## ---------------------------------------------------------------------------
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports sd_sck]    ;# IO_L9P_T1_DQS_AD7P_35  Sch=sd_sck
set_property -dict {PACKAGE_PIN C1 IOSTANDARD LVCMOS33} [get_ports sd_cmd]    ;# IO_L16N_T2_35          Sch=sd_cmd    (MOSI)
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS33} [get_ports sd_dat0]   ;# IO_L16P_T2_35          Sch=sd_dat[0] (MISO)
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33} [get_ports sd_dat3]   ;# IO_L14N_T2_SRCC_35     Sch=sd_dat[3] (CS)
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports sd_reset]  ;# IO_L14P_T2_SRCC_35     Sch=sd_reset
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS33} [get_ports sd_cd]     ;# IO_L9N_T1_DQS_AD7N_35  Sch=sd_cd

## MISO and CD float when no card is seated — see pin-assignment.xdc for rationale.
set_property PULLUP true [get_ports sd_dat0]
set_property PULLUP true [get_ports sd_cd]

## SD_RESET (E2) -- RESOLVED 2026-09-30 (Nexys A7 RM s11): must be driven LOW to
## power the microSD slot. GPIO[9] drives it and rgpio_out resets to 0, so it is
## already correct. Software must NOT set RGPIO_OUT bit 9 or card power is cut.

set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 50 [current_design]
