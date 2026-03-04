#!/bin/bash
cd /home/icdesign/Concordia-2/Concordia-2/src
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export VCS_HOME=/home/icdesign/synopsys/vcs/V-2023.12-1
export PATH=$VCS_HOME/bin:$PATH

# Prepare test 2 - correct path under asm_test/
TEST_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-03-02/riscv_mmu_stress_test
SCRIPTS=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/scripts

echo "=== CONVERTING HEX ===" > /tmp/debug_result.txt
python3 $SCRIPTS/convert_hex_byte.py ${TEST_DIR}/asm_test/riscv_mmu_stress_test_2.o inst_formatted.hex >> /tmp/debug_result.txt 2>&1
echo "HEX_EXIT=$?" >> /tmp/debug_result.txt
ls -la inst_formatted.hex >> /tmp/debug_result.txt 2>&1
echo "" >> /tmp/debug_result.txt

# Check simv exists
if [ ! -f simv ]; then
    echo "ERROR: simv not found" >> /tmp/debug_result.txt
    exit 1
fi

echo "=== RUNNING SIM ===" >> /tmp/debug_result.txt
rm -f trace_core_00000001.log
timeout 120 ./simv +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > /tmp/sim_full_output.txt 2>&1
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
