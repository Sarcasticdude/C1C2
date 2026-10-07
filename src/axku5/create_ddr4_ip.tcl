# Create the AXKU5 DDR4 IP used by the Concordia-2 SoC build (Vivado 2018.2).
#   cd src/axku5 && vivado -mode batch -source create_ddr4_ip.tcl
# Produces ip/ddr4_0/ddr4_0.xci, read by run_synthesis_y2.tcl when ::BOARD_AXKU5 is set.
#
# MUST stay identical to the board-proven example IP (main tree
# board/axku5/ddr4/create_ddr4_ip.tcl) except CONFIG.Debug_Signal: the example
# enables it for the JTAG calibration report; the SoC leaves dbg_bus unconnected.
# Board: 2x MT40A512M16LY-062E (x16, 32-bit, 2 GB). LY-062E is not in the 2018.2
# part list; MT40A512M16HA-075E has the same 8Gb x16 geometry and slower timings.
# DDR4-1600: tCK 1250 ps, ui_clk 200 MHz, sys_clk 200 MHz differential on K22/K23.
# AXI port mirrors the 7-series MIG it replaces: 64-bit data, 6-bit ID, no narrow bursts.
set part xcku5p-ffvb676-2-i
file mkdir ip
create_project -in_memory -part $part
set_property target_language Verilog [current_project]
create_ip -name ddr4 -vendor xilinx.com -library ip -version 2.2 -module_name ddr4_0 -dir ./ip
set ip [get_ips ddr4_0]
set_property -dict {
  CONFIG.C0.DDR4_MemoryType            Components
  CONFIG.C0.DDR4_MemoryPart            MT40A512M16HA-075E
  CONFIG.C0.DDR4_DataWidth             32
  CONFIG.C0.DDR4_DataMask              DM_NO_DBI
  CONFIG.C0.DDR4_Ecc                   false
  CONFIG.C0.DDR4_TimePeriod            1250
  CONFIG.C0.DDR4_InputClockPeriod      5000
  CONFIG.C0.DDR4_CasLatency            11
  CONFIG.C0.DDR4_CasWriteLatency       9
  CONFIG.System_Clock                  Differential
  CONFIG.C0.DDR4_AxiSelection          true
  CONFIG.C0.DDR4_AxiDataWidth          64
  CONFIG.C0.DDR4_AxiIDWidth            6
  CONFIG.C0.DDR4_AxiNarrowBurst        false
  CONFIG.C0.DDR4_AxiArbitrationScheme  ROUND_ROBIN
  CONFIG.Debug_Signal                  Disable
} $ip
foreach k {C0.DDR4_AxiAddressWidth C0.DDR4_TimePeriod C0.DDR4_CasLatency C0.DDR4_CasWriteLatency C0.DDR4_AxiDataWidth C0.DDR4_AxiIDWidth Debug_Signal} {
  puts "DDR4CFG $k = [get_property CONFIG.$k $ip]"
}
generate_target {instantiation_template synthesis} $ip
puts "DDR4_IP_DONE"
