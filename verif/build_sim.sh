#!/bin/bash
# Build the two Verilator models used by the regression from src/filelist_ver.f (the team's verified
# simulation config). perf: minus the per-instruction trace defines (fast). trace: full filelist
# (tracer + COSIM_TRACE: cosim_trace.log for lock-step). Rebuilds only when RTL/TB is newer.
set -euo pipefail
. "$(dirname "$0")/env.sh"
SRC=$REPO/src
build() {   # <objdir> <filelist> <extra defines...>
  local obj=$1 fl=$2; shift 2
  local sim=$SIM_BUILD/$obj/Vtb_mig_top
  # cache key = filelist content + extra defines + Verilator version: a different configuration never
  # reuses a model built for another one, even if no source file is newer
  local key; key=$( { cat "$fl"; echo "$*"; "$VERILATOR_DIR/verilator" --version; } | sha256sum | cut -c1-16)
  if [ -x "$sim" ] && [ "$(cat "$SIM_BUILD/$obj/config.key" 2>/dev/null)" = "$key" ] && \
     [ -z "$(find "$SRC/soc" "$SRC/tb" "$SRC/filelist_ver.f" -newer "$sim" -print -quit)" ]; then
    echo "[build_sim] $obj up to date (config $key)"; return; fi
  echo "[build_sim] building $obj"
  mkdir -p "$SIM_BUILD/$obj"
  cp "$fl" "$SIM_BUILD/$obj/filelist.f"
  (cd "$SRC" && PATH=$VERILATOR_DIR:$PATH verilator --binary --timing --assert -j "$JOBS" -Wno-fatal -O3 \
     --top-module tb_mig_top -f "$SIM_BUILD/$obj/filelist.f" "$@" -o Vtb_mig_top --Mdir "$SIM_BUILD/$obj" > "$SIM_BUILD/$obj/build.log" 2>&1) \
     || { echo "[build_sim] $obj FAILED, see $SIM_BUILD/$obj/build.log"; exit 1; }
  echo "$key" > "$SIM_BUILD/$obj/config.key"
  grep -c "%Warning" "$SIM_BUILD/$obj/build.log" | sed "s/^/[build_sim] $obj ($key) warnings: /"
}
TMP=$(mktemp); trap 'rm -f $TMP' EXIT
grep -vE '^\+define\+(tracer|COSIM_TRACE|TRACER_CORECLK|RVFI_RETIRE_FIX)\s*$' "$SRC/filelist_ver.f" > "$TMP"
build "$SIM_PERF" "$TMP" +define+PMU_ASSERT ${EXTRA_DEFINES:-}
build "$SIM_TRACE" "$SRC/filelist_ver.f" +define+PMU_ASSERT ${EXTRA_DEFINES:-}
