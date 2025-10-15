#==================== Configurable Variables ====================
DATE            := $(shell date +%Y-%m-%d)
DV_DIR          := ./tb
SIM_DIR         := .
OUT_DIR         := $(DV_DIR)/results/$(DATE)
# TESTS_DIR       := /home/qamar/Downloads/out_2025-08-23
TESTS_DIR       := /home/qamar/Downloads/tatsu_tests/tatsu_test_set_miners

TEST_LIST	   := riscv_arithmetic_basic_test
# TEST_LIST       := riscv_arithmetic_basic_test riscv_jump_stress_test riscv_rand_jump_test riscv_mmu_stress_test  riscv_loop_test
ITER            := 1
# Where the helper scripts actually are (adjust if you prefer test_0)
SCRIPTS_DIR     := $(DV_DIR)/scripts

CORE_LOG_2_CSV  := python3 $(SCRIPTS_DIR)/core_log_to_trace_csv.py
COMPARE         := python3 $(SCRIPTS_DIR)/instr_trace_compare.py
SUMMARY_SCRIPT  := python3 $(SCRIPTS_DIR)/regression_summary.py

TRACE_LOG_BASE  := $(SIM_DIR)/trace_core_00000001.log
REGRESSION_SUM  := $(OUT_DIR)/regression_summary.csv

# Simulator binary (prefer VCS simv, else Verilator executable)
SIM_BIN         := $(firstword $(wildcard $(SIM_DIR)/simv $(SIM_DIR)/obj_dir/Vtb_top))

.PHONY: all clean build_sim run_sim trace copy_csvs compare only_compare summarize init_dirs

all: run_sim trace copy_csvs compare summarize
	@echo "\n===== ✅ ALL DONE. Check Summary: $(REGRESSION_SUM) ====="


#-------------------------------------------------------------------
# 0) Ensure output dirs exist
#-------------------------------------------------------------------
init_dirs:
	@mkdir -p $(OUT_DIR)
	@for t in $(TEST_LIST); do mkdir -p "$(OUT_DIR)/$$t"; done

#-------------------------------------------------------------------
# 1) Build simulator (Verilator)
#-------------------------------------------------------------------
build_sim:
	@printf "🔨 Building simulator…\n"
	@$(MAKE) -f Makefile build_verilator_sim

#-------------------------------------------------------------------
# 2) Run the tests and save the core trace logs
#    Picks simv if present, otherwise obj_dir/Vtb_top
#-------------------------------------------------------------------
run_sim: init_dirs build_sim
	@printf "▶️  Running simulations…\n"
	@[ -n "$(SIM_BIN)" ] || { echo "ERROR: No simulator binary found (simv or obj_dir/Vtb_top)"; exit 2; }
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    echo "Running $$test iteration $$i…"; \
	    cp "$(TESTS_DIR)/$$test/imem_$$i.mem" "$(SIM_DIR)/tb/imem.mem"; \
	    cp "$(TESTS_DIR)/$$test/dmem_$$i.mem" "$(SIM_DIR)/tb/dmem.mem"; \
	    cd "$(SIM_DIR)" && ./obj_dir/Vtb_top > "$(OUT_DIR)/$$test/verilator_$$i.log" 2>&1; \
	    test -f "$(TRACE_LOG_BASE)" || { echo "ERROR: Missing $(TRACE_LOG_BASE)"; exit 2; }; \
	    cp "$(TRACE_LOG_BASE)" "$(OUT_DIR)/$$test/core_trace_$$i.log"; \
	  done; \
	done

#-------------------------------------------------------------------
# 3) Core Trace → CSV
#-------------------------------------------------------------------
trace: run_sim
	@printf "📊 Generating core trace CSVs…\n"
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    $(CORE_LOG_2_CSV) \
	      --log "$(OUT_DIR)/$$test/core_trace_$$i.log" \
	      --csv "$(OUT_DIR)/$$test/core_trace_$$i.csv" \
	      || echo "❌ Core trace $$i failed"; \
	  done; \
	done

#-------------------------------------------------------------------
# 4) Copy Spike CSVs alongside the core CSVs
#-------------------------------------------------------------------
copy_csvs: trace
	@printf "📦 Copying spike CSVs…\n"
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    cp "$(TESTS_DIR)/$$test/spike_trace_$$i.csv" "$(OUT_DIR)/$$test/spike_trace_$$i.csv"; \
	  done; \
	done

#-------------------------------------------------------------------
# 5) Compare
#   (No format_csvs step since $(FORMAT) was undefined)
#-------------------------------------------------------------------
compare: copy_csvs
	@printf "🔍 Comparing traces…\n"
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    $(COMPARE) \
	      --csv_file_1 "$(OUT_DIR)/$$test/spike_trace_$$i.csv" \
	      --csv_file_2 "$(OUT_DIR)/$$test/core_trace_$$i.csv" \
	      --csv_name_1 spike --csv_name_2 core \
	      > "$(OUT_DIR)/$$test/diff_$$i.log" \
	      || echo "❌ Compare $$i failed"; \
	  done; \
	done

only_compare:
	@printf "🔍 Comparing traces only…\n"
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    $(COMPARE) \
	      --csv_file_1 "$(OUT_DIR)/$$test/spike_trace_$$i.csv" \
	      --csv_file_2 "$(OUT_DIR)/$$test/core_trace_$$i.csv" \
	      --csv_name_1 spike --csv_name_2 core \
	      > "$(OUT_DIR)/$$test/diff_$$i.log" \
	      || echo "❌ Compare $$i failed"; \
	  done; \
	done

#-------------------------------------------------------------------
# 6) Summarize
#-------------------------------------------------------------------
summarize: 
	@printf "📝 Final Summary:\n"
	@$(SUMMARY_SCRIPT) "$(OUT_DIR)" > "$(REGRESSION_SUM)"
	@cat "$(REGRESSION_SUM)"
	@printf "🎉 ALL ITERATIONS COMPLETE!\n"

#-------------------------------------------------------------------
# Clean
#-------------------------------------------------------------------
clean:
	rm -rf "$(OUT_DIR)"
