#!/bin/bash
# Fetch-focused random programs (gen/fetchgen.py), lock-stepped against Spike.
#   fetchgen_suite.sh <outdir> [seeds per profile, default 4] [first seed, default 1] [profiles...]
set -uo pipefail
. "$(dirname "$0")/env.sh"
mkdir -p "${1:?outdir}"; OUT=$(readlink -f "$1"); N=${2:-4}; S0=${3:-1}; shift 3 2>/dev/null || shift $#
PROFILES=${*:-rvc0 rvc50 rvc90 rvc100 branchy straddle smc mixed}
RT=$VERIF/third_party/riscv-tests; G=$OUT/gen; mkdir -p "$G"; elfs=()
for p in $PROFILES; do for s in $(seq "$S0" $((S0 + N - 1))); do
  b=$G/${p}_s$s
  python3 "$VERIF/gen/fetchgen.py" --seed "$s" --profile "$p" -o "$b.S" || { echo "GEN-FAIL $b"; continue; }
  ${CROSS}gcc -march=$MARCH -mabi=$MABI -static -nostdlib -nostartfiles -T"$RT/env/p/link.ld" "$b.S" -o "$b.elf" 2> "$b.cc.log" \
    && elfs+=("$b.elf") || echo "CC-FAIL $b ($(head -1 "$b.cc.log"))"
done; done
echo "profiles: $PROFILES; seeds $S0..$((S0 + N - 1))" > "$OUT/seeds.txt"
"$VERIF/lockstep_suite.sh" "$OUT/lockstep" "${elfs[@]}"
