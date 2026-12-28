## VC707 Ethernet: clock-domain crossings between the NIC's MAC side (the PCS/PMA's userclk2,
## 125 MHz) and core_clk that Forencich's own scripts (eth_mac_fifo.tcl, axis_async_fifo.tcl,
## read before this one) do not cover. Tcl, applied to the synthesized netlist
## (read_xdc -unmanaged). As the Concordia-2 multicore VC707 build (build_vc707.tcl).
##
## the NIC's MAC configuration (cfg_ifg, cfg_mac_tx_en, cfg_mac_rx_en, register 0x068):
## core_clk registers read directly by the MAC on the GMII clock, written by software only
## while the MAC is idle (quasi-static)
set _cfg [get_cells -quiet -hier -filter {NAME =~ *u_eth_nic/cfg_* && IS_SEQUENTIAL}]
puts "VC707_ETH: [llength $_cfg] NIC config flops (quasi-static, false path)"
if {[llength $_cfg] == 0} { error "VC707_ETH: the NIC's cfg_* registers were not found" }
set_false_path -from $_cfg
## the link-speed synchronizer in the MAC FIFO wrapper
set _spd [get_cells -quiet -hier -filter {NAME =~ *u_eth_nic*speed_sync_reg_1_reg*}]
if {[llength $_spd]} { set_false_path -to $_spd }
set _spa [get_cells -quiet -hier -filter {NAME =~ *u_eth_nic*speed_sync_reg_* && IS_SEQUENTIAL}]
if {[llength $_spa]} { set_property ASYNC_REG TRUE $_spa }
set _mds [get_cells -quiet -hier -filter {NAME =~ *u_eth_nic/mdio_i_sync_reg* && IS_SEQUENTIAL}]
if {[llength $_mds]} { set_property ASYNC_REG TRUE $_mds }
## the asynchronous resets into the board top's GMII reset synchronizer
set _gr [get_cells -quiet -hier -filter {NAME =~ *eth_gmii_rst_sync_reg*}]
if {[llength $_gr] != 4} { error "VC707_ETH: gmii reset synchronizer: [llength $_gr] flops (expected 4)" }
set_false_path -to [get_pins -of_objects $_gr -filter {REF_PIN_NAME == PRE || REF_PIN_NAME == CLR}]
## the two MAC FIFOs must have been found by axis_async_fifo.tcl
set _nf [llength [get_cells -quiet -hier -filter {ORIG_REF_NAME == axis_async_fifo || REF_NAME == axis_async_fifo}]]
puts "VC707_ETH: $_nf axis_async_fifo instances constrained"
if {$_nf < 2} { error "VC707_ETH: the NIC's MAC FIFOs were not found: their crossings would be unconstrained" }
