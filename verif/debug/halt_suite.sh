#!/bin/bash
# Debug halt/resume stress in Spike lock-step: each ELF runs on the halt-injection model with several
# seeds and halt densities.   halt_suite.sh <objdir> <outdir> <seeds> <elf...>   (REPO= selects the tree)
set -uo pipefail
. "$(dirname "$0")/../env.sh"
OBJ=$1; OUT=$(mkdir -p "$2" && readlink -f "$2"); N=$3; shift 3
for e in "$@"; do for s in $(seq 1 "$N"); do
  for d in "20 300" "150 1500"; do set -- $d
    n=$(basename "${e%.*}")_s${s}_$1
    while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do sleep 1; done
    ( r=$(SIM_TRACE=$OBJ SIM_PLUSARGS="+halt_seed=$s +halt_min=$1 +halt_max=$2 +halt_start=5000" \
          "$VERIF/lockstep.sh" "$e" "$OUT/$n" 2>&1 | tail -1)
      h=$(grep -a "\[HALT\] total" "$OUT/$n/sim.log" 2>/dev/null | grep -o "[0-9]*")
      echo "$n $r (halts: ${h:-?})" >> "$OUT/summary.txt" ) &
  done; done; done; wait
sort "$OUT/summary.txt" -o "$OUT/summary.txt"
awk '{print $2}' "$OUT/summary.txt" | sed 's/:.*//' | sort | uniq -c
