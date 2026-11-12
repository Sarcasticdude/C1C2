#!/usr/bin/env bash
# run_nic_tb.sh -- build and run the c2_eth_nic loopback testbench (Verilator 5.004+).
# Run from the Concordia-2 repo root:   bash src/soc/eth/tb/run_nic_tb.sh
set -euo pipefail
OUT=build/nic_tb
mkdir -p "$OUT"
verilator --version
verilator --binary --timing -j 0 -O2 \
  -Wno-fatal -Wno-lint -Wno-style -Wno-MULTIDRIVEN -Wno-TIMESCALEMOD -Wno-PINMISSING \
  --top-module tb_c2_eth_nic --Mdir "$OUT" -o Vtb \
  src/soc/eth/tb/tb_c2_eth_nic.sv src/soc/eth/c2_eth_nic.sv src/soc/eth/forencich/*.v \
  > "$OUT/build.log" 2>&1 || { echo "*** build failed:"; grep -E "^%Error" -A3 "$OUT/build.log" | head -40; exit 1; }
grep -E "^%Warning" "$OUT/build.log" | grep -v "/forencich/" | head -20 || true
echo "---- running"
"$OUT/Vtb" | tee "$OUT/run.log"
