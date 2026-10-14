#!/bin/bash
# write_stage1.sh [device] -- put stage1.bin on the card at LBA 64.
#
# Exists because a hand-typed `dd of=/dev/sdX` once took the placeholder X
# literally and created a 36 KB regular FILE under /dev, writing nothing to the
# card while reporting success. This script resolves the device itself, refuses
# anything that is not removable, and READS THE WRITE BACK before claiming OK.
#
#   sudo tools/write_stage1.sh            # auto-detect the single removable disk
#   sudo tools/write_stage1.sh /dev/sdc   # or name it
set -eu
BIN=${STAGE1_BIN:-/home/ali/yocto_ACT/Concordia-2/stage1/stage1.bin}   # override: sudo STAGE1_BIN=<file> ...
LBA=64                       # MUST match `li a1, 64` in src/soc/core/rom_stage0.S

[ -r "$BIN" ] || { echo "no $BIN"; exit 1; }

# REFUSE a SIM_SMALL build. `make simdisk` overwrites stage1.bin with the
# small-payload variant (OFF/CNT in blocks, not the real 41 MB layout), and a
# card written with it halts at "boot partition too small". The real build
# carries CNT_KERNEL=81920 and DST_DTB=0x87f00000 in its parts[] table.
python3 - "$BIN" <<'EOP' || { echo "REFUSING: $BIN is a SIM_SMALL build -- run 'make' in stage1/ first"; exit 1; }
import struct, sys
d = open(sys.argv[1], 'rb').read()
sys.exit(0 if (struct.pack('<I', 81920) in d and struct.pack('<I', 0x87f00000) in d) else 1)
EOP

DEV=${1:-}
if [ -z "$DEV" ]; then
    # Removable, whole disks only.
    mapfile -t cands < <(lsblk -dno NAME,TYPE,HOTPLUG | awk '$2=="disk" && $3==1 {print "/dev/"$1}')
    [ ${#cands[@]} -eq 1 ] || { echo "found ${#cands[@]} removable disks: ${cands[*]:-none}"
                                echo "name one explicitly"; exit 1; }
    DEV=${cands[0]}
fi

[ -b "$DEV" ] || { echo "REFUSING: $DEV is not a block device"
                   echo "(a regular file here means the device name was wrong)"; exit 1; }
BASE=$(basename "$DEV")
RM=$(cat "/sys/block/$BASE/removable" 2>/dev/null || echo 0)
HOT=$(lsblk -dno HOTPLUG "$DEV" 2>/dev/null | tr -d '[:space:]')
# NOTE: lsblk right-aligns its columns even with -n, so `lsblk -dno RM` yields
# " 1", not "1". Read sysfs instead; accept hotplug for readers that report RM=0.
[ "$RM" = "1" ] || [ "$HOT" = "1" ] || {
    echo "REFUSING: $DEV is neither removable nor hotplug"
    echo "  /sys/block/$BASE/removable = $RM, HOTPLUG = $HOT"; exit 1; }

# LBA 64 must sit in the gap before the first partition.
FIRST=$(cat /sys/block/$BASE/$BASE*/start 2>/dev/null | sort -n | head -1)
SZ=$(stat -c%s "$BIN"); BLKS=$(( (SZ + 511) / 512 ))
[ -n "$FIRST" ] && [ $((LBA + BLKS)) -le "$FIRST" ] || {
    echo "REFUSING: LBA $LBA..$((LBA+BLKS-1)) would reach partition 1 (starts $FIRST)"; exit 1; }

echo "device     $DEV  ($(lsblk -dno SIZE,MODEL "$DEV"))"
echo "image      $BIN  $SZ bytes, $BLKS blocks  md5 $(md5sum < "$BIN" | cut -d' ' -f1)"
echo "target     LBA $LBA (partition 1 starts at $FIRST)"

dd if="$BIN" of="$DEV" bs=512 seek=$LBA conv=fsync status=none
sync; blockdev --flushbufs "$DEV" 2>/dev/null || true

# Read back and compare -- the whole point of the script.
WANT=$(md5sum < "$BIN" | cut -d' ' -f1)
GOT=$(dd if="$DEV" bs=512 skip=$LBA count=$BLKS status=none | head -c "$SZ" | md5sum | cut -d' ' -f1)
if [ "$WANT" = "$GOT" ]; then
    echo "VERIFIED  $GOT"
else
    echo "MISMATCH  wrote $WANT, card reads $GOT"; exit 1
fi
