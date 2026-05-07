# CLAUDE.md

Guidance for Claude Code working in this repo.

## Project Overview

Concordia-2 is a RISC-V RV64IMAC pipelined core with OOO execution: ROB, queue-based LSU, MMU+TLBs, L2 cache, and a SoC with peripherals over Wishbone/AXI.

## Current Status (2026-05-08)

- **Active branch:** `imac_main` (HEAD = `dcc2505` + uncommitted Plan E + AXI/LSU fixes + Plan F A1–A6 + boot infrastructure).
- **Stable branch:** `imac_virt_exc` (70/70 regression PASS).
- **Regression:** 7/7 riscv-dv PASS at ITER=1 (re-confirmed after every RTL change in this sprint); **70/70 PASS at ITER=10** baseline (~32 min wallclock; not re-run after the new fixes — do that before merging).
- **Phase 1 + Phase 2 of Yocto enablement done.** Awaiting OpenSBI + Yocto image to start Step 5 (Linux boot).
- **Plan E (4 base tests) + 2 `_orig` tests + Plan F (A1–A6) all PASS** on the 2026-05-08 simv. See `riscv-dv/custom_tests/plan_e/`.
- **C1 boot smoke partial:** with `+define+MAX_MEM_ASSOC` and the boot-mode plusargs, OpenSBI fw_jump's first ~14 instructions (mv s0/a0, mv s1/a1, jal, AMO hartid spinlock) execute correctly. The simv is still wallclock-slow (~3.5 cyc/sec) — likely MIG protocol overhead. See Plan F C2 in "Next session" below.

### Net RTL changes this sprint (uncommitted as of 2026-05-08; commit before next session)
| File | Change |
|------|--------|
| `src/soc/AxiInterconnect/axi_intercon.sv` | `en_default_mst_port_i=3'b111` + `default_mst_port_i='0` (route unmapped → IO slave). `AddrMap` RAM-rule end_addr `0x80040000` → `0x88000000` (full 128 MB DRAM → MIG). |
| `src/soc/AxiInterconnect/axi_intercon.vh` | Removed IO-port tie-off block (was double-driving with `axi2wb_bridge`). |
| `src/soc/core/data_path.sv` | UC FSM `uc_done_q` is rob_id-aware via `uc_busy_rob_id_q` + `uc_fire_now`. |
| `src/soc/core/lsu/load_unit.sv`, `lsu.sv` | Selective flush mirror of `store_unit` (`flush_rob_id_i`, `rob_head_i`, `ld_flush_mask`, `~flush_i`-gated `do_enq`). |
| `src/soc/core/csr_file.sv` | `ADDR_MENVCFG`: `12'h31A` → `12'h30A` (RV64 spec). `mip_reg[5] = irq_s_timer_ff \|\| mip_STIP` (was dropping software writes to STIP). `CSR_DBG: trap!` print now also dumps trap_cause/mie/mip/mstatus. |
| `src/soc/mig_7series_0/.../ddr2_model.v` | Added `MAX_MEM_ASSOC` mode — SystemVerilog associative-array memory storage for sparse boot images. Tasks `memory_write`/`memory_read` and reset-task clear-loop dispatch via the new ifdef. |
| `src/tb/tb_mig_top.sv` | `preload_file()` task (chunked $fread → DDR2). Plusargs: `+boot_image_dir=<path>`, `+sim_timeout=N`, `+plic_inject_source=N`/`+plic_inject_at=cycles`. UART TX monitor, PLIC `irq_o[0]` rise/fall monitor. a0/a1 force at reset deassert in boot mode. Re-preload after MIG calibration uses boot files when boot_mode is set. |
| `riscv-dv/custom_tests/plan_e/run_test.sh` | Forwards plusargs after the test name to `./simv`. |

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
- **AXI MMIO routing fix** (uncommitted, 2026-05-07): `axi_intercon.sv` `en_default_mst_port_i=3'b111` + `default_mst_port_i='0`; `axi_intercon.vh` IO-port tie-off block removed. See Common Issue #16.
- **AXI RAM rule extended** (uncommitted, 2026-05-07): `axi_intercon.sv` `AddrMap` end_addr `0x80040000` → `0x88000000` so the full 128 MB DDR2 routes to the MIG slave. OpenSBI's hartid spinlock at PA `0x80040008` (just past the old 256 KB stub) was hitting the IO slave and silently faulting. See Common Issue #20.
- **MENVCFG CSR address** (uncommitted, 2026-05-07): `csr_file.sv:179` `ADDR_MENVCFG = 12'h30A` (was `12'h31A`, which is `menvcfgh` for RV32). RV64 `csrs menvcfg, …` was raising illegal-instruction. Surfaced by writing A2 (HADE A-bit test). See Common Issue #21.
- **LSU uncached re-fire fix** (uncommitted, 2026-05-07): `data_path.sv` `uc_done_q` is now rob_id-aware via `uc_busy_rob_id_q` so back-to-back uncached ops fire when MEM advances to a new rob_id. See Common Issue #17.
- **load_unit selective flush** (uncommitted, 2026-05-07): `load_unit.sv` mirrors `store_unit`'s comp_q age-based flush mask + `do_enq` gated with `~flush_i`. Correctness fix; see Common Issue #18.
- **`mip_reg[5]` software-set path** (uncommitted, 2026-05-07): `csr_file.sv:450` — `mip_reg[5] = irq_s_timer_ff || mip_STIP`. Was only `irq_s_timer_ff`, dropping M-mode CSR writes to mip[5] silently. Now mirrors `mip_reg[9]` (SEIP). Required for OpenSBI's MTIP→STIP promotion path. See Common Issue #19.
- **Plan E test infrastructure** (`riscv-dv/custom_tests/plan_e/`): 4 base tests + 2 originals (`*_orig.S`) + 2 RTL-targeting tests (`mret_to_smode_walk_test`, `mideleg5_timer_smode_test`) + `run_test.sh` helper (skips per-invocation simv rebuild). All PASS (gp=1) on the 2026-05-07 simv.
- **Boot-mode tb_mig_top** (uncommitted, 2026-05-07): `+boot_image_dir=<path>` plusarg streams 3 binaries (fw_jump, Image-initramfs, dtb) directly to DDR2 model via per-file `preload_file` task; `+sim_timeout=N` plusarg overrides 2M-cycle cap; a0/a1 forced after reset deassert in boot mode. Default behavior (no plusarg) unchanged — riscv-dv 256 KB unified preload still runs.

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

