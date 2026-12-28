## c1c2_nv.xdc -- C1C2 secure zone pins on the Digilent Nexys Video (XC7A200T-1SBG484C).
## Pmod JA, bank 14, 3.3 V. Pin locations from the Vivado board file (nexys_video A.0, part0_pins.xml).

## Top row: a PmodUSBUART plugs in as it is (its pin 2 RXD = our TX, pin 3 TXD = our RX).
set_property -dict {PACKAGE_PIN AB21 IOSTANDARD LVCMOS33} [get_ports c1_uart_tx]      ;# JA2
set_property -dict {PACKAGE_PIN AB20 IOSTANDARD LVCMOS33 PULLUP true} [get_ports c1_uart_rx] ;# JA3

## Bottom row: status
set_property -dict {PACKAGE_PIN Y21  IOSTANDARD LVCMOS33} [get_ports c1_c2_release]   ;# JA7
set_property -dict {PACKAGE_PIN AA21 IOSTANDARD LVCMOS33} [get_ports c1_app_lock]     ;# JA8
set_property -dict {PACKAGE_PIN AA20 IOSTANDARD LVCMOS33} [get_ports c1_alert_fatal]  ;# JA9
set_property -dict {PACKAGE_PIN AA18 IOSTANDARD LVCMOS33} [get_ports c1_alert_recov]  ;# JA10

## Slow, asynchronous to anything outside
set_false_path -to   [get_ports {c1_uart_tx c1_c2_release c1_app_lock c1_alert_fatal c1_alert_recov}]
set_false_path -from [get_ports c1_uart_rx]
