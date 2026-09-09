SHELL := /bin/bash
#==================== Configurable Variables ====================
DATE            := $(shell date +%Y-%m-%d)
DV_DIR          := $(shell cd ../riscv-dv && pwd)
SIM_DIR         := $(shell cd ../src && pwd)
OUT_DIR         := $(DV_DIR)/out_$(DATE)

# Verilator sim filelist (overridable: FILELIST=verilator_ucoff.f for the macro-off DV gate).
FILELIST        ?= verilator.f

# For normal runs, TEST_LIST drives everything.
TEST_LIST       := riscv_arithmetic_basic_test riscv_rand_jump_test riscv_jump_stress_test riscv_mmu_stress_test riscv_loop_test riscv_amo_test riscv_ebreak_test
# TEST_LIST       := riscv_ebreak_test
ITER            := 1
SEED            := 564205861
GEN_OPTS        ?=
ISS_TIMEOUT     := 300
POST_SYNTH      := 0
POST_ROUTE      := 0
LINKER_SCRIPT   := $(DV_DIR)/scripts/link.ld
TARGET          := rv64imac

GCC_TARGET		:= rv64imac_zicsr_zifencei

CUSTOM          ?= 0

# Set VERILATOR=1 to use Verilator instead of VCS.
# When VERILATOR=1, the default generator is rvgen (pure Python, no constraint
# solver) — set RVGEN=0 to fall back to pyflow (NOT recommended; see CLAUDE.md
# Common Issue #18).
VERILATOR       ?= 0
RVGEN           ?= 1
RVGEN_DIR       := $(shell cd ../rvgen 2>/dev/null && pwd)
RVGEN_PY        := $(RVGEN_DIR)/.venv/bin/python

# Set SIM_DEBUG=1 to enable exception/trap/stall debug prints in tb_mig_top.sv.
# Default 0 for quiet regression runs (override on the command line when triaging).
SIM_DEBUG       ?= 0
SIM_DEBUG_FLAG  := $(if $(filter 1,$(SIM_DEBUG)),+define+SIM_DEBUG,)

# Set DUMP_VCD=1 to enable $dumpvars of the core into waveform.vcd. Off by
# default — recursive VCD of the core costs ~3-5x runtime + large disk writes.
DUMP_VCD        ?= 0
DUMP_VCD_FLAG   := $(if $(filter 1,$(DUMP_VCD)),+define+DUMP_VCD,)

# Your directed-ASM source
# ASM_TEST        := $(DV_DIR)/../src/tb/assembly_tests/crypto_tests/riscv_crypto_test_0.S
# ASM_TEST        := $(DV_DIR)/custom_tests/sha_tests/riscv_sha_test_0.S
# ASM_TEST        := $(DV_DIR)/custom_tests/failed_arithmetic_A.S
ASM_TEST        := $(DV_DIR)/out_2026-04-07/riscv_ebreak_test/asm_test/riscv_ebreak_test_2.S
# ASM_TEST        := $(DV_DIR)/out_2025-10-03/riscv_arithmetic_basic_test/asm_test/riscv_arithmetic_basic_test_0.S

GCC ?= $(shell which riscv64-unknown-elf-gcc 2>/dev/null || which riscv64-unknown-linux-gnu-gcc 2>/dev/null || echo riscv64-unknown-elf-gcc)

OBJCOPY         := $(shell which riscv64-unknown-elf-objcopy 2>/dev/null || which riscv64-unknown-linux-gnu-objcopy 2>/dev/null || which objcopy)
OBJDUMP         := $(shell which riscv64-unknown-elf-objdump 2>/dev/null || which riscv64-unknown-linux-gnu-objdump 2>/dev/null || echo riscv64-unknown-elf-objdump)

# Use venv python when VERILATOR=1 (pyflow deps: pyvsc, pandas, etc.)
ifeq ($(VERILATOR),1)
PYTHON          := $(DV_DIR)/.venv/bin/python3
else
PYTHON          := python3
endif

