s# Concordia-2 — RV64IMAC RISC-V Processor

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
