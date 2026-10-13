#!/usr/bin/env bash
# Out-of-context timing of the fetch front end (FETCH_V2_SPEC.md 4.5): 150 and 100 MHz, variants a and b,
# run sequentially. Outputs: $OUTROOT/<MHz>_<variant>/ (summary.txt, timing/util/logic-level reports, dcp).
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
VIVADO=${VIVADO:-$HOME/Xilinx/2025.2/Vivado/bin/vivado}
OUTROOT=${OUTROOT:-$HOME/ChipXPRT/concordia-runs/fetch_ooc}
RUNS=${RUNS:-"6.667:a 6.667:b 10.0:a 10.0:b"}
mkdir -p "$OUTROOT"
for r in $RUNS; do
    per=${r%%:*}; var=${r##*:}
    mhz=$(awk -v p="$per" 'BEGIN{printf "%d", 1000/p + 0.5}')
    out="$OUTROOT/${mhz}MHz_${var}"; mkdir -p "$out"
    echo "== $mhz MHz variant $var -> $out"
    (cd "$out" && "$VIVADO" -mode batch -nojournal -log "$out/vivado.log" \
        -source "$HERE/fetch_ooc.tcl" -tclargs "$per" "$var" "$out" > /dev/null)
    grep -q FETCH_OOC_DONE "$out/vivado.log" || { echo "run failed: $out/vivado.log"; exit 1; }
    head -3 "$out/summary.txt"
done
