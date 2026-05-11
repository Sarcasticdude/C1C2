## =============================================================================
## regen_mig_a7_100t_board.tcl — regenerate MIG 7-series IP against the stock
## Digilent Nexys A7-100T board pinout.
##
## Replaces the older regen_mig_100t.tcl which only patched <TargetFPGA> and
## preserved a custom (auto-assigned) pinout that conflicted with the board's
## UART/SW/SD pins (i_uart_rx@C4 vs ddr2_addr[2]@C4, etc.).
##
## Pre-condition: src/soc/mig_7series_0/mig_7series_0/mig.prj has already been
## replaced with the merged prj (stock board pinout + project AXI64/ID6/RR).
## Backup of the prior tree is at src/soc/mig_7series_0.custom_pinout.bak/
##
## Usage:  vivado -mode batch -source regen_mig_a7_100t_board.tcl
## =============================================================================

set start [clock seconds]
set PROJ_DIR  [file normalize [file dirname [info script]]]
set MIG_DIR   $PROJ_DIR/src/soc/mig_7series_0
set REGEN_DIR /tmp/concordia_mig_regen_a7
set PART      xc7a100tcsg324-1
set PRJ_FILE  [file normalize $MIG_DIR/mig_7series_0/mig.prj]

if {![file exists $PRJ_FILE]} {
    puts "ERROR: mig.prj not found at $PRJ_FILE"
    exit 1
}

puts "============================================================"
puts " MIG regen against stock Nexys A7-100T board"
puts " PRJ: $PRJ_FILE"
puts " Part: $PART"
puts "============================================================"

## ---- fresh temp project for regen ----
file delete -force $REGEN_DIR
file mkdir $REGEN_DIR
create_project -force -part $PART mig_regen $REGEN_DIR
puts "INFO: temp project at $REGEN_DIR"

## ---- instantiate MIG IP from prj ----
create_ip -name mig_7series \
          -vendor xilinx.com \
          -library ip \
          -version 4.1 \
          -module_name mig_7series_0
set ip_obj [get_ips mig_7series_0]

set_property CONFIG.XML_INPUT_FILE       $PRJ_FILE  $ip_obj
set_property CONFIG.MIG_DONT_TOUCH_PARAM {Custom}   $ip_obj
set_property CONFIG.RESET_BOARD_INTERFACE {Custom}  $ip_obj
set_property CONFIG.BOARD_MIG_PARAM       {Custom}  $ip_obj

puts "INFO: generating MIG outputs (this can take a few minutes)..."
generate_target all $ip_obj

## ---- copy regenerated user_design + sim trees back ----
set src_user $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0/mig_7series_0/user_design
set dst_user $MIG_DIR/mig_7series_0/user_design
set src_sim  $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0/mig_7series_0/example_design

if {![file isdirectory $src_user]} {
    puts "ERROR: regenerated user_design not found at $src_user"
    catch {exec find $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0 -maxdepth 4 -type d} out
    puts $out
    exit 2
}

puts "INFO: replacing $dst_user"
file delete -force $dst_user
file copy -force $src_user $dst_user

## ---- also refresh stubs / netlist / xci so synthesis flow picks new ports ----
foreach f {mig_7series_0_stub.v mig_7series_0_stub.vhdl mig_7series_0_sim_netlist.v mig_7series_0_sim_netlist.vhdl mig_7series_0.veo mig_7series_0.xci mig_7series_0.dcp} {
    set src_f $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0/$f
    set dst_f $MIG_DIR/mig_7series_0/$f
    if {[file exists $src_f]} {
        file copy -force $src_f $dst_f
        puts "INFO: refreshed $dst_f"
    }
}

## ---- post-regen patches (currently none active) ----
## Earlier attempt patched CLKOUT3_DIVIDE = 65 in infrastructure.v /
## mig_7series_0_mig.v to make `pll_clk3_out` physically 20 MHz. This DOES NOT
## WORK: the downstream `gen_mmcm.mmcm_i` MMCM has CLKFBOUT_MULT_F=14 fixed in
## the generated RTL and needs CLKIN1 in [42.9, 85.7] MHz to keep VCO in the
## [600, 1200] MHz Artix-7 -1 range. At 20 MHz CLKIN1 its VCO drops to 280 MHz
## → MMCM never locks → SoC reset never deasserts on hardware. See Common
## Issue #30. The MIG natively produces ~81 MHz ui_clk; to run the core
## slower, use a separate clock domain + AXI CDC (Y2 plan), not a constraint
## or netlist override of the MIG's PLLE2.
##
## Leaving CLKOUT3_DIVIDE = 16 (the regen default) keeps the MMCM stable.

set elapsed [expr {[clock seconds] - $start}]
puts "============================================================"
puts " MIG regen completed in ${elapsed}s"
puts "============================================================"
exit 0
