#!/bin/bash
# riscv-dv random programs (the repo's riscv-dv, Python generator "pyflow", target rv64imac), used
# read-only: all output goes to <outdir>. Each program is lock-stepped against Spike (lockstep_suite.sh).
#   riscv_dv.sh <outdir> [iterations per test, default 2] [first seed, default 100]
# Tests: the base_testlist entries this testbench can run (no debug ROM, no interrupt injection).
set -uo pipefail
. "$(dirname "$0")/env.sh"
mkdir -p "${1:?outdir}"; OUT=$(readlink -f "$1"); IT=${2:-2}; SEED=${3:-100}
TESTS=${DV_TESTS:-"riscv_arithmetic_basic_test riscv_rand_instr_test riscv_jump_stress_test riscv_loop_test
  riscv_rand_jump_test riscv_mmu_stress_test riscv_no_fence_test riscv_illegal_instr_test riscv_ebreak_test
  riscv_unaligned_load_store_test riscv_amo_test"}
export PATH=$VERIF/.venv/bin:$PATH RISCV_GCC=${CROSS}gcc RISCV_OBJCOPY=${CROSS}objcopy
gen() { t=$1; s=$2
  (cd "$REPO/riscv-dv" && timeout ${DV_GEN_TIMEOUT:-7200} python run.py --test "$t" --simulator pyflow --target rv64imac \
     --iterations "$IT" --steps gen -o "$OUT/gen/$t" --isa "$MARCH" --mabi "$MABI" --start_seed "$s" > "$OUT/gen/$t.log" 2>&1) \
     || { echo "GEN-FAIL $t"; return; }
  for S in "$OUT/gen/$t"/asm_test/*.S; do
    # pygen emits some jump-stream operands without commas ("jalr x16 x16 0"): repair the output copy
    sed -i -E 's/^(\s*)(addi|jalr) (x[0-9]+) (x[0-9]+) (-?[0-9]+)\s*$/\1\2 \3, \4, \5/' "$S"
    ${CROSS}gcc -static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles "$S" \
      -I"$REPO/riscv-dv/user_extension" -T"$REPO/riscv-dv/scripts/link.ld" -march=$MARCH -mabi=$MABI \
      -o "${S%.S}.o" 2> "${S%.S}.cc.log" || echo "CC-FAIL $S"
  done; }
mkdir -p "$OUT/gen"; s=$SEED
for t in $TESTS; do gen "$t" $s & s=$((s+IT)); while [ "$(jobs -rp | wc -l)" -ge "$JOBS" ]; do sleep 1; done; done; wait
echo "start seeds from $SEED, $IT iteration(s) per test" > "$OUT/seeds.txt"
mapfile -t elfs < <(find "$OUT/gen" -name "*.o" | sort)
echo "[riscv_dv] ${#elfs[@]} programs generated"
"$VERIF/lockstep_suite.sh" "$OUT/lockstep" "${elfs[@]}"
