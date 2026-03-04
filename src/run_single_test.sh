#!/bin/bash
# Run a single test iteration on Verilator, generate VCD, compare trace
# Usage: bash run_single_test.sh <iteration_number>
#   e.g.: bash run_single_test.sh 3

set -e

ITER=${1:?Usage: bash run_single_test.sh <iteration_number>}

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

echo "========================================="
echo "  Running iteration $ITER"
echo "========================================="

# Generate hex files from ELF
OBJ_FILE="$ASM_DIR/${TEST_NAME}_${ITER}.o"
if [ ! -f "$OBJ_FILE" ]; then
    echo "ERROR: Missing $OBJ_FILE"
    exit 1
fi

riscv64-unknown-elf-objcopy -O verilog -j .text "$OBJ_FILE" "$OUT_DIR/inst.hex" 2>/dev/null || \
    objcopy -O verilog -j .text "$OBJ_FILE" "$OUT_DIR/inst.hex"
riscv64-unknown-elf-objcopy -O verilog -j .data "$OBJ_FILE" "$OUT_DIR/data.hex" 2>/dev/null || \
    objcopy -O verilog -j .data "$OBJ_FILE" "$OUT_DIR/data.hex"

$CONVERT_HEX_BYTE "$OUT_DIR/inst.hex" "$OUT_DIR/inst_conv.hex"
$CONVERT_HEX_BYTE "$OUT_DIR/data.hex" "$OUT_DIR/data_conv.hex"

cp "$OUT_DIR/inst_conv.hex" "$TB_DIR/inst_formatted.hex"
cp "$OUT_DIR/data_conv.hex" "$TB_DIR/data_formatted.hex"

# Run simulation with VCD trace
cd "$SRC_DIR"
echo "  Running Verilator simulation..."
timeout 120 ./obj_dir/Vtb_top > "$OUT_DIR/$TEST_NAME/verilator_${ITER}.log" 2>&1 || true

# Check for trace log
TRACE_LOG="$SRC_DIR/trace_core_00000001.log"
if [ ! -f "$TRACE_LOG" ]; then
    echo "ERROR: Missing trace log for iteration $ITER"
    exit 1
fi

cp "$TRACE_LOG" "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.log"

# Copy VCD if it exists (for GTKWave analysis)
if [ -f "$SRC_DIR/waveform.vcd" ]; then
    cp "$SRC_DIR/waveform.vcd" "$OUT_DIR/$TEST_NAME/waveform_${ITER}.vcd"
    echo "  VCD waveform saved to waveform_${ITER}.vcd"
fi

# Convert to CSV
$CORE_LOG_2_CSV \
    --log "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.log" \
    --csv "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.csv" 2>/dev/null || {
    echo "ERROR: CSV conversion failed for iteration $ITER"
    exit 1
}

# Get spike trace
SPIKE_CSV="$TEST_DIR/spike_trace_${ITER}.csv"
if [ ! -f "$SPIKE_CSV" ]; then
    echo "  Generating spike trace from spike log..."
    SPIKE_LOG="$TEST_DIR/spike_sim/${TEST_NAME}_${ITER}.log"
    if [ -f "$SPIKE_LOG" ]; then
        python3 "$SCRIPTS_DIR/spike_log_to_trace_csv.py" \
            --log "$SPIKE_LOG" \
            --csv "$SPIKE_CSV" 2>/dev/null || {
            echo "ERROR: Spike CSV conversion failed"
            exit 1
        }
    else
        echo "ERROR: Missing spike trace for iteration $ITER"
        exit 1
    fi
fi
cp "$SPIKE_CSV" "$OUT_DIR/$TEST_NAME/spike_trace_${ITER}.csv"

# Compare
echo "  Comparing traces..."
$COMPARE \
    --csv_file_1 "$OUT_DIR/$TEST_NAME/spike_trace_${ITER}.csv" \
    --csv_file_2 "$OUT_DIR/$TEST_NAME/core_trace_${ITER}.csv" \
    --csv_name_1 spike --csv_name_2 core \
    > "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" 2>&1 || true

# Check result
RESULT=$(grep -oP '\[(PASSED|FAILED)\]' "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" | head -1)
MATCHED=$(grep -oP '\d+ matched' "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" | head -1)

if [ "$RESULT" = "[PASSED]" ]; then
    echo ""
    echo "  ✓ Iteration $ITER: PASSED ($MATCHED)"
    echo ""
else
    echo ""
    echo "  ✗ Iteration $ITER: FAILED ($MATCHED)"
    echo ""
    echo "  First mismatches:"
    grep "Mismatch\[" -A 2 "$OUT_DIR/$TEST_NAME/diff_${ITER}.log" 2>/dev/null | head -12
    echo ""
    if [ -f "$OUT_DIR/$TEST_NAME/waveform_${ITER}.vcd" ]; then
        echo "  VCD available at: $OUT_DIR/$TEST_NAME/waveform_${ITER}.vcd"
    fi
fi
