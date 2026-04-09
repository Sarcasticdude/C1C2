# Concordia-2 — RV64IMAC Out-of-Order RISC-V Processor

Concordia-2 is a 64-bit RISC-V processor (RV64IMAC) with out-of-order execution, featuring a Reorder Buffer (ROB), queue-based Load/Store Unit (LSU) with AMO support, hardware MMU with TLBs (Sv39), L2 cache, and a complete SoC with peripherals via Wishbone and AXI interconnects. The long-term goal is booting Linux.

---

## Current Status (Branch: `imac_virt_exc`)

**Regression: 70/70 tests PASSED** (7 test suites x 10 iterations each)

| Test Suite | Result |
|------------|--------|
| riscv_arithmetic_basic_test | 10/10 PASSED |
| riscv_rand_jump_test | 10/10 PASSED |
| riscv_jump_stress_test | 10/10 PASSED |
| riscv_mmu_stress_test | 10/10 PASSED |
| riscv_loop_test | 10/10 PASSED |
| riscv_amo_test | 10/10 PASSED |
| riscv_ebreak_test | 10/10 PASSED |

---

## Changes Made with Claude Code

The following changes were implemented across multiple sessions using Claude Code, progressing from initial AMO support through exception handling to DDR2 integration.

### Phase 1: AMO (Atomic Memory Operations) Support

- **AMO unit** (`lsu/amo_unit.sv`): New computation unit for AMOSWAP, AMOADD, AMOAND, AMOOR, AMOXOR, AMOMIN, AMOMAX, LR, SC
- **AMO FSM** in `lsu_controller.sv`: 6-state FSM (IDLE -> AMO_DRAIN -> AMO_LOAD -> AMO_COMPUTE -> AMO_STORE_WRITE -> AMO_COMPLETE)
- AMO stores bypass the store queue entirely via direct memory write
- Load queue extended with AMO metadata (is_amo, amo_op, amo_data)
- Forwarding unit updated to block WB forwarding for AMO results (flow through ROB instead)
- `div_hazard` false-positive fix in `hazard_controller.sv` (missing `exe_use_rs2_id` gate)

### Phase 2: Exception Handling via ROB Commit

- **ROB trap_flush**: Full ROB+RST reset on trap (previously retained stale entries after exceptions)
- **comp_q flush on trap**: Speculative store queue cleared on exception (ghost stores caused deadlock)
- **exception_inflight guard**: Gates CSR writes between exception detection and trap commit (prevented wrong-path CSR corruption)
- **trap_flush_prev**: Suppresses MEM-stage flush logic for one cycle after trap (prevented stale signals from corrupting ROB state)
- **LSU flush on trap**: `rob_flush_i` now includes `trap` signal (load/store queues retained stale entries after exceptions)
- **commit_exception**: ROB commit condition extended to include exception entries; reg_write suppressed on exception commit
- **mtval**: Added `mtval_value` field to ROB entry struct for correct faulting-address capture at commit time

### Phase 3: Exception Cause Fixes (Causes 0, 4, 5, 6, 7)

- **Cause 0 (Instruction address misaligned)**: Detect via `pc_sel_mem & pc_jump_mem[0]` (bit 0 only — 4N+2 addresses are valid with C extension)
- **Causes 4 & 6 (Load/store address misaligned)**: Inline case logic using `fun3_mem` + `mem_addr` low bits; LSU enqueue gated on misalignment
- **Causes 5 & 7 (Load/store access faults)**: Added dedicated MEM-stage `pmachecker` instance driven by virtual `mem_addr` (existing LSU pmachecker fires too late — at AXI-issue time)
- **ZICCLSM support**: Honor `ZICCLSM_SUPPORTED` parameter to suppress misalignment exceptions when hardware handles them transparently

### Phase 4: comp_q Orphan Fix and Related Bugs

- **Selective comp_q flush on branch redirect**: Circular ROB age comparison to flush only younger-than-flush-point entries (previously orphaned stores from wrong-path filled comp_q causing deadlock)
- **flush_stale_mem flag**: Gates LSU enqueue when MEM-stage pipeline register not yet cleared after flush
- **Stale mul/div completion guard**: ROB validates mul/div completion signals against entry validity before accepting (flushed instructions continued writing completions to re-allocated entries)
- **Verilog width promotion bug**: Explicit `PTR_WIDTH`-bit wires for ROB distance calculations (prevents 6-bit to 7-bit promotion breaking modular wrap-around)
- **FENCE.I / SFENCE.VMA num_entries corruption**: Added to ROB count logic skip condition (last-NBA-wins race was corrupting counter)
- **RST flush handling**: Implemented previously-unused `flush_rst`/`flush_reg_id` inputs in rst.sv

### Phase 5: DDR2 Integration Merge

