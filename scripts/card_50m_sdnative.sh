#!/bin/bash
# card_10m_sdnative.sh -- write the 50 MHz native-SD boot images to the SD card.
# Run as root with the card in the HOST reader:  sudo bash scripts/card_10m_sdnative.sh
# For the Nexys Video bitstream (branch nv-port, wrap_nexys200t.tcl, NV_CORE_MULT 6.5 /
# NV_CORE_CDIV 64 -> core_clk 50 MHz). Copied from card_150m_sdnative.sh; only the
# clock-dependent images differ. tools/write_slot.sh finds the single removable disk itself,
# refuses anything that is not the card, and verifies every write.
#
# The md5 values below are filled in ONCE from the files as built (see "FILL" at the end);
# after that the script refuses to write if any image has changed.
set -eu
T=$(cd "$(dirname "$0")/.." && pwd)
K=$T/linux/Image-console-fast.bin   # clock-independent kernel (same as the 150 MHz card)
want() { [ "$(md5sum "$1" | cut -c1-8)" = "$2" ] || { echo "REFUSING: $1 md5 is not $2"; exit 1; }; }
want "$T/stage1/stage1-50m-sdnative.bin" c070ab4b   # make SD_NATIVE=1 DMA_SD=1 SD_HS=0 CORE_HZ=50000000 SD_CORE_HZ=100000000 (12.5 MHz SD clock)
want "$T/linux/fw_jump-50m.bin"      2f61a8dc  # fw_jump-100m.bin, embedded FDT retargeted (nv_patch_fdt_clock.py)
want "$T/linux/my-soc-50m.dtb"       8085ceed      # my-soc-100m.dtb retargeted: timebase 16666666, clock-frequency 50000000
want "$K"                            ff9beb04     # Image-console-fast (unchanged)
"$T/tools/write_slot.sh" stage1  "$T/stage1/stage1-50m-sdnative.bin"
"$T/tools/write_slot.sh" opensbi "$T/linux/fw_jump-50m.bin"
"$T/tools/write_slot.sh" dtb     "$T/linux/my-soc-50m.dtb"
"$T/tools/write_slot.sh" kernel  "$K"
sync
echo "CARD READY for 50 MHz: put it in the Nexys Video microSD slot."

# FILL (run once from the repo root, after the final stage1 build):
#   f=scripts/card_10m_sdnative.sh
#   sed -i "s/1b1306eb/$(md5sum stage1/stage1-50m-sdnative.bin | cut -c1-8)/; \
#           s/0a46d64d/$(md5sum linux/fw_jump-50m.bin | cut -c1-8)/; \
#           s/f7867e5b/$(md5sum linux/my-soc-50m.dtb | cut -c1-8)/" $f
