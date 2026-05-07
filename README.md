# Concordia-2 — RV64IMAC RISC-V Processor

Concordia-2 is a 64-bit RISC-V processor implementing the RV64IMAC ISA (Integer, Multiply/Divide, Atomic, Compressed). The core uses in-order issue with out-of-order execution via a Reorder Buffer (ROB) that commits results in program order.

## Features

- **ISA:** RV64IMAC (64-bit Integer, Multiply/Divide, Atomics, Compressed)
- **Pipeline:** 5-stage (IF, ID, EXE, MEM, WB) with in-order issue, out-of-order execution, in-order commit
- **Reorder Buffer:** 64-entry ROB for tracking and committing instructions in order
- **Load/Store Unit:** Queue-based with 8-entry load and store queues, store-to-load forwarding
- **Atomic Operations:** Full RV64A support (LR/SC, AMO) via dedicated AMO FSM in LSU
- **Virtual Memory:** Sv39 MMU with hardware page table walker (HPTW), TLBs with LRU replacement
- **Cache:** L2 cache with AXI interface, VIPT variant available
- **Memory:** DDR2 support via Xilinx MIG 7-Series controller (`USE_MIG_DDR2`), uncached AXI path for peripheral access
- **Interconnect:** PULP AXI crossbar for cache/memory, Wishbone bus for peripherals
- **Peripherals:** GPIO, UART, SPI (with flash controller), I2C, CLINT (timer), PLIC (interrupts), PWM
- **Debug:** RISC-V Debug Module with JTAG interface, OpenOCD compatible
- **Optional Extensions:** AES crypto unit, post-quantum crypto accelerator (Montgomery multiplication)
- **FPGA Target:** Nexys A7

## Build

```bash
# VCS simulation
cd src && make

# Verilator simulation (no license required)
cd src && make -f verilator.mk

# Full riscv-dv regression
cd riscv-dv && make all

# Custom assembly test
cd riscv-dv && make all CUSTOM=1 ASM_TEST=path/to/test.S
```

## Verilator + rvgen regression (recommended)

The Verilator flow uses [rvgen](https://github.com/LogicX-Tatsu/rvgen) — a pure-Python
test generator (PyYAML only, no constraint solver) — as the default test
generator when `VERILATOR=1`. End-to-end **70/70 PASS at ITER=10 in ~52s**.

```bash
# 0) One-time setup: clone rvgen, bootstrap python 3.11, apply patches.
bash rvgen-patches/setup.sh

# 1) Build Vtb_top once (re-run only after RTL changes).
cd src && make -f verilator.mk build_verilator_sim

# 2) Run the regression. RVGEN=1 is the default when VERILATOR=1.
cd ../riscv-dv && make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_$(date +%F)
```

Summary lands at `$OUT_DIR/regression_summary.csv`.

**Useful overrides:**
- `TEST_LIST="riscv_amo_test riscv_loop_test"` — run a subset
- `ITER=N` — iterations per test
- `SIM_DEBUG=1` — enable debug `$display`s in `tb_mig_top.sv`
- `RVGEN=0` — fall back to pyflow (not recommended; see `CLAUDE.md` Common Issue #18)

**Re-use an existing build** (skip Vtb_top rebuild + skip generation):
```bash
cd riscv-dv && make compile_tests spike_gen sim trace format_csvs compare summarize \
     VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_<date>
```

Local rvgen patches live under `rvgen-patches/` (rv64imac user target +
`LrScInstrStream` distinct-rd fix). The cloned `rvgen/` directory is
gitignored — re-running `rvgen-patches/setup.sh` is idempotent.

## Regression Status

**70/70 tests PASSED** (branch `imac_virt_exc`)

| Test Suite | Result |
|------------|--------|
| riscv_arithmetic_basic_test | 10/10 |
| riscv_rand_jump_test | 10/10 |
| riscv_jump_stress_test | 10/10 |
| riscv_mmu_stress_test | 10/10 |
| riscv_loop_test | 10/10 |
| riscv_amo_test | 10/10 |
| riscv_ebreak_test | 10/10 |

## Documentation

- `CLAUDE.md` — Build instructions, architecture details, file organization
- `verilator_readme.md` — Verilator setup guide (in `temp_scripts/`)
- `EXCEPTION_TEST_PLAN.md` — Exception/interrupt test plan for Linux boot (in `temp_scripts/`)
