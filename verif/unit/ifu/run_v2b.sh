#!/bin/bash
# ifu_v2b unit testbench (real CVW I$): build once, run N seeds.   run_v2b.sh [seeds, default 20] [cycles, default 50000]
set -uo pipefail
. "$(dirname "$0")/../../env.sh"
N=${1:-20}; C=${2:-50000}; B=${UNIT_BUILD:-/tmp/claude-1000/utb_v2b}; mkdir -p "$B"
S=$REPO/src/soc/core; K=$S/cvw_cache
F="ahbcacheinterface binencoder buscachefsm cachefsm cacheLRU cache cacheway cvw_ahb_to_memout decoder flopenl flopenr flopen flop mux or_rows priorityonehot ram1p1rwbe ram1p1rwe subcachelineread swbytemask"
PATH=$VERILATOR_DIR:$PATH verilator --binary --timing --assert -j "$JOBS" -Wno-fatal -Wno-TIMESCALEMOD -Wno-WIDTH \
  --top-module tb_ifu_v2b "$S/lib.sv" "$S/decompressor.sv" $(for f in $F; do echo "$K/$f.sv"; done) "$S/ifu/ifu_v2b.sv" \
  "$VERIF/unit/ifu/tb_ifu_v2b.sv" -o tb --Mdir "$B/obj" > "$B/build.log" 2>&1 || { echo "BUILD FAILED ($B/build.log)"; exit 1; }
fail=0
for s in $(seq 1 "$N"); do
  r=$("$B/obj/tb" +seed=$s +cycles=$C 2>&1 | grep -aE "^PASS|Fatal|Error|ifu_v2b:" | head -2)
  echo "$r" | grep -q "^PASS" && echo "$r" || { echo "FAIL seed $s: $r"; fail=1; }
done
exit $fail
