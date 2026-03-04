#!/bin/bash
# Regression v4 - with debug print fix (no more per-clock $display spam)
set -e

cd /home/icdesign/Concordia-2/Concordia-2/src

export SYNOPSYS_HOME=/home/icdesign/synopsys
export VCS_HOME=$SYNOPSYS_HOME/vcs/V-2023.12-1
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export LM_LICENSE_FILE=$SNPSLMD_LICENSE_FILE
export PATH=$VCS_HOME/bin:$SYNOPSYS_HOME/verdi/V-2023.12-1/bin:$PATH

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
RESULTS_DIR="/home/icdesign/Concordia-2/Concordia-2/regression_results_v4_${TIMESTAMP}"
mkdir -p "$RESULTS_DIR"

echo "=== Regression v4 started at $(date) ===" | tee "$RESULTS_DIR/regression_v4.log"
echo "Results dir: $RESULTS_DIR" | tee -a "$RESULTS_DIR/regression_v4.log"

# Step 1: Compile
echo "" | tee -a "$RESULTS_DIR/regression_v4.log"
echo "=== COMPILING ===" | tee -a "$RESULTS_DIR/regression_v4.log"
COMPILE_START=$(date +%s)

vcs -full64 -sverilog \
  +incdir+soc/core +incdir+soc +incdir+soc/debug +incdir+soc/uncore \
  +define+VCS_SIM +define+tracer \
  -f filelist.f \
  tb_top.sv \
  -o simv_v4 \
  -l "$RESULTS_DIR/compile.log" \
  2>&1 | tail -20

COMPILE_END=$(date +%s)
COMPILE_TIME=$((COMPILE_END - COMPILE_START))
echo "Compile time: ${COMPILE_TIME}s" | tee -a "$RESULTS_DIR/regression_v4.log"

if [ ! -f simv_v4 ]; then
  echo "ERROR: Compilation failed!" | tee -a "$RESULTS_DIR/regression_v4.log"
  exit 1
fi

echo "Compile SUCCESS" | tee -a "$RESULTS_DIR/regression_v4.log"

# Step 2: Prepare test data
TESTS_DIR="/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-02-04"
TEST_NAME="riscv_arithmetic_basic_test"
NUM_ITER=3

echo "" | tee -a "$RESULTS_DIR/regression_v4.log"
echo "=== TEST SETUP ===" | tee -a "$RESULTS_DIR/regression_v4.log"
echo "Test: $TEST_NAME, Iterations: $NUM_ITER" | tee -a "$RESULTS_DIR/regression_v4.log"

