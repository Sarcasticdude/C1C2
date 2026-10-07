#!/bin/bash
# WARNING: halt/resume is INVASIVE on this core (core_dbg_fsm drops in-flight instructions);
# do NOT use this as a liveness check during a run you want to judge.
# jtag_alive.sh -> prints "ALIVE <delta>" (exit 0) if minstret advances over a 5 s free run,
# "FROZEN" (exit 1) if it does not (the lsu_ql-ghost / bus-hang signature), "ERR" (exit 2).
cd "$(dirname "$0")/openocd" || exit 2
out=$(timeout 60 /usr/local/bin/openocd -f axku5_ftdi.cfg -f debug_bscan_ku5p.cfg \
      -c "riscv set_command_timeout_sec 10" -c init -c halt -c "reg minstret" -c resume \
      -c "sleep 5000" -c halt -c "reg minstret" -c "reg pc" -c resume -c shutdown 2>&1)
v=($(echo "$out" | grep -oE "^minstret \(/64\): 0x[0-9a-f]+" | awk '{print $3}'))
pc=$(echo "$out" | grep -oE "^pc \(/64\): 0x[0-9a-f]+" | awk '{print $3}')
[ ${#v[@]} -eq 2 ] || { echo "ERR"; exit 2; }
d=$(( ${v[1]} - ${v[0]} ))
if [ $d -gt 0 ]; then echo "ALIVE $d pc=$pc"; exit 0; else echo "FROZEN pc=$pc"; exit 1; fi
