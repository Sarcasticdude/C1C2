#!/bin/bash
# Regression v4c - with -top tb_top to fix unconnected interface port errors
set -e

cd /home/icdesign/Concordia-2/Concordia-2/src

export SYNOPSYS_HOME=/home/icdesign/synopsys
export VCS_HOME=$SYNOPSYS_HOME/vcs/V-2023.12-1
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export LM_LICENSE_FILE=$SNPSLMD_LICENSE_FILE
export PATH=$VCS_HOME/bin:$SYNOPSYS_HOME/verdi/V-2023.12-1/bin:$PATH

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
RESULTS_DIR="/home/icdesign/Concordia-2/Concordia-2/regression_results_v4c_${TIMESTAMP}"
mkdir -p "$RESULTS_DIR"

echo "=== Regression v4c started at $(date) ===" | tee "$RESULTS_DIR/regression.log"

# Clean stale artifacts
rm -rf csrc simv_v4c simv_v4c.daidir

# Compile - use filelist.f (has tb_top.sv, defines, etc) + -top tb_top
echo "=== COMPILING ===" | tee -a "$RESULTS_DIR/regression.log"
COMPILE_START=$(date +%s)

vcs -full64 \
  +incdir+soc/core +incdir+soc +incdir+soc/debug +incdir+soc/uncore \
  -f filelist.f \
  -top tb_top \
  -o simv_v4c \
  -l "$RESULTS_DIR/compile.log" \
  2>&1 | tail -5

COMPILE_END=$(date +%s)
echo "Compile time: $((COMPILE_END - COMPILE_START))s" | tee -a "$RESULTS_DIR/regression.log"

if [ ! -f simv_v4c ]; then
  echo "ERROR: Compilation failed!" | tee -a "$RESULTS_DIR/regression.log"
  grep -i 'error' "$RESULTS_DIR/compile.log" | head -20 | tee -a "$RESULTS_DIR/regression.log"
  exit 1
fi
echo "Compile SUCCESS" | tee -a "$RESULTS_DIR/regression.log"

# Test setup
TESTS_DIR="/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-02-04"
TEST_NAME="riscv_arithmetic_basic_test"
NUM_ITER=3

echo "Test: $TEST_NAME, Iterations: $NUM_ITER" | tee -a "$RESULTS_DIR/regression.log"

# Run iterations
for iter in $(seq 0 $((NUM_ITER - 1))); do
  echo "" | tee -a "$RESULTS_DIR/regression.log"
  echo "=== ITERATION $iter ===" | tee -a "$RESULTS_DIR/regression.log"
  
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  mkdir -p "$ITER_DIR"
  
  ELF_FILE="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}.o"
  if [ ! -f "$ELF_FILE" ]; then
    echo "ERROR: ELF not found: $ELF_FILE" | tee -a "$RESULTS_DIR/regression.log"
    continue
  fi
  
  # Convert ELF to hex
  /opt/riscv/bin/riscv64-unknown-elf-objcopy -O verilog "$ELF_FILE" "$ITER_DIR/test.hex"
  python3 scripts/gen_formatted_hex.py "$ITER_DIR/test.hex" "$ITER_DIR" 2>&1 || {
    echo "ERROR: gen_formatted_hex failed" | tee -a "$RESULTS_DIR/regression.log"
    continue
  }
  
  if [ ! -f "$ITER_DIR/inst_formatted.hex" ]; then
    echo "ERROR: No hex files" | tee -a "$RESULTS_DIR/regression.log"
    continue
  fi
  
  # Run sim with 120s timeout
  SIM_START=$(date +%s)
  echo "Starting sim at $(date)" | tee -a "$RESULTS_DIR/regression.log"
  
  timeout 120 ./simv_v4c \
    +IMEM_HEX="$ITER_DIR/inst_formatted.hex" \
    +DMEM_HEX="$ITER_DIR/data_formatted.hex" \
    +vcs+nostdout \
    -l "$ITER_DIR/sim.log" \
    2>&1 || true
  
  SIM_END=$(date +%s)
  SIM_TIME=$((SIM_END - SIM_START))
  echo "Sim time: ${SIM_TIME}s" | tee -a "$RESULTS_DIR/regression.log"
  
  if [ -f "$ITER_DIR/sim.log" ]; then
    SIM_LINES=$(wc -l < "$ITER_DIR/sim.log")
    echo "sim.log: ${SIM_LINES} lines" | tee -a "$RESULTS_DIR/regression.log"
    
    if grep -q '\$finish' "$ITER_DIR/sim.log"; then
      echo "RESULT: FINISHED" | tee -a "$RESULTS_DIR/regression.log"
    elif [ $SIM_TIME -ge 119 ]; then
      echo "RESULT: TIMEOUT" | tee -a "$RESULTS_DIR/regression.log"
    else
      echo "RESULT: COMPLETED" | tee -a "$RESULTS_DIR/regression.log"
    fi
    
    echo "--- tail ---" | tee -a "$RESULTS_DIR/regression.log"
    tail -20 "$ITER_DIR/sim.log" | tee -a "$RESULTS_DIR/regression.log"
  else
    echo "RESULT: NO LOG" | tee -a "$RESULTS_DIR/regression.log"
  fi
  
  # Copy trace
  if [ -f "trace_core_00000001.log" ]; then
    cp trace_core_00000001.log "$ITER_DIR/"
    echo "Trace: $(wc -l < "$ITER_DIR/trace_core_00000001.log") lines" | tee -a "$RESULTS_DIR/regression.log"
  fi
