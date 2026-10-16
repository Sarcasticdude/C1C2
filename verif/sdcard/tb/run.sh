#!/bin/bash
# Standalone sdcard_wrap test: wrapper + bridge + LiteSDCard core + SD card emulator (../model).
# Prints "RESULT <id> PASS/FAIL" per test; PASS = "TB PASS errors=0" (exit 0). Log: tb/sim.log
set -e
cd "$(dirname "$0")"
S=../../../src/soc
M=../model
verilator --binary --timing -j 8 -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD -Wno-MULTIDRIVEN \
  --top-module tb_sdcard_wrap -I$M --Mdir obj \
  $S/dma/dma_lite_bridge.sv $S/sdcard/litesdcard_core.v $S/sdcard/sdcard_wrap.sv \
  $M/sd_common.v $M/sd_phy.v $M/sd_link.v $M/sd_emulator.v tb_sdcard_wrap.sv -o Vtb > build.log 2>&1 \
  || { tail -30 build.log; exit 1; }
./obj/Vtb | tee sim.log
grep -q "TB PASS" sim.log
