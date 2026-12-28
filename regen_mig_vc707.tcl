## regen_mig_vc707.tcl - generate the DDR3 controller for the Xilinx VC707 (1 GB SODIMM
## MT8JTF12864HZ-1G6, DDR3-1600, x64) from src/vc707/mig_vc707.prj: the VC707 board file's
## MIG project with a 64-bit AXI4 slave (30-bit address, 6-bit ID), as the Concordia-2
## multicore VC707 build uses it (ui_clk 200 MHz; the MIG takes the 200 MHz differential
## system clock itself and uses it as the IDELAY reference).
##
## Run from the repo root:  vivado -mode batch -source regen_mig_vc707.tcl
## Output: src/soc/mig_vc707/mig_vc707/  (module mig_vc707), read as RTL by run_synthesis_y2.tcl
set ROOT   [file normalize [file dirname [info script]]]
set PART   xc7vx485tffg1761-2
set PRJ    [file join $ROOT src vc707 mig_vc707.prj]
set IP_DIR [file join $ROOT src soc mig_vc707]
if {![file exists $PRJ]} { error "missing $PRJ" }
if {[file exists [file join $IP_DIR mig_vc707]]} {
    error "$IP_DIR/mig_vc707 already exists - delete it first for a clean regeneration"
}
file mkdir $IP_DIR
create_project -in_memory -part $PART
set_property target_language Verilog [current_project]
create_ip -name mig_7series -vendor xilinx.com -library ip -module_name mig_vc707 -dir $IP_DIR
set ip [get_ips mig_vc707]
file copy -force $PRJ [file join [get_property IP_DIR $ip] mig_a.prj]
set_property -dict [list \
    CONFIG.XML_INPUT_FILE        {mig_a.prj} \
    CONFIG.RESET_BOARD_INTERFACE {Custom} \
    CONFIG.MIG_DONT_TOUCH_PARAM  {Custom} \
    CONFIG.BOARD_MIG_PARAM       {Custom} \
] $ip
generate_target all $ip
set ud [file join $IP_DIR mig_vc707 mig_vc707 user_design]
set top [file join $ud rtl mig_vc707.v]
puts "### MIG generated under $ud"
if {[file exists $top]} {
    set fh [open $top]; set txt [read $fh]; close $fh
    foreach p {nCK_PER_CLK tCK CLKIN_PERIOD C_S_AXI_ADDR_WIDTH C_S_AXI_DATA_WIDTH C_S_AXI_ID_WIDTH} {
        if {[regexp "parameter\\s+$p\\s*=\\s*(\[^,\\s\]+)" $txt -> v]} { puts "### $p = $v" }
    }
} else {
    puts "### WARNING: $top not found - check the generate_target log above"
}
