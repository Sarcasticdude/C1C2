#!/bin/bash
# Run full regression using cached tests from out_2026-04-07_cached
# Uses VCS simv for simulation

set -e

CACHED_DIR="/home/hammad/Concordia-2/riscv-dv/out_2026-04-07_cached"
SIM_DIR="/mnt/storage/hammad/Concordia-2/src"
DV_DIR="/mnt/storage/hammad/Concordia-2/riscv-dv"
OUT_DIR="$CACHED_DIR"  # Write results back to same dir

OBJCOPY=$(which riscv64-unknown-elf-objcopy 2>/dev/null || which riscv64-unknown-linux-gnu-objcopy)
PYTHON=python3
SIM="$SIM_DIR/simv"
TRACE_LOG="$SIM_DIR/trace_core_00000001.log"

CONVERT_HEX_BYTE="$PYTHON $DV_DIR/scripts/convert_hex_byte.py"
CORE_LOG_2_CSV="$PYTHON $DV_DIR/scripts/core_log_to_trace_csv.py"
SPIKE_LOG_2_CSV="$PYTHON $DV_DIR/scripts/spike_log_to_trace_csv.py"
COMPARE="$PYTHON $DV_DIR/scripts/instr_trace_compare.py"
FORMAT="$PYTHON $DV_DIR/scripts/format_csv.py"
SUMMARY_SCRIPT="$PYTHON $DV_DIR/scripts/regression_summary.py"

TEST_LIST="riscv_arithmetic_basic_test riscv_rand_jump_test riscv_jump_stress_test riscv_mmu_stress_test riscv_loop_test riscv_amo_test riscv_ebreak_test"
ITER=10

echo "===== Starting full regression ($ITER iterations per test) ====="

for test in $TEST_LIST; do
    for i in $(seq 0 $((ITER-1))); do
        echo "Running $test iteration $i..."

        # Extract hex
        $OBJCOPY -O verilog -j .text \
            "$OUT_DIR/$test/asm_test/${test}_${i}.o" \
            "$OUT_DIR/inst.hex"
        $OBJCOPY -O verilog -j .data \
            "$OUT_DIR/$test/asm_test/${test}_${i}.o" \
            "$OUT_DIR/data.hex"

        # Convert hex
        $CONVERT_HEX_BYTE "$OUT_DIR/inst.hex" "$OUT_DIR/inst_conv.hex"
        $CONVERT_HEX_BYTE "$OUT_DIR/data.hex" "$OUT_DIR/data_conv.hex"

        # Copy to sim dir
        cp "$OUT_DIR/inst_conv.hex" "$SIM_DIR/tb/inst_formatted.hex"
        cp "$OUT_DIR/data_conv.hex" "$SIM_DIR/tb/data_formatted.hex"

        # Run simulation (pipe to /dev/null since SIM_DEBUG prints are in binary)
        cd "$SIM_DIR" && timeout 180 "$SIM" > /dev/null 2>&1 || true

        # Copy trace
        cp "$TRACE_LOG" "$OUT_DIR/$test/core_trace_${i}.log"
    done
done

echo "===== Simulations complete, generating traces ====="

for test in $TEST_LIST; do
    for i in $(seq 0 $((ITER-1))); do
        echo "Trace $test iteration $i..."
        $CORE_LOG_2_CSV --log "$OUT_DIR/$test/core_trace_${i}.log" \
                        --csv "$OUT_DIR/$test/core_trace_${i}.csv" || echo "Core trace $i failed"
    done
done

echo "===== Formatting CSVs ====="

for test in $TEST_LIST; do
    for i in $(seq 0 $((ITER-1))); do
        echo "Format $test iteration $i..."
        $FORMAT \
            "$OUT_DIR/$test/spike_trace_${i}.csv" \
            "$OUT_DIR/$test/core_trace_${i}.csv" \
            "$OUT_DIR/$test/core_trace_n${i}.csv" || echo "Format $i failed"
    done
done

echo "===== Comparing traces ====="

for test in $TEST_LIST; do
    for i in $(seq 0 $((ITER-1))); do
        $COMPARE \
            --csv_file_1 "$OUT_DIR/$test/spike_trace_${i}.csv" \
            --csv_file_2 "$OUT_DIR/$test/core_trace_n${i}.csv" \
            --csv_name_1 spike --csv_name_2 core \
            > "$OUT_DIR/$test/diff_${i}.log" || echo "Compare $test $i failed"
    done
done

echo "===== Summary ====="
$SUMMARY_SCRIPT "$OUT_DIR" > "$OUT_DIR/regression_summary.csv"
cat "$OUT_DIR/regression_summary.csv"

echo "===== ALL DONE ====="
