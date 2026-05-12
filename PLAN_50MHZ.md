# 50 MHz Timing Closure Plan — Next Session

**Goal:** post-route WNS ≥ 0 ns at 50 MHz on Nexys A7-100T (XC7A100T-CSG324-1).

**Starting state (this session's baseline):**
- Plan A applied (LSU→HPTW pipeline cut + DMMU bypass mux). Commit `5e22e03`.
- Verilator 70/70 PASS @ ITER=10.
- Post-route WNS = **−14.541 ns** @ 50 MHz (vs pre-cut −18.579 ns).
- Achievable Fmax ≈ 29 MHz.

**Two failed attempts in the prior session — do NOT repeat as-is:**
1. **Plan C v1** (register MEM-stage flush signals at ROB boundary alone): broke `riscv_ebreak_test` — delayed exception lets wrong-path instructions advance one more pipeline stage with side effects.
2. **Cut B1 v1** (drop the DMMU bypass mux from Plan A): broke `riscv_amo_test` (30/70 PASS) — the +1 cycle on DMMU/cache breaks LR/SC reservation + AMO load/store sequencing in a single-MEM-stage pipeline.

Both failures share a root cause: this core's MEM stage is **monolithic** (TLB + PMP + cache request in one cycle), and the LSU's AMO/forwarding FSMs assume single-cycle MEM-stage timing. To safely register signals between TLB and cache, the LSU FSMs must be aware of the new latency.

---

## RTL re-analysis (2026-05-12) — the critical path is a closed loop, not a forward chain

A re-read of `timing_worst_setup_routed_50mhz.rpt` plus `hptw.sv`, `mmu.sv`, `pmpchecker.sv`, and `data_path.sv` produced a sharper diagnosis. **The critical path is not a forward "LSU → cache" chain — it is a closed loop entirely contained within the HPTW/DMMU/PMP cluster.**

### The loop (data_path.sv:1466 + 1500, hptw.sv:116-118 + 150 + 280-312)

```
hptw/WalkerStateReg (driving hptw_muxed_addr_raw → IHAdrM)
   ↓
data_path: hptw_muxed_addr → dmmu.VAdr
   ↓
dmmu/tlb → TLBPAdr (the translated PA)
   ↓
dmmu → mmu.PhysicalAddress → pmpchecker.PhysicalAddress
   ↓
csr_file PMP CARRY4 chain (6 cascaded stages, pmpadrdec) → pmpchecker Match/FirstMatch
   ↓
pmpchecker.PMPStoreAmoAccessFaultM (via tlb.tlb.tlbcam[20]/pagetypeflop)
   ↓
mmu.StoreAmoAccessFaultM → data_path.sv:1500 → LSUStoreAmoAccessFaultM
   ↓
hptw input port → LSUAccessFaultM (hptw.sv:114)
   ↓
HPTWFaultM (hptw.sv:116)
   ↓
NextWalkerState case statement (hptw.sv:280-312) — every L*_RD/L*_ADR state branches on HPTWFaultM
   ↓
PRegEn = HPTWRW[1] & ~DCacheBusStallM | UpdatePTE | (NextWalkerState == IDLE)  (hptw.sv:150)
   ↓
PTEReg/CE  ← DESTINATION
```

The path's source register (`load_unit/head_ptr_reg[1]_rep`) is on the LSU stall-decision feeder for `hptw_vaddr_stable` (data_path.sv:1385-1391), which is what HPTW's WalkerState drives the address mux through. So the source is on the **input** to HPTW's WalkerStateReg cone; the destination is on the **output** of that cone via the PMP feedback. Vivado's retiming picked the worst path through this loop.

### Why MEM2 (as previously planned) doesn't cut it

The prior plan inserts MEM2 between DMMU outputs and the cache. But the destination is `hptw/PTEReg/CE` — **inside HPTW, not at the cache**. A register on the forward path (DMMU → cache) does not break a loop whose source and sink are both inside HPTW. After MEM2, the same path (HPTW state → TLB → PMP → HPTW NextState → PTEReg/CE) is still combinational.

### Where HPTW already does the right thing

`hptw.sv:124-131` registers the *output* faults (`HPTWAccesFaultReg`) with the comment **"Improve timing by taking HPTW faults off critical path because these are multicycle operations anyway."** The architects expect HPTW faults to be off the critical path because walks are multi-cycle. The *input* side (`LSULoadAccessFaultM` / `LSUStoreAmoAccessFaultM` going into the NextWalkerState computation) is the missing complement of that same trick.

### Path segment budget (routed, 50 MHz target, post-Plan-A)

| Segment | Range (ns) | Length | Description |
|---|---|---|---|
| 1 | 5.73–12.39 | 6.65 | head_ptr → lsu_controller stall (forwarding decision) |
| 2 | 12.39–13.88 | 1.49 | lsu_controller → HPTW input |
| 3 | 13.88–16.49 | 2.61 | HPTW WalkerStateReg cone → TLB CAM input |
| 4 | 16.49–25.05 | 8.56 | **TLB CAM+RAM compare** (camlines/ramlines bouncing) |
| 5 | 25.05–28.89 | 3.84 | TLB output → csr_file PMP **CARRY4 cascade** (6 stages) |
| 6 | 28.89–34.02 | 5.13 | pmpchecker Match/FirstMatch logic |
| 7 | 34.02–34.62 | 0.60 | pmpchecker → tlbcam PMPStoreAmoAccessFaultM |
| 8 | 34.62–39.31 | 4.69 | back into HPTW → NextWalkerState → PRegEn → PTEReg/CE |

Total 34.0 ns / 40 LUTs / 84% routing. Loop closes at segment 8.

A single back-edge cut breaks 5+5 + 2+8+8+4+5 (front-half) — still ~32 ns on the front side. Single cut is not enough. **Two cuts are required**: one to break the back-edge (segments 7→8), one to break the front side (somewhere between segments 3–5).

---

## Critical path to break (post-Plan-A, 40 LUTs / 34 ns / 81% routing)

```
load_unit/head_ptr_reg[1]_rep/Q    (fanout 108, replicated)
  → ld_funct3_o[0] / head_ld_bsel[6]
  → core_mem_write_q_i_8 → core_mem_write_q_i_5
  → st_fwd_hit
  → core_mem_write_q_i_3
  → lsu_controller/store_in_progress_reg_0
  → lsu_controller/q[19]_i_4__1 → q[19]_i_3__2
  → hptw_vaddr_stable_reg[0]                 [crosses LSU→HPTW boundary]
  → hptw/WalkerStateReg/comm_q_reg[1][addr][63][29]
  → hptw/WalkerStateReg/q[33]_i_1__1 → q[13]_i_24__0
  → CARRY4 q_reg[13]_i_13__0
  → dmmu/tlb/tlbram[13]/pteflop          [TLB CAM/RAM compare ~5 LUTs]
  → dmmu/tlb/tlbcam[13]/pagetypeflop
  → dmmu/tlb/tlbram[10]/pteflop/Matches[2]
  → dmmu/tlb/tlbram[22..1]/pteflop/PTEAccessBits
  → tlbram[22]/pteflop/TLBPAdr[15]
  → csr_file/satp_reg_reg[63]_48         [csr_file PMP CARRY4 chain ~6 stages]
  → CARRY4 q_reg[3]_i_1677/CO[3]
  → CARRY4 q_reg[3]_i_1532/CO[3]
  → CARRY4 q_reg[3]_i_1301/CO[3]
  → CARRY4 q_reg[3]_i_891/CO[3]
  → CARRY4 q_reg[3]_i_466/CO[3]
  → CARRY4 q_reg[3]_i_204/CO[2]
  → pmp.pmpadrdecs[2]/PAltPMPAdr
  → pmp.pmpchecker/Match[2]
  → pmpchecker/q[3]_i_67 → FirstMatch[8]
  → pmpchecker/q[3]_i_45 → q[3]_i_42 → q[3]_i_21 → q[3]_i_9
  → tlb/tlbcam[20]/pagetypeflop/PMPStoreAmoAccessFaultM
  → hptw/WalkerStateReg/satp_reg_reg[63]_4
  → hptw/WalkerStateReg/q[3]_i_2__2 → q[3]_i_6__2 → q[0]_i_3__2 → q[0]_i_2__2
  → q[63]_i_3/O → q[63]_i_1/O
  → hptw/PTEReg/E[0]                         [PRegEn — the CE input]
  → hptw/PTEReg/q_reg[28]/CE                 [DESTINATION]
```

The path's three big segments:
- **Front (~12 LUTs):** head_ptr → forwarding compare → lsu_controller → LSU→HPTW boundary
- **Middle (~16 LUTs):** HPTW WalkerStateReg cone → DMMU TLB CAM/RAM compare → PMP CARRY4 chain → pmpchecker Match/FirstMatch
- **Back (~12 LUTs):** PMP fault → HPTW WalkerStateReg NextWalkerState → PTEReg CE

84% of delay is routing — the path crosses 5 module boundaries (lsu → hptw → dmmu/tlb → csr_file → pmpchecker → hptw → PTEReg). Single registered cut anywhere on this chain has high leverage.

---

## Amended plan: cut the loop, not the forward path

Two coordinated cuts, in priority order. Implement and verify Cut D-1 first — it is the smaller, lower-risk change and addresses the loop closure directly. Then assess whether Cut D-2 is still needed.

### Cut D-1 (PRIMARY): register the PMP-fault back-edge at HPTW input

Add a 2-bit `flopr` inside `hptw.sv` for `LSULoadAccessFaultM` and `LSUStoreAmoAccessFaultM`. Replace the combinational use in `LSUAccessFaultM` (hptw.sv:114) with the registered versions. This mirrors the existing `HPTWAccesFaultReg` pattern (hptw.sv:124-131) — same justification, applied to the input side.

**Effect**:
- Breaks the loop at segments 7→8. Back half of the path collapses to ~5 ns (flop Q → NextWalkerState → PRegEn → PTEReg/CE) ≪ 20 ns.
- Front half of the path (head_ptr → ... → pmpchecker output, fed to the new flop's D-input) is ~29 ns — **still too long**. So Cut D-1 alone gains ~5 ns of WNS (closes from −14.5 to ~−9.5 ns), not closure.

**Correctness**:
- HPTW walks are inherently multi-cycle (each `L*_RD` state polls `DCacheBusStallM`). A 1-cycle delay in detecting an LSU-side access fault during a walk extends the walk by 1 cycle and updates `NextWalkerState` to `FAULT` one cycle later. The architects already accepted this tradeoff for the output fault path.
- `riscv_mmu_stress_test` is the canary — must remain 10/10.
- `IDLE → InitialWalkerState` transition (hptw.sv:281) does NOT branch on HPTWFaultM, so walk *start* is unaffected.

**Files**:
- `src/soc/core/mmu/hptw.sv` only. ~6 lines added (one flopr instance + signal renames).

**Build time**: trivial.

### Cut D-2 (SECONDARY): register TLB output going into PMP CARRY4

If Cut D-1 alone doesn't close, add a second register at the TLB→PMP boundary inside `dmmu/mmu`. Register `PhysicalAddress` (or equivalently `TLBPAdr`) before it enters `pmpchecker`. This puts PMP in its own cycle.

**Effect**:
- Front half splits: head_ptr → lsu_controller → HPTW state → TLB → PA register (~25 ns of segments 1-4 + part of 5) gets cut at the TLB output. New front half: segments 1-4 = ~17 ns. New back half: PA reg Q → PMP CARRY4 → pmpchecker → D of HPTW-fault flop (D-1) = ~9 ns.
- Combined with Cut D-1: longest path ≤ ~17 ns. Closes 50 MHz with margin.

**Correctness — this is the dangerous cut**:
- PMP check now lags physical address by 1 cycle. Cache request must also lag by 1 cycle, OR cache request must use the unregistered PA while exception/HPTW use the registered (1-cycle-later) PMP fault.
- The simpler-and-safer formulation: register PA → PMP fault becomes a registered signal → cache fires combinationally on the unregistered PA. **A bad address that should trap will fire one cycle on the cache before the PMP fault flushes it.** For read-only cached memory this is harmless (the load gets squashed). For uncached MMIO writes this could cause an erroneous write. So the UC FSM must gate uncached-write issue on the registered PMP fault, not the combinational one.
- For HPTW input: D-2 feeds into Cut D-1's flop D-input. Walker sees PMP fault 2 cycles late instead of 1. Still acceptable (walks are multi-cycle).

**Files**:
- `src/soc/core/mmu/mmu.sv`: register `PhysicalAddress` going into pmpchecker, or alternately split mmu into mmu_tlb (combinational TLB) and mmu_pmp (registered PMP check).
- `src/soc/core/data_path.sv`: UC FSM gating tweak — `uc_done_q` set on combinational `is_dcacheable && core_mem_write` but `uc_busy_rob_id_q` clear on registered fault check.

**Build time**: more complex. Allow 1-2 hours of debug.

### Parallel cheap measure: reduce PMP_ENTRIES from 16 to 8

The CARRY4 cascade in csr_file (`q_reg[3]_i_1677 / 1532 / 1301 / 891 / 466 / 204` — 6 cascaded CARRY4 stages, segment 5) is sized by `PMP_ENTRIES`. Halving the entries roughly halves the cascade depth (3 stages instead of 6). Saves ~1–2 ns on segment 5 and reduces fanout on pmp inputs.

**Files**: `src/config/config.vh`, `src/soc/core/csr_file.sv` (array bounds — same edit pattern as the previous 64→16 reduction). The remaining `[15:0]` hardcoded arrays in csr_file.sv would now need `[7:0]`.

**Software ABI**: PMP register space stays as-is from CSR-read perspective (high indices read 0). Standard Linux/OpenSBI configs use ≤8 PMP regions.

**Build time**: 30–60 min for careful array re-parameterization. Independent of D-1/D-2 — can be done first, in parallel, or skipped.

### Orthogonal measure: floorplan pblock

84% of the 34 ns path is routing. The 5 module boundaries crossed (lsu → mmu/hptw → mmu/tlb → csr_file → pmpchecker → tlb camline → hptw) are placed far apart. A `pblock` constraint forcing `lsu_inst/load_unit_inst`, `lsu_inst/lsu_controller_inst`, `hptw`, `dmmu`, `csr_file_inst` into one rectangular region near `SLICE_X60Y130:X75Y180` (current rough span of the path) could recover 3–5 ns of routing delay with zero RTL change.

**Files**: `src/synth/nexys_a7_100t.xdc` add `create_pblock` + `resize_pblock` + `add_cells_to_pblock`.

**Risk**: over-constraining placement can hurt other paths. Apply *after* D-1/D-2 to mop up residual WNS, not as primary measure.

### Why this is better than the previous MEM2 plan

The previous MEM2 plan registered the cache-request side. That side is **not on the critical path** — the critical path is a loop closing at PTEReg/CE inside HPTW. Registering the cache request leaves the entire HPTW→TLB→PMP→HPTW loop combinational. The plan would have lit up ~150 lines of data_path.sv edits, broken AMO again, and not moved WNS. Cut D-1 is 6 lines in one file and directly addresses the loop closure.

### Fallback: keep MEM2 as Cut D-3 (only if D-1+D-2+PMP=8 still negative)

The original MEM2 design (decouple cache request from TLB output) remains useful as a third cut if the front-half segment 1 (load_unit head_ptr → lsu_controller forwarding decision, 6.65 ns) becomes the new bottleneck after D-1/D-2 land. At that point the path will be entirely different — re-read the post-D2 timing report before designing D-3.

### Expected timing gains (grounded in the segment budget)

**After Cut D-1 alone:**
- Back-edge collapses to ~5 ns. Front side: segments 1-7 = ~28-29 ns. WNS goes from −14.5 to ~−9 ns. **Not closed.**

**After Cut D-1 + PMP_ENTRIES=8:**
- Segment 5 (PMP CARRY4 cascade) shrinks from 3.84 ns to ~2 ns. Segment 6 (pmpchecker) also shrinks slightly (smaller Match/FirstMatch). Save ~2-3 ns total.
- WNS estimate: ~−7 ns. Still not closed.

**After Cut D-1 + Cut D-2 + PMP_ENTRIES=8:**
- Cut D-2 splits the front side at TLB output. Worst remaining path: head_ptr → lsu_controller → HPTW state → TLB → PA reg D = segments 1-4 ≈ 17 ns.
- Combined with pblock floorplan recovering ~3 ns of routing on segment 4 (the 8.6 ns TLB compare with 6 ns of routing): ~14 ns worst path.
- WNS estimate: **+3 to +6 ns** — closed with margin.

These estimates assume linear routing scaling, which is optimistic. Realistic floor: **WNS = −2 to +3 ns** after all three measures. Be prepared to iterate.

### Performance impact

- **Cut D-1 (back-edge register)**: +1 cycle on HPTW *fault detection*. Walks are already multi-cycle (each L*_RD polls cache); 1 extra cycle on a faulting walk is ~1% of typical walk time. **Negligible CPI impact.**
- **Cut D-2 (PMP register)**: +1 cycle on PMP fault detection on the common load/store path. Memory ops that take an access fault now incur +1 cycle to the trap. Successful loads/stores are unaffected (cache fires combinationally; PMP fault arrives 1 cycle later as a "drop-the-result" signal). **CPI hit < 1%** since access faults are exceptional.
- **PMP_ENTRIES=8**: zero CPI impact. Software-visible reduction in PMP region count.
- **Net overall CPI hit: < 2%** — far better than the previous MEM2 plan's +25-30%.

### Files touched (concrete, in priority order)

1. `src/soc/core/mmu/hptw.sv` — Cut D-1, ~6 lines
2. `src/config/config.vh` — `PMP_ENTRIES = 8`, 1 line
3. `src/soc/core/csr_file.sv` — re-parameterize remaining `[15:0]` arrays to `[7:0]`, ~10-20 lines
4. `src/soc/core/mmu/mmu.sv` — Cut D-2, register `PhysicalAddress` going into pmpchecker, ~10 lines
5. `src/soc/core/data_path.sv` — UC FSM gating tweak for Cut D-2 (only the uncached-write path), ~10 lines
6. `src/synth/nexys_a7_100t.xdc` — optional pblock, ~5 lines

**Compare with prior MEM2 plan: ~150+ lines in data_path.sv, 30 lines in lsu_controller.sv, AMO FSM rework, full ROB completion-path rewiring.**

---

## Implementation order — RTL/verify pairs on Verilator

**All verification uses Verilator.** It builds in ~20s, runs 3 orders of magnitude faster than VCS-on-MIG, and is the canonical correctness check per CLAUDE.md. VCS is reserved for the final HW smoke test only.

**Worktree** — Plan A's `imac_main` is the verified baseline:
```
git worktree add ../Concordia-2-50mhz -b 50mhz_cuts imac_main
cd ../Concordia-2-50mhz
```

**Standard targeted-verify command** (used in every verify phase):
```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=<N> TEST_LIST="<tests>" OUT_DIR=$(pwd)/out_<phase_tag>
```

**Standard impl command** (used in every impl phase):
```bash
cd src && bash run_synth_then_impl_50mhz.tcl
# Parse: vivado_synth_output_a7100t/timing_summary_routed_50mhz.rpt → WNS
```

**Gate between phases**: every verify phase has a STOP criterion. If a canary fails, debug before proceeding. Every impl phase has a WNS-direction check. If WNS regresses by more than 1 ns vs prior phase, rollback the latest RTL change and rethink before continuing.

---

### Phase 0 — BASELINE sanity (Verilator full, no RTL change)

**Purpose**: prove the baseline is at 70/70 before touching anything. CLAUDE.md says it is, but a fresh run is the only contract.

```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_baseline
```

**STOP criterion**: must be 70/70 PASS. If not, do not proceed — investigate the baseline regression first.

**Time**: ~35 min.

---

### Phase 0.5 — STA false-path probe (optional diagnostic, no RTL change)

**Purpose**: confirm the back-edge diagnosis before sinking 100 min into an impl run. Pure STA on the existing routed dcp.

```tcl
# In Vivado, open soc_top_synth_wrapper_synth.dcp
read_xdc src/synth/nexys_a7_100t.xdc
create_generated_clock -name clk_pll_i -multiply_by 2 -divide_by 13 -source [get_pins ...] ...
opt_design -directive RuntimeOptimized
set_false_path -through [get_pins -hier -filter {NAME =~ *pmpchecker/PMPStoreAmoAccessFaultM}]
set_false_path -through [get_pins -hier -filter {NAME =~ *pmpchecker/PMPLoadAccessFaultM}]
place_design
route_design
report_timing_summary -file /tmp/false_path_50mhz.rpt
```

**Interpretation**:
- WNS ≥ 0 with false_path: D-1 alone may close. Skip D-2.
- WNS −1 to −5 ns: D-1 + PMP=8 may close.
- WNS −5 to −10 ns: D-1 + D-2 + PMP=8 needed.
- WNS still < −10 ns: diagnosis wrong — re-read the path. Do not proceed with the cuts as planned.

**Time**: ~30 min.

---

### Phase 1 — RTL: Cut D-1 (register HPTW fault inputs)

**File**: `src/soc/core/mmu/hptw.sv` only.

**Edit** (≈6 lines):
1. After hptw.sv:113, add signal declarations: `logic LSULoadAccessFaultM_q, LSUStoreAmoAccessFaultM_q;`
2. Add a `flopr #(2)` instance registering `{LSULoadAccessFaultM, LSUStoreAmoAccessFaultM}` → `{LSULoadAccessFaultM_q, LSUStoreAmoAccessFaultM_q}`, with the same `reset` as nearby flops.
3. Modify line 114: `assign LSUAccessFaultM = LSULoadAccessFaultM_q | LSUStoreAmoAccessFaultM_q;`
4. Keep `HPTWAccesFaultReg` (line 124-127) **unchanged** — that's the output-side register, still needed for the trap-out path.

**Commit checkpoint**: `git commit -m "fpga_test: Cut D-1 — register HPTW fault inputs"`

---

### Phase 2 — VERIFY: Cut D-1 targeted (MMU + exception focus)

**What changed**: HPTW walker FSM fault-detection timing. The walker now sees access faults 1 cycle later. Walks remain functionally correct (multi-cycle anyway).

**Targeted tests** (touches walker fault propagation):
| Test | Why | ITER |
|---|---|---|
| `riscv_mmu_stress_test` | Canonical walker stress — heaviest TLB-miss/walk coverage | 10 |
| `riscv_ebreak_test` | Exception delivery; access-fault path | 10 |
| `riscv_amo_test` | AMOs can trigger walks; AMO + page-fault interaction | 5 |

**Command**:
```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=10 \
  TEST_LIST="riscv_mmu_stress_test riscv_ebreak_test" \
  OUT_DIR=$(pwd)/out_d1_verify
make all VERILATOR=1 ITER=5 TEST_LIST="riscv_amo_test" \
  OUT_DIR=$(pwd)/out_d1_amo
```

**STOP criterion**:
- MMU stress: 10/10 PASS
- Ebreak: 10/10 PASS
- AMO: 5/5 PASS

**On failure**: `riscv_mmu_stress_test` failure means walker fault timing broken. Look at trace — is the walk completing one cycle late vs Spike on a fault? If so, that's expected; tune ROB/exception handshake to absorb. If it's diverging on a non-fault walk, the flopr placement is wrong.

**Time**: ~10 min build + 8-12 min sim = ~20 min.

---

### Phase 3 — IMPL: Cut D-1 timing check

```bash
cd src && bash run_synth_then_impl_50mhz.tcl
```

**Read**: `vivado_synth_output_a7100t/timing_summary_routed_50mhz.rpt`.

**Expected**: WNS ~−7 to −9 ns (improvement of ~5-7 ns over the −14.5 ns baseline).

**Decision gate**:
- WNS ≥ 0: 🎉 skip to Phase 10 (HW verify). Don't risk D-2.
- WNS −1 to −3 ns: try Phase 4 (PMP=8) alone; may close without D-2.
- WNS worse than −5 ns: proceed to Phase 4 + Phase 7.
- WNS regressed (worse than −14.5 ns baseline): rollback D-1, re-investigate.

**Time**: ~100 min.

**Commit checkpoint**: tag `git tag d1-impl` for rollback reference.

---

### Phase 4 — RTL: PMP_ENTRIES 16 → 8

**Files**:
1. `src/config/config.vh`: `PMP_ENTRIES = 8` (was 16, was 64 originally).
2. `src/soc/core/csr_file.sv`: find remaining `[15:0]` arrays for PMP, change to `[7:0]`. Loop bounds: `<16 → <8`, `<15 → <7`. Use commit `5e22e03` as the reference pattern for the prior 64→16 edit — same operation, smaller.

**Commit checkpoint**: `git commit -m "fpga_test: PMP_ENTRIES 16→8 to halve CARRY4 cascade"`

---

### Phase 5 — VERIFY: PMP=8 targeted (PMP + boot)

**What changed**: PMP region count + csr_file array dimensions. Touches every memory access's PMP check, but not its functional semantics for memory in legal PMP regions.

**Targeted tests** (PMP check exercised by every memory access; PMP region count visible only at CSR-read level):
| Test | Why | ITER |
|---|---|---|
| `riscv_arithmetic_basic_test` | Basic memory access through PMP | 10 |
| `riscv_mmu_stress_test` | Page table walks go through PMP | 10 |
| `riscv_ebreak_test` | Exception path including access-fault | 10 |
| `riscv_amo_test` | AMO with PMP | 5 |

**Command**:
```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=10 \
  TEST_LIST="riscv_arithmetic_basic_test riscv_mmu_stress_test riscv_ebreak_test" \
  OUT_DIR=$(pwd)/out_pmp8_verify
make all VERILATOR=1 ITER=5 TEST_LIST="riscv_amo_test" \
  OUT_DIR=$(pwd)/out_pmp8_amo
```

**STOP criterion**: all 4 tests at stated iter count must be 10/10 (or 5/5 for AMO).

**On failure**: most likely an array-bound mismatch in csr_file. Verilator should catch most as compile errors; runtime fails point to a stale `<16` loop or unhandled high-index PMP read returning X instead of 0.

**Time**: ~25 min.

---

### Phase 6 — IMPL: PMP=8 timing check

```bash
cd src && bash run_synth_then_impl_50mhz.tcl
```

**Expected**: WNS improves by ~1-2 ns over the D-1 baseline (segment 5 CARRY4 cascade halves from 6 to 3 stages).

**Decision gate**:
- WNS ≥ 0: 🎉 skip to Phase 10.
- WNS −1 to −3 ns: try Phase 9 (pblock) before D-2 — placement-only fix is safer.
- WNS still worse than −3 ns: proceed to Phase 7 (D-2).

**Time**: ~100 min.

**Commit checkpoint**: tag `git tag pmp8-impl`.

---

### Phase 7 — RTL: Cut D-2 (register PA into PMP)

**Files**:
1. `src/soc/core/mmu/mmu.sv`:
   - Declare `logic [P.PA_BITS-1:0] PhysicalAddress_q;`
   - Insert `flopr #(P.PA_BITS) PhysicalAddrReg(.clk, .reset, .d(PhysicalAddress), .q(PhysicalAddress_q));`
   - Change `pmpchecker` instantiation to use `.PhysicalAddress(PhysicalAddress_q)`.
   - The pmachecker stays on combinational `PhysicalAddress` (it's not on the critical path).

2. `src/soc/core/data_path.sv` UC FSM:
   - Cached path: unchanged. Cache fires on combinational PA. PMP fault arrives 1 cycle later — if a fault hits, the load result is squashed at WB via the registered fault flowing into exception_mem.
   - Uncached MMIO write path: the bug-vector. Add a 1-cycle delay flop `pmp_fault_q` on the registered PMP fault output. Gate `uc_done_q` set on `~pmp_fault_q` so a faulting MMIO write never reaches the bus.

**This is the dangerous cut.** Get the UC FSM gating right; AMOs to MMIO are the canary.

**Commit checkpoint**: `git commit -m "fpga_test: Cut D-2 — register PA going into pmpchecker"`

---

### Phase 8 — VERIFY: Cut D-2 (broad — touches exception, AMO, UC FSM)

**What changed**: PMP check is 1 cycle later; UC FSM gating now uses registered PMP fault. Cached loads/stores unaffected. Uncached MMIO writes potentially affected. AMOs to MMIO highest risk. Exception timing on access-fault changes by 1 cycle.

**Targeted tests** (intersection of every risk category):
| Test | Why | ITER |
|---|---|---|
| `riscv_amo_test` | **Highest-risk canary** — AMO + PMP race on MMIO | 10 |
| `riscv_mmu_stress_test` | TLB walks now feed registered PMP into HPTW | 10 |
| `riscv_ebreak_test` | Access-fault path delayed by 1 cycle | 10 |
| `riscv_loop_test` | Mixed cached/uncached + load-use forwarding | 10 |
| `riscv_arithmetic_basic_test` | Sanity on basic memory ops | 5 |
| `riscv_jump_stress_test` | Sanity on control flow | 5 |
| `riscv_rand_jump_test` | Sanity on rare-path jumps | 5 |

**Command**:
```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=10 \
  TEST_LIST="riscv_amo_test riscv_mmu_stress_test riscv_ebreak_test riscv_loop_test" \
  OUT_DIR=$(pwd)/out_d2_critical
make all VERILATOR=1 ITER=5 \
  TEST_LIST="riscv_arithmetic_basic_test riscv_jump_stress_test riscv_rand_jump_test" \
  OUT_DIR=$(pwd)/out_d2_sanity
```

**STOP criterion**:
- All critical tests 10/10 PASS.
- All sanity tests 5/5 PASS.
- Effectively a full 70/70 across the two runs.

**On failure**:
- AMO fails: registered PA/unregistered cache race. Add a 1-cycle stall on AMO_LOAD/AMO_STORE_WRITE entry in `lsu_controller.sv` AMO FSM, OR force AMO to use the registered PA (1 extra cycle on AMO only, no impact on common loads/stores).
- MMU stress fails: HPTW now seeing fault 2 cycles late (PMP→D-1 flopr). Likely fine but check that walks complete; if not, may need to remove D-1 and rely on D-2 alone (back-edge from PMP-reg-out goes directly into HPTW without the second flop).
- Ebreak fails: exception_mem timing changed; check that `atomic_unit_stall` covers the new delay.

**Time**: ~40 min total.

---

### Phase 9 — IMPL: Cut D-2 timing check

```bash
cd src && bash run_synth_then_impl_50mhz.tcl
```

**Expected**: WNS −2 to +3 ns.

**Decision gate**:
- WNS ≥ 0: 🎉 proceed to Phase 10.
- WNS −1 to −2 ns: try Phase 11 (pblock floorplan).
- WNS still worse than −3 ns: re-examine the new critical path. The cuts may have shifted the bottleneck somewhere unexpected. Re-read the routed timing report from scratch.

**Time**: ~100 min.

**Commit checkpoint**: tag `git tag d2-impl`.

---

### Phase 10 — Full regression sanity (Verilator 70/70)

**Purpose**: confirm no quiet regression across the full test list before HW.

```bash
cd src && make -f verilator.mk build_verilator_sim
cd ../riscv-dv && make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_final
```

**STOP criterion**: 70/70 PASS at ITER=10.

**Time**: ~35 min.

---

### Phase 11 — OPTIONAL: pblock floorplan (no RTL change)

**Only run if Phase 9 left WNS at −1 to −2 ns.**

1. From the routed timing report, identify the SLICE range spanning the path (current rough span: `SLICE_X48Y174` through `SLICE_X75Y127`).
2. Edit `src/synth/nexys_a7_100t.xdc`:
   ```tcl
   create_pblock pb_mmu_lsu
   resize_pblock pb_mmu_lsu -add {SLICE_X55Y100:X80Y200}
   add_cells_to_pblock pb_mmu_lsu [get_cells -hier {
     *lsu_inst/load_unit_inst *lsu_inst/lsu_controller_inst
     *hptw *dmmu *csr_file_inst/dmmu
   }] -clear_locs
   ```
3. Re-run impl. **Skip Verilator** — pblock is placement-only, RTL is unchanged.

**Time**: ~100 min.

**Risk**: over-constraining placement can hurt unrelated paths. If WNS regresses (even on a different path), rollback.

---

### Phase 12 — HW verify (VCS smoke + bitstream)

**Only the final stage uses VCS** — for the on-board boot smoke test against real MIG. Verilator does not exercise MIG.

```bash
cd src && make simv   # build VCS sim with real MIG
make run_simv         # boot smoke
# generate bitstream
cd vivado_synth_output_a7100t && # write_bitstream from final routed dcp
# program board (out of scope here)
```

**STOP criterion**: OpenSBI fw_jump prologue executes correctly on board.

**Time**: ~30 min sim + bitstream + program.

---

### Rollback playbook

Each commit checkpoint is independently revertable. If WNS regresses or a verify phase fails after a cut, the recovery is `git reset --hard <prev_checkpoint>` then rethink:

- Failure at Phase 2 (D-1 verify) → revert to baseline → re-read hptw.sv:124 pattern, fix flopr wiring.
- Failure at Phase 5 (PMP=8 verify) → revert PMP=8 → check csr_file.sv for residual `<16` loops.
- Failure at Phase 8 (D-2 verify) → revert D-2 → ship D-1 + PMP=8 only and accept residual WNS, then floorplan.
- Phase 9 impl regression → revert D-2 → as above.

---

## What NOT to do (lessons from prior failed attempts + RTL re-read)

1. **DO NOT drop the DMMU bypass mux without also adding MEM2 stage + AMO FSM update.** The bare-bypass-drop broke AMOs (30/70 PASS).

2. **DO NOT register `exception_mem` for ROB without also adding `flush_event_now` to `atomic_unit_stall`.** Plan C v1 broke ebreak (0/10 PASS) because wrong-path instructions advanced during the trap-delay cycle.

3. **DO NOT change `PMP_ENTRIES` without coordinating `csr_file.sv` outputs.** `csr_file` has hardcoded `[15:0]` for PMP arrays; `data_path` declares `[PMP_ENTRIES-1:0]`. Mismatch causes Verilog dimension errors.

4. **DO NOT register `atomic_unit_stall` directly.** Registering it makes stall arrive 1 cycle late → wrong-path advancement.

5. **DO NOT touch the existing Plan A registers (`core_mem_read_q`, `core_mem_write_q`, `mem_addr_mem_virt_q`) or the bypass mux.** Plan A is the verified baseline; the new cuts build on top of it.

6. **DO NOT register signals going to `pipeline_controller`'s clear set (`if_id_reg_clr`/`id_exe_reg_clr`/`exe_mem_reg_clr`/`mem_wb_reg_clr`).** These must propagate combinationally for the pipeline to flush in the cycle the redirect/trap fires.

7. **DO NOT register HPTW *output* faults a second time.** `hptw.sv:124-131` already does this (`HPTWAccesFaultReg`). The output path is fine. The new D-1 cut targets the *input* fault side (`LSULoadAccessFaultM`/`LSUStoreAmoAccessFaultM`) — the OUT register stays as-is.

8. **DO NOT register `PTE` (hptw.sv:152 `PTEReg`).** It's already a register. The new D-1 cut adds a register on the path that *enables* PTEReg, not on PTEReg itself.

9. **DO NOT remove the back-edge cut after Cut D-2 lands thinking D-2 obsoletes it.** D-2 registers PA going into PMP; the fault still flows back into HPTW combinationally without D-1. Both cuts are required to break the loop.

10. **DO NOT chase the previous "MEM2 between DMMU and cache" architecture.** RTL re-analysis on 2026-05-12 shows the critical path destination is `hptw/PTEReg/CE` — inside HPTW. A forward-path cut (DMMU outputs → cache) does not break a loop whose source and sink are both inside HPTW. Cut at the loop, not after it.

---

## Reference timing report (post-Plan-A)

Routed timing report at `src/vivado_synth_output_a7100t/timing_worst_setup_routed_50mhz.rpt`. WNS = −14.541 ns.

Read this report first when starting the next session — it shows the exact critical path to attack.

---

## Estimated session time

| Phase | Description | Time |
|---|---|---|
| 0 | Baseline 70/70 (Verilator full) | 35 min |
| 0.5 | STA false-path probe (optional but cheap) | 30 min |
| 1 | RTL: Cut D-1 | 15 min |
| 2 | VERIFY: D-1 targeted (MMU + exception + AMO) | 20 min |
| 3 | IMPL: D-1 synth+route+report | 100 min |
| 4 | RTL: PMP_ENTRIES=8 | 30-60 min |
| 5 | VERIFY: PMP=8 targeted | 25 min |
| 6 | IMPL: PMP=8 synth+route+report | 100 min |
| 7 | RTL: Cut D-2 + UC FSM gating | 60-90 min |
| 8 | VERIFY: D-2 broad (effectively 70/70 split) | 40 min |
| 9 | IMPL: D-2 synth+route+report | 100 min |
| 10 | VERIFY: full Verilator 70/70 final | 35 min |
| 11 | pblock floorplan (only if needed) | 100 min |
| 12 | HW verify (VCS smoke + bitstream) | 30 min |

**Best case** (D-1 alone closes at Phase 3): ~3.5 hours through Phase 12.
**Expected case** (D-1 + PMP=8 + D-2 needed): ~8.5 hours through Phase 12.
**Worst case** (with pblock and one rollback): ~12 hours.

Most of the time is impl (~100 min × 3 = 5 hours). All Verilator verification combined is ~3 hours of wall time, and most of that is just impl-blocked queue.

---

## Quick reference: things already done (don't redo)

Per `CLAUDE.md` and committed in `5e22e03`:

- ✅ LSU→HPTW pipeline cut (Plan A) — `core_mem_read_q`/`core_mem_write_q`/`mem_addr_mem_virt_q` registered with bypass mux
- ✅ `STORE_QUEUE_DEPTH=4`
- ✅ `PMP_ENTRIES=16` (was 64; further reduction to 8 is part of THIS plan, Phase 2)
- ✅ Synth directive `default -retiming`
- ✅ MIG IP regenerated for stock Nexys A7-100T board preset (commit `00d2090`)
- ✅ 50 MHz impl scripts refreshed: mult=1 div=2 from 100 MHz, JTAG async clock-groups, LVCMOS33
- ✅ `tb_mig_top.sv` CLKIN_PERIOD = 10000 ps (commit `cf76ead`)
- ✅ HPTW *output* faults already registered (`HPTWAccesFaultReg` in `hptw.sv:124-131`) — this is the precedent for the new D-1 cut on the *input* side

---

## Confidence after amendment

| Outcome | Probability |
|---|---|
| Cut D-1 lands cleanly, regression 70/70 | 85% |
| Cut D-1 alone closes 50 MHz | 10% |
| Cut D-1 + D-2 + PMP=8 closes 50 MHz | 55-65% |
| Full plan including pblock closes 50 MHz | 70-75% |
| Plan completes within 9 hours | 60% |
| Need to fall back to 40 MHz target (still inside MIG range) | 25-30% |

Compared to the previous MEM2 plan: ~30-40% probability with 4-6 hours, +25-30% CPI. The amended plan is more likely to close, with far less CPI cost, and a fraction of the code surface area — but with one new risk (PMP/cache race on D-2) that needs canary testing.
