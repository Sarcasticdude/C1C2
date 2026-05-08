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

### Synthesis (Nexys A7-100T, branch `lsu_amo_issue`)
ROB_DEPTH 64→32; LSU queue depths 4 (defaults still 8 — change `LOAD_QUEUE_DEPTH`/`STORE_QUEUE_DEPTH` if needed); `ZIHPM_SUPPORTED=0`, `COUNTERS=12'd4`; crypto/PQC disabled in `filelist.f`/`verilator.f` (but `crypto_bitmanip_lib.sv` kept — `alu.sv` needs it unconditionally); `+define+crypto`/`+define+pqc` commented out. PMP_ENTRIES still at 64 in main branch — reducing to 16 needs `csr_file.sv` array edits (see `synthesis_100t.md` and the `fpga_test` worktree below).

---

## FPGA 50 MHz Timing Closure — `fpga_test` worktree

**Worktree:** `/mnt/storage/hammad/Concordia-2_fpga_test`. **Branch:** `fpga_test`. **Goal:** close 50 MHz core clock on Nexys A7-100T (XC7A100T-CSG324-1). Uses MIG DDR2 + AXI64 + ID=6 + ROUND_ROBIN.

### Recent work (2026-05-07 → 2026-05-08)

**Built scripts at root:**
- `run_synthesis.tcl` — non-project synth (Vivado 2018.2, MIG 4.1).
- `regen_mig_100t.tcl` — headless MIG regeneration. Patches `mig.prj`'s `<TargetFPGA>` to `xc7a100t-csg324/-1`, then `create_ip mig_7series` with `XML_INPUT_FILE` = patched prj. Backup of original 50T tree at `src/soc/mig_7series_0.50t.bak/`. Run-time ~18 s.
- `run_impl_50mhz.tcl` — opens synth dcp, applies 50 MHz override (see below), runs opt → place → phys_opt → route.
- `run_synth_then_impl_50mhz.tcl` — full flow in one Vivado call (sources `run_synthesis.tcl`, then impl tail).
- `retime_50mhz.tcl` — STA-only override on existing dcp (no impl).

**Diagnostic helpers in `tcl_scripts/`** (open synth dcp + introspect; not on the impl flow path — kept for future part-bring-up debugging):
- `probe_clocks.tcl` — list all clock objects + every property on the first one. Used to discover that 2018.2's clock object exposes `SOURCE_PINS` (plural), not `SOURCE_PIN`.
- `probe_sites.tcl` — list every valid `PHASER_OUT_PHY` / `PHASER_IN_PHY` / `PHY_CONTROL` / `PHASER_REF` site on the part. Use this when a placer error says "is not a valid site name" to find what's actually available.
- `probe_phaser.tcl` — list every Phaser cell instance + its current LOC. Reveals which 4lanes_X cells failed to bind.
- `probe_ddr2_banks.tcl` — DDR2 port → IOBANK mapping. Shows which bank (34/35) each `ddr2_dq*`/`ddr2_dqs_*`/`ddr2_addr*` lands in, so you can correlate to PHASER X-column.
- `probe_post_xdc.tcl` — open synth dcp, `read_xdc` the MIG XDC, then re-check LOC bindings. Used to confirm that re-reading XDC against an already-synthesized netlist binds the previously-failed LOCs.
- `probe_post_opt.tcl` — same as above but also runs `opt_design` to confirm LOC properties survive optimization.

**MIG was generated for 50T silicon.** `mig.prj:11 TargetFPGA = xc7a50ti-csg324/-1L`. Same package, but PHASER/PHY_CONTROL site coords differ between 50T and 100T silicon. The original synth flow accepted invalid sites silently because synth doesn't validate sites; place_design errored with `[Place 30-370] An unconstrained Phaser instance has been found`. Fix = run `regen_mig_100t.tcl`. New XDC produces valid `X1Y7..Y11` sites (was `X1Y0..Y7`). **Do NOT regress** — regenerate any time the part target changes.

**50 MHz override** (`run_impl_50mhz.tcl:61-71`): MIG PLLE2 CLKOUT3 natively gives `ui_clk` ≈ 81 MHz (CLKOUT3_DIVIDE=16, sys_clk_p=325 MHz). Override the master clock `pll_clk3_out` via `create_generated_clock -multiply_by 2 -divide_by 13` from `sys_clk_p` (325 × 2/13 = 50 MHz). The auto-derived `clk_pll_i` inherits 20 ns. Note: `set_property PERIOD` is read-only on auto-derived clocks; this is the only working workaround in 2018.2.

