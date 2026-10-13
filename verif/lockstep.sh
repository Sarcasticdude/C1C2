#!/bin/bash
# Lock-step an ELF: trace-model RTL simulation + Spike, then cosim.py.
#   lockstep.sh <elf> <rundir>      -> <rundir>/cosim.txt, exit status of cosim.py
set -uo pipefail
. "$(dirname "$0")/env.sh"
ELF=$(readlink -f "$1"); RUN=$2; mkdir -p "$RUN"; RUN=$(readlink -f "$RUN")
# a missing input must not look like a design failure (an empty image would run nops to the timeout)
[ -s "$ELF" ] || { echo "INPUT-MISSING: $1" | tee "$RUN/cosim.txt"; exit 4; }
BIN=$RUN/image.bin; ${CROSS}objcopy -O binary "$ELF" "$BIN" || { echo "INPUT-BAD: objcopy failed on $1" | tee "$RUN/cosim.txt"; exit 4; }
"$VERIF/run_one.sh" "$BIN" "$RUN" trace ${SIM_PLUSARGS:-}; rc=$?   # SIM_PLUSARGS: extra plusargs (e.g. debug/tb_halt_top)
end=$("$VERIF/judge_sim.sh" "$RUN/sim.log" $rc)
if [ "$end" != CLEAN ]; then echo "DUT-$end: simulation did not end cleanly" | tee "$RUN/cosim.txt"; exit 3; fi
timeout ${SPIKE_TIMEOUT:-300} "$SPIKE" --isa=$SPIKE_ISA $SPIKE_OPTS -m0x80000000:0x8000000 \
  --log-commits "$ELF" > "$RUN/spike.out" 2> "$RUN/spike.log"
python3 "$VERIF/cosim.py" "$RUN/cosim_trace.log" "$RUN/spike.log" > "$RUN/cosim.txt"; rc=$?
tail -1 "$RUN/cosim.txt"; exit $rc
