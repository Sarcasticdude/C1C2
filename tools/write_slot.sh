#!/bin/bash
# write_slot.sh <stage1|opensbi|kernel|dtb> <file> [device]
#
# Write one payload artifact into its slot in partition 1. Slot offsets come from
# stage1.c (OFF_*/CNT_*) and match prepare_sd_card.sh:106-108.
#
# WHY THIS EXISTS (2026-10-02): patching the card's DTB slot does NOT change the
# kernel command line. OpenSBI's fw_jump.bin has its OWN device tree BAKED IN --
# FDT magic d00dfeed at offset 155648, totalsize 2999, bootargs at FDT+0x110 --
# and it hands Linux that FDT, clobbering whatever stage 1 loaded to 0x87F00000.
# Proof: `strings fw_jump.bin | grep rdinit` returns `rdinit=/sbin/init`. So a
# bootargs change must go into the OPENSBI slot, not the dtb slot.
#
# Transfers are 1 MB O_DIRECT requests at byte offsets (bs=512 meant one USB round-trip per
# sector: ~35 KB/s through the VM's reader). Same LBAs, same O_DIRECT, same verification.
# Verification is O_DIRECT on both sides, because a cached readback once
# "VERIFIED" a write and the board then booted the old content: the buffer cache
# returns your own written pages whether or not the device accepted them.
set -eu
SLOT=${1:?slot: stage1|opensbi|kernel|dtb}
FILE=${2:?file to write}
ABS=0
case "$SLOT" in
  stage1)  OFF=64;    CNT=64; ABS=1 ;;   # absolute LBA 64, read by rom_stage0.S
  opensbi) OFF=0;     CNT=1024  ;;
  kernel)  OFF=1024;  CNT=81920 ;;
  dtb)     OFF=82944; CNT=64    ;;
  *) echo "unknown slot $SLOT"; exit 1 ;;
esac
[ -f "$FILE" ] || { echo "no such file: $FILE"; exit 1; }

if [ $# -ge 3 ]; then DEV=$3; else
  for b in /sys/block/*; do
    [ "$(cat $b/removable 2>/dev/null)" = "1" ] || continue
    case "$(basename $b)" in sr*|loop*) continue;; esac
    [ -n "${DEV:-}" ] && { echo "REFUSING: more than one removable disk; pass the device"; exit 1; }
    DEV=/dev/$(basename $b)
  done
fi
: "${DEV:?no removable disk found}"
B=$(basename "$DEV")

[ -b "$DEV" ]                              || { echo "REFUSING: $DEV is not a block device"; exit 1; }
[ "$(cat /sys/block/$B/removable)" = "1" ] || { echo "REFUSING: $DEV is not removable"; exit 1; }
SZ=$(cat /sys/block/$B/size)
[ "$SZ" -lt 134217728 ]                    || { echo "REFUSING: $DEV is too large to be the card"; exit 1; }
grep -q " /dev/$B" /proc/mounts && { echo "REFUSING: $DEV has a mounted partition"; exit 1; }
RO=$(blockdev --getro "$DEV" 2>/dev/null || echo "?")
[ "$RO" = "0" ] || { echo "REFUSING: $DEV is read-only (getro=$RO) -- check the write-protect switch"; exit 1; }

P1=$(cat /sys/block/$B/${B}1/start); P1N=$(cat /sys/block/$B/${B}1/size)
[ "$P1" = "2048" ] || { echo "REFUSING: partition 1 starts at $P1, expected 2048"; exit 1; }
if [ "$ABS" = "1" ]; then LBA=$OFF; else LBA=$((P1 + OFF)); fi
N=$(stat -c%s "$FILE"); NSEC=$(( (N + 511) / 512 ))
[ "$NSEC" -le "$CNT" ]                   || { echo "REFUSING: $FILE needs $NSEC sectors, slot holds $CNT"; exit 1; }
if [ "$ABS" = "1" ]; then
  [ $((OFF + CNT)) -le "$P1" ] || { echo "REFUSING: stage1 slot would overrun partition 1 (starts $P1)"; exit 1; }
else
  [ $((OFF + CNT)) -le "$P1N" ] || { echo "REFUSING: slot runs past partition 1"; exit 1; }
fi

echo "device : $DEV   partition 1 start $P1"
echo "slot   : $SLOT  LBA $LBA (+$OFF), $CNT sectors"
echo "file   : $FILE  $N bytes ($NSEC sectors)  md5 $(md5sum "$FILE" | cut -c1-32)"

BEFORE=$(dd if="$DEV" bs=1M skip=$((LBA * 512)) count=$((NSEC * 512)) iflag=direct,skip_bytes,count_bytes status=none | head -c "$N" | md5sum | cut -d' ' -f1)
dd if="$FILE" of="$DEV" bs=1M seek=$((LBA * 512)) oflag=direct,seek_bytes conv=fsync status=none
sync; blockdev --flushbufs "$DEV" 2>/dev/null || true
WANT=$(md5sum "$FILE" | cut -d' ' -f1)
GOT=$(dd if="$DEV" bs=1M skip=$((LBA * 512)) count=$((NSEC * 512)) iflag=direct,skip_bytes,count_bytes status=none | head -c "$N" | md5sum | cut -d' ' -f1)
echo "before : $BEFORE"
echo "after  : $GOT"
echo "wanted : $WANT"
[ "$WANT" = "$GOT" ] || { echo "*** MISMATCH -- write did not reach the card ***"; exit 1; }
if [ "$BEFORE" = "$GOT" ]; then echo "VERIFIED (slot already held this content)"
else echo "VERIFIED by O_DIRECT readback: $BEFORE -> $GOT"; fi
echo
echo "Next: card back in the board, then ./boot_sd.sh"
