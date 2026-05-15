#!/bin/bash
# Run a Plan E (or peripheral) test on the existing Verilator binary.
# Usage: ./run_test_verilator.sh <test_name_without_S> [+plusargs...]
#
# Compiles riscv-dv/custom_tests/plan_e/<name>.S, converts to verilog hex,
# copies into src/tb/inst_formatted.hex + src/tb/data_formatted.hex (where
# tb_mig_top's $readmemh expects them), then runs Vtb_mig_top with
# +sim_timeout=1000000 (Verilator outer cap). Prints gp from the log; PASS
# requires gp = 0x1.
#
# VERILATOR binary path: $REPO/src/obj_dir/Vtb_mig_top. Build it first with:
#   cd src && make -f verilator.mk build_verilator_sim
# (add EXTRA_VLOG_DEFINES=+define+PERIF_TEST if you want the peripheral
#  monitor $display lines).

set -e
NAME=$1
shift
SIMV_ARGS="$@"

REPO=$(cd "$(dirname "$0")/../../.." && pwd)
DV=$REPO/riscv-dv
SRC=$REPO/src
OUT=$DV/out_plan_e_verilator
GCC=riscv64-unknown-linux-gnu-gcc
OBJC=riscv64-unknown-linux-gnu-objcopy
SIM_BIN=$SRC/obj_dir/Vtb_mig_top

if [[ ! -x "$SIM_BIN" ]]; then
    echo "ERROR: $SIM_BIN not built. Run:"
    echo "    cd $SRC && make -f verilator.mk build_verilator_sim"
    exit 1
fi
if [[ -z "$NAME" ]]; then
    echo "Usage: $0 <test_name_without_S> [+plusargs...]"
    exit 1
fi

mkdir -p $OUT
echo "=== Compiling $NAME.S ==="
$GCC -march=rv64imac_zicsr_zifencei -mabi=lp64 -static -mcmodel=medany \
  -fvisibility=hidden -nostdlib -nostartfiles \
  -T$DV/scripts/link.ld $DV/custom_tests/plan_e/$NAME.S -o $OUT/$NAME.elf
$OBJC -O verilog -j .text $OUT/$NAME.elf $OUT/$NAME.inst.hex
$OBJC -O verilog -j .data $OUT/$NAME.elf $OUT/$NAME.data.hex
python3 $DV/scripts/convert_hex_byte.py $OUT/$NAME.inst.hex $SRC/tb/inst_formatted.hex
python3 $DV/scripts/convert_hex_byte.py $OUT/$NAME.data.hex $SRC/tb/data_formatted.hex

echo "=== Running $NAME on Verilator ==="
cd $SRC
# 5-min wall-clock cap so a runaway test doesn't pin a CPU forever.
timeout 300 $SIM_BIN +sim_timeout=2000000 $SIMV_ARGS > $OUT/$NAME.simlog 2>&1 || true

# Pull the gp (x3) value from the register-file dump at end of test.
GP_LINE=$(grep "reg_file\[03\]" $OUT/$NAME.simlog | tail -1)
echo "=== Result for $NAME ==="
echo "$GP_LINE"
if echo "$GP_LINE" | grep -qE "= 0x0+1\b|= 0x000+1\$"; then
    echo "[PASS] $NAME"
    exit 0
else
    echo "[FAIL] $NAME — gp != 1"
    echo "       tail of simlog:"
    tail -20 $OUT/$NAME.simlog | sed 's/^/         /'
    exit 1
fi
