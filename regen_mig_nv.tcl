## regen_mig_nv.tcl — regenerate mig_7series_0 for the Nexys Video DDR3
## (MT41K256M16HA-125, 512 MB, x16, no CS pin) from mig_nv.prj.
##
## Run from the repo root:  vivado -mode batch -source regen_mig_nv.tcl
## Output: src/soc/mig_nv/mig_7series_0/  (module name unchanged on purpose,
##         so soc_top's instance needs only the port changes)

set ROOT   [file normalize [file dirname [info script]]]
set PART   xc7a200tsbg484-1
set PRJ    [file join $ROOT mig_nv.prj]
set IP_DIR [file join $ROOT src soc mig_nv]

if {![file exists $PRJ]} { error "missing $PRJ" }
if {[file exists [file join $IP_DIR mig_7series_0]]} {
    error "$IP_DIR/mig_7series_0 already exists — delete it first for a clean regen"
}
file mkdir $IP_DIR

create_project -in_memory -part $PART
set_property target_language Verilog [current_project]

create_ip -name mig_7series -vendor xilinx.com -library ip \
          -module_name mig_7series_0 -dir $IP_DIR
set ip [get_ips mig_7series_0]

# MIG reads its configuration from a .prj placed inside the IP directory.
file copy -force $PRJ [file join [get_property IP_DIR $ip] mig_a.prj]
set_property -dict [list \
    CONFIG.XML_INPUT_FILE        {mig_a.prj} \
    CONFIG.RESET_BOARD_INTERFACE {Custom} \
    CONFIG.MIG_DONT_TOUCH_PARAM  {Custom} \
    CONFIG.BOARD_MIG_PARAM       {Custom} \
] $ip

generate_target all $ip

set ud [file join $IP_DIR mig_7series_0 mig_7series_0 user_design]
set top [file join $ud rtl mig_7series_0.v]
puts "### MIG generated under $ud"
if {[file exists $top]} {
    set fh [open $top]; set txt [read $fh]; close $fh
    foreach p {nCK_PER_CLK tCK CLKIN_PERIOD C_S_AXI_ADDR_WIDTH C_S_AXI_DATA_WIDTH C_S_AXI_ID_WIDTH} {
        if {[regexp "parameter\\s+$p\\s*=\\s*(\[^,\\s\]+)" $txt -> v]} { puts "### $p = $v" }
    }
    puts "### ddr3_cs_n present: [expr {[string first ddr3_cs_n $txt] >= 0}]  (expect 0)"
} else {
    puts "### WARNING: $top not found — check the generate_target log above"
}
