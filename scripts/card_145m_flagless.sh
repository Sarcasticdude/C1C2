#!/bin/bash
# card_145m_flagless.sh -- write the 145.000 MHz boot images (flag-free RTL + EXE->ID forward,
# native SD + DMA) to the SD card. Run as root with the card in the HOST reader:
#   sudo bash scripts/card_145m_flagless.sh
# For bitstream/concordia2_axku5_m145_flagless_*.bit, branch sdcard-150mhz-flagless.
# tools/write_slot.sh finds the single removable disk itself, refuses anything that is not the
# card (non-removable, too large, mounted, read-only, unexpected partition 1), and verifies every
# write with O_DIRECT reads before and after.
set -eu
T=$(cd "$(dirname "$0")/.." && pwd)
K=$T/linux/Image-console-fast.bin   # clock-independent kernel (same image the 100/150 MHz boots use)
want() { [ "$(md5sum "$1" | cut -c1-8)" = "$2" ] || { echo "REFUSING: $1 md5 is not $2"; exit 1; }; }
want "$T/stage1/stage1-145m-flagless.bin" 293a3070   # make SD_NATIVE=1 DMA_SD=1 CORE_HZ=145000000
want "$T/linux/fw_jump-145m.bin"     fd093d66   # OpenSBI, embedded FDT timebase 48,333,333 Hz
want "$T/linux/my-soc-145m.dtb"      a4c4d1e5   # timebase 48,333,333 Hz, clock-frequency 145 MHz
want "$K"                            ff9beb04   # Image-console-fast
"$T/tools/write_slot.sh" stage1  "$T/stage1/stage1-145m-flagless.bin"
"$T/tools/write_slot.sh" opensbi "$T/linux/fw_jump-145m.bin"
"$T/tools/write_slot.sh" dtb     "$T/linux/my-soc-145m.dtb"
"$T/tools/write_slot.sh" kernel  "$K"
sync
echo "CARD READY for 145 MHz: put it back in the AXKU5 slot (power-cycle the board first if it last booted in SPI mode)."
