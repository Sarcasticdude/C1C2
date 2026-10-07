## Alinx AXKU5 V1.1 pin constraints for Concordia-2 (read when ::BOARD_AXKU5 is set).
## Source: AXKU5/ACKU5 1.1 user manuals; every pin package-checked in Vivado 2018.2.
## Proven on silicon 2026-10-06: K22/K23 clock + UART + LVCMOS33 on bank 84 (smoke
## test), and the full DDR4 pinout (DDR4 example: CAL PASS, PRBS err=0).
## No create_clock on c0_sys_clk_p: the DDR4 IP's own XDC creates it (5.000 ns).

## 200 MHz DDR4 reference clock, bank 66 (HP, 1.2 V)
set_property PACKAGE_PIN K22 [get_ports c0_sys_clk_p]
set_property PACKAGE_PIN K23 [get_ports c0_sys_clk_n]
set_property IOSTANDARD  DIFF_SSTL12 [get_ports {c0_sys_clk_p c0_sys_clk_n}]

## KEY1 = CPU_RESETN (active low), bank 87
set_property PACKAGE_PIN J14 [get_ports CPU_RESETN]
set_property IOSTANDARD  LVCMOS33 [get_ports CPU_RESETN]

## USB-UART (CP2102GM), bank 84. Directions are the FPGA's.
set_property PACKAGE_PIN AD15 [get_ports o_uart_tx]
set_property PACKAGE_PIN AE15 [get_ports i_uart_rx]
set_property IOSTANDARD  LVCMOS33 [get_ports {o_uart_tx i_uart_rx}]

## LED1..LED4 (active high), bank 87
set_property PACKAGE_PIN J12 [get_ports {LED[0]}]
set_property PACKAGE_PIN H14 [get_ports {LED[1]}]
set_property PACKAGE_PIN F13 [get_ports {LED[2]}]
set_property PACKAGE_PIN H12 [get_ports {LED[3]}]
set_property IOSTANDARD  LVCMOS33 [get_ports {LED[*]}]

## micro-SD (SPI mode), bank 84: CLK=SCK, CMD=MOSI, DAT0=MISO, DAT3=CS. DAT1/DAT2 unused.
set_property PACKAGE_PIN Y13  [get_ports sd_sck]
set_property PACKAGE_PIN AA13 [get_ports sd_cmd]
set_property PACKAGE_PIN W13  [get_ports sd_dat0]
set_property PACKAGE_PIN AF14 [get_ports sd_dat3]
set_property PACKAGE_PIN AD14 [get_ports sd_cd]
set_property IOSTANDARD  LVCMOS33 [get_ports {sd_sck sd_cmd sd_dat0 sd_dat3 sd_cd}]
set_property PULLUP true [get_ports sd_dat0]
set_property PULLUP true [get_ports sd_cd]

## DDR4: data bank 67, address/command bank 66. IOSTANDARDs come from the DDR4 IP XDC.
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

## Bitstream: JTAG configuration only (QSPI flash not used).
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
