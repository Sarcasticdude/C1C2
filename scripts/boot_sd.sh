#!/bin/bash
# boot_sd.sh [bitstream] [log_dir] -- program the SD-boot bitstream and capture the console.
#
#   BOARD=axku5 (default) | nexys      which board / cable / console to use
#   WAIT_LOGIN=1   AXKU5: follow the boot and report milestones until "login:" (or a fault)
#   LOGIN=1        AXKU5: also log in as root (implies WAIT_LOGIN)
#   STRESS=1       AXKU5: after login run 3x RSA-2048 ssh-keygen (implies LOGIN) -- the
#                  workload that exposed the lsu_ql ghost-store freeze (LSU_QL_TRAPSAFE)
#   TTY=/dev/...   override the console device
#
# UART capture starts FIRST: stage 0 runs the instant the FPGA configures, so programming
# before the capture is listening loses the first progress output.
#
# AXKU5 notes (2026-10-07):
#   * console = CP2102N, resolved by its /dev/serial/by-id path (ttyUSB1 is the JTAG cable).
#   * the capture is timestamped (scripts/tscap.py) so "slow" and "hung" can be told apart:
#     SSH host-key generation on first boot is SILENT for 14-66 min on good boots.
#   * NEVER judge a hang with an OpenOCD halt/resume: on this core it can wedge a running
#     core by itself. Use an AXKU5_ILA bitstream, or just wait.
#   * console input is polled (hvc0) and drops bytes from fast bursts: type 1 byte / 250 ms.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
[ "$(basename "$HERE")" = scripts ] && ROOT=$(dirname "$HERE") || ROOT=$HERE
SCRIPTS=$ROOT/scripts
BOARD=${BOARD:-axku5}
[ "${STRESS:-0}" = 1 ] && LOGIN=1
[ "${LOGIN:-0}" = 1 ] && WAIT_LOGIN=1

# A `screen` on the console holds it even when DETACHED, and fuser cannot see it (screen is
# setgid, so its /proc fds are unreadable): the capture then dies with "Device or resource
# busy" (hit twice on 2026-10-07). Quit every screen session whose command names the console.
release_screen() {
    local real p
    real=$(readlink -f "$1")
    for p in $(ps -eo pid=,args= | awk -v a="$1" -v b="$real" \
                 '$2 == "SCREEN" && (index($0, a) || index($0, b)) {print $1}'); do
        echo "releasing console: quitting screen session $p"
        screen -S "$p" -X quit 2>/dev/null || kill "$p" 2>/dev/null
    done
}

