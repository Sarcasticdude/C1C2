#!/bin/bash
# Program the VC707 and show its console (115200 baud) for a while.
#   board/vc707/prog.sh <bitstream> [seconds of console, default 20]
#   VIVADO=<path>   UART=<device, default the CP2103 by id>   LOG=<file, default ./vc707_uart.log>
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
BIT=$(readlink -f "$1"); SECS=${2:-20}
VIVADO=${VIVADO:-/opt/Xilinx/2018.2/VIV/Vivado/2018.2/bin/vivado}
UART=${UART:-/dev/serial/by-id/usb-Silicon_Labs_CP2103_USB_to_UART_Bridge_Controller_0001-if00-port0}
LOG=${LOG:-$PWD/vc707_uart.log}
stty -F "$UART" 115200 raw -echo -crtscts
( timeout $((SECS + 90)) cat "$UART" > "$LOG" ) &
T=$(mktemp -d -p "$(dirname "$LOG")")
( cd "$T" && "$VIVADO" -mode batch -nojournal -nolog -source "$HERE/prog.tcl" -tclargs "$BIT" 2>&1 | grep -E 'PROGRAMMED|ERROR' )
rm -rf "$T"
pkill -u "$(id -u)" -x hw_server 2>/dev/null || true
sleep "$SECS"
pkill -u "$(id -u)" -f "cat $UART" 2>/dev/null || true
echo "--- console ($LOG) ---"
tr -d '\r' < "$LOG" | cat -v | tail -n 60
