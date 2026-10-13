#!/bin/bash
# riscv-tests (rv64ui/um/ua/uc/si/mi, physical "-p" environment): build, run, judge.
#   riscv_tests.sh <outdir> [perf|trace]
# Verdict: the run must end CLEAN (judge_sim.sh: ECALL reached MEM, its trap fired, no warning,
# assertion or simulator error); then the TB's x0..x31 dump decides. A riscv-tests pass is
# gp(x3)=1 at the final "li a7,93; ecall"; scall tests stop at their own ecall (a7=0): reported as
# PASS-STOP (the trap path is not checked by this TB). Summary: <outdir>/summary.txt
set -uo pipefail
. "$(dirname "$0")/env.sh"
mkdir -p "${1:?outdir}"; OUT=$(readlink -f "$1"); VAR=${2:-perf}
RT=$VERIF/third_party/riscv-tests; B=$OUT/build; mkdir -p "$B"
tests=()
for s in rv64ui rv64um rv64ua rv64uc rv64si rv64mi; do
  for t in $(sed -n "/^${s}_sc_tests/,/^\s*$/p" "$RT/isa/$s/Makefrag" | tr -d '\\' | tr ' \t' '\n\n' | grep -v "_sc_tests\|=" | grep .); do
    tests+=("$s-p-$t")
    src=$RT/isa/$s/$t.S; elf=$B/$s-p-$t.elf
    [ -f "$elf" ] && [ "$elf" -nt "$src" ] && continue
    ${CROSS}gcc -march=$MARCH -mabi=$MABI -static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles \
      -DXLEN=64 -I"$RT/env/p" -I"$RT/isa/macros/scalar" -T"$RT/env/p/link.ld" "$src" -o "$elf" 2>"$B/$s-p-$t.cc.log" \
      && ${CROSS}objcopy -O binary "$elf" "${elf%.elf}.bin" || rm -f "$elf"
  done
done
run() { t=$1
  if [ ! -f "$B/$t.bin" ]; then echo "$t NOT-BUILT"; return; fi
  "$VERIF/run_one.sh" "$B/$t.bin" "$OUT/runs/$t" "$VAR" >/dev/null 2>&1; rc=$?
  echo "$t $("$VERIF/rt_verdict.sh" "$OUT/runs/$t/sim.log" $rc)"
}
export -f run; export B OUT VAR VERIF
printf '%s\n' "${tests[@]}" | xargs -P "$JOBS" -I{} bash -c 'run {}' | sort > "$OUT/summary.txt"
awk '{print $2}' "$OUT/summary.txt" | sort | uniq -c | tr '\n' ' '; echo "($(wc -l < "$OUT/summary.txt") tests)"