done

# Trace comparison
echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== TRACE COMPARISON ===" | tee -a "$RESULTS_DIR/regression.log"
for iter in $(seq 0 $((NUM_ITER - 1))); do
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  TRACE="$ITER_DIR/trace_core_00000001.log"
  [ ! -f "$TRACE" ] && { echo "Iter $iter: No trace" | tee -a "$RESULTS_DIR/regression.log"; continue; }
  
  python3 scripts/core_log_to_trace_csv.py --log "$TRACE" --csv "$ITER_DIR/core_trace.csv" 2>&1 || true
  
  SPIKE_CSV="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}_spike.csv"
  if [ ! -f "$SPIKE_CSV" ]; then
    SPIKE_LOG="$TESTS_DIR/${TEST_NAME}/asm_test/${TEST_NAME}_${iter}.log"
    [ -f "$SPIKE_LOG" ] && python3 scripts/spike_log_to_trace_csv.py --log "$SPIKE_LOG" --csv "$ITER_DIR/spike_trace.csv" 2>&1 || true
    SPIKE_CSV="$ITER_DIR/spike_trace.csv"
  fi
  
  if [ -f "$SPIKE_CSV" ] && [ -f "$ITER_DIR/core_trace.csv" ]; then
    python3 scripts/instr_trace_compare.py --core_trace "$ITER_DIR/core_trace.csv" --spike_trace "$SPIKE_CSV" --output "$ITER_DIR/compare.txt" 2>&1 | tee -a "$RESULTS_DIR/regression.log" || true
    [ -f "$ITER_DIR/compare.txt" ] && head -5 "$ITER_DIR/compare.txt" | tee -a "$RESULTS_DIR/regression.log"
  else
    echo "Iter $iter: Missing traces for comparison" | tee -a "$RESULTS_DIR/regression.log"
  fi
done

echo "" | tee -a "$RESULTS_DIR/regression.log"
echo "=== SUMMARY ===" | tee -a "$RESULTS_DIR/regression.log"
for iter in $(seq 0 $((NUM_ITER - 1))); do
  ITER_DIR="$RESULTS_DIR/iter_${iter}"
  if [ -f "$ITER_DIR/sim.log" ] && grep -q '\$finish' "$ITER_DIR/sim.log"; then
    echo "Iter $iter: PASS" | tee -a "$RESULTS_DIR/regression.log"
  else
    echo "Iter $iter: FAIL" | tee -a "$RESULTS_DIR/regression.log"
  fi
done
echo "=== DONE ===" | tee -a "$RESULTS_DIR/regression.log"