**`opt_design -directive Default` hangs** in Power Optimization Task ("Vector-less Activity Propagation" → "ODC optimizations" never returns; observed 30+ min stuck). Use `-directive RuntimeOptimized` to skip Pwropt. Logical opt itself is ~25 s.

### LUT/timing reductions applied (2026-05-08)

| Change | File | Impact |
|---|---|---|
| `LOAD_QUEUE_DEPTH=8 → 4` | `src/soc/core/lsu/lsu.sv:5` | n/a (was already 4) |
| `STORE_QUEUE_DEPTH=8 → 4` | `src/soc/core/lsu/lsu.sv:6` | −3,766 LUTs (89.7% → 83.8% post-synth) |
| `PMP_ENTRIES=64 → 16` | `src/soc/core/rv64gc/config.vh:139` + `csr_file.sv` array sizes (`pmpaddr_read_view`, `pmpaddr_reg`, `PMPnCFG` all `[0:15]`) and loop bounds (`< 64` → `< 16`, `< 63` → `< 15`); `pmpcfg_reg`/`pmpcfg_wr_mask` kept at `[0:7]` (CSR addressing decodes PMPCFG0..14); `pmpaddr_n` kept 6-bit, gated `< 16` and explicit `[3:0]` slice on array indexing | further LUT reduction |
| Synth directive `AreaOptimized_high` → `default -retiming` | `run_synthesis.tcl:393-403` | Halved logic depth on critical path (53.3 ns → 38.2 ns, 51 → 45 levels). Synth ran 5× faster (820 s vs ~5640 s on AreaOptimized) due to less aggressive area exploration. |

### Result trajectory @ 50 MHz target

| Run | Synth dir | LSU depth | PMP | Post-route WNS | LUT util | Total flow |
|---|---|---|---|---|---|---|
| baseline | AreaOpt_high | 4/8 | 64 | placer failed (slice deficit) | 89.7% | n/a |
| (2) | AreaOpt_high | 4/4 | 64 | **−33.457 ns** | 81.5% | 232 min |
| (3) | default+retiming | 4/4 | **16** | **−18.579 ns** | **73.1%** | **41 min** |

Each step ~5 ns of slack improvement. **Achievable Fmax** post-route on (3) ≈ 1/38.2 ns ≈ 26 MHz.

BRAM stuck at 134/135 across all runs (cache structure unchanged). Reducing L2 cache ways further needs cache-config changes.

### Worst path (post-route, run 3)

```
load_unit/head_ptr_reg[0]_replica/Q
  → reservation_addr[59]_i_3 → uc_wstrb_q[7]_i_8 → uc_wstrb_q[7]_i_5 → ld_funct3_o[0]
  → uc_wstrb_q[0]_i_2 → head_ld_bsel[0]
  → last_serviced_pc[4]_i_17 → ..._i_12_rewire → ..._i_7
  → st_fwd_hit  (data_path level)
  → load_in_progress_i_3
  → lsu_controller/inport_wr_m_q[7]_i_6  (store_in_progress)
  → hptw/PTEReg/core_mem_write
  → hptw/PTEReg/q[63]_i_25 → ..._i_10 → ..._i_5
  → inport_paddr_m_q[11]_i_4
  → hptw/WalkerStateReg/q[14]_i_1__1 → ..._q[23]_i_22__0
  → CARRY4 q_reg[23]_i_9__0
  → tlb/tlbram/tlbramline[23]/pteflop/q[23]_i_4
  → tlb/tlbcam/camlines[23]/pagetypeflop/q[23]_i_3
  → tlb/tlbcam/camlines[22]/pagetypeflop/inport_wr_m_q[7]_i_73
  → tlb/tlbcam/camlines[0]/pagetypeflop/inport_wr_m_q[7]_i_36 ...
  → rob_entries_reg[8][pc][56]/CE
```

45 logic levels, 38.2 ns delay (6.7 ns logic + 31.5 ns route). The CE at the destination (`rob_entries[i].pc.CE`) is the wrong-path-flush enable in `rob.sv:249` — driven by `(pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) && !trap_flush_prev`. So the chain is *MMU/TLB exception encode* → ROB writes the whole entry on flush.

