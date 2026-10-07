#!/bin/bash
# boot_test.sh <bitstream> <runs> [tag]
# Repeated SD-boot test on the AXKU5. Per run: timestamped console capture (tscap.py),
# program over JTAG, wait for "login:", log in as root, run an RSA key-generation stress
# (the workload that exposed the lsu_ql ghost-transaction freeze), and record PASS/FAIL.
# FAIL = kernel fault text, or console silence (2 h before login, 90 min in the stress).
set -u
BIT=$(readlink -f "$1"); RUNS=${2:-3}; TAG=${3:-test}
HERE=$(cd "$(dirname "$0")" && pwd)
TTY=$(ls /dev/serial/by-id/usb-Silicon_Labs_CP2102N_USB_to_UART_Bridge_Controller_* | head -1)
SUM=$HERE/runs/boot_test_${TAG}_$(date +%Y%m%d_%H%M%S).summary
echo "bit=$BIT md5=$(md5sum "$BIT" | cut -c1-8) runs=$RUNS" | tee "$SUM"

ts_of() { sed -nE 's/^[0-9:]+ \+ *([0-9.]+)s \|.*/\1/p'; }   # "+  123.4s |" -> 123.4
idle_s() { local l n; l=$(grep -v "== idle" "$1" | tail -1 | ts_of); n=$(tail -1 "$1" | ts_of); \
           awk -v t="${l:-0}" -v n="${n:-0}" 'BEGIN{printf "%d", n-t}'; }
wait_for() {  # wait_for <log> <regex> <silence_limit_s> -> 0 found, 1 fault, 2 silence
    local log=$1 re=$2 lim=$3
    while true; do
        grep -qaE "$re" "$log" && return 0
        grep -qaE "Kernel panic|Oops|Unable to handle|segfault|BUG:|rcu_sched.*stall" "$log" && return 1
        # Silence alone: RSA host-key generation was silent for 14-66 min on GOOD boots, and a
        # JTAG halt/resume is INVASIVE on this core (core_dbg_fsm resumes at cinst_pc /
        # next_pc_if1 with the pipeline partly cleared), so no JTAG probing here. Use long limits;
        # for a definitive freeze verdict run an AXKU5_ILA bitstream (ila_freeze trigger).
        [ "$(idle_s "$log")" -ge "$lim" ] 2>/dev/null && return 2
        sleep 10
    done
}

for r in $(seq 1 "$RUNS"); do
    D=$HERE/runs/${TAG}_run${r}_$(date +%Y%m%d_%H%M%S); mkdir -p "$D"
    for p in $(fuser "$TTY" 2>/dev/null); do kill "$p" 2>/dev/null; done; sleep 1
    python3 "$HERE/tscap.py" "$D/console.log" 57600 > "$D/tscap.err" 2>&1 &
    CAP=$!; sleep 2
    /opt/Xilinx/2018.2/VIV/Vivado/2018.2/bin/vivado -mode batch -nojournal -nolog \
        -source "$HERE/program_axku5.tcl" -tclargs "$BIT" > "$D/program.log" 2>&1
    T0=$(date +%s)
    res=PASS; why=""
    wait_for "$D/console.log" "login:" 7200; rc=$?
    if [ $rc -ne 0 ]; then res=FAIL; why=$([ $rc -eq 1 ] && echo fault || echo "silent 2h before login"); fi
    TLOGIN=$(( $(date +%s) - T0 ))
    if [ $res = PASS ]; then
        # The console is hvc0 (polled SBI getchar): a fast write burst loses bytes, so type
        # one byte per 250 ms (slowtype.sh). The console echoes what we type, so the markers
        # are split ("" / $i) and only the command OUTPUT matches the patterns below.
        sleep 3; "$HERE/slowtype.sh" ""; sleep 3; "$HERE/slowtype.sh" root; sleep 10
        "$HERE/slowtype.sh" 'for i in 1 2 3; do ssh-keygen -q -t rsa -b 2048 -N "" -f /tmp/k$i && echo KEYGEN_OK_$i; done; echo STRESS_""DONE'
        wait_for "$D/console.log" "\| STRESS_DONE\s*$" 5400; rc=$?
        if [ $rc -ne 0 ]; then res=FAIL; why=$([ $rc -eq 1 ] && echo "fault in stress" || echo "silent 90min in stress"); fi
        nk=$(grep -acE "\| KEYGEN_OK_[0-9]\s*$" "$D/console.log")
    else nk=0; fi
    kill $CAP 2>/dev/null; wait $CAP 2>/dev/null
    line="run$r $res ${why:+($why) }login_after=${TLOGIN}s keygen_ok=$nk log=$D/console.log"
    echo "$line" | tee -a "$SUM"
done
echo "PASSES=$(grep -c ' PASS ' "$SUM")/$RUNS" | tee -a "$SUM"
