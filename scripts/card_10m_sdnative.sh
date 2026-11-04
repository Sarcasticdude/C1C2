#!/bin/bash
# card_10m_sdnative.sh -- write the 10.15625 MHz native-SD boot images to the SD card.
# Run as root with the card in the HOST reader:  sudo bash scripts/card_10m_sdnative.sh
# For the Nexys Video bitstream (branch nv-port, wrap_nexys200t.tcl, NV_CORE_MULT 6.5 /
# NV_CORE_CDIV 64 -> core_clk 10.15625 MHz). Copied from card_150m_sdnative.sh; only the
# clock-dependent images differ. tools/write_slot.sh finds the single removable disk itself,
# refuses anything that is not the card, and verifies every write.
#
# The md5 values below are filled in ONCE from the files as built (see "FILL" at the end);
# after that the script refuses to write if any image has changed.
set -eu
T=$(cd "$(dirname "$0")/.." && pwd)
K=$T/linux/Image-console-fast.bin   # clock-independent kernel (same as the 150 MHz card)
want() { [ "$(md5sum "$1" | cut -c1-8)" = "$2" ] || { echo "REFUSING: $1 md5 is not $2"; exit 1; }; }
want "$T/stage1/stage1-10m-sdnative.bin" 305e8478   # make SD_NATIVE=1 DMA_SD=1 CORE_HZ=10156250
want "$T/linux/fw_jump-10m.bin"      0a46d64d  # fw_jump-100m.bin, embedded FDT retargeted (nv_patch_fdt_clock.py)
want "$T/linux/my-soc-10m.dtb"       f7867e5b      # my-soc-100m.dtb retargeted: timebase 3385416, clock-frequency 10156250
want "$K"                            ff9beb04     # Image-console-fast (unchanged)
"$T/tools/write_slot.sh" stage1  "$T/stage1/stage1-10m-sdnative.bin"
"$T/tools/write_slot.sh" opensbi "$T/linux/fw_jump-10m.bin"
"$T/tools/write_slot.sh" dtb     "$T/linux/my-soc-10m.dtb"
"$T/tools/write_slot.sh" kernel  "$K"
sync
echo "CARD READY for 10.15625 MHz: put it in the Nexys Video microSD slot."

# FILL (run once from the repo root, after the final stage1 build):
#   f=scripts/card_10m_sdnative.sh
#   sed -i "s/1b1306eb/$(md5sum stage1/stage1-10m-sdnative.bin | cut -c1-8)/; \
#           s/0a46d64d/$(md5sum linux/fw_jump-10m.bin | cut -c1-8)/; \
#           s/f7867e5b/$(md5sum linux/my-soc-10m.dtb | cut -c1-8)/" $f
