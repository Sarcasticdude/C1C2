#!/bin/bash
# regress_full.sh <out_dir> -- the full regression, run exactly as for the 150 MHz release
# (regress_scratch/flagless_m2c, 2026-10-20). See docs/REGRESSION.md for the inputs and the
# expected results.
#
# Builds the main simulator once (src/filelist_ver.f + src/m150_sdnative_defines.txt), then runs
# the suites in parallel with the same split as every recorded run; trapsafe runs last.
# The boot suites (bootrom, sdboot) build their own BOOT_FROM_ROM simulator.
# SUITES="dma sdcard" limits the run to those suites (default: all).
set -u
OUT=$(mkdir -p "${1:?usage: scripts/regress_full.sh <out_dir>}" && cd "$1" && pwd)
ROOT=$(cd "$(dirname "$0")/.." && pwd)
DEFS=$(cat "$ROOT/src/m150_sdnative_defines.txt")                 # e.g. "--define C2_SAIL_COUNTER_COMPAT"
VDEFS=$(tr ' ' '\n' <<< "$DEFS" | grep -v -- '--define' | grep . | sed 's/^/+define+/' | tr '\n' ' ')
SUITES=${SUITES:-"act rvtests dv dtest2 lsuq dma sdcard boot trapsafe"}
want() { case " $SUITES " in *" $1 "*) return 0;; esac; return 1; }

mkdir -p "$OUT/build/obj_main"
echo "[regress_full] $(date '+%F %T') building the simulator ($(git -C "$ROOT" rev-parse --short HEAD))"
(cd "$ROOT/src" && verilator --binary --assert --timing -j 16 -Wno-fatal --top-module tb_mig_top \
    -f filelist_ver.f -o Vtb_mig_top --Mdir "$OUT/build/obj_main" $VDEFS) > "$OUT/build/build.log" 2>&1 \
  || { echo "[regress_full] BUILD FAILED, see $OUT/build/build.log"; exit 1; }
SIM=$OUT/build/obj_main/Vtb_mig_top

cd "$ROOT"
run() {   # suite-list jobs out-name
  python3 scripts/regress.py --suites "$1" -j "$2" --sim "$SIM" $DEFS --out "$OUT/$3" > "$OUT/$3.console" 2>&1
}
for s in act:5 rvtests:3 dv:4 dtest2:4 lsuq:3 dma:1 sdcard:2; do
  n=${s%%:*}; want "$n" && run "$n" "${s##*:}" "$n" &
done
want boot && run bootrom,sdboot,dhrystone 3 boot &
wait
want trapsafe && run trapsafe 4 ts

echo "[regress_full] $(date '+%F %T') done"
for f in "$OUT"/*.console; do printf '%-10s %s\n' "$(basename "$f" .console)" "$(tail -1 "$f" | cut -c10-)"; done
