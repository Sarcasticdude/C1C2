## regen_mig_nv.tcl — regenerate mig_7series_0 for the Nexys Video DDR3
## (MT41K256M16HA-125, 512 MB, x16, no CS pin).
##
## Input: mig_nv.prj = Digilent's Nexys Video mig.prj (from
##   github.com/Digilent/vivado-boards  new/board_files/nexys_video/*/mig.prj)
## with these tags edited to match the existing A7 DDR2 MIG, so soc_top's
## AXI side and the wrapper's clocking do not change:
##   <SystemClock>No Buffer</SystemClock>
##   <ReferenceClock>No Buffer</ReferenceClock>
##   <SysResetPolarity>ACTIVE LOW</SysResetPolarity>
##   <PortInterface>AXI</PortInterface>
##   C0_S_AXI_DATA_WIDTH / C0_S_AXI_ID_WIDTH / C0_C_RD_WR_ARB_ALGORITHM / narrow-burst
##     -> copy the values from the current src/soc/mig_7series_0/.../*.prj
## Keep Digilent's pin section and timing (400 MHz, 4:1, 100 MHz input) as is.
##
## Run:  vivado -mode batch -source regen_mig_nv.tcl
## Output: src/soc/mig_nv/mig_7series_0/  (module name unchanged on purpose)

set ROOT   [file normalize [file dirname [info script]]]
set PART   xc7a200tsbg484-1
set PRJ    [file join $ROOT mig_nv.prj]
set IP_DIR [file join $ROOT src soc mig_nv]

if {![file exists $PRJ]} { error "missing $PRJ (see header)" }
file mkdir $IP_DIR

create_project -in_memory -part $PART
create_ip -name mig_7series -vendor xilinx.com -library ip \
          -module_name mig_7series_0 -dir $IP_DIR
set_property CONFIG.XML_INPUT_FILE $PRJ [get_ips mig_7series_0]
generate_target all [get_ips mig_7series_0]

set ud [file join $IP_DIR mig_7series_0 mig_7series_0 user_design]
puts "### MIG generated under $ud"
puts "### Check ui_clk: grep -n 'tCK\\|nCK_PER_CLK' $ud/rtl/mig_7series_0.v"
puts "### Check ports:  grep -n 'ddr3_' $ud/rtl/mig_7series_0.v"
