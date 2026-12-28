#!/bin/bash
# Secure-zone simulation (c1c2_secure) with Synopsys VCS.
#   ./run_vcs.sh [test]            default: isa (tests in fw/tests)
#   REUSE=1 ./run_vcs.sh <test>    reuse the built simulator
#   ALL=1   ./run_vcs.sh           every test
#   TRACE=1 ./run_vcs.sh <test>    also write <build>/<test>/trace.log
#   SIMDIR=<dir>                   build directory (default: <repo>/../build/secure_sim)
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
FW=$HERE/fw
SEC=$ROOT/src/soc/secure
BDIR=${SIMDIR:-$(readlink -m "$ROOT/../build/secure_sim")}
mkdir -p "$BDIR"

if [ -n "${ALL:-}" ]; then
  rc=0
  for t in $(ls "$FW/tests"); do
    [ -e "$FW/tests/$t/zone" ] && continue     # runs on the whole block: verif/c1c2
    printf '%-10s ' "$t"
    if ALL= REUSE=${REUSE:-} "$0" "$t" > "$BDIR/$t.out" 2>&1 && grep -q '^RESULT PASS' "$BDIR/$t.out"; then
      echo "PASS $(grep -o 'checks=[0-9]*' "$BDIR/$t.out") $(grep -o 'cycle [0-9]*, retired [0-9]*' "$BDIR/$t.out")"
    else
      echo FAIL; rc=1
    fi
    REUSE=1
  done
  exit $rc
fi

TEST=${1:-isa}
BUILD=$BDIR/$TEST
mkdir -p "$BUILD"
make -s -C "$FW" TEST="$TEST" OUT="$BUILD"

{
  echo "$SEC/trng/rtl/sha256_pkg.sv"
  echo "$SEC/c1v2/c1v2_pkg.sv"
  find "$SEC" \( -name '*.sv' -o -name '*.v' \) | grep -v -E '_pkg\.sv$' | sort
  # the 16550 register block of the application zone's UART (no bus front end);
  # uart_defines.v is a source file in this tree, not an include
  for f in uart_defines uart_regs uart_transmitter uart_receiver uart_tfifo uart_rfifo uart_sync_flops raminfr; do
    echo "$ROOT/src/soc/uncore/uart/$f.v"
  done
} > "$BUILD/files.f"

SIMV=$BDIR/simv
cd "$BDIR"
if [ -z "${REUSE:-}" ] || [ ! -x "$SIMV" ]; then
  vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+f +lint=TFIPC-L -assert svaext \
      +incdir+"$SEC/trng/rtl" +incdir+"$ROOT/src/soc/uncore/uart" \
      -f "$BUILD/files.f" "$HERE/tb_c1c2_secure.sv" -top tb_c1c2_secure \
      -o simv -l comp.log > /dev/null 2>&1 || { grep -m8 -B2 -A8 'Error-' comp.log; exit 1; }
  # the secure-zone RTL must be free of port-width mismatches and implicit nets
  if grep -A4 -E 'Warning-\[(PCWM-W|IMPNET|IPDW)\]' comp.log | grep -qE 'c1v2|c1s_|c1c2_'; then
    grep -A6 -E 'Warning-\[(PCWM-W|IMPNET|IPDW)\]' comp.log | grep -B3 -A3 -E 'c1v2|c1s_|c1c2_' | head -40
    rm -f simv; exit 1
  fi
fi
cd "$BUILD"
TARGS=""
[ -n "${TRACE:-}" ] && TARGS="+TRACE=$BUILD/trace.log"
# per-test simulator arguments (fw/tests/<test>/simargs)
TARGS="$TARGS $(cat "$FW/tests/$TEST/simargs" 2>/dev/null || true)"
"$SIMV" +FW="$BUILD" $TARGS ${SIM_ARGS:-} -l sim.log > /dev/null 2>&1 || true
grep -E '^\[(C1|UART|TB|TRAP)\]|^RESULT|Error|error' sim.log | head -40
