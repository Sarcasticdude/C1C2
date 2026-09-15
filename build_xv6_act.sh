#!/bin/bash
# build_xv6_act.sh — build + verify the xv6 bitstream (06_VIVADO_FPGA_GUIDE.md §5.5 guard pattern)
cd /home/ali/yocto_ACT/Concordia-2
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
LOG=/home/ali/yocto_ACT/Concordia-2/src/out_xv6_act_build.log
ST=/home/ali/yocto_ACT/Concordia-2/src/out_xv6_act_status.log
echo "[build_xv6_act] start $(date '+%F %T')" > $ST
vivado -mode batch -nojournal -nolog -notrace -source wrap_xv6_act.tcl > $LOG 2>&1
echo "[build_xv6_act] vivado rc=$? $(date '+%F %T')" >> $ST
W=wrap_xv6_act.tcl; MISS=""
for d in $(grep -oE '^set ::[A-Z_0-9]+\s+1\b' $W | awk '{print $2}' | sed 's/:://' \
          | grep -vE '^(HOLD_CLEAN_GATE|EXTRA_PLACE_PHYSOPT|ILA_BUILD)$'); do
  grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | grep -q "^verilog_define $d=" || MISS="$MISS $d"
done
[ -n "$MISS" ] && echo "[build_xv6_act] DEFINE MISMATCH: missing$MISS" >> $ST
echo "[build_xv6_act] resolved defines: $(grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | sort -u | wc -l)" >> $ST
BIT=src/out_xv6_act/soc_top_synth_wrapper_y2.bit
if [ -s "$BIT" ]; then
  echo "[build_xv6_act] BIT OK md5=$(md5sum $BIT | cut -c1-32)" >> $ST
  grep -aE 'Post Routing Timing Summary|HOLD_CLEAN_GATE_RESULT' $LOG | tail -2 >> $ST
else
  echo "[build_xv6_act] NO BITSTREAM" >> $ST
  grep -aiE '^ERROR|CRITICAL WARNING' $LOG | head -8 >> $ST
fi
