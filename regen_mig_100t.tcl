## =============================================================================
## regen_mig_100t.tcl — regenerate the MIG 7-series IP for xc7a100tcsg324-1.
##
## Reuses the existing mig.prj (memory device, AXI 64b, ID=6, ROUND_ROBIN, etc.)
## but retargets the TargetFPGA to 100T silicon so the user_design XDC is emitted
## with valid PHASER/PHY_CONTROL/PHASER_REF site coords for the 100T.
##
## Usage:  vivado -mode batch -source regen_mig_100t.tcl
## =============================================================================

set start [clock seconds]
set PROJ_DIR [file normalize [file dirname [info script]]]
set MIG_DIR  $PROJ_DIR/src/soc/mig_7series_0
set BAK_DIR  $PROJ_DIR/src/soc/mig_7series_0.50t.bak
set REGEN_DIR /tmp/concordia_mig_regen
set PART     xc7a100tcsg324-1
set TARGET_FPGA_NEW {xc7a100t-csg324/-1}

## ---- 1. backup ----
if {![file exists $BAK_DIR]} {
    puts "INFO: backing up $MIG_DIR -> $BAK_DIR"
    file copy -force $MIG_DIR $BAK_DIR
} else {
    puts "INFO: backup already exists at $BAK_DIR (not overwriting)"
}

## ---- 2. patch mig.prj TargetFPGA in BOTH the source file and a working copy ----
foreach prj_file [list $MIG_DIR/mig_7series_0/mig.prj $MIG_DIR/mig_a.prj] {
    if {![file exists $prj_file]} { continue }
    set fp [open $prj_file r]
    set txt [read $fp]
    close $fp
    set new_txt [regsub -- {<TargetFPGA>[^<]+</TargetFPGA>} $txt "<TargetFPGA>$TARGET_FPGA_NEW</TargetFPGA>"]
    set new_txt [regsub -- {<selected>7a/[^<]+</selected>}    $new_txt {<selected>7a/xc7a100t-csg324</selected>}]
    set fp [open $prj_file w]
    puts -nonewline $fp $new_txt
    close $fp
    puts "INFO: patched $prj_file"
    puts "      TargetFPGA -> $TARGET_FPGA_NEW"
}

set PRJ_FILE [file normalize $MIG_DIR/mig_7series_0/mig.prj]

## ---- 3. fresh temp project for regen ----
file delete -force $REGEN_DIR
file mkdir $REGEN_DIR
create_project -force -part $PART mig_regen $REGEN_DIR
puts "INFO: temp project created at $REGEN_DIR (part=$PART)"

## ---- 4. instantiate MIG IP from prj ----
create_ip -name mig_7series \
          -vendor xilinx.com \
          -library ip \
          -version 4.1 \
          -module_name mig_7series_0
set ip_obj [get_ips mig_7series_0]

## XML_INPUT_FILE drives MIG headless generation entirely from the prj
set_property CONFIG.XML_INPUT_FILE      $PRJ_FILE   $ip_obj
set_property CONFIG.MIG_DONT_TOUCH_PARAM {Custom}    $ip_obj
set_property CONFIG.RESET_BOARD_INTERFACE {Custom}   $ip_obj
set_property CONFIG.BOARD_MIG_PARAM      {Custom}    $ip_obj

puts "INFO: generating MIG outputs (this can take a few minutes)..."
generate_target all $ip_obj

## ---- 5. copy regenerated user_design/ back into src tree ----
set src_user $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0/mig_7series_0/user_design
set dst_user $MIG_DIR/mig_7series_0/user_design
if {![file isdirectory $src_user]} {
    puts "ERROR: regenerated user_design not found at $src_user"
    puts "Listing $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0:"
    catch {exec find $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0 -maxdepth 4 -type d} out
    puts $out
    exit 2
}

puts "INFO: replacing $dst_user with regenerated copy"
file delete -force $dst_user
file copy -force $src_user $dst_user

## also copy regenerated .xci + .xml so future flows pick up the new part
set src_xci $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0/mig_7series_0.xci
set src_xml $REGEN_DIR/mig_regen.srcs/sources_1/ip/mig_7series_0/mig_7series_0.xml
if {[file exists $src_xci]} { file copy -force $src_xci $MIG_DIR/mig_7series_0.xci }
if {[file exists $src_xml]} { file copy -force $src_xml $MIG_DIR/mig_7series_0.xml }

set elapsed [expr {[clock seconds] - $start}]
puts "============================================================"
puts " MIG IP regenerated for $PART in ${elapsed}s"
puts " New PHASER/PHY_CONTROL/PHASER_REF site coords now in:"
puts "   $dst_user/constraints/mig_7series_0.xdc"
puts " Backup of original 50T tree: $BAK_DIR"
puts "============================================================"
