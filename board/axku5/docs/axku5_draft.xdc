## =====================================================================
## DRAFT - Alinx AXKU5 V1.1 (ACKU5 SoM, xcku5p-ffvb676-2-i) board pins
## Source : AXKU5_1.1_User_Manual.pdf + ACKU5_1.1_User_Manual.pdf (identical
##          DDR4 tables). Every pin below was looked up in Vivado 2018.2
##          (get_package_pins) - bank/byte-group placement is consistent.
## Status : NOT yet in the project. Port names are placeholders until the
##          Concordia-2 top level is ported.
## OPEN   : VCCO of HD banks 84/86/87 is the carrier rail "VCCO_84_86_87_ADJ".
##          LVCMOS33 below is ASSUMED (SD card sits on bank 84 with no level
##          shifter, which implies 3.3V). Confirm from schematic / Alinx demo XDC.
## =====================================================================

## ---- 200 MHz differential clock #2, bank 84 (HD, HDGC pin) - NOT USED by the plan.
##      Left commented: HD-bank VCCO unknown, IOSTANDARD unverified.
# set_property PACKAGE_PIN AC13 [get_ports clk84_p]
# set_property PACKAGE_PIN AC14 [get_ports clk84_n]

## ---- 200 MHz differential clock, bank 66 (HP 1.2V, GC pin) = DDR4 IP c0_sys_clk.
##      Also the smoke-test clock (stage 1): known-good IOSTANDARD in the DDR4 bank.
set_property PACKAGE_PIN K22 [get_ports c0_sys_clk_p]
set_property PACKAGE_PIN K23 [get_ports c0_sys_clk_n]
set_property IOSTANDARD  DIFF_SSTL12 [get_ports {c0_sys_clk_p c0_sys_clk_n}]
create_clock -period 5.000 -name c0_sys_clk [get_ports c0_sys_clk_p]   ;# drop once the DDR4 IP XDC defines it

## ---- USB-UART (CP2102GM, carrier) - directions are from the FPGA's view
set_property PACKAGE_PIN AE15 [get_ports uart_rx]   ;# UART_RXD  FPGA input
set_property PACKAGE_PIN AD15 [get_ports uart_tx]   ;# UART_TXD  FPGA output
set_property IOSTANDARD  LVCMOS33 [get_ports {uart_rx uart_tx}]

## ---- Keys (active LOW, idle high), bank 87. KEY1 proposed as CPU reset_n
set_property PACKAGE_PIN J14 [get_ports {key_n[0]}]  ;# KEY1 -> cpu reset_n
set_property PACKAGE_PIN J15 [get_ports {key_n[1]}]  ;# KEY2
set_property PACKAGE_PIN J13 [get_ports {key_n[2]}]  ;# KEY3
set_property PACKAGE_PIN H13 [get_ports {key_n[3]}]  ;# KEY4
set_property IOSTANDARD  LVCMOS33 [get_ports {key_n[*]}]

## ---- User LEDs (active HIGH), bank 87
set_property PACKAGE_PIN J12 [get_ports {led[0]}]    ;# LED1
set_property PACKAGE_PIN H14 [get_ports {led[1]}]    ;# LED2
set_property PACKAGE_PIN F13 [get_ports {led[2]}]    ;# LED3
set_property PACKAGE_PIN H12 [get_ports {led[3]}]    ;# LED4
set_property IOSTANDARD  LVCMOS33 [get_ports {led[*]}]

## ---- micro-SD (carrier), bank 84
set_property PACKAGE_PIN AD14 [get_ports sd_cd]
set_property PACKAGE_PIN Y13  [get_ports sd_clk]
set_property PACKAGE_PIN AA13 [get_ports sd_cmd]
set_property PACKAGE_PIN W13  [get_ports {sd_dat[0]}]
set_property PACKAGE_PIN W12  [get_ports {sd_dat[1]}]
set_property PACKAGE_PIN AF15 [get_ports {sd_dat[2]}]
set_property PACKAGE_PIN AF14 [get_ports {sd_dat[3]}]
set_property IOSTANDARD  LVCMOS33 [get_ports {sd_cd sd_clk sd_cmd sd_dat[*]}]

