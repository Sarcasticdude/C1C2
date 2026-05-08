# ───────────────
# Toolchain Vars
# ───────────────

# Set SIM_DEBUG=1 to enable exception/trap/stall debug prints and memory/reg
# dumps in tb_top.sv. Leave unset (default 0) for regression runs to avoid
# excessive output and disk usage.
SIM_DEBUG ?= 0
ifeq ($(SIM_DEBUG),1)
SIM_DEBUG_FLAG := +define+SIM_DEBUG
else
SIM_DEBUG_FLAG :=
endif

DUMP_VCD ?= 1
ifeq ($(DUMP_VCD),1)
DUMP_VCD_FLAG := +define+DUMP_VCD
else
DUMP_VCD_FLAG :=
endif

VCS         := vcs -full64 -sverilog
VCS_FLAGS   := -f filelist.f \
                tb/SimJTAG.cc tb/remote_bitbang.cc \
                +define+JTAG \
				-cc g++ \
                -CFLAGS "-std=c++11 -Itb" \
                -debug_all -debug_pp -debug_access+all+xrw \
                -kdb +vcs+lic+wait \
                -cm line+cond+fsm \
                -top tb_mig_top -top glbl \
                $(SIM_DEBUG_FLAG) \
                $(DUMP_VCD_FLAG) \
                -o simv

VCS_FLAGS_SYNTH   := -sdf typ:rv32i_soc_tb.DUT:post_synth/post_syn.sdf -f filelist-synth.f \
                tb/SimJTAG.cc tb/remote_bitbang.cc \
                +define+JTAG \
				-cc g++ \
                -CFLAGS "-std=c++11 -Itb" \
                -debug_all -debug_pp -debug_access+all+xrw \
                -kdb +vcs+lic+wait \
                -cm line+cond+fsm \
                -o simv


			

OPENOCD     := openocd
OPENOCD_CFG := tb/remote_bitbang.cfg

GDB         := riscv32-unknown-elf-gdb
GDB_ELF     := /home/qamar/Documents/rtl/RivRtos/src/tb/jtag_tests/firmware.elf
# GDB_ELF     := /home/qamar/Documents/rtl/RivRtos/src/tb/RTOS/demo.elf

# ───────────────
# Default target
# ───────────────
.PHONY: all
all: simv

# ───────────────
# Build the simulator
# ───────────────
.PHONY: simv
simv: 
	@echo ">>> Building simv with VCS..."
	$(VCS) $(VCS_FLAGS)

simv_synth:
	@echo ">>> Building simv with VCS..."
	$(VCS) $(VCS_FLAGS_SYNTH)

# Sim-only fast build: replaces the MIG/DDR2 protocol model with a behavioral
# AXI memory (src/tb/axi_behavioral_mem.sv) for boot-image sims that are
# wallclock-limited by MIG protocol overhead. SoC port set unchanged; only the
# u_mig instantiation in soc_top.sv is swapped via `ifdef BEHAVIORAL_DDR.
# FPGA synthesis MUST NOT use this — see nexys_a7_fpga_top.sv guard.
.PHONY: simv_fast
simv_fast:
	@echo ">>> Building simv_fast (BEHAVIORAL_DDR) with VCS..."
	$(VCS) $(VCS_FLAGS) +define+BEHAVIORAL_DDR -o simv_fast

# ───────────────
# Remove stale database directory
# ───────────────
.PHONY: clean_daidir
clean_daidir:
	@echo ">>> Removing stale simv.daidir (if any)…"
	-@rm -rf simv.daidir

# ───────────────
# Run each component
# ───────────────
.PHONY: run_simv openocd run_gdb
run_simv: simv
	@echo ">>> Launching simv…"
	./simv 

openocd:
	@echo ">>> Launching OpenOCD…"
	$(OPENOCD) -f $(OPENOCD_CFG) 

run_gdb:
	@echo ">>> Launching GDB…"
	$(GDB) $(GDB_ELF) 

kill:
	killall -9 simv
	killall -9 simv_synth
	killall -9 openocd

