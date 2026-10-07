## AXKU5 smoke test. Pins from AXKU5_1.1_User_Manual.pdf, package-checked in Vivado.
## Banks 84/87 VCCO is the carrier rail VCCO_84_86_87_ADJ: LVCMOS33 is ASSUMED
## (micro-SD on bank 84 has no level shifter). This build is the test of that.

## 200 MHz differential, bank 66 (HP, VCCO 1.2V for DDR4) - the DDR4 IP's c0_sys_clk
set_property PACKAGE_PIN K22 [get_ports c0_sys_clk_p]
set_property PACKAGE_PIN K23 [get_ports c0_sys_clk_n]
set_property IOSTANDARD  DIFF_SSTL12 [get_ports {c0_sys_clk_p c0_sys_clk_n}]
create_clock -period 5.000 -name c0_sys_clk [get_ports c0_sys_clk_p]

## USB-UART (CP2102GM). Directions are the FPGA's.
set_property PACKAGE_PIN AE15 [get_ports uart_rx]
set_property PACKAGE_PIN AD15 [get_ports uart_tx]
set_property IOSTANDARD  LVCMOS33 [get_ports {uart_rx uart_tx}]

## KEY1..4 (active low), bank 87
set_property PACKAGE_PIN J14 [get_ports {key_n[0]}]
set_property PACKAGE_PIN J15 [get_ports {key_n[1]}]
set_property PACKAGE_PIN J13 [get_ports {key_n[2]}]
set_property PACKAGE_PIN H13 [get_ports {key_n[3]}]
set_property IOSTANDARD  LVCMOS33 [get_ports {key_n[*]}]

## LED1..4 (active high), bank 87
set_property PACKAGE_PIN J12 [get_ports {led[0]}]
set_property PACKAGE_PIN H14 [get_ports {led[1]}]
set_property PACKAGE_PIN F13 [get_ports {led[2]}]
set_property PACKAGE_PIN H12 [get_ports {led[3]}]
set_property IOSTANDARD  LVCMOS33 [get_ports {led[*]}]

## Asynchronous board I/O
set_false_path -from [get_ports {uart_rx key_n[*]}]
set_false_path -to   [get_ports {uart_tx led[*]}]

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
