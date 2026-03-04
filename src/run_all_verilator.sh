#!/bin/bash
# Run all 10 riscv_mmu_stress_test iterations on Verilator one by one
# Results are written to both src/tb/results/ AND out_2026-03-02/ 
# so regression_summary.py picks them up

set -e

PROJ_DIR="/mnt/d/Concordia-2/Concordia-2"
SRC_DIR="$PROJ_DIR/src"
DV_DIR="$PROJ_DIR/riscv-dv"
TEST_DIR="$DV_DIR/out_2026-03-02/riscv_mmu_stress_test"
ASM_DIR="$TEST_DIR/asm_test"
SCRIPTS_DIR="$SRC_DIR/scripts"
TB_DIR="$SRC_DIR/tb"
OUT_DIR="$SRC_DIR/tb/results/regression"
TEST_NAME="riscv_mmu_stress_test"
CONVERT_HEX_BYTE="python3 $DV_DIR/scripts/convert_hex_byte.py"
CORE_LOG_2_CSV="python3 $SRC_DIR/scripts/core_log_to_trace_csv.py"
COMPARE="python3 $SRC_DIR/scripts/instr_trace_compare.py"

mkdir -p "$OUT_DIR/$TEST_NAME"

PASS_COUNT=0
FAIL_COUNT=0
RESULTS=""

for ITER in 0 1 2 3 4 5 6 7 8 9; do
    echo ""
    echo "========================================="
    echo "  Running iteration $ITER / 9"
    echo "========================================="

    # Generate hex files from ELF
    OBJ_FILE="$ASM_DIR/${TEST_NAME}_${ITER}.o"
    if [ ! -f "$OBJ_FILE" ]; then
        echo "ERROR: Missing $OBJ_FILE"
        RESULTS="$RESULTS\nTest $ITER: SKIPPED (missing .o file)"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        continue
    fi

    # objcopy - try riscv64 first, fallback to generic
    riscv64-unknown-elf-objcopy -O verilog -j .text "$OBJ_FILE" "$OUT_DIR/inst.hex" 2>/dev/null || \
        objcopy -O verilog -j .text "$OBJ_FILE" "$OUT_DIR/inst.hex"
    riscv64-unknown-elf-objcopy -O verilog -j .data "$OBJ_FILE" "$OUT_DIR/data.hex" 2>/dev/null || \
        objcopy -O verilog -j .data "$OBJ_FILE" "$OUT_DIR/data.hex"

    $CONVERT_HEX_BYTE "$OUT_DIR/inst.hex" "$OUT_DIR/inst_conv.hex"
    $CONVERT_HEX_BYTE "$OUT_DIR/data.hex" "$OUT_DIR/data_conv.hex"

    cp "$OUT_DIR/inst_conv.hex" "$TB_DIR/inst_formatted.hex"
    cp "$OUT_DIR/data_conv.hex" "$TB_DIR/data_formatted.hex"

    # Run simulation
    cd "$SRC_DIR"
    echo "  Simulating..."
    timeout 120 ./obj_dir/Vtb_top > "$OUT_DIR/$TEST_NAME/verilator_${ITER}.log" 2>&1 || true

    # Check for trace log
    TRACE_LOG="$SRC_DIR/trace_core_00000001.log"
    if [ ! -f "$TRACE_LOG" ]; then
        echo "  ERROR: Missing trace log for iteration $ITER"
        RESULTS="$RESULTS\nTest $ITER: FAILED (no trace)"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        continue
    fi
    cp "$TRACE_LOG" "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.log"

    # Convert core trace to CSV
    $CORE_LOG_2_CSV \
        --log "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.log" \
        --csv "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.csv" 2>/dev/null || {
        echo "  ERROR: CSV conversion failed for iteration $ITER"
        RESULTS="$RESULTS\nTest $ITER: FAILED (csv error)"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        continue
    }

    # Get spike trace
    SPIKE_CSV="$TEST_DIR/spike_trace_${ITER}.csv"
    if [ ! -f "$SPIKE_CSV" ]; then
        echo "  ERROR: Missing spike trace for iteration $ITER"
        RESULTS="$RESULTS\nTest $ITER: FAILED (no spike)"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        continue
    fi
    cp "$SPIKE_CSV" "$OUT_DIR/$TEST_NAME/spike_trace_${ITER}.csv"

    # Compare traces
    $COMPARE \
        --csv_file_1 "$OUT_DIR/$TEST_NAME/spike_trace_${ITER}.csv" \
        --csv_file_2 "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.csv" \
        --csv_name_1 spike --csv_name_2 core \
        > "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" 2>&1 || true

    # Also copy results to out_2026-03-02 so regression_summary.py picks them up
    cp "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.csv" "$TEST_DIR/core_trace_${ITER}.csv"
    cp "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.log" "$TEST_DIR/core_trace_${ITER}.log"
    cp "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" "$TEST_DIR/diff_${ITER}.log"

    # Check result
    RESULT=$(grep -oP '\[(PASSED|FAILED)\]' "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" | head -1)
    MATCHED=$(grep -oP '\d+ matched' "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" | head -1)

    if [ "$RESULT" = "[PASSED]" ]; then
        echo "  ✓ Iteration $ITER: PASSED ($MATCHED)"
        RESULTS="$RESULTS\nTest $ITER: PASSED ($MATCHED)"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        echo "  ✗ Iteration $ITER: FAILED ($MATCHED)"
        grep "Mismatch\[" -A 2 "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" 2>/dev/null | head -9
        RESULTS="$RESULTS\nTest $ITER: FAILED ($MATCHED)"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
done

echo ""
echo "========================================="
echo "  REGRESSION SUMMARY"
echo "========================================="
echo -e "$RESULTS"
echo ""
echo "  PASSED: $PASS_COUNT / 10"
echo "  FAILED: $FAIL_COUNT / 10"
echo "========================================="

if [ $FAIL_COUNT -eq 0 ]; then
    echo "  ALL TESTS PASSED!"
else
    echo "  SOME TESTS FAILED - check diff logs"
fi
