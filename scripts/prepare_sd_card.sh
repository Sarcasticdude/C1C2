#!/bin/bash
# prepare_sd_card.sh -- lay out an SD card for Concordia-2 SD boot.
#
#   sudo [STAGE1_BIN=..] [OPENSBI=..] [KERNEL=..] [DTB=..] scripts/prepare_sd_card.sh <card device> [--yes]
#
# DESTRUCTIVE. Erases the target device completely.
#
# Layout (docs/SD_BOOT_PLAN.md section 8). Every offset here is a CONTRACT with
# code -- change one, change the other:
#
#   LBA 64          stage1.bin        <- hardcoded in src/soc/core/rom_stage0.S (`li a1, 64`)
#   LBA 2048        partition 1 start <- stage 1 reads this FROM GPT, not hardcoded
#     part1 +0      fw_jump.bin       (OpenSBI)   -> loaded to 0x80000000
#     part1 +1024   Image-console.bin (kernel)    -> loaded to 0x80200000
#     part1 +82944  my-soc-custom.dtb (device tree) -> loaded to 0x87F00000
#
# The three in-partition offsets match OFF_* / CNT_* in stage1/stage1.c (the
# non-SIM_SMALL branch). stage1.bin must be built WITHOUT SIM=1.
set -u

DEV=${1:-}
YES=${2:-}
# Files: this repository's, unless overridden (relative paths are from the current directory):
#   STAGE1_BIN (default stage1/stage1.bin)   OPENSBI (default linux/fw_jump.bin)
#   KERNEL (default linux/Image-console.bin) DTB (default linux/my-soc-custom.dtb)
ROOT=$(cd "$(dirname "$0")/.." && pwd)
S1=$(readlink -f "${STAGE1_BIN:-$ROOT/stage1/stage1.bin}")
OSBI=$(readlink -f "${OPENSBI:-$ROOT/linux/fw_jump.bin}")
KERN=$(readlink -f "${KERNEL:-$ROOT/linux/Image-console.bin}")
DTBF=$(readlink -f "${DTB:-$ROOT/linux/my-soc-custom.dtb}")

die() { echo "ABORT: $*" >&2; exit 1; }

[ -n "$DEV" ] || die "usage: sudo $0 <card device> [--yes]   (find it: lsblk -d -o NAME,SIZE,RM; the card has RM=1)"
[ -b "$DEV" ] || die "$DEV is not a block device"
[ "$(id -u)" = "0" ] || die "must run as root (sudo)"

BASE=$(basename "$DEV")

# ---- safety gates ---------------------------------------------------------
[ "$(cat /sys/block/$BASE/removable 2>/dev/null)" = "1" ] \
    || die "$DEV is NOT removable. Refusing -- this guard is what stops a system disk being wiped."

for mp in $(lsblk -no MOUNTPOINT "$DEV" 2>/dev/null); do
    case "$mp" in
        /|/boot|/boot/efi|/home|/usr|/var|/mnt/storage)
            die "$DEV has a system mountpoint ($mp)" ;;
    esac
done

SZ=$(( $(cat /sys/block/$BASE/size) / 2 / 1024 ))     # MB
[ "$SZ" -ge 200 ] || die "$DEV is only ${SZ} MB; need >= 200 MB"

# ---- inputs ---------------------------------------------------------------
for f in "$S1" "$OSBI" "$KERN" "$DTBF"; do
    [ -f "$f" ] || die "missing $f"
done

# stage1.bin must have the REAL offsets, not the SIM_SMALL ones. The kernel slot
# descriptor {off=1024, cnt=81920, dst=0x80200000} appears verbatim in .rodata.
python3 - "$S1" <<'PY' || die "stage1.bin looks like a SIM=1 build (small offsets). Rebuild with: cd stage1 && make clean && make"
import struct, sys
b = open(sys.argv[1], 'rb').read()
sys.exit(0 if struct.pack('<III', 1024, 81920, 0x80200000) in b else 1)
PY

# every file must fit its slot
check_fit() { # file blocks_slot name
    local blk=$(( ($(stat -c%s "$1") + 511) / 512 ))
    [ "$blk" -le "$2" ] || die "$3 is $blk blocks, slot is only $2"
    printf "  %-22s %6d blocks  (slot %6d, %d spare)\n" "$3" "$blk" "$2" "$(( $2 - blk ))"
}

echo "=== target: $DEV  (${SZ} MB, removable) ==="
lsblk -o NAME,SIZE,FSTYPE,LABEL,MOUNTPOINT "$DEV"
echo "=== payload ==="
check_fit "$OSBI"       1024  "fw_jump.bin"
check_fit "$KERN" 81920 "Image-console.bin"
check_fit "$DTBF" 64    "my-soc-custom.dtb"
check_fit "$S1"                    64    "stage1.bin"

if [ "$YES" != "--yes" ]; then
    echo
    echo "This ERASES $DEV completely."
    read -r -p "Type the device name to confirm ($DEV): " ans
    [ "$ans" = "$DEV" ] || die "confirmation did not match"
fi

# ---- go -------------------------------------------------------------------
echo "=== unmounting any partitions ==="
for p in $(lsblk -nlo NAME "$DEV" | tail -n +2); do umount "/dev/$p" 2>/dev/null && echo "  umounted /dev/$p"; done

echo "=== partitioning ==="
sgdisk --zap-all "$DEV" >/dev/null
# part 1: 128 MB boot payload, typecode 3000 (ONIE boot). part 2: the rest, 8300 (Linux fs).
sgdisk --new=1:2048:+128M --typecode=1:3000 \
       --new=2            --typecode=2:8300 "$DEV" >/dev/null
partprobe "$DEV" 2>/dev/null || true
sleep 2

P1=$(sgdisk -i 1 "$DEV" | awk '/First sector/ {print $3}')
[ "$P1" = "2048" ] || die "partition 1 starts at $P1, expected 2048"
echo "  partition 1 first sector: $P1"

echo "=== writing images ==="
w() { # file seek name
    dd if="$1" of="$DEV" bs=512 seek="$2" conv=fsync status=none
    printf "  %-22s -> LBA %-6d ok\n" "$3" "$2"
}
w "$S1"                       64                 "stage1.bin"
w "$OSBI"          $((P1 + 0))        "fw_jump.bin"
w "$KERN"    $((P1 + 1024))     "Image-console.bin"
w "$DTBF"    $((P1 + 82944))    "my-soc-custom.dtb"
sync

echo "=== verifying (read back and compare) ==="
v() { # file seek name
    local n=$(stat -c%s "$1")
    local a=$(md5sum < "$1" | cut -d' ' -f1)
    local b=$(dd if="$DEV" bs=512 skip="$2" count=$(( (n + 511) / 512 )) status=none | head -c "$n" | md5sum | cut -d' ' -f1)
    if [ "$a" = "$b" ]; then printf "  %-22s OK   %s\n" "$3" "${a:0:16}"
    else printf "  %-22s MISMATCH  file=%s card=%s\n" "$3" "${a:0:16}" "${b:0:16}"; FAIL=1; fi
}
FAIL=0
v "$S1"                       64              "stage1.bin"
v "$OSBI"          $((P1 + 0))     "fw_jump.bin"
v "$KERN"    $((P1 + 1024))  "Image-console.bin"
v "$DTBF"    $((P1 + 82944)) "my-soc-custom.dtb"

echo
if [ "$FAIL" = "0" ]; then
    echo "SD CARD READY. Partition table:"
    sgdisk -p "$DEV" | tail -5
else
    die "one or more regions did not verify -- do NOT boot from this card"
fi
