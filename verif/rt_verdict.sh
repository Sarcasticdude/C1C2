#!/bin/bash
# riscv-tests verdict for one finished run.   rt_verdict.sh <sim.log> <simulator exit status>
# PASS: clean end (judge_sim.sh) and gp=1, a7=93 (RVTEST_PASS); PASS-STOP: clean end at the test's own
# ecall (gp=1, a7=0: scall tests); otherwise FAIL / the judge's word.
L=$1; RC=${2:-0}; D=$(dirname "$0")
end=$("$D/judge_sim.sh" "$L" "$RC")
gp=$(grep -a "reg_file\[03\] =" "$L" | tail -1 | awk '{print $3}')
a7=$(grep -a "reg_file\[17\] =" "$L" | tail -1 | awk '{print $3}')
if [ "$end" != CLEAN ]; then echo "$end"
elif [ -z "$gp" ]; then echo NOREGS
elif [ "$((gp))" = 1 ] && [ "$((a7))" = 93 ]; then echo PASS
elif [ "$((gp))" = 1 ] && [ "$((a7))" = 0 ]; then echo PASS-STOP
else echo "FAIL gp=$gp a7=$a7"; fi