# Step 3: Run iterations
for iter in $(seq 0 $((NUM_ITER - 1))); do
  echo "" | tee -a "$RESULTS_DIR/regression_v4.log"
  echo "=== ITERATION $iter ===" | tee -a "$RESULTS_DIR/regression_v4.log"
  
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  mkdir -p "$ITER_DIR"
  
  # Get ELF and convert to hex
  ELF_FILE="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}.o"
  if [ ! -f "$ELF_FILE" ]; then
    echo "ERROR: ELF not found: $ELF_FILE" | tee -a "$RESULTS_DIR/regression_v4.log"
    continue
  fi
  
  # Convert ELF to hex files
  /opt/riscv/bin/riscv64-unknown-elf-objcopy -O verilog "$ELF_FILE" "$ITER_DIR/test.hex"
  python3 scripts/gen_formatted_hex.py "$ITER_DIR/test.hex" "$ITER_DIR" 2>&1 || {
    echo "ERROR: gen_formatted_hex.py failed for iter $iter" | tee -a "$RESULTS_DIR/regression_v4.log"
    continue
  }
  
  # Check hex files exist
  if [ ! -f "$ITER_DIR/inst_formatted.hex" ] || [ ! -f "$ITER_DIR/data_formatted.hex" ]; then
    echo "ERROR: Hex files not generated for iter $iter" | tee -a "$RESULTS_DIR/regression_v4.log"
    continue
  fi
  
  # Run simulation
  SIM_START=$(date +%s)
  echo "Starting sim iter $iter at $(date)" | tee -a "$RESULTS_DIR/regression_v4.log"
  
  timeout 120 ./simv_v4 \
    +IMEM_HEX="$ITER_DIR/inst_formatted.hex" \
    +DMEM_HEX="$ITER_DIR/data_formatted.hex" \
    +vcs+nostdout \
    -l "$ITER_DIR/sim.log" \
    2>&1 || true
  
  SIM_END=$(date +%s)
  SIM_TIME=$((SIM_END - SIM_START))
  echo "Sim time: ${SIM_TIME}s" | tee -a "$RESULTS_DIR/regression_v4.log"
  
  # Check results
  if [ -f "$ITER_DIR/sim.log" ]; then
    SIM_SIZE=$(wc -c < "$ITER_DIR/sim.log")
    SIM_LINES=$(wc -l < "$ITER_DIR/sim.log")
    echo "sim.log: ${SIM_LINES} lines, ${SIM_SIZE} bytes" | tee -a "$RESULTS_DIR/regression_v4.log"
    
    # Check for finish
    if grep -q '\$finish' "$ITER_DIR/sim.log"; then
      echo "RESULT: FINISHED" | tee -a "$RESULTS_DIR/regression_v4.log"
    elif [ $SIM_TIME -ge 119 ]; then
      echo "RESULT: TIMEOUT" | tee -a "$RESULTS_DIR/regression_v4.log"
    else
      echo "RESULT: COMPLETED (exit)" | tee -a "$RESULTS_DIR/regression_v4.log"
    fi
    
    # Show tail of sim log
    echo "--- tail of sim.log ---" | tee -a "$RESULTS_DIR/regression_v4.log"
    tail -20 "$ITER_DIR/sim.log" | tee -a "$RESULTS_DIR/regression_v4.log"
    echo "--- end tail ---" | tee -a "$RESULTS_DIR/regression_v4.log"
  else
    echo "RESULT: NO LOG" | tee -a "$RESULTS_DIR/regression_v4.log"
  fi
  
  # Copy trace if it exists
  if [ -f "trace_core_00000001.log" ]; then
    cp trace_core_00000001.log "$ITER_DIR/"
    TRACE_LINES=$(wc -l < "$ITER_DIR/trace_core_00000001.log")
    echo "Trace: ${TRACE_LINES} lines" | tee -a "$RESULTS_DIR/regression_v4.log"
  else
    echo "WARNING: No trace file generated" | tee -a "$RESULTS_DIR/regression_v4.log"
  fi
done

# Step 4: Summary
echo "" | tee -a "$RESULTS_DIR/regression_v4.log"
echo "=== REGRESSION SUMMARY ===" | tee -a "$RESULTS_DIR/regression_v4.log"
echo "Completed at $(date)" | tee -a "$RESULTS_DIR/regression_v4.log"

# Count results
for iter in $(seq 0 $((NUM_ITER - 1))); do
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  if [ -f "$ITER_DIR/sim.log" ]; then
    if grep -q '\$finish' "$ITER_DIR/sim.log"; then
      echo "Iter $iter: FINISHED" | tee -a "$RESULTS_DIR/regression_v4.log"
    elif grep -q 'TIMEOUT' "$RESULTS_DIR/regression_v4.log"; then
      echo "Iter $iter: TIMEOUT" | tee -a "$RESULTS_DIR/regression_v4.log"
    else
      echo "Iter $iter: COMPLETED" | tee -a "$RESULTS_DIR/regression_v4.log"
    fi
  else
    echo "Iter $iter: NO OUTPUT" | tee -a "$RESULTS_DIR/regression_v4.log"
  fi
done

echo "" | tee -a "$RESULTS_DIR/regression_v4.log"
echo "=== DONE ===" | tee -a "$RESULTS_DIR/regression_v4.log"
