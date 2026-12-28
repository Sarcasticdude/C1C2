## =============================================================================
## wrap_nexys200t_c1c2.tcl -- C1C2 on the Digilent Nexys Video (XC7A200T):
## the Concordia-2 Linux SoC of wrap_nexys200t_m50_512_eth_m5.tcl (50 MHz core clock,
## 512 MB DDR3, Ethernet with the NIC on its own crossbar master) plus the secure zone:
## Concordia-1 v2 core with its TRNG, the mailbox, and the reset/guard block
## (src/soc/secure, src/soc/mailbox, src/soc/c1c2).
##
##   make -C verif/secure/fw TEST=c1c2boot OUT=<fw dir> EXTRA_CFLAGS=-DUART_DIV=27
##   C1C2_FW_DIR=<fw dir> vivado -mode batch -source wrap_nexys200t_c1c2.tcl
##   (scripts/build_c1c2_nv.sh does both)
##
## Environment: C1C2_FW_DIR  secure core firmware images (c1_rom/imem/dmem.hex)   required
##              C1C2_JUMP_ROM=1  application core boot ROM = jump to DDR (two-stage secure boot)
##              C1C2_OUT_DIR output directory          default src/out_nexys200t_c1c2
##
## The define stack is NOT repeated here: every `set` line of the base wrap is taken as it
## is, so the application zone of this build is the one that file describes. Only its
## output directory and its final `source` are replaced.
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
if {!([info exists ::ETH_M5] && $::ETH_M5) || !([info exists ::BOARD_NV] && $::BOARD_NV)} {
    error "wrap_nexys200t_c1c2.tcl: the base wrap no longer sets BOARD_NV / ETH_M5"
}

set ::C1C2 1
if {![info exists ::env(C1C2_FW_DIR)]} { error "set C1C2_FW_DIR to the secure core's firmware image directory" }
set ::C1C2_FW_DIR $::env(C1C2_FW_DIR)
if {[info exists ::env(C1C2_JUMP_ROM)] && $::env(C1C2_JUMP_ROM)} { set ::C1C2_JUMP_ROM 1 }
if {[info exists ::env(C1C2_OUT_DIR)]} {
    set ::OUT_DIR [file normalize $::env(C1C2_OUT_DIR)]
} else {
    set ::OUT_DIR [file normalize [file join $_here src out_nexys200t_c1c2]]
}
file mkdir $::OUT_DIR

source [file normalize [file join $_here run_synth_then_impl_y2.tcl]]
