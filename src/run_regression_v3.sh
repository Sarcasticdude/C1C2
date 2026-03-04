#!/bin/bash
set -e

# ============================================================
# VCS Environment
# ============================================================
export VCS_HOME=/home/icdesign/synopsys/vcs/V-2023.12-1
export PATH=$VCS_HOME/bin:$PATH
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export PATH=/home/icdesign/riscv/bin:$PATH

# ============================================================
# Paths
# ============================================================
SRCDIR=/home/icdesign/Concordia-2/Concordia-2/src
TEST_NAME=riscv_mmu_stress_test
OUT_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-03-02
TESTS_DIR=${OUT_DIR}/${TEST_NAME}
DV_SCRIPTS_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/scripts
SRC_SCRIPTS_DIR=${SRCDIR}/scripts
RESULTS_DIR=/home/icdesign/Concordia-2/Concordia-2/regression_results_v3_$(date +%Y%m%d_%H%M%S)
mkdir -p ${RESULTS_DIR}

OBJCOPY=riscv64-unknown-elf-objcopy
CONVERT_HEX_BYTE="python3 ${DV_SCRIPTS_DIR}/convert_hex_byte.py"

LOG=${SRCDIR}/regression_v3.log
exec > >(tee -a ${LOG}) 2>&1

echo "=== Regression v3 started at $(date) ==="
echo "Results dir: ${RESULTS_DIR}"

# ============================================================
# Step 1: CLEAN COMPILE
# ============================================================
cd ${SRCDIR}
echo ""
echo "=== Cleaning old build ==="
rm -rf csrc simv.daidir simv *.vpd *.fsdb DVEfiles ucli.key inter.vpd coverage novas.* verdi*

echo "=== Compiling ==="
vcs -full64 -sverilog -f filelist.f \
    tb/SimJTAG.cc tb/remote_bitbang.cc \
    +define+JTAG \
    -cc g++ -CFLAGS "-std=c++11 -Itb" \
    -debug_all -debug_pp -kdb \
    +vcs+lic+wait \
    -o simv \
    -top tb_top \
    2>&1 | tee ${RESULTS_DIR}/compile.log

COMPILE_EXIT=${PIPESTATUS[0]}
echo "COMPILE_EXIT=${COMPILE_EXIT}"

if [ ! -f "${SRCDIR}/simv" ]; then
    echo "ERROR: simv not found after compilation"
    echo "Compile failed - check ${RESULTS_DIR}/compile.log"
    exit 1
fi
echo "=== Compilation successful ==="
ls -la ${SRCDIR}/simv

# ============================================================
# Step 2: RUN TESTS
# ============================================================
PASS=0
FAIL=0
SKIP=0
TOTAL=10

echo ""
echo "=== Starting test iterations ==="

