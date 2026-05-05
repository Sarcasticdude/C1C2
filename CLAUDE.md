# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Concordia-2 is a RISC-V processor implementation featuring a 64-bit (RV64IMAC) pipelined core with out-of-order execution support. The design includes a Reorder Buffer (ROB), Load/Store Unit (LSU) with queue-based memory operations, MMU with TLBs, L2 cache, and a complete SoC with peripherals connected via Wishbone and AXI buses.

## Current Status (as of 2026-05-05)

**Active branch:** `lsu_amo_issue` — investigating remaining 2/7 failing riscv-dv tests
**Stable branch:** `imac_virt_exc` — 70/70 regression tests PASSED

### riscv-dv Test Status (7 tests in `TEST_LIST`)

| Test | Status | Instructions |
|------|--------|-------------|
| `riscv_arithmetic_basic_test` | ✅ PASS | 4927 |
| `riscv_jump_stress_test` | ✅ PASS | 494 |
| `riscv_loop_test` | ✅ PASS | 4650 |
| `riscv_rand_jump_test` | ✅ PASS | 4205 |
| `riscv_mmu_stress_test` | ✅ PASS | 800 |
| `riscv_amo_test` | ❌ UNKNOWN | stalls after 10973 instr |
| `riscv_ebreak_test` | ❌ UNKNOWN | stalls at 0x80010032 |

### Completed work
- AMO support (LR/SC, all RV64A operations) via dedicated AMO FSM in LSU
- Exception handling via ROB commit (causes 0, 2, 3, 4, 5, 6, 7, 11 working)
- comp_q selective flush, stale mul/div guard, FENCE.I/SFENCE.VMA ROB fixes
- DDR2 integration merged (l2_cache dual-mode via `USE_MIG_DDR2` ifdef, uncached AXI master FSM)
- MEM-stage pmachecker for fast access-fault detection

---

## Debug History: Store-Commit Deadlock (RESOLVED)

> This was the first major issue on this branch. It is now fixed. Documented here for reference.

### Symptom
`riscv_amo_test` / custom tests would deadlock with `commit_store` never firing.

### Root cause (identified 2026-05-04)
Out-of-order store execution caused comp_q to fill with **younger** stores while an **older** store at ROB head hadn't enqueued yet.

**Fix applied — lsu_rob_id_o split:**
The `lsu_rob_id_o` shared-mux bug was the original cause. `lsu_st_rob_id_o = st_rob_id_o` (always comp_q head) is now **separate** from `lsu_rob_id_o` (load completion path). Do **NOT** revert or merge these signals.

**Additional fixes applied in this phase:**
1. **Ghost-store detection in `store_unit.sv`:** `st_in_rob = ({1'b0, st_rob_dist} < rob_n_i)` gate in `do_enq` — prevents stale pipeline registers from enqueuing phantom stores
2. **Age-ordered forwarding:** Added `fwd_rob_id_i` with `bk_live & bk_older` check in `fwd_bsel_comp_bits` — prevents younger store from forwarding to older load
3. **`already_in_comp_q` live-range check:** Added check so a store can only be "already in comp_q" if its slot is actually live (not a recycled entry from a previous wrap-around)
4. **`STORE_QUEUE_DEPTH` 4→8:** Increased to give more headroom
5. **`rob_n` propagation chain:** Added `rob_n_o` ([$clog2(DEPTH):0]) output from `rob.sv`, wired through `data_path.sv` → `lsu.sv` → `store_unit.sv` as `rob_n_i`
6. **`rob_head_is_store_o`:** Added to `rob.sv`, wired through `data_path.sv` to `lsu.sv`

### Key gotcha about `commit_store` vs `commit`
In `rob.sv`, the actual advance signal is gated by `~lsu_rob_stall`, but `commit_store` output is NOT. `lsu_rob_stall = commit_store && comm_full`. When `comm_q` is full, the ROB stalls but `commit_store` stays 1. The `do_commit_move` in `store_unit.sv` is correctly gated by `!comm_full` — this path is safe.

---

## Debug History: I-Cache Deadlock After ROB_FLUSH (ACTIVE — NOT YET FIXED)

> This is the current blocking issue for `riscv_amo_test` and `riscv_ebreak_test`.

### Symptom
Both tests execute all instructions correctly (confirmed via trace comparison), then hang at the final function call:
- `riscv_amo_test`: stalls at `jal ra, 0x8000b4a4` (entry of `sub_2`) after 10973 instructions
- `riscv_ebreak_test`: stalls at `0x80010032`

