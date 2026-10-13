#!/bin/bash
# Build the directed tests (tests/**/*.S) with the same flags and linker script as the generated ones.
#   tests/build.sh <outdir>    -> <outdir>/<name>.elf  (one per .S; non-zero exit if any fails)
set -uo pipefail
. "$(dirname "$0")/../env.sh"
mkdir -p "${1:?outdir}"; OUT=$(readlink -f "$1"); RT=$VERIF/third_party/riscv-tests; rc=0
for s in $(find "$VERIF/tests" -name '*.S' | sort); do
  n=$(basename "${s%.S}")
  ${CROSS}gcc -march=$MARCH -mabi=$MABI -static -nostdlib -nostartfiles -T"$RT/env/p/link.ld" "$s" -o "$OUT/$n.elf" \
    2> "$OUT/$n.cc.log" && echo "built $OUT/$n.elf" || { echo "CC-FAIL $n ($(head -1 "$OUT/$n.cc.log"))"; rc=1; }
done
exit $rc
