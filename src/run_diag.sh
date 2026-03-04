#!/bin/bash
# Quick diagnostic script - compile and run short sim to debug L2 cache
cd /home/icdesign/Concordia-2/Concordia-2/src

# Setup VCS environment
export LM_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export VCS_HOME=/home/icdesign/synopsys/vcs/V-2023.12-1
export PATH=$VCS_HOME/bin:$PATH

echo "=== Compiling with debug ==="
vcs -full64 -sverilog -f filelist.f tb/SimJTAG.cc tb/remote_bitbang.cc \
    +define+JTAG -cc g++ -CFLAGS "-std=c++11" -Itb \
    +vcs+lic+wait -o simv -top tb_top 2>&1 | tail -5

if [ ! -x simv ]; then
    echo "COMPILE FAILED"
    exit 1
fi

echo "=== Compilation OK ==="

# Use the same test data as before (iteration 0)
TESTDIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-03-02/riscv_mmu_stress_test
ELF="${TESTDIR}/asm_test/riscv_mmu_stress_test_0.o"

# Convert ELF to hex
/opt/riscv/bin/riscv64-unknown-elf-objcopy -O verilog "$ELF" tb/test.hex 2>/dev/null
python3 scripts/convert_hex_byte.py tb/test.hex tb/inst_formatted.hex tb/data_formatted.hex 2>/dev/null

echo "=== Running short diagnostic sim (10 seconds max) ==="
timeout 10 ./simv +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > /tmp/diag_sim.log 2>&1
SIM_EXIT=$?
echo "SIM_EXIT=$SIM_EXIT"

echo "=== First 200 lines of sim output ==="
head -200 /tmp/diag_sim.log

echo "=== Count L2DBG messages ==="
grep -c 'L2DBG' /tmp/diag_sim.log

echo "=== L2DBG messages (first 50) ==="
grep 'L2DBG' /tmp/diag_sim.log | head -50

echo "=== DONE ==="