case "$BOARD" in
# ----------------------------------------------------------------------------------------
nexys)
BIT=${1:-$ROOT/src/out_bootrom/soc_top_synth_wrapper_y2.bit}
# RESOLVE the console tty, never default to one. The FT2232H exposes channel A
# (JTAG) on USB interface :1.0 and channel B (console) on :1.1, and the numbering
# moves across re-enumerations. On 2026-10-01 the console was ttyUSB1 and
# /dev/ttyUSB0 DID NOT EXIST, so the hardcoded default captured nothing -- and
# because stty/cat errors went to /dev/null, every run produced a silent 0-byte
# uart.log that was read as "the UART is dead". It was the capture that was dead.
if [ -z "${TTY:-}" ]; then
    for i in /sys/bus/usb/devices/*:1.1; do
        t=$(ls "$i" 2>/dev/null | grep -o 'ttyUSB[0-9]*' | head -1)
        [ -n "$t" ] && TTY=/dev/$t && break
    done
fi
[ -n "${TTY:-}" ] && [ -c "$TTY" ] || { echo "cannot resolve the console tty (USB iface :1.1)"; exit 1; }
OUT=${2:-$ROOT/sdboot_$(date +%Y%m%d_%H%M%S)}
mkdir -p "$OUT"

[ -s "$BIT" ] || { echo "no bitstream: $BIT"; exit 1; }
echo "bitstream: $BIT  (md5 $(md5sum "$BIT" | cut -c1-32))"
echo "console:   $TTY @ 57600 8N1"
echo "logs:      $OUT"

# free the console, then configure it
release_screen "$TTY"
for p in $(fuser "$TTY" 2>/dev/null); do kill "$p" 2>/dev/null; done
pkill -9 -x openocd 2>/dev/null
sleep 1
stty -F "$TTY" 57600 cs8 -cstopb -parenb -echo -icanon -ixon -crtscts min 1 time 0 \
    || { echo "stty failed on $TTY"; exit 1; }

echo "[1/2] starting console capture"
nohup cat "$TTY" > "$OUT/uart.log" 2>"$OUT/cat.err" &
CAT=$!
sleep 1
kill -0 "$CAT" 2>/dev/null || { echo "capture died immediately:"; cat "$OUT/cat.err"; exit 1; }

echo "[2/2] programming FPGA (stage 0 starts immediately after)"
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
vivado -mode batch -nojournal -nolog -notrace \
       -source /home/ali/yocto-riscv/concordia-boot/program_fpga_board2.tcl \
       -tclargs "$BIT" > "$OUT/program.log" 2>&1
grep -aE "bitstream load complete|^ERROR" "$OUT/program.log" | tail -2

echo "capture pid $CAT -- console is live at $OUT/uart.log"
exit 0
;;
# ----------------------------------------------------------------------------------------
axku5) ;;
*) echo "unknown BOARD=$BOARD (axku5 | nexys)"; exit 1 ;;
esac

# ---------------------------------- Alinx AXKU5 ------------------------------------------
# Default bitstream: the production build (wrap_axku5.tcl -> src/out_axku5: LSU queues,
# forwarding, queued AMOs). No silent fallback to an older (queueless) build.
BIT=${1:-$ROOT/src/out_axku5/soc_top_synth_wrapper_y2.bit}
[ -s "$BIT" ] || { echo "no bitstream: $BIT (build it with scripts/build_axku5.sh, or pass a .bit)"; exit 1; }
BIT=$(readlink -f "$BIT")
if [ -z "${TTY:-}" ]; then
    TTY=$(ls /dev/serial/by-id/usb-Silicon_Labs_CP2102N_USB_to_UART_Bridge_Controller_* 2>/dev/null | head -1)
fi
[ -n "${TTY:-}" ] && [ -c "$TTY" ] || { echo "cannot find the AXKU5 console (CP2102N by-id)"; exit 1; }
OUT=${2:-$ROOT/sdboot_axku5_$(date +%Y%m%d_%H%M%S)}
mkdir -p "$OUT"; OUT=$(readlink -f "$OUT"); LOG=$OUT/console.log
echo "board:     AXKU5 (xcku5p, cable 210512180081)"
echo "bitstream: $BIT  (md5 $(md5sum "$BIT" | cut -c1-32))"
echo "console:   $TTY -> $(readlink -f "$TTY") @ 57600 8N1"
echo "logs:      $OUT  (console.log is timestamped)"

# free the console and the JTAG cable
release_screen "$TTY"
for p in $(fuser "$TTY" 2>/dev/null); do kill "$p" 2>/dev/null; done
pkill -9 -x openocd 2>/dev/null
sleep 1

echo "[1/2] starting console capture"
nohup python3 "$SCRIPTS/tscap.py" "$LOG" 57600 > "$OUT/tscap.err" 2>&1 &
CAP=$!
sleep 2
kill -0 "$CAP" 2>/dev/null || { echo "capture died immediately:"; cat "$OUT/tscap.err"; exit 1; }

echo "[2/2] programming FPGA over JTAG (stage 0 starts immediately after)"
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
vivado -mode batch -nojournal -nolog -notrace -source "$SCRIPTS/program_axku5.tcl" \
       -tclargs "$BIT" > "$OUT/program.log" 2>&1
grep -aE "^PROGRAM_(OK|FAIL)|^ERROR" "$OUT/program.log" | tail -2
grep -q "^PROGRAM_OK" "$OUT/program.log" || { echo "programming failed, see $OUT/program.log"; exit 1; }
echo "capture pid $CAP -- console is live at $LOG"
[ "${WAIT_LOGIN:-0}" = 1 ] || exit 0

# ---- follow the boot: milestones, fault detection, silence notes (no JTAG) ----
slowtype() {   # the console is hvc0 (polled): one byte per 250 ms, then CR
    local s=$1 i; exec 3>"$TTY"
    for ((i=0; i<${#s}; i++)); do printf '%s' "${s:$i:1}" >&3; sleep 0.25; done
    printf '\r' >&3; exec 3>&-
}
ts_of() { sed -nE 's/^[0-9:]+ \+ *([0-9.]+)s \|.*/\1/p'; }
idle_min() { local l n; l=$(grep -v "== idle" "$LOG" | tail -1 | ts_of); n=$(tail -1 "$LOG" | ts_of)
             awk -v t="${l:-0}" -v n="${n:-0}" 'BEGIN{printf "%d", (n-t)/60}'; }
