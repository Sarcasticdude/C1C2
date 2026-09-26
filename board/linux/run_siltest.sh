#!/bin/bash
# run_siltest.sh <bitstream> <flat.bin> — run a bare-metal directed test on silicon.
# program -> JTAG restore at 0x80000000 -> verify readback -> resume -> capture UART.
# ~2 minutes, versus ~40 for a Linux boot. Console is ttyUSB0 (FT2232H ch B after
# re-enumeration); the frozen boot_xv6_board2.sh hardcodes ttyUSB1, hence this runner.
set -uo pipefail
R=/home/ali/yocto-riscv/concordia-boot
BIT=${1:?bitstream}; IMG=${2:?flat bin}
TTY=${TTY:-/dev/ttyUSB0}
O=/home/ali/yocto_ACT/Concordia-2/scratchpad/siltest
STAMP=$(date +%H%M%S); U=$O/sil_${STAMP}.uart.log
. /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh 2>/dev/null || true
echo "[sil] bit=$(md5sum $BIT|cut -c1-12) img=$(basename $IMG) $(stat -c%s $IMG) B"
pkill -9 -x openocd 2>/dev/null; pkill -9 -x hw_server 2>/dev/null; sleep 3
timeout 280 vivado -mode batch -nojournal -nolog -notrace -source $R/program_fpga_board2.tcl \
  -tclargs "$BIT" 2>&1 | grep -iE 'selected 100T|End of startup|bitstream load complete|ERROR' | head -4
pkill -9 -x hw_server 2>/dev/null; sleep 4
stty -F "$TTY" 57600 cs8 -cstopb -parenb raw -echo 2>/dev/null || true
for p in $(fuser $TTY 2>/dev/null); do kill $p 2>/dev/null; done
: > "$U"; nohup cat "$TTY" >> "$U" 2>&1 & CATPID=$!
sleep 1
nohup /usr/local/bin/openocd -f $R/cfg/onboard_ftdi_board2.cfg -f $R/cfg/debug_bscan.cfg > $O/sil_ocd.log 2>&1 &
for i in $(seq 1 30); do grep -qa "Listening on port 3334" $O/sil_ocd.log && break; sleep 1; done
grep -qa "Listening on port 3334" $O/sil_ocd.log || { echo "[sil] FATAL openocd down"; exit 2; }
SZ=$(stat -c%s $IMG); END=$(printf "0x%x" $((0x80000000 + SZ)))
cat > /tmp/sil.gdb <<G
set pagination off
set confirm off
set arch riscv:rv64
target extended-remote :3334
monitor halt
monitor riscv set_ebreakm off
monitor riscv set_ebreaks off
restore $IMG binary 0x80000000
dump binary memory $O/sil_readback.bin 0x80000000 $END
monitor reg pc 0x80000000
monitor reg pc
monitor resume
detach
quit
G
/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb -batch -x /tmp/sil.gdb 2>&1 | grep -aE "pc |error|Error" | head -5
cmp -s $IMG $O/sil_readback.bin && echo "[sil] readback VERIFIED (image in DRAM is byte-exact)" \
                                || echo "[sil] *** READBACK MISMATCH -- load is not trustworthy ***"
pkill -9 -x openocd 2>/dev/null
for i in $(seq 1 24); do grep -qa "SILEDGE. DONE" "$U" && break; sleep 5; done
kill $CATPID 2>/dev/null
echo "=== UART ($(wc -c < "$U") bytes) ==="; strings "$U"
