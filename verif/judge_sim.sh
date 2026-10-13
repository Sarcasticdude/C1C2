#!/bin/bash
# Judge how an RTL simulation ended (shared by every runner).   judge_sim.sh <sim.log> <exit status>
# Prints one word: CLEAN (test ECALL reached MEM, the trap fired, no warning/assertion/error),
# TIMEOUT, DRAIN (ECALL seen but the trap did not fire), ASSERT, ERROR (simulator exit != 0 or
# %Error), NOEND (no end-of-test report at all).
L=$1; RC=${2:-0}
if grep -aqE "Assertion failed|%Error|\[ASSERT|ASSERTION" "$L"; then echo ASSERT; exit; fi
if [ "$RC" != 0 ]; then echo ERROR; exit; fi
if grep -aq "Simulation timeout reached without ECALL" "$L"; then echo TIMEOUT; exit; fi
if grep -aq "drain cap hit without trap" "$L"; then echo DRAIN; exit; fi
if grep -aq "\[TB_MIG\] WARNING" "$L"; then echo ERROR; exit; fi
if grep -aq "Test ECALL detected" "$L" && grep -aq "ECALL trap fired" "$L"; then echo CLEAN; exit; fi
echo NOEND
