#!/bin/bash
# boot_xv6_lsuql.sh — program the xv6 bitstream on the Nexys A7-100T 210292BFA3E3, JTAG-load xv6.bin
# at 0x80000000, verify, resume at 0x80000000, capture the console (/dev/ttyUSB1 @ 57600).
# Based on HANDOVER_2026_09_08/scripts/boot_board2_ttyusb1.sh (Linux flow), adapted for xv6.
set -uo pipefail
H=/home/ali/HANDOVER_2026_09_08
OPENOCD=/usr/local/bin/openocd
GDB=/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb
BIT=${1:-/home/ali/yocto_ACT/Concordia-2/src/out_lsu_ql/soc_top_synth_wrapper_y2.bit}
IMG=${2:-/home/ali/yocto_ACT/Concordia-2/board/../../../act_runs/forkstress/s_p0.bin}
TTY=${TTY_OVERRIDE:-/dev/ttyUSB0}
OUT=/home/ali/yocto_ACT/Concordia-2/board/run_$(date +%Y%m%d_%H%M%S)
mkdir -p $OUT
UART=$OUT/uart.log; OCD_LOG=$OUT/ocd.log; LOG=$OUT/boot.log
exec > >(tee -a $LOG) 2>&1
. /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh 2>/dev/null || true
reap(){ pkill -9 -x openocd 2>/dev/null; pkill -9 -x hw_server 2>/dev/null; sleep 3; }
echo "OUT=$OUT"
echo "=== [$(date +%T)] STAGE1: program $(md5sum "$BIT"|cut -c1-12) on 210292BFA3E3 ==="
reap
timeout 280 vivado -mode batch -nojournal -nolog -notrace -source $H/scripts/program_fpga_board2.tcl -tclargs "$BIT" > $OUT/program.log 2>&1
echo "program rc=$?"; grep -iE 'selected 100T|End of startup|DONE property|bitstream load complete|ERROR' $OUT/program.log | head -8
pkill -9 -x hw_server 2>/dev/null; sleep 4

echo "=== [$(date +%T)] STAGE2: UART capture $TTY@57600 ==="
export TTY; for p in $(ps -eo pid,args | awk '$2=="cat" && $3==ENVIRON["TTY"] {print $1}'); do kill $p; done   # one reader only
stty -F "$TTY" 57600 cs8 -cstopb -parenb raw -echo || true
: > "$UART"; nohup cat "$TTY" >> "$UART" 2>&1 & echo $! > $OUT/uart.pid
sleep 1

echo "=== [$(date +%T)] STAGE3: openocd + load $(stat -c%s $IMG) B -> 0x80000000 ==="
nohup $OPENOCD -f $H/cfg/onboard_ftdi_board2.cfg -f $H/cfg/debug_bscan.cfg > "$OCD_LOG" 2>&1 &
for i in $(seq 1 30); do grep -qa "Listening on port 3334" "$OCD_LOG" && break; sleep 1; done
grep -qa "Listening on port 3334" "$OCD_LOG" || { echo "FATAL: openocd not up"; tail -20 $OCD_LOG; exit 5; }
grep -aiE "tap/device found|Examined|hart|Error" $OCD_LOG | head -8
SZ=$(stat -c%s $IMG); END=$(printf "0x%x" $((0x80000000 + SZ)))
cat > $OUT/load.gdb <<GDB
set pagination off
set confirm off
set arch riscv:rv64
target extended-remote :3334
monitor halt
monitor reg pc
restore $IMG binary 0x80000000
echo \\nLOAD_DONE\\n
dump binary memory $OUT/readback.bin 0x80000000 $END
echo \\nREADBACK_DONE\\n
monitor riscv set_ebreakm off
monitor riscv set_ebreaks off
monitor riscv set_ebreaku off
monitor reg pc 0x80000000
monitor reg pc
monitor resume
detach
quit
GDB
echo "[$(date +%T)] gdb load start"
timeout 1800 $GDB -batch -x $OUT/load.gdb > $OUT/gdb.log 2>&1; echo "[$(date +%T)] gdb rc=$?"
grep -aE "LOAD_DONE|READBACK_DONE|pc|Error|error|Cannot" $OUT/gdb.log | head -12
if cmp -s $IMG $OUT/readback.bin; then echo "VERIFY OK: read-back matches $IMG"; else echo "VERIFY FAIL: $(cmp $IMG $OUT/readback.bin 2>&1 | head -1)"; fi
pkill -9 -x openocd 2>/dev/null; sleep 2
echo "=== [$(date +%T)] RESUMED; JTAG freed. Console -> $UART ==="
sleep 90
echo "=== UART after 90 s ($(wc -c < "$UART") bytes) ==="
cat "$UART"
