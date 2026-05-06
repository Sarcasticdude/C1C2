# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Concordia-2 is a RISC-V processor implementation featuring a 64-bit (RV64IMAC) pipelined core with out-of-order execution support. The design includes a Reorder Buffer (ROB), Load/Store Unit (LSU) with queue-based memory operations, MMU with TLBs, L2 cache, and a complete SoC with peripherals connected via Wishbone and AXI buses.

## Current Status (as of 2026-05-06)

**Active branch:** `imac_main` — all 7/7 riscv-dv tests PASSED; pivoting to Yocto Linux boot enablement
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

### Phase 2 — bigger, but still local

**Issue 5 — ACLINT-compliant CLINT decode**
- File: `src/soc/uncore/clint/clint_wb.sv:3-7` parameters.
- Today: 16-byte flat layout (MSIP=+0xC10, MTIMECMP=+0xC00, MTIME=+0xC08). OpenSBI/Linux expect ACLINT (MSWI block + MTIMER block): MSIP at base+0x0000, MTIMECMP at base+0x4000, MTIME at base+0xBFF8.
- Fix: re-decode within the existing 64KB CLINT window (`wb_intercon.sv:168` MATCH_MASK `0xffff0000` already provides the room). Adjust parameter constants and case statements; no new ports.

**Issue 3 — PLIC S-mode context**
- File: `src/soc/uncore/plic/plic_pkg.sv` (`NUM_CONTEXTS = 1`), `src/soc/uncore/plic/plic_core.sv` (single `thr_reg`/`en_reg`/`irq_o`, decode only at `0x080000`/`0x080001`).
- Today: only M-mode context exists. SEIP can never come from PLIC.
- Fix: bump `NUM_CONTEXTS = 2`, parameterize `thr_reg`/`en_reg`/claim/complete per context, decode S-mode context block at `0x201000`/`0x201004`, expose `irq_o[1]` as `s_external_irq`. Wire to core to drive SEIP path (the CSR demux on `mideleg[11]` already handles M-vs-S routing — extend to take a true S-side input).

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

**State at handoff:** Phase 1 (mtime ÷5, SATP WARL, PLIC `external_irq` wiring) shipped in commit `f56d20d`. Load_unit duplicate-tracking deadlock fixed in the same commit. 7/7 riscv-dv tests PASS on `imac_main`.

Tackle the items below in this order — risk-ordered, each step keeps the 7-test regression green, each step is independently bisectable if something breaks.

### Step 1 — Sanity (~5 min)

Re-run the 7-test regression on a clean checkout to confirm `f56d20d` still passes locally:

```bash
cd /mnt/storage/hammad/Concordia-2/riscv-dv
make resim
```

Expected: all 7 ✅ in `regression_summary.csv`. If anything fails, **stop** and bisect — don't layer Phase 2 on top of a broken base.

### Step 2 — Phase 2, Issue 5: ACLINT-compliant CLINT decode (smallest first)

- File: `src/soc/uncore/clint/clint_wb.sv` — change the 5 parameter constants only.
- Today (flat 16-byte layout):
  - MSIP @ +0xC10, MTIMECMP @ +0xC00, MTIME @ +0xC08
- Target (ACLINT, MSWI block + MTIMER block):
  - MSIP   @ base + 0x0000
  - MTIMECMP @ base + 0x4000 (low) / 0x4004 (high)
  - MTIME    @ base + 0xBFF8 (low) / 0xBFFC (high)
- The existing 64KB CLINT window in `wb_intercon.sv:168` already provides the address space (MATCH_MASK `0xffff0000`). No new ports, no new modules. Just adjust the case statements to match the new offsets.
- **Smoke test (custom):** write/read each ACLINT address from M-mode and verify mtime advances at ~10 MHz (now that the ÷5 prescaler is in). A one-page asm test in `riscv-dv/custom_tests/` is enough.
- **Regression:** all 7 should still PASS — the riscv-dv suite doesn't poke CLINT directly.

### Step 3 — Phase 2, Issue 3: PLIC S-mode context (more invasive but isolated)

Files: `src/soc/uncore/plic/plic_pkg.sv`, `src/soc/uncore/plic/plic_core.sv`, `src/soc/uncore/plic/plic_top.sv`, `src/soc/soc_top.sv`, `src/soc/core/csr_file.sv`.