for i in $(seq 0 9); do
    echo ""
    echo "=== Running test iteration ${i} ==="
    TEST_ELF=${TESTS_DIR}/asm_test/${TEST_NAME}_${i}.o
    SPIKE_CSV=${TESTS_DIR}/spike_trace_${i}.csv

    # Check test files exist
    if [ ! -f "${TEST_ELF}" ]; then
        echo "SKIP: ${TEST_ELF} not found"
        echo "${i},SKIP,elf_not_found" >> ${RESULTS_DIR}/summary.csv
        SKIP=$((SKIP+1))
        continue
    fi

    if [ ! -f "${SPIKE_CSV}" ]; then
        echo "SKIP: ${SPIKE_CSV} not found"
        echo "${i},SKIP,spike_csv_not_found" >> ${RESULTS_DIR}/summary.csv
        SKIP=$((SKIP+1))
        continue
    fi

    # Step 2a: Convert ELF to verilog hex (separate .text and .data sections)
    echo "  Converting ELF to hex..."
    ${OBJCOPY} -O verilog -j .text ${TEST_ELF} ${OUT_DIR}/inst.hex 2>&1
    if [ $? -ne 0 ]; then
        echo "FAIL: objcopy .text failed for iteration ${i}"
        FAIL=$((FAIL+1))
        echo "${i},FAIL,objcopy_text_failed" >> ${RESULTS_DIR}/summary.csv
        continue
    fi

    ${OBJCOPY} -O verilog -j .data -j .tohost -j .sdata ${TEST_ELF} ${OUT_DIR}/data.hex 2>&1
    # Data section might be empty, that's OK

    # Step 2b: Convert to byte format
    echo "  Converting to byte format..."
    ${CONVERT_HEX_BYTE} ${OUT_DIR}/inst.hex ${OUT_DIR}/inst_conv.hex 2>&1
    if [ -f "${OUT_DIR}/data.hex" ]; then
        ${CONVERT_HEX_BYTE} ${OUT_DIR}/data.hex ${OUT_DIR}/data_conv.hex 2>&1
    else
        # Create empty data hex
        echo "" > ${OUT_DIR}/data_conv.hex
    fi

    # Step 2c: Copy to tb directory  
    cp ${OUT_DIR}/inst_conv.hex ${SRCDIR}/tb/inst_formatted.hex
    if [ -f "${OUT_DIR}/data_conv.hex" ]; then
        cp ${OUT_DIR}/data_conv.hex ${SRCDIR}/tb/data_formatted.hex
    else
        echo "" > ${SRCDIR}/tb/data_formatted.hex
    fi

    # Step 2d: Run simulation (timeout 300s for longer tests)
    echo "  Running simulation..."
    cd ${SRCDIR}
    timeout 300 ./simv +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO \
        > ${RESULTS_DIR}/sim_${i}.log 2>&1
    SIM_EXIT=$?

    if [ ${SIM_EXIT} -eq 124 ]; then
        echo "FAIL: Simulation TIMEOUT for iteration ${i}"
        FAIL=$((FAIL+1))
        echo "${i},FAIL,sim_timeout" >> ${RESULTS_DIR}/summary.csv
        cp trace_core_00000001.log ${RESULTS_DIR}/trace_core_${i}.log 2>/dev/null
        # Save tail of sim log
        tail -50 ${RESULTS_DIR}/sim_${i}.log > ${RESULTS_DIR}/sim_${i}_tail.log 2>/dev/null
        continue
    fi

    if [ ${SIM_EXIT} -ne 0 ] && [ ${SIM_EXIT} -ne 1 ]; then
        echo "FAIL: Simulation error (exit=${SIM_EXIT}) for iteration ${i}"
        FAIL=$((FAIL+1))
        echo "${i},FAIL,sim_error_${SIM_EXIT}" >> ${RESULTS_DIR}/summary.csv
        cp trace_core_00000001.log ${RESULTS_DIR}/trace_core_${i}.log 2>/dev/null
        tail -50 ${RESULTS_DIR}/sim_${i}.log > ${RESULTS_DIR}/sim_${i}_tail.log 2>/dev/null
        continue
    fi

    echo "  Simulation completed (exit=${SIM_EXIT})"

    # Step 2e: Convert core trace to CSV
    if [ -f "trace_core_00000001.log" ]; then
        echo "  Converting trace to CSV..."
        python3 ${SRC_SCRIPTS_DIR}/core_log_to_trace_csv.py \
            --log trace_core_00000001.log \
            --csv ${RESULTS_DIR}/core_trace_${i}.csv 2>&1
    else
        echo "FAIL: No trace file for iteration ${i}"
        FAIL=$((FAIL+1))
        echo "${i},FAIL,no_trace" >> ${RESULTS_DIR}/summary.csv
        continue
    fi

    # Step 2f: Compare with spike
    echo "  Comparing with spike trace..."
    python3 ${SRC_SCRIPTS_DIR}/instr_trace_compare.py \
        --csv_file_1 ${SPIKE_CSV} \
        --csv_file_2 ${RESULTS_DIR}/core_trace_${i}.csv \
        --csv_name_1 spike --csv_name_2 core \
        > ${RESULTS_DIR}/compare_${i}.log 2>&1

    # Check comparison result
    MISMATCH=$(grep -ci "MISMATCH\|mismatch" ${RESULTS_DIR}/compare_${i}.log 2>/dev/null || echo "0")
    FIRST_MISMATCH=$(grep -m1 -i "MISMATCH\|mismatch\|First" ${RESULTS_DIR}/compare_${i}.log 2>/dev/null)

    if [ "${MISMATCH}" = "0" ]; then
        echo "PASS: iteration ${i}"
        PASS=$((PASS+1))
        echo "${i},PASS" >> ${RESULTS_DIR}/summary.csv
    else
        echo "FAIL: iteration ${i} - ${FIRST_MISMATCH}"
        FAIL=$((FAIL+1))
        echo "${i},FAIL,${FIRST_MISMATCH}" >> ${RESULTS_DIR}/summary.csv
    fi

    # Copy trace for debugging
    cp trace_core_00000001.log ${RESULTS_DIR}/trace_core_${i}.log 2>/dev/null
    echo ""
done

echo ""
echo "============================================"
echo "=== REGRESSION SUMMARY ==="
echo "============================================"
echo "PASS: ${PASS} / ${TOTAL}"
echo "FAIL: ${FAIL} / ${TOTAL}"
echo "SKIP: ${SKIP} / ${TOTAL}"
echo "Results in: ${RESULTS_DIR}"
echo ""
echo "--- summary.csv ---"
cat ${RESULTS_DIR}/summary.csv
echo ""
echo "=== Regression finished at $(date) ==="
