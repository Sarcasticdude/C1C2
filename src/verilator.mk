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

# -------------------------------------------------------------
# Phase 12-MIG-LITE — silicon-faithful MIG-shaped behavioural memory.
# Uses verilator_mig.f (BEHAVIORAL_DDR + BEHAVIORAL_DDR_MIG_LITE), so soc_top
# instantiates axi_behavioral_mem with realistic MIG timing (8k-cyc calib,
# 8-cyc CAS, 6-cyc bvalid, refresh stalls every 640 cyc). Same tb_mig_top,
# +boot_image_dir compatible. Output dir: obj_dir_mig.
#
#   make -f verilator.mk build_verilator_sim_mig
#   ./obj_dir_mig/Vtb_mig_top +boot_image_dir=/path +sim_timeout=N
# -------------------------------------------------------------
MIG_DIR     = obj_dir_mig
MIG_SIM     = $(MIG_DIR)/V$(TB_TOP)
MIG_VFLAGS = \
  --timing --binary -j $(BUILD_JOBS) -Wall \
  --Wno-fatal \
  --top-module $(TB_TOP) \
  --Mdir $(MIG_DIR) \
  --Wno-PROCASSWIRE --Wno-SYNCASYNCNET --Wno-BLKSEQ \
  --Wno-WIDTHEXPAND --Wno-UNUSEDSIGNAL --Wno-UNUSEDPARAM \
  --Wno-WIDTHTRUNC --Wno-WIDTHCONCAT --Wno-CASEINCOMPLETE \
  --Wno-UNOPTFLAT --Wno-IMPLICIT --Wno-PINMISSING --Wno-LATCH \
  --Wno-TIMESCALEMOD --Wno-CMPCONST --Wno-UNSIGNED --Wno-ENUMVALUE \
  --Wno-SELRANGE --Wno-MULTIDRIVEN --Wno-REALCVT --Wno-GENUNNAMED \
  --trace \
  -CFLAGS "-std=c++17" \
  -f verilator_mig.f \
  +define+VIVADO_SIM +define+tracer $(EXTRA_VLOG_DEFINES)

.PHONY: build_verilator_sim_mig run_mig
$(MIG_SIM): verilator_mig.f tb/axi_behavioral_mem.sv soc/soc_top.sv
	$(VERILATOR) $(MIG_VFLAGS)
	$(MAKE) -C $(MIG_DIR) -j $(BUILD_JOBS) -f V$(TB_TOP).mk

build_verilator_sim_mig: $(MIG_SIM)

run_mig: $(MIG_SIM)
	$(MIG_SIM)

clean_mig:
	rm -rf $(MIG_DIR)

# -------------------------------------------------------------
# Standalone JTAG / RISC-V Debug TAP directed testbench
#   make -f verilator.mk jtag         # build + run
#   make -f verilator.mk jtag_build   # build only
# Uses its own top (jtag_tb) and filelist (verilator_jtag.f); no MIG/core.
# -------------------------------------------------------------
JTAG_TOP      = jtag_tb
JTAG_FILELIST = verilator_jtag.f
JTAG_SIM      = obj_dir_jtag/V$(JTAG_TOP)

JTAG_VFLAGS = \
  --timing --binary -j $(BUILD_JOBS) \
  --Wno-fatal \
  --top-module $(JTAG_TOP) \
  --Mdir obj_dir_jtag \
  --Wno-PROCASSWIRE --Wno-SYNCASYNCNET --Wno-BLKSEQ \
  --Wno-WIDTHEXPAND --Wno-UNUSEDSIGNAL --Wno-UNUSEDPARAM \
  --Wno-WIDTHTRUNC --Wno-WIDTHCONCAT --Wno-CASEINCOMPLETE \
  --Wno-UNOPTFLAT --Wno-IMPLICIT --Wno-PINMISSING --Wno-LATCH \
  --Wno-TIMESCALEMOD --Wno-CMPCONST --Wno-UNSIGNED --Wno-ENUMVALUE \
  --Wno-SELRANGE --Wno-MULTIDRIVEN --Wno-REALCVT --Wno-GENUNNAMED \
  -CFLAGS "-std=c++17" \
  -f $(JTAG_FILELIST)

.PHONY: jtag jtag_build
$(JTAG_SIM): $(JTAG_FILELIST) tb/jtag_tb.sv
	$(VERILATOR) $(JTAG_VFLAGS)

jtag_build: $(JTAG_SIM)

jtag: $(JTAG_SIM)
	$(JTAG_SIM)

# -------------------------------------------------------------
# SoC-level JTAG test: full tb_mig_top (real soc_top debug path,
# BEHAVIORAL_DDR) with the +define+JTAG_TEST directed TAP driver.
#   make -f verilator.mk jtag_soc
# Built into its own obj dir so it never clobbers the regression sim.
# -------------------------------------------------------------
JTAG_SOC_DIR = obj_dir_jtagsoc
.PHONY: jtag_soc jtag_soc_build
jtag_soc_build:
	$(VERILATOR) $(VERILATOR_FLAGS) +define+JTAG_TEST --Mdir $(JTAG_SOC_DIR)
	$(MAKE) -C $(JTAG_SOC_DIR) -j $(BUILD_JOBS) -f V$(TB_TOP).mk

jtag_soc: jtag_soc_build
	$(JTAG_SOC_DIR)/V$(TB_TOP)

