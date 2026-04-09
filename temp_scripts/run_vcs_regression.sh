#!/bin/bash
source /home/icdesign/.bashrc
source /home/icdesign/syn_test/synrc.sh
export PATH=/home/icdesign/riscv/bin:$PATH

PROJ_DIR=/home/icdesign/Concordia-2/Concordia-2
SRC_DIR=$PROJ_DIR/src
DV_DIR=$PROJ_DIR/riscv-dv
TEST_DIR=$DV_DIR/out_2026-03-02/riscv_mmu_stress_test
ASM_DIR=$TEST_DIR/asm_test
SCRIPTS_DIR=$SRC_DIR/scripts
TEST_NAME=riscv_mmu_stress_test
RESULTS=/tmp/vcs_regression_results.txt

echo "VCS Regression - Starting" > $RESULTS
echo "Date: $(date)" >> $RESULTS

cd $SRC_DIR

for ITER in 0 1 2 3 4 5 6 7 8 9; do
    echo "" >> $RESULTS
    echo "=== Test $ITER ===" >> $RESULTS
    
    OBJ_FILE=$ASM_DIR/${TEST_NAME}_${ITER}.o
    if [ ! -f "$OBJ_FILE" ]; then
        echo "SKIPPED: Missing $OBJ_FILE" >> $RESULTS
        continue
    fi
    
    # Generate hex
    riscv64-unknown-elf-objcopy -O verilog -j .text "$OBJ_FILE" /tmp/inst_${ITER}.hex
    riscv64-unknown-elf-objcopy -O verilog -j .data "$OBJ_FILE" /tmp/data_${ITER}.hex
    
    python3 $DV_DIR/scripts/convert_hex_byte.py /tmp/inst_${ITER}.hex /tmp/inst_conv_${ITER}.hex
    python3 $DV_DIR/scripts/convert_hex_byte.py /tmp/data_${ITER}.hex /tmp/data_conv_${ITER}.hex
    
    cp /tmp/inst_conv_${ITER}.hex $SRC_DIR/tb/inst_formatted.hex
    cp /tmp/data_conv_${ITER}.hex $SRC_DIR/tb/data_formatted.hex
    
    # Remove stale trace to detect simulation failures
    rm -f $SRC_DIR/trace_core_00000001.log
    
    # Run VCS simulation with license wait
    timeout 180 ./simv +tracer +vcs+lic+wait -no_save -suppress=ASLR_DETECTED_INFO > /tmp/vcs_sim_${ITER}.log 2>&1
    SIM_EXIT=$?
    
    TRACE_LOG=$SRC_DIR/trace_core_00000001.log
    if [ ! -f "$TRACE_LOG" ]; then
        echo "FAILED: No trace log (simv exit=$SIM_EXIT)" >> $RESULTS
        echo "Last 5 lines of sim log:" >> $RESULTS
        tail -5 /tmp/vcs_sim_${ITER}.log >> $RESULTS
        continue
    fi
    
    cp "$TRACE_LOG" /tmp/core_trace_${ITER}.log
    
    # Convert trace
    python3 $SCRIPTS_DIR/core_log_to_trace_csv.py --log /tmp/core_trace_${ITER}.log --csv /tmp/core_trace_${ITER}.csv 2>/dev/null
    
    # Copy spike trace
    SPIKE_CSV=$TEST_DIR/spike_trace_${ITER}.csv
    
    # Compare
    python3 $SCRIPTS_DIR/instr_trace_compare.py \
        --csv_file_1 "$SPIKE_CSV" \
        --csv_file_2 /tmp/core_trace_${ITER}.csv \
        --csv_name_1 spike --csv_name_2 core \
        > /tmp/diff_${ITER}.log 2>&1 || true
    
    # Result
    RESULT=$(grep -oP '\[(PASSED|FAILED)\]' /tmp/diff_${ITER}.log | head -1)
    MATCHED=$(grep -oP '\d+ matched' /tmp/diff_${ITER}.log | head -1)
    
    echo "$RESULT: $MATCHED" >> $RESULTS
    
    if [ "$RESULT" != "[PASSED]" ]; then
        head -15 /tmp/diff_${ITER}.log >> $RESULTS
    fi
done

echo "" >> $RESULTS
echo "Done: $(date)" >> $RESULTS