The chain crosses **5 module boundaries in one cycle**: `load_unit` → `lsu_controller` → `hptw` → `dmmu/tlb` → `rob`. This is the structural bottleneck.

### Architectural fix plan (next workstream)

**Goal:** insert 1 pipeline-register stage in the LSU→HPTW→TLB→ROB chain. Target: post-route WNS ≥ −5 ns at 50 MHz, so subsequent place/route directive tuning closes timing.

**Cut location: `lsu_controller` → `hptw` interface.** Register the request signals going from LSU into the MMU/HPTW so HPTW state-update and TLB lookup happen 1 cycle later. This breaks the ~half-way point of the 45-level chain.

**Files to touch (in order):**

1. `src/soc/core/lsu/lsu_controller.sv` — find the `inport_wr_m_q` / `core_mem_write` / `mem_addr_m_q` / `inport_paddr_m_q` outputs to the MMU. Wrap each in a `flopen`/`flopr` register with the existing `mem_valid`-class signal as the enable. Add a 1-cycle delay between LSU controller decision and HPTW seeing it.

2. `src/soc/core/data_path.sv` — at the LSU↔MMU connection (~line 1455 area where `PMPCFG_ARRAY_REGW`, `PMPADDR_ARRAY_REGW` and the load/store address bus is wired up). Optionally hoist the new pipeline regs to data_path level if inserting them inside lsu_controller breaks too many internal users.

3. `src/soc/core/mmu/hptw.sv:152` (`PTEReg`) and `:278` (`WalkerStateReg`) — verify the FSM tolerates inputs arriving 1 cycle later. The walker is a state machine, so an extra IDLE cycle waiting for the request is generally safe; just confirm `IDLE` → `L0_ADR` transition doesn't depend on a same-cycle handshake.

4. `src/soc/core/lsu/load_unit.sv:109-119` — the `always_comb` muxing `ld_q[head_ptr]` to outputs (`ld_rob_id_o`, `ld_addr_o`, `ld_funct3_o`, `ld_bsel_o`, `fwd_data_o`, `ld_rd_o`, `is_amo_o`, `amo_op_o`, `amo_data_o`) is the *origin* of the long chain (head_ptr fans out 104+ nets here). Convert to a registered "head_view" struct that captures `ld_q[head_ptr]` 1 cycle behind. Downstream consumers stay the same.

5. `src/soc/core/rob/rob.sv:249-265` — the wrong-path-flush write-enable computation. If we delayed exception_mem 1 cycle to break the chain, ROB sees the flush 1 cycle later. This means the ROB will allocate a few extra (wrong-path) entries before the flush arrives — we already track these via the `head` distance comparison at line 260, so this should be functionally OK. Verify `exception_inflight` (`data_path.sv:2457`) still suppresses CSR writes correctly with the extra cycle.

**Regression test plan (after each step above):**
- Verilator sanity: `make -f verilator.mk` then run a small ASM test.
- VCS regression: `cd riscv-dv && make all` — must still pass 7/7 at ITER=1, 70/70 at ITER=10.
- The MMU stress test (`riscv_mmu_stress_test`) is the most likely regression vector because it exercises HPTW + TLB heavily — that's exactly what we're pipelining.
- Check that AMO + exception causes (0,2,3,4,5,6,7,11) still trigger correctly.

**Risks / DO NOT do:**
- Do NOT register ROB-internal signals — `rob.sv` is already commit-ordered.
- Do NOT register anything that breaks the EXE → MEM forwarding paths (multi-stage mul, ROB-rs1/rs2 forwarding) — those are intentionally combinational.
- Do NOT restructure HPTW into a different FSM topology — only add an input-register stage.
- The `head_ptr` register itself must NOT be re-pipelined in load_unit (that breaks duplicate-detection — see Common Issue #13).

**Stop conditions:** if after registering the LSU→HPTW interface the post-route WNS lands worse than −10 ns, the second cut should be at the **TLB → exception_encoder** output (register `exception_mem` and the TLB pa output with one cycle delay). Don't do both cuts speculatively — measure first.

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
cd src && make -f verilator.mk           # build + run
make -f verilator.mk build_verilator_sim
make -f verilator.mk run
make -f verilator.mk clean
```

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
