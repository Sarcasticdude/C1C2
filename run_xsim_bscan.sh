#!/usr/bin/env bash
set -u
cd /mnt/storage/hammad/Concordia-2_imac_cdc/src
GLBL=/opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/verilog/src/glbl.v
mode=${1:-repro}                 # repro = buggy (no fix); fix = with BSCAN_UPDATE_FIX
DEF="-d USE_FPGA_JTAG"
[ "$mode" = "fix" ] && DEF="$DEF -d BSCAN_UPDATE_FIX"
WORK=xsim_bscan_$mode
rm -rf $WORK; mkdir -p $WORK; cd $WORK
echo "=== [$mode] xvlog ==="
xvlog -sv $DEF \
  ../soc/debug/debug_pkg.sv ../soc/debug/dm.sv ../soc/debug/debug_top.sv \
  ../soc/debug/bscan_tap.sv ../soc/core/core_dbg_fsm.sv \
  ../tb/jtag_bscan_xsim_tb.sv $GLBL > xvlog.log 2>&1 || { echo "XVLOG FAIL"; tail -25 xvlog.log; exit 1; }
echo "=== [$mode] xelab ==="
xelab --relax -L unisims_ver -timescale 1ns/1ps jtag_bscan_xsim_tb glbl -s simx > xelab.log 2>&1 || { echo "XELAB FAIL"; tail -30 xelab.log; exit 1; }
echo "=== [$mode] xsim ==="
xsim simx -R > xsim.log 2>&1
grep -E "FIX=|PASS|FAIL|SUMMARY|RESULT" xsim.log