CONVERT_HEX     := $(PYTHON) $(DV_DIR)/scripts/convert_hex.py
CONVERT_HEX_BYTE:= $(PYTHON) $(DV_DIR)/scripts/convert_hex_byte.py
CORE_LOG_2_CSV  := $(PYTHON) $(DV_DIR)/scripts/core_log_to_trace_csv.py
SPIKE_LOG_2_CSV := $(PYTHON) $(DV_DIR)/scripts/spike_log_to_trace_csv.py
COMPARE         := $(PYTHON) $(DV_DIR)/scripts/instr_trace_compare.py
FORMAT          := $(PYTHON) $(DV_DIR)/scripts/format_csv.py
SUMMARY_SCRIPT  := $(PYTHON) $(DV_DIR)/scripts/regression_summary.py

TRACE_LOG_BASE  := $(SIM_DIR)/trace_core_00000001.log
REGRESSION_SUM  := $(OUT_DIR)/regression_summary.csv

# Verilator-specific settings
VERILATOR_SIM   := $(SIM_DIR)/obj_dir/Vtb_mig_top
SPIKE           := spike
SPIKE_ISA       := rv64imac

.PHONY: all clean dv_gen custom_run build_simv sim trace format_csvs compare summarize resim

# derive base name, e.g. riscv_crypto_test_0
ASM_BASE := $(basename $(notdir $(ASM_TEST)))

ifneq ($(CUSTOM),0)
    TEST_LIST := custom_test
    TARGET    := rv64imac
	ITER      := 1
endif

# Top-level: pick custom_run or dv_gen, then sim->trace->compare->summarize
ifeq ($(VERILATOR),1)
all: clean $(if $(filter 1,$(CUSTOM)),custom_run,dv_gen) build_sim compile_tests spike_gen sim trace format_csvs compare summarize
	@echo "\n===== ALL DONE (Verilator). Check Summary: $(REGRESSION_SUM) ====="
else
all: clean $(if $(filter 1,$(CUSTOM)),custom_run,dv_gen) build_sim sim trace format_csvs compare summarize
	@echo "\n===== ALL DONE. Check Summary: $(REGRESSION_SUM) ====="
endif



#-------------------------------------------------------------------
# 1a) Stock DV tests
#-------------------------------------------------------------------
ifeq ($(VERILATOR),1)
ifeq ($(RVGEN),1)
dv_gen:
	@echo "Generating stock DV tests via rvgen ($(TEST_LIST))..."
	@if [ ! -x "$(RVGEN_PY)" ]; then \
	  echo "ERROR: rvgen venv not found at $(RVGEN_PY)."; \
	  echo "  cd ../rvgen && uv venv --python 3.11 .venv && .venv/bin/python -m ensurepip && .venv/bin/python -m pip install -e ."; \
	  exit 1; \
	fi
	@mkdir -p $(OUT_DIR)
	@cd $(RVGEN_DIR) && \
	  for test in $(TEST_LIST); do \
	    RISCV_GCC=$(GCC) SPIKE_PATH=$(SPIKE) \
	    $(RVGEN_PY) -m rvgen \
	      --target $(TARGET) \
	      --test $$test \
	      --testlist $(DV_DIR)/yaml/base_testlist.yaml \
	      --user_dir $(RVGEN_DIR)/user \
	      --iterations $(ITER) \
	      --start_seed $$RANDOM \
	      --steps gen \
	      --output $(OUT_DIR)/$$test > $(OUT_DIR)/$$test.gen.log 2>&1 & \
	  done; \
	  wait
	@# Move asm_test/ from rvgen layout to riscv-dv-style layout (already matches).
	@for test in $(TEST_LIST); do \
	  if ! ls $(OUT_DIR)/$$test/asm_test/$${test}_*.S >/dev/null 2>&1; then \
	    echo "WARN: rvgen produced no .S for $$test — see $(OUT_DIR)/$$test.gen.log"; \
	  fi; \
	done
else
dv_gen:
	@echo "Generating stock DV tests via pyflow ($(TEST_LIST))..."
	@mkdir -p $(OUT_DIR)
	@cd $(DV_DIR) && . .venv/bin/activate && \
	  for test in $(TEST_LIST); do \
	    python3 run.py \
	      --test $$test \
	      --simulator pyflow \
	      --target $(TARGET) \
	      --isa $(TARGET) \
	      --iterations $(ITER) \
	      --output $(OUT_DIR)/$$test \
	      --steps gen \
	      $(if $(GEN_OPTS),--sim_opts "$(GEN_OPTS)",) & \
	  done; \
	  wait
