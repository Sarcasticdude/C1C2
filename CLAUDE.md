# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Concordia-2 is a RISC-V processor implementation featuring a 64-bit (RV64IMAC) pipelined core with out-of-order execution support. The design includes a Reorder Buffer (ROB), Load/Store Unit (LSU) with queue-based memory operations, MMU with TLBs, L2 cache, and a complete SoC with peripherals connected via Wishbone and AXI buses.

## Current Status (as of 2026-05-07)

**Active branch:** `imac_main` (HEAD = `dcc2505`) — Phase 1 + Phase 2 done; 7/7 riscv-dv PASS at ITER=1; **70/70 PASS at ITER=10** (~32 min wallclock). Regression flow now parallelized; ECALL premature-exit testbench bug fixed (via trap-wait drain); `STALE_*_BLOCKED` debug-print width-promotion bug fixed. Awaiting OpenSBI + Yocto image to start Step 5 (Linux boot attempt).
**Stable branch:** `imac_virt_exc` — 70/70 regression tests PASSED

### riscv-dv Test Status (7 tests in `TEST_LIST`) — ALL PASS

| Test | Status |
|------|--------|
| `riscv_arithmetic_basic_test` | ✅ PASS |
| `riscv_jump_stress_test` | ✅ PASS |
| `riscv_loop_test` | ✅ PASS |
| `riscv_rand_jump_test` | ✅ PASS |
| `riscv_mmu_stress_test` | ✅ PASS |
| `riscv_amo_test` | ✅ PASS |
| `riscv_ebreak_test` | ✅ PASS |

The amo/ebreak "stalls" reported on 2026-05-05 were a **simulation timeout artifact**, not an RTL bug. The 100T-shrink commit converted `tb_mig_top.sv`'s timeout from a 2M-cycle counter to a 1500us hard cap (~16× shorter). Restored cycle-based timeout (`repeat(2000000) @(posedge ui_clk)`) at `src/tb/tb_mig_top.sv:840`. The "I-cache deadlock after ROB_FLUSH" hypothesis previously documented here was incorrect — the real PC log showed `redir_pend` clearing and PC advancing normally, just slowly.

### Completed work
- AMO support (LR/SC, all RV64A operations) via dedicated AMO FSM in LSU
- Exception handling via ROB commit (causes 0, 2, 3, 4, 5, 6, 7, 11 working)
- comp_q selective flush, stale mul/div guard, FENCE.I/SFENCE.VMA ROB fixes
- DDR2 integration merged (l2_cache dual-mode via `USE_MIG_DDR2` ifdef, uncached AXI master FSM)
- MEM-stage pmachecker for fast access-fault detection
- Sim-timeout regression fix; 7/7 riscv-dv tests now passing on `imac_main`
- **Load-queue duplicate-tracking fix (2026-05-06)** — see "Debug History: load_unit duplicate tracking across ROB wrap-around" below
- **Phase 2 (2026-05-06, commit `eece5fc`)** — ACLINT-compliant CLINT decode + PLIC S-mode context; see "Phase 2" section below
- **Step 4 cleanup (2026-05-06, commit `82b0f41`)** — dropped one-off `ROB16_MEM` trace from `tb_mig_top.sv`
- **Regression flow + ECALL drain fix (2026-05-07, commit `a537a3a`)** — parallelized the riscv-dv sim phase via per-test scratch dirs, parallelized VCS dv_gen, flipped `SIM_DEBUG`/`DUMP_VCD` defaults to 0, bumped `ISS_TIMEOUT` 30→300, hardened trace/format/compare against stale-CSV poisoning. **Also fixed a real testbench bug** where `tb_mig_top.sv`'s ECALL detection cut off in-flight long divs mid-compute; see "Debug History: ECALL premature-exit causing div false-fail" below. ITER=10 wallclock dropped from ~70 min (with two false-fails) to ~32 min (70/70 PASS).
- **Testbench cleanup (2026-05-07, commit `dcc2505`)** — replaced the fixed-cycle `repeat(500)` ECALL drain with a `fork` that waits for `DATA_PATH.trap` to fire (the actual ecall-retire signal), capped at 2000 cycles. Drain now exits ~60 cycles after `ecall_mem` on normal tests instead of paying the full 500. Also fixed the `STALE_DIV_BLOCKED` / `STALE_MUL_BLOCKED` debug prints' width-promotion bug — they now use `rob_inst.{mul,div}_rob_dist` directly (matching the rtl guard at `rob.sv:295-299`) so they no longer fire on every normal completion. See Common Issues #14 and #15.

