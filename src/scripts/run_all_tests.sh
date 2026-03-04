#!/bin/bash
# Run all 10 riscv_mmu_stress_test iterations and report results
cd /mnt/d/Concordia-2/src

TEST_DIR="/mnt/d/Concordia-2/riscv-dv/out_2026-03-03/riscv_mmu_stress_test"
RESULTS=""

for i in $(seq 0 9); do
    echo "===== TEST $i ====="
    
    # Load hex files
    python3 scripts/elf_to_hex.py \
        ${TEST_DIR}/asm_test/riscv_mmu_stress_test_${i}.o \
        tb/inst_formatted.hex \
        tb/data_formatted.hex 2>&1 | head -2
    
    # Run simulation
    timeout 180 ./obj_dir/Vtb_top > /tmp/sim_out_${i}.log 2>&1
    SIM_EXIT=$?
    
    # Check if simulation produced trace
    if [ ! -f trace_core_00000001.log ]; then
        echo "TEST $i: UNKNOWN (no trace file)"
        RESULTS="${RESULTS}TEST_${i}:UNKNOWN\n"
        continue
    fi
    
    TRACE_LINES=$(wc -l < trace_core_00000001.log)
    
    # Convert trace
    python3 scripts/core_log_to_trace_csv.py \
        --log trace_core_00000001.log \
        --csv /tmp/core_trace_${i}.csv 2>/dev/null
    
    # Compare with spike
    python3 scripts/instr_trace_compare.py \
        --csv_file_1 /tmp/core_trace_${i}.csv \
        --csv_file_2 ${TEST_DIR}/spike_trace_${i}.csv \
        --csv_name_1 core \
        --csv_name_2 spike \
        --log /tmp/diff_test_${i}.log 2>/dev/null
    
    # Extract result
    RESULT=$(grep -E '\[PASSED\]|\[FAILED\]' /tmp/diff_test_${i}.log | tail -1)
    
    if echo "$RESULT" | grep -q "PASSED"; then
        echo "TEST $i: PASSED - $RESULT"
        RESULTS="${RESULTS}TEST_${i}:PASSED\n"
    elif echo "$RESULT" | grep -q "FAILED"; then
        echo "TEST $i: FAILED - $RESULT"
        RESULTS="${RESULTS}TEST_${i}:FAILED\n"
    else
        # Check if trace was too short (< 10 lines means likely hang/unknown)
        if [ "$TRACE_LINES" -lt 10 ]; then
            echo "TEST $i: UNKNOWN (trace too short: $TRACE_LINES lines)"
            RESULTS="${RESULTS}TEST_${i}:UNKNOWN\n"
        else
            echo "TEST $i: UNKNOWN (no pass/fail in comparison)"
            RESULTS="${RESULTS}TEST_${i}:UNKNOWN\n"
        fi
    fi
    
    echo ""
done

echo ""
echo "===== SUMMARY ====="
echo -e "$RESULTS"
