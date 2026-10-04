#!/bin/bash
# Generate the riscv-dv tests for Concordia-2 with VCS (SystemVerilog/UVM generator): exactly the
# commands riscv-dv's run.py issues for `--simulator vcs --custom_target target/concordia2 --steps gen`
# (pre-expanded, so only VCS and bash are needed; no Python, gcc or Spike).
#   cd <this directory> && ./gen_vcs_all.sh        100 programs per test
#   ./gen_vcs_all.sh 1                             smoke run, 1 program per test
set -u
export RISCV_DV_ROOT=$(pwd)
N=${1:-100}
OUT=$RISCV_DV_ROOT/out_vcs
command -v vcs >/dev/null || { echo "vcs not on PATH"; exit 1; }
mkdir -p "$OUT"
echo "[gen] compiling the generator with vcs -> $OUT/compile.log"
vcs -file "$RISCV_DV_ROOT/vcs.compile.option.f" +incdir+"$RISCV_DV_ROOT/target/concordia2" +incdir+"$RISCV_DV_ROOT/user_extension" \
    +vcs+lic+wait -f "$RISCV_DV_ROOT/files.f" -full64 -l "$OUT/compile.log" -LDFLAGS '-Wl,--no-as-needed' \
    -CFLAGS '--std=c99 -fno-extended-identifiers' -Mdir="$OUT/vcs_simv.csrc" -o "$OUT/vcs_simv" \
    || { echo "[gen] COMPILE FAILED, see $OUT/compile.log"; exit 1; }
: > "$OUT/summary.txt"
run() {   # <test> <seed> <plusargs...>
  local t=$1 seed=$2; shift 2; mkdir -p "$OUT/$t/asm_test"
  echo "[gen] $t: $N programs"
  ( cd "$OUT/$t" && "$OUT/vcs_simv" +vcs+lic+wait +ntb_random_seed=$seed +num_of_tests=$N +start_idx=0 \
        +asm_file_name="$OUT/$t/asm_test/$t" -l "$OUT/$t/gen.log" "$@" ) > "$OUT/$t/run.out" 2>&1
  local rc=$? n=$(ls "$OUT/$t/asm_test/" 2>/dev/null | grep -c '\.S$')
  echo "$t rc=$rc generated=$n of $N" | tee -a "$OUT/summary.txt"
}
run riscv_arithmetic_basic_test 2000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=5000' '+num_of_sub_program=0' '+directed_instr_0=riscv_int_numeric_corner_stream,4' '+no_fence=1' '+no_data_page=1' '+no_branch_jump=1' '+boot_mode=m' '+no_csr_instr=1'
run riscv_rand_instr_test 3000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=2000' '+num_of_sub_program=5' '+directed_instr_1=riscv_loop_instr,4' '+directed_instr_2=riscv_hazard_instr_stream,4' '+directed_instr_3=riscv_load_store_hazard_instr_stream,4' '+directed_instr_4=riscv_multi_page_load_store_instr_stream,4' '+directed_instr_5=riscv_mem_region_stress_test,4' '+directed_instr_6=riscv_jal_instr,4' '+no_csr_instr=1' '+no_fence=1'
run riscv_jump_stress_test 4000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=5000' '+num_of_sub_program=5' '+directed_instr_1=riscv_jal_instr,20' '+no_csr_instr=1' '+no_load_store=1' '+no_fence=1'
run riscv_loop_test 5000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=2000' '+num_of_sub_program=5' '+directed_instr_1=riscv_loop_instr,20' '+no_csr_instr=1' '+no_fence=1'
run riscv_rand_jump_test 6000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=5000' '+num_of_sub_program=10' '+directed_instr_0=riscv_load_store_rand_instr_stream,8' '+no_csr_instr=1' '+no_fence=1'
run riscv_mmu_stress_test 7000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=1000' '+num_of_sub_program=3' '+directed_instr_0=riscv_load_store_rand_instr_stream,20' '+directed_instr_1=riscv_load_store_hazard_instr_stream,20' '+directed_instr_3=riscv_mem_region_stress_test,10' '+no_csr_instr=1' '+no_fence=1' '+boot_mode=m'
run riscv_no_fence_test 8000 '+UVM_TESTNAME=riscv_rand_instr_test' '+no_fence=1'
run riscv_illegal_instr_test 9000 '+UVM_TESTNAME=riscv_rand_instr_test' '+illegal_instr_ratio=5'
run riscv_ebreak_test 10000 '+UVM_TESTNAME=riscv_rand_instr_test' '+instr_cnt=2000' '+no_ebreak=0' '+enable_unaligned_load_store=0'
run riscv_ebreak_debug_mode_test 11000 '+UVM_TESTNAME=riscv_rand_instr_test' '+instr_cnt=2000' '+no_ebreak=0'
run riscv_full_interrupt_test 12000 '+UVM_TESTNAME=riscv_rand_instr_test' '+enable_interrupt=1' '+enable_timer_irq=1' '#' '+bare_program_mode=1' '+no_fence=1'
run riscv_unaligned_load_store_test 14000 '+UVM_TESTNAME=riscv_instr_base_test' '+instr_cnt=2000' '+num_of_sub_program=5' '+directed_instr_0=riscv_load_store_rand_instr_stream,20' '+directed_instr_1=riscv_load_store_hazard_instr_stream,20' '+directed_instr_2=riscv_multi_page_load_store_instr_stream,5' '+directed_instr_3=riscv_mem_region_stress_test,5' '+enable_unaligned_load_store=1'
run riscv_amo_test 15000 '+UVM_TESTNAME=riscv_rand_instr_test' '+no_csr_instr=1' '+instr_cnt=5000' '+num_of_sub_program=2' '+directed_instr_0=riscv_lr_sc_instr_stream,3' '+directed_instr_1=riscv_amo_instr_stream,3' '+boot_mode=m' '+no_fence=1'
echo "[gen] summary:"; cat "$OUT/summary.txt"
tar czf "$RISCV_DV_ROOT/out_vcs_asm.tgz" -C "$RISCV_DV_ROOT" out_vcs/summary.txt out_vcs/compile.log $(cd "$RISCV_DV_ROOT" && ls -d out_vcs/*/asm_test out_vcs/*/gen.log out_vcs/*/run.out 2>/dev/null)
echo "[gen] done. Bring back: $RISCV_DV_ROOT/out_vcs_asm.tgz"
