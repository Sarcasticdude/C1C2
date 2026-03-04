#!/bin/bash
# Quick test v2 - correct hex paths and toolchain
set -e

cd /home/icdesign/Concordia-2/Concordia-2/src

export SYNOPSYS_HOME=/home/icdesign/synopsys
export VCS_HOME=$SYNOPSYS_HOME/vcs/V-2023.12-1
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export LM_LICENSE_FILE=$SNPSLMD_LICENSE_FILE
export PATH=$VCS_HOME/bin:$SYNOPSYS_HOME/verdi/V-2023.12-1/bin:/home/icdesign/riscv/bin:$PATH

RESULTS_DIR="/home/icdesign/Concordia-2/Concordia-2/regression_quick2"
mkdir -p "$RESULTS_DIR"

echo "=== Quick test v2 started at $(date) ==="

# Use existing simv_v4c
if [ ! -f simv_v4c ]; then
  echo "ERROR: simv_v4c not found - need to compile first"
  exit 1
fi

# Test with riscv_mmu_stress_test_0
TESTS_DIR="/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-02-04"
TEST_NAME="riscv_mmu_stress_test"
ELF_FILE="$TESTS_DIR/$TEST_NAME/asm_test/${TEST_NAME}_0.o"

echo "ELF: $ELF_FILE"

# Create temp dir for hex conversion
ITER_DIR="$RESULTS_DIR/iter_0"
mkdir -p "$ITER_DIR"

# Convert ELF to verilog hex
riscv64-unknown-elf-objcopy -O verilog "$ELF_FILE" "$ITER_DIR/test.hex"
echo "objcopy completed, hex size: $(wc -c < "$ITER_DIR/test.hex") bytes"

# Generate formatted hex files 
python3 scripts/gen_formatted_hex.py "$ITER_DIR/test.hex" "$ITER_DIR" 2>&1
echo "gen_formatted_hex completed"
ls -la "$ITER_DIR/"*formatted*.hex 2>/dev/null || echo "ERROR: No formatted hex files!"

# Copy formatted hex to tb/ directory (where the testbench expects them)
mkdir -p tb
cp "$ITER_DIR/inst_formatted.hex" tb/inst_formatted.hex
cp "$ITER_DIR/data_formatted.hex" tb/data_formatted.hex
echo "Hex files copied to tb/"

# Run sim with 60s timeout
echo ""
echo "Starting sim at $(date)"
SIM_START=$(date +%s)

timeout 60 ./simv_v4c \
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
  echo "=== First 20 lines ==="
  head -20 "$ITER_DIR/sim.log"
  
  echo ""
  echo "=== Last 20 lines ==="
  tail -20 "$ITER_DIR/sim.log"
  
  if grep -q '\$finish' "$ITER_DIR/sim.log"; then
    echo ""
    echo "RESULT: FINISHED"
  elif [ $SIM_TIME -ge 59 ]; then
    echo ""
    echo "RESULT: TIMEOUT (${SIM_TIME}s)"
  else
    echo ""
    echo "RESULT: COMPLETED (exit)"
  fi
  
  # Count AXI_MEM messages
  AXI_COUNT=$(grep -c 'AXI_MEM' "$ITER_DIR/sim.log" 2>/dev/null || echo 0)
  echo "AXI_MEM messages: $AXI_COUNT"
  
  # Show AXI_MEM messages if any
  if [ "$AXI_COUNT" -gt 0 ]; then
    echo "=== AXI_MEM messages (first 10) ==="
    grep 'AXI_MEM' "$ITER_DIR/sim.log" | head -10
  fi
else
  echo "RESULT: NO LOG"
fi

# Check trace
if [ -f "trace_core_00000001.log" ]; then
  cp trace_core_00000001.log "$ITER_DIR/"
  TRACE_LINES=$(wc -l < "$ITER_DIR/trace_core_00000001.log")
  echo ""
  echo "Trace: ${TRACE_LINES} lines"
  echo "=== First 10 trace lines ==="
  head -10 "$ITER_DIR/trace_core_00000001.log"
  echo "=== Last 10 trace lines ==="
  tail -10 "$ITER_DIR/trace_core_00000001.log"
else
  echo "WARNING: No trace file generated"
fi

echo ""
echo "=== DONE at $(date) ==="
