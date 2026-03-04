#!/bin/bash
# Regression v4b - fixed compile command (don't duplicate files from filelist.f)
set -e

cd /home/icdesign/Concordia-2/Concordia-2/src

export SYNOPSYS_HOME=/home/icdesign/synopsys
export VCS_HOME=$SYNOPSYS_HOME/vcs/V-2023.12-1
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export LM_LICENSE_FILE=$SNPSLMD_LICENSE_FILE
export PATH=$VCS_HOME/bin:$SYNOPSYS_HOME/verdi/V-2023.12-1/bin:$PATH

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
RESULTS_DIR="/home/icdesign/Concordia-2/Concordia-2/regression_results_v4b_${TIMESTAMP}"
mkdir -p "$RESULTS_DIR"

echo "=== Regression v4b started at $(date) ===" | tee "$RESULTS_DIR/regression.log"
echo "Results dir: $RESULTS_DIR" | tee -a "$RESULTS_DIR/regression.log"

# Step 1: Clean old build artifacts
echo "Cleaning old build artifacts..." | tee -a "$RESULTS_DIR/regression.log"
rm -rf csrc simv_v4b simv_v4b.daidir

# Step 2: Compile - filelist.f already has tb_top.sv, +define+VCS_SIM, +define+tracer
echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== COMPILING ===" | tee -a "$RESULTS_DIR/regression.log"
COMPILE_START=$(date +%s)

vcs -full64 \
  +incdir+soc/core +incdir+soc +incdir+soc/debug +incdir+soc/uncore \
  -f filelist.f \
  -o simv_v4b \
  -l "$RESULTS_DIR/compile.log" \
  +error+100 \
  2>&1 | tail -20

COMPILE_END=$(date +%s)
COMPILE_TIME=$((COMPILE_END - COMPILE_START))
echo "Compile time: ${COMPILE_TIME}s" | tee -a "$RESULTS_DIR/regression.log"

if [ ! -f simv_v4b ]; then
  echo "ERROR: Compilation failed!" | tee -a "$RESULTS_DIR/regression.log"
  # Show errors
  grep -i 'error' "$RESULTS_DIR/compile.log" | head -20 | tee -a "$RESULTS_DIR/regression.log"
  exit 1
fi

echo "Compile SUCCESS" | tee -a "$RESULTS_DIR/regression.log"

# Step 3: Prepare test data
TESTS_DIR="/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-02-04"
TEST_NAME="riscv_arithmetic_basic_test"
NUM_ITER=3

echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== TEST SETUP ===" | tee -a "$RESULTS_DIR/regression.log"
echo "Test: $TEST_NAME, Iterations: $NUM_ITER" | tee -a "$RESULTS_DIR/regression.log"

# Step 4: Run iterations
for iter in $(seq 0 $((NUM_ITER - 1))); do
  echo "" | tee -a "$RESULTS_DIR/regression.log"
  echo "=== ITERATION $iter ===" | tee -a "$RESULTS_DIR/regression.log"
  
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  mkdir -p "$ITER_DIR"
  
  # Get ELF and convert to hex
  ELF_FILE="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}.o"
  if [ ! -f "$ELF_FILE" ]; then
    echo "ERROR: ELF not found: $ELF_FILE" | tee -a "$RESULTS_DIR/regression.log"
    continue
  fi
  
  # Convert ELF to hex files
  /opt/riscv/bin/riscv64-unknown-elf-objcopy -O verilog "$ELF_FILE" "$ITER_DIR/test.hex"
  python3 scripts/gen_formatted_hex.py "$ITER_DIR/test.hex" "$ITER_DIR" 2>&1 || {
    echo "ERROR: gen_formatted_hex.py failed for iter $iter" | tee -a "$RESULTS_DIR/regression.log"
    continue
  }
  
  # Check hex files exist
  if [ ! -f "$ITER_DIR/inst_formatted.hex" ] || [ ! -f "$ITER_DIR/data_formatted.hex" ]; then
    echo "ERROR: Hex files not generated for iter $iter" | tee -a "$RESULTS_DIR/regression.log"
    continue
  fi
  
  # Run simulation with 120s timeout
  SIM_START=$(date +%s)
  echo "Starting sim iter $iter at $(date)" | tee -a "$RESULTS_DIR/regression.log"
  
  timeout 120 ./simv_v4b \
    +IMEM_HEX="$ITER_DIR/inst_formatted.hex" \
    +DMEM_HEX="$ITER_DIR/data_formatted.hex" \
    +vcs+nostdout \
    -l "$ITER_DIR/sim.log" \
    2>&1 || true
  
  SIM_END=$(date +%s)
  SIM_TIME=$((SIM_END - SIM_START))
  echo "Sim time: ${SIM_TIME}s" | tee -a "$RESULTS_DIR/regression.log"
  
  # Check results
  if [ -f "$ITER_DIR/sim.log" ]; then
    SIM_SIZE=$(wc -c < "$ITER_DIR/sim.log")
    SIM_LINES=$(wc -l < "$ITER_DIR/sim.log")
    echo "sim.log: ${SIM_LINES} lines, ${SIM_SIZE} bytes" | tee -a "$RESULTS_DIR/regression.log"
    
    # Check for finish
    if grep -q '\$finish' "$ITER_DIR/sim.log"; then
      echo "RESULT: FINISHED" | tee -a "$RESULTS_DIR/regression.log"
    elif [ $SIM_TIME -ge 119 ]; then
      echo "RESULT: TIMEOUT" | tee -a "$RESULTS_DIR/regression.log"
    else
      echo "RESULT: COMPLETED (exit)" | tee -a "$RESULTS_DIR/regression.log"
    fi
    
    # Show tail of sim log
    echo "--- tail sim.log ---" | tee -a "$RESULTS_DIR/regression.log"
    tail -30 "$ITER_DIR/sim.log" | tee -a "$RESULTS_DIR/regression.log"
    echo "--- end ---" | tee -a "$RESULTS_DIR/regression.log"
  else
    echo "RESULT: NO LOG" | tee -a "$RESULTS_DIR/regression.log"
  fi
  
  # Copy trace if it exists
  if [ -f "trace_core_00000001.log" ]; then
    cp trace_core_00000001.log "$ITER_DIR/"
    TRACE_LINES=$(wc -l < "$ITER_DIR/trace_core_00000001.log")
    echo "Trace: ${TRACE_LINES} lines" | tee -a "$RESULTS_DIR/regression.log"
  else
    echo "WARNING: No trace file generated" | tee -a "$RESULTS_DIR/regression.log"
  fi
