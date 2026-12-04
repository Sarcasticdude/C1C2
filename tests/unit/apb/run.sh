#!/usr/bin/env bash
# Unit test of axi_apb_bridge + apb_decoder + apb_checker (APB plan §8.2, Phase 1 gate).
#   tests/unit/apb/run.sh [nseeds=20] [ntxn=10000]
# Builds two Verilator binaries (with and without APB_PREADY_WDOG), runs every seed on both.
set -euo pipefail
cd "$(dirname "$0")"
ROOT=../../..
NSEEDS=${1:-20}; NTXN=${2:-10000}
SRCS="$ROOT/src/soc/apb/axi_apb_bridge.sv $ROOT/src/soc/apb/apb_decoder.sv $ROOT/src/soc/apb/apb_checker.sv $ROOT/src/tb/apb/tb_axi_apb_bridge.sv"
LINT="$ROOT/src/soc/apb/apb_err_pkg.sv $ROOT/src/soc/apb/axi_apb_bridge.sv $ROOT/src/soc/apb/apb_decoder.sv $ROOT/src/soc/apb/apb2wb_classic.sv $ROOT/src/soc/apb/apb_spi_burst.sv $ROOT/src/soc/apb/apb_slot_port.sv $ROOT/src/soc/apb/apb_err_cap.sv"
echo "== lint (-Wall) of the RTL blocks"
for top in axi_apb_bridge apb_decoder apb2wb_classic apb_spi_burst apb_slot_port apb_err_cap; do
    verilator --lint-only -Wall --top-module $top $LINT
    verilator --lint-only -Wall +define+APB_PREADY_WDOG --top-module $top $LINT
done
for v in plain wdog; do
    def=""; [ $v = wdog ] && def="+define+APB_PREADY_WDOG"
    verilator --binary --timing --assert --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 $def \
        --top-module tb_axi_apb_bridge -Mdir obj_$v -o Vtb $SRCS > build_$v.log 2>&1 \
        || { tail -30 build_$v.log; exit 1; }
done
fail=0
for v in plain wdog; do
    for s in $(seq 1 "$NSEEDS"); do
        out=$(./obj_$v/Vtb +verilator+error+limit+100 +seed=$s +ntxn=$NTXN 2>&1 || true)
        line=$(echo "$out" | grep -E "TB_AXI_APB_BRIDGE" || true)
        nerr=$(echo "$out" | grep -c "%Error\|SCOREBOARD ERROR" || true)
        stats=$(echo "$out" | grep "^txn=" || true)
        if [[ "$line" == *PASS* && "$nerr" == 0 ]]; then
            echo "$v seed $s: PASS  $stats"
        else
            echo "$v seed $s: FAIL ($nerr errors)"; echo "$out" | grep -E "Error|ERROR" | head -5; fail=1
        fi
    done
done
echo "== apb_err_cap (BL-01)"
verilator --binary --timing --assert --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 \
    --top-module tb_apb_err_cap -Mdir obj_errcap -o Vtb $ROOT/src/soc/apb/apb_err_pkg.sv \
    $ROOT/src/soc/apb/apb_decoder.sv $ROOT/src/soc/apb/apb_slot_port.sv $ROOT/src/soc/apb/apb_err_cap.sv \
    $ROOT/src/tb/apb/tb_apb_err_cap.sv > build_errcap.log 2>&1 || { tail -30 build_errcap.log; exit 1; }
out=$(./obj_errcap/Vtb 2>&1 || true)
if echo "$out" | grep -q "TB_APB_ERR_CAP: PASS"; then echo "apb_err_cap: PASS"
else echo "$out" | grep -E "FAIL"; fail=1; fi
if [ -z "${SKIP_VCS:-}" ] && { command -v vcs >/dev/null 2>&1 || [ -x /mnt/storage/synopsys/vcs/X-2025.06/bin/vcs ]; }; then
    mkdir -p vcs
    for v in plain wdog; do
        def=""; [ $v = wdog ] && def="+define+APB_PREADY_WDOG"
        (cd vcs && vcs -full64 -sverilog -assert svaext -timescale=1ns/1ps $def -top tb_axi_apb_bridge \
            $(for f in $SRCS; do echo ../$f; done) -o simv_$v > build_$v.log 2>&1) \
            || { echo "vcs $v: build failed (tests/unit/apb/vcs/build_$v.log)"; fail=1; continue; }
        for s in 1 2 3; do
            out=$(cd vcs && ./simv_$v +seed=$s +ntxn=$NTXN 2>&1 || true)
            if echo "$out" | grep -q "TB_AXI_APB_BRIDGE: PASS" && ! echo "$out" | grep -q "Error"; then
                echo "vcs $v seed $s: PASS"
            else echo "vcs $v seed $s: FAIL"; fail=1; fi
        done
    done
fi
[ $fail = 0 ] && echo "UNIT: ALL PASS" || { echo "UNIT: FAIL"; exit 1; }
