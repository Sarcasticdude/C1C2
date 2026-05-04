# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Concordia-2 is a RISC-V processor implementation featuring a 64-bit (RV64IMAC) pipelined core with out-of-order execution support. The design includes a Reorder Buffer (ROB), Load/Store Unit (LSU) with queue-based memory operations, MMU with TLBs, L2 cache, and a complete SoC with peripherals connected via Wishbone and AXI buses.

## Current Status (as of 2026-05-04)

**Active branch:** `lsu_amo_issue` — investigating AMO / store-commit deadlock
**Stable branch:** `imac_virt_exc` — 70/70 regression tests PASSED

### Completed work
- AMO support (LR/SC, all RV64A operations) via dedicated AMO FSM in LSU
- Exception handling via ROB commit (causes 0, 2, 3, 4, 5, 6, 7, 11 working)
- comp_q selective flush, stale mul/div guard, FENCE.I/SFENCE.VMA ROB fixes
- DDR2 integration merged (l2_cache dual-mode via `USE_MIG_DDR2` ifdef, uncached AXI master FSM)
- MEM-stage pmachecker for fast access-fault detection

### In-progress: Store-commit deadlock — OOO store bypass (branch `lsu_amo_issue`)

**Previous fix (applied, confirmed working):**
The `lsu_rob_id_o` shared-mux bug was real and the fix is correct. `lsu_st_rob_id_o = st_rob_id_o` (always comp_q head) is now separate from `lsu_rob_id_o` (load completion path). That fix resolved the original AMO-specific deadlock. Do NOT revert or merge these signals.

**NEW root cause (identified 2026-05-04 via waveform + SIM_DEBUG log):**

Out-of-order store execution causes comp_q to fill with **younger** stores while an **older** store at ROB head hasn't enqueued yet — `commit_store` can never fire → permanent deadlock.

