#!/bin/bash
# build_axku5.sh — build + verify the Alinx AXKU5 bitstream (port of the SD-proven
# build_bootrom.sh / wrap_bootrom.tcl, bit a29dfce2). Paths are relative to this
# repo checkout, so running it from a worktree never touches another tree.
ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
# WRAP=wrap_<tag>.tcl selects the variant (default wrap_axku5.tcl); output src/out_<tag>/.
W=${WRAP:-wrap_axku5.tcl}; TAG=$(basename "$W" .tcl | sed 's/^wrap_//')
[ -f "$W" ] || { echo "no wrap $W"; exit 1; }
LOG=$ROOT/src/out_${TAG}_build.log
ST=$ROOT/src/out_${TAG}_status.log
# The DDR4 IP outputs (~80 MB) are generated, not tracked: create them on first use.
if [ ! -f src/axku5/ip/ddr4_0/ddr4_0.xci ]; then
  echo "[build_axku5] generating the DDR4 IP (src/axku5/create_ddr4_ip.tcl)"
  (cd src/axku5 && vivado -mode batch -nojournal -nolog -notrace -source create_ddr4_ip.tcl > create_ddr4_ip.log 2>&1)
  [ -f src/axku5/ip/ddr4_0/ddr4_0.xci ] || { echo "DDR4 IP generation failed, see src/axku5/create_ddr4_ip.log" | tee $ST; exit 1; }
fi
echo "[build_axku5] start $(date '+%F %T') root=$ROOT commit=$(git rev-parse --short HEAD)$(git diff --quiet || echo +dirty)" > $ST
vivado -mode batch -nojournal -nolog -notrace -source "$W" > $LOG 2>&1
echo "[build_axku5] vivado rc=$? $(date '+%F %T')" >> $ST
MISS=""
for d in $(grep -oE '^set ::[A-Z_0-9]+\s+1\b' $W | awk '{print $2}' | sed 's/:://' \
          | grep -vE '^(HOLD_CLEAN_GATE|EXTRA_PLACE_PHYSOPT|ILA_BUILD|BOARD_AXKU5)$'); do
  grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | grep -q "^verilog_define $d=" || MISS="$MISS $d"
done
[ -n "$MISS" ] && echo "[build_axku5] define-not-emitted (mostly benign flow vars):$MISS" >> $ST
# FATAL subset: the SD-proven build's critical defines, plus DDR4_AXKU5 (without it the
# AXKU5 wrapper `error`s, but check explicitly).
CRIT=""
for d in RVC_RESERVED_TRAP ROB_NO_RETIRE_EXC DFAULT_PRECISE2 IWALK_EXACT GIVEUP_DETECT C2_BUSERR_QUAL C2_BUSERR_ADDR C2_IAF_WITNESS C2_BUSERR_PCQUAL C2_BUSERR_DRAMONLY DDR4_AXKU5 LSU_QL_TRAPSAFE \
         $(grep -oE '^set ::(LSU(LQ|DQ)|AXI_BURST)[A-Z_0-9]*\s+1\b' $W | awk '{print $2}' | sed 's/:://'); do
  grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | grep -q "^verilog_define $d=" || CRIT="$CRIT $d"
done
if [ -n "$CRIT" ]; then echo "[build_axku5] *** FATAL: critical defines absent from netlist:$CRIT ***" >> $ST
else echo "[build_axku5] critical defines OK (incl. DDR4_AXKU5, LSU_QL_TRAPSAFE)" >> $ST; fi
echo "[build_axku5] resolved defines: $(grep -aoE "verilog_define [A-Za-z_0-9=']*" $LOG | sort -u | wc -l)" >> $ST
grep -aE 'AXKU5 clock check|memory-side clock|core_clk = ui_clk' $LOG | head -3 >> $ST
BIT=src/out_${TAG}/soc_top_synth_wrapper_y2.bit
if [ -s "$BIT" ]; then
  echo "[build_axku5] BIT OK md5=$(md5sum $BIT | cut -c1-32)" >> $ST
  grep -aE 'Post Routing Timing Summary|HOLD_CLEAN_GATE_RESULT' $LOG | tail -2 >> $ST
else
  echo "[build_axku5] NO BITSTREAM" >> $ST
  grep -aiE '^ERROR|CRITICAL WARNING' $LOG | head -8 >> $ST
fi
