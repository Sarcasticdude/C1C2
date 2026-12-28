## The VC707's Ethernet PHY interface: Xilinx 1G/2.5G Ethernet PCS/PMA in SGMII mode to the
## on-board Marvell 88E1111 (10/100/1000 with auto-negotiation), GTX and its clocking inside
## the core (shared logic in core), 125 MHz reference. No management interface: the NIC
## drives the PHY's MDIO itself. Settings as the Concordia-2 multicore VC707 build.
##   cd src/vc707 && vivado -mode batch -source create_sgmii_ip.tcl      -> ip/sgmii_vc707/
## run_synthesis_y2.tcl reads ip/sgmii_vc707/sgmii_vc707.xci (BOARD_VC707 with ETH_NV).
set here [file dirname [file normalize [info script]]]
create_project -in_memory -part xc7vx485tffg1761-2
set_property target_language Verilog [current_project]
file mkdir $here/ip
create_ip -name gig_ethernet_pcs_pma -vendor xilinx.com -library ip -module_name sgmii_vc707 -dir $here/ip
set ip [get_ips sgmii_vc707]
set_property -dict [list CONFIG.Standard {SGMII} CONFIG.Physical_Interface {Transceiver} \
    CONFIG.SGMII_Mode {10_100_1000} CONFIG.SGMII_PHY_Mode {false} CONFIG.Management_Interface {false} \
    CONFIG.Auto_Negotiation {true} CONFIG.SupportLevel {Include_Shared_Logic_in_Core} \
    CONFIG.RefClkRate {125}] $ip
foreach k {Standard Physical_Interface SGMII_Mode SGMII_PHY_Mode Management_Interface Auto_Negotiation SupportLevel
           RefClkRate DrpClkRate TransceiverControl GT_Location} {
    catch { puts "SGMIICFG $k = [get_property CONFIG.$k $ip]" }
}
generate_target {instantiation_template synthesis} $ip
puts "SGMII_IP_DONE [get_property IP_FILE $ip]"
