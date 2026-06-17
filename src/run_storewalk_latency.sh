#!/usr/bin/env bash
# run_storewalk_latency.sh — build + run tb_storewalk_latency: the latency-swept
# store->HPTW-walk visibility repro (REAL lsu + REAL l2_cache_core_vipt + faithful
# data_path bridge + a sweepable-latency backing DRAM).
set -u
cd "$(dirname "$0")"
VERILATOR=${VERILATOR:-$HOME/.local/bin/verilator}
OUT=/tmp/storewalk_latency
rm -rf "$OUT"; mkdir -p "$OUT"

SRCS="soc/core/lib.sv \
 tb/tb_storewalk_latency.sv \
 soc/core/alignment_units.sv \
 soc/core/lsu/load_bsel_decoder.sv \
 soc/core/lsu/load_unit.sv \
 soc/core/lsu/store_unit.sv \
 soc/core/lsu/amo_unit.sv \
 soc/core/lsu/lsu_controller.sv \
 soc/core/lsu/lsu.sv \
 soc/core/l2_cache_data_ram.sv \
 soc/core/l2_cache_tag_ram.sv \
 soc/core/l2_cache_core_vipt.sv"

VFLAGS="--binary --timing -j 8 -Wno-fatal --top-module tb_storewalk_latency \
 --Wno-WIDTH --Wno-CASEINCOMPLETE --Wno-UNOPTFLAT --Wno-MULTIDRIVEN \
 --Wno-UNUSEDSIGNAL --Wno-UNUSEDPARAM --Wno-BLKSEQ --Wno-WIDTHEXPAND \
 --Wno-WIDTHTRUNC --Wno-INITIALDLY --Wno-PINMISSING --Wno-LATCH"
INC="-I. -Isoc/core"

build () { # name defines...
  local name=$1; shift; local d="$OUT/$name"; mkdir -p "$d"
  $VERILATOR $VFLAGS $INC --Mdir "$d" -o Vsim +define+verilator +define+VIVADO_SIM "$@" $SRCS \
     > "$d/build.log" 2>&1
  [ -x "$d/Vsim" ] || { echo "BUILD-FAIL $name (see $d/build.log)"; tail -25 "$d/build.log"; return 1; }
}

# production define set used in current bitstreams (per run_hptw_store_walk.sh):
PROD="+define+BRAMCOLFIX +define+LDRET_ACKLATCH +define+DCACHE_B2B_STALL +define+ICACHE_B2B_STALL +define+SPANFIX +define+IDX_FIX +define+HPTWFIX"

echo "### building nofix / prod / prod+drain ###"
build nofix      ""                                  &
build prod       $PROD                               &
build prod_drain $PROD +define+SFENCE_DRAIN_FIX      &
wait
echo
"${1:-}" 2>/dev/null  # no-op placeholder