1. `plic_pkg.sv`: bump `NUM_CONTEXTS = 2`.
2. `plic_core.sv`: parameterize `thr_reg`, `en_reg`, claim/complete logic per context (today they're scalar; make them `[NUM_CONTEXTS_P-1:0]` arrays).
3. `plic_core.sv`: add address decode for the S-mode context block — threshold @ `0x201000`, claim/complete @ `0x201004`. M-mode is already at `0x080000`/`0x080001`.
4. `plic_top.sv`: expose `irq_o[1]` (S-mode context output) as `s_external_irq`.
5. `soc_top.sv`: declare `m_external_irq` and `s_external_irq` separately, drive them from `irq_mode_vec[0]` and `irq_mode_vec[1]`. Replace the current single `external_irq = |irq_mode_vec` with the two-bit form. (Phase 1's `PLIC_NUM_CONTEXTS` localparam should now be 2.)
6. `csr_file.sv`: the existing M↔S routing on `mideleg[11]` (`csr_file.sv:441-450`) currently demuxes a single external_irq input into MEIP/SEIP. Extend it to take the true S-side input (`s_external_irq`) directly into SEIP rather than demuxing by mideleg.
7. Wire `s_external_irq` into the core through `rv64imac_top.sv` (it currently only takes `external_irq` via `.*`).

- **Smoke test:** write a non-zero priority/threshold/enable for the S-mode context, raise an interrupt source, claim from S-mode, verify SEIP toggles. Custom asm test or a dedicated unit-test bench.
- **Regression:** all 7 should still PASS — riscv-dv tests don't exercise PLIC contexts; M-mode path is unchanged structurally, just newly array-indexed.

### Step 4 — Optional cleanup before kernel boot

- `src/tb/tb_mig_top.sv`: drop the now-obsolete `ROB16_MEM` instance-specific trace (PC `0x800056d4` was the one-off; future deadlocks will be different). Keep the generic `ROB_FULL_STUCK` / `LSU_FULL` / `MEM_STAGE` / `LOST_OP` prints — they're useful diagnostic infra, gated by the existing `stall_cycles>100 && cycle_count>=stall_print_next` (~1 print per 1000 cycles).
- Optionally guard the new prints behind a separate `+define+ROB_DEADLOCK_DBG` instead of `SIM_DEBUG` so casual SIM_DEBUG runs are quieter.

### Step 5 — OpenSBI + Linux boot attempt

With the mtime cadence (Phase 1), PLIC wired (Phase 1), ACLINT layout (Step 2), and S-mode PLIC context (Step 3) all in place:

- Build OpenSBI fw_jump for the SoC's memory map (DRAM @ `0x80000000`, UART @ existing wb_intercon offset).
- Build a minimal kernel + initramfs (Yocto) targeting RV64IMAC + Sv39 + ACLINT.
- Boot through the DDR2/UART path. Watch `tracer` output and the existing UART for kernel printk.

Likely first issues to expect (start a debug-history section as you hit them):
- DTS mismatch with the fixed-up CLINT/PLIC layouts.
- TLB / Sv39 corner cases the riscv-dv `mmu_stress` test doesn't cover (e.g., A/D bit handling under hardware update if Linux probes `menvcfg.HADE`).
- OpenSBI ecall handling at PC offsets the existing `riscv_ebreak_test` doesn't reach.

### What NOT to do

- Do NOT add Sv48 or sv57 to the SATP WARL legal set without first extending HPTW/TLB/vm64check/params (see "Removed from plan: Issue 4" above) — clamping to Sv39 is correct for now.
- Do NOT revert the `load_unit.sv` CAM + `last_pop_*` duplicate scheme back to a stateful `last_enq_rob_id` register (see Common Issues #13 and "Debug History: load_unit duplicate tracking across ROB wrap-around").
- Do NOT enable ASID-selective TLB flush yet (Issue 7 deferred — current broad flush is functionally safe).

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

13. **load_unit duplicate detection** (`src/soc/core/lsu/load_unit.sv`): uses a CAM scan over `ld_q[*].valid && ld_q[*].rob_id == ld_rob_id_i` PLUS a 1-cycle `last_pop_*` shadow latch. Do NOT replace this with a stateful `last_enq_rob_id` register — that scheme suppresses fresh loads after ROB wrap-around when the same numeric `rob_id` recurs. Do NOT clear `last_pop_valid` on `!ld_valid_i` alone without also keeping the CAM check (during AMO execution `ld_valid_i=0` because of the `& ~amo_active` gate, and a too-aggressive clear lets the AMO re-enqueue itself the cycle after pop and infinite-loop the AMO FSM). See "Debug History: load_unit duplicate tracking across ROB wrap-around" above.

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
