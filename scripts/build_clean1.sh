#!/bin/bash
# build_clean1.sh -- bitstream from the inlined/cleaned RTL, reduced define set.
# Equivalence to the 130b5ddb reference rests on: preprocessing the synthesis file set
# with these 11 defines is byte-identical to preprocessing it with the reference's 115.
cd /home/ali/yocto_ACT/Concordia-2
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
LOG=src/out_clean1_build.log
ST=src/out_clean1_status.log
REF=src/out_c2fix12_build.log
echo "[clean1] start $(date '+%F %T')" > $ST
vivado -mode batch -nojournal -nolog -notrace -source wrap_clean1.tcl > $LOG 2>&1
echo "[clean1] vivado rc=$? $(date '+%F %T')" >> $ST

DEFS(){ grep -aoE "verilog_define [A-Za-z_0-9=']*" "$1" | awk '{print $2}' | sed "s/'//g" | sort -u; }

# guard 1 -- every define the RTL still reads must reach the netlist, with its value
MISS=""
for d in $(cat /tmp/req_defs.txt); do
  DEFS $LOG | grep -qx "$d" || MISS="$MISS $d"
done
if [ -n "$MISS" ]; then echo "[clean1] *** FATAL: required defines absent:$MISS ***" >> $ST
else echo "[clean1] all 11 required defines present (incl. L2_OUTPORT_WDOG_RETRIES=63)" >> $ST; fi

# guard 2 -- anything emitted beyond the required 11 must be a proven no-op, i.e. it must
# have been in the reference build's set too. A NEW define would mean the wrap drifted.
NEW=$(comm -13 <(DEFS $REF) <(DEFS $LOG) | tr '\n' ' ')
[ -n "$NEW" ] && echo "[clean1] *** WARNING: defines not in the reference build: $NEW ***" >> $ST \
             || echo "[clean1] no defines outside the reference set" >> $ST
echo "[clean1] emitted $(DEFS $LOG | wc -l) defines (reference: $(DEFS $REF | wc -l))" >> $ST
comm -23 <(DEFS $REF) <(DEFS $LOG) | tr '\n' ' ' | sed 's/^/[clean1] dropped vs reference: /' >> $ST

BIT=src/out_clean1/soc_top_synth_wrapper_y2.bit
if [ -s "$BIT" ]; then
  echo "" >> $ST
  echo "[clean1] BIT OK md5=$(md5sum $BIT | cut -c1-32) size=$(stat -c%s $BIT)" >> $ST
  echo "[clean1] reference  md5=130b5ddbd72180bda1ab65708df76e48 size=3825906" >> $ST
  grep -aE 'Post Routing Timing Summary' $LOG | tail -1 >> $ST
  echo "[clean1] reference timing: WNS=1.316 TNS=0.000 WHS=-0.041 THS=-6.278 (hold incl. 0.30ns injected uncertainty)" >> $ST
  grep -aE 'HOLD_CLEAN_GATE_RESULT' $LOG | tail -1 >> $ST
else
  echo "[clean1] NO BITSTREAM" >> $ST
  grep -aiE '^ERROR|CRITICAL WARNING' $LOG | head -10 >> $ST
fi
echo "CLEAN1_DONE" >> $ST
