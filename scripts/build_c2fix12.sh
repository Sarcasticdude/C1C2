#!/bin/bash
# build_c2fix12.sh — build + verify the xv6 bitstream (06_VIVADO_FPGA_GUIDE.md §5.5 guard pattern)
cd /home/ali/yocto_ACT/Concordia-2
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
LOG=/home/ali/yocto_ACT/Concordia-2/src/out_c2fix12_build.log
ST=/home/ali/yocto_ACT/Concordia-2/src/out_c2fix12_status.log
echo "[build_c2fix12] start $(date '+%F %T')" > $ST
vivado -mode batch -nojournal -nolog -notrace -source wrap_c2fix12.tcl > $LOG 2>&1
echo "[build_c2fix12] vivado rc=$? $(date '+%F %T')" >> $ST
W=wrap_c2fix12.tcl; MISS=""
for d in $(grep -oE '^set ::[A-Z_0-9]+\s+1\b' $W | awk '{print $2}' | sed 's/:://' \
          | grep -vE '^(HOLD_CLEAN_GATE|EXTRA_PLACE_PHYSOPT|ILA_BUILD)$'); do
  grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | grep -q "^verilog_define $d=" || MISS="$MISS $d"
done
[ -n "$MISS" ] && echo "[build_c2fix12] define-not-emitted (mostly benign flow vars):$MISS" >> $ST
# FATAL subset: the four flags that had no pass-through until the 2026-09-26 patch. A flow var
# never becomes a verilog_define, so the broad list above is noisy; these four must be present
# or the netlist is NOT the verified design.
CRIT=""
for d in RVC_RESERVED_TRAP ROB_NO_RETIRE_EXC DFAULT_PRECISE2 IWALK_EXACT GIVEUP_DETECT C2_BUSERR_QUAL C2_BUSERR_ADDR C2_IAF_WITNESS C2_BUSERR_PCQUAL C2_BUSERR_DRAMONLY; do
  grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | grep -q "^verilog_define $d=" || CRIT="$CRIT $d"
done
if [ -n "$CRIT" ]; then echo "[build_c2fix12] *** FATAL: critical defines absent from netlist:$CRIT ***" >> $ST
else echo "[build_c2fix12] critical defines OK: RVC_RESERVED_TRAP ROB_NO_RETIRE_EXC DFAULT_PRECISE2 IWALK_EXACT" >> $ST; fi
echo "[build_c2fix12] resolved defines: $(grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | sort -u | wc -l)" >> $ST
BIT=src/out_c2fix12/soc_top_synth_wrapper_y2.bit
if [ -s "$BIT" ]; then
  echo "[build_c2fix12] BIT OK md5=$(md5sum $BIT | cut -c1-32)" >> $ST
  grep -aE 'Post Routing Timing Summary|HOLD_CLEAN_GATE_RESULT' $LOG | tail -2 >> $ST
else
  echo "[build_c2fix12] NO BITSTREAM" >> $ST
  grep -aiE '^ERROR|CRITICAL WARNING' $LOG | head -8 >> $ST
fi
