#!/bin/bash
# write_sd_full.sh [device] -- write the FULL Linux card image (normal sysvinit
# boot: udev, runlevel 5, login prompt). Opposite of the fw_jump-shell.bin
# variant, which boots straight to /bin/sh.
#
# Writes all four slots through tools/write_slot.sh, which verifies with O_DIRECT
# on both sides and refuses a read-only card. A cached readback once "VERIFIED" a
# write that never reached the card, so plain dd+md5 is not trusted here.
#
# Does NOT repartition -- it refreshes the slots of an already-prepared card.
# Use prepare_sd_card.sh if the GPT itself needs creating.
#
# NOTE: the bootargs Linux uses come from the FDT embedded in fw_jump.bin
# (magic at offset 155648), NOT from the card's dtb slot. The dtb slot is
# written for completeness but OpenSBI's copy is what takes effect.
set -eu
R=/home/ali/yocto_ACT/Concordia-2
IMG=/home/ali/yocto-riscv/concordia-boot/img
W=$R/tools/write_slot.sh
DEV=${1:-}

run(){ if [ -n "$DEV" ]; then "$W" "$1" "$2" "$DEV"; else "$W" "$1" "$2"; fi; }

echo "### stage1  (LBA 64)";            run stage1  "$R/stage1/stage1.bin"
echo "### opensbi (full-init fw_jump)"; run opensbi "$IMG/fw_jump.bin"
echo "### kernel";                      run kernel  "$IMG/Image-console.bin"
echo "### dtb";                         run dtb     "$IMG/my-soc-custom.dtb"
echo
echo "ALL SLOTS VERIFIED -- full Linux image."
echo "Card back in the board, then ./boot_sd.sh   (expect ~25 min to a login prompt)"