endif
else
dv_gen:
	@echo "\n Generating stock DV tests in parallel ($(TEST_LIST))..."
	@mkdir -p $(OUT_DIR)
	@cd $(DV_DIR) && \
	  for test in $(TEST_LIST); do \
	    python3 run.py \
	      --test $$test \
	      --simulator vcs \
	      --target $(TARGET) \
	      --iterations $(ITER) \
	      --output $(OUT_DIR)/$$test \
	      --iss_timeout $(ISS_TIMEOUT) \
	      $(if $(GEN_OPTS),--sim_opts "$(GEN_OPTS)",) & \
	  done; \
	  wait
endif

#-------------------------------------------------------------------
# 1b) Single custom test drops straight into the same OUT_DIR/TEST_LIST
#-------------------------------------------------------------------
ifeq ($(VERILATOR),1)
custom_run:
	@echo "\n Generating custom directed ASM ($(ASM_BASE)) for Verilator..."
	@mkdir -p $(OUT_DIR)/$(TEST_LIST)/asm_test
	@cp $(ASM_TEST) $(OUT_DIR)/$(TEST_LIST)/asm_test/$(TEST_LIST)_0.S
else
custom_run:
	@echo "\n Generating custom directed ASM ($(ASM_BASE))..."
	@mkdir -p $(OUT_DIR)
	cd $(DV_DIR) && \
	  python3 run.py \
	    --asm_test $(ASM_TEST) \
	    --simulator vcs \
	    --target $(TARGET) \
	    --output $(OUT_DIR)/$(TEST_LIST)
	@# Move the generated .o into asm_test/TEST_LIST_0.o
	@mkdir -p $(OUT_DIR)/$(TEST_LIST)/asm_test
	@cp $(OUT_DIR)/$(TEST_LIST)/directed_asm_test/$(ASM_BASE).o \
	     $(OUT_DIR)/$(TEST_LIST)/asm_test/$(TEST_LIST)_0.o
	@# Rename the Spike log into spike_sim/TEST_LIST_0.log
	@mkdir -p $(OUT_DIR)/$(TEST_LIST)/spike_sim
	@mv $(OUT_DIR)/$(TEST_LIST)/spike_sim/$(ASM_BASE).log \
	      $(OUT_DIR)/$(TEST_LIST)/spike_sim/$(TEST_LIST)_0.log
endif

#-------------------------------------------------------------------
# 1c) Verilator only: compile .S -> .o (ELF) for each generated test
#-------------------------------------------------------------------
compile_tests:
	@echo "\n Compiling generated .S files to ELF..."
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    echo "  Compiling $$test iteration $$i..."; \
	    $(GCC) -march=$(GCC_TARGET) -mabi=lp64 -static -mcmodel=medany \
	      -fvisibility=hidden -nostdlib -nostartfiles \
	      -I$(DV_DIR)/user_extension \
	      -T$(LINKER_SCRIPT) \
	      $(OUT_DIR)/$$test/asm_test/$$test\_$$i.S \
	      -o $(OUT_DIR)/$$test/asm_test/$$test\_$$i.o; \
	  done \
	done

#-------------------------------------------------------------------
# 1d) Verilator only: run Spike on each ELF to generate reference logs
#-------------------------------------------------------------------
spike_gen:
	@echo "Generating Spike reference traces..."
	@for test in $(TEST_LIST); do \
	  mkdir -p $(OUT_DIR)/$$test/spike_sim; \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    echo "  Spike $$test iteration $$i..."; \
	    $(SPIKE) --isa=$(SPIKE_ISA) --misaligned --log-commits \
	      -l --log=$(OUT_DIR)/$$test/spike_sim/$${test}_$${i}.log \
	      $(OUT_DIR)/$$test/asm_test/$${test}_$${i}.o \
	      || echo "  Warning: Spike $$test iter $$i exited with code $$?"; \
	  done \
	done

#-------------------------------------------------------------------
# 2) Build simulator
#-------------------------------------------------------------------
ifeq ($(VERILATOR),1)
build_sim:
	@echo "\n Building Verilator sim..."
	cd $(SIM_DIR) && $(MAKE) -f verilator.mk build_verilator_sim FILELIST=$(FILELIST) SIM_DEBUG=$(SIM_DEBUG) EXTRA_VLOG_DEFINES="$(EXTRA_VLOG_DEFINES)" VERILATOR='$(shell which verilator 2>/dev/null || echo $(HOME)/local/bin/verilator)'
