#!/bin/bash
# The whole C1C2 block (c1c2_zone) with the testbench as the application
# zone; the secure core runs verif/secure/fw/tests/mbxsvc. VCS.
#   ./run_vcs.sh            SEED=<n>, SIM_ARGS=+VERBOSE
#   SIMDIR=<dir>            build directory (default: <repo>/../build/c1c2_sim)
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
SOC=$ROOT/src/soc
B=${SIMDIR:-$(readlink -m "$ROOT/../build/c1c2_sim")}
FWB=$B/mbxsvc
mkdir -p "$FWB"
make -s -C "$ROOT/verif/secure/fw" TEST=mbxsvc OUT="$FWB"
# known answer for the testbench: vector 3 of the token firmware's GCM set
python3 - "$ROOT/verif/secure/fw/tests/gcm/kat_gcm.h" "$FWB/kat_gcm3.hex" <<'PY'
import re, sys
src = open(sys.argv[1]).read()
def arr(name, n):
    body = re.search(r'%s\[\d+\][^=]*=\s*\{([^}]*)\}' % name, src).group(1)
    v = [int(x, 16) for x in re.findall(r'0x[0-9a-fA-F]+', body)]
    assert len(v) == n, (name, len(v))
    return v
b = arr('gcm3_k', 32) + arr('gcm3_iv', 12) + arr('gcm3_a', 20) + arr('gcm3_p', 60) + arr('gcm3_c', 60) + arr('gcm3_t', 16)
open(sys.argv[2], 'w').write(''.join('%02x\n' % x for x in b))
PY
{
  echo "$SOC/secure/trng/rtl/sha256_pkg.sv"
  echo "$SOC/secure/c1v2/c1v2_pkg.sv"
  echo "$SOC/mailbox/rtl/mailbox_pkg.sv"
  find "$SOC/secure" "$SOC/mailbox/rtl" "$SOC/c1c2" \( -name '*.sv' -o -name '*.v' \) | grep -v -E '_pkg\.sv$' | sort
  echo "$SOC/mailbox/sva/mailbox_sva.sv"
  echo "$SOC/mailbox/sva/mailbox_axil_sva.sv"
  echo "$SOC/dma/dma_lite_bridge.sv"
  for f in uart_defines uart_regs uart_transmitter uart_receiver uart_tfifo uart_rfifo uart_sync_flops raminfr; do
    echo "$SOC/uncore/uart/$f.v"
  done
} > "$B/files.f"
cd "$B"
vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+f +lint=TFIPC-L -assert svaext \
    +incdir+"$SOC/secure/trng/rtl" +incdir+"$SOC/uncore/uart" \
    -f files.f "$HERE/tb_c1c2_zone.sv" -top tb_c1c2_zone -o simv -l comp.log > /dev/null 2>&1 \
  || { echo "COMPILE FAILED"; grep -m6 -A8 'Error-' comp.log; exit 1; }
if grep -A4 -E 'Warning-\[(PCWM-W|IMPNET|IPDW|TFIPC)' comp.log | grep -qE 'c1v2|c1s_|c1c2_|mailbox'; then
  grep -A6 -E 'Warning-\[(PCWM-W|IMPNET|IPDW|TFIPC)' comp.log | grep -B3 -A3 -E 'c1v2|c1s_|c1c2_|mailbox' | head -40
  exit 1
fi
./simv +FW="$FWB" +ntb_random_seed=${SEED:-1} ${SIM_ARGS:-} -l sim.log > /dev/null 2>&1 || true
grep -E '^\[(FAIL|TB|C1|UART)\]|SVA:|Error' sim.log | head -40
nsva=$(grep -c 'SVA:' sim.log || true)
echo "sva_errors=$nsva  $(grep -E '^checks=|ALL TESTS PASSED|TEST\(S\) FAILED' sim.log | tr '\n' ' ')"
grep -q 'ALL TESTS PASSED' sim.log && [ "$nsva" = 0 ]
