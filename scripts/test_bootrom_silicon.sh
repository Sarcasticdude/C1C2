#!/bin/bash
# test_bootrom_silicon.sh — on-silicon gate 1: does the boot ROM execute?
#
# Programs the bitstream, lets the core run from reset (PC = 0xFFFFF000), then
# halts and reads the marker registers the ROM program sets. This does NOT need
# eyes on the board; LED15 is a secondary visual confirm.
#
# Expected if the boot ROM executed:
#   x18 = 0x111   fetched from ROM
#   x19 = 0x222   sequential fetch
#   x22 = 0x333   survived the store to RGPIO_OUT
#   x23 = 0x7AB   reached word 254 -- ALL 256 words fetched
#   pc  = 0x0/0x4 trap loop after the terminating ecall (expected, no handler)
#
# If the ROM did NOT execute, x18..x23 are 0 and pc is in the same trap loop --
# so the MARKERS, not the PC, are what distinguishes the two cases.
set -u
BIT=${1:?path to .bit}
ROOT=/home/ali/yocto-riscv/concordia-boot
OUT=${2:-/tmp/bootrom_silicon_$(date +%H%M%S)}
mkdir -p "$OUT"

echo "[1/3] programming $BIT"
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
vivado -mode batch -nojournal -nolog -notrace \
       -source $ROOT/program_fpga_board2.tcl -tclargs "$BIT" > "$OUT/program.log" 2>&1
grep -aE "bitstream load complete|ERROR" "$OUT/program.log" | tail -2

echo "[2/3] starting openocd"
pkill -9 -x openocd 2>/dev/null; sleep 2
cd $ROOT || exit 2
nohup /usr/local/bin/openocd -f cfg/onboard_ftdi_board2.cfg -f cfg/debug_bscan.cfg \
      > "$OUT/openocd.log" 2>&1 &
for i in $(seq 1 30); do grep -qa "Listening on port 3334" "$OUT/openocd.log" && break; sleep 1; done
grep -qa "Listening on port 3334" "$OUT/openocd.log" || { echo "openocd did not come up"; tail -5 "$OUT/openocd.log"; exit 3; }

echo "[3/3] halting and reading markers"
{
  echo "set pagination off"; echo "set confirm off"
  echo "target extended-remote :3334"
  echo "monitor halt"
  echo 'printf "pc  = %016lx\n", $pc'
  echo 'printf "x18 = %016lx   (want 111)\n", $x18'
  echo 'printf "x19 = %016lx   (want 222)\n", $x19'
  echo 'printf "x22 = %016lx   (want 333)\n", $x22'
  echo 'printf "x23 = %016lx   (want 7ab)\n", $x23'
  echo 'printf "mcause = %016lx\n", $mcause'
  echo 'printf "mepc   = %016lx\n", $mepc'
  echo "detach"; echo "quit"
} > "$OUT/gdb.cmds"
/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb -batch -x "$OUT/gdb.cmds" 2>&1 | tee "$OUT/markers.txt"
pkill -9 -x openocd 2>/dev/null

echo
echo "=== VERDICT ==="
if grep -q "x18 = 0000000000000111" "$OUT/markers.txt" && grep -q "x23 = 00000000000007ab" "$OUT/markers.txt"; then
  echo "PASS - boot ROM executed on silicon, all 256 words fetched"
else
  echo "FAIL - markers absent; the ROM did not execute. See $OUT/markers.txt"
fi
echo "logs: $OUT"