done

# Step 5: Trace comparison (if available)
echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== TRACE COMPARISON ===" | tee -a "$RESULTS_DIR/regression.log"

for iter in $(seq 0 $((NUM_ITER - 1))); do
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  TRACE_FILE="$ITER_DIR/trace_core_00000001.log"
  
  if [ ! -f "$TRACE_FILE" ]; then
    echo "Iter $iter: No trace to compare" | tee -a "$RESULTS_DIR/regression.log"
    continue
  fi
  
  # Convert core trace to CSV
  python3 scripts/core_log_to_trace_csv.py \
    --log "$TRACE_FILE" \
    --csv "$ITER_DIR/core_trace.csv" \
    2>&1 || echo "Iter $iter: core trace conversion failed" | tee -a "$RESULTS_DIR/regression.log"
  
  # Find spike trace
  SPIKE_CSV="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}_spike.csv"
  if [ ! -f "$SPIKE_CSV" ]; then
    # Try spike log conversion
    SPIKE_LOG="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}.log"
    if [ -f "$SPIKE_LOG" ]; then
      python3 scripts/spike_log_to_trace_csv.py \
        --log "$SPIKE_LOG" \
        --csv "$ITER_DIR/spike_trace.csv" \
        2>&1 || true
      SPIKE_CSV="$ITER_DIR/spike_trace.csv"
    fi
  fi
  
  if [ -f "$SPIKE_CSV" ] && [ -f "$ITER_DIR/core_trace.csv" ]; then
    python3 scripts/instr_trace_compare.py \
      --core_trace "$ITER_DIR/core_trace.csv" \
      --spike_trace "$SPIKE_CSV" \
      --output "$ITER_DIR/compare_result.txt" \
      2>&1 | tee -a "$RESULTS_DIR/regression.log" || true
    
    if [ -f "$ITER_DIR/compare_result.txt" ]; then
      head -5 "$ITER_DIR/compare_result.txt" | tee -a "$RESULTS_DIR/regression.log"
    fi
  else
    echo "Iter $iter: Missing trace files for comparison" | tee -a "$RESULTS_DIR/regression.log"
  fi
done

# Step 6: Summary
echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== REGRESSION SUMMARY ===" | tee -a "$RESULTS_DIR/regression.log"
echo "Completed at $(date)" | tee -a "$RESULTS_DIR/regression.log"

for iter in $(seq 0 $((NUM_ITER - 1))); do
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  if [ -f "$ITER_DIR/sim.log" ]; then
    if grep -q '\$finish' "$ITER_DIR/sim.log"; then
      STATUS="FINISHED"
    else
      STATUS="OTHER"
    fi
  else
    STATUS="NO_OUTPUT"
  fi
  echo "Iter $iter: $STATUS" | tee -a "$RESULTS_DIR/regression.log"
done

echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== DONE ===" | tee -a "$RESULTS_DIR/regression.log"
