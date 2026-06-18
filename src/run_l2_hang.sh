#!/usr/bin/env bash
# run_l2_hang.sh — L2 cache FSM deadlock / lost-AXI-beat reproduction.
# Drives the REAL l2_cache_core_vipt -> REAL l2_cache_outport -> (optional REAL
# axi_mig_id_adapter) -> a sweepable-latency AXI MIG-LITE model, with
# create_linear-style refill+evict traffic. See tb/tb_l2_hang.sv header.
set -u
cd "$(dirname "$0")"
V=${VERILATOR:-$HOME/.local/bin/verilator}
RTL="soc/core/l2_cache_core_vipt.sv soc/core/l2_cache_outport.sv \
 soc/core/l2_cache_data_ram.sv soc/core/l2_cache_tag_ram.sv \
 soc/core/axi_mig_id_adapter.sv"
VF="--binary --timing -j 8 -Wno-fatal --top-module tb_l2_hang -Wno-WIDTH \
 -Wno-CASEINCOMPLETE -Wno-UNOPTFLAT -Wno-MULTIDRIVEN -Wno-UNUSEDSIGNAL \
 -Wno-UNUSEDPARAM -Wno-BLKSEQ -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC -Wno-INITIALDLY \
 -Wno-PINMISSING -Wno-LATCH"
# production fix set
DEFS="+define+BRAMCOLFIX +define+LDRET_ACKLATCH +define+HPTW_STALE_ACK_FIX +define+DCACHE_B2B_STALL"
# L2_OUTPORT_WDOG adds the recovery watchdog (macro-gated; off = byte-identical).
# Use a SHORT timeout in sim so the watchdog fires well inside the TB's 4000-cycle
# STALL_LIMIT hang detector (real default is 4096 cycles; see the .sv header).
WDOG="+define+L2_OUTPORT_WDOG +define+L2_OUTPORT_WDOG_TIMEOUT=256 +define+L2_OUTPORT_WDOG_RETRIES=3"

build () { # $1 = subdir, $2... = extra defines
  local d="$1"; shift
  local o="/tmp/l2hang_$d"; rm -rf "$o"; mkdir -p "$o"
  $V $VF $DEFS "$@" --Mdir "$o" -o Vsim tb/tb_l2_hang.sv $RTL > "$o/build.log" 2>&1
  [ -x "$o/Vsim" ] || { echo "BUILD-FAIL ($d) (see $o/build.log)" >&2; tail -25 "$o/build.log" >&2; return 1; }
  echo "BUILD-OK ($d)" >&2
  echo "$o"
}

# ---- watchdog OFF (baseline: clean PASS, DROP_* wedge as designed) ----
OUT=$(build off) || exit 1
run () { echo "=== $* ==="; "$OUT/Vsim" "$@" 2>&1 | grep -E "L2HANG|DETECT" | head; }
echo "######## WATCHDOG OFF ########"
run +OPS=600
run +OPS=600 +LAT=8
run +OPS=400 +LAT=16
run +OPS=600 +IDADAPT=1
run +OPS=600 +IDADAPT=1 +LAT=8
run +OPS=600 +IDADAPT=1 +REORDER=1
run +OPS=600 +DROP_R=3              # lost refill R rlast -> STATE_REFILL wedge
run +OPS=600 +DROP_B=3              # lost write B        -> write_pending wedge
run +OPS=600 +IDADAPT=1 +DROP_R=5
run +OPS=600 +IDADAPT=1 +DROP_B=5

# ---- watchdog ON (clean still PASS; DROP_* now RECOVER) ----
OUTW=$(build on $WDOG) || exit 1
runw () { echo "=== [WDOG] $* ==="; "$OUTW/Vsim" "$@" 2>&1 | grep -E "L2HANG|DETECT" | head; }
echo "######## WATCHDOG ON ########"
runw +OPS=600
runw +OPS=600 +LAT=8
runw +OPS=400 +LAT=16
runw +OPS=600 +IDADAPT=1
runw +OPS=600 +IDADAPT=1 +LAT=8
runw +OPS=600 +IDADAPT=1 +REORDER=1
runw +OPS=600 +DROP_R=3             # must RECOVER (re-fetch line) now
runw +OPS=600 +DROP_B=3             # must RECOVER (safe-complete) now
runw +OPS=600 +IDADAPT=1 +DROP_R=5
runw +OPS=600 +IDADAPT=1 +DROP_B=5
# give-up path: drop rlast of MORE consecutive bursts than RETRIES(3) -> every
# re-fetch also fails -> forced error completion (visible fault, NOT a hang).
runw +OPS=600 +DROP_R=3 +DROP_R_CNT=6
runw +OPS=600 +IDADAPT=1 +DROP_R=5 +DROP_R_CNT=6