FAULT="Kernel panic|Oops|Unable to handle|segfault|BUG:|rcu_sched.*stall"
wait_milestones() {   # wait_milestones <final-regex> <limit_min> <label|regex>...
    local final=$1 limit=$2; shift 2; local seen="" note=0
    while true; do
        for m in "$@"; do
            local label=${m%%|*} re=${m#*|}
            case " $seen " in *" $label "*) continue;; esac
            local line; line=$(grep -aE "$re" "$LOG" | head -1)
            [ -n "$line" ] && { echo "  $(echo "$line" | cut -d'|' -f1) $label"; seen="$seen $label"; }
        done
        grep -qaE "$final" "$LOG" && return 0
        grep -qaE "$FAULT" "$LOG" && { echo "  FAULT: $(grep -aE "$FAULT" "$LOG" | head -1 | cut -c1-120)"; return 1; }
        local im; im=$(idle_min)
        if [ "$im" -ge "$limit" ]; then echo "  console silent ${im} min (limit $limit) -- giving up waiting; capture keeps running"; return 2; fi
        if [ "$im" -ge 10 ] && [ $((im / 10)) -gt $note ]; then
            note=$((im / 10)); echo "  ... console silent ${im} min (RSA host-key generation takes 14-66 min on good boots)"
        fi
        sleep 10
    done
}
echo "following the boot (Ctrl-C stops following; the capture keeps running):"
wait_milestones "login:" "${LOGIN_LIMIT_MIN:-120}" \
    "stage1|=== Concordia-2 stage 1 ===" "OpenSBI|^.*\| OpenSBI v" "kernel|Kernel command line" \
    "init|INIT: version|Run /sbin/init" "sshd-rsa|generating ssh RSA host key" \
    "sshd-ecdsa|generating ssh ECDSA host key" "login|login:"
rc=$?; [ $rc -eq 0 ] || exit $rc
echo "BOOT OK: reached login"
[ "${LOGIN:-0}" = 1 ] || exit 0

sleep 3; slowtype ""; sleep 3; slowtype root; sleep 10
grep -qaE "root@[a-z0-9-]+:~#" "$LOG" && echo "logged in as root" || echo "WARNING: no root prompt seen yet"
[ "${STRESS:-0}" = 1 ] || exit 0

echo "running RSA-2048 x3 stress (each key takes ~2-25 min at 10 MHz)"
# markers are split ("" / $i) because the console echoes what is typed
slowtype 'for i in 1 2 3; do ssh-keygen -q -t rsa -b 2048 -N "" -f /tmp/k$i && echo KEYGEN_OK_$i; done; echo STRESS_""DONE'
wait_milestones "\| STRESS_DONE\s*$" "${STRESS_LIMIT_MIN:-90}" \
    "key1|\| KEYGEN_OK_1" "key2|\| KEYGEN_OK_2" "key3|\| KEYGEN_OK_3"
rc=$?; [ $rc -eq 0 ] && echo "STRESS OK: $(grep -acE '\| KEYGEN_OK_[0-9]\s*$' "$LOG")/3 keys"
exit $rc
