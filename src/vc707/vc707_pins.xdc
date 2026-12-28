## VC707 (XC7VX485T-2FFG1761) pins of the C1C2 / Concordia-2 top (src/vc707/soc_top_synth_wrapper_vc707.sv).
## DDR3 and the 200 MHz system clock are placed by the MIG's own XDC (src/soc/mig_vc707).
## Reset, UART, LED and SD lines are those of the Concordia-2 multicore VC707 build, whose
## bitstream boots Linux from the SD slot of this board (checked 2026-12-28); bank voltages
## are 1.8 V. AN31 (USER_SMA_GPIO_P) is checked against Vivado's VC707 board file.
set_property -dict {PACKAGE_PIN AV40 IOSTANDARD LVCMOS18} [get_ports sys_rst]
set_property -dict {PACKAGE_PIN AU36 IOSTANDARD LVCMOS18} [get_ports o_uart_tx]   ;# USB_UART_TX -> CP2103 RXD
set_property -dict {PACKAGE_PIN AU33 IOSTANDARD LVCMOS18} [get_ports i_uart_rx]   ;# USB_UART_RX <- CP2103 TXD
set_property -dict {PACKAGE_PIN AM39 IOSTANDARD LVCMOS18} [get_ports {LED[0]}]
set_property -dict {PACKAGE_PIN AN39 IOSTANDARD LVCMOS18} [get_ports {LED[1]}]
set_property -dict {PACKAGE_PIN AR37 IOSTANDARD LVCMOS18} [get_ports {LED[2]}]
set_property -dict {PACKAGE_PIN AT37 IOSTANDARD LVCMOS18} [get_ports {LED[3]}]
set_property -dict {PACKAGE_PIN AR35 IOSTANDARD LVCMOS18} [get_ports {LED[4]}]
set_property -dict {PACKAGE_PIN AP41 IOSTANDARD LVCMOS18} [get_ports {LED[5]}]
set_property -dict {PACKAGE_PIN AP42 IOSTANDARD LVCMOS18} [get_ports {LED[6]}]
set_property -dict {PACKAGE_PIN AU39 IOSTANDARD LVCMOS18} [get_ports {LED[7]}]
set_property -dict {PACKAGE_PIN AN30 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports sd_clk]
set_property -dict {PACKAGE_PIN AP30 IOSTANDARD LVCMOS18 SLEW FAST PULLUP TRUE} [get_ports sd_cmd]
set_property -dict {PACKAGE_PIN AR30 IOSTANDARD LVCMOS18 SLEW FAST PULLUP TRUE} [get_ports {sd_dat[0]}]
set_property -dict {PACKAGE_PIN AU31 IOSTANDARD LVCMOS18 SLEW FAST PULLUP TRUE} [get_ports {sd_dat[1]}]
set_property -dict {PACKAGE_PIN AV31 IOSTANDARD LVCMOS18 SLEW FAST PULLUP TRUE} [get_ports {sd_dat[2]}]
set_property -dict {PACKAGE_PIN AT30 IOSTANDARD LVCMOS18 SLEW FAST PULLUP TRUE} [get_ports {sd_dat[3]}]
set_property -dict {PACKAGE_PIN AP32 IOSTANDARD LVCMOS18 PULLUP TRUE} [get_ports sd_cd]
set_false_path -to   [get_ports {o_uart_tx LED[*] sd_clk sd_cmd sd_dat[*]}]
set_false_path -from [get_ports {i_uart_rx sd_cmd sd_dat[*] sd_cd sys_rst}]
set_property CFGBVS GND                     [current_design]
set_property CONFIG_VOLTAGE 1.8             [current_design]
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.UNUSEDPIN PULLNONE [current_design]
## C1C2: the secure console alone, on the USER_SMA_GPIO_P connector (J33)
set_property -dict {PACKAGE_PIN AN31 IOSTANDARD LVCMOS18} [get_ports -quiet c1_uart_tx_mon]
set_false_path -to [get_ports -quiet c1_uart_tx_mon]