else
build_sim:
	@echo "\n Building simv..."
ifeq ($(POST_SYNTH),1)
	cd $(SIM_DIR) && \
	  vcs -full64 \
	      -sdf max:rv32i_soc_tb.DUT:post_synth_route/post_syn.sdf \
	      -f filelist-synth.f -o simv
else ifeq ($(POST_ROUTE),1)
	cd $(SIM_DIR) && \
	  vcs -full64 \
	      -sdf max:rv32i_soc_tb.DUT:post_synth_route/post_route.sdf \
	      -f filelist-synth.f -o simv -l compile.log
else
	cd $(SIM_DIR) && vcs -full64 -f filelist.f -o simv -top tb_mig_top -top glbl -l compile.log $(SIM_DEBUG_FLAG) $(DUMP_VCD_FLAG)
endif
endif

#-------------------------------------------------------------------
# 3) Run sim (loops inside loops untouched!)
#-------------------------------------------------------------------
ifeq ($(VERILATOR),1)
sim:
	@echo "\n Running Verilator simulations in parallel..."
	@# Phase 1: prep per-test scratch dirs
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    SCRATCH=$(OUT_DIR)/$$test/sim_scratch_$$i; \
	    rm -rf $$SCRATCH; mkdir -p $$SCRATCH/tb; \
	    ln -sf $(SIM_DIR)/obj_dir/Vtb_mig_top $$SCRATCH/Vtb_mig_top; \
	    $(OBJCOPY) -O verilog -j .text \
	      $(OUT_DIR)/$$test/asm_test/$$test\_$$i.o $$SCRATCH/inst.hex; \
	    $(OBJCOPY) -O verilog -j .data \
	      $(OUT_DIR)/$$test/asm_test/$$test\_$$i.o $$SCRATCH/data.hex; \
	    $(CONVERT_HEX_BYTE) $$SCRATCH/inst.hex $$SCRATCH/tb/inst_formatted.hex; \
	    $(CONVERT_HEX_BYTE) $$SCRATCH/data.hex $$SCRATCH/tb/data_formatted.hex; \
	  done; \
	done
	@# Phase 2: launch all sims in parallel; print Finished as each one returns
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    SCRATCH=$(OUT_DIR)/$$test/sim_scratch_$$i; \
	    echo "  Launching $$test iter $$i at $$(date +%H:%M:%S)..."; \
	    ( cd $$SCRATCH && ./Vtb_mig_top $(if $(filter 1,$(SIM_DEBUG)),> sim_dbg.log,> /dev/null); \
	      rc=$$?; echo "  Finished $$test iter $$i at $$(date +%H:%M:%S) (rc=$$rc)" ) & \
	  done; \
	done; \
	wait
	@# Phase 3: collect logs back into OUT_DIR
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    SCRATCH=$(OUT_DIR)/$$test/sim_scratch_$$i; \
	    cp $$SCRATCH/trace_core_00000001.log $(OUT_DIR)/$$test/core_trace_$$i.log 2>/dev/null \
	      || echo "  WARN: $$test iter $$i missing trace"; \
	    if [ -f $$SCRATCH/sim_dbg.log ]; then cp $$SCRATCH/sim_dbg.log $(OUT_DIR)/$$test/sim_dbg_$$i.log; fi; \
	  done; \
	done
