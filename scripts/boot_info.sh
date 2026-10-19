#!/bin/bash
# boot_info.sh <bitstream> -- what a bitstream needs to boot, read from its own build log.
#
# Prints KEY=VALUE lines (for the Makefile and for people):
#   BIT, BIT_MD5      the bitstream and its md5
#   BUILD_LOG         the Vivado log it came from (found by md5 in src/out_*_status.log,
#                     so copies in bitstream/ are recognised too); empty if not found
#   SDCARD_NATIVE     1 = SD card in native 4-bit mode (native boot ROM), 0 = SPI mode
#   DMA_EN            1 = DMA in the bitstream (stage 1 can use DMA_SD=1)
#   CORE_HZ           core clock in Hz (from the build's "core_clk = ... (N MHz)" line)
#   STAGE1_FLAGS      make flags for a matching stage 1
# Unknown values are left empty; override them on the make command line.
set -u
cd "$(dirname "$0")/.."
BIT=${1:?usage: boot_info.sh <bitstream>}
[ -s "$BIT" ] || { echo "no bitstream: $BIT" >&2; exit 1; }
MD5=$(md5sum "$BIT" | cut -c1-32)

LOG=""
for st in src/out_*_status.log; do
    [ -f "$st" ] || continue
    if grep -q "BIT OK md5=$MD5" "$st"; then
        LOG=${st%_status.log}_build.log
        break
    fi
done

NATIVE=""; DMA=""; HZ=""
if [ -n "$LOG" ] && [ -f "$LOG" ]; then
    grep -aqE "verilog_define SDCARD_NATIVE=1|C2_BUILTIN:.*SDCARD_NATIVE=1" "$LOG" && NATIVE=1 || NATIVE=0
    grep -aqE "verilog_define DMA_EN=1|C2_BUILTIN:.*DMA_EN=1" "$LOG" && DMA=1 || DMA=0
    MHZ=$(grep -aoE "core_clk = [^(]*\(([0-9.]+) MHz\)" "$LOG" | head -1 | grep -oE "[0-9.]+ MHz" | cut -d' ' -f1)
    [ -n "$MHZ" ] && HZ=$(python3 -c "print(round($MHZ * 1e6))")
elif [ -f "${BIT%.bit}.info" ] && grep -q "^BIT_MD5=${MD5:0:8}" "${BIT%.bit}.info"; then
    # no build log (e.g. a routed DCP retargeted to another clock): use the sidecar next to the .bit
    LOG=${BIT%.bit}.info
    NATIVE=$(sed -n 's/^SDCARD_NATIVE=//p' "$LOG"); DMA=$(sed -n 's/^DMA_EN=//p' "$LOG")
    HZ=$(sed -n 's/^CORE_HZ=//p' "$LOG")
fi

FLAGS=""
[ "$NATIVE" = 1 ] && FLAGS="$FLAGS SD_NATIVE=1"
[ "$DMA" = 1 ] && FLAGS="$FLAGS DMA_SD=1"
[ -n "$HZ" ] && FLAGS="$FLAGS CORE_HZ=$HZ"

echo "BIT=$BIT"
echo "BIT_MD5=$MD5"
echo "BUILD_LOG=$LOG"
echo "SDCARD_NATIVE=$NATIVE"
echo "DMA_EN=$DMA"
echo "CORE_HZ=$HZ"
echo "STAGE1_FLAGS=${FLAGS# }"
