#!/usr/bin/env bash
# run_cache_exhaustive.sh — exhaustive I/D cache matrix (CACHE_VERIFY_SCENARIOS.md)
# driven REAL core -> REAL outport -> compliant AXI slave. Production macro set.
#   D : l2_cache_core_vipt   + l2_cache_outport      (64-bit)
#   I : l2_cache_core_32_vipt + l2_cache_outport_32  (32-bit, SBEAT_FILL optional)
set -u
cd "$(dirname "$0")"
V=${VERILATOR:-$HOME/.local/bin/verilator}
VF="--binary --timing -j 8 -Wno-fatal -Wno-WIDTH -Wno-CASEINCOMPLETE -Wno-UNOPTFLAT \
 -Wno-MULTIDRIVEN -Wno-UNUSEDSIGNAL -Wno-UNUSEDPARAM -Wno-BLKSEQ -Wno-WIDTHEXPAND \
 -Wno-WIDTHTRUNC -Wno-INITIALDLY -Wno-PINMISSING -Wno-LATCH -Wno-CMPCONST -Wno-UNSIGNED"
# production fix set (verilator.f); add DCACHE_2WAY / SBEAT_FILL / L2_OUTPORT_WDOG via args
DEFS_BASE="+define+BRAMCOLFIX +define+LDRET_ACKLATCH +define+HPTW_STALE_ACK_FIX +define+DCACHE_B2B_STALL"
RTL_D="soc/core/l2_cache_core_vipt.sv soc/core/l2_cache_outport.sv soc/core/l2_cache_data_ram.sv soc/core/l2_cache_tag_ram.sv"
RTL_I="soc/core/l2_cache_core_32_vipt.v soc/core/l2_cache_outport_32.v soc/core/l2_cache_data_ram_32.v soc/core/l2_cache_tag_ram_32.v"
SLV="tb/axi4_compliant_slave.sv"

build_run () {  # $1 tag  $2 cfgdef  $3 RTL  $4 extra-defs
  local tag="$1" cfg="$2" rtl="$3" extra="${4:-}"
  local o="/tmp/cexh_$tag"; rm -rf "$o"; mkdir -p "$o"
  echo "=== BUILD $tag (cfg=$cfg extra='$extra') ==="
  $V $VF $DEFS_BASE "+define+$cfg" $extra --top-module tb_cache_exhaustive \
     --Mdir "$o" -o Vsim tb/tb_cache_exhaustive.sv $SLV $rtl > "$o/build.log" 2>&1
  if [ ! -x "$o/Vsim" ]; then echo "BUILD-FAIL $tag"; tail -30 "$o/build.log"; return 1; fi
  echo "=== RUN $tag ==="
  "$o/Vsim" 2>&1 | grep -E "CACHE_EXH|DELTA|MISM|HANG|WB-MISM|ASSERT|\[A|\[B|\[C|\[D|\[E" | tee "$o/run.log"
}

case "${1:-all}" in
  d)    build_run d   CFG_D "$RTL_D" ;;
  i)    build_run i   CFG_I "$RTL_I" ;;
  i_sb) build_run isb CFG_I "$RTL_I" "+define+SBEAT_FILL" ;;
  d2)   build_run d2  CFG_D "$RTL_D" "+define+DCACHE_2WAY" ;;
  i2)   build_run i2  CFG_I "$RTL_I" "+define+DCACHE_2WAY" ;;
  all)
    build_run d   CFG_D "$RTL_D"
    build_run i   CFG_I "$RTL_I"
    build_run isb CFG_I "$RTL_I" "+define+SBEAT_FILL"
    build_run d2  CFG_D "$RTL_D" "+define+DCACHE_2WAY"
    build_run i2  CFG_I "$RTL_I" "+define+DCACHE_2WAY"
    ;;
esac