else
sim: build_sim
	@echo "\n Running simulations in parallel..."
	@# Phase 1: prep per-test scratch dirs (symlink simv + daidir, per-test hex)
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    SCRATCH=$(OUT_DIR)/$$test/sim_scratch_$$i; \
	    rm -rf $$SCRATCH; mkdir -p $$SCRATCH/tb; \
	    ln -sf $(SIM_DIR)/simv $$SCRATCH/simv; \
	    ln -sf $(SIM_DIR)/simv.daidir $$SCRATCH/simv.daidir; \
	    $(OBJCOPY) -O verilog -j .text \
	      $(OUT_DIR)/$$test/asm_test/$$test\_$$i.o $$SCRATCH/inst.hex; \
	    $(OBJCOPY) -O verilog -j .data \
	      $(OUT_DIR)/$$test/asm_test/$$test\_$$i.o $$SCRATCH/data.hex; \
	    $(CONVERT_HEX_BYTE) $$SCRATCH/inst.hex $$SCRATCH/tb/inst_formatted.hex; \
	    $(CONVERT_HEX_BYTE) $$SCRATCH/data.hex $$SCRATCH/tb/data_formatted.hex; \
	  done; \
	done
	@# Phase 2: launch all simvs in parallel; print Finished as each one returns
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    SCRATCH=$(OUT_DIR)/$$test/sim_scratch_$$i; \
	    echo "  Launching $$test iter $$i at $$(date +%H:%M:%S)..."; \
	    ( cd $$SCRATCH && ./simv $(if $(filter 1,$(SIM_DEBUG)),> sim_dbg.log,> /dev/null); \
	      rc=$$?; echo "  Finished $$test iter $$i at $$(date +%H:%M:%S) (rc=$$rc)" ) & \
	  done; \
	done; \
	wait
	@# Phase 3: collect logs back into OUT_DIR
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    SCRATCH=$(OUT_DIR)/$$test/sim_scratch_$$i; \
	    cp $$SCRATCH/trace_core_00000001.log $(OUT_DIR)/$$test/core_trace_$$i.log 2>/dev/null \
	      || echo "  WARN: $$test iter $$i missing trace"; \
	    if [ -f $$SCRATCH/sim_dbg.log ]; then cp $$SCRATCH/sim_dbg.log $(OUT_DIR)/$$test/sim_dbg_$$i.log; fi; \
	  done; \
	done
endif

#-------------------------------------------------------------------
# Custom Rule: Generate Hex from ASM_TEST directly
# Usage: make asm_to_hex ASM_TEST=path/to/test.S
#-------------------------------------------------------------------
asm_to_hex:
	@echo "\n Generating HEX from $(ASM_TEST)..."
	@mkdir -p $(OUT_DIR)

	@# 1. Compile .S to .elf
	$(GCC) -march=$(GCC_TARGET) -mabi=lp64 -static -mcmodel=medany \
		-fvisibility=hidden -nostdlib -nostartfiles \
		-I$(DV_DIR)/user_extension \
		-T$(LINKER_SCRIPT) \
		$(ASM_TEST) -o $(OUT_DIR)/temp.elf

	@# 1.5 Disassemble for verification (creates dis1.s)
	$(OBJDUMP) -D -S --show-raw-insn -M no-aliases \
		$(OUT_DIR)/temp.elf > $(OUT_DIR)/dis1.s

	@# 2. Extract .text (Instruction Memory)
	$(OBJCOPY) -O verilog -j .text \
		$(OUT_DIR)/temp.elf \
		$(OUT_DIR)/inst.hex

	@# 3. Extract .data (Data Memory)
	$(OBJCOPY) -O verilog -j .data \
		$(OUT_DIR)/temp.elf \
		$(OUT_DIR)/data.hex

	@# 4. Format Hex
	$(CONVERT_HEX_BYTE)      $(OUT_DIR)/inst.hex      $(OUT_DIR)/inst_conv.hex
	$(CONVERT_HEX_BYTE) $(OUT_DIR)/data.hex      $(OUT_DIR)/data_conv.hex

	@echo "Done! Files generated in $(OUT_DIR):"
	@echo "   Disassembly:  dis1.s"
	@echo "   Instructions: inst_conv.hex"
	@echo "   Data:         data_conv.hex"
	@rm -f $(OUT_DIR)/temp.elf

