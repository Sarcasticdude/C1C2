#!/bin/bash
# run_verilator_regression.sh
# Run all 10 riscv_mmu_stress_test iterations on Verilator, compare with spike traces
# Usage: bash run_verilator_regression.sh
set -e

# Paths (WSL/Linux style)
PROJ_DIR="/mnt/d/Concordia-2"
SRC_DIR="$PROJ_DIR/src"
DV_DIR="$PROJ_DIR/riscv-dv"
TEST_DIR="$DV_DIR/out_2026-03-03/riscv_mmu_stress_test"
ASM_DIR="$TEST_DIR/asm_test"
SCRIPTS_DIR="$SRC_DIR/scripts"
TB_DIR="$SRC_DIR/tb"
TEST_NAME="riscv_mmu_stress_test"
OUT_DIR="$PROJ_DIR/verilator_regression_results"

cd "$SRC_DIR"

mkdir -p "$OUT_DIR"

echo "========================================="
echo "  Verilator Regression: $TEST_NAME"
echo "========================================="

# Step 1: Build Verilator simulator
echo ""
echo ">>> Building Verilator simulator..."
make -f verilator.mk build_verilator_sim 2>&1 | tail -5
if [ ! -f obj_dir/Vtb_top ]; then
    echo "ERROR: Verilator build failed!"
    exit 1
fi
echo ">>> Build successful."

PASS_COUNT=0
FAIL_COUNT=0
UNKNOWN_COUNT=0
SUMMARY=""

for ITER in 0 1 2 3 4 5 6 7 8 9; do
    echo ""
    echo "========================================="
    echo "  Iteration $ITER / 9"
    echo "========================================="

    OBJ_FILE="$ASM_DIR/${TEST_NAME}_${ITER}.o"
    if [ ! -f "$OBJ_FILE" ]; then
        echo "  SKIP: $OBJ_FILE not found"
        SUMMARY="${SUMMARY}${TEST_NAME}  ${ITER}  SKIP  N/A  N/A\n"
        continue
    fi

    # Extract .text and .data from ELF to hex
    echo "  Extracting .text and .data from ELF..."
    python3 "$SCRIPTS_DIR/elf_to_hex.py" "$OBJ_FILE" "$TB_DIR/inst_formatted.hex" "$TB_DIR/data_formatted.hex"

    # Run simulation with timeout
    echo "  Running Verilator simulation..."
    rm -f trace_core_00000001.log
    timeout 180 ./obj_dir/Vtb_top > "$OUT_DIR/sim_${ITER}.log" 2>&1 || true

    if [ ! -f trace_core_00000001.log ]; then
        echo "  WARNING: No trace log generated"
        SUMMARY="${SUMMARY}${TEST_NAME}  ${ITER}  UNKNOWN  N/A  diff_${ITER}.log\n"
        UNKNOWN_COUNT=$((UNKNOWN_COUNT + 1))
        continue
    fi

    # Convert core trace to CSV
    echo "  Converting core trace to CSV..."
    python3 "$SCRIPTS_DIR/core_log_to_trace_csv.py" \
        --log trace_core_00000001.log \
        --csv "$OUT_DIR/core_trace_${ITER}.csv" 2>/dev/null

    # Copy trace log for reference
    cp trace_core_00000001.log "$OUT_DIR/core_trace_${ITER}.log"

    # Compare with spike trace
    SPIKE_CSV="$TEST_DIR/spike_trace_${ITER}.csv"
    CORE_CSV="$OUT_DIR/core_trace_${ITER}.csv"
    DIFF_LOG="$OUT_DIR/diff_${ITER}.log"

    if [ ! -f "$SPIKE_CSV" ]; then
        echo "  WARNING: Spike trace not found: $SPIKE_CSV"
        SUMMARY="${SUMMARY}${TEST_NAME}  ${ITER}  UNKNOWN  N/A  diff_${ITER}.log\n"
        UNKNOWN_COUNT=$((UNKNOWN_COUNT + 1))
        continue
    fi

    echo "  Comparing traces..."
    python3 "$SCRIPTS_DIR/instr_trace_compare.py" \
        --csv_file_1 "$SPIKE_CSV" \
        --csv_file_2 "$CORE_CSV" \
        --csv_name_1 spike --csv_name_2 core \
        --log "$DIFF_LOG" \
        --mismatch_print_limit 5 2>/dev/null || true

    # Parse result
    RESULT=$(grep -oP '\[(PASSED|FAILED)\]' "$DIFF_LOG" 2>/dev/null | head -1 || echo "")
    COUNT=$(grep -oP ':\s*(\d+)\s+matched' "$DIFF_LOG" 2>/dev/null | grep -oP '\d+' | head -1 || echo "N/A")

    if [ "$RESULT" = "[PASSED]" ]; then
        echo "  >>> PASSED ($COUNT matched)"
        PASS_COUNT=$((PASS_COUNT + 1))
        SUMMARY="${SUMMARY}${TEST_NAME}  ${ITER}  PASSED  ${COUNT}  diff_${ITER}.log\n"
    elif [ "$RESULT" = "[FAILED]" ]; then
        echo "  >>> FAILED"
        cat "$DIFF_LOG" | head -15
        FAIL_COUNT=$((FAIL_COUNT + 1))
        SUMMARY="${SUMMARY}${TEST_NAME}  ${ITER}  FAILED  ${COUNT}  diff_${ITER}.log\n"
    else
        echo "  >>> UNKNOWN (could not determine result)"
        if [ -f "$DIFF_LOG" ]; then
            cat "$DIFF_LOG" | head -10
        fi
        UNKNOWN_COUNT=$((UNKNOWN_COUNT + 1))
        SUMMARY="${SUMMARY}${TEST_NAME}  ${ITER}  UNKNOWN  N/A  diff_${ITER}.log\n"
    fi
done

echo ""
echo "========================================="
echo "  REGRESSION SUMMARY"
echo "========================================="
echo -e "Test  Iteration  Status  Count  Log"
echo -e "$SUMMARY"
echo ""
echo "PASSED:  $PASS_COUNT / 10"
echo "FAILED:  $FAIL_COUNT / 10"
echo "UNKNOWN: $UNKNOWN_COUNT / 10"

if [ $FAIL_COUNT -eq 0 ] && [ $UNKNOWN_COUNT -eq 0 ]; then
    echo ""
    echo "ALL TESTS PASSED!"
    exit 0
else
    echo ""
    echo "SOME TESTS FAILED OR UNKNOWN"
    exit 1
fi
