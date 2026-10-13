#!/bin/bash
# Harness self-test: every grader must reject bad results (negative controls) and accept a good one.
# Exit 0 only if all controls behave as expected.
set -uo pipefail
. "$(dirname "$0")/../env.sh"
OUT=$(mktemp -d); trap 'rm -rf $OUT' EXIT; bad=0
check() { [ "$2" = "$3" ] && echo "ok   $1: $2" || { echo "BAD  $1: got '$2', expected '$3'"; bad=1; }; }
RT=$VERIF/third_party/riscv-tests
for t in pass_then_hang wrong_result; do
  ${CROSS}gcc -march=$MARCH -mabi=$MABI -nostdlib -nostartfiles -T"$RT/env/p/link.ld" "$VERIF/selftest/$t.S" -o "$OUT/$t.elf"
  ${CROSS}objcopy -O binary "$OUT/$t.elf" "$OUT/$t.bin"
  SIM_TIMEOUT=200000 "$VERIF/run_one.sh" "$OUT/$t.bin" "$OUT/$t" perf; rc=$?
  v=$("$VERIF/rt_verdict.sh" "$OUT/$t/sim.log" $rc)
  case $t in pass_then_hang) check "$t" "$v" TIMEOUT;; wrong_result) check "$t" "${v%% *}" FAIL;; esac
done
# positive control
P=$VERIF/results/baseline/riscv_tests/build/rv64ui-p-add
"$VERIF/run_one.sh" "$P.bin" "$OUT/add" perf; check rv64ui-p-add "$("$VERIF/rt_verdict.sh" "$OUT/add/sim.log" $?)" PASS
# lock-step graders: good pair, corrupted value, corrupted PC, truncated reference, missing trace
"$VERIF/lockstep.sh" "$P.elf" "$OUT/ls" >/dev/null; check "lockstep good" "$?" 0
D=$OUT/ls/cosim_trace.log; S=$OUT/ls/spike.log
awk '/^CS 40 /{$7="00000000deadbeef"}1' "$D" > "$OUT/val.log"
python3 "$VERIF/cosim.py" "$OUT/val.log" "$S" >/dev/null; check "lockstep wrong value" "$?" 1
awk '/^CS 40 /{$3="0000000080000ffc"}1' "$D" > "$OUT/pc.log"
python3 "$VERIF/cosim.py" "$OUT/pc.log" "$S" >/dev/null; check "lockstep wrong pc" "$?" 1
head -c 4000 "$S" > "$OUT/short.log"
python3 "$VERIF/cosim.py" "$D" "$OUT/short.log" >/dev/null; check "lockstep truncated reference" "$?" 2
python3 "$VERIF/cosim.py" /dev/null "$S" >/dev/null; check "lockstep missing trace" "$?" 2
exit $bad