All 10973 `riscv_amo_test` instructions match Spike perfectly — there is **no functional mismatch**, only a liveness failure (simulation never terminates).

### Evidence from PC_MON debug prints (added to `tb_mig_top.sv`)

`PC_MON` prints every 20 cycles after cyc=121700:
```
PC_MON @cyc=121860: fetch_pc=000000008000b4a4 icache=1 rob_n=0 comp_cnt=0
  ar_state=0 fifo_empty=0 inflight_v=1 inflight_addr=00002f80
  m_arv=0 m_arr=1 m_rv=0 m_rr=0 m_rl=0
```

Key observations:
- `fetch_pc=0x8000b4a4` — correct new PC after the JAL
- `icache=1` — I-cache stall is permanently asserted
- `rob_n=0, comp_cnt=0` — ROB and comp_q are empty (no deadlock in LSU)
- `ar_state=0` (AR_IDLE), `fifo_empty=0` — AXI adapter has a pending request at 0x8000b4a4
- `m_arr=1` — MIG is ready to accept the AR channel
- `inflight_addr=00002f80` — this is the **previous** fetch address (0x80002f80), showing the old request is still tracked as in-flight

The AXI adapter is NOT the bottleneck. The MIG is ready. The I-cache FSM (`ic_state_q`) is stuck.

### Sequence of events causing the deadlock

1. Core is fetching from 0x80002f80 (ic_state_q = IC_WAIT_ACK)
2. ROB issues a flush (`rob_flush_i`) to redirect to 0x8000b4a4
3. `redirect_now = 1` fires — sets `redirect_pending_q = 1`
4. The AXI response for 0x80002f80 arrives on the same or next cycle
5. In IC_WAIT_ACK: `if (icache_ack && redirect_active)` → treated as **stale ACK** → `icache_stall=1`, `ic_state_d = IC_IDLE`
6. Next cycle: IC_IDLE, new request for 0x8000b4a4, `icache_accept=1` → IC_WAIT_ACCEPT or IC_WAIT_ACK
7. **But `redirect_pending_q` has NOT cleared yet** — it only clears when `ic_state_q == IC_IDLE` (registered), so the NEXT state is already IC_WAIT_ACK but `redirect_pending_q` is still 1
8. When the new request's ACK arrives, `redirect_active=1` again → new ACK is also treated as stale
9. **Permanent deadlock**: every ACK for 0x8000b4a4 is classified as stale; fetch never completes

### Root cause in `rv64imac_top.sv`

```systemverilog
// redirect_pending_q only clears when ic_state_q == IC_IDLE (REGISTERED current state)
always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n)
        redirect_pending_q <= 1'b0;
    else if (redirect_now)
        redirect_pending_q <= 1'b1;
    else if (ic_state_q == IC_IDLE)    // ← uses current (registered) state
        redirect_pending_q <= 1'b0;
end
```

The problem: when `ic_state` transitions `IC_WAIT_ACK → IC_IDLE` (stale ACK dismissed), `redirect_pending_q` stays 1 for that cycle. On the very next clock, a new request for 0x8000b4a4 transitions to IC_WAIT_ACK. When its ACK arrives, `redirect_pending_q` is still 1 (because `ic_state_q == IC_IDLE` was true only for one cycle, and by then `ic_state_q` has already moved to IC_WAIT_ACK again). Result: permanent stale-ACK loop.

### Proposed fix (NOT YET APPLIED)

In `rv64imac_top.sv`, change the `redirect_pending_q` clear condition to use the **next state** (`ic_state_d`) instead of the current state:

```systemverilog
// BEFORE (buggy):
else if (ic_state_q == IC_IDLE)
    redirect_pending_q <= 1'b0;

// AFTER (proposed fix):
else if (ic_state_d == IC_IDLE)    // clear when ENTERING IC_IDLE, not when IN IC_IDLE
    redirect_pending_q <= 1'b0;
```

This ensures `redirect_pending_q` is cleared in the same cycle that `ic_state` enters IC_IDLE (i.e., when the stale ACK is dismissed), so that by the time the new request's ACK arrives, `redirect_pending_q` is already 0 and `redirect_active = 0`.

### AMO FSM flush fix (attempted, did NOT fix this bug but kept for correctness)

**What was tried:** Added `flush_i` port to `lsu_controller.sv` and conditional AMO FSM reset.