---

## Yocto Linux Boot Enablement Plan (active workstream, 2026-05-06)

Source of truth for required RTL changes: `~/RTL_CHANGES_REQUIRED.md` (audited against actual RTL on 2026-05-06). The audit revised the doc — some of its claims are wrong; see notes per issue.

### Phase 1 — small, surgical fixes (DONE 2026-05-06; 7/7 tests still PASS)

**Issue 6 — mtime tick rate (10 MHz from 50 MHz core clock)** ✅
- File: `src/soc/uncore/clint/clint_wb.sv` (replaced `assign mtime_tick = 1'b1;`)
- Fix applied: ÷5 prescaler — `reg [2:0] tick_div` rolls 0→4 each core cycle; `mtime_tick = (tick_div == 3'd4)`.

**Issue 1 — SATP WARL legalizer** ✅
- File: `src/soc/core/csr_file.sv` (replaced the SATP write `always_ff` block)
- Fix applied: compute `next_satp_pre` from `csr_cmd` against `SATP_WR_MASK` as before; if `next_satp_pre[63:60]` is `4'd0` (Bare) or `4'd8` (Sv39) commit it whole; else commit `{satp_reg[63:60], next_satp_pre[59:0]}` so MODE is WARL-preserved while ASID/PPN still update. `SATP_WR_MASK` left unchanged (legalizer enforces the policy).

**Issue 2 — wire PLIC `irq_o` to the core** ✅
- File: `src/soc/soc_top.sv` around the PLIC instantiation
- Fix applied: introduced `localparam int PLIC_NUM_CONTEXTS = 1;`, declared `logic [PLIC_NUM_CONTEXTS-1:0] irq_mode_vec;`, drove `assign external_irq = |irq_mode_vec;`. Core inst at `:336` picks up `external_irq` via `.*` as before.
- CSR side (M↔S routing via `mideleg[11]`) untouched — no CSR change needed yet.

**Side fix:** `src/verilator.f` — moved an inline `# keep:` comment off the `crypto_bitmanip_lib.sv` line. Verilator's `-f` filelist parser does not accept `#` as an inline comment (only as a line-leading one), so the build was broken on the Verilator path pre-existing. VCS path was unaffected.

**Validation:** `make resim` on `OUT_DIR=out_2026-05-06` (seeded from out_2026-05-05) — all 7 tests PASS, no regression.

### Phase 2 — DONE 2026-05-06 (commit `eece5fc`); 7/7 tests still PASS

**Issue 5 — ACLINT-compliant CLINT decode** ✅
- File: `src/soc/uncore/clint/clint_wb.sv:3-12` parameters.
- Was: 16-byte flat layout at hardcoded `0x20000Cxx` absolute addresses, which lay *outside* the wishbone window the intercon routes to CLINT (CLINT base = `0x20010000`, MASK `0xffff0000`). Net effect: every CLINT MMIO access fell into the default case (writes NOP, reads return 0). No riscv-dv test pokes CLINT MMIO so the breakage was invisible until OpenSBI/Linux.
- Fix applied: re-set the 5 parameter constants to ACLINT — MSIP @ `0x20010000`, MTIMECMP @ `0x20014000/04`, MTIME @ `0x2001BFF8/BFFC`. Case-statement labels reference parameters by name so they pick up the new values automatically. mtime_tick / timer_irq logic unchanged.

