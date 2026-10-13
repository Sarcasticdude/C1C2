#!/bin/bash
# Board start-up flow in simulation: silicon reset vector (no VIVADO_SIM: 0xFFFFF000, outside DRAM),
# empty DRAM (JTAG_NO_PARK), then the team's JTAG directed test with MMIO_DMRESUME_TEST: halt over JTAG,
# write a stub through the debug module, set dpc, resume, re-halt, read registers. This is how every
# program starts on the FPGA; the from-reset regression never exercises it (it found the v2a resume
# failure only seen on silicon). Pass criterion: exactly the same post-resume
# result as the original front end (the test's own expected values also depend on DEFECT_LOG F6).
#   board_flow.sh <outdir>
set -uo pipefail
. "$(dirname "$0")/env.sh"
OUT=$(mkdir -p "${1:?outdir}" && readlink -f "$1"); SRC=$REPO/src
grep -vE '^\+define\+(tracer|COSIM_TRACE|TRACER_CORECLK|RVFI_RETIRE_FIX|VIVADO_SIM)\s*$' "$SRC/filelist_ver.f" > "$OUT/filelist.f"
D="+define+PMU_ASSERT +define+JTAG_TEST +define+JTAG_NO_PARK +define+MMIO_DMRESUME_TEST"
# Reference: the original front end (ifu_v1, RTL 3c17918 and 683270f, results/board_flow_v2b/v1.log) produced
# exactly this line; ifu_v1 was removed in fetch step 4 (git history). The test's own "exp" values differ
# from both (DEFECT_LOG F6), so the original result is the reference, not the test's expectation.
REF="  [DMR] *** post-resume regs: x5=55(exp11) x6=66(exp22) x7=77(exp33) x28=88(exp44) ***"
(cd "$SRC" && PATH=$VERILATOR_DIR:$PATH verilator --binary --timing --assert -j "$JOBS" -Wno-fatal -O3 \
   --top-module tb_mig_top -f "$OUT/filelist.f" $D -o Vtb_mig_top --Mdir "$OUT/obj" > "$OUT/build.log" 2>&1) \
   || { echo "BUILD FAILED"; exit 1; }
(cd "$SRC" && timeout 1800 "$OUT/obj/Vtb_mig_top" +sim_timeout=3000000000 > "$OUT/run.log" 2>&1)
r=$(grep -a "post-resume regs" "$OUT/run.log")
echo "ref: $REF"; echo "dut: $r"
[ "$r" = "$REF" ] && echo "BOARD-FLOW PASS (same post-resume state as the original front end)" || { echo "BOARD-FLOW FAIL"; exit 1; }
