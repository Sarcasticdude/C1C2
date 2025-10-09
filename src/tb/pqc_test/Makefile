# Makefile for PQC test harness
# Usage:
#   make                  # assemble, simulate, and compare
#   make CORE_LOG=path    # override DUT log path
#   make SIM_DIR=dir      # override where to run vcs/sim
#   make clean
#   make gen              # build random-inst generator (stub)

#––––––––––––––––––––––––––––––––––––––––––––––––––––––
# Tools & paths (override on cmd line if needed)
ASM          := ./asm
SIM          := ./pqc_simulator
SRC          := pqc.S
INST_HEX     := inst_formatted.hex
REF_LOG      := ref_log.hex
CORE_LOG     ?= core_log.hex
GEN_BIN      := gen_rand
SIM_DIR      ?= ../..
VCS          := vcs -full64 -f filelist.f
SIMV         := simv

#––––––––––––––––––––––––––––––––––––––––––––––––––––––
.PHONY: all inst ref compile sim compare clean gen

all: inst ref compile sim compare

asm: assembler.c
	@echo "→ Building assembler"
	gcc -O2 -o $(ASM) assembler.c

pqc_simulator: pqc_simulator.c
	@echo "→ Building reference simulator"
	gcc -O2 -o $(SIM) pqc_simulator.c

inst: asm $(SRC)
	@echo "→ Assembling $(SRC) → $(INST_HEX)"
	$(ASM) $(SRC) > $(INST_HEX)

ref: pqc_simulator $(SRC)
	@echo "→ Generating reference log → $(REF_LOG)"
	$(SIM) $(SRC) > $(REF_LOG)

compile:
	@echo "→ Building DUT via VCS in '$(SIM_DIR)'"
	cd $(SIM_DIR) && $(VCS) -o $(SIMV)

sim: compile
	@echo "→ Running DUT simulation"
	cd $(SIM_DIR) && ./$(SIMV)
	@echo "→ DUT log at $(SIM_DIR)/$(CORE_LOG)"

compare: ref 
	@echo "→ Comparing $(REF_LOG) vs $(SIM_DIR)/$(CORE_LOG)"
	@{ \
	  mismatch=0; line=0; \
	  while IFS= read -r ref && IFS= read -r core <&3; do \
	    line=$$((line+1)); \
	    if [ "$$core" != "$$ref" ]; then \
	      mismatch=$$((mismatch+1)); \
	      printf "[Mismatch %2d]: line %d\n" $$mismatch $$line; \
	      printf "  core_log[%d] = %s\n" $$line "$$core"; \
	      printf "  ref_log [%d] = %s\n" $$line "$$ref"; \
	    fi; \
	  done <$(REF_LOG) 3<$(CORE_LOG); \
	  if [ $$mismatch -eq 0 ]; then \
	    echo "=== PASS: logs match"; \
	  else \
	    echo "=== FAIL: $$mismatch mismatches"; exit 1; \
	  fi; \
	}

gen: gen_rand.c
	@echo "→ Building random-inst generator"
	gcc -O2 -o $(GEN_BIN) gen_rand.c

clean:
	@echo "→ Cleaning"
	-rm -f $(ASM) $(SIM) $(INST_HEX) $(REF_LOG) $(GEN_BIN)
	-@cd $(SIM_DIR) && rm -f $(SIMV) $(CORE_LOG)