**Issue 3 — PLIC S-mode context** ✅
- Files: `src/soc/uncore/plic/plic_pkg.sv`, `src/soc/uncore/plic/plic_core.sv`, `src/soc/soc_top.sv`, `src/soc/core/rv64imac_top.sv`, `src/soc/core/data_path.sv`, `src/soc/core/csr_file.sv`.
- Was: `NUM_CONTEXTS = 1`; only M-mode context decoded; single `external_irq` / `irq_mode_vec` port through the core; `csr_file.sv:441-442` demuxed the single IRQ into MEIP/SEIP based on `mideleg[11]` (which is wrong — `mideleg` controls trap *delegation*, not the PLIC IRQ source).
- Fix applied:
  - `plic_pkg.sv`: `NUM_CONTEXTS = 2`.
  - `plic_core.sv`: `en_reg`/`thr_reg`/`claim_sig`/`complete_sig`/`claim_id`/`max_priority`/`max_id` are now per-context arrays. Per-context priority chain via `generate`. Address decode hardcoded for the M/S pair: M @ stock 0x002000/0x200000/0x200004; S @ +0x80/+0x1000 stride per RISC-V PLIC spec (0x002080 / 0x201000 / 0x201004). `ip_reg` is shared and clears if **any** context claims a source.
  - `soc_top.sv`: `PLIC_NUM_CONTEXTS = 2`; replaced `external_irq = |irq_mode_vec` with `m_external_irq = irq_mode_vec[0]`, `s_external_irq = irq_mode_vec[1]`.
  - Core port chain (`rv64imac_top` → `data_path` → `csr_file`): single `external_irq` / `irq_mode_vec` input replaced with separate `m_external_irq` + `s_external_irq` on each layer.
  - `csr_file.sv`: removed the `mideleg[11]`-based external-IRQ demux; now `irq_m_ext = m_external_irq`, `irq_s_ext = s_external_irq` direct. The `mideleg[5]` timer demux (line 439-440) is left intact pending separate review.

### Removed from plan

**Issue 4 (sv57 HPTW handling) — DROPPED.**
The doc's recommended fix references a non-existent `L4_ADR` FSM state. Audit:
- `src/soc/core/mmu/hptw.sv:72-77`: FSM only has `L0_ADR..L3_ADR` (sv48 max). `:270`: `InitialWalkerState = (SvMode == P.SV48) ? L3_ADR : L2_ADR;` — sv57 falls through to sv39 walk and corrupts.
- `src/soc/core/shared/config-shared.vh:11-14`: `VPN_BITS = 36`, `PPN_BITS = 44`, `PA_BITS = 56` — sv48-bounded throughout TLB CAM key and PTE pipeline.
- `src/soc/core/mmu/tlb/vm64check.sv` only validates SV39 upper bits; no sv57 path.
- `SV57` localparam isn't defined.

The right fix is the SATP WARL clamp from Issue 1 — reject sv57 at the CSR rather than retrofit it through HPTW/TLB/vm64check/params. Sv48 isn't in the legal set either (untested); add it later if Yocto needs it.

### Deferred

**Issue 7 (ASID-selective TLB flush) — deferred.** The TLB CAM (`src/soc/core/mmu/tlb/tlbcamline.sv:60-77`) does have ASID tagging (`MatchASID = (SATP_ASID == Key_ASID) | PTE_G;`), so the doc's "no ASID tag" claim is wrong. The current flush is conservatively-broad but functionally safe; revisit only if SFENCE.VMA churn shows up as a perf bottleneck during boot.

### Validation cadence

After each phase, run `make resim TEST_LIST="riscv_arithmetic_basic_test riscv_jump_stress_test riscv_loop_test riscv_rand_jump_test riscv_mmu_stress_test riscv_amo_test riscv_ebreak_test"` to confirm no regression. Then attempt OpenSBI + kernel boot through the existing DDR2/UART path.

---

## Next-step Plan (start here in a fresh session, 2026-05-06)

