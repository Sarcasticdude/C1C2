#!/bin/bash
cd /home/icdesign/Concordia-2/Concordia-2/src
export SNPSLMD_LICENSE_FILE=/home/icdesign/synopsys/license/Synopsys.dat
export VCS_HOME=/home/icdesign/synopsys/vcs/V-2023.12-1
export VERDI_HOME=/home/icdesign/synopsys/verdi/V-2023.12
export PATH=$VCS_HOME/bin:$VERDI_HOME/bin:$PATH
export LD_LIBRARY_PATH=$VCS_HOME/linux64/lib:$VERDI_HOME/share/PLI/lib/linux64:$LD_LIBRARY_PATH

# Use existing simv if it was compiled recently, otherwise recompile
if [ ! -f "./simv" ]; then
    echo "=== Compiling (simv not found) ==="
    rm -rf csrc simv.daidir
    vcs -full64 -sverilog -f filelist.f tb/SimJTAG.cc tb/remote_bitbang.cc \
        +define+JTAG -cc g++ -CFLAGS "-std=c++11 -Itb" \
        -debug_all -debug_pp -kdb +vcs+lic+wait \
        -cm line+cond+fsm -o simv -top tb_top 2>&1 | tail -20
    COMP_EXIT=$?
    echo "COMPILE_EXIT=$COMP_EXIT"

    if [ $COMP_EXIT -ne 0 ]; then
        echo "COMPILATION FAILED"
        exit 1
    fi

    if [ ! -f "./simv" ]; then
        echo "ERROR: simv not found after compilation"
        exit 1
    fi
else
    echo "=== Using existing simv ==="
fi

TEST_NAME=riscv_mmu_stress_test
TESTS_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/out_2026-03-02/${TEST_NAME}
SCRIPTS_DIR=/home/icdesign/Concordia-2/Concordia-2/riscv-dv/scripts
SRC_SCRIPTS_DIR=/home/icdesign/Concordia-2/Concordia-2/src/scripts
RESULTS_DIR=/home/icdesign/Concordia-2/Concordia-2/regression_results
rm -rf $RESULTS_DIR
mkdir -p $RESULTS_DIR

echo ""
echo "=== Test files in $TESTS_DIR ==="
ls ${TESTS_DIR}/*.o 2>/dev/null | head -5

PASS=0
FAIL=0
TOTAL=10

for i in $(seq 0 9); do
    echo ""
    echo "========================================"
    echo "=== Running test iteration $i ==="
    echo "========================================"
    TEST_HEX=${TESTS_DIR}/${TEST_NAME}_${i}.o
    SPIKE_CSV=${TESTS_DIR}/${TEST_NAME}_${i}_spike_trace.csv
    
    if [ ! -f "$TEST_HEX" ]; then
        echo "SKIP: $TEST_HEX not found"
        echo "$i,SKIP,hex_not_found" >> ${RESULTS_DIR}/summary.csv
        continue
    fi
    
    # Convert hex to byte format
    python3 ${SCRIPTS_DIR}/convert_hex_byte.py $TEST_HEX inst_formatted.hex
    if [ $? -ne 0 ]; then
        echo "FAIL: hex conversion failed for iteration $i"
        FAIL=$((FAIL+1))
        echo "$i,FAIL,hex_convert_error" >> ${RESULTS_DIR}/summary.csv
        continue
    fi
    
    # Remove old trace
    rm -f trace_core_00000001.log
    
    # Run simulation (timeout 120s)
    timeout 120 ./simv +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > ${RESULTS_DIR}/sim_${i}.log 2>&1
    SIM_EXIT=$?
    
    echo "Simulation exit code: $SIM_EXIT"
    
    # Check for trace file
    if [ ! -f "trace_core_00000001.log" ]; then
        echo "FAIL: No trace file for iteration $i"
        FAIL=$((FAIL+1))
        echo "$i,FAIL,no_trace" >> ${RESULTS_DIR}/summary.csv
        continue
    fi
    
    TRACE_LINES=$(wc -l < trace_core_00000001.log)
    echo "Trace has $TRACE_LINES lines"
    
    # Convert core trace to CSV
    python3 ${SRC_SCRIPTS_DIR}/core_log_to_trace_csv.py --log trace_core_00000001.log --csv ${RESULTS_DIR}/core_trace_${i}.csv 2>&1
    
    if [ ! -f "${RESULTS_DIR}/core_trace_${i}.csv" ]; then
        echo "FAIL: CSV conversion failed for iteration $i"
        FAIL=$((FAIL+1))
        echo "$i,FAIL,csv_convert_error" >> ${RESULTS_DIR}/summary.csv
        continue
    fi
    
    # Compare with spike
    if [ ! -f "$SPIKE_CSV" ]; then
        echo "FAIL: No spike trace for iteration $i"
        FAIL=$((FAIL+1))
        echo "$i,FAIL,no_spike_trace" >> ${RESULTS_DIR}/summary.csv
        continue
    fi
    
    python3 ${SRC_SCRIPTS_DIR}/instr_trace_compare.py \
        --csv_file_1 ${RESULTS_DIR}/core_trace_${i}.csv \
        --csv_file_2 $SPIKE_CSV \
        --csv_name_1 core --csv_name_2 spike \
        > ${RESULTS_DIR}/compare_${i}.log 2>&1
    
    # Check comparison result  
    MISMATCH=$(grep -ci "mismatch" ${RESULTS_DIR}/compare_${i}.log 2>/dev/null || echo "0")
    
    if [ "$MISMATCH" = "0" ]; then
        echo "PASS: iteration $i"
        PASS=$((PASS+1))
        echo "$i,PASS" >> ${RESULTS_DIR}/summary.csv
    else
        echo "FAIL: iteration $i ($MISMATCH mismatches)"
        head -30 ${RESULTS_DIR}/compare_${i}.log
        FAIL=$((FAIL+1))
        echo "$i,FAIL,${MISMATCH}_mismatches" >> ${RESULTS_DIR}/summary.csv
    fi
    
    # Save trace
    cp trace_core_00000001.log ${RESULTS_DIR}/trace_core_${i}.log 2>/dev/null
done

echo ""
echo "============================================"
echo "=== REGRESSION SUMMARY ==="
echo "============================================"
echo "PASS: $PASS / $TOTAL"
echo "FAIL: $FAIL / $TOTAL"
echo ""
echo "Detailed results:"
cat ${RESULTS_DIR}/summary.csv
echo ""
echo "DONE"