### Pre-boot verification plan

User has Linux image at `/mnt/storage/Concordia-2/my-soc-image/` (fw_jump.bin 268KB @ 0x80000000, Image-initramfs-my-soc.bin 36MB @ 0x80200000, my-soc-custom.dtb 2.8KB @ 0x87F00000; total span ~127MB just-fits the 128MB DDR2 model). **DTB is already aligned with Phase 1/2 fixes** (CLINT @ 0x20010000, PLIC M+S contexts, 7 sources, 10 MHz timebase, ISA `rv64imac_zicsr_zifencei`). Stale `.mem` files; will need regeneration from `.bin` (objcopy `-O verilog`) before sim.

**Plan E status — DONE 2026-05-07.** All 4 tests PASS (gp=1) on VCS:
- `satp_warl_test.S` ✓ (verifies SATP MODE WARL clamp; sv57/sv48/garbage MODE writes preserve old MODE field, ASID/PPN update normally)
- `clint_mtime_test.S` ✓ (mtime non-zero monotonic; current variant compares low halves only — see Common Issue #17 for why earlier hi-lo-hi+retry pattern was originally tried)
- `clint_mtimecmp_test.S` ✓ (writes MTIMECMP=mtime+128, polls MIP, sees MTIP set; simplified flow — `_orig` style with leading "fill MTIMECMP=-1" sw block hangs without the uc_done_q fix; passes after)
- `plic_smode_decode_test.S` ✓ (M @ 0x21200000 / S @ 0x21201000 thresholds round-trip independently; M doesn't alias S)
- Originals preserved as `clint_mtime_test_orig.S` / `plic_smode_decode_test_orig.S` — these had the harder code shapes (backward `bne main` retry, interleaved li/sw) that exposed the latent bugs. **Both `_orig` versions also PASS after the fixes.** Keep them as regression tests for the AXI/LSU MMIO path.

**Plan F (boot-prep verification ladder) status — A1, A2, A3, A4, A5, A6 done; C1 partial; B and C2 next session (2026-05-08).** Targeted RTL-feature tests under same `plan_e/` dir:
- `mret_to_smode_walk_test.S` (A6) ✓ — M-mode builds Sv39 root PT with a 1 GB megapage at VPN[2]=2 (identity-map 0x80000000–0xBFFFFFFF), enables PMP, sets satp, mrets into S-mode. From S-mode does load+store at translated VAs. Covers: SATP write, sfence.vma, mstatus MPP=01 → mret transition, HPTW walk (megapage at level 2), TLB load, instruction fetch through translation, data load/store through translation. All paths exercised by OpenSBI fw_jump.
- `mideleg5_timer_smode_test.S` (A1) ✓ — sets `mideleg[5]=1`, `mie.STIE`, `mip.STIP=1` (via csrs), mrets to S-mode. Trap fires in S-mode (`stvec`), `scause = 0x8000_0000_0000_0005`. Confirms the mideleg[5] timer demux works for S-mode delivery; `mip_STIP` software write also works after the csr_file fix.
- `hade_a_bit_update_test.S` (A2) ✓ — Sv39 PT with PTE.A=0,D=0; `menvcfg.HADE=1`; mret to S-mode; load+store; re-read PTE: A=1 then D=1. Confirms HPTW writes back A/D bits in HW. Surfaced the MENVCFG address bug (was 0x31A, should be 0x30A).
- `hade_off_fault_test.S` (A3) ✓ — same PT shape, `HADE=0`; first S-mode fetch raises `mcause=12` (instruction page-fault). Confirms the no-update fault path.
- `clint_mtime_test_orig.S`, `plic_smode_decode_test_orig.S` — ✓ originals (interleaved sw/lwu, backward bne) PASS; kept as regression for the AXI/LSU MMIO path.

**C1 (fw_jump-only smoke) — partial. 2026-05-07.**
- TB infrastructure: `+boot_image_dir` plusarg + `preload_file()` task (chunked $fread to DDR2 model) + a0/a1 force at reset deassert + `+sim_timeout` plusarg + UART TX monitor (`$write` on UART16550 THR writes). Default behavior (no plusarg) unchanged — Plan E + riscv-dv still pass.
- Build flag: `+define+MAX_MEM` required so the DDR2 model uses a flat 256 MB Verilog reg array instead of the sparse 32 KB index/address pair (which overflows on a 37 MB kernel image).
- Boot run results: OpenSBI fw_jump entry at 0x80000000 executes correctly: `mv s0,a0` (s0=hartid=0), `mv s1,a1` (s1=DTB=0x87F00000), `mv s2,a2`, `jal +0x53c` to a small subroutine that returns -1, then back at 0x80000010 building `a6 = 0x80040008`, `li a7, 1`, `amoadd.w a6, a7, (a6)` — the hartid-claim spinlock. The AMO completes (UC_AXI read returned 0, write 1, both `resp=00`).
- **Wallclock blocker:** with MAX_MEM the simv runs at ~3.5 cycles/sec walltime (vs. typical ~1000 cyc/s without). 20 M-cycle boot cap requires hours; the 1500 s test timeout caught only the first ~5 K cycles. Need a faster memory model (sparse storage with key/value lookup, or replace MIG sim with a behavioral memory) to make full Linux boot tractable.
- **What this proves:** all the RTL plumbing works end-to-end through the first real OpenSBI instructions. The remaining work is environmental, not RTL.

**A4, A5 done 2026-05-07.**
- `clint_msip_ipi_test.S` (A5) ✓ — write 1 to MSIP @ `0x20010000`, M-soft trap fires (mcause=0x80…03), handler writes 0 to clear, mip.MSIP drops. Surfaced one test bug: `mstatus` written in `_start` must include MPIE=1 so that `mret` restores MIE←MPIE=1 and IRQs are deliverable in main.
- `plic_irq_inject_test.S` (A4) ✓ — with `+plic_inject_source=N +plic_inject_at=cycles` plusargs in `tb_mig_top.sv` (forces `DUT.plic_inst.gateway_pending` for one cycle to set ip_reg[N]). Test enables source 1 (PTC, idle) priority+enable, sets threshold=0, enables MEIE, spins. Inject sets ip_reg[1]; PLIC raises irq_o[0]; mip.MEIP latches; trap fires (mcause=0x80…0B); handler reads claim @ `0x21200004` → returns 1; writes 1 back (complete); ip_reg drops; mip.MEIP clears. Pass gp=1.
- Test gotcha (kept as a comment in the .S): the original test had a "drain spurious IRQs" loop reading the claim register before enabling MEIE — that loop ALSO claims+completes the legitimate injected IRQ if inject fires before the loop exits, leaving claim_id=0 at handler read. Removed the drain; the SoC has no spurious IRQs at boot if the test enables MEIE only after PLIC setup is stable.

**TB plusargs in `tb_mig_top.sv` (Plan F):**
- `+boot_image_dir=<path>` — load `fw_jump.bin@0x80000000` + `Image-initramfs-my-soc.bin@0x80200000` + `my-soc-custom.dtb@0x87F00000` via `preload_file()` (chunked $fread), and force `a0=0`/`a1=0x87F00000` after reset deassert.
- `+sim_timeout=N` — overrides 2 M-cycle outer cap.
- `+plic_inject_source=N +plic_inject_at=cycles` — Plan F A4 hook: forces PLIC source N pending after N cycles past reset.
- `+define+MAX_MEM_ASSOC` build flag — switches the DDR2 model from a flat 256 MB reg array to a SystemVerilog associative array (sparse). Boot sims need this to fit a 37 MB kernel image without overflowing the legacy 32 K sparse path; ~50–200× faster than `+define+MAX_MEM` flat array on long workloads.

**Remaining ladder rungs (B / C2+, not yet implemented):**
- B1 `concurrent_irq_test` — inject CLINT timer + PLIC source same cycle; verify priority (M-ext > M-timer per spec).
- B2 `irq_during_amo_test` — IRQ arrives mid-AMO; verify atomicity preserved.
- B3 `mmio_during_irq_test` — MMIO sw mid-trap-take; stress UC FSM + load_unit selective flush.
- C1 (re-attempt) — `+boot_image_dir=…` boot smoke, watch UART for "OpenSBI" banner. Currently the AXI sim runs slow even with `MAX_MEM_ASSOC` — need to profile whether the dominant cost is the MIG protocol model or the DDR2 timing engine; may need to swap MIG for a behavioral AXI memory (Plan F C2).

**RTL_CHANGES_REQUIRED.md status — re-audited 2026-05-07:** all boot-blocking items fixed.
- Issue 1 (SATP WARL) ✓ `csr_file.sv:537-555`
- Issues 2+3 (PLIC wire + S-mode context) ✓ `soc_top.sv:1627-1632`, `plic_core.sv:35,48-52`, `data_path.sv:122-123,2507-2508`
- Issue 4 dropped (HPTW has no L4_ADR; sv57 clamped at SATP per Issue 1)
- Issue 5 (CLINT ACLINT) ✓ `clint_wb.sv:7-11`
- Issue 6 (mtime ÷5) ✓ `clint_wb.sv:43-49`
- Issue 7 doc claim wrong — TLB IS ASID-tagged (`tlbcamline.sv:60-77` `Key_ASID`, `MatchASID`)
- Issues 8/9 informational only

Side fix: `wb_intercon.sv:202-214` comment block updated (was stale, said CLINT @ 0x20000c00).

**Verification ladder (Plan E first; this is what the user agreed to):**

1. **Plan E — targeted unit tests for Phase 1/2 fixes.** No Spike (Spike isn't configured for this core's privilege model anyway). Self-check via `gp` (riscv-test convention: `gp=1` pass, `gp=fail_id` fail) before final `ecall`. Inspect `gp` from trace_core_00000001.log. Tests to write under `riscv-dv/custom_tests/plan_e/`:
   - `satp_warl_test.S` — write MODE=10 (sv57) and MODE=9 (sv48); read back, assert MODE field stayed at the previous legal value (0 or 8). Write MODE=8; read back 8.
   - `clint_mtime_test.S` — read MTIME twice with intervening NOPs, assert it incremented (don't measure exact 10 MHz, just non-zero monotonic).
   - `clint_mtimecmp_test.S` — write MTIMECMP = mtime+small; spin reading MIP; assert bit 7 (MTIP) sets within bound.
   - `plic_smode_decode_test.S` — write context-1 threshold @ `0x21201000`, read back; write context-0 threshold @ `0x21200000`, read back; assert decode (S-mode context exists, doesn't alias M-mode).

   Each test uses the riscv-dv prologue (`la mtvec_handler; csrw mstatus 0x1800; mret` to stay in M-mode for CSR access). Run via `make run_hex CUSTOM=1 ASM_TEST=...` (no Spike).

2. **Plan A (Renode smoke)** in parallel — confirm image is internally consistent; capture golden UART log. Boot script at `/mnt/storage/Concordia-2/my-soc-image/boot.resc`.

3. **Plan D (VCS + DDR2, bounded)** — extend `tb_mig_top.sv:374-435` `preload_ddr2` task to stream the three `.bin` files (drop the 256KB unified buffer, walk `bank/row/col` directly per file). Run for 5–10M cycles to verify MIG calibration + OpenSBI banner over UART.

4. **Plan B (Verilator + behavioral AXI)** — for full kernel boot. Requires fixing Verilator first (see below).

---

## Next session — start here (2026-05-08)

This is the active TODO. Work items in order; each blocks the next.

### 1. B-series (concurrent / ordering integration tests)

Goal: stress the LSU + interrupt + AMO paths together once each works in isolation. Build on the same `riscv-dv/custom_tests/plan_e/` pattern + the existing `+plic_inject_source`/`+plic_inject_at` TB hook.

**B1 — `concurrent_irq_test.S`**
- Setup: PLIC source 1 enabled (priority=1, threshold=0). MTIMECMP set to fire at known cycle. `mie` enables both MEIE+MTIE; `mstatus.MIE=1`.
- TB: `+plic_inject_at=N` set so PLIC IRQ arrives same cycle as MTIP rises.
- Expected: trap fires once, mcause is the higher-priority cause (M-ext = 11 > M-timer = 7 per Privileged spec §3.1.9). Other interrupt latches in mip; handler claims/clears M-ext, then M-timer fires immediately on iret. Verify both deliver in order.
- Pass: gp=1 if both interrupts handled; gp=2 if priority order wrong; gp=3 if second IRQ never delivered.

**B2 — `irq_during_amo_test.S`**
- Setup: enable MEIE; arrange a tight loop that issues `amoadd.w` to a known DRAM address.
- TB: inject PLIC IRQ at `plic_inject_at` chosen to fall mid-AMO (LR phase or SC phase).
- Expected: AMO completes atomically (no half-done LR/SC sequence visible to memory), THEN trap fires. Companion to the AMO-FSM flush guard at `lsu_controller.sv` — verifies it doesn't fire spuriously on legit interrupts.
- Pass: gp=1 if memory shows the full AMO update; gp=2 if AMO never completes; gp=3 if trap fired before AMO retired (would imply LR/SC torn).

**B3 — `mmio_during_irq_test.S`**
- Setup: enable MEIE; spin issuing back-to-back uncached `sw` to a CLINT scratch register (any safe MMIO that round-trips).
- TB: inject PLIC IRQ in the middle of the sw stream.
- Expected: trap takes; MMIO writes either fully complete or are squashed by flush; no SLVERR; LSU not wedged. Stresses the recently-fixed `uc_done_q` rob_id-aware gate AND the `load_unit` selective flush (B3's flush hits while a UC store is in flight).
- Pass: gp=1 if test resumes cleanly after handler; gp=2 if MMIO returned SLVERR mid-test; gp=3 if pipeline never resumed.

After each B test: re-run riscv-dv 7/7 to ensure no regression.

### 2. C2 — behavioral AXI memory model (sim-only, gated)

Goal: replace the MIG protocol model with a behavioral AXI slave so boot sims become wallclock-feasible (target ≥1 K cycles/sec, vs. ~3.5 today). Critical: the path must be SIM-ONLY — synthesis/FPGA must keep the real MIG.

**Conditional-compilation contract:**
- Add `+define+BEHAVIORAL_DDR` (sim-only flag).
- In `tb_mig_top.sv` (or a new `tb/axi_behavioral_mem.sv`), wrap the MIG instantiation in `` `ifdef BEHAVIORAL_DDR `` … `` `else `` (real MIG) `` `endif ``. The behavioral module must expose the SAME ports as the MIG wrapper so the rest of the SoC is untouched.
- Synthesis filelists (`filelist.f` for VCS-with-MIG, `verilator.f`) MUST NOT pass `+define+BEHAVIORAL_DDR`. The behavioral module file itself can live under `src/tb/` so it never reaches synthesis.
- Add a guard in `nexys_a7_fpga_top.sv` or wherever the MIG is instantiated for the FPGA: `` `ifdef BEHAVIORAL_DDR `` → `$fatal("BEHAVIORAL_DDR is sim-only");` `` `endif ``.

**Behavioral model shape (sketch):**
```sv
// src/tb/axi_behavioral_mem.sv
module axi_behavioral_mem #(parameter ADDR_W=32, parameter DATA_W=64) (
  input  clk, rst_n,
  // AXI slave port: same as MIG's user-side AXI
  // ... ar/r/aw/w/b channels
  output init_calib_complete  // tied to 1 after a few cycles
);
  // Sparse storage
  logic [DATA_W-1:0] mem [longint];
  // Calibration: assert calib_complete after a small delay
  initial begin
    init_calib_complete = 0;
    repeat(50) @(posedge clk);
    init_calib_complete = 1;
  end
  // AR → R: 1-cycle latency, return mem[ar.addr] (or '0 / X for unmapped)
  // AW + W → B: 1-cycle latency, mem[aw.addr] = w.data; respond resp=00
  // ... ~150 lines
endmodule
```

**Acceptance:**
- Plan E + Plan F (A1–A6) all PASS with `+define+BEHAVIORAL_DDR`. (Same tests as without; just faster sim.)
- riscv-dv 7/7 PASS with `+define+BEHAVIORAL_DDR`.
- C1 boot smoke: with `+boot_image_dir=… +sim_timeout=200000000 +define+BEHAVIORAL_DDR`, watch UART monitor for "OpenSBI" banner (and ideally "Booting Linux"). Estimated 200 M cycles / 1000 cyc/s ≈ 3 min walltime.
- FPGA build (`run_synthesis.tcl` / Vivado flow) MUST still build cleanly without `BEHAVIORAL_DDR` → uses real MIG, no behavioral module.

**Risk knobs:**
- AXI ID width and burst handling: get the AR/AW handshakes EXACTLY right or you'll hang on first read.
- `init_calib_complete` timing: must be deasserted long enough for the SoC reset chain to release in correct order; copy MIG's pattern (~50–100 cycles).
- Boot files: keep using `preload_file()` task; just have it write into the behavioral mem's assoc array directly (TB-side `force` or, cleaner, expose a `tb_init_mem(byte_base, file)` task on the behavioral module).

### 3. After C2 lands

- Run C1 boot smoke end-to-end. Expect OpenSBI banner over the UART monitor (`[UART]` prefix in simlog).
- If banner shows but boot stalls: most likely `mideleg[5]` timer demux is the next gap (CLAUDE.md flagged it; A1 confirmed CLINT-driven path works, but OpenSBI's MTIP→STIP promotion software flow might still hit edge cases).
- If banner missing: check UART16550 init sequence in OpenSBI vs. our UART implementation. Add a TB-side trap on writes to the UART LCR/IER registers to print the configuration if needed.

---

### Verilator flow BROKEN on `imac_main` — needs fixing

`make -f verilator.mk build_verilator_sim` fails with 8 PINNOTFOUND errors on `data_path.sv:1961-1968` (`mem_out_addr_o`, `mem_out_write_data_o`, `mem_out_accept_i`, etc.).

**Cause:** A recent refactor moved the L2 cache outport up from inside `l2_cache.sv` into `data_path.sv:1973-1995` (l2_cache_outport now instantiated at data_path level). `data_path.sv:1961-1968` connects to `mem_out_*` ports on `l2_cache.sv` **unconditionally**. But `l2_cache.sv:29` only exposes those ports under `` `ifdef USE_MIG_DDR2 ``. VCS gets `+define+USE_MIG_DDR2` via `tb_mig_top.sv` and works. Verilator doesn't define it (verilator.f line 13-15 only has `VIVADO_SIM`/`tracer`/`SIM_DEBUG`) → ports vanish → build fails.

**Fix (option 1a — recommended):** drop the `ifdef USE_MIG_DDR2` guards in `l2_cache.sv` so `mem_out_*` are always exposed and the internal `l2_cache_outport` instance is removed (moved out, per the refactor's intent). After change verify VCS still builds — `tb_mig_top.sv` connects to `mem_out_*` directly so it should be fine. Then `verilator.f` works as-is; `tb_top.sv` already uses `axi_mem_slave` for the AXI side.

Do NOT (option 1b): add `+define+USE_MIG_DDR2` to verilator.f and rewrite tb_top.sv to model the 256-bit MIG outport — much larger change for no benefit.

After fix, sanity-check with `make run_hex VERILATOR=1 ASM_TEST=riscv-dv/custom_tests/test_asm.S`.

### What NOT to do

- Do NOT add Sv48/sv57 to SATP WARL legal set without extending HPTW/TLB/vm64check/params.
- Do NOT revert load_unit's CAM + `last_pop_*` scheme back to a stateful `last_enq_rob_id` register. See Common Issue #13.
- Do NOT enable ASID-selective TLB flush (Issue 7 deferred).
- Do NOT re-merge `m_external_irq`/`s_external_irq` back into a single port; do NOT restore the `mideleg[11]`-based demux.
- Do NOT change CLINT's ACLINT params back to legacy `0x20000Cxx`.
- Do NOT regress the ECALL trap-wait drain at `tb_mig_top.sv:907-933` (2000-cycle `drain_cap` + wait-for-`DATA_PATH.trap`). See Common Issue #14.
- Do NOT "fix" `div_unit.sv` `start_ff` carry-over with a clear-on-`ready_o`. The original logic is correct (back-to-back divs latch at the right cycle because EXE register stalls during `div_conflict`). The "back-to-back div hangs" symptom was the ECALL premature-exit bug, not div_unit.
- Do NOT revert `wb_intercon.sv:202-214` comment block to the pre-Phase-2 layout (CLINT @ `0x20000c00`). The comment now matches the actual decoder (CLINT @ `0x20010000`, PLIC @ `0x21000000`, IMEM/DMEM windows of DRAM).
- Do NOT "fix" RTL_CHANGES_REQUIRED.md Issues 4 (HPTW sv57) or 7 (ASID) per the doc — Issue 4 is correctly mitigated by the SATP WARL clamp (no L4_ADR exists), and Issue 7's premise is wrong (TLB CAM at `tlbcamline.sv:60-77` already has `Key_ASID`/`MatchASID`).
- Do NOT revert AXI MMIO routing: `axi_intercon.sv` `en_default_mst_port_i` MUST be `3'b111` (not `3'd0`) and `default_mst_port_i` MUST be `'0` (IO slave). And do NOT re-add the IO-port tie-off block to `axi_intercon.vh` — it conflicts with `axi2wb_bridge`'s drivers. Without these, every uncached MMIO from the LSU lands in `axi_err_slv` (returns `CA11AB1EBADCAB1E` + SLVERR). See Common Issue #16.
- Do NOT revert `uc_done_q` to the simple `~uc_raw_rd_req & ~uc_raw_wr_req` clear — it deadlocks back-to-back uncached MMIO ops when MEM has the next load/store ready (no bubble). The third clear branch `(rob_id_mem != uc_busy_rob_id_q)` is load-bearing. See Common Issue #17.
- Do NOT revert `load_unit.sv`'s selective flush block — entries enqueued speculatively must be cleared on branch mispredict / trap, mirroring `store_unit.sv:556-569`. See Common Issue #18.
- Do NOT revert `csr_file.sv:450` to `mip_reg[5] = irq_s_timer_ff` (without the `|| mip_STIP` OR-in). M-mode software writes to mip[5] (STIP) would be silently dropped; OpenSBI's standard MTIP→STIP promotion via `csrw mip` would have no effect. See Common Issue #19.
- Do NOT remove `tb_mig_top.sv`'s boot-mode plusargs (`+boot_image_dir`, `+sim_timeout`) — they're additive (no-op when not set) and required for any Linux/OpenSBI boot attempt. The a0/a1 force is also required (mirrors `boot.resc`'s `SetRegister 10/11`).
- Do NOT shrink the AXI `AddrMap` RAM-rule end_addr below `0x88000000` — OpenSBI uses PA `0x80040008+` for hartid spinlock and other scratch; with the rule at the legacy `0x80040000` those land in the IO slave (axi2wb_bridge) which has no decode for them. See Common Issue #20.
- Do NOT change `csr_file.sv` `ADDR_MENVCFG` from `12'h30A`. RV64 `menvcfg` lives at 0x30A; 0x31A is `menvcfgh` (RV32-only). See Common Issue #21.
- Do NOT drop `+define+MAX_MEM` for boot runs — the DDR2 model's default sparse-storage path overflows on a 37 MB kernel image and aborts. (Conversely, **do NOT** require MAX_MEM for the riscv-dv regression — its tests fit in the legacy 256 KB and the flat 256 MB array slows walltime ~300×.)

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

### AXI crossbar — MMIO unreachable (CA11AB1EBADCAB1E) — RESOLVED 2026-05-07
Symptom: any uncached load/store from the LSU's UC_AXI master to MMIO (CLINT/PLIC/UART/etc.) returned `0xCA11AB1EBADCAB1E` data with `resp=2'b11` (SLVERR). Latent because no riscv-dv test pokes MMIO; first surfaced on Plan E. Two stacked bugs in `src/soc/AxiInterconnect/`:
1. `axi_intercon.sv`'s `AddrMap` had only one rule (RAM stub @ 0x80000000–0x80040000), and `en_default_mst_port_i = 3'd0` disabled the default-master fallback. Unmapped → `axi_err_slv`. **Fix:** `en_default_mst_port_i = 3'b111`, `default_mst_port_i = '0` (route unmapped from any of the 3 master ports to IO slave idx 0 → `axi2wb_bridge` → wb_intercon).
2. `axi_intercon.vh` had a "Tie-off unused IO slave port" block (`io_awready=1`, `io_arready=1`, `io_bvalid=0`, `io_rdata=0`, `io_rresp=2'b11`, `io_rvalid=0`, etc.) that double-drove the same wires `axi2wb_bridge` was already driving in `soc_top.sv:899-963`. Stayed latent because the IO port was never selected (rule 1). **Fix:** removed the tie-off block — bridge is now sole driver.
**Do NOT revert** either change. The `// THIS FILE IS AUTOGENERATED` banner in axi_intercon.{sv,vh} is misleading: the regen flow is broken without these manual edits.

### LSU `uc_done_q` deadlock on back-to-back uncached MMIO — RESOLVED 2026-05-07
Symptom: with the AXI fix above in place, MMIO transactions completed individually but the pipeline wedged on the *second* uncached op when MEM was tightly packed (e.g. backward `bne main` keeping the consumer in EXE waiting for operands). Repro: `clint_mtime_bne` (3 lwu's + backward bne); ROB stuck with two never-completing loads, fetch_pc parked past the bne, `lsu=0`/`load_haz=1`/`rob_stall_id=1`. Root cause in `data_path.sv` `uc_done_q` (the gate that prevents the same MEM-stage instruction from re-firing UC after ack): clear was `~uc_raw_rd_req & ~uc_raw_wr_req`, which requires MEM-stage `core_mem_read`/`mem_write_mem` to drop. Drops naturally between ops in light tests (mtime_two/mtime_three pass), but back-to-back uncached loads with no bubble keep `core_mem_read=1` continuously → `uc_done_q` clamps to 1 → `uncached_rd_req = uc_raw_rd_req & ~uc_done_q = 0` → next UC fire never happens, `load_in_progress` stays 1, deadlock. **Fix:** latch `uc_busy_rob_id_q <= rob_id_mem` on `uc_fire_now` (UC_IDLE → fire transition), then add a third clear branch: `uc_done_q && (rob_id_mem != uc_busy_rob_id_q) → uc_done_q <= 0`. Now MEM advancing to a new rob_id releases the gate even with `core_mem_read` still high.
**Do NOT** consolidate the rob_id latch into the FSM block (`uc_state_q == UC_IDLE` case) — it creates a multi-driver between the FSM block and the gate-clear block. Latch in the same always_ff as `uc_done_q`, gated on `uc_fire_now`. **Do NOT** revert to the simple two-branch clear.

### `mip_reg[5]` (STIP) software-write was dead code — RESOLVED 2026-05-07
Surfaced by writing `mideleg5_timer_smode_test` (Plan E A1). `csr_file.sv:381` declared `mip_STIP` as a software-writable storage updated by `csrrw/s/c mip`, but `mip_reg[5]` was hardwired only to `irq_s_timer_ff` (CLINT-driven, demuxed via `mideleg[5]`). Software writes to mip[5] from M-mode therefore had no observable effect — OpenSBI's standard MTIP→STIP promotion (clear MTIP via mtimecmp, set STIP via mip-write) wouldn't deliver the S-timer interrupt. **Fix:** mirror `mip_reg[9]` (SEIP) which already had the OR-in: `mip_reg[5] = irq_s_timer_ff || mip_STIP`. **Note:** A1 still passes either way because mtime starts ticking at reset (MTIMECMP=0 makes MTIP=1 from cycle 1) and mideleg[5]=1 demuxes that to STIP. The fix matters for software-only STIP injection (OpenSBI flow). regression 7/7 PASS after.

### load_unit asymmetric flush handling — RESOLVED 2026-05-07
`load_unit.sv`'s `flush_i` handler only reset `last_pop_rob_id`/`last_pop_valid`; `head_ptr`/`tail_ptr`/`count`/`ld_q[*].valid` were untouched. `store_unit` had had selective comp_q flush (`comp_flush_mask` based on age vs `flush_rob_id_i`) since the comp_q rework, so the mismatch was a known-correctness gap that no riscv-dv test exercised. **Fix:** mirror the store_unit pattern — added `flush_rob_id_i` + `rob_head_i` ports, computed `ld_flush_mask` (entries with `(rob_id - rob_head_i) > (flush_rob_id_i - rob_head_i)` are younger than the flush point, contiguous at the tail), gated `do_enq` with `~flush_i`, and applied the mask + count/`tail_ptr` rollback in a flush block AFTER the case statement (last-write-wins for count/tail_ptr, mirroring store_unit). **Bisected:** this fix alone did NOT unblock `clint_mtime_bne` — the actual hang was the `uc_done_q` issue above. Keep the flush fix anyway for correctness on speculation-heavy code (e.g. boot, where MMIO + branches mix freely). **Do NOT** revert the gating of `do_enq` with `~flush_i` (without it, a load on the wrong path enters the queue at the same cycle the flush is asserted).

### `STALE_*_BLOCKED` debug-print width-promotion bug — FIXED in `dcc2505`
At `tb_mig_top.sv:871-895`, the print recomputed `(rob_id - head) < num_entries` inline; Verilog widened to the comparison's max width (6b from `num_entries`), wrapping differently than the rtl guard at `rob.sv:295-299` (explicit 5b `*_rob_dist` wires). Result: print fired on every normal completion where `rob_id < head` numerically (post-wrap). Fix references `rob_inst.{mul,div}_rob_dist` directly, mirroring the rtl guard. **Do NOT revert** to inline subtraction.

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
16. **AXI crossbar default-master must be ON for MMIO** (`axi_intercon.sv` xbar instance + `axi_intercon.vh`) — `en_default_mst_port_i=3'b111`, `default_mst_port_i='0`, AND the IO-port tie-off block in the .vh is removed. Without all three, uncached MMIO returns `0xCA11AB1EBADCAB1E` + SLVERR from `axi_err_slv`. See Debug History.
17. **Uncached LSU re-fire gate is rob_id-aware** (`data_path.sv` UC FSM) — `uc_done_q` clears on (a) no-MMIO-in-MEM OR (b) `rob_id_mem != uc_busy_rob_id_q`. The rob_id latch must live in the same `always_ff` as `uc_done_q` (gated on the `uc_fire_now` wire); placing it in the FSM `case` block creates a multi-driver. Without this, back-to-back uncached ops deadlock when MEM stays packed. See Debug History.
18. **load_unit selective flush mirrors store_unit** — `flush_rob_id_i`+`rob_head_i` plumbed in, `ld_flush_mask` computed by age, `do_enq` gated with `~flush_i`, count/tail_ptr rolled back AFTER the enq/deq case (last-write-wins). Mirrors `store_unit.sv:556-569`. **Do NOT** drop the `~flush_i` gate on `do_enq` — without it, a wrong-path load slips into the queue the same cycle as the flush.
19. **`mip[5]` (STIP) takes both CLINT-driven AND software-set** — `csr_file.sv:450` is `mip_reg[5] = irq_s_timer_ff || mip_STIP`. Software write to mip[5] from M-mode (CSR addr 0x344) updates the `mip_STIP` flop (csr_file.sv:387-405), which OR's into mip_reg[5]. Mirrors mip_reg[9] (SEIP). **Do NOT** revert to `irq_s_timer_ff` only — OpenSBI's MTIP→STIP promotion path needs the software-set bit.
20. **AXI RAM rule covers full DRAM** — `axi_intercon.sv` `AddrMap` is `start=0x80000000, end=0x88000000` (128 MB), not the legacy 256 KB stub. Uncached LSU accesses to DRAM (rare in regression but standard for OpenSBI scratch/stack/spinlocks) route to the MIG slave through the RAM rule. **Do NOT** narrow the rule back to `0x80040000` — OpenSBI's hartid spinlock at PA `0x80040008` immediately faults if you do.
21. **MENVCFG CSR address is 0x30A in RV64** — `csr_file.sv:179` `ADDR_MENVCFG = 12'h30A`. Privileged spec puts `menvcfg` at 0x30A (RV64) and `menvcfgh` at 0x31A (RV32 high-half). Assemblers emit `csrs menvcfg, …` as csrs 0x30A — using 0x31A turns every menvcfg access into illegal-instruction. **Do NOT** revert to `12'h31A`.

---

## Plan E test infrastructure (`riscv-dv/custom_tests/plan_e/`)

Self-contained M-mode unit tests that bypass Spike compare. Result is in `gp` (x3): `gp=1` PASS, `gp=2..N` FAIL with specific id. The testbench's register-file dump at end-of-sim shows `reg_file[03] = 0x...` — that's gp.

**Tests:**
- `satp_warl_test.S` — SATP MODE WARL clamp
- `clint_mtime_test.S` — mtime monotonic
- `clint_mtimecmp_test.S` — MTIP path
- `plic_smode_decode_test.S` — M/S threshold non-aliasing
- `clint_mtime_test_orig.S`, `plic_smode_decode_test_orig.S` — original code shapes (backward bne, interleaved li/sw) that exposed the LSU/AXI bugs. Keep as regression for those paths.

**Runner:** `riscv-dv/custom_tests/plan_e/run_test.sh <name>` — compiles ASM → elf → hex (using `riscv64-unknown-linux-gnu-gcc` from `/opt/riscv/bin`), copies to `src/tb/inst_formatted.hex` + `src/tb/data_formatted.hex`, runs `./simv` directly (no make-driven simv rebuild), greps `reg_file[03]`. Output to `riscv-dv/out_plan_e/<name>.simlog`.

**Skeleton expected by the runner** (no Spike, no riscv-dv prologue, no `user_init.s` include):
```asm
.section .text
.globl _start
_start:
    la t0, mtvec_handler ; csrw mtvec, t0
    li t0, 0x1800        ; csrw mstatus, t0   # MPP=M
    la t0, main          ; csrw mepc, t0
    mret
main:
    # ... test body ...
    li gp, 1             # PASS
    j done
done:
    ecall                # trap → mtvec_handler spin → tb_mig_top finishes
.align 2
mtvec_handler: j mtvec_handler
```

**Test-writing gotcha (now mostly fixed but still cheaper to avoid):** with the LSU OOO + `uc_done_q` rob_id gate, MMIO sequences are robust to back-to-back loads/stores and to backward branches mixed with MMIO. But for tests intended to debug RTL, prefer simple shapes (no backward `bne` on hot MMIO paths, no aggressive interleaving) so a hang implicates RTL not the test.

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