**State at handoff:** Phase 1 + Phase 2 + Step 4 cleanup all shipped. HEAD = `82b0f41` on `imac_main`. 7/7 riscv-dv tests PASS, identical instruction counts to the `f56d20d` baseline (no behavioural drift on tests that don't exercise CLINT MMIO or PLIC contexts — i.e. all of TEST_LIST). The only remaining work in this plan is Step 5 (Linux boot), and it's blocked on having an OpenSBI binary + kernel image available.

### Steps 1-4 — DONE
- Step 1 (sanity regression on `f56d20d`) — passed.
- Step 2 (ACLINT CLINT decode) + Step 3 (PLIC S-mode context) — committed as `eece5fc`. See "Phase 2 — DONE 2026-05-06" section above for the per-issue change list and rationale.
- Step 4 (drop one-off `ROB16_MEM` trace from `tb_mig_top.sv`) — committed as `82b0f41`. Generic `ROB_FULL_STUCK` / `LSU_FULL` / `MEM_STAGE` / `LOST_OP` diagnostic prints retained, still gated by SIM_DEBUG and rate-limited (`stall_cycles>100 && cycle_count>=stall_print_next`).

### Step 5 — OpenSBI + Linux boot attempt (blocked on inputs)

With the mtime cadence (Phase 1), PLIC wired (Phase 1), ACLINT layout (Phase 2), and S-mode PLIC context (Phase 2) all in place, the SoC is ready for an OpenSBI-mediated Linux boot through the DDR2/UART path.

**Inputs needed before starting:**
1. OpenSBI `fw_jump.bin` (or source tree to build it locally) targeting this SoC's memory map: DRAM @ `0x80000000`, UART @ existing wb_intercon offset.
2. Kernel image (`Image` / vmlinux) + initramfs/initrd, RV64IMAC + Sv39 + ACLINT.
3. DTS / DTB describing CLINT @ `0x20010000` (ACLINT), PLIC @ `0x21000000` with M+S contexts, UART, DRAM.

**Boot sequence target:**
1. Reset → ROM → jump to DRAM `0x80000000` (where OpenSBI fw_jump lives).
2. OpenSBI sets up M-mode trap handler, mideleg/medeleg, then `mret`s to S-mode at the kernel entry point.
3. Kernel probes ACLINT/PLIC, brings up timer + console, mounts initramfs.

**Build / run:**
- Place fw_jump.bin + kernel + initramfs in the existing memory image format (`.mem` files for `inst_mem.sv` / `data_mem.sv`, or DDR2 backing if `USE_MIG_DDR2`).
- Run with `make resim CUSTOM=1 ASM_TEST=...` or a one-off custom test. `tracer` define enabled so we can post-mortem any hang.
- Watch UART output via the existing `tb_mig_top.sv` UART monitor for kernel printk.

**Likely first issues to expect (start a Debug History section as they hit):**
- DTS mismatch with the new ACLINT/PLIC layouts (most likely culprit on first run — easy fix).
- TLB / Sv39 corner cases the riscv-dv `mmu_stress` test doesn't cover (e.g. A/D bit handling under hardware update if Linux probes `menvcfg.HADE`; we don't implement HW A/D update, so a kernel that expects it will fault).
- OpenSBI ecall handling at PC offsets `riscv_ebreak_test` doesn't reach.
- Long simulation runs may need `tb_mig_top.sv:840` cycle timeout (`repeat(2000000)`) bumped — kernel boot is millions of instructions.
- mideleg[5] (timer-IRQ) demux in `csr_file.sv:439-440` was kept intact during Phase 2 but may need the same direct-routing treatment as the external-IRQ path if OpenSBI/Linux STIP delivery misbehaves.

### What NOT to do

