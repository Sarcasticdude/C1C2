#!/bin/bash
# Two-port mailbox: directed testbench with the assertions bound in (VCS).
#   ./run_vcs.sh            SEED=<n> for another random seed, SIM_ARGS=+VERBOSE to list every check
#   SIMDIR=<dir>            build directory (default: <repo>/../build/mailbox_sim)
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
MBX=$ROOT/src/soc/mailbox
B=${SIMDIR:-$(readlink -m "$ROOT/../build/mailbox_sim")}
mkdir -p "$B" && cd "$B"
vcs -full64 -sverilog -timescale=1ns/1ps -assert svaext +lint=TFIPC-L \
    "$MBX"/rtl/mailbox_pkg.sv "$MBX"/rtl/mailbox_addr_check.sv "$MBX"/rtl/mailbox_fsm.sv \
    "$MBX"/rtl/mailbox_core.sv "$ROOT"/src/soc/secure/rtl/c1s_axil_regs.sv "$MBX"/rtl/mailbox_axil.sv \
    "$MBX"/sva/mailbox_sva.sv "$MBX"/sva/mailbox_axil_sva.sv "$HERE"/axil_bfm.sv "$HERE"/tb_mailbox_axil.sv \
    -top tb_mailbox_axil -o simv -l comp.log > /dev/null 2>&1 \
  || { echo "COMPILE FAILED"; grep -m5 -A6 'Error-' comp.log; exit 1; }
grep -A4 -E 'Warning-\[(PCWM-W|IMPNET|IPDW|TFIPC)' comp.log | head -20
./simv +ntb_random_seed=${SEED:-1} ${SIM_ARGS:-} -l sim.log > /dev/null 2>&1
grep -E '^\[FAIL\]|SVA:|Error' sim.log | head -20
nsva=$(grep -c 'SVA:' sim.log)
echo "sva_errors=$nsva  $(grep -E '^checks=|ALL TESTS PASSED|TEST\(S\) FAILED' sim.log | tr '\n' ' ')"
grep -q 'ALL TESTS PASSED' sim.log && [ "$nsva" = 0 ]
