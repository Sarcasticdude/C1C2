## =============================================================================
## wrap_clean1.tcl -- bitstream from the inlined/cleaned RTL.
##
## The RTL cleanup made 104 of the 115 defines that wrap_c2fix12.tcl set into the
## DEFAULT behaviour of the source, so they no longer appear as `ifdef anywhere in
## the synthesis file set. Setting them is a no-op, so they are gone from this wrap.
##
## PROVEN, not assumed: preprocessing the synthesis file set (279 sources + 9 headers)
## with only the 11 defines below is BYTE-IDENTICAL to preprocessing it with all 115
##   verilator -E -DSYNTHESIS <11 defines>   ==   verilator -E -DSYNTHESIS <115 defines>
## and versus the PRE-cleanup tree with all 115 the only delta is the 4 lines of the
## dead req_issued_d_q flop (declared, reset, assigned, never read).
##
## The 11 defines the RTL still reads, and where they come from:
##   set here ......... GIVEUP_DETECT FENCEI_L1_DRAIN CORE_CLK_MMCM
##                      CORE_CLK_MMCM_FBBUF_OFF WB_SEL_WIDTH_FIX CDC_RDATA_SYNC_FIX
##                      L2_OUTPORT_WDOG_RETRIES=63
##   derived in the tcl  USE_FPGA_JTAG BSCAN_UPDATE_FIX DBG_AXI_MEM Y2_DUAL_CLOCK
##
## Implementation directives and the hold gate are unchanged from wrap_c2fix12.tcl,
## so placement/routing effort matches the reference build.
## Every `set` line must stay ABOVE the `source` line.
## =============================================================================

## ---- the 7 functional defines the RTL still branches on ----
## (the other 4 required ones are defaulted ON inside run_synthesis_y2.tcl)
set ::GIVEUP_DETECT             1
set ::FENCEI_L1_DRAIN           1
set ::WB_SEL_WIDTH_FIX          1
set ::CDC_RDATA_SYNC_FIX        1
set ::L2_OUTPORT_WDOG_RETRIES  63

## ---- clocking: MMCM /8, feedback buffer off (unchanged from the reference) ----
set ::CORE_CLK_MMCM             1
set ::CORE_CLK_MMCM_FBBUF_OFF   1

## ---- implementation flow (identical to wrap_c2fix12.tcl) ----
set ::OPT_DIRECTIVE       NoBramPowerOpt
set ::PLACE_DIRECTIVE     ExtraTimingOpt
set ::PHYSOPT_DIRECTIVE   AggressiveExplore
set ::ROUTE_DIRECTIVE     Explore
set ::EXTRA_PLACE_PHYSOPT 1
set ::HOLD_CLEAN_GATE     1
set ::HOLD_UNCERTAINTY    0.30

set ::OUT_DIR /home/ali/yocto_ACT/Concordia-2/src/out_clean1
file mkdir $::OUT_DIR

source /home/ali/yocto_ACT/Concordia-2/run_synth_then_impl_y2.tcl