**First attempt (blanket flush — FAILED):** Reset the entire AMO FSM on every `flush_i` rising edge. This broke other tests (`comp_cnt` stall). Too aggressive.

**Second attempt (smart conditional flush — KEPT):** Reset only when the AMO was actually orphaned:
```systemverilog
// In lsu_controller.sv:
input logic flush_i,    // new port — connected to rob_flush_i in lsu.sv

logic flush_prev;       // detects rising edge of flush
always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n) flush_prev <= 1'b0;
    else          flush_prev <= flush_i;
end

// AMO FSM reset condition (added to existing always_ff):
if (flush_prev && !amo_at_head_i && amo_state != IDLE)
    amo_state <= IDLE;   // AMO was flushed away — reset FSM

// Also reset load/store in-progress flags under same condition:
end else if (flush_prev && !amo_at_head_i && amo_state != IDLE) begin
    store_in_progress <= 1'b0;
    load_in_progress  <= 1'b0;
end
```

**Result:** Test still UNKNOWN with same icache stall pattern. The AMO FSM was not the root cause of the I-cache deadlock, but the fix is correct for preventing a phantom AMO from holding up the LSU after a flush.

**Compilation errors encountered and fixed:**
- Duplicate `amo_at_head_i` port declaration — removed one copy
- `flush_prev` declared after its use in sensitivity list — moved declaration earlier

### Debugging tools added to `tb_mig_top.sv`

Under `ifdef SIM_DEBUG`, every 20 cycles after cyc=121700 (`amo_test` deadlock window):
```systemverilog
if (cycle_count > 121700 && (cycle_count % 20) == 0)
    $display("PC_MON @cyc=%0d: fetch_pc=%h ... icache=%b ... ar_state=%0d fifo_empty=%b inflight_v=%b inflight_addr=%h | m_arv=%b m_arr=%b m_rv=%b m_rr=%b m_rl=%b | ic_state=%0d redir_pend=%b redir_now=%b",
        ...,
        DUT.rv64imac_core_inst.ic_state_q,
        DUT.rv64imac_core_inst.redirect_pending_q,
        DUT.rv64imac_core_inst.redirect_now);
```

**IMPORTANT hierarchy note:** `ic_state_q`, `redirect_pending_q`, and `redirect_now` live in `rv64imac_top.sv` which is instantiated as `DUT.rv64imac_core_inst`. The `CTRL_UNIT` macro points to `DUT.rv64imac_core_inst.controller_inst` (i.e., `control_unit.sv`) — **do NOT use `CTRL_UNIT` for these signals**.

### Next steps to confirm and fix

1. **Run amo_test** with current `tb_mig_top.sv` to see `ic_state_q` and `redirect_pending_q` at cyc=121860
   ```bash
   cd riscv-dv && make resim TEST_LIST="riscv_amo_test" SIM_DEBUG=1 OUT_DIR=.../out_2026-05-04
   grep "PC_MON" .../riscv_amo_test/sim_dbg_0.log | tail -10
   ```
   Expected: `ic_state=2 redir_pend=1` — confirms the hypothesis

2. **Apply fix to `rv64imac_top.sv`:** Change `ic_state_q == IC_IDLE` → `ic_state_d == IC_IDLE` in the `redirect_pending_q` register

3. **Run full 7-test regression** and confirm all PASS

4. **Clean up** `PC_MON` debug prints from `tb_mig_top.sv` (or guard with `ifdef PC_MON_DEBUG`)

---

## In-progress: Store-commit deadlock — OOO store bypass (branch `lsu_amo_issue`)

> Kept for historical reference of the original problem statement before the above debug sessions.

**Previous fix (applied, confirmed working):**
The `lsu_rob_id_o` shared-mux bug was real and the fix is correct. `lsu_st_rob_id_o = st_rob_id_o` (always comp_q head) is now separate from `lsu_rob_id_o` (load completion path). That fix resolved the original AMO-specific deadlock. Do NOT revert or merge these signals.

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

- **`src/tb/tb_mig_top.sv`**: The **actual simulation top** used by `make resim` / VCS. All `SIM_DEBUG` debug `$display` prints live here. Do NOT edit `src/tb_top.sv` for simulation debug — it is NOT used by the riscv-dv flow.
- `src/tb_top.sv`: Legacy testbench at top level — NOT used by the VCS regression flow (riscv-dv/Makefile).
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
| `SIM_DEBUG` | Enable debug `$display` prints in `src/tb/tb_mig_top.sv` (the actual sim top; NOT `src/tb_top.sv`) |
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
