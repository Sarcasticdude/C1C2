#!/bin/bash
# Real-cache contract testbench (vendored CVW I$ + bus interface + AHB->mem_out bridge), scenarios S1-S7:
# the facts the step-3 pipelined adapter relies on (FETCH_V2_SPEC §4.2-4.4). Written by the Opus spec
# reviewer (2026-10-04), kept here as a regression item.   run.sh
set -uo pipefail
. "$(dirname "$0")/../../env.sh"
B=${UNIT_BUILD:-/tmp/claude-1000/icc}; mkdir -p "$B"; C=$REPO/src/soc/core/cvw_cache
F="ahbcacheinterface binencoder buscachefsm cachefsm cacheLRU cache cacheway cvw_ahb_to_memout decoder flopenl flopenr flopen flop mux or_rows priorityonehot ram1p1rwbe ram1p1rwe subcachelineread swbytemask"
PATH=$VERILATOR_DIR:$PATH verilator --binary --timing -Wno-fatal -Wno-WIDTH -Wno-TIMESCALEMOD --top-module tb \
  $(for f in $F; do echo "$C/$f.sv"; done) "$VERIF/unit/icache_contract/tb_cvw_contract.sv" -o tb --Mdir "$B/obj" > "$B/build.log" 2>&1 \
  || { echo "BUILD FAILED ($B/build.log)"; exit 1; }
"$B/obj/tb" | grep -E "^S[0-9]"