## ---- DDR4 (2x MT40A512M16LY-062E, x16, 32-bit, 2 GB)
##      Data  = bank 67 (byte lanes: D0-7 T0, D8-15 T2, D16-23 T1, D24-31 T3)
##      Addr/cmd + c0_sys_clk = bank 66
##      DDR4 IP port names. adr[14]=WE_n adr[15]=CAS_n adr[16]=RAS_n (DDR4 muxing).
##      These go in the DDR4 IP's I/O planner / top XDC once the IP is generated.
set_property PACKAGE_PIN C16 [get_ports {c0_ddr4_dq[0]}]
set_property PACKAGE_PIN G16 [get_ports {c0_ddr4_dq[1]}]
set_property PACKAGE_PIN D15 [get_ports {c0_ddr4_dq[2]}]
set_property PACKAGE_PIN G17 [get_ports {c0_ddr4_dq[3]}]
set_property PACKAGE_PIN H17 [get_ports {c0_ddr4_dq[4]}]
set_property PACKAGE_PIN H16 [get_ports {c0_ddr4_dq[5]}]
set_property PACKAGE_PIN D16 [get_ports {c0_ddr4_dq[6]}]
set_property PACKAGE_PIN E15 [get_ports {c0_ddr4_dq[7]}]
set_property PACKAGE_PIN B19 [get_ports {c0_ddr4_dq[8]}]
set_property PACKAGE_PIN C17 [get_ports {c0_ddr4_dq[9]}]
set_property PACKAGE_PIN B20 [get_ports {c0_ddr4_dq[10]}]
set_property PACKAGE_PIN B15 [get_ports {c0_ddr4_dq[11]}]
set_property PACKAGE_PIN A19 [get_ports {c0_ddr4_dq[12]}]
set_property PACKAGE_PIN A15 [get_ports {c0_ddr4_dq[13]}]
set_property PACKAGE_PIN A20 [get_ports {c0_ddr4_dq[14]}]
set_property PACKAGE_PIN B17 [get_ports {c0_ddr4_dq[15]}]
set_property PACKAGE_PIN G20 [get_ports {c0_ddr4_dq[16]}]
set_property PACKAGE_PIN D19 [get_ports {c0_ddr4_dq[17]}]
set_property PACKAGE_PIN D20 [get_ports {c0_ddr4_dq[18]}]
set_property PACKAGE_PIN F19 [get_ports {c0_ddr4_dq[19]}]
set_property PACKAGE_PIN G21 [get_ports {c0_ddr4_dq[20]}]
set_property PACKAGE_PIN E18 [get_ports {c0_ddr4_dq[21]}]
set_property PACKAGE_PIN D18 [get_ports {c0_ddr4_dq[22]}]
set_property PACKAGE_PIN F18 [get_ports {c0_ddr4_dq[23]}]
set_property PACKAGE_PIN C23 [get_ports {c0_ddr4_dq[24]}]
set_property PACKAGE_PIN C22 [get_ports {c0_ddr4_dq[25]}]
set_property PACKAGE_PIN A24 [get_ports {c0_ddr4_dq[26]}]
set_property PACKAGE_PIN B22 [get_ports {c0_ddr4_dq[27]}]
set_property PACKAGE_PIN A25 [get_ports {c0_ddr4_dq[28]}]
set_property PACKAGE_PIN D21 [get_ports {c0_ddr4_dq[29]}]
set_property PACKAGE_PIN B24 [get_ports {c0_ddr4_dq[30]}]
set_property PACKAGE_PIN E21 [get_ports {c0_ddr4_dq[31]}]
set_property PACKAGE_PIN G15 [get_ports {c0_ddr4_dm_dbi_n[0]}]
set_property PACKAGE_PIN C18 [get_ports {c0_ddr4_dm_dbi_n[1]}]
set_property PACKAGE_PIN H18 [get_ports {c0_ddr4_dm_dbi_n[2]}]
set_property PACKAGE_PIN A22 [get_ports {c0_ddr4_dm_dbi_n[3]}]
set_property PACKAGE_PIN E16 [get_ports {c0_ddr4_dqs_t[0]}]
set_property PACKAGE_PIN E17 [get_ports {c0_ddr4_dqs_c[0]}]
set_property PACKAGE_PIN A17 [get_ports {c0_ddr4_dqs_t[1]}]
set_property PACKAGE_PIN A18 [get_ports {c0_ddr4_dqs_c[1]}]
set_property PACKAGE_PIN F20 [get_ports {c0_ddr4_dqs_t[2]}]
set_property PACKAGE_PIN E20 [get_ports {c0_ddr4_dqs_c[2]}]
set_property PACKAGE_PIN C21 [get_ports {c0_ddr4_dqs_t[3]}]
set_property PACKAGE_PIN B21 [get_ports {c0_ddr4_dqs_c[3]}]
set_property PACKAGE_PIN D26 [get_ports {c0_ddr4_adr[0]}]
set_property PACKAGE_PIN D25 [get_ports {c0_ddr4_adr[1]}]
set_property PACKAGE_PIN E26 [get_ports {c0_ddr4_adr[2]}]
set_property PACKAGE_PIN C24 [get_ports {c0_ddr4_adr[3]}]
set_property PACKAGE_PIN C26 [get_ports {c0_ddr4_adr[4]}]
set_property PACKAGE_PIN F24 [get_ports {c0_ddr4_adr[5]}]
set_property PACKAGE_PIN M26 [get_ports {c0_ddr4_adr[6]}]
set_property PACKAGE_PIN B25 [get_ports {c0_ddr4_adr[7]}]
set_property PACKAGE_PIN G26 [get_ports {c0_ddr4_adr[8]}]
set_property PACKAGE_PIN B26 [get_ports {c0_ddr4_adr[9]}]
set_property PACKAGE_PIN E25 [get_ports {c0_ddr4_adr[10]}]
set_property PACKAGE_PIN H26 [get_ports {c0_ddr4_adr[11]}]
set_property PACKAGE_PIN D23 [get_ports {c0_ddr4_adr[12]}]
set_property PACKAGE_PIN F25 [get_ports {c0_ddr4_adr[13]}]
set_property PACKAGE_PIN K25 [get_ports {c0_ddr4_adr[14]}]   ;# WE_n
set_property PACKAGE_PIN E23 [get_ports {c0_ddr4_adr[15]}]   ;# CAS_n
set_property PACKAGE_PIN F22 [get_ports {c0_ddr4_adr[16]}]   ;# RAS_n
set_property PACKAGE_PIN M25 [get_ports {c0_ddr4_ba[0]}]
set_property PACKAGE_PIN F23 [get_ports {c0_ddr4_ba[1]}]
set_property PACKAGE_PIN K26 [get_ports {c0_ddr4_bg[0]}]
set_property PACKAGE_PIN J26 [get_ports {c0_ddr4_act_n}]
set_property PACKAGE_PIN G24 [get_ports {c0_ddr4_ck_t[0]}]
set_property PACKAGE_PIN G25 [get_ports {c0_ddr4_ck_c[0]}]
set_property PACKAGE_PIN L24 [get_ports {c0_ddr4_cke[0]}]
set_property PACKAGE_PIN D24 [get_ports {c0_ddr4_cs_n[0]}]
set_property PACKAGE_PIN H24 [get_ports {c0_ddr4_odt[0]}]
set_property PACKAGE_PIN L25 [get_ports {c0_ddr4_reset_n}]
# set_property PACKAGE_PIN J25 [get_ports {c0_ddr4_par}]     ;# CA parity - only if enabled in IP
## DDR4 ALERT_n / TEN are not routed to the FPGA.

## ---- Configuration (2x MT25QU256, 1.8V, on bank 0/65) - ALL TBD, confirm vs schematic/Alinx demo
# set_property CONFIG_VOLTAGE 1.8 [current_design]                ;# TBD
# set_property CFGBVS GND [current_design]                        ;# TBD
# set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 8 [current_design]   ;# TBD: x4 or dual-quad x8
# set_property BITSTREAM.CONFIG.CONFIGRATE 51.0 [current_design]  ;# TBD
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
