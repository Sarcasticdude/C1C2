#!/bin/bash
# boot_sd.sh -- program the SD-boot bitstream and capture the console.
# UART capture starts FIRST: stage 0 runs the instant the FPGA configures, so
# programming before the capture is listening loses the first progress output.
set -u
ROOT=/home/ali/yocto_ACT/Concordia-2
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
