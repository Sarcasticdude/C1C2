#!/bin/bash
# Final regression script - uses correct paths for all tools
source /home/icdesign/syn_test/synrc.sh 2>/dev/null

cd /home/icdesign/Concordia-2/Concordia-2/src

SRC_DIR=/home/icdesign/Concordia-2/Concordia-2/src
RISCV_DV=/home/icdesign/Concordia-2/Concordia-2/riscv-dv
TEST_DIR=$RISCV_DV/out_2026-03-02/riscv_mmu_stress_test
OBJCOPY=/home/icdesign/riscv/bin/riscv64-unknown-elf-objcopy
CONVERT=$RISCV_DV/scripts/convert_hex_byte.py
SIMV=$SRC_DIR/simv_v4c
RESULTS=/tmp/regression_final.txt

echo "=== REGRESSION START $(date) ===" > $RESULTS
echo "SIMV=$SIMV" >> $RESULTS
echo "TEST_DIR=$TEST_DIR" >> $RESULTS
echo "OBJCOPY=$OBJCOPY" >> $RESULTS
echo "CONVERT=$CONVERT" >> $RESULTS

# Verify tools exist
for f in "$SIMV" "$OBJCOPY" "$CONVERT"; do
    if [ ! -f "$f" ]; then
        echo "ERROR: $f not found" >> $RESULTS
        echo "ERROR: $f not found"
        exit 1
    fi
done

for ITER in 0 1 2 3 4 5 6 7 8 9; do
    echo "--- Test $ITER ---" | tee -a $RESULTS
    
    TEST_OBJ=$TEST_DIR/asm_test/riscv_mmu_stress_test_${ITER}.o
    
    if [ ! -f "$TEST_OBJ" ]; then
        echo "SKIP: $TEST_OBJ not found" >> $RESULTS
        continue
    fi
    
    # Convert ELF to verilog hex
    $OBJCOPY -O verilog -j .text $TEST_OBJ /tmp/inst_raw_${ITER}.hex 2>>$RESULTS
    $OBJCOPY -O verilog -j .data -j .user_stack -j .kernel_stack $TEST_OBJ /tmp/data_raw_${ITER}.hex 2>>$RESULTS
    
    # Convert to byte-per-line format
    python3 $CONVERT /tmp/inst_raw_${ITER}.hex $SRC_DIR/tb/inst_formatted.hex 2>>$RESULTS
    if [ -f /tmp/data_raw_${ITER}.hex ]; then
        python3 $CONVERT /tmp/data_raw_${ITER}.hex $SRC_DIR/tb/data_formatted.hex 2>>$RESULTS
    else
        echo "" > $SRC_DIR/tb/data_formatted.hex
    fi
    
    INST_LINES=$(wc -l < $SRC_DIR/tb/inst_formatted.hex)
    DATA_LINES=$(wc -l < $SRC_DIR/tb/data_formatted.hex)
    echo "inst_formatted.hex: $INST_LINES lines, data_formatted.hex: $DATA_LINES lines" >> $RESULTS
    
    # Remove old trace
    rm -f $SRC_DIR/trace_core_00000001.log
    
    # Run simulation with 120s timeout
    echo "Running sim iter $ITER..." | tee -a $RESULTS
    START_T=$(date +%s)
    timeout 120 $SIMV +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > /tmp/sim_final_${ITER}.log 2>&1
    SIM_EXIT=$?
    END_T=$(date +%s)
    ELAPSED=$((END_T - START_T))
    echo "SIM_EXIT=$SIM_EXIT, elapsed=${ELAPSED}s" >> $RESULTS
    
    # Check for trace file
    if [ ! -f "$SRC_DIR/trace_core_00000001.log" ]; then
        echo "FAIL: No trace file produced" >> $RESULTS
        # Save sim log tail
        echo "--- sim log tail ---" >> $RESULTS
        tail -20 /tmp/sim_final_${ITER}.log >> $RESULTS
        continue
    fi
    
    TRACE_LINES=$(wc -l < $SRC_DIR/trace_core_00000001.log)
    echo "Trace: $TRACE_LINES lines" >> $RESULTS
    
    # Save trace
    cp $SRC_DIR/trace_core_00000001.log /tmp/core_trace_final_${ITER}.log
    
    # Convert core trace to CSV
    python3 $SRC_DIR/scripts/core_log_to_trace_csv.py \
        --log $SRC_DIR/trace_core_00000001.log \
        --csv /tmp/core_trace_final_${ITER}.csv 2>>$RESULTS
    
    # Compare with spike if spike trace exists
    SPIKE_CSV=$TEST_DIR/spike_trace_${ITER}.csv
    if [ -f "$SPIKE_CSV" ]; then
        python3 $SRC_DIR/scripts/instr_trace_compare.py \
            --csv_file_1 $SPIKE_CSV \
            --csv_file_2 /tmp/core_trace_final_${ITER}.csv \
            --csv_name_1 spike --csv_name_2 core \
            --in_order_mode 1 2>&1 | tail -10 >> $RESULTS
    else
        echo "WARN: No spike trace for iter $ITER" >> $RESULTS
    fi
    
    echo "" >> $RESULTS
done

echo "=== REGRESSION END $(date) ===" >> $RESULTS
echo "" >> $RESULTS
echo "=== SUMMARY ===" >> $RESULTS
grep -E '\[PASSED\]|\[FAILED\]|SKIP|FAIL:|TIMEOUT|SIM_EXIT' $RESULTS | head -30 >> /tmp/regression_final_summary.txt 2>&1
cat /tmp/regression_final_summary.txt >> $RESULTS
echo "DONE" >> $RESULTS
