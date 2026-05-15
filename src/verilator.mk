# -------------------------------------------------------------
# Makefile – Verilator simulation for rv32i_core + tb_top
# -------------------------------------------------------------
# Usage:
#   make          -> compile design & run sim
#   make run      -> run simulation again (skip compilation)
#   make clean    -> remove obj_dir and binary
# -------------------------------------------------------------

# Top-level testbench and filelist
# Unified on tb_mig_top with +define+BEHAVIORAL_DDR.
TB_TOP       ?= tb_mig_top
FILELIST     ?= verilator.f

# Parallelism: use at most half the available cores (default 36 on this 72-core server)
NCPUS        ?= $(shell nproc 2>/dev/null || echo 4)
BUILD_JOBS   ?= $(shell expr $(NCPUS) / 2)

# Verilator binary (falls back to ~/local/bin/verilator if not in PATH)
VERILATOR    ?= $(shell which verilator 2>/dev/null || echo $(HOME)/local/bin/verilator)

# Verilator options
VERILATOR_FLAGS = \
  --timing --binary -j $(BUILD_JOBS) -Wall \
  --Wno-fatal \
  --top-module $(TB_TOP) \
  --Wno-PROCASSWIRE --Wno-SYNCASYNCNET --Wno-BLKSEQ \
  --Wno-WIDTHEXPAND --Wno-UNUSEDSIGNAL --Wno-UNUSEDPARAM \
  --Wno-WIDTHTRUNC --Wno-WIDTHCONCAT --Wno-CASEINCOMPLETE \
  --Wno-UNOPTFLAT --Wno-IMPLICIT --Wno-PINMISSING --Wno-LATCH \
  --Wno-TIMESCALEMOD --Wno-CMPCONST --Wno-UNSIGNED --Wno-ENUMVALUE \
  --Wno-SELRANGE --Wno-MULTIDRIVEN --Wno-REALCVT --Wno-GENUNNAMED \
  --trace \
  -CFLAGS "-std=c++17" \
  -f $(FILELIST) \
  +define+VIVADO_SIM +define+tracer $(EXTRA_VLOG_DEFINES)

# Pass +define+PERIF_TEST by setting EXTRA_VLOG_DEFINES on the make line:
#   make -f verilator.mk build_verilator_sim EXTRA_VLOG_DEFINES=+define+PERIF_TEST
# Enables the UART/SPI/GPIO $display monitors in tb_mig_top.sv.

SIM     = obj_dir/V$(TB_TOP)
TARGET  = $(SIM)

.PHONY: all clean run

all: $(TARGET) run

$(TARGET): $(FILELIST)
	$(VERILATOR) $(VERILATOR_FLAGS)
	$(MAKE) -C obj_dir -j $(BUILD_JOBS) -f V$(TB_TOP).mk

build_verilator_sim: $(TARGET)

run: $(TARGET)
	$(SIM)

clean:
	rm -rf obj_dir V$(TB_TOP) trace_core_*.log
