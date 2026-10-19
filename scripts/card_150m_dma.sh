#!/bin/bash
# card_150m_dma.sh -- write the 150.000 MHz (DMA) boot images to the SD card.
# Run as root with the card in the HOST reader:  sudo bash scripts/card_150m_dma.sh
# For bitstream bitstream/concordia2_axku5_m150_dma_ab853263.bit (branch axku5-150m).
# tools/write_slot.sh finds the single removable disk itself, refuses anything that is not the
# card (non-removable, too large, mounted, read-only, unexpected partition 1), and verifies every
# write with O_DIRECT reads before and after.
set -eu
T=$(cd "$(dirname "$0")/.." && pwd)
K=$T/linux/Image-console-fast.bin   # clock-independent kernel (same image the 100 MHz DMA and native-SD boots use)
want() { [ "$(md5sum "$1" | cut -c1-8)" = "$2" ] || { echo "REFUSING: $1 md5 is not $2"; exit 1; }; }
want "$T/stage1/stage1-150m-dma.bin" c313a23b   # make CORE_HZ=150000000 DMA_SD=1
want "$T/linux/fw_jump-150m.bin"     88ac9ce6   # OpenSBI, embedded FDT timebase 50 MHz
want "$T/linux/my-soc-150m.dtb"      733330dd   # timebase 50 MHz, clock-frequency 150 MHz
want "$K"                            ff9beb04   # Image-console-fast (100 MHz DMA boots used it)
"$T/tools/write_slot.sh" stage1  "$T/stage1/stage1-150m-dma.bin"
"$T/tools/write_slot.sh" opensbi "$T/linux/fw_jump-150m.bin"
"$T/tools/write_slot.sh" dtb     "$T/linux/my-soc-150m.dtb"
"$T/tools/write_slot.sh" kernel  "$K"
sync
echo "CARD READY for 150 MHz: put it back in the AXKU5 slot."
