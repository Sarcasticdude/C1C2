#!/bin/bash
# Quick sim test - single iteration to verify compilation + sim work
set -e

cd /home/icdesign/Concordia-2/Concordia-2/src

export SYNOPSYS_HOME=/home/icdesign/synopsys
export VCS_HOME=$SYNOPSYS_HOME/vcs/V-2023.12-1
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export LM_LICENSE_FILE=$SNPSLMD_LICENSE_FILE
export PATH=$VCS_HOME/bin:$SYNOPSYS_HOME/verdi/V-2023.12-1/bin:$PATH

RESULTS_DIR="/home/icdesign/Concordia-2/Concordia-2/regression_quick"
mkdir -p "$RESULTS_DIR"

echo "=== Quick test started at $(date) ==="

# Use existing simv_v4c (already compiled)
if [ ! -f simv_v4c ]; then
  echo "ERROR: simv_v4c not found"
  exit 1
fi

# Use riscv_mmu_stress_test_0 from out_2026-02-04
TESTS_DIR="/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-02-04"
TEST_NAME="riscv_mmu_stress_test"
ELF_FILE="$TESTS_DIR/$TEST_NAME/asm_test/${TEST_NAME}_0.o"

echo "ELF: $ELF_FILE"
ls -la "$ELF_FILE"

ITER_DIR="$RESULTS_DIR/iter_0"
mkdir -p "$ITER_DIR"

# Convert ELF to hex
/opt/riscv/bin/riscv64-unknown-elf-objcopy -O verilog "$ELF_FILE" "$ITER_DIR/test.hex"
python3 scripts/gen_formatted_hex.py "$ITER_DIR/test.hex" "$ITER_DIR" 2>&1
echo "Hex files:"
ls -la "$ITER_DIR"/*.hex

# Run sim with 60s timeout
echo "Starting sim at $(date)"
SIM_START=$(date +%s)

timeout 60 ./simv_v4c \
  +IMEM_HEX="$ITER_DIR/inst_formatted.hex" \
  +DMEM_HEX="$ITER_DIR/data_formatted.hex" \
  +vcs+nostdout \
  -l "$ITER_DIR/sim.log" \
  2>&1 || true

SIM_END=$(date +%s)
SIM_TIME=$((SIM_END - SIM_START))
echo "Sim time: ${SIM_TIME}s"

# Check results
if [ -f "$ITER_DIR/sim.log" ]; then
  SIM_LINES=$(wc -l < "$ITER_DIR/sim.log")
  echo "sim.log: ${SIM_LINES} lines"
  echo ""
  echo "=== First 30 lines ==="
  head -30 "$ITER_DIR/sim.log"
  echo ""
  echo "=== Last 30 lines ==="
  tail -30 "$ITER_DIR/sim.log"
  
  if grep -q '\$finish' "$ITER_DIR/sim.log"; then
    echo "RESULT: FINISHED"
  elif [ $SIM_TIME -ge 59 ]; then
    echo "RESULT: TIMEOUT"
  else
    echo "RESULT: COMPLETED"
  fi
else
  echo "RESULT: NO LOG"
fi

# Copy trace
if [ -f "trace_core_00000001.log" ]; then
  cp trace_core_00000001.log "$ITER_DIR/"
  echo "Trace: $(wc -l < "$ITER_DIR/trace_core_00000001.log") lines"
  echo "=== First 20 trace lines ==="
  head -20 "$ITER_DIR/trace_core_00000001.log"
fi

echo ""
echo "=== DONE at $(date) ==="
