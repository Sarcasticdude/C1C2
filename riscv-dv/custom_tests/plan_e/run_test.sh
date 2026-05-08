#!/bin/bash
# Run a Plan E test on the existing simv (no simv rebuild).
# Usage: ./run_test.sh <test_name_without_S> [+simv_plusarg=...]...
# Compiles riscv-dv/custom_tests/plan_e/<name>.S, formats hex, runs simv,
# extracts reg_file[03] (gp) from the log. Any args after the test name
# are passed verbatim to simv (use this for +plic_inject_source=N etc).
set -e
NAME=$1
shift
SIMV_ARGS="$@"
DV=/mnt/storage/hammad/Concordia-2/riscv-dv
SRC=/mnt/storage/hammad/Concordia-2/src
OUT=$DV/out_plan_e
GCC=riscv64-unknown-linux-gnu-gcc
OBJC=riscv64-unknown-linux-gnu-objcopy
mkdir -p $OUT
$GCC -march=rv64imac_zicsr_zifencei -mabi=lp64 -static -mcmodel=medany \
  -fvisibility=hidden -nostdlib -nostartfiles \
  -T$DV/scripts/link.ld $DV/custom_tests/plan_e/$NAME.S -o $OUT/$NAME.elf
$OBJC -O verilog -j .text $OUT/$NAME.elf $OUT/$NAME.inst.hex
$OBJC -O verilog -j .data $OUT/$NAME.elf $OUT/$NAME.data.hex
python3 $DV/scripts/convert_hex_byte.py $OUT/$NAME.inst.hex $SRC/tb/inst_formatted.hex
python3 $DV/scripts/convert_hex_byte.py $OUT/$NAME.data.hex $SRC/tb/data_formatted.hex
cd $SRC
SIMV_BIN=${SIMV_BIN:-./simv}
echo "=== Running $NAME on $SIMV_BIN ==="
$SIMV_BIN $SIMV_ARGS > $OUT/$NAME.simlog 2>&1 &
SIMV_PID=$!
# Tail the log so we have visibility, but don't block forever
( while kill -0 $SIMV_PID 2>/dev/null; do
    if grep -q "Register File Contents" $OUT/$NAME.simlog 2>/dev/null; then
      kill $SIMV_PID 2>/dev/null
      break
    fi
    sleep 5
  done ) &
WAITER=$!
wait $SIMV_PID 2>/dev/null
kill $WAITER 2>/dev/null || true
echo "=== Result ==="
GP=$(grep "reg_file\[03\]" $OUT/$NAME.simlog | head -1)
echo "$GP"
echo "$NAME : $GP"
