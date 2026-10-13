#!/bin/bash
# Run one flat image (loaded at 0x80000000) in the RTL simulation, in its own directory.
#   run_one.sh <image.bin> <rundir> [perf|trace] [extra plusargs...]
# rundir gets sim.log (and cosim_trace.log for the trace model). Exit status of the simulator.
set -uo pipefail
. "$(dirname "$0")/env.sh"
IMG=$(readlink -f "$1"); RUN=$2; VAR=${3:-perf}; shift 3 2>/dev/null || shift $#
case $VAR in perf) OBJ=$SIM_PERF;; trace) OBJ=$SIM_TRACE;; *) echo "variant?"; exit 2;; esac
mkdir -p "$RUN"; cd "$RUN"
exec "$SIM_BUILD/$OBJ/Vtb_mig_top" +act_bin="$IMG" +sim_timeout=${SIM_TIMEOUT:-20000000} "$@" > sim.log 2>&1
