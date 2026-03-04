#!/bin/bash
cd /home/icdesign/Concordia-2/Concordia-2/src
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export VCS_HOME=/home/icdesign/synopsys/vcs/V-2023.12-1
export PATH=$VCS_HOME/bin:$PATH

OBJCOPY=/home/icdesign/riscv/bin/riscv64-unknown-elf-objcopy
CONVERT=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/scripts/convert_hex_byte.py
TEST_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-03-02/riscv_mmu_stress_test
TEST_OBJ=${TEST_DIR}/asm_test/riscv_mmu_stress_test_2.o

# Recompile WITHOUT +define+JTAG (to avoid JTAG wait), keep +define+tracer
rm -rf csrc simv_dbg.daidir simv_dbg
vcs -full64 -sverilog -f filelist.f \
    -cc g++ -CFLAGS "-std=c++11 -Itb" \
    +vcs+lic+wait \
    -o simv_dbg -top tb_top > /tmp/compile_debug2.log 2>&1
echo "COMPILE_EXIT=$?" >> /tmp/compile_debug2.log

if [ ! -f simv_dbg ]; then
    echo "ERROR: simv_dbg not built" > /tmp/debug_result.txt
    tail -30 /tmp/compile_debug2.log >> /tmp/debug_result.txt
    exit 1
fi

# Convert ELF to hex
echo "=== CONVERTING HEX ===" > /tmp/debug_result.txt
$OBJCOPY -O verilog -j .text $TEST_OBJ /tmp/inst_raw_dbg.hex 2>> /tmp/debug_result.txt
echo "OBJCOPY_EXIT=$?" >> /tmp/debug_result.txt
python3 $CONVERT /tmp/inst_raw_dbg.hex tb/inst_formatted.hex 2>> /tmp/debug_result.txt
echo "CONVERT_EXIT=$?" >> /tmp/debug_result.txt
$OBJCOPY -O verilog -j .data -j .user_stack -j .kernel_stack $TEST_OBJ /tmp/data_raw_dbg.hex 2>> /tmp/debug_result.txt
if [ -f /tmp/data_raw_dbg.hex ]; then
    python3 $CONVERT /tmp/data_raw_dbg.hex tb/data_formatted.hex 2>> /tmp/debug_result.txt
else
    echo "" > tb/data_formatted.hex
fi
INST_LINES=$(wc -l < tb/inst_formatted.hex 2>/dev/null || echo 0)
echo "INST_HEX_LINES=$INST_LINES" >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== COMPILE RESULT ===" >> /tmp/debug_result.txt
tail -5 /tmp/compile_debug2.log >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt

# Run simulation
echo "=== RUNNING SIM ===" >> /tmp/debug_result.txt
rm -f trace_core_00000001.log
timeout 120 ./simv_dbg +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > /tmp/sim_full_output.txt 2>&1
SIM_EXIT=$?

# Extract DBG lines
grep "DBG_" /tmp/sim_full_output.txt > /tmp/debug_output.txt

echo "SIM_EXIT=$SIM_EXIT" >> /tmp/debug_result.txt
echo "SIM_OUTPUT_LINES=$(wc -l < /tmp/sim_full_output.txt)" >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== DEBUG LINES COUNT ===" >> /tmp/debug_result.txt
wc -l /tmp/debug_output.txt >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== LAST 20 LINES OF SIM OUTPUT ===" >> /tmp/debug_result.txt
tail -20 /tmp/sim_full_output.txt >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== DEBUG OUTPUT (first 300 lines) ===" >> /tmp/debug_result.txt
head -300 /tmp/debug_output.txt >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== TRACE LOG ===" >> /tmp/debug_result.txt
ls -la trace_core_00000001.log >> /tmp/debug_result.txt 2>&1
