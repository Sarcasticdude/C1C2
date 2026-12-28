#!/bin/bash
# C1C2 bitstream for the Nexys Video: secure core firmware, then synthesis to bitstream.
#   scripts/build_c1c2_nv.sh [out dir]        default: src/out_nexys200t_c1c2
#   FW=<test>      secure core firmware from verif/secure/fw/tests   default c1c2boot
#   UART_DIV=<n>   secure console divisor, 27 = 115200 baud at the 50 MHz core clock
#   C2_DEBUG=1     c1c2boot only: leave the application core's JTAG debug usable (default: blocked)
#   VIVADO=<path>  default: vivado on PATH (the flow is proven with 2018.2 and 2019.1)
# Takes about 1.5 hours. Result lines: C1C2_TRNG (rings found), TIMING, bitstream path.
set -eu
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=$(readlink -m "${1:-$ROOT/src/out_nexys200t_c1c2}")
FW=${FW:-c1c2boot}
VIVADO=${VIVADO:-vivado}
mkdir -p "$OUT"
make -s -C "$ROOT/verif/secure/fw" TEST="$FW" OUT="$OUT/fw" EXTRA_CFLAGS="-DUART_DIV=${UART_DIV:-27} -DC2_DEBUG=${C2_DEBUG:-0}"
cd "$OUT"
echo "build: secure firmware $FW -> $OUT ($(date '+%F %T'))"
C1C2_FW_DIR=$OUT/fw C1C2_OUT_DIR=$OUT "$VIVADO" -mode batch -nojournal -log "$OUT/vivado.log" \
    -source "$ROOT/wrap_nexys200t_c1c2.tcl" > "$OUT/build.out" 2>&1 || true
grep -E '^ERROR|^C1C2_TRNG|HOLD_CLEAN_GATE_RESULT|write_bitstream done' "$OUT/build.out" | head -20
grep -m1 -A8 'Design Timing Summary' "$OUT/timing_summary_routed_y2.rpt" 2>/dev/null | tail -3 || true
ls -la "$OUT"/*.bit 2>/dev/null || { echo "NO BITSTREAM, see $OUT/build.out"; exit 1; }
