#!/bin/bash
cd /home/icdesign/Concordia-2/Concordia-2/src
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export VCS_HOME=/home/icdesign/synopsys/vcs/V-2023.12-1
export PATH=$VCS_HOME/bin:$PATH

# Clean compile
rm -rf csrc simv.daidir simv
vcs -full64 -sverilog -f filelist.f tb/SimJTAG.cc tb/remote_bitbang.cc \
    +define+JTAG +define+tracer -cc g++ -CFLAGS "-std=c++11 -Itb" \
    -debug_all -debug_pp -kdb +vcs+lic+wait \
    -cm line+cond+fsm -o simv -top tb_top > /tmp/compile_debug.log 2>&1
echo "COMPILE_EXIT=$?" >> /tmp/compile_debug.log

if [ ! -f simv ]; then
    echo "ERROR: simv not built" >> /tmp/compile_debug.log
    tail -30 /tmp/compile_debug.log > /tmp/debug_result.txt
    exit 1
fi

# Prepare test 2
TEST_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-03-02/riscv_mmu_stress_test
SCRIPTS=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/scripts

python3 $SCRIPTS/convert_hex_byte.py ${TEST_DIR}/asm_test/riscv_mmu_stress_test_2.o inst_formatted.hex 2>&1

rm -f trace_core_00000001.log
timeout 120 ./simv +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > /tmp/sim_full_output.txt 2>&1
SIM_EXIT=$?

# Extract DBG lines (with or without leading whitespace)
grep "DBG_" /tmp/sim_full_output.txt > /tmp/debug_output.txt

# Capture result
echo "=== COMPILE RESULT ===" > /tmp/debug_result.txt
tail -5 /tmp/compile_debug.log >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "SIM_EXIT=$SIM_EXIT" >> /tmp/debug_result.txt
echo "SIM_OUTPUT_SIZE=$(wc -l < /tmp/sim_full_output.txt)" >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== DEBUG LINES COUNT ===" >> /tmp/debug_result.txt
wc -l /tmp/debug_output.txt >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== LAST 20 LINES OF SIM OUTPUT ===" >> /tmp/debug_result.txt
tail -20 /tmp/sim_full_output.txt >> /tmp/debug_result.txt
echo "" >> /tmp/debug_result.txt
echo "=== DEBUG OUTPUT (first 300 lines) ===" >> /tmp/debug_result.txt
head -300 /tmp/debug_output.txt >> /tmp/debug_result.txt