# Phase 2 root-cause harness (ONBOARD_JTAG_BRINGUP_PLAN.md §3): same SoC JTAG
# build but forces init_calib_complete low to reproduce dmcontrol=0x0, then
# releases it. +define+CALIB_LOW_TEST selects the forced-signal sequence.
#   make -f verilator.mk jtag_calib
JTAG_CALIB_DIR = obj_dir_jtagcalib
.PHONY: jtag_calib jtag_calib_build
jtag_calib_build:
	$(VERILATOR) $(VERILATOR_FLAGS) +define+JTAG_TEST +define+CALIB_LOW_TEST --Mdir $(JTAG_CALIB_DIR)
	$(MAKE) -C $(JTAG_CALIB_DIR) -j $(BUILD_JOBS) -f V$(TB_TOP).mk

jtag_calib: jtag_calib_build
	$(JTAG_CALIB_DIR)/V$(TB_TOP)

# Phase 3-A verification: same calib-low harness but with +define+DM_RST_DECOUPLE
# (decouples the debug-module reset from init_calib_complete). With the fix the
# DM must ACTIVATE (dmcontrol=1) even while calib is held low.
#   make -f verilator.mk jtag_calib_fix
JTAG_CALIBFIX_DIR = obj_dir_jtagcalibfix
.PHONY: jtag_calib_fix jtag_calib_fix_build
jtag_calib_fix_build:
	$(VERILATOR) $(VERILATOR_FLAGS) +define+JTAG_TEST +define+CALIB_LOW_TEST +define+DM_RST_DECOUPLE --Mdir $(JTAG_CALIBFIX_DIR)
	$(MAKE) -C $(JTAG_CALIBFIX_DIR) -j $(BUILD_JOBS) -f V$(TB_TOP).mk

jtag_calib_fix: jtag_calib_fix_build
	$(JTAG_CALIBFIX_DIR)/V$(TB_TOP)

# TRUE Y2 dual-clock harness: soc_top.clk = ui_clk/3 so the axi_cdc runs in real
# dual-domain (VCS V1 caveat #2 gap). Same directed JTAG halt/abstract-mem test
# as jtag_soc; if halt now FAILS in sim it reproduces the on-HW DRAM-fetch wedge.
#   make -f verilator.mk jtag_soc_y2
JTAG_SOCY2_DIR = obj_dir_jtagsocy2
.PHONY: jtag_soc_y2 jtag_soc_y2_build
jtag_soc_y2_build:
	$(VERILATOR) $(VERILATOR_FLAGS) +define+JTAG_TEST +define+Y2_DUAL_CLOCK +define+Y2_DUALCLK_TB --Mdir $(JTAG_SOCY2_DIR)
	$(MAKE) -C $(JTAG_SOCY2_DIR) -j $(BUILD_JOBS) -f V$(TB_TOP).mk

jtag_soc_y2: jtag_soc_y2_build
	$(JTAG_SOCY2_DIR)/V$(TB_TOP)

# -------------------------------------------------------------
# Onboard-JTAG (BSCAN) front-end test: bscan_tap.sv via a behavioral BSCANE2
# stub, compiled +define+USE_FPGA_JTAG. Verifies the RTL the onboard-FT2232H
# bitstream uses. (Real BSCANE2 can't be Verilated; this stubs it.)
#   make -f verilator.mk jtag_bscan
# -------------------------------------------------------------
JTAG_BSCAN_TOP      = jtag_bscan_tb
JTAG_BSCAN_FILELIST = verilator_jtag_bscan.f
JTAG_BSCAN_SIM      = obj_dir_jtagbscan/V$(JTAG_BSCAN_TOP)

JTAG_BSCAN_VFLAGS = \
  --timing --binary -j $(BUILD_JOBS) \
  --Wno-fatal \
  --top-module $(JTAG_BSCAN_TOP) \
  --Mdir obj_dir_jtagbscan \
  --Wno-PROCASSWIRE --Wno-SYNCASYNCNET --Wno-BLKSEQ \
  --Wno-WIDTHEXPAND --Wno-UNUSEDSIGNAL --Wno-UNUSEDPARAM \
  --Wno-WIDTHTRUNC --Wno-WIDTHCONCAT --Wno-CASEINCOMPLETE \
  --Wno-UNOPTFLAT --Wno-IMPLICIT --Wno-PINMISSING --Wno-LATCH \
  --Wno-TIMESCALEMOD --Wno-CMPCONST --Wno-UNSIGNED --Wno-ENUMVALUE \
  --Wno-SELRANGE --Wno-MULTIDRIVEN --Wno-REALCVT --Wno-GENUNNAMED \
  -CFLAGS "-std=c++17" \
  -f $(JTAG_BSCAN_FILELIST) \
  +define+USE_FPGA_JTAG

.PHONY: jtag_bscan jtag_bscan_build
$(JTAG_BSCAN_SIM): $(JTAG_BSCAN_FILELIST) tb/jtag_bscan_tb.sv tb/bscane2_stub.sv
	$(VERILATOR) $(JTAG_BSCAN_VFLAGS)
	$(MAKE) -C obj_dir_jtagbscan -j $(BUILD_JOBS) -f V$(JTAG_BSCAN_TOP).mk

jtag_bscan_build: $(JTAG_BSCAN_SIM)

jtag_bscan: $(JTAG_BSCAN_SIM)
	$(JTAG_BSCAN_SIM)
