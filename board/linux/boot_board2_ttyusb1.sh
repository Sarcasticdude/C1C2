#!/bin/bash
# Frozen orchestrator for a SINGLE-board setup (only 210292BFA3E3 attached).
# Mirrors cvw_boot_board2.sh exactly, except the console is /dev/ttyUSB1 (FT2232H channel B)
# instead of the two-board /dev/ttyUSB2. Written as a separate file so no live script is edited.
#   program bit -> UART capture ttyUSB1@57600 -> chunked load img/ -> resume -> keep capturing
set -uo pipefail
ROOT=/home/ali/yocto-riscv/concordia-boot
OPENOCD=/usr/local/bin/openocd
GDB=/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb
BIT="${1:?pass the bitstream path as arg 1}"
TTY=${TTY:-/dev/ttyUSB1}
STAMP=$(date +%Y%m%d_%H%M%S)
UART=$ROOT/RUN_${STAMP}.uart.log
OCD_LOG=$ROOT/RUN_${STAMP}.ocd.log
LOADLOG=$ROOT/RUN_${STAMP}.load.log
. /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh 2>/dev/null || true

echo "UART=$UART"; echo "LOAD=$LOADLOG"

# exact-name kills only: never `pkill -f <word>` (it self-matches this script)
reap(){ pkill -9 -x openocd 2>/dev/null; pkill -9 -x hw_server 2>/dev/null; sleep 3; }

echo "=== [$(date +%H:%M:%S)] STAGE1: program $(md5sum "$BIT"|cut -c1-12) on 210292BFA3E3 ==="
reap
timeout 280 vivado -mode batch -nojournal -nolog -notrace \
  -source $ROOT/program_fpga_board2.tcl -tclargs "$BIT" 2>&1 \
  | grep -iE 'selected 100T|End of startup|bitstream load complete|ERROR' | head -6
pkill -9 -x hw_server 2>/dev/null; sleep 4

echo "=== [$(date +%H:%M:%S)] STAGE2: UART capture $TTY@57600 ==="
stty -F "$TTY" 57600 cs8 -cstopb -parenb raw -echo 2>/dev/null || true
: > "$UART"
nohup cat "$TTY" >> "$UART" 2>&1 &
CATPID=$!
echo "  uart reader pid=$CATPID"
sleep 1

echo "=== [$(date +%H:%M:%S)] STAGE3: chunked load of img/ (fw_jump + Image + dtb) ==="
NCHUNK=${NCHUNK:-16} bash $ROOT/chunked_load_board2.sh 2>&1 | tail -30

echo "=== [$(date +%H:%M:%S)] STAGE4: resume (pc=0x80000000 a0=0 a1=0x87F00000) ==="
pkill -9 -x openocd 2>/dev/null; sleep 2
nohup $OPENOCD -f $ROOT/cfg/onboard_ftdi_board2.cfg -f $ROOT/cfg/debug_bscan.cfg > "$OCD_LOG" 2>&1 &
for i in $(seq 1 25); do grep -qa "Listening on port 3334" "$OCD_LOG" && break; sleep 1; done
grep -qa "Listening on port 3334" "$OCD_LOG" || { echo "FATAL: openocd down for resume"; exit 5; }
cat > /tmp/b2_resume_ttyusb1.gdb <<'GDB'
set pagination off
set confirm off
set arch riscv:rv64
target extended-remote :3334
monitor halt
monitor riscv set_ebreakm off
monitor riscv set_ebreaks off
monitor reg pc 0x80000000
monitor reg a0 0
monitor reg a1 0x87F00000
monitor reg pc
monitor reg a1
monitor resume
detach
quit
GDB
$GDB -batch -x /tmp/b2_resume_ttyusb1.gdb 2>&1 | tail -12 | tee -a "$LOADLOG"
echo "[$(date +%H:%M:%S)] resumed rc=$?"
pkill -9 -x openocd 2>/dev/null; sleep 2
echo "=== [$(date +%H:%M:%S)] RESUMED. core running, JTAG freed. UART -> $UART ==="
sleep 45
echo "=== UART after 45 s ($(wc -c < "$UART") bytes) ==="
cat "$UART"