**Exact sequence observed in `riscv_amo_test_apr30.S`:**
1. ROB entry #4 holds a store at PC `0x80002a18` with a **multiply data dependency** (rs2 not ready)
2. Younger stores at PC `0x2a1c` (rob_id=5), `0x2a28` (#8), `0x2a30` (#10), `0x2a70` (#26) have ready operands — they execute first and enqueue to comp_q
3. comp_q fills: `[#5, #8, #10, #26]` (depth=4 with synthesis reduction)
4. Store #4 finally resolves its multiply dependency and arrives at MEM stage (`mem_write_i=1` confirmed in LSU_DETAIL) — but comp_q is full, so it stalls
5. `commit_store = is_store[head=4] && (lsu_st_rob_id==5) && lsu_st_comp_valid` → **5 ≠ 4 → commit_store=0**
6. comp_q cannot drain → `lsu_stall=1` → pipeline frozen → deadlock

**Key evidence from `riscv-dv/out_2026-05-04/custom_test/sim_dbg_0.log`:**
- `ST_COMMIT @cyc=29956 rob_id=4` — first pass of entry #4 committed fine
- ROB went empty at cyc=30061 and 30153 (ring buffer rotation)
- `ST_ENQ rob_id=5 rob_head=4 comp_cnt=0→1 @cyc=30300` — store #5 bypassed store #4
- `STALL @cyc=30398 stall_for=101: mul=1` — store #4 was waiting for multiply
- `STALL @cyc=40398 stall_for=10101: lsu=1 st_comp_full=1 mem_write_i=1` — deadlock: store #4 at MEM, comp_q full

**Why `commit_store` and `commit` can diverge (important gotcha):**
In `rob.sv`, the actual advance signal is:
```systemverilog
assign commit = num_entries > 0 && rob_entries[head].valid
                && (complete | exception | (is_store && lsu_st_rob_id==head && lsu_st_comp_valid))
                && ~lsu_rob_stall;          // ← gated by lsu_rob_stall
```
But `commit_store` output (fed to store_unit as `commit_valid_i`) is:
```systemverilog
commit_store = rob_entries[head].is_store && (lsu_st_rob_id == head) && lsu_st_comp_valid;
// NOT gated by ~lsu_rob_stall
```
`lsu_rob_stall = commit_store && comm_full` (from `store_unit.sv`). When `comm_q` is full, the ROB is stalled via `lsu_rob_stall` but `commit_store` stays 1. The `do_commit_move` in store_unit is correctly gated by `!comm_full` so comp_q doesn't spuriously dequeue. This path is safe.

**Required fix — enforce in-order store enqueue to comp_q:**

The `comp_q` FIFO assumes stores enqueue in program order. The OOO execution engine violates this. Fix: block a younger store from entering comp_q when there is an older store (at ROB head, not yet in comp_q) still waiting.

**Implementation plan:**
1. Add output `rob_head_is_store_o` from `rob.sv` = `rob_entries[head].is_store` (1-bit)
2. Wire it through `data_path.sv` to `lsu.sv` as a new input (e.g. `rob_head_is_store_i`)
3. In `store_unit.sv`, add stall condition to `do_enq`:
   ```systemverilog
   // Block younger store if older store at ROB head hasn't enqueued yet
   wire older_store_pending = rob_head_is_store_i
                              && (enq_rob_id != rob_head_i)  // this store is not the ROB head's store
                              && (comp_empty || (comp_q[comp_head_ptr].rob_id != rob_head_i));
   // Then add: && !older_store_pending  to the do_enq condition
   ```
   This ensures: if ROB head is a store, ONLY that store can be the first to enqueue. Younger stores stall at the MEM/LSU interface until the older one enqueues.

**Band-aid (not a fix, just reduces probability):** Increase `STORE_QUEUE_DEPTH` back to 8 (was reduced to 4 for synthesis). With 8 slots the scenario requires 8 younger stores to bypass before deadlock.

**Failing test:** `riscv-dv/custom_tests/failed_tests/riscv_amo_test_apr30.S`

**Signals to watch (waveform / SIM_DEBUG):**
- `rob_entries[head].is_store` — is ROB head a store?
- `lsu_st_rob_id_o` vs `rob_inst.head` — must match for commit_store=1
- `store_unit_inst.comp_count` — fills with younger stores
- `LSU_DETAIL` print: `mem_write_i=1 st_ready=0 st_comp_full=1` = deadlock signature
- `ST_ENQ` print: watch for `rob_id != rob_head` when enqueuing — that's the bypass event

### Synthesis changes for Nexys A7-100T (on `lsu_amo_issue`)
- ROB_DEPTH reduced: 64 → 32 (in `data_path.sv` parameter)
- LSU queue depths: 4 (reduced from 8; user wants 8 for debugging — change `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH` defaults in `lsu.sv` back to 8 if needed)
- `ZIHPM_SUPPORTED=0`, `COUNTERS=12'd4` in `config.vh`
- crypto/PQC disabled in `filelist.f` and `verilator.f`: `aes_unit.sv`, `crypto_unit.sv`, all `pqc/*.sv` commented out; `crypto_bitmanip_lib.sv` kept (alu.sv requires it unconditionally)
- `+define+crypto` and `+define+pqc` commented out in `filelist.f`
- **NOT reduced yet**: PMP_ENTRIES still at 64 in config.vh — reducing to 16 requires editing `csr_file.sv` arrays (see synthesis_100t.md)

### Pending for Linux boot
U/S-mode ecalls, exception delegation (medeleg), page faults (causes 12/13/15), timer/software/external interrupts, Sv39 page table tests, OpenSBI port. See `EXCEPTION_TEST_PLAN.md` and `README.md`.

## Build and Simulation

### VCS Simulation (Primary)
```bash
cd src
make                    # Build and run VCS simulation
make simv               # Build simulator only
make run_simv           # Run existing simulator
make simv_synth         # Build for post-synthesis simulation
make kill               # Kill running simulations
```

### Verilator Simulation
```bash
cd src
make -f verilator.mk           # Build and run Verilator simulation
make -f verilator.mk build_verilator_sim  # Build only
make -f verilator.mk run       # Run only
make -f verilator.mk clean     # Clean build artifacts
```

### RISC-V DV Full Regression (riscv-dv/Makefile)

The primary end-to-end regression flow: generates random tests via riscv-dv, builds simv, runs VCS simulation, generates Spike traces, and compares.

```bash
cd riscv-dv
make all                # Full flow: dv_gen → build_simv → sim → trace → compare → summarize
make all CUSTOM=1 ASM_TEST=path/to/test.S   # Run a single custom assembly test
make asm_to_hex ASM_TEST=path/to/test.S      # Compile ASM → hex files only (no sim)
make run_hex ASM_TEST=path/to/test.S         # Compile ASM → hex → run VCS (no Spike compare)
make only_compare       # Re-compare existing traces without re-running sim
```

Configure in `riscv-dv/Makefile`:
- `TEST_LIST`: Space-separated test names (e.g., `riscv_arithmetic_basic_test riscv_mmu_stress_test`)
- `ITER`: Number of iterations per test (default: 10)
- `SEED`: Random seed for test generation
- `POST_SYNTH=1` / `POST_ROUTE=1`: Post-synthesis/route simulation mode

**Note:** The riscv-dv Makefile pipes simv output to `/dev/null`; run simv directly for debug prints.

### Lightweight Regression (src/c2.mk)

For running pre-generated test binaries (`.mem` files) without riscv-dv generation:

```bash
cd src
make -f c2.mk all              # Run full regression: build, simulate, trace, compare
make -f c2.mk only_compare     # Compare only (skip simulation)
make -f c2.mk summarize        # Generate summary report
```

Configure: `TEST_LIST`, `ITER`, `TESTS_DIR` (path to pre-generated `.mem` files).

### JTAG Debugging
```bash
cd src
make simv              # Terminal 1: Build and run simulator
make openocd           # Terminal 2: Launch OpenOCD
make run_gdb           # Terminal 3: Launch GDB (edit GDB_ELF path in Makefile first)
```

## Architecture

### Core Pipeline (src/soc/core/)

5-stage pipeline with out-of-order execution:

1. **IF**: Fetches from instruction memory via MMU (virtual→physical translation)
2. **ID**: Decodes, allocates ROB entries, reads register file
3. **EXE**: ALU, branch resolution, multiply/divide units
4. **MEM**: LSU processes loads/stores from queues via MMU/cache
5. **WB**: Commits instructions in-order via ROB

**Key Files:**
- `rv64imac_top.sv`: Top-level core module
- `data_path.sv`: Main datapath (~1500 lines) — central wiring hub
- `control_unit.sv`: Pipeline control and hazard handling
- `pipeline_controller.sv`: Stage enable/clear signals
- `forwarding_unit.sv`: All forwarding path selection
- `hazard_controller.sv`: Stall and hazard detection

### Reorder Buffer (ROB) (src/soc/core/rob/)

Enables out-of-order execution with in-order commit:
- Default depth: 64 entries (configurable)
- Tracks completion, exceptions, branch redirects
- Provides operand forwarding via `rob_rs1_data`/`rob_rs2_data`
- `rst.sv`: Register Status Table — maps architectural registers to ROB IDs

**Integration:** ID allocates entries; EXE/MEM update completion; WB commits and deallocates; LSU coordinates store commits.

### Load/Store Unit (LSU) (src/soc/core/lsu/)

Queue-based out-of-order memory operations:
- Load Queue (depth 8) and Store Queue (depth 8), configurable
- Store-to-load forwarding (`st_fwd_hit`) for memory disambiguation
- `amo_unit.sv`: Atomic memory operations (LR/SC, AMO ALU ops)
- AMO FSM in `lsu_controller.sv`: IDLE→AMO_DRAIN→AMO_LOAD→AMO_COMPUTE→AMO_STORE_WRITE→AMO_COMPLETE

**LSU Flow:**
1. MEM stage enqueues loads/stores into respective queues
2. `lsu_controller.sv` arbitrates between pending operations
3. Load unit checks store queue for forwarding
4. Completed loads signal ROB immediately
5. Stores remain in queue until ROB commits them

### MMU and TLB (src/soc/core/mmu/)

Virtual memory translation with hardware page table walker:
- `mmu.sv`: Top-level MMU (handles both instruction and data translation)
- `hptw.sv`: Hardware Page Table Walker (Sv39/Sv48)
- `tlb/tlb.sv`: Translation Lookaside Buffer with LRU replacement
- `pmpchecker.sv` / `pmachecker.sv`: Physical Memory Protection
- Generic library modules in `src/soc/core/generic/` (adders, muxes, counters, flops)

### Cache System

- `l2_cache.sv` / `l2_cache_axi.sv`: L2 cache with AXI interface
- `l2_cache_core.sv` / `l2_cache_core_vipt.sv`: Cache core logic (VIPT variant available)
- `data_mem_cache.sv`: Data memory with cache interface
- 32-bit variants (`*_32.v/sv`) exist for legacy/alternative configurations

### Forwarding and Hazards

Forwarding paths: EXE→EXE, MEM→EXE, WB→EXE, ROB-based (out-of-order results), multi-stage multiply (`mul_rd_stage2/3/4`), store-to-load within LSU.

**Hazard stalls:** Load-use, ROB full, LSU queue full, multiply/divide busy, `div_hazard` in `hazard_controller.sv`.

### Multiply/Divide Units

- **Multiply** (`mul_unit.sv`): Multi-cycle with stage-by-stage forwarding
- **Divide** (`div_unit.sv`): Iterative with busy/ready handshaking
- Both integrate with ROB for completion signaling

### SoC Integration (src/soc/)

- `soc_top.sv`: Top-level SoC (~1000 lines) — core + interconnect + peripherals
- `nexys_a7_fpga_top.sv`: FPGA wrapper (Nexys A7)
- `io_mux.sv`: Pin multiplexing between peripherals

**Interconnects:**
- `WishboneInterconnect/wb_intercon.sv`: Address-based routing to peripherals
- `WishboneInterconnect/wishbone_controller.sv`: Core-to-Wishbone bridge
- `AxiInterconnect/axi_intercon.sv`: PULP AXI crossbar (for D-cache interconnect)

**Peripherals** (src/soc/uncore/): GPIO, UART, SPI (with flash controller), I2C, CLINT (timer), PLIC (interrupts), PTC (PWM).

### Debug System (src/soc/debug/)

RISC-V Debug Module with JTAG interface:
- `dtm.sv` → `dm.sv` → core via abstract register interface
- `core_dbg_fsm.sv`: Manages core halt state
- OpenOCD compatible via remote bitbang (SimJTAG in simulation)

### Crypto Extensions (Optional)

Enabled via `+define+crypto` and `+define+pqc`:
- `crypto/crypto_unit.sv`: AES and bit manipulation instructions
- `pqc/pqc_top.sv`: Post-quantum crypto accelerator (Montgomery multiplication)

## Testbench and Verification

### Testbench (src/tb/)

- `tb_top.sv`: Top-level testbench (note: at `src/tb_top.sv`, not inside `tb/`)
- `tb/core_logger.sv`: Logs instruction execution
- `tb/tracer.sv`: Detailed trace generation (enabled with `+define+tracer`)
- `tb/SimJTAG.sv/cc`: JTAG simulation interface

**Test directories:** `tb/assembly_tests/`, `tb/jtag_tests/`, `tb/drivers/`, `tb/blinky/`

### Trace-Based Verification Workflow

1. Run simulation → generates `trace_core_00000001.log`
2. `scripts/core_log_to_trace_csv.py` converts to CSV
3. `scripts/spike_log_to_trace_csv.py` converts Spike logs to CSV
4. `scripts/instr_trace_compare.py` compares core vs. Spike traces
5. `scripts/regression_summary.py` generates pass/fail summary

## Compilation Defines

Key defines in `filelist.f` and `verilator.f`:

| Define | Purpose |
|--------|---------|
| `VCS_SIM` | VCS-specific simulation paths |
| `VIVADO_SIM` | Vivado/Verilator compatibility |
| `USE_SRAM` | TSMC SRAM instead of RTL memory models |
| `tracer` | Enable instruction tracing |
| `crypto` / `pqc` | Cryptographic / post-quantum extensions |
| `JTAG` | Enable JTAG debug interface |
| `SIM_DEBUG` | Enable debug `$display` prints in tb_top.sv |
| `USE_MIG_DDR2` | Use MIG DDR2 controller (FPGA builds); exposes raw 256-bit outport from l2_cache |
| `POST_SYNTH` / `POST_ROUTE` | Post-synthesis/route simulation |

## Common Issues and Gotchas

1. **64-bit Transition**: Core was upgraded from RV32 to RV64. Legacy 32-bit assumptions may exist in comments.

2. **ROB Integration**: Instructions complete out-of-order but commit in-order. Always check ROB state when debugging instruction flow.

3. **LSU Queue Depths**: Default 8-entry queues may fill under heavy memory traffic. Adjust `LOAD_QUEUE_DEPTH` and `STORE_QUEUE_DEPTH` parameters.

4. **Forwarding Paths**: Complex forwarding includes ROB-based, multi-stage multiply, and LSU store-to-load. Check all paths when debugging data hazards.

5. **Memory Alignment**: LSU handles misaligned accesses via `load_bsel_decoder.sv` and `store_unit.sv`.

6. **Cache Data Timing**: `inport_data_rd_o` from cache is combinational, NOT stable after ack — must latch on ack cycle.

7. **`dummy_ack` in data_path.sv**: Bridges LSU↔cache interface (not direct `mem_ack_mem`).

8. **Wishbone Timing**: Peripherals may take multiple cycles to respond. Check `mem_ack` and `stall_pipl`.

9. **Store unit queues**: `comp_q` (speculative) is flushed on pipeline flush; `comm_q` (committed) is NOT flushed — committed stores must reach memory.

10. **AMO stores**: Bypass the store queue entirely via direct memory write (`amo_store_issue_o`). They do NOT go through comp_q.

11. **`lsu_rob_id_o` vs `lsu_st_rob_id_o`**: Two separate signals exist post-fix. `lsu_rob_id_o` is used by ROB to mark load/AMO completions (load's ROB ID when in-flight). `lsu_st_rob_id_o` is always `comp_q[head].rob_id` — used only for `commit_store` check. **Never merge these back into one signal.**

12. **`commit_store` requires `lsu_st_comp_valid`**: `lsu_st_comp_valid = !comp_empty` (comp_q has entries). If comp_q is empty when a store is at ROB head, `commit_store=0` → deadlock. AMO instructions complete via the `complete` bit path, NOT via `commit_store`, so they need `is_store=0` OR `complete=1` in the ROB entry.

## File Organization

```
src/
├── soc/
│   ├── core/              # Processor core
│   │   ├── lsu/           # Load/Store Unit + AMO
│   │   ├── rob/           # Reorder Buffer + Register Status Table
│   │   ├── mmu/           # MMU, PMP, PMA
│   │   │   └── tlb/       # TLB with LRU
│   │   ├── generic/       # Shared library (adders, muxes, flops, counters)
│   │   ├── crypto/        # AES, bit manipulation
│   │   ├── pqc/           # Post-quantum crypto
│   │   ├── l2_cache*.sv   # L2 cache modules
│   │   └── data_path.sv   # Main datapath wiring
│   ├── uncore/            # Peripherals (gpio, uart, spi, i2c, clint, plic, ptc)
│   ├── debug/             # JTAG debug module
│   ├── WishboneInterconnect/
│   ├── AxiInterconnect/   # PULP AXI crossbar
│   ├── axi2wb_bridge/     # AXI-to-Wishbone bridge (DDR2 integration)
│   ├── mig_7series_0/     # Xilinx MIG DDR2 controller (FPGA)
│   └── soc_top.sv
├── tb/                    # Testbenches, tests, test data
├── scripts/               # Verification scripts (Python)
├── tb_top.sv              # Top-level testbench
├── Makefile               # VCS build
├── c2.mk                  # Lightweight regression
├── verilator.mk           # Verilator build
├── filelist.f             # VCS file list
└── verilator.f            # Verilator file list

riscv-dv/                  # Google RISC-V DV + full regression Makefile
```
