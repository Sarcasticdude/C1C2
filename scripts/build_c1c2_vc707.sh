#!/bin/bash
# C1C2 bitstream for the Xilinx VC707: secure core firmware, then synthesis to bitstream.
#   scripts/build_c1c2_vc707.sh [out dir]        default: src/out_vc707_c1c2
#   FW=<test>      secure core firmware from verif/secure/fw/tests   default c1c2boot
#   UART_DIV=<n>   secure console divisor, 27 = 115200 baud at the 50 MHz core clock
#   FW=token       the PKCS#11 token of sw/secure/token as the whole firmware
#   FW=rom         the boot ROM of sw/secure/boot (two-stage secure boot); the FSBL then comes from
#                  the SD card or, with ROM_UART_BOOT=1 (default), from the console (c1load.py)
#   JUMP_ROM=1     with FW=rom: the application core's ROM only jumps to what the FSBL verified.
#                  Without it that core still boots from the SD card by itself (development).
#   ETH=1          with the Ethernet NIC (SGMII to the on-board 88E1111)
#   C2_DEBUG=1     c1c2boot and token: leave the application core's JTAG debug usable (default: blocked)
#   VIVADO=<path>  default: vivado on PATH (the flow is proven with 2018.2 and 2019.1)
# Takes about 2 hours. Result lines: C1C2_TRNG (rings found), TIMING, bitstream path.
set -eu
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=$(readlink -m "${1:-$ROOT/src/out_vc707_c1c2}")
FW=${FW:-c1c2boot}
VIVADO=${VIVADO:-vivado}
# the Virtex-7 485T is not a free-licence device; on the build server the licence file is not in
# the environment of a non-login shell
if [ -z "${XILINXD_LICENSE_FILE:-}" ] && [ -f /opt/Xilinx/licenses/vivado2018+IPs.lic ]; then
  export XILINXD_LICENSE_FILE=/opt/Xilinx/licenses/vivado2018+IPs.lic
fi
mkdir -p "$OUT"
if [ "$FW" = token ]; then
  make -s -C "$ROOT/sw/secure/token" OUT="$OUT/fw" UART_DIV="${UART_DIV:-27}" C2_DEBUG="${C2_DEBUG:-0}" > "$OUT/fw.log" 2>&1
elif [ "$FW" = rom ]; then
  make -s -C "$ROOT/sw/secure/boot" rom OUT="$OUT/fw" UART_DIV="${UART_DIV:-27}" ROM_UART_BOOT="${ROM_UART_BOOT:-1}" > "$OUT/fw.log" 2>&1
else
  make -s -C "$ROOT/verif/secure/fw" TEST="$FW" OUT="$OUT/fw" EXTRA_CFLAGS="-DUART_DIV=${UART_DIV:-27} -DC2_DEBUG=${C2_DEBUG:-0}"
fi
cd "$OUT"
echo "build: secure firmware $FW -> $OUT ($(date '+%F %T'))"
C1C2_FW_DIR=$OUT/fw C1C2_OUT_DIR=$OUT C1C2_JUMP_ROM=${JUMP_ROM:-0} C1C2_ETH=${ETH:-0} "$VIVADO" -mode batch -nojournal -log "$OUT/vivado.log" \
    -source "$ROOT/wrap_vc707_c1c2.tcl" > "$OUT/build.out" 2>&1 || true
grep -E '^ERROR|^C1C2_TRNG|HOLD_CLEAN_GATE_RESULT|write_bitstream done' "$OUT/build.out" | head -20
grep -m1 -A8 'Design Timing Summary' "$OUT/timing_summary_routed_y2.rpt" 2>/dev/null | tail -3 || true
ls -la "$OUT"/*.bit 2>/dev/null || { echo "NO BITSTREAM, see $OUT/build.out"; exit 1; }
