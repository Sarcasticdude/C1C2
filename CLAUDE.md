# CLAUDE.md

Guidance for Claude Code working in this repo.

## Project Overview

Concordia-2 is a RISC-V RV64IMAC pipelined core with OOO execution: ROB, queue-based LSU, MMU+TLBs, L2 cache, and a SoC with peripherals over Wishbone/AXI.

## Current Status (2026-05-07)

- **Active branch:** `imac_main` (HEAD = `dcc2505`).
- **Stable branch:** `imac_virt_exc` (70/70 regression PASS).
- **Regression:** 7/7 riscv-dv PASS at ITER=1; **70/70 PASS at ITER=10** (~32 min wallclock).
- **Phase 1 + Phase 2 of Yocto enablement done.** Awaiting OpenSBI + Yocto image to start Step 5 (Linux boot).

### riscv-dv TEST_LIST — ALL PASS
`riscv_arithmetic_basic_test`, `riscv_jump_stress_test`, `riscv_loop_test`, `riscv_rand_jump_test`, `riscv_mmu_stress_test`, `riscv_amo_test`, `riscv_ebreak_test`.

### Completed work
- AMO support (LR/SC, all RV64A) via dedicated AMO FSM in LSU.
- Exception handling via ROB commit (causes 0,2,3,4,5,6,7,11).
- comp_q selective flush, stale mul/div guard, FENCE.I/SFENCE.VMA ROB fixes.
- DDR2 integration (l2_cache dual-mode via `USE_MIG_DDR2`, uncached AXI master FSM).
- MEM-stage pmachecker for fast access-fault detection.
- Load-queue duplicate-tracking fix (CAM + `last_pop_*` shadow latch — see Common Issue #13).
- Phase 2 (commit `eece5fc`): ACLINT-compliant CLINT decode + PLIC S-mode context.
- Regression flow parallelized (commit `a537a3a`): per-test scratch dirs, parallel VCS dv_gen, `SIM_DEBUG`/`DUMP_VCD` default 0, `ISS_TIMEOUT` 30→300, hardened compare against stale-CSV poisoning.
- ECALL drain fix (commits `a537a3a`/`dcc2505`): `tb_mig_top.sv` now waits for `DATA_PATH.trap` (not just `ecall_mem`) with 2000-cycle cap. See Common Issue #14.
- `STALE_*_BLOCKED` debug-print width-promotion bug fixed (`dcc2505`). See Common Issue #15.
- **Verilator regression enabled (branch `verilator_fix`): 70/70 PASS at ITER=10 in ~90s.** Four RTL/build fixes: (1) `l2_cache.sv` always exposes `mem_out_*` (was `USE_MIG_DDR2`-gated, broke non-MIG path); (2) `verilator.f` adds 7 axi2wb_bridge files + `l2_cache_core_vipt.sv`; (3) `axi_mem_slave_inst` 64KB→256KB so `.text @ 0x80000000` and `.data @ 0x80020000` don't alias under 16-bit mask (Common Issue #16); (4) `csr_file.sv` ORs in `mstatus[35:32] = 4'b1010` (RV64 SXL/UXL hardwire) on read so Spike compare matches (Common Issue #17). Pyflow porting attempted but pyvsc 0.9.4 has too many compat gaps — see Common Issue #18.
- **rvgen integrated as the default Verilator-flow generator (`RVGEN=1`, default).** Pure-Python (PyYAML only), no constraint solver. **70/70 PASS at ITER=10 in ~52s** (vs ~90s with VCS-staged `.S`). Setup is one-shot: `bash rvgen-patches/setup.sh` clones LogicX-Tatsu/rvgen, bootstraps Python 3.11 via `uv`, applies our patches, and installs the venv. Patches under `rvgen-patches/`: (a) `rv64imac.yaml` user target (rvgen ships `rv32imac` + `rv64imc` but not `rv64imac`); (b) `0001-amo-streams-distinct-base-dest.patch` — fix `LrScInstrStream` allowing `dest == base` so LR clobbers its own address register and the following SC takes a misalign/access fault. Pyflow path retained as `RVGEN=0` fallback. See Common Issue #19.

---

## Yocto Linux Boot Enablement Plan (active workstream)

Source of truth for required RTL changes: `~/RTL_CHANGES_REQUIRED.md` (audited 2026-05-06; some claims wrong — see notes).

### Phase 1 — DONE 2026-05-06

- **Issue 6 — mtime tick rate**: `clint_wb.sv` now uses ÷5 prescaler (`tick_div`) so mtime ticks at 10 MHz from the 50 MHz core clock.
- **Issue 1 — SATP WARL legalizer**: `csr_file.sv` SATP write block computes `next_satp_pre` against `SATP_WR_MASK`; if MODE is Bare (0) or Sv39 (8) commit whole, else preserve current MODE field while updating ASID/PPN.
- **Issue 2 — wire PLIC `irq_o` to core**: in `soc_top.sv`, `external_irq = |irq_mode_vec` (later replaced in Phase 2 by per-context M/S signals).
- **Side fix:** `verilator.f` had an inline `# keep:` comment on a filelist line — Verilator's `-f` parser only accepts line-leading `#`. Moved off-line.

### Phase 2 — DONE 2026-05-06 (commit `eece5fc`)

- **Issue 5 — ACLINT-compliant CLINT decode** (`clint_wb.sv:3-12`): MSIP @ `0x20010000`, MTIMECMP @ `0x20014000/04`, MTIME @ `0x2001BFF8/BFFC`. The legacy `0x20000Cxx` flat layout fell *outside* the wishbone window (CLINT base `0x20010000`/MASK `0xffff0000`); every MMIO access silently fell to the default case. Invisible until OpenSBI/Linux because no riscv-dv test pokes CLINT MMIO. **Do NOT revert.**
- **Issue 3 — PLIC S-mode context** (`plic_pkg.sv`, `plic_core.sv`, `soc_top.sv`, `rv64imac_top.sv`, `data_path.sv`, `csr_file.sv`):
  - `NUM_CONTEXTS = 2`. Per-context arrays for `en_reg`/`thr_reg`/`claim_sig`/`complete_sig`/`claim_id`/`max_priority`/`max_id`. Per-context priority chain via `generate`. Address decode hardcoded for M/S pair (M @ stock; S @ +0x80/+0x1000 per RISC-V PLIC spec). `ip_reg` shared, clears if any context claims a source.
  - Replaced single `external_irq`/`irq_mode_vec` port chain with separate `m_external_irq`+`s_external_irq` through `rv64imac_top` → `data_path` → `csr_file`.
  - `csr_file.sv`: removed `mideleg[11]`-based external-IRQ demux. Now `irq_m_ext = m_external_irq`, `irq_s_ext = s_external_irq` direct. `mideleg[11]` controls trap delegation, NOT the IRQ source. `mideleg[5]` timer demux left intact pending review.

### Removed from plan

- **Issue 4 (sv57 HPTW) — DROPPED.** RTL doesn't have an `L4_ADR` state; HPTW FSM is `L0..L3` (sv48 max). `VPN_BITS=36`/`PPN_BITS=44`/`PA_BITS=56` are sv48-bounded. `vm64check.sv` only validates SV39 upper bits. Right fix is the SATP WARL clamp (Issue 1) — reject sv57 at the CSR.

### Deferred

- **Issue 7 (ASID-selective TLB flush)** — TLB CAM at `tlbcamline.sv:60-77` *does* have ASID tagging; doc claim wrong. Current broad flush is functionally safe; revisit only if SFENCE.VMA churn shows as perf bottleneck.

### Step 5 — OpenSBI + Linux boot attempt (blocked on inputs)

**Inputs needed:**
1. OpenSBI `fw_jump.bin` targeting this SoC (DRAM @ `0x80000000`, UART at existing wb_intercon offset).
2. Kernel image (`Image`/vmlinux) + initramfs, RV64IMAC + Sv39 + ACLINT.
3. DTS/DTB: CLINT @ `0x20010000`, PLIC @ `0x21000000` w/ M+S contexts, UART, DRAM.

**Boot sequence target:** Reset → ROM → DRAM `0x80000000` (OpenSBI fw_jump) → OpenSBI sets up M-mode trap, mideleg/medeleg, `mret`s to S-mode kernel → kernel probes ACLINT/PLIC, brings up timer+console.

**Run:** Place fw_jump+kernel+initramfs in existing memory image format (`.mem` or DDR2 backing). `make resim CUSTOM=1 ASM_TEST=...`. `tracer` enabled. Watch UART monitor in `tb_mig_top.sv`.

**Likely first issues:** DTS/peripheral layout mismatch; A/D bit handling (no HW update — kernels expecting `menvcfg.HADE` will fault); OpenSBI ecall paths the regression doesn't reach; sim timeout (`tb_mig_top.sv:840` `repeat(2000000)`) may need bumping for million-instruction boots; `mideleg[5]` timer demux may need direct-routing like external IRQ.

### What NOT to do

- Do NOT add Sv48/sv57 to SATP WARL legal set without extending HPTW/TLB/vm64check/params.
- Do NOT revert load_unit's CAM + `last_pop_*` scheme back to a stateful `last_enq_rob_id` register. See Common Issue #13.
- Do NOT enable ASID-selective TLB flush (Issue 7 deferred).
- Do NOT re-merge `m_external_irq`/`s_external_irq` back into a single port; do NOT restore the `mideleg[11]`-based demux.
- Do NOT change CLINT's ACLINT params back to legacy `0x20000Cxx`.
- Do NOT regress the ECALL trap-wait drain at `tb_mig_top.sv:907-933` (2000-cycle `drain_cap` + wait-for-`DATA_PATH.trap`). See Common Issue #14.
- Do NOT "fix" `div_unit.sv` `start_ff` carry-over with a clear-on-`ready_o`. The original logic is correct (back-to-back divs latch at the right cycle because EXE register stalls during `div_conflict`). The "back-to-back div hangs" symptom was the ECALL premature-exit bug, not div_unit.
- Do NOT shrink `axi_mem_slave_inst.MEM_BYTES` below 256KB in `soc_top.sv` (Common Issue #16) or remove the `mstatus[35:32]` SXL/UXL OR-in at `csr_file.sv:940` (Common Issue #17).
- Do NOT re-gate `l2_cache.sv`'s `mem_out_*` ports behind `USE_MIG_DDR2`. `data_path.sv` always uses them and instantiates the external `l2_cache_outport` for both flows.
- Do NOT enable pyflow generation in the Verilator regression flow without `timeout 60` on Spike — pyflow can produce non-terminating assembly that fills disk with multi-GB trace logs (Common Issue #18).
- Do NOT delete `rvgen-patches/` or `bash rvgen-patches/setup.sh` produces a non-functional rvgen. The patch fixing `LrScInstrStream` `dest != base` distinctness is essential — without it `riscv_amo_test_0` mismatches Spike on a misaligned-AMO trap (Common Issue #19).

---

## Debug History — Lessons (DO NOT REGRESS)

### Store-commit deadlock — RESOLVED
Original cause: `lsu_rob_id_o` was a shared mux. Fix: split into `lsu_st_rob_id_o = st_rob_id_o` (always comp_q head) vs `lsu_rob_id_o` (load completion path). **Never merge these.** Additional fixes: ghost-store gate (`st_in_rob = ({1'b0,st_rob_dist} < rob_n_i)`), age-ordered forwarding (`fwd_rob_id_i` w/ `bk_live & bk_older`), `already_in_comp_q` live-range check, `STORE_QUEUE_DEPTH` 4→8, `rob_n` propagation chain, `rob_head_is_store_o`. Note: in `rob.sv`, `commit_store` output is NOT gated by `~lsu_rob_stall`; the advance signal is. Store path is correctly gated by `!comm_full` in `store_unit.sv`.

### I-Cache deadlock after ROB_FLUSH — MISDIAGNOSIS, DROPPED
Symptom (amo/ebreak hangs) was a sim-timeout artifact, not RTL. The 100T-shrink commit had shortened `tb_mig_top.sv` timeout ~16× (cycle counter → 1500us hard cap). Restored `repeat(2000000) @(posedge ui_clk)` at `tb_mig_top.sv:840`. **Do NOT change `ic_state_q == IC_IDLE` to `ic_state_d` based on the dropped narrative.** A defensive AMO-FSM flush guard was kept anyway: in `lsu_controller.sv`, on flush rising edge with `!amo_at_head_i && amo_state != IDLE`, reset `amo_state` and clear `store_in_progress`/`load_in_progress` — correct for preventing phantom AMOs holding the LSU after a flush.

### load_unit duplicate tracking across ROB wrap-around — RESOLVED 2026-05-06
Original `last_enq_rob_id` latch only cleared on flush or different incoming `rob_id`. After 32 ROB allocations the same numeric `rob_id` recurred for a fresh load, but the stale latch matched and dropped it → ROB head wedged → IF stalled → permanent deadlock. **Fix** (`load_unit.sv`): CAM scan over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS a 1-cycle `last_pop_*` shadow latch (set on `do_deq`, cleared on gap or different `rob_id`). `is_duplicate = is_duplicate_cam || (last_pop_valid && (ld_rob_id_i == last_pop_rob_id))`. **Do NOT** clear `last_pop_valid` on `!ld_valid_i` alone without keeping the CAM check — during AMO `ld_valid_i = mem_read_i & ~amo_active = 0`, and a too-aggressive clear lets the AMO re-enqueue itself and infinite-loop.

### ECALL premature-exit causing div false-fail — RESOLVED 2026-05-07
Symptom: at ITER=10, `riscv_jump_stress_test` iters 1/2 reported `FAILED N matched, 1 mismatch` on a `divw`/`remu` with "5 instructions left in trace spike". Root cause: `tb_mig_top.sv` broke out of the wait loop the moment `ecall_mem` pulsed (ecall reaching MEM), with no wait for retire. A divu_int mid-compute (~32 cycles) was cut off, ROB head wedged on the unfinished div, ecall (younger in ROB) never retired. **Fix** (`tb_mig_top.sv:907-933`): after `ecall_mem`, enter `fork`/`join_any` waiting for `DATA_PATH.trap` (the actual retire signal) with 2000-cycle `drain_cap` as safety net. Originally a fixed `repeat(500)` in `a537a3a`; refined to trap-wait in `dcc2505` so drain exits ~60 cycles after ecall on normal tests. Outer `sim_timeout` (2M cycles) catches genuine hangs. **Do NOT revert** to bare `if (ecall_mem) break;` followed by `$finish`. **Do NOT** "fix" `div_unit.sv` for this — the hardware was always correct.

### `STALE_*_BLOCKED` debug-print width-promotion bug — FIXED in `dcc2505`
At `tb_mig_top.sv:871-895`, the print recomputed `(rob_id - head) < num_entries` inline; Verilog widened to the comparison's max width (6b from `num_entries`), wrapping differently than the rtl guard at `rob.sv:295-299` (explicit 5b `*_rob_dist` wires). Result: print fired on every normal completion where `rob_id < head` numerically (post-wrap). Fix references `rob_inst.{mul,div}_rob_dist` directly, mirroring the rtl guard. **Do NOT revert** to inline subtraction.

### Verilator regression brought up — RESOLVED 2026-05-07 (branch `verilator_fix`)
Three independent bugs hidden behind each other gated the Verilator path; all now fixed.

(1) **Build broken silently:** `data_path.sv` was refactored to instantiate `l2_cache_outport` externally and unconditionally wire `l2_cache.mem_out_*`, but `l2_cache.sv` only exposed those ports under `USE_MIG_DDR2`. VCS regression (always defines `USE_MIG_DDR2`) was unaffected; Verilator (no MIG) couldn't build. Fix: drop the `USE_MIG_DDR2` ifdef in `l2_cache.sv` — `mem_out_*` always exposed, internal `l2_cache_outport` instance removed (now lives in `data_path.sv` for both paths). Plus `verilator.f` was missing 7 axi2wb_bridge files and `l2_cache_core_vipt.sv` (the latter excluded with a stale "not used by 32-bit I-cache" comment, but `l2_cache.sv` instantiates it for D-cache).

(2) **Test executes but registers stay 0 / no trace emitted:** `axi_mem_slave_inst` in `soc_top.sv` was 64KB. riscv-dv's `link.ld` puts `.text @ 0x80000000` and `.data @ 0x80020000` — under 16-bit address mask both map to offset 0. Data writes corrupt instructions; PC advances through garbage, ROB never allocates valid entries, no commits, no `trace_core_*.log` produced. Fix: `MEM_BYTES = 1<<18` (256KB) so `0x80000000` → 0 and `0x80020000` → `0x20000` are distinct. See Common Issue #16.

(3) **`riscv_ebreak_test` fails 4/10 with `mstatus` SXL/UXL mismatch:** Spike returns `mstatus[35:32] = 4'b1010` on RV64 (SXL=2, UXL=2 per spec — XLEN=64 markers); `csr_file.sv` had no SXL/UXL bits in `mstatus_reg`, returning 0. Fix: OR-in `64'h0000_000a_0000_0000` on the mstatus read path. Same RTL gap was always present in VCS path too — older test seeds (`out_2026-04-16`) just didn't `csrr mstatus` enough to expose it. See Common Issue #17.

Result: 7 tests × 10 iters = 70/70 PASS, end-to-end ~90s with VCS-generated `.S` files. Pyflow self-generation was attempted (multiple try/except fallbacks for pyvsc 0.9.4 compat) but abandoned — the constraint relaxations can produce infinite-loop assembly that hangs Spike (saw 100+ GB trace dumps before disk fill). Use VCS-generated `.S` files; see Common Issue #18.

### Synthesis (Nexys A7-100T, branch `lsu_amo_issue`)
ROB_DEPTH 64→32; LSU queue depths 4 (defaults still 8 — change `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH` if needed); `ZIHPM_SUPPORTED=0`, `COUNTERS=12'd4`; crypto/PQC disabled in `filelist.f`/`verilator.f` (but `crypto_bitmanip_lib.sv` kept — `alu.sv` needs it unconditionally); `+define+crypto`/`+define+pqc` commented out. PMP_ENTRIES still at 64 — reducing to 16 needs `csr_file.sv` array edits (see `synthesis_100t.md`).

---

## Build and Simulation

### VCS (primary)
```bash
cd src && make            # build + run
make simv                 # build only
make run_simv             # run existing simv
make simv_synth           # post-synthesis sim
make kill                 # kill running sims
```

### Verilator
```bash
cd src && make -f verilator.mk           # build + run (just Vtb_top, no test)
make -f verilator.mk build_verilator_sim
make -f verilator.mk run
make -f verilator.mk clean
```

**Verilator full regression — 70/70 PASS at ITER=10** (branch `verilator_fix`).

**Default path: rvgen** — pure-Python generator, ~52s end-to-end, no constraint
solver, no infinite-loop assembly. One-shot setup, then a single `make all`:
```bash
# 0) One-time: clone + venv + apply our patches.
bash rvgen-patches/setup.sh
# 1) Build Vtb_top (needed once per RTL change).
cd src && make -f verilator.mk build_verilator_sim
# 2) Run regression. RVGEN=1 is the default when VERILATOR=1.
cd ../riscv-dv && make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_$(date +%F)
```

**Fallback path: VCS-staged `.S` files** — older approach, ~90s, used if rvgen
is unavailable. Stage `.S` files from a VCS regression and run from
`compile_tests` onward:
```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && rm -rf out_2026-MM-DD && \
  for t in riscv_arithmetic_basic_test riscv_jump_stress_test riscv_loop_test \
           riscv_rand_jump_test riscv_mmu_stress_test riscv_ebreak_test riscv_amo_test; do
    mkdir -p out_2026-MM-DD/$t/asm_test
    cp /mnt/storage/hammad/Concordia-2/riscv-dv/out_2026-04-16/$t/asm_test/${t}_*.S \
       out_2026-MM-DD/$t/asm_test/
  done
make compile_tests spike_gen build_sim sim trace format_csvs compare summarize \
     VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_2026-MM-DD \
     TEST_LIST="riscv_arithmetic_basic_test riscv_jump_stress_test riscv_loop_test \
                riscv_rand_jump_test riscv_mmu_stress_test riscv_ebreak_test riscv_amo_test"
```

**Pyflow path (`VERILATOR=1 RVGEN=0`)** — kept for reference but NOT recommended
(see Common Issue #18 — pyvsc 0.9.4 produces non-terminating assembly).

Tooling: `~/local/bin/verilator` (5.028), `/opt/riscv/bin/spike`,
`/opt/riscv/bin/riscv64-unknown-linux-gnu-gcc`, `riscv-dv/.venv` (pyvsc, pandas,
bitstring — symlink to other worktree's venv); `rvgen/.venv` is python 3.11
bootstrapped by `rvgen-patches/setup.sh` via `uv`.

### riscv-dv full regression
```bash
cd riscv-dv
make all                  # dv_gen → build_simv → sim → trace → compare → summarize
make all CUSTOM=1 ASM_TEST=path/to/test.S
make asm_to_hex ASM_TEST=...           # ASM → hex only
make run_hex ASM_TEST=...              # ASM → hex → VCS (no Spike compare)
make only_compare         # re-compare existing traces
make resim                # rebuild simv + re-run existing tests
```

Configurable in `riscv-dv/Makefile`: `TEST_LIST`, `ITER` (per-test), `SEED`, `SIM_DEBUG` (per-cycle `$display` in `tb_mig_top.sv`; default 0), `DUMP_VCD` (default 0; ~3-5x runtime cost), `ISS_TIMEOUT` (default 300s), `POST_SYNTH=1`/`POST_ROUTE=1`.

**Parallel sim flow** (`a537a3a`): each `(test,iter)` gets `$(OUT_DIR)/<test>/sim_scratch_<i>/` with symlinks to `simv`+`simv.daidir` plus per-test `tb/inst_formatted.hex`/`tb/data_formatted.hex`. All sims `&` then `wait`; 70 simvs at ITER=10 ≈ 32 min on 72-core. Per-simv stdout → `<scratch>/sim_dbg.log` then copied back. daidir is symlinked (safe under current flag set; if `-debug_all`/`-kdb`/`-cm` re-added, daidir becomes writable → need per-test copies). Trace/format/compare still sequential; hardened against stale CSV poisoning (cleaned each iter, stderr captured, missing inputs → `WARN:` not crash).

**Triage one failing seed without nuking regression:**
```bash
make all CUSTOM=1 ASM_TEST=custom_tests/failed_tests/<test>.S \
    OUT_DIR=$(pwd)/out_<unique>
```
The `clean` inside `make all` only wipes `$(OUT_DIR)`.

### Lightweight regression (`src/c2.mk`)
Pre-generated `.mem` binaries, no riscv-dv generation:
```bash
cd src && make -f c2.mk all
make -f c2.mk only_compare
make -f c2.mk summarize
```
Configure `TEST_LIST`, `ITER`, `TESTS_DIR`.

### JTAG debugging
```bash
cd src
make simv          # T1
make openocd       # T2
make run_gdb       # T3 (edit GDB_ELF in Makefile)
```

---

## Architecture

### Core Pipeline (`src/soc/core/`)
5-stage with OOO execution:
1. **IF** — fetch via MMU (V→P).
2. **ID** — decode, ROB allocation, regfile read.
3. **EXE** — ALU, branch, mul/div.
4. **MEM** — LSU processes from queues via MMU/cache.
5. **WB** — in-order ROB commit.

Key files: `rv64imac_top.sv`, `data_path.sv` (~1500 lines, central wiring hub), `control_unit.sv`, `pipeline_controller.sv`, `forwarding_unit.sv`, `hazard_controller.sv`.

### ROB (`src/soc/core/rob/`)
Default 64 entries. Tracks completion/exceptions/redirects. Provides operand forwarding via `rob_rs1_data`/`rob_rs2_data`. `rst.sv` = Register Status Table.

### LSU (`src/soc/core/lsu/`)
Queue-based OOO: Load Queue (8) + Store Queue (8). Store-to-load forwarding (`st_fwd_hit`). `amo_unit.sv` for LR/SC + AMO ALU. AMO FSM in `lsu_controller.sv`: IDLE→AMO_DRAIN→AMO_LOAD→AMO_COMPUTE→AMO_STORE_WRITE→AMO_COMPLETE.

Flow: MEM enqueues; `lsu_controller.sv` arbitrates; loads check store-queue forwarding; completed loads signal ROB; stores wait in queue until commit.

### MMU/TLB (`src/soc/core/mmu/`)
`mmu.sv` (top), `hptw.sv` (Sv39/Sv48 walker), `tlb/tlb.sv` (LRU), `pmpchecker.sv`/`pmachecker.sv`. Generic library in `src/soc/core/generic/`.

### Cache
`l2_cache.sv`/`l2_cache_axi.sv`, `l2_cache_core.sv`/`l2_cache_core_vipt.sv`, `data_mem_cache.sv`. 32-bit variants exist for legacy.

### Forwarding/hazards
EXE→EXE, MEM→EXE, WB→EXE, ROB-based, multi-stage mul (`mul_rd_stage2/3/4`), LSU store-to-load. Stalls: load-use, ROB full, LSU queue full, mul/div busy, `div_hazard`.

### Mul/Div
`mul_unit.sv` multi-cycle w/ stage-by-stage forwarding; `div_unit.sv` iterative w/ busy/ready handshake. Both signal ROB.

### SoC (`src/soc/`)
- `soc_top.sv` (~1000 lines), `nexys_a7_fpga_top.sv` (FPGA wrapper), `io_mux.sv`.
- Interconnect: `WishboneInterconnect/wb_intercon.sv`, `WishboneInterconnect/wishbone_controller.sv`, `AxiInterconnect/axi_intercon.sv` (PULP crossbar).
- Peripherals (`uncore/`): GPIO, UART, SPI+flash, I2C, CLINT, PLIC, PTC.

### Debug (`src/soc/debug/`)
RISC-V Debug Module + JTAG: `dtm.sv`→`dm.sv`→core; `core_dbg_fsm.sv`. OpenOCD via SimJTAG.

### Crypto (optional, `+define+crypto`/`+define+pqc`)
`crypto/crypto_unit.sv` (AES, bitmanip), `pqc/pqc_top.sv` (Montgomery mul).

---

## Testbench

- **`src/tb/tb_mig_top.sv`** — the actual sim top used by `make resim`/VCS. All `SIM_DEBUG` `$display`s live here.
- `src/tb_top.sv` — legacy, NOT used by riscv-dv flow.
- `tb/core_logger.sv`, `tb/tracer.sv` (`+define+tracer`), `tb/SimJTAG.sv/cc`.
- Test dirs: `tb/assembly_tests/`, `tb/jtag_tests/`, `tb/drivers/`, `tb/blinky/`.

### Trace verification flow
1. Sim → `trace_core_00000001.log`.
2. `scripts/core_log_to_trace_csv.py` → CSV.
3. `scripts/spike_log_to_trace_csv.py` → Spike CSV.
4. `scripts/instr_trace_compare.py` compares.
5. `scripts/regression_summary.py` summary.

### Active SIM_DEBUG prints in `tb_mig_top.sv`
- `ROB_FULL_STUCK[0..3]` + `LSU_FULL` — fires when `rob_inst.num_entries == 32`.
- `MEM_STAGE` — full MEM-stage gating dump (`load_addr_malign`, `pma_load_fault`, `zicclsm_suppress`, `flush_stale_mem`, etc.) when ROB full.
- `LOST_OP` — in-MEM load/store with `mem_read_i=mem_write_i=0` and no exception.
- `ROB16_MEM` — instance-targeted trace (edit rob_id/PC literals).
- `STALE_DIV_BLOCKED`/`STALE_MUL_BLOCKED` — fires on actual stale completions only (uses `rob_inst.{mul,div}_rob_dist` directly).

---

## Compilation Defines

| Define | Purpose |
|--------|---------|
| `VCS_SIM` | VCS-specific paths |
| `VIVADO_SIM` | Vivado/Verilator compat |
| `USE_SRAM` | TSMC SRAM vs RTL models |
| `tracer` | Instruction tracing |
| `crypto`/`pqc` | Crypto/PQC extensions |
| `JTAG` | JTAG interface |
| `SIM_DEBUG` | `$display`s in `tb_mig_top.sv` (NOT `tb_top.sv`) |
| `USE_MIG_DDR2` | MIG DDR2 controller (FPGA); raw 256-bit outport from l2_cache |
| `POST_SYNTH`/`POST_ROUTE` | Post-syn/route sim |

---

## Common Issues and Gotchas

1. **64-bit transition** — core was RV32 → RV64. Some legacy 32-bit comments may exist.
2. **ROB integration** — OOO complete, in-order commit. Always check ROB state.
3. **LSU queue depths** — 8/8 default. Adjust `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH`.
4. **Forwarding paths** — ROB-based, multi-stage mul, LSU store-to-load. Check all when debugging.
5. **Memory alignment** — handled by `load_bsel_decoder.sv` and `store_unit.sv`.
6. **Cache data timing** — `inport_data_rd_o` is combinational, NOT stable post-ack. Latch on ack cycle.
7. **`dummy_ack` in `data_path.sv`** — bridges LSU↔cache (not direct `mem_ack_mem`).
8. **Wishbone timing** — peripherals may take multiple cycles; check `mem_ack`/`stall_pipl`.
9. **Store unit queues** — `comp_q` (speculative) flushed on pipeline flush; `comm_q` (committed) NOT flushed (committed stores must reach memory).
10. **AMO stores** — bypass store queue via direct memory write (`amo_store_issue_o`); NOT through comp_q.
11. **`lsu_rob_id_o` vs `lsu_st_rob_id_o`** — keep separate. `lsu_rob_id_o` = load/AMO completion path; `lsu_st_rob_id_o = comp_q[head].rob_id` (commit_store check). **Never merge.**
12. **`commit_store` requires `lsu_st_comp_valid`** — `= !comp_empty`. Empty comp_q with store at ROB head → deadlock. AMOs complete via `complete` bit (NOT `commit_store`); they need `is_store=0` OR `complete=1`.
13. **load_unit duplicate detection** (`load_unit.sv`) — CAM over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS `last_pop_*` shadow latch. **Do NOT** revert to stateful `last_enq_rob_id` (suppresses fresh loads after ROB wrap-around). **Do NOT** clear `last_pop_valid` on `!ld_valid_i` alone without keeping the CAM (during AMO `ld_valid_i=0` and a too-aggressive clear lets the AMO re-enqueue and infinite-loop). See Debug History.
14. **Test-end detection requires waiting for trap, not just `ecall_mem`** (`tb_mig_top.sv:907-933`) — `ecall_mem` pulses when ecall reaches MEM, NOT when it retires. After breaking on `ecall_mem`, enter `fork`/`join_any` waiting for `DATA_PATH.trap` with 2000-cycle cap. **Do NOT revert** to bare `if (ecall_mem) break;` then `$finish` — cuts off in-flight multi-cycle ops (esp. `div_unit` ~64 iter on signed 64-bit), wedges ROB on unfinished op, ecall never retires → phantom FAILED with "5 instructions left in trace spike". Outer `sim_timeout` (2M cycles) is the ultimate net. See Debug History.
15. **`STALE_*_BLOCKED` width-promotion** (`tb_mig_top.sv:871-895`) — print uses `rob_inst.{mul,div}_rob_dist` directly to mirror rtl guard at `rob.sv:295-299`. **Do NOT revert** to inline `(rob_id - head) < num_entries` (Verilog widens to 6b, wrapping differently than the explicit 5b `*_rob_dist`).
16. **`axi_mem_slave_inst` size in non-MIG path** (`soc/soc_top.sv:671`) — `MEM_BYTES = 1<<18` (256KB), NOT 64KB. riscv-dv `link.ld` puts `.text @ 0x80000000` and `.data @ 0x80020000`. Under a 16-bit address mask (64KB mem) both alias to offset 0 — data writes corrupt instructions, sim runs to cycle cap with empty registers and no trace. Only affects Verilator/non-MIG path; VCS uses MIG DDR2 model, unaffected. **Do NOT shrink** below 256KB.
17. **`mstatus[35:32]` SXL/UXL hardwire** (`csr_file.sv:940`) — RV64 hardwires SXL[33:32]=2 and UXL[35:34]=2. `mstatus_reg` itself doesn't track these; OR-in `64'h0000_000a_0000_0000` on the `ADDR_MSTATUS` read path so Spike-vs-core compare matches. **Do NOT remove** — without it `riscv_ebreak_test` fails 4/10 with `mstatus` mismatches on `csrr` reads.
18. **Pyflow generation is NOT self-sufficient under pyvsc 0.9.4** (`riscv-dv/pygen/`). Multiple constraint-solver compat issues; `riscv-dv/pygen/pygen_src/{riscv_amo_instr_lib,riscv_callstack_gen,riscv_instr_stream,riscv_asm_program_gen}.py` and `test/riscv_instr_base_test.py` carry try/except fallbacks + recursion-limit bump (50k). Even with those, **pyflow constraint relaxations can produce semantically-broken assembly** — saw infinite loops in pyflow-generated `riscv_arithmetic_basic_test_3/_5/_8.S` that hung Spike for 1+ hours each, dumping 100+ GB trace logs (filled disk). **Workflow:** prefer rvgen (`RVGEN=1`, default — see Common Issue #19); fallback to VCS-staged `.S` files. If you DO use pyflow, wrap Spike with a `timeout 60` to prevent runaway traces.

19. **rvgen is the default Verilator generator** (`riscv-dv/Makefile`, `RVGEN=1` when `VERILATOR=1`). Pure-Python (PyYAML only), needs Python 3.11+ — `rvgen-patches/setup.sh` bootstraps via `uv`. Two patches under `rvgen-patches/`: (a) `rv64imac.yaml` user target (rvgen ships `rv32imac` + `rv64imc`/`rv64imcb` separately but no `rv64imac` — supplied as a YAML user target with `support_unaligned_load_store: true` matching the core); (b) `0001-amo-streams-distinct-base-dest.patch` — `LrScInstrStream.build()` allowed `dest == base`, letting the LR clobber its own address register; the following SC then took a misalign/access fault on the loaded data used as an address. Confirmed on `riscv_amo_test_0` ITER=10 — fixed by drawing `dest`/`status` from `pool \ {base}`. **Do NOT** drop the patch or remove the rv64imac yaml; the upstream `rvgen` repo has neither.

---

## File Organization

```
src/
├── soc/
│   ├── core/              # Processor core
│   │   ├── lsu/           # LSU + AMO
│   │   ├── rob/           # ROB + RST
│   │   ├── mmu/           # MMU, PMP, PMA
│   │   │   └── tlb/
│   │   ├── generic/       # Adders, muxes, flops, counters
│   │   ├── crypto/        # AES, bitmanip
│   │   ├── pqc/           # Post-quantum crypto
│   │   ├── l2_cache*.sv
│   │   └── data_path.sv
│   ├── uncore/            # gpio/uart/spi/i2c/clint/plic/ptc
│   ├── debug/             # JTAG DM
│   ├── WishboneInterconnect/
│   ├── AxiInterconnect/
│   ├── axi2wb_bridge/
│   ├── mig_7series_0/     # Xilinx MIG DDR2
│   └── soc_top.sv
├── tb/                    # Testbenches/tests/data
├── scripts/               # Python verification
├── tb_top.sv              # Legacy (not used)
├── Makefile               # VCS
├── c2.mk                  # Lightweight regression
├── verilator.mk
├── filelist.f
└── verilator.f

riscv-dv/                  # Google riscv-dv + regression Makefile
```
