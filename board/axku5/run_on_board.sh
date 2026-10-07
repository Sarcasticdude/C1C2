#!/bin/bash
# Program a bitstream into the AXKU5 over JTAG and capture the console UART.
#   [LTX=<probes.ltx>] run_on_board.sh <bitstream> [seconds=6] [baud=115200] [send-string]
# Console is the CP2102N, resolved by its by-id path (NOT a ttyUSB number:
# on this host ttyUSB1 is the FT232H JTAG cable).
set -u
BIT=$(readlink -f "${1:?usage: run_on_board.sh <bitstream> [secs] [baud] [send]}")
SECS=${2:-6}
BAUD=${3:-115200}
SEND=${4:-}
HERE=$(cd "$(dirname "$0")" && pwd)
TTY=$(ls /dev/serial/by-id/usb-Silicon_Labs_CP2102N_USB_to_UART_Bridge_Controller_* 2>/dev/null | head -1)
[ -n "$TTY" ] || { echo "RUN_FAIL: CP2102N console not found"; exit 1; }
LOG=$HERE/runs/$(date +%Y%m%d_%H%M%S); mkdir -p "$LOG"
echo "bit=$BIT md5=$(md5sum "$BIT" | cut -c1-8) tty=$TTY -> $(readlink -f "$TTY") baud=$BAUD log=$LOG"

stty -F "$TTY" "$BAUD" raw -echo -ixon min 1 time 0 2>"$LOG/stty.err" || { cat "$LOG/stty.err"; exit 1; }
cat "$TTY" > "$LOG/uart.bin" 2>"$LOG/cat.err" &
CAT=$!
sleep 0.5
kill -0 $CAT 2>/dev/null || { echo "RUN_FAIL: uart capture died"; cat "$LOG/cat.err"; exit 1; }

/opt/Xilinx/2018.2/VIV/Vivado/2018.2/bin/vivado -mode batch -nojournal -nolog \
    -source "$HERE/program_axku5.tcl" -tclargs "$BIT" ${LTX:+"$(readlink -f "$LTX")"} > "$LOG/program.log" 2>&1
grep -E "^(PROGRAM_|MIG |CAL_|ERROR)" "$LOG/program.log"

sleep "$SECS"
if [ -n "$SEND" ]; then
    printf '%s\r' "$SEND" > "$TTY"
    sleep 2
fi
kill $CAT 2>/dev/null; wait $CAT 2>/dev/null
echo "uart bytes: $(stat -c %s "$LOG/uart.bin")"
echo "----- uart -----"
cat -v "$LOG/uart.bin" | tail -40
