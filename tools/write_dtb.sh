#!/bin/bash
# write_dtb.sh [device] -- write a patched DTB into the card's DTB slot.
#
# Purpose: replace bootargs `rdinit=/sbin/init` with `rdinit=/bin/sh` so Linux
# drops straight to a shell and runs NO init scripts. That skips udev, network
# configuration and -- the point -- sshd's RSA host-key generation, which costs
# 10+ minutes per boot on this 10.16 MHz core AND is the workload under which the
# core stops dead (mcycle +0). sshd is useless here anyway: there is no network
# interface at all (`ip: SIOCGIFFLAGS: No such device`).
#
# `no4lvl` is PRESERVED. This core is Sv39-only; dropping it lets Linux try a
# 4-level MMU. `panic_on_warn=1` is also kept -- unchanged from the original.
#
# The DTB is patched as a binary string substitution inside the existing property
# (63 chars into 79 bytes of space), so the DTB structure and total size are
# byte-identical to the original. Verified with dtc before writing.
#
# Safety, because `of=/dev/sdX` was once taken literally and dd happily created a
# regular file reporting success: this refuses anything that is not a removable
# block device, cross-checks the partition table against the known card layout,
# refuses if any partition is mounted, bounds-checks the slot inside partition 1,
# and md5-verifies the readback.
set -eu
DTB=${DTB:-/tmp/my-soc-shell.dtb}
OFF_DTB_SECTORS=82944          # stage1.c: OFF_DTB, sectors into partition 1
SLOT_SECTORS=64                # stage1.c: CNT_DTB -- 32 KB slot

[ -f "$DTB" ] || { echo "no DTB at $DTB"; exit 1; }

if [ $# -ge 1 ]; then DEV=$1; else
  for b in /sys/block/*; do
    [ "$(cat $b/removable 2>/dev/null)" = "1" ] || continue
    case "$(basename $b)" in sr*|loop*) continue;; esac
    [ -n "${DEV:-}" ] && { echo "REFUSING: more than one removable disk; pass the device explicitly"; exit 1; }
    DEV=/dev/$(basename $b)
  done
fi
: "${DEV:?no removable disk found}"
B=$(basename $DEV)

[ -b "$DEV" ]                                  || { echo "REFUSING: $DEV is not a block device"; exit 1; }
[ "$(cat /sys/block/$B/removable)" = "1" ]     || { echo "REFUSING: $DEV is not removable"; exit 1; }
SZ=$(cat /sys/block/$B/size)
[ "$SZ" -lt 134217728 ]                        || { echo "REFUSING: $DEV is $((SZ/2/1024/1024)) GB -- too big to be the card"; exit 1; }
grep -q " $B[0-9]* " /proc/mounts && { echo "REFUSING: a partition of $DEV is mounted"; exit 1; }
mount | grep -q "^$DEV" && { echo "REFUSING: $DEV is mounted"; exit 1; }

P1=$(cat /sys/block/$B/${B}1/start)
P1N=$(cat /sys/block/$B/${B}1/size)
[ "$P1" = "2048" ] || { echo "REFUSING: partition 1 starts at $P1, expected 2048 -- not the known card layout"; exit 1; }
LBA=$((P1 + OFF_DTB_SECTORS))
[ $((OFF_DTB_SECTORS + SLOT_SECTORS)) -le "$P1N" ] \
  || { echo "REFUSING: DTB slot runs past partition 1"; exit 1; }

echo "device      : $DEV  ($((SZ/2/1024)) MB, removable)"
echo "partition 1 : start $P1, $P1N sectors"
echo "DTB slot    : LBA $LBA (byte $((LBA*512))), $SLOT_SECTORS sectors"
echo "DTB         : $DTB  $(stat -c%s $DTB) bytes  md5 $(md5sum $DTB | cut -c1-32)"
echo "bootargs    : $(dtc -I dtb -O dts $DTB 2>/dev/null | sed -n 's/.*bootargs = "\([^"]*\)".*/\1/p' | sed 's/\\0//g')"
echo

# Is the card write-protected? A reader honouring the physical WP switch can
# discard writes while the BUFFER CACHE still returns what we wrote -- which is
# exactly how the 2026-10-02 attempt "VERIFIED" a write that never reached the
# card (stage 1 then read the old DTB and Linux booted the old bootargs).
RO=$(blockdev --getro "$DEV" 2>/dev/null || echo "?")
[ "$RO" = "0" ] || { echo "REFUSING: $DEV reports read-only (getro=$RO) -- check the card's write-protect switch"; exit 1; }

# Read the slot BEFORE, bypassing the cache, so we can prove the content changed.
BEFORE=$(dd if="$DEV" bs=512 skip="$LBA" count="$SLOT_SECTORS" iflag=direct status=none \
         | head -c "$(stat -c%s $DTB)" | md5sum | cut -d' ' -f1)

dd if="$DTB" of="$DEV" bs=512 seek="$LBA" oflag=direct conv=fsync status=none
sync
blockdev --flushbufs "$DEV" 2>/dev/null || true

# Verify with O_DIRECT: a cached read would return our own written pages and
# "pass" even if the device discarded the write.
WANT=$(md5sum "$DTB" | cut -d' ' -f1)
GOT=$(dd if="$DEV" bs=512 skip="$LBA" count="$SLOT_SECTORS" iflag=direct status=none \
      | head -c "$(stat -c%s $DTB)" | md5sum | cut -d' ' -f1)
echo "slot md5 before : $BEFORE"
echo "slot md5 after  : $GOT"
echo "dtb  md5 wanted : $WANT"
if [ "$WANT" != "$GOT" ]; then echo "*** READBACK MISMATCH -- write did NOT reach the card ***"; exit 1; fi
if [ "$BEFORE" = "$GOT" ] && [ "$BEFORE" = "$WANT" ]; then echo "VERIFIED (slot already held this DTB)"
elif [ "$BEFORE" = "$GOT" ]; then echo "*** SLOT UNCHANGED -- write silently discarded ***"; exit 1
else echo "VERIFIED by O_DIRECT readback: slot changed $BEFORE -> $GOT"; fi
echo
echo "Next: put the card back in the board, then run ./boot_sd.sh"
