## =============================================================================
## wrap_vc707_c1c2.tcl -- C1C2 on the Xilinx VC707 (XC7VX485T-2FFG1761):
## the Concordia-2 Linux SoC with the define stack of wrap_nexys200t_m50_512_eth_m5.tcl
## (50 MHz core clock, 512 MB of DDR3 mapped) on the VC707's DDR3 SODIMM, USB-UART and SD
## slot, plus the secure zone (src/soc/secure, src/soc/mailbox, src/soc/c1c2).
##
##   scripts/build_c1c2_vc707.sh [out dir]      builds the firmware and runs this
##
## Environment: C1C2_FW_DIR  secure core firmware images (c1_rom/imem/dmem.hex)   required
##              C1C2_JUMP_ROM=1  application core boot ROM = jump to DDR (two-stage secure boot)
##              C1C2_ETH=1       with the Ethernet NIC (SGMII to the on-board 88E1111)
##              C1C2_OUT_DIR output directory              default src/out_vc707_c1c2
##
## Every `set` line of the base wrap is taken as it is; then the board is switched.
## =============================================================================
set _here [file dirname [file normalize [info script]]]
set _fp [open [file join $_here wrap_nexys200t_m50_512_eth_m5.tcl] r]
set _base [read $_fp]
close $_fp
set _keep {}
foreach _l [split $_base "\n"] {
    if {[regexp {^\s*(source|file\s+mkdir)\M} $_l] || [regexp {^\s*set\s+::OUT_DIR\M} $_l]} { continue }
    lappend _keep $_l
}
eval [join $_keep "\n"]
if {!([info exists ::BOARD_NV] && $::BOARD_NV) || $::NV_CORE_MULT != 10.0 || $::NV_CORE_CDIV != 20.0} {
    error "wrap_vc707_c1c2.tcl: the base wrap is no longer the 50 MHz Nexys Video build"
}
## the board: VC707 instead of the Nexys Video, 50 MHz from the 200 MHz ui_clk.
## Ethernet only with C1C2_ETH=1: the NIC on the 88E1111 over SGMII, its DMA on its own
## crossbar master (ETH_M5) as on the Nexys Video.
set ::BOARD_NV        0
set ::BOARD_VC707     1
set ::VC707_CORE_CDIV 20.0
set ::ETH_NV          [expr {[info exists ::env(C1C2_ETH)] && $::env(C1C2_ETH)}]
set ::ETH_M5          $::ETH_NV
unset ::NV_CORE_MULT ::NV_CORE_CDIV

set ::C1C2 1
if {![info exists ::env(C1C2_FW_DIR)]} { error "set C1C2_FW_DIR to the secure core's firmware image directory" }
set ::C1C2_FW_DIR $::env(C1C2_FW_DIR)
if {[info exists ::env(C1C2_JUMP_ROM)] && $::env(C1C2_JUMP_ROM)} { set ::C1C2_JUMP_ROM 1 }
if {[info exists ::env(C1C2_OUT_DIR)]} {
    set ::OUT_DIR [file normalize $::env(C1C2_OUT_DIR)]
} else {
    set ::OUT_DIR [file normalize [file join $_here src out_vc707_c1c2]]
}
file mkdir $::OUT_DIR

source [file normalize [file join $_here run_synth_then_impl_y2.tcl]]
