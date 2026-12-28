#!/bin/bash
# Linux on the application core of a C1C2 VC707 bitstream, loaded over JTAG (no SD card needed).
# The secure core's firmware must have been built with C2_DEBUG=1: otherwise the application
# core's debug module is blocked in hardware and OpenOCD cannot halt it.
#   board/vc707/jtag_linux.sh [seconds of console after the start, default 150]
#   KERN=<kernel image>  FW=<OpenSBI fw_jump>  DTB=<device tree>     defaults: linux/ of this tree,
#        the 50 MHz / 512 MB / 115200 baud set
#   LOG=<console log, default ./vc707_linux.log>   WORK=<dir for logs, default .>
#   EXTRA="<file> ..."   files for the running system: put as a tar archive at 0x84800000, in the
#        DDR range the device tree keeps Linux out of (no-map). On the board:
#          dd if=/dev/mem bs=4096 skip=542720 count=<blocks, printed here> | tar x -C /tmp
# The core is halted wherever it is (its own SD boot may be running), the three images are written
# to DDR in pieces with gdb, then pc = 0x80000000, a0 = 0, a1 = 0x87F00000 and it runs.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); ROOT=$(cd "$HERE/../.." && pwd)
SECS=${1:-150}
OPENOCD=${OPENOCD:-/usr/local/bin/openocd}
GDB=${GDB:-/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb}
FW=${FW:-$ROOT/linux/fw_jump-50m-512m-115k.bin}
KERN=${KERN:-$ROOT/linux/Image-rvc-console.bin}
DTB=${DTB:-$ROOT/linux/my-soc-50m-512m-115k.dtb}
UART=${UART:-/dev/serial/by-id/usb-Silicon_Labs_CP2103_USB_to_UART_Bridge_Controller_0001-if00-port0}
WORK=${WORK:-$PWD}; LOG=${LOG:-$WORK/vc707_linux.log}
OCD_LOG=$WORK/openocd.log
NCHUNK=${NCHUNK:-16}
log() { echo "[$(date +%T)] $*"; }
pkill -u "$(id -u)" -x hw_server 2>/dev/null
kill_ocd() { pkill -u "$(id -u)" -f ftdi_vc707.cfg 2>/dev/null; sleep 1; }
start_ocd() {
  kill_ocd; : > "$OCD_LOG"
  (cd "$HERE/cfg" && nohup "$OPENOCD" -f ftdi_vc707.cfg -f debug_bscan_vc707.cfg >> "$OCD_LOG" 2>&1 &)
  for _ in $(seq 1 25); do grep -qa "Listening on port 3344" "$OCD_LOG" && return 0; sleep 1; done
  return 1
}
gdb_do() {     # commands on stdin
  { echo "set pagination off"; echo "set confirm off"; echo "set arch riscv:rv64"
    echo "target extended-remote :3344"; cat; echo "echo \\nGDB_OK\\n"; echo "quit"; } > "$WORK/cmd.gdb"
  timeout 900 "$GDB" -batch -x "$WORK/cmd.gdb" > "$WORK/gdb.log" 2>&1
  grep -qa GDB_OK "$WORK/gdb.log" && ! grep -qaiE 'Error|reset by peer|disconnected|Truncated|timed out|Cannot' "$WORK/gdb.log"
}
load() {       # file address
  local f=$1 a=$2 sz step c0=0 c1 try
  sz=$(stat -c%s "$f"); step=$(( (sz + NCHUNK - 1) / NCHUNK )); [ "$step" -lt 65536 ] && step=$sz
  log "$(basename "$f") ($sz bytes) -> $a"
  while [ $c0 -lt "$sz" ]; do
    c1=$((c0 + step)); [ $c1 -gt "$sz" ] && c1=$sz
    for try in 1 2 3 4; do
      printf 'monitor halt\nrestore %s binary %s %d %d\n' "$f" "$a" $c0 $c1 | gdb_do && break
      log "  piece at $c0 failed (try $try): $(grep -aiE 'Error|timed out|Cannot' "$WORK/gdb.log" | head -1)"
      [ $try = 4 ] && return 1
      start_ocd || return 1
    done
    c0=$c1
  done
}
start_ocd || { log "OpenOCD did not start, see $OCD_LOG"; tail -5 "$OCD_LOG"; exit 2; }
grep -a "Examined RISC-V core\|hart 0: XLEN" "$OCD_LOG" | head -2
T0=$(date +%s)
if [ -n "${EXTRA:-}" ]; then
  tar cf "$WORK/extra.tar" --transform 's|.*/||' $EXTRA
  load "$WORK/extra.tar" 0x84800000 || { log "load FAILED"; kill_ocd; exit 3; }
  log "extra files: dd if=/dev/mem bs=4096 skip=542720 count=$(( ($(stat -c%s "$WORK/extra.tar") + 4095) / 4096 )) | tar x -C /tmp"
fi
load "$FW" 0x80000000 && load "$DTB" 0x87F00000 && load "$KERN" 0x80200000 || { log "load FAILED"; kill_ocd; exit 3; }
log "loaded in $(( $(date +%s) - T0 )) s; starting"
stty -F "$UART" 115200 raw -echo -crtscts
( timeout $((SECS + 5)) cat "$UART" > "$LOG" ) &
# the core may have been halted anywhere (in a running kernel, say): enter OpenSBI as after reset,
# machine mode, no translation, interrupts off
printf 'monitor halt\nset $priv = 3\nset $satp = 0\nset $mie = 0\nset $mstatus = 0\nset $a0 = 0\nset $a1 = 0x87F00000\nset $pc = 0x80000000\nmonitor resume\n' | gdb_do \
  || { log "start FAILED"; cat "$WORK/gdb.log" | tail -5; }
kill_ocd
sleep "$SECS"
echo "--- console ($LOG) ---"
tr -d '\r' < "$LOG" | cat -v | tail -n 40
