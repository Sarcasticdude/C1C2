#!/bin/bash
# Build the trace model with random debug halt/resume injection (tb_halt_top.sv) from a source tree.
#   build_halt.sh <objdir name> [repo root, default this repo]   -> <repo>/build/sim/<objdir>/Vtb_mig_top
# Run with the lock-step flow: SIM_TRACE=<objdir> REPO=<repo> ../lockstep.sh <elf> <rundir>
set -euo pipefail
. "$(dirname "$0")/../env.sh"
OBJ=${1:?objdir}; R=$(readlink -f "${2:-$REPO}"); SRC=$R/src; B=$R/build/sim/$OBJ
mkdir -p "$B"; cp "$SRC/filelist_ver.f" "$B/filelist.f"
(cd "$SRC" && PATH=$VERILATOR_DIR:$PATH verilator --binary --timing --assert -j "$JOBS" -Wno-fatal -O3 \
   --top-module tb_halt_top -f "$B/filelist.f" "$VERIF/debug/tb_halt_top.sv" +define+PMU_ASSERT \
   -o Vtb_mig_top --Mdir "$B" > "$B/build.log" 2>&1) || { echo "BUILD FAILED: $B/build.log"; exit 1; }
echo "built $B/Vtb_mig_top"