#-------------------------------------------------------------------
# Custom Rule: Compile ASM -> Hex -> Run sim (No Spike)
# Usage: make run_hex ASM_TEST=path/to/test.S
#        make run_hex ASM_TEST=path/to/test.S VERILATOR=1
#-------------------------------------------------------------------
ifeq ($(VERILATOR),1)
run_hex: build_sim
	@echo "\n Compiling and Running $(ASM_TEST) on Verilator..."
	@mkdir -p $(OUT_DIR)

	@# 1. Compile & Disassemble
	$(GCC) -march=$(GCC_TARGET) -mabi=lp64 -static -mcmodel=medany \
		-fvisibility=hidden -nostdlib -nostartfiles \
		-I$(DV_DIR)/user_extension \
		-T$(LINKER_SCRIPT) \
		$(ASM_TEST) -o $(OUT_DIR)/temp.elf
	$(OBJDUMP) -D -S --show-raw-insn -M no-aliases \
		$(OUT_DIR)/temp.elf > $(OUT_DIR)/disasm.s

	@# 2. Extract Raw Hex
	$(OBJCOPY) -O verilog -j .text $(OUT_DIR)/temp.elf $(OUT_DIR)/inst.hex
	$(OBJCOPY) -O verilog -j .data $(OUT_DIR)/temp.elf $(OUT_DIR)/data.hex

	@# 3. Format Hex for Testbench
	$(CONVERT_HEX_BYTE)      $(OUT_DIR)/inst.hex      $(OUT_DIR)/inst_conv.hex
	$(CONVERT_HEX_BYTE) $(OUT_DIR)/data.hex      $(OUT_DIR)/data_conv.hex

	@# 4. Copy to Simulation Directory
	cp $(OUT_DIR)/inst_conv.hex $(SIM_DIR)/tb/inst_formatted.hex
	cp $(OUT_DIR)/data_conv.hex $(SIM_DIR)/tb/data_formatted.hex

	@# 5. Run Verilator
	@echo "Executing Verilator sim..."
	cd $(SIM_DIR) && ./obj_dir/Vtb_mig_top$(if $(filter 1,$(SIM_DEBUG)), > $(OUT_DIR)/run_dbg.log,)

	@echo "\n Run Complete."
	@echo "   Log: $(SIM_DIR)/trace_core_00000001.log"
	$(if $(filter 1,$(SIM_DEBUG)),@echo "   Debug log: $(OUT_DIR)/run_dbg.log",)
	@echo "   Disassembly: $(OUT_DIR)/disasm.s"
	@rm -f $(OUT_DIR)/temp.elf
else
run_hex: build_sim
	@echo "\n Compiling and Running $(ASM_TEST) on VCS..."
	@mkdir -p $(OUT_DIR)

	@# 1. Compile & Disassemble
	$(GCC) -march=$(GCC_TARGET) -mabi=lp64 -static -mcmodel=medany \
		-fvisibility=hidden -nostdlib -nostartfiles \
		-T$(LINKER_SCRIPT) \
		$(ASM_TEST) -o $(OUT_DIR)/temp.elf
	$(OBJDUMP) -D -S --show-raw-insn -M no-aliases \
		$(OUT_DIR)/temp.elf > $(OUT_DIR)/disasm.s

	@# 2. Extract Raw Hex
	$(OBJCOPY) -O verilog -j .text $(OUT_DIR)/temp.elf $(OUT_DIR)/inst.hex
	$(OBJCOPY) -O verilog -j .data $(OUT_DIR)/temp.elf $(OUT_DIR)/data.hex

	@# 3. Format Hex for Testbench
	$(CONVERT_HEX_BYTE)      $(OUT_DIR)/inst.hex      $(OUT_DIR)/inst_conv.hex
	$(CONVERT_HEX_BYTE) $(OUT_DIR)/data.hex      $(OUT_DIR)/data_conv.hex

	@# 4. Copy to Simulation Directory
	cp $(OUT_DIR)/inst_conv.hex $(SIM_DIR)/tb/inst_formatted.hex
	cp $(OUT_DIR)/data_conv.hex $(SIM_DIR)/tb/data_formatted.hex

	@# 5. Run VCS
	@echo "Executing simv..."
	cd $(SIM_DIR) && ./simv$(if $(filter 1,$(SIM_DEBUG)), > $(OUT_DIR)/run_dbg.log,)

	@echo "\n Run Complete."
	@echo "   Log: $(SIM_DIR)/trace_core_00000001.log"
	$(if $(filter 1,$(SIM_DEBUG)),@echo "   Debug log: $(OUT_DIR)/run_dbg.log",)
	@echo "   Disassembly: $(OUT_DIR)/disasm.s"
	@rm -f $(OUT_DIR)/temp.elf
endif