- Do NOT add Sv48 or sv57 to the SATP WARL legal set without first extending HPTW/TLB/vm64check/params (see "Removed from plan: Issue 4" above) — clamping to Sv39 is correct for now.
- Do NOT revert the `load_unit.sv` CAM + `last_pop_*` duplicate scheme back to a stateful `last_enq_rob_id` register (see Common Issues #13 and "Debug History: load_unit duplicate tracking across ROB wrap-around").
- Do NOT enable ASID-selective TLB flush yet (Issue 7 deferred — current broad flush is functionally safe).
- Do NOT re-merge `m_external_irq` and `s_external_irq` back into a single `external_irq` port, and do NOT restore the `mideleg[11]`-based external-IRQ demux in `csr_file.sv`. PLIC contexts must drive MEIP/SEIP directly; `mideleg[11]` only routes trap *delegation*, not the IRQ source. See "Phase 2 — Issue 3" above.
- Do NOT change CLINT's ACLINT parameter constants in `clint_wb.sv` back to the legacy `0x20000Cxx` flat layout — those addresses lie outside the wishbone window the intercon routes to CLINT (window is `0x20010000`/`0xffff0000`), so any access would silently fall to the default case (writes NOP, reads return 0). See "Phase 2 — Issue 5" above.
- Do NOT regress the ECALL trap-wait drain at `src/tb/tb_mig_top.sv:907-933` back to a bare `if (ecall_mem) break;` followed by `$finish`, and do NOT remove the 2000-cycle `drain_cap` from the `fork`/`join_any`. The wait-for-`trap` semantic ensures in-flight multi-cycle div_unit ops can retire after ecall reaches MEM. Without it, random-jump tests that draw a long-divide seed in their final instructions report a phantom FAILED. See "Debug History: ECALL premature-exit causing div false-fail" and Common Issue #14.
- Do NOT "fix" `div_unit.sv` `start_ff` carry-over with a clear-on-`ready_o` (or any similar gating). The original logic is correct — `start_ff` legitimately carries over so back-to-back divs latch their data at the right cycle (the latch fires at edge K+1 with cycle K's `is_div_exe=1` data, which IS the new div because EXE register stalls during `div_conflict`). Adding a clear breaks the FIRST div in the test by preventing `divu_int.start` from firing. The "back-to-back div hangs" symptom that previously suggested this fix was actually the ECALL premature-exit bug above; the real div_unit logic is fine.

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

## Debug History: I-Cache Deadlock After ROB_FLUSH (MISDIAGNOSIS — DROPPED 2026-05-06)

> This narrative turned out to be **wrong**. amo/ebreak were not deadlocked — the simulation `tb_mig_top.sv` timeout had been shortened ~16× during the 100T-shrink commit (cycle-counted → 1500us hard cap). After restoring `repeat(2000000) @(posedge ui_clk)` at `src/tb/tb_mig_top.sv:840`, both tests pass. The PC log on a clean run shows `redir_pend` clearing and PC advancing — there is no permanent stale-ACK loop. Do NOT change `ic_state_q == IC_IDLE` to `ic_state_d == IC_IDLE` based on this section. Kept below for archaeology; the rest of the debug content is now superseded.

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

## Debug History: load_unit duplicate tracking across ROB wrap-around (RESOLVED 2026-05-06)

### Symptom
After Phase 1 of the Yocto enablement, the user re-ran the regression and `riscv_amo_test` deadlocked with this signature (captured via new `ROB_FULL_STUCK` / `LSU_FULL` debug prints in `tb_mig_top.sv`):

```
ROB_FULL_STUCK[0] id=16: valid=1 complete=0 is_store=0 is_atomic=0 exception=0 reg_write=1 rd=2 pc=0x800056d4
LSU_FULL: ld_has_entry=0 ld_full=0 comp_cnt=7 comm_cnt=0 | ld_in_prog=0 st_in_prog=0 amo_state=0 | mem_read=0 mem_write=0 lsu_stall=0 mem_ack=0
```

ROB head is the load `lhu sp, 89(t0)`. The load was never completed. Load queue is empty. No exception.

### Root cause
A targeted per-cycle trace at `rob_id_mem==16 && pc==0x800056d4` showed:

```
ROB16_MEM @cyc=40239: ... mem_read_i=1 ld_ready=1 ld_count=0 ... ld_valid_i=1 is_dup=1 last_enq_v=1 last_enq_id=16
ROB16_MEM @cyc=40240: ... mem_read_i=1 ld_ready=1 ld_count=0 ... ld_valid_i=1 is_dup=1 last_enq_v=1 last_enq_id=16
```

The load did reach MEM with `mem_read_i=1` and `ld_valid_i=1`, but `is_duplicate=1` blocked enqueue (`do_enq=0`). The CAUSE: `last_enq_rob_id=16` and `last_enq_valid=1` were set by an earlier instance of `rob_id=16` (same numeric ID, different instruction, before ROB wrap-around).

The original `load_unit.sv` duplicate-prevention only cleared `last_enq_valid` on flush or when a NEW load with a DIFFERENT `rob_id` arrived. If the post-pop sequence was non-loads or stores, the latch never cleared. After 32 ROB allocations the same `rob_id=16` came back assigned to a fresh, different instruction, but the stale latch matched and silently dropped it. The load never completed → ROB head stuck → ROB filled → IF stalled (icache_stall=1) → mem_wb_reg_en=0 → permanent deadlock.

### Fix (`src/soc/core/lsu/load_unit.sv`)
Two-part replacement of the historical `last_enq_*` tracking:

1. **CAM scan over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i`** — combinational, self-corrects on ROB wrap (a popped slot has `valid=0`, so a new same-numeric `rob_id` is correctly admitted).
2. **`last_pop_*` shadow latch** — set on `do_deq`, cleared on a gap (`!ld_valid_i`) or a different incoming `rob_id`. Closes the 1-cycle race where the just-popped instance is still in `exe_mem_reg` while CAM already shows `valid=0`.

```systemverilog
// is_duplicate = (CAM-match in queue) OR (just-popped same rob_id, instance still in MEM)
wire is_duplicate = is_duplicate_cam ||
                    (last_pop_valid && (ld_rob_id_i == last_pop_rob_id));
```

### First-attempt regression (DO NOT RE-INTRODUCE)
The first attempt was a one-line tweak to also clear `last_enq_valid` on `!ld_valid_i`. That regressed the AMO path: `ld_valid_i = mem_read_i & ~amo_active`, so during AMO FSM execution (`amo_active=1`) the latch wrongly cleared, the AMO re-enqueued itself the cycle after pop, and the FSM looped forever cycling states 0→1→2→3→4→5→0 with `amo_at_head=1` permanently asserted. The CAM + just-popped combo replaces both knobs and handles both ends correctly.

### Validation
`make resim` on `out_2026-05-06` — all 7/7 riscv-dv tests PASSED:

```
riscv_amo_test               PASSED 10104
riscv_arithmetic_basic_test  PASSED  4725
riscv_ebreak_test            PASSED 10452
riscv_jump_stress_test       PASSED  2342
riscv_loop_test              PASSED  1245
riscv_mmu_stress_test        PASSED  2354
riscv_rand_jump_test         PASSED  5105
```

### Debug-print additions kept in `src/tb/tb_mig_top.sv`
- `ROB_FULL_STUCK[0..3]` + `LSU_FULL` — fires whenever `rob_inst.num_entries == 32` (overrides the older `rob_stall_id && !rob_stall` gate which never triggered while ROB was full).
- `MEM_STAGE` — dumps the full MEM-stage gating set (`load_addr_malign`, `pma_load_fault`, `zicclsm_suppress`, `flush_stale_mem`, etc.) when ROB is full.
- `LOST_OP` — fires when an in-MEM load/store has `mem_read_i=mem_write_i=0` with no exception (caught the false-duplicate case after we ruled out flush_stale_mem).
- `ROB16_MEM` — instance-targeted trace; can be repurposed by editing the rob_id and PC literals.

These remain enabled under `SIM_DEBUG=1` and are useful for any future ROB/LSU deadlock diagnosis.

---

## Debug History: ECALL premature-exit causing div false-fail (RESOLVED 2026-05-07)

### Symptom
At ITER=10, `riscv_jump_stress_test` iters 1 and 2 reported `FAILED <N> matched, 1 mismatch` with `5 instructions left in trace spike`. The mismatch was always a `divw`/`remu` instruction, and the core trace ended exactly at that PC. The "5 instructions left" sequence was uniformly `divop, auipc, addi, c.li, ecall` — i.e. core was 5 instructions short of the test's terminating ecall.

### Long false-trail (DO NOT REPEAT)
The natural hypothesis was a div_unit hang on specific operands or a back-to-back-div bug. **It is NOT a div_unit bug.** A targeted RTL fix (clearing `start_ff` on `ready_o`) caused the FIRST div in the test to hang at startup, breaking all tests. That fix was reverted.

### Real root cause (identified via cycle-by-cycle DIV_DBG dump in tb_mig_top.sv)
`tb_mig_top.sv:921-926` — the `wait_ecall` fork breaks out of `$finish` wait the moment `ecall_mem` pulses (ecall reaching MEM stage), with no wait for retire:

```systemverilog
forever @(posedge ui_clk) if (`DATA_PATH.ecall_mem) break;
```

Concrete sequence at the iter 2 hang:
- cyc 204244: `divw s4, t3, s0` correctly latches into div_unit (`rs1_q=0x7fffffff`, `rs2_q=0x7ffffffe`, `is_word_q=1`, `funct3_q=100`, `rob_id_q=0`).
- cyc 204245: `divu_busy=1`, divu_int starts iterating. Needs ~32 cycles (lzc_a=33 for 0x7fffffff → target=30).
- cyc ~204250: pipeline keeps fetching past divw — auipc, addi, jalr, c.li, **ecall** all dispatch.
- cyc 204266: ecall reaches MEM, `ecall_mem=1`. **simv quits.** divu_int was at cyc 204266 with only ~21 cycles into the ~32-cycle compute. Would have completed at cyc ~204277.

So divu_int was on track to complete normally. Pipeline drain was on track. **The hardware was fine.** The testbench was just impatient — it terminated before in-flight ops retired, leaving the div mid-compute, ROB head wedged on `divw`, and ecall (younger in ROB) unable to retire.

### Fix
`src/tb/tb_mig_top.sv:907-933` — wait for `trap` to fire (the actual ecall-retire signal), with a 2000-cycle cap as a safety net:

```systemverilog
forever @(posedge ui_clk) if (`DATA_PATH.ecall_mem) break;
@(posedge ui_clk);
$display("[TB_MIG] Test ECALL detected at time %0t", $time);
fork : drain_grace
    begin : wait_trap
        forever @(posedge ui_clk) if (`DATA_PATH.trap) break;
        $display("[TB_MIG] ECALL trap fired at time %0t", $time);
    end
    begin : drain_cap
        repeat(2000) @(posedge ui_clk);
        $display("[TB_MIG] WARNING: 2000-cycle drain cap hit without trap — pipeline may be stuck");
    end
join_any
disable drain_grace;
```

Initial fix (commit `a537a3a`) used a fixed `repeat(500)` drain. Refined in commit `dcc2505` to the trap-wait approach above — drain now exits the moment ecall actually retires (~60 cycles after `ecall_mem` on normal tests, vs paying the full 500). The outer `sim_timeout` fork (2 M cycles) still catches genuine multi-million-cycle hangs.

### Validation
- `riscv_jump_stress_test/iter1` (previously FAILED 3704/1) → **PASSED 3708 matched** (gained the 4 cut-off instructions).
- `riscv_jump_stress_test/iter2` (previously FAILED 13837/1) → **PASSED 13841 matched**.
- Full ITER=10 regression: 70/70 PASS in ~32 min wallclock.

### Why earlier ITERs passed
The bug needed a long-running divw (≥~16 cycles) to be in flight when ecall reached MEM. Most random tests' final divs finished before ecall arrived, so they passed by accident. The iter 1/iter 2 seeds happened to draw a `divw 0x7fffffff/0x7ffffffe` (lzc_a=33, near max iter count) just before the test's terminating ecall sequence.

### Debug print added during diagnosis (REMOVED post-fix)
A per-cycle `DIV_DBG` print spanning `cyc_count > 204190 && < 204270` was temporarily added to `tb_mig_top.sv` to dump `rob_id_q`, `rs1_q`, `rs2_q`, `start_ff`, `div_busy`, `divu_busy`, `divu_done`, `ready_o`, `is_div_exe`, `start_i`, `div_conflict`, `en`, `clr`, plus pipeline inputs. This was the conclusive evidence that div_unit was working correctly. The print was removed post-fix; if a future div issue arises, re-add a similar block (the DUT hierarchy paths are stable).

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
make resim              # Rebuild simv + re-run existing tests in OUT_DIR (no regen)
```

Configure in `riscv-dv/Makefile`:
- `TEST_LIST`: Space-separated test names (e.g., `riscv_arithmetic_basic_test riscv_mmu_stress_test`)
- `ITER`: Number of iterations per test (default: 1; 7 tests × ITER simvs run in parallel)
- `SEED`: Random seed for test generation
- `SIM_DEBUG`: 1 to enable per-cycle `$display` debug stream in `tb_mig_top.sv` (default 0). Each simv's stdout is redirected to `<scratch>/sim_dbg.log` and copied back to `<test>/sim_dbg_<i>.log` after the run.
- `DUMP_VCD`: 1 to enable `$dumpvars` of the core into `waveform.vcd` (default 0). Recursive VCD costs ~3-5x runtime + large disk writes; only enable when triaging.
- `ISS_TIMEOUT`: per-Spike-invocation timeout in seconds (default 300). The original 30s killed Spike on large random tests.
- `POST_SYNTH=1` / `POST_ROUTE=1`: Post-synthesis/route simulation mode

**Parallel sim flow** (commit `a537a3a`):
- Each `(test, iter)` pair gets its own scratch dir at `$(OUT_DIR)/<test>/sim_scratch_<i>/` containing symlinks to `simv` + `simv.daidir` (or `Vtb_top` for Verilator) plus per-test `tb/inst_formatted.hex` / `tb/data_formatted.hex`. simv loads hex via relative path so per-test isolation is automatic.
- All sims launch with `&` then `wait`. Wallclock for the sim phase is bounded by the slowest single sim, not the sum. On a 72-core box at ITER=10 (70 simvs), wallclock is ~32 min total (vs. ~70 min sequential).
- Progress messages print per simv: `Launching <test> iter <i> at HH:MM:SS...` and `Finished <test> iter <i> at HH:MM:SS (rc=N)`. `rc=0` is clean `$finish`; non-zero indicates simv crash (segfault/SIGTERM/etc).
- daidir is symlinked, not copied — VCS doesn't write to it at runtime under the regression flag set, so 70 parallel simvs share one daidir without contention. If you re-add `-debug_all` / `-kdb` / `-cm` flags, daidir may become writable at runtime and you'd need per-test copies.
- Trace gen / format / compare phases are still sequential (Python-bound). Hardened post-`a537a3a`: stale CSVs are pre-cleaned each iter; `compare` redirects stderr too (`2>&1`) so Python tracebacks land on disk; missing/empty inputs skip-with-`WARN:` instead of crashing the pipeline.

**Re-running just one test after a regression** (no full clean):
```bash
make all CUSTOM=1 ASM_TEST=custom_tests/failed_tests/<test>.S \
  OUT_DIR=$(pwd)/out_<unique>      # override OUT_DIR to keep existing regression intact
```

The `clean` target inside `make all` only wipes `$(OUT_DIR)`, so an OUT_DIR override is the safest way to triage one failing seed without touching the main regression's output.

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

13. **load_unit duplicate detection** (`src/soc/core/lsu/load_unit.sv`): uses a CAM scan over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS a 1-cycle `last_pop_*` shadow latch. Do NOT replace this with a stateful `last_enq_rob_id` register — that scheme suppresses fresh loads after ROB wrap-around when the same numeric `rob_id` recurs. Do NOT clear `last_pop_valid` on `!ld_valid_i` alone without also keeping the CAM check (during AMO execution `ld_valid_i=0` because of the `& ~amo_active` gate, and a too-aggressive clear lets the AMO re-enqueue itself the cycle after pop and infinite-loop the AMO FSM). See "Debug History: load_unit duplicate tracking across ROB wrap-around" above.

14. **Test-end detection requires waiting for the trap, not just `ecall_mem`** (`src/tb/tb_mig_top.sv:907-933`): `ecall_mem` pulses when ecall reaches MEM stage, NOT when ecall retires. After breaking out of the `ecall_mem` wait, the testbench enters a `fork`/`join_any` that waits for `DATA_PATH.trap` (the actual ecall-trap-fired signal) with a 2000-cycle cap as safety net. **Do NOT regress this back to a bare `if (ecall_mem) break;` followed by an immediate `$finish`** — it cuts off in-flight multi-cycle ops (esp. `div_unit` up to ~64 iter on signed 64-bit operands), ROB head wedges on the unfinished op, and ecall (younger in ROB) never retires. The test then reports FAILED with `5 instructions left in trace spike` even though the hardware would have passed cleanly. Outer `sim_timeout` fork (2M cycles) is the ultimate net for genuine hangs. See "Debug History: ECALL premature-exit causing div false-fail" above. Originally fixed with a fixed `repeat(500)` drain (commit `a537a3a`); replaced with the smarter trap-wait in commit `dcc2505`.

15. **`STALE_*_BLOCKED` debug print width-promotion bug — FIXED in commit `dcc2505`** (`src/tb/tb_mig_top.sv:871-895`): pre-fix the print recomputed `(rob_id - head) < num_entries` inline, which Verilog widened to the comparison's max width (6b from `num_entries`), wrapping differently than the rtl guard at `rob.sv:295-299` which uses explicit 5b `*_rob_dist` wires. As a result the print fired on every normal completion where `rob_id < head` numerically (post-wrap). Fix references `rob_inst.mul_rob_dist` / `rob_inst.div_rob_dist` directly, mirroring the rtl guard. After the fix, the print only fires on actual stale completions (e.g., a flushed div whose `rob_id` was re-allocated). Do NOT revert to the inline subtraction.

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
