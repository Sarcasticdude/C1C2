## Xilinx VC707: the on-board Ethernet PHY (Marvell 88E1111, U50), read by run_synthesis_y2.tcl for
## BOARD_VC707 with ETH_NV. Pins from the Vivado VC707 board file (part0_pins.xml): the PHY is wired to
## the FPGA over SGMII only, through a GTX transceiver, with a 125 MHz reference clock (SGMIICLK_Q0).
## From the Concordia-2 multicore VC707 build (feat/ace-interconnect, src/vc707/vc707_eth.xdc).

## ---------------------------------------------------------------- SGMII (GTX): package pins only, no IOSTANDARD
set_property PACKAGE_PIN AN2 [get_ports sgmii_txp]
set_property PACKAGE_PIN AN1 [get_ports sgmii_txn]
set_property PACKAGE_PIN AM8 [get_ports sgmii_rxp]
set_property PACKAGE_PIN AM7 [get_ports sgmii_rxn]
set_property PACKAGE_PIN AH8 [get_ports sgmii_clk_p]
set_property PACKAGE_PIN AH7 [get_ports sgmii_clk_n]
create_clock -name sgmii_refclk -period 8.000 [get_ports sgmii_clk_p]

## ---------------------------------------------------------------- MDIO, PHY reset (1.8 V bank)
set_property -dict {PACKAGE_PIN AH31 IOSTANDARD LVCMOS18} [get_ports phy_mdc]
set_property -dict {PACKAGE_PIN AK33 IOSTANDARD LVCMOS18 PULLUP TRUE} [get_ports phy_mdio]
set_property -dict {PACKAGE_PIN AJ33 IOSTANDARD LVCMOS18} [get_ports phy_rst_n]

## bit-banged by software through the NIC's MDIO register: no timing on the board side
set_false_path -to   [get_ports {phy_mdc phy_mdio phy_rst_n}]
set_false_path -from [get_ports phy_mdio]