- **Branch merge**: `imac_virtual_with_ddr2` merged into `imac_virt_exc` with all correctness fixes preserved
- **l2_cache.sv dual-mode**: `USE_MIG_DDR2` ifdef for raw 256-bit outport (MIG/FPGA) vs self-contained AXI outport (behavioral sim)
- **Uncached AXI master FSM**: 6-state FSM in data_path.sv for non-cacheable peripheral accesses bypassing D-cache (UC_IDLE -> UC_AR_WAIT -> UC_R_WAIT / UC_AW_WAIT -> UC_B_WAIT)
- **`is_dcacheable` gating**: DMMU output signal gates D-cache read/write; non-cacheable addresses routed to uncached AXI path
- **AXI crossbar SB port**: Connected to uncached AXI signals (was previously tied off); AXI ID width adapter (4-bit core -> 1-bit crossbar)
- **decode_control.sv**: Added opcode `7'b0000000` as NOP for flushed pipeline registers
- **New DDR2 modules**: `src/soc/mig_7series_0/`, `src/soc/axi2wb_bridge/`, `src/soc/core/axi_mig_id_adapter.sv`

### Infrastructure and Tooling

- **Verilator simulation support**: `verilator.mk` + `verilator.f` for open-source simulation (no VCS license required)
- **riscv-dv regression Makefile**: Full flow (generate -> compile -> spike -> simulate -> compare -> summarize) with `VERILATOR=1` support
- **SIM_DEBUG flag**: All debug `$display` outputs gated behind `SIM_DEBUG` define
- **Trace comparison fix**: Use ecall-truncated traces (`core_trace_n*.csv`) for accurate comparison
- **Pre-generated test regression** (`src/c2.mk`): Lightweight regression for cached test binaries

---

## Pending Work for Linux Boot

The following items remain before a Linux kernel can boot on Concordia-2. See `EXCEPTION_TEST_PLAN.md` for the full test plan.

### Critical (Linux will not boot without these)

| Item | Status | Description |
|------|--------|-------------|
| U-mode ecall (cause 8) | Untested | All Linux syscalls use ecall from U-mode |
| S-mode ecall (cause 9) | Untested | Linux <-> OpenSBI communication |
| Exception delegation (medeleg) | Untested | Linux runs in S-mode; needs exceptions delegated |
| Instruction page fault (cause 12) | Untested | Requires Sv39 page table setup |
| Load page fault (cause 13) | Untested | Demand paging, copy-on-write |
| Store/AMO page fault (cause 15) | Untested | Copy-on-write, dirty bit handling |
| Machine timer interrupt (MTI) | Untested | Scheduler tick (via CLINT) |
| Supervisor timer interrupt (STI) | Untested | Delegated timer for Linux kernel |
| SFENCE.VMA correctness | Untested | TLB flush after remap |

### Important (Linux will likely crash without these)

| Item | Status | Description |
|------|--------|-------------|
| Instruction access fault (cause 1) | Untested | Bad instruction fetch / PMP violation |
| Machine software interrupt (MSI) | Untested | IPIs on SMP |
| Machine external interrupt (MEI) | Untested | UART/device interrupts via PLIC |
| Supervisor software/external interrupts | Untested | Delegated device interrupts |
| Nested exceptions | Untested | mepc/mcause saved correctly |
| Exception during page table walk | Untested | Access fault mid-walk |
| PMP violation in S-mode | Untested | PMP blocks S-mode access |

### Infrastructure Needed

- **Sv39 page table builder**: Assembly stub to populate page tables and set SATP
- **S-mode harness**: _start that drops to S-mode via mret
- **OpenSBI port**: M-mode firmware for Linux boot
- **DDR2 bringup**: Test with `USE_MIG_DDR2` defined for FPGA builds
- **Address map updates**: `adrdecs.sv`, `wb_intercon.sv`, `config.vh` for DDR2 memory layout
- **AXI-to-WB bridge integration**: Replace legacy `wishbone_controller` with `axim2wbsp`

---

## Exception Coverage

| Cause | Exception | Status |
|-------|-----------|--------|
| 0 | Instruction address misaligned | FIXED |
| 1 | Instruction access fault | Untested |
| 2 | Illegal instruction | Working |
| 3 | Breakpoint (ebreak) | Working |
| 4 | Load address misaligned | FIXED |
| 5 | Load access fault | FIXED |
| 6 | Store/AMO address misaligned | FIXED |
| 7 | Store/AMO access fault | FIXED |
| 8 | U-mode ecall | Untested |
| 9 | S-mode ecall | Untested |
| 11 | M-mode ecall | Working |
| 12 | Instruction page fault | Needs Sv39 |
| 13 | Load page fault | Needs Sv39 |
| 15 | Store/AMO page fault | Needs Sv39 |

---

## Quick Start

### VCS Regression (full flow)
```bash
cd riscv-dv
make all
```

### Verilator Regression (no license required)
```bash
cd riscv-dv
make all VERILATOR=1
```

### Pre-generated Test Regression
```bash
cd riscv-dv
make -f ../src/c2.mk all
```

### Custom Assembly Test
```bash
cd riscv-dv
make all CUSTOM=1 ASM_TEST=path/to/test.S
```

See `CLAUDE.md` for full build instructions, architecture details, and file organization.
See `verilator_readme.md` for Verilator setup guide.
See `EXCEPTION_TEST_PLAN.md` for the Linux boot exception test plan.
