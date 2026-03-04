#!/bin/bash
# Run full regression: build verilator sim, run 10 iterations, trace, compare, summarize
set -e

PROJ_DIR="/mnt/d/Concordia-2/Concordia-2"
SRC_DIR="$PROJ_DIR/src"
DV_DIR="$PROJ_DIR/riscv-dv"
TEST_DIR="$DV_DIR/out_2026-03-02/riscv_mmu_stress_test"
ASM_DIR="$TEST_DIR/asm_test"
SCRIPTS_DIR="$SRC_DIR/scripts"
TB_DIR="$SRC_DIR/tb"
OUT_DIR="$SRC_DIR/tb/results/regression"
ITER=10
TEST_NAME="riscv_mmu_stress_test"
CONVERT_HEX_BYTE="python3 $DV_DIR/scripts/convert_hex_byte.py"
CORE_LOG_2_CSV="python3 $SRC_DIR/scripts/core_log_to_trace_csv.py"
COMPARE="python3 $SRC_DIR/scripts/instr_trace_compare.py"

# Create output directory
mkdir -p "$OUT_DIR/$TEST_NAME"

# Step 1: Build the Verilator simulator
echo "========================================="
echo "  Building Verilator simulator..."
echo "========================================="
cd "$SRC_DIR"
make -f verilator.mk build_verilator_sim 2>&1 | tail -5
echo "Build complete."

# Step 2: Run all 10 iterations
echo ""
echo "========================================="
echo "  Running 10 test iterations..."
echo "========================================="

PASS_COUNT=0
FAIL_COUNT=0

for i in $(seq 0 $((ITER-1))); do
    echo ""
    echo "--- Iteration $i ---"
    
    # Generate hex files from ELF
    OBJ_FILE="$ASM_DIR/${TEST_NAME}_${i}.o"
    if [ ! -f "$OBJ_FILE" ]; then
        echo "ERROR: Missing $OBJ_FILE"
        continue
    fi
    
    objcopy -O verilog -j .text "$OBJ_FILE" "$OUT_DIR/inst.hex"
    objcopy -O verilog -j .data "$OBJ_FILE" "$OUT_DIR/data.hex"
    
    $CONVERT_HEX_BYTE "$OUT_DIR/inst.hex" "$OUT_DIR/inst_conv.hex"
    $CONVERT_HEX_BYTE "$OUT_DIR/data.hex" "$OUT_DIR/data_conv.hex"
    
    cp "$OUT_DIR/inst_conv.hex" "$TB_DIR/inst_formatted.hex"
    cp "$OUT_DIR/data_conv.hex" "$TB_DIR/data_formatted.hex"
    
    # Run simulation
    cd "$SRC_DIR"
    timeout 120 ./obj_dir/Vtb_top > "$OUT_DIR/$TEST_NAME/verilator_${i}.log" 2>&1 || true
    
    # Check for trace log
    TRACE_LOG="$SRC_DIR/trace_core_00000001.log"
    if [ ! -f "$TRACE_LOG" ]; then
        echo "ERROR: Missing trace log for iteration $i"
        continue
    fi
    
    cp "$TRACE_LOG" "$OUT_DIR/$TEST_NAME/core_trace_${i}.log"
    
    # Convert to CSV
    $CORE_LOG_2_CSV \
        --log "$OUT_DIR/$TEST_NAME/core_trace_${i}.log" \
        --csv "$OUT_DIR/$TEST_NAME/core_trace_${i}.csv" 2>/dev/null || {
        echo "ERROR: CSV conversion failed for iteration $i"
        continue
    }
    
    # Copy spike trace
    SPIKE_CSV="$TEST_DIR/spike_trace_${i}.csv"
    if [ ! -f "$SPIKE_CSV" ]; then
        echo "ERROR: Missing spike trace for iteration $i"
        continue
    fi
    cp "$SPIKE_CSV" "$OUT_DIR/$TEST_NAME/spike_trace_${i}.csv"
    
    # Compare
    $COMPARE \
        --csv_file_1 "$OUT_DIR/$TEST_NAME/spike_trace_${i}.csv" \
        --csv_file_2 "$OUT_DIR/$TEST_NAME/core_trace_${i}.csv" \
        --csv_name_1 spike --csv_name_2 core \
        > "$OUT_DIR/$TEST_NAME/diff_${i}.log" 2>&1 || true
    
    # Check result
    RESULT=$(grep -oP '\[(PASSED|FAILED)\]' "$OUT_DIR/$TEST_NAME/diff_${i}.log" | head -1)
    MATCHED=$(grep -oP '\d+ matched' "$OUT_DIR/$TEST_NAME/diff_${i}.log" | head -1)
    
    if [ "$RESULT" = "[PASSED]" ]; then
        echo "  Iteration $i: PASSED ($MATCHED)"
        PASS_COUNT=$((PASS_COUNT + 1))
    else
        echo "  Iteration $i: FAILED ($MATCHED)"
        FAIL_COUNT=$((FAIL_COUNT + 1))
        # Show first mismatch
        grep "Mismatch\[1\]" -A 2 "$OUT_DIR/$TEST_NAME/diff_${i}.log" 2>/dev/null || true
    fi
done

echo ""
echo "========================================="
echo "  SUMMARY: $PASS_COUNT passed, $FAIL_COUNT failed out of $ITER"
echo "========================================="
echo ""

# Print summary table
printf "%-25s %9s %6s %6s   %s\n" "Test" "Iteration" "Status" "Count" "Log File"
for i in $(seq 0 $((ITER-1))); do
    DIFF_FILE="$OUT_DIR/$TEST_NAME/diff_${i}.log"
    if [ -f "$DIFF_FILE" ]; then
        RESULT=$(grep -oP '\[(PASSED|FAILED)\]' "$DIFF_FILE" | head -1 | tr -d '[]')
        COUNT=$(grep -oP '\d+ matched' "$DIFF_FILE" | grep -oP '\d+' | head -1)
        printf "%-25s %9d %6s %6s   %s\n" "$TEST_NAME" "$i" "$RESULT" "$COUNT" "diff_${i}.log"
    fi
done

if [ $FAIL_COUNT -eq 0 ]; then
    echo ""
    echo "ALL $ITER TESTS PASSED!"
    exit 0
else
    echo ""
    echo "$FAIL_COUNT TESTS FAILED"
    exit 1
fi