#-------------------------------------------------------------------
# 4) Trace -> CSV
#-------------------------------------------------------------------
trace:
	@echo "\n Generating trace CSVs..."
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    rm -f $(OUT_DIR)/$$test/core_trace_$$i.csv $(OUT_DIR)/$$test/spike_trace_$$i.csv; \
	    $(CORE_LOG_2_CSV)  --log $(OUT_DIR)/$$test/core_trace_$$i.log \
	                       --csv $(OUT_DIR)/$$test/core_trace_$$i.csv \
	      || echo "  WARN: core_log_to_trace_csv failed for $$test iter $$i"; \
	    $(SPIKE_LOG_2_CSV) --log $(OUT_DIR)/$$test/spike_sim/$$test\_$$i.log \
	                       --csv $(OUT_DIR)/$$test/spike_trace_$$i.csv \
	      || { echo "  WARN: spike_log_to_trace_csv failed for $$test iter $$i"; rm -f $(OUT_DIR)/$$test/spike_trace_$$i.csv; }; \
	  done \
	done

#-------------------------------------------------------------------
# 4b) Optional CSV formatting
#-------------------------------------------------------------------
format_csvs:
	@echo "\n Formatting CSVs..."
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    echo "Formatting $$test iteration $$i..."; \
	    rm -f $(OUT_DIR)/$$test/core_trace_n$$i.csv; \
	    if [ ! -s $(OUT_DIR)/$$test/spike_trace_$$i.csv ] || [ ! -s $(OUT_DIR)/$$test/core_trace_$$i.csv ]; then \
	      echo "  WARN: skipping $$test iter $$i (missing/empty input csv)"; \
	      continue; \
	    fi; \
	    $(FORMAT) \
	      $(OUT_DIR)/$$test/spike_trace_$$i.csv \
	      $(OUT_DIR)/$$test/core_trace_$$i.csv \
	      $(OUT_DIR)/$$test/core_trace_n$$i.csv \
	      || echo "  WARN: format_csv failed for $$test iter $$i"; \
	  done; \
	done

#-------------------------------------------------------------------
# 5) Compare
#-------------------------------------------------------------------
compare:
	@echo "\n Comparing traces..."
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    if [ ! -s $(OUT_DIR)/$$test/spike_trace_$$i.csv ] || [ ! -s $(OUT_DIR)/$$test/core_trace_n$$i.csv ]; then \
	      echo "  WARN: skipping compare $$test iter $$i (missing input)" > $(OUT_DIR)/$$test/diff_$$i.log; \
	      continue; \
	    fi; \
	    $(COMPARE) \
	      --csv_file_1 $(OUT_DIR)/$$test/spike_trace_$$i.csv \
	      --csv_file_2 $(OUT_DIR)/$$test/core_trace_n$$i.csv \
	      --csv_name_1 spike --csv_name_2 core \
	      > $(OUT_DIR)/$$test/diff_$$i.log 2>&1 \
	    || echo "  WARN: compare failed for $$test iter $$i (see diff_$$i.log)"; \
	  done \
	done


only_compare:
	@echo "\n Comparing traces..."
	@for test in $(TEST_LIST); do \
	  for i in `seq 0 $$(($(ITER)-1))`; do \
	    $(COMPARE) \
	      --csv_file_1 $(OUT_DIR)/$$test/spike_trace_$$i.csv \
	      --csv_file_2 $(OUT_DIR)/$$test/core_trace_n$$i.csv \
	      --csv_name_1 spike --csv_name_2 core \
	      > $(OUT_DIR)/$$test/diff_$$i.log \
	    || echo "Compare $$i failed"; \
	  done \
	done
#-------------------------------------------------------------------
# 6) Summarize
#-------------------------------------------------------------------
summarize:
	@echo "\n Final Summary:"
	$(SUMMARY_SCRIPT) $(OUT_DIR) > $(REGRESSION_SUM)
	cat $(REGRESSION_SUM)
	@echo "\n ALL ITERATIONS COMPLETE!"

#-------------------------------------------------------------------
# Rebuild sim + re-run existing tests in out dir (no regeneration)
# Usage: make resim
#        make resim TEST_LIST="riscv_arithmetic_basic_test riscv_ebreak_test"
#-------------------------------------------------------------------
resim: build_sim sim trace format_csvs compare summarize
	@echo "\n===== RESIM DONE. Check Summary: $(REGRESSION_SUM) ====="

#-------------------------------------------------------------------
# Clean
#-------------------------------------------------------------------
clean:
	rm -rf $(OUT_DIR)
