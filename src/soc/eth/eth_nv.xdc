## ============================================================================
## eth_nv.xdc -- Nexys Video gigabit Ethernet (RTL8211E-VL, RGMII) for ETH_NV builds.
## Read by run_synthesis_y2.tcl only when ::ETH_NV is set. Pins as in Digilent's
## Nexys-Video-Master.xdc and Forencich's example/NexysVideo/fpga/fpga.xdc.
## Bank 13 is 2.5 V (same bank as the LEDs); PHY reset is in bank 34 (3.3 V).
## ============================================================================

set_property -dict {PACKAGE_PIN V13  IOSTANDARD LVCMOS25} [get_ports eth_rx_clk]
set_property -dict {PACKAGE_PIN AB16 IOSTANDARD LVCMOS25} [get_ports {eth_rxd[0]}]
set_property -dict {PACKAGE_PIN AA15 IOSTANDARD LVCMOS25} [get_ports {eth_rxd[1]}]
set_property -dict {PACKAGE_PIN AB15 IOSTANDARD LVCMOS25} [get_ports {eth_rxd[2]}]
set_property -dict {PACKAGE_PIN AB11 IOSTANDARD LVCMOS25} [get_ports {eth_rxd[3]}]
set_property -dict {PACKAGE_PIN W10  IOSTANDARD LVCMOS25} [get_ports eth_rx_ctl]

set_property -dict {PACKAGE_PIN AA14 IOSTANDARD LVCMOS25 SLEW FAST DRIVE 16} [get_ports eth_tx_clk]
set_property -dict {PACKAGE_PIN Y12  IOSTANDARD LVCMOS25 SLEW FAST DRIVE 16} [get_ports {eth_txd[0]}]
set_property -dict {PACKAGE_PIN W12  IOSTANDARD LVCMOS25 SLEW FAST DRIVE 16} [get_ports {eth_txd[1]}]
set_property -dict {PACKAGE_PIN W11  IOSTANDARD LVCMOS25 SLEW FAST DRIVE 16} [get_ports {eth_txd[2]}]
set_property -dict {PACKAGE_PIN Y11  IOSTANDARD LVCMOS25 SLEW FAST DRIVE 16} [get_ports {eth_txd[3]}]
set_property -dict {PACKAGE_PIN V10  IOSTANDARD LVCMOS25 SLEW FAST DRIVE 16} [get_ports eth_tx_ctl]

set_property -dict {PACKAGE_PIN AA16 IOSTANDARD LVCMOS25 SLEW SLOW DRIVE 12} [get_ports eth_mdc]
set_property -dict {PACKAGE_PIN Y16  IOSTANDARD LVCMOS25 SLEW SLOW DRIVE 12} [get_ports eth_mdio]
set_property PULLUP true [get_ports eth_mdio]
set_property -dict {PACKAGE_PIN U7   IOSTANDARD LVCMOS33 SLEW SLOW DRIVE 12} [get_ports eth_rst_n]

## RX clock from the PHY (125 MHz at 1000BASE-T)
create_clock -period 8.000 -name eth_rx_clk [get_ports eth_rx_clk]

## Slow / static pins
set_false_path -to   [get_ports {eth_rst_n eth_mdc eth_mdio}]
set_output_delay 0   [get_ports {eth_rst_n eth_mdc eth_mdio}]
set_false_path -from [get_ports eth_mdio]
set_input_delay 0    [get_ports eth_mdio]

## Quasi-static crossings Forencich's scripts do not cover:
##  * MAC_CFG (ifg, tx/rx enable) is written on core_clk and used raw in the MAC's
##    gtx / rx domains. The driver writes it once, before enabling the rings.
##  * speed is 2-flop synchronised into core_clk (speed_sync_reg_1/2), never changes at 1G.
set_false_path -from [get_cells -hier -filter {NAME =~ *u_eth_nic/cfg_* && IS_SEQUENTIAL}]
set_false_path -to   [get_cells -hier -filter {NAME =~ *u_eth_nic/*u_mac/speed_sync_reg_1_reg* && IS_SEQUENTIAL}]
set_property ASYNC_REG TRUE [get_cells -hier -filter {NAME =~ *u_eth_nic/*u_mac/speed_sync_reg_* && IS_SEQUENTIAL}]
## MDIO input 2-flop synchroniser in c2_eth_nic
set_property ASYNC_REG TRUE [get_cells -hier -filter {NAME =~ *u_eth_nic/mdio_i_sync_reg* && IS_SEQUENTIAL}]
