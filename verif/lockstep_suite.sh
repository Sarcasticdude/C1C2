#!/bin/bash
# Lock-step a set of ELFs in parallel.   lockstep_suite.sh <outdir> <elf>...
# -> <outdir>/summary.txt: "<name> PASS|FAIL|INCOMPLETE|UNUSABLE <detail>"
set -uo pipefail
. "$(dirname "$0")/env.sh"
mkdir -p "${1:?outdir}"; OUT=$(readlink -f "$1"); shift
one() { e=$1; n=$(basename "${e%.elf}")
  r=$("$VERIF/lockstep.sh" "$e" "$OUT/runs/$n" 2>/dev/null | tail -1)
  echo "$n ${r%%:*} ${r#*: }"; }
export -f one; export OUT VERIF
printf '%s\n' "$@" | xargs -P "$JOBS" -I{} bash -c 'one {}' | sort > "$OUT/summary.txt"
awk '{print $2}' "$OUT/summary.txt" | sort | uniq -c | tr '\n' ' '; echo "($(wc -l < "$OUT/summary.txt") programs)"
