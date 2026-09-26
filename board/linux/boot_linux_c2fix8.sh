#!/bin/bash
# boot_linux_c2fix8.sh — Linux boot attempt on the 2026-09-26 eight-fix bitstream.
# Wraps the frozen boot_board2_ttyusb1.sh; changes ONLY the two environment facts:
#   TTY=/dev/ttyUSB0  — FT2232H channel B re-enumerated from ttyUSB1 to ttyUSB0
#                       (dmesg t=100526: "now attached to ttyUSB0"); the frozen
#                       script's default would open a device that does not exist.
#   KERN_IMG=Image.stock — the STOCK kernel, not the spliced Image-initramfs-my-soc.
#                       One variable at a time: Image.stock is the image whose failure
#                       point is documented (Oops at handle_exception+0x0, cause=1,
#                       after "Run /sbin/init as init process").
# fw_jump.bin was restored from .stock first (the live slot held fw_jump-diag.bin).
set -uo pipefail
ROOT=/home/ali/yocto-riscv/concordia-boot
BIT=${1:?pass the bitstream path}
OUT=$ROOT/LINUX_C2FIX8_$(date +%Y%m%d_%H%M%S).log
export TTY=${TTY:-/dev/ttyUSB0}
export KERN_IMG=${KERN_IMG:-Image.stock}
echo "[boot] bit=$BIT" | tee $OUT
echo "[boot] TTY=$TTY KERN_IMG=$KERN_IMG" | tee -a $OUT
md5sum "$BIT" $ROOT/img/fw_jump.bin $ROOT/img/$KERN_IMG $ROOT/img/my-soc-custom.dtb | tee -a $OUT
# release any stale reader before the frozen script opens the tty
for p in $(fuser /dev/ttyUSB0 2>/dev/null); do kill $p 2>/dev/null; done
bash $ROOT/boot_board2_ttyusb1.sh "$BIT" 2>&1 | tee -a $OUT
# the frozen script leaves `cat $TTY` capturing into its own RUN_*.uart.log; follow it
U=$(ls -t $ROOT/RUN_*.uart.log 2>/dev/null | head -1)
echo "[boot] following $U for 25 min (Linux boot is ~25 min on this core)" | tee -a $OUT
for i in $(seq 1 50); do
  sleep 30
  if grep -qaE "Kernel panic|Oops|Unable to mount|Segmentation fault" "$U" 2>/dev/null; then
     echo "[boot] FAILURE MARKER at $((i*30))s" | tee -a $OUT; break; fi
  if grep -qaE "Please press Enter|/ #|~ #|login:|Welcome to" "$U" 2>/dev/null; then
     echo "[boot] *** SHELL REACHED at $((i*30))s ***" | tee -a $OUT; break; fi
done
{ echo "=== UART landmarks ==="
  grep -aE "OpenSBI|Linux version|Machine model|initramfs|Freeing unused|Run /sbin/init|systemd|Oops|Kernel panic|epc :|scause|cause:|badaddr|/ #|login:" "$U" | head -60
  echo "=== last 40 lines ==="; tail -40 "$U"
  echo "=== uart bytes: $(wc -c < "$U") ==="; } | tee -a $OUT
echo "[boot] full log: $OUT   uart: $U"
