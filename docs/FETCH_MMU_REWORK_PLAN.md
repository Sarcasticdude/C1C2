# Fetch-side and MMU rework plan

Concordia-2 RV64IMAC. Written against CVW (`/home/ali/Downloads/cvw-main`), BOOM v4
(`/home/ali/yocto_ACT/riscv-boom/.../v4`) and CVA6 (`/home/ali/yocto_ACT/cva6`).

## 1. Objective

Replace the accumulated per-symptom patches on the fetch-fault and MMU-privilege paths with
three structural invariants that all three reference cores hold. Success = the patch flags below
can be deleted, not merely turned off.

## 2. The three invariants

| # | Invariant | CVW | BOOM v4 | CVA6 |
|---|---|---|---|---|
| I1 | A fault travels **bundled with the address/instruction it belongs to** | same-cycle comb, no delay | `lxcpt.bits.uop.rob_idx` | `fetch_exception` is a field of the fetch response; `tval = fetch_vaddr` |
| I2 | **Privilege update and PC redirect are one event** | IMMU sees committed `PrivilegeModeW` | trap at commit; eret redirect delayed to match (`ShiftRegister(csr.io.evec,3)`) | both MMU privileges from committed `priv_lvl_o`, split only for MPRV |
| I3 | A **shared walker's fault is routed by ownership**, not by address guess | n/a | n/a | `ptw_active && walking_instr`, `tval = update_vaddr` |

## 3. Current state

18 flags are live on these paths, out of 110 total defines in the baseline:

| flag | on | what it compensates for |
|---|---|---|
| `IFAULT_DELIVER_FIX` | yes | selects the guarded fault construction |
| `IFAULT_HOLD_REDIRECT_CLR` | yes | held fault surviving a branch redirect |
| `L2_GIVEUP_FAULT` | yes | turns an L2 give-up into an access fault |
| `INST_AF_ENABLE` | yes | enables I-side access faults at all |
| `ICWAIT_REDIRECT_FIX` | yes | redirect during an I$ wait |
| `IMMU_PMP_TLBMISS_Q` | yes | stale PMP verdict vs miss-cycle PA |
| `IMMU_PMP_COHERENT` | no | abandoned: re-inserted the PMP CARRY4 into the fetch path |
| `DPRECHECK_AF_LATCH` | yes | D-side pre-check access-fault latching |
| `SRET_PRIV_FETCH` | yes | first user fetch after `sret` checked as S |
| `MRET_PRIV_FETCH_FIX` | no | same for `mret` |
| `MRET_PRIV_DATA_FIX` | no | same, D-side |
| `TRAP_PRIV_FETCH{,2,3}` | no | stale privilege on the handler's first fetch |
| `PMP_DATA_FAULT_ENFORCE` | yes | D-side PMP made combinational (I-side left registered) |
| `HPTWFIX`, `HPTW_STALE_ACK_FIX`, `HPTW_FSMEDGE_FIX` | yes | shared-walker handshake races |

Each was a correct local response to a measured symptom. Together they form overlapping,
partially redundant masks whose interactions are untested — `TRAP_PRIV_FETCH` and
`IMMU_PMP_COHERENT` were both abandoned after regressing, which is the signature of patching a
structural problem locally.

### Known defects

| id | defect | evidence | invariant |
|---|---|---|---|
| D1 | `icache_fetch_err_i` ORed into `af_if1_raw` with **no** address qualification; pinned on whatever PC IF1 holds | `data_path.sv:1597`; comment at `:2633` records `afraw=1` from this term with the other two at zero | I1 |
| D2 | I-MMU privilege leads the commit (`sret_to_user ? 2'b00`) while D-MMU uses `current_priv_mode` | `data_path.sv:1298` vs `:2925`; both live in baseline | I2 |
| D3 | Walker fault routed by a **page-granular address compare** `iwalk_pc_match = (iptw_vaddr_stable[63:12] == corrected_pc_if1[63:12])` — false-positives for two addresses in one page | `data_path.sv:1589` | I3 |
| D4 | I-side PMP verdict computed from **registered** PA+privilege, gated only by the equally-stale `TLBMiss_q`; no operand-correspondence check | `mmu.sv` `PmpInputReg`, `InstrAccessFaultF` | I1 |
| D5 | `sret` S→U path **not covered by any test** | `data_path.sv:1283` "ACT U-mode tests enter U via mret, so this path was not covered" | — |
| D6 | Dead second construction `final_instr_af_if` (`:1448`) unguarded, live only if `IFAULT_DELIVER_FIX` is ever turned off | `:1448` vs `:1597` | I1 |

## 4. Work items, ordered by feasibility

### P1 — Bundle the fetch fault with its address  *(recommended first; no timing risk)*

**Change.** Define a fetch-fault descriptor and carry it in the IF1→IF2→ID pipeline registers
beside the PC it belongs to, exactly as CVA6 carries `fetch_exception` in the fetch response:

```systemverilog
typedef struct packed {
  logic        valid;
  logic [5:0]  cause;    // 1 = instr access, 12 = instr page
  logic [63:0] tval;     // the VA THIS fault was computed for
} ifault_t;
```

Every producer fills `tval` from its own address: the IMMU from the VA it checked, the walker
from `iptw_vaddr_stable`, the I$ from the line address it errored on. Delivery compares nothing —
the descriptor rode the pipeline with its PC.

**Prerequisite.** The L2/I$ must report the erroring line's address alongside `inport_error_o`.
Check `l2_cache_core.sv:1325` / `l2_cache_outport.sv:1129`: if the address is already held in the
refill FSM, this is a port addition, not new logic. **Verify before scheduling.**

**Retires.** D1, D6; makes `iwalk_pc_match` (D3) unnecessary; makes `af_if1_hold_q` and
`ifault_settle` redundant because a bundled fault cannot be misattributed.

**Feasibility.** High. Pure datapath widening of existing pipeline registers, no new timing
paths. Effort: the largest of the four, but the lowest risk.

### P2 — One privilege source for both MMUs  *(highest value per line changed)*

**Change.** Adopt CVA6 exactly:

```systemverilog
wire [1:0] priv_committed = current_priv_mode;
assign immu_priv_eff = priv_committed;                                   // fetch
assign dmmu_priv_eff = STATUS_MPRV ? STATUS_MPP : priv_committed;        // load/store, MPRV only
```

This deletes every look-ahead. It **requires P2b or it will reintroduce the xv6 livelock** that
`SRET_PRIV_FETCH` exists to prevent (first user fetch after `sret` checked as S → cannot execute
a U page → endless instruction page fault at `initcode` VA `0xe4`).

**P2b — make the redirect and the privilege update one event.** BOOM's solution
(`core.scala:438`): delay the xret redirect so it lands with the privilege change, rather than
advancing the privilege to meet an early redirect. Concretely: hold the `sret`/`mret` PC redirect
until the instruction commits and `current_priv_mode` updates, instead of redirecting at MEM.

**Feasibility.** P2 is a few lines. P2b is the real work and the real risk: it adds latency to
every xret and touches the redirect path. Recommend prototyping P2b **alone** behind a flag,
gating on ACT + xv6, and measuring the xret latency cost before committing.

**Retires.** D2, and the flags `SRET_PRIV_FETCH`, `MRET_PRIV_FETCH_FIX`, `MRET_PRIV_DATA_FIX`,
`TRAP_PRIV_FETCH{,2,3}` — five flags for one invariant.

### P3 — Route the shared walker's fault by ownership

**Change.** Tag each walk at issue with the requester (`walk_owner_i` / `walk_owner_d`, CVA6's
`walking_instr`) and deliver the fault only to that side, with `tval = iptw_vaddr_stable`.
Replace `iwalk_pc_match` entirely — an ownership bit cannot false-positive, a page compare can.

**Feasibility.** High. One bit latched at walk issue. The HPTW already latches
`iptw_vaddr_stable`, so the VA is in hand. Small and self-contained; can land before or after P1.

**Retires.** D3. Reduces the surface that `HPTW_*` flags patch.

### P4 — Fix the I-side PMP staleness  *(do last, needs measurement first)*

Three options, in order of preference:

| option | description | timing | staleness | invasiveness |
|---|---|---|---|---|
| **4a** | Cache the PMP verdict **in the ITLB entry** at fill time (X-permission per privilege, 2 bits), invalidated on any `pmpcfg`/`pmpaddr` write like a TLB flush | **best** — fetch-time check becomes a lookup, no CARRY4 in the fetch path | eliminated by construction | medium |
| 4b | Make the I-side `pmpchecker` combinational on live PA+privilege (CVW/CVA6) | **worst** — this is exactly what `IMMU_PMP_COHERENT` was abandoned for | eliminated | small |
| 4c | Keep the register, add an operand-correspondence guard (`IMMU_PMP_PA_MATCH`, already written) | unchanged | masked, not eliminated | smallest |

**Recommendation: 4a.** It is the only option that fixes both the timing reason the register
exists and the staleness the register causes. 4c is written and ACT-harmless but currently
**unvalidated and not indicated** — the evidence points at D1, not D4. Do not ship 4c as a fix.

## 5. Ordering and gates

| stage | work | gate |
|---|---|---|
| 0 | Land `MMUPRIV_PROBE`, `IAFPROBE`, `GIVEUP_DETECT` in one instrumented bitstream; boot Linux once | identifies which fault term actually fires — **decides whether P1 or P4 is the real fix** |
| 1 | P3 (walker ownership) | ACT 243/0/2 same timeout names; `ipmp_stale.S`; xv6 |
| 2 | P1 (fault bundling) | as above + all 7 ROB directed tests + 1 Linux boot |
| 3 | P2b (one-event redirect) behind a flag, alone | ACT + xv6 + xret latency measurement |
| 4 | P2 (single privilege source) on top of P2b | ACT + xv6 + **a new `sret` S→U test** (D5) |
| 5 | P4a (PMP verdict in ITLB) | ACT + xv6 + 1 Linux boot + timing (WNS/WHS vs `140da45585a8`) |
| 6 | Delete the retired flags; non-vacuous sweep per `ifdef-cleanup-recipe` | ACT byte-identical to stage 5 |

Every stage keeps the reference gate: **ACT 243 PASS / 0 FAIL / 2 TIMEOUT with the same two
timeout names** (`priv_Sv_sv39_nleaf_pte_DAU_{S,U}mode`) — compare names, not counts.

## 6. Test debt to close first (D5)

ACT never enters U via `sret`, which is the path the Linux failure sits on. Before P2, add:

| test | covers |
|---|---|
| `sret_to_user.S` | `sret` S→U, first user fetch of a U page, both MMUs' verdicts across the boundary |
| `sret_user_fault.S` | `sret` S→U where the first user instruction faults (page and access) |
| `ipmp_stale.S` | exists; genuine I-side PMP denial, `cause=1`, correct `mepc`/`mtval` |

## 7. Risks

| risk | mitigation |
|---|---|
| P2b adds xret latency on a hot path | measure before committing; BOOM accepts 3 cycles on eret |
| P4a needs ITLB invalidation on PMP CSR writes | reuse the existing TLB-flush path; `pmpcfg` writes are rare |
| Removing masks exposes further latent bugs | land one stage at a time, each with the full gate; keep flags until stage 6 |
| The real cause may be none of D1-D4 | stage 0 exists precisely to settle this before any RTL work |

## 8. What is NOT in this plan

- `DFAULT_ATTRIB_FIX` (the ROB-side fix) is assumed correct and stays. It satisfies I1 on the
  ROB side and is validated in simulation across 7 directed tests.
- Nothing here is claimed to explain the `modprobe` instruction access fault. Stage 0 decides
  that. This plan removes the *classes* of defect that make such failures possible and
  untestable; it is not a point fix for one oops.

---

# Appendix A — ROB rework

Written 2026-09-25 after the four-way comparison in `ROB_VS_REFERENCE_CORES.md`.

## A0. What the comparison changes about the plan

Two references converge on the same rule from different microarchitectures:

```scala
BOOM  rob.scala:436   rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx)) := true.B
```
```systemverilog
CVA6  scoreboard.sv:219  if (ex_i[i].valid) mem_n[trans_id_i[i]].sbe.ex = ex_i[i];
```

And CVA6 adds a second, independent safeguard Concordia lacks entirely: it **does not retire** an
excepting entry (`commit_stage.sv:170-190` — `ex.valid` → no `commit_ack_o`, no `we_gpr_o`).
Concordia's `commit_reg = reg_write & ~exception` suppresses the write on a commit that happens
anyway, so the entry **pops**. That is why a misattributed stamp *destroyed* state rather than
merely trapping.

So there are two independent lines of defence, and Concordia has neither.

## A1 — Add the invariant assertion  *(do this first: one line, zero silicon risk)*

```systemverilog
// BOOM rob.scala:440 equivalent
assert (!(exception_mem && !rob_entries[rob_id_mem].valid))
  else $error("exception stamped on an invalid ROB entry: id=%0d", rob_id_mem);
assert (!(exception_mem && rob_entries[rob_id_mem].complete && !rob_entries[rob_id_mem].is_store))
  else $error("exception stamped on an ALREADY-COMPLETE non-store: id=%0d pc=%h",
              rob_id_mem, rob_entries[rob_id_mem].pc);
```

The second assertion fires on the **first** `auipc_pf.S` iteration under the baseline. Simulation
only; no effect on synthesis. Land it before any further RTL change so every later stage is
guarded.

## A2 — Do not retire an excepting entry  *(defence in depth; makes misattribution non-destructive)*

Restructure `rob.sv:844-870` from arithmetic suppression to CVA6's if/else:

```systemverilog
if (head_ready && !head_blocked) begin
  if (rob_entries[head].exception) begin
    commit_exception = 1'b1;          // signal the trap
    commit           = 1'b0;          // do NOT pop; do NOT write rd
  end else begin
    commit     = 1'b1;
    commit_reg = rob_entries[head].reg_write;
  end
end
```

The trap path already clears the whole ROB (`rob.sv:538`), so the entry is removed by the flush
rather than by a commit. Value: even if an exception is stamped on the wrong entry, that entry's
result is no longer *destroyed* — the machine traps and the flush re-fetches. This is the single
change that converts the whole defect class from silent corruption into a (wrong but visible)
trap.

**Risk.** `commit` also drives `rob_head` advance, the RST release (`rst.sv:87`) and store
retirement. Withholding it must not wedge the ROB — the trap must be guaranteed to fire in the
same or next cycle. Gate on ACT + xv6 + a deliberate deadlock probe (`[HB]`-style max-hold
counter) before trusting it.

## A3 — Carry the id on every ROB-directed message

Replace the shared `rob_id_mem` port with one typed channel per event:

```systemverilog
typedef struct packed { logic valid; logic [PTR_WIDTH-1:0] id; } rob_ref_t;
// separate: exc_ref, brupdate_ref, fence_ref, xret_ref
```

Each producer supplies its own id, as BOOM does with `brupdate` / `io.lxcpt` / `io.csr_replay`.
The flush range then derives from `brupdate_ref.id`, not from whatever index the exception forced.

Measured note: the *other* events are currently unreachable inside the deferred-fault window
(`[DFCB] branch/xret=0  fence/sfence=0` over 6000-17628 events), so A3 is hygiene, not a live bug
fix. Schedule it after A1/A2 and after Appendix B removes the deferral entirely.

## A4 — Scope the trap flush

`rob.sv:538` clears the whole ROB. Safe today only because commit is in-order so nothing older
than the head exists. Once A3 allows a non-head stamp, the flush must clear **from the trapping
entry**, keeping older entries to drain. Do not land A3 without this.

## A5 — Age arbitration (BOOM `IsOlder`)

Not scheduled. `robgap_age2.S`/`age3.S` show the older exception always traps before the younger
memop is served — one fault per iteration in both phase orders — so two exceptions never coexist.
Revisit only if A3/Appendix B make concurrency possible.

---

# Appendix B — D-side MMU / TLB / HPTW  *(do before the I side)*

## B0. Baseline: the TLB is already CVW

Measured diff against CVW `src/mmu`:

| file | Concordia | CVW | diff lines |
|---|---|---|---|
| `tlblru`, `tlbram`, `tlbramline`, `pmpchecker`, `pmpadrdec` | — | — | **0 — pristine CVW** |
| `tlbcontrol` | 127 | 128 | 3 |
| `tlbcam` | 62 | 63 | 13 |
| `vm64check` | 49 | 65 | 30 (RV32/H paths dropped) |
| `tlbmixer` | 119 | 120 | 47 |
| `tlb.sv` | 149 | 133 | 48 |
| `tlbcamline` | 107 | 115 | 92 |
| `adrdecs` | 108 | 56 | 77 (SoC memory map — expected) |
| `hptw.sv` | 378 | 360 | 100 |
| **`mmu.sv`** | **318** | **166** | **182** |

The TLB datapath needs **no work**. `mmu.sv`'s 182 added lines are 60 comments, 15 ifdef lines,
3 registers and 81 logic lines, behind exactly three flags: `IMMU_PMP_TLBMISS_Q`,
`PMP_DATA_FAULT_ENFORCE`, `UCPDBG`. `hptw.sv` adds 34 logic lines behind `HPTWPROBE` /
`MMU_CVW_PARITY`. **The goal is to shrink `mmu.sv` back toward CVW, not to redesign anything.**

## B1 — D-side PMP is already at CVW parity

Under `PMP_DATA_FAULT_ENFORCE` (live) the D-side `pmpchecker` runs combinationally on the live
MEM-stage PA and access type — matching CVW `mmu.sv:124` and CVA6 (`pmp/src/pmp.sv`, zero
`always_ff`). **No change required.** This is the model the I side should converge to (Appendix C).

## B2 — Remove the deferred-fault scheme  *(the highest-value change in the whole plan)*

This is the root of the ROB defect, not a consequence of it.

The deferral exists because a store's translation fault is discovered *after* the store may have
retired, so there is no live entry to stamp — hence `dfault_fire ? rob_head`. CVA6 does not have
this problem because a store is not retired until the LSU accepts it:

```systemverilog
CVA6 commit_stage.sv:  if (commit_instr_i[0].fu == STORE) if (commit_lsu_ready_i) commit_lsu_o = 1'b1;
```

Concordia already has the mechanism: **`DFAULT_PRECISE`** (`rob.sv:383`) holds the faulting
memop's own entry at the head until its pre-check resolves, citing BOOM's unsafe-until-proven-safe
invariant. It is implemented, builds, and was measured at **max 3 cycles of head hold** with
`[HB]`, i.e. no wedge risk.

Plan:

1. Enable `DFAULT_PRECISE` so the memop's entry is guaranteed live when the fault resolves.
2. Then `dfault_use_tgt_w` is always true, so delete the `rob_head` fallback and pass the
   faulting memop's own id unconditionally.
3. Then `dfault_fire` / `pf_q` / `dfault_pc_q` / `DFAULT_DEFER_EPC` — the whole deferral and the
   EPC override that hid the bug — become dead and can be removed.
4. `DFAULT_ATTRIB_FIX` itself then becomes unnecessary: there is nothing to re-attribute.

**Caveat measured 2026-09-25:** `DFAULT_PRECISE` alone does **not** fix the bug (2999→2999),
because its gate releases on `~precheck_fault_q`, i.e. the instant the fault is detected. Step 1
therefore requires widening that gate to hold until the fault is *delivered*, not until it is
*detected*. That is the one piece of new logic in this appendix.

## B3 — D-side privilege

Already correct: `dmmu_priv_eff = current_priv_mode`, with `mmu.sv` applying the architectural
MPRV override — exactly CVA6's `ld_st_priv_lvl_o = mprv ? mpp : priv_lvl_o`. The dead look-aheads
were removed in `FLAG_CLEANUP_2026-09-25.md`. **No change required.**

## B4 — HPTW: walk ownership is already correct

```systemverilog
hptw.sv:135  assign HPTWInstrAccessFault = LSUAccessFaultM & ~DTLBWalk;
hptw.sv:138  assign HPTWInstrPageFault   = PBMTOrDAUFaultM & ~DTLBWalk;
hptw.sv:165  flopenr #(1) TLBMissMReg(clk, reset, StartWalk, DTLBMissOrUpdateDAM, DTLBWalk);
```

`DTLBWalk` is latched at walk start — CVA6's `walking_instr`, inverted. This corrects the original
P3 framing: ownership routing **exists**. What remains is to return the walk's own VA with the
fault so `tval` never needs to be inferred (CVA6 `cva6_mmu.sv:409`
`fetch_exception.tval = fetch_vaddr`, and for a walk `tval = update_vaddr`). Small: the VA is
already latched as `iptw_vaddr_stable`.

## B5 — Not scheduled

CVA6's second-level shared TLB (`cva6_shared_tlb.sv`) has no counterpart in Concordia or CVW.
Only consider it if a measured TLB miss rate justifies it; it is a performance structure, not a
correctness one.

## B ordering

| step | change | gate |
|---|---|---|
| B-1 | A1 assertions (ROB) | ACT; must fire on `auipc_pf.S` under baseline |
| B-2 | A2 do-not-retire | ACT + xv6 + head-hold probe |
| B-3 | B2 step 1: widen the `DFAULT_PRECISE` hold to fault *delivery* | `auipc_pf.S` 2999→0 with `DFAULT_ATTRIB_FIX` **off** |
| B-4 | B2 steps 2-4: delete the fallback, then the deferral and EPC override | ACT + all 7 ROB directed tests + 1 Linux boot |
| B-5 | B4: walk VA carried as `tval` | ACT + `ipmp_stale.S` |

B-3 is the decisive experiment: if `auipc_pf.S` goes to 0 mismatches with `DFAULT_ATTRIB_FIX`
**off**, the deferral was never necessary and the entire mechanism can be deleted rather than
patched.

---

# Appendix C — I-side MMU  *(after Appendix B)*

The I side inherits from B: once the D-side deferral is gone and faults are carried with their
ids/addresses, the I side is the same transformation applied to the fetch path.

| step | change | reference | status |
|---|---|---|---|
| C-1 | `IWALK_EXACT` — exact staleness compare instead of page-granular | — | **implemented 2026-09-25**; measured 61,769 exposure cycles, **0** coinciding with a walker fault on ACT, so it is safe hardening and not a fix |
| C-2 | bundle the fetch fault with its address (`ifault_t`), including the erroring line address for `icache_fetch_err_i` | CVA6 `fetch_exception` | P1, unchanged |
| C-3 | single privilege source + one-event redirect | CVA6 `priv_lvl_o`, BOOM `ShiftRegister(evec,3)` | P2/P2b, unchanged; needs the `sret` S→U test first |
| C-4 | PMP verdict cached in the ITLB entry at fill time | resolves the timing reason the register exists | P4a, unchanged |

Once C-2 and C-4 land, `ifault_settle`, `af_if1_hold_q`, `iwalk_pc_match`, `TLBMiss_q` and the
`PmpInputReg` cut are all removable, and `mmu.sv` returns to roughly CVW's 166 lines.

---

# Appendix D — audit of fault handling, traps, TLB miss/hit, interrupts, fence

The three references are Linux-verified, so they are treated as the specification. Audited
2026-09-25. **Headline: four of the five areas are already reference-aligned.** The gaps are not
in trap/interrupt/fence/TLB logic — they are in how a fault is *addressed to an instruction* and
whether anything *checks* it. This appendix therefore adds only two work items, and removes the
assumption that these areas need rework.

## D1 — Synchronous exception priority: **aligned**

`exception_encoder.sv` implements the privileged-spec priority table, citing
`cvw decoder.sv:1860-1889` and `cva6_mmu.sv:576-579`:

```
inst_addr_malign > instr_page_fault > inst_access_fault > illegal_inst > ebreak
  > ecall{U,S,M} > load_addr_malign > store_amo_addr_malign
  > load_page_fault > load_access_fault > store_amo_page_fault > store_amo_access_fault
```

Page-fault-over-access-fault holds on all three memory paths, matching CVW's `CauseM` chain
(`trap.sv:95-118`). **No work required.**

## D2 — Interrupt cause priority: **aligned**

`csr_file.sv:1431-1441` — M external → M software → M timer → undelegated S → delegated S, with
`exception_i ? e_code` **last**. Same order as CVW `trap.sv:81-87`. **No work required.**

## D3 — Interrupt admission: **aligned**

CVW's safety rule is that an interrupt may only be taken at an instruction boundary with no
committed bus operation in flight:

```systemverilog
CVW trap.sv:69-70   ValidIntsM = Committed ? '0 : EnabledIntsM;
                    InterruptM = (|ValidIntsM) & InstrValidM & (~wfiM | wfiW);
```

Concordia implements both halves under `INT_BOUNDARY_GATE`, **live in the baseline**:

```systemverilog
data_path.sv:7045  int_committed_busy = atomic_unit_stall | int_store_busy;
data_path.sv:7046  int_boundary_ok    = rob_head_commit & ~int_committed_busy;
```

`rob_head_commit` is the instruction-boundary half (CVW's `InstrValidM`), `~int_committed_busy`
the uncommitted-bus-op half (CVW's `~Committed`). The code cites `cvw trap.sv:70` directly.
**No work required.** Note this is the correct analogue for an OoO core: BOOM likewise admits
interrupts only at commit (`rob.scala:587`).

## D4 — TLB miss/hit and walk trigger: **aligned, byte-identical**

| item | result |
|---|---|
| `tlblru`, `tlbram`, `tlbramline`, `pmpchecker`, `pmpadrdec` | byte-identical to CVW |
| `tlbcontrol` (hit/miss/Translate gating) | 3 diff lines |
| `hptw` miss trigger `TLBMissOrUpdateDA = DTLBMissOrUpdateDAM \| ITLBMissOrUpdateAF` | identical to CVW |
| `hptw` walk-ownership latch `TLBMissMReg(... DTLBMissOrUpdateDAM, DTLBWalk)` | identical to CVW |

**No work required.** The CVA6 second-level shared TLB (`cva6_shared_tlb.sv`) has no CVW or
Concordia counterpart; it is a performance structure, still out of scope.

## D5 — Fence / sfence.vma: **aligned with CVW, differs from CVA6 by design**

| core | when | mechanism |
|---|---|---|
| CVW | **M stage** | `TLBFlush = sfencevmaM & ~StallMQ` |
| Concordia | **MEM stage** | `TLBFlush = SFENCE_REQ & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF` (one-shot, plus the `~TLBWrite` guard CVW lacks) |
| CVA6 | **commit** | `commit_stage.sv:160-162` drives `fence_i_o` / `fence_o` / `sfence_vma_o` |

Concordia follows CVW. A speculative TLB flush is harmless (performance only) and the extra
`~DTLBWriteM & ~ITLBWriteF` guard makes it stricter than CVW. **No behavioural work required.**

One hygiene consequence only: `sfencevmaM` and `fenceiM` are two of the six events sharing
`rob_id_mem` (`rob.sv:632`). Measured unreachable inside the deferred-fault window
(`[DFCB] fence/sfence=0`), so this folds into **A3** and needs no separate item.

## D6 — What the audit *does* add

### D6a — Enable the ROB's existing assertions  *(new; near-free)*

`rob.sv:977-1015` already contains four SVA properties — `fml_occupancy_matches_pointers`,
`fml_valid_window`, `fml_completion_never_dropped`, `fml_complete_is_sticky` — behind
`` `ifdef FORMAL ``, which is **OFF in every shipped filelist**. They have never run.

Action: add `+define+FORMAL` to the simulation filelists (not to synthesis) and run ACT. Either
they pass, and the core gains four live invariants for one line of filelist, or one fires and has
found something. This is the cheapest robustness item in the entire plan and it precedes A1.

### D6b — Trap `epc`/`tval` sourcing

The one genuine trap-path defect is not priority or admission but *sourcing*: `DFAULT_DEFER_EPC`
overrides the ROB's reported PC with the faulting instruction's own, which is what made a
destroyed register write look like a correct, precise trap (`robgap_epc.S`: 0 bad `mepc` of 2000,
1999 destroyed writes in the same log). All three references source `epc`/`tval` from the
instruction that faulted, with no override layer:

| core | source |
|---|---|
| CVW | the faulting instruction occupies M; `CauseM`/`tval` derive from it |
| CVA6 | `fetch_exception.tval = fetch_vaddr`; walker: `tval = update_vaddr` |
| BOOM | latched `r_xcpt_uop` supplies cause, epc and badvaddr together |

Already covered by **B2** (delete the deferral, then the override). This appendix raises its
priority: the override is not merely redundant after B2, it is the mechanism that hid the defect.

## D7 — Revised priority order

| # | item | why here |
|---|---|---|
| 1 | **D6a** enable `FORMAL` in sim filelists | one line, four live invariants |
| 2 | **A1** ROB exception-stamp assertions | fires on `auipc_pf.S` iteration 1 |
| 3 | **A2** do-not-retire an excepting entry | converts corruption into a visible trap |
| 4 | **B-3** widen the `DFAULT_PRECISE` hold to fault delivery | decides whether the deferral can be deleted outright |
| 5 | **B2** delete deferral + EPC override (D6b) | removes the masking layer |
| 6 | **C-2** bundle the fetch fault with its address | closes the last misattribution path |

Items previously assumed necessary for traps, interrupts, fences, TLB miss/hit and exception
priority are **withdrawn** — those areas are already aligned with the Linux-verified references.

## D6a outcome (measured 2026-09-25)

`FORMAL` could not be enabled: the imported AXI bridge (`soc/axi2wb_bridge/sfifo.v`,
`axim2wbsp.v`, `aximwr2wbsp.v`, `aximrd2wbsp.v`) uses `` `ifdef<TAB>FORMAL `` for its own formal
harness, which Verilator rejects (duplicate `F_LGDEPTH`/`F_LGRDFIFO` declarations, nested
asserts). The macro was hijacked, so the ROB's four invariants had been unreachable since they
were written — not because they were wrong.

Fixed by giving them their own guard, `ROB_ASSERT` (`rob.sv:977`). Result:

| | result |
|---|---|
| build with `+define+ROB_ASSERT` | **rc=0** — compiles clean |
| `auipc_pf.S` (bug present: 2999 mismatches) | **no assertion fired** |
| `robgap_coincide.S`, `robgap_livelock.S` | no assertion fired |

So enabling `ROB_ASSERT` is free and produces no false firings — but **the four existing
invariants do not detect this defect class**. Their subjects are occupancy/pointer coherence, the
valid window, completion-not-dropped and complete-is-sticky; none covers *which entry* an
exception is stamped on. `auipc_pf.S` destroys 2999 register writes with all four satisfied.

Conclusion: land `ROB_ASSERT` as a default sim define (it costs nothing and guards four real
invariants), but it does **not** substitute for **A1**. A1 remains the item that would have caught
this session's defect.

---

# Appendix E — verification methodology, adopted from CVA6

Concordia-2's verification is directed-test-driven: 245 riscv-arch-test binaries plus ~30 directed
`.S` tests written per bug. That found today's ROB defect only after it had survived four
bitstreams. CVA6 — a Linux-verified core — uses a different methodology, and every asset it needs
is **already on this machine**. This appendix is about closing the methodology gap, not adding
more directed tests.

## E0. What exists locally

| asset | location | note |
|---|---|---|
| Spike ISS | `/opt/riscv/bin/spike`, `spike-dasm` | installed |
| Spike source | `/home/ali/riscv-isa-sim` | for building the cosim shared lib |
| **Sail reference model** | `/opt/riscv/bin/sail_riscv_sim` | the golden model the ISA spec is written in |
| riscv-dv generator (CVA6 fork) | `cva6/verif/env/corev-dv` + `verif/regress/riscv-dv.patch` | constrained-random instruction generation |
| CVA6 cosim wiring | `cva6/verif/sim/Makefile`, `cva6.py` | reference for how to hook an ISS |
| CVA6 directed tests | `cva6/verif/tests/custom` | 175 files; 21 already ported (E2) |
| Concordia commit trace | `src/tb/tracer.sv` | **already RVFI-style** — PC, insn, register writes |

The last row is the important one: the hard part of co-simulation is usually producing a
per-commit trace, and Concordia already emits one.

## E1 — Lock-step ISS co-simulation  *(the single biggest gap)*

CVA6 runs the DUT against Spike instruction-by-instruction and flags the first divergence.
Concordia has no ISS comparison at all.

**Why this matters more than any test.** Today's defect was a destroyed register write. At commit
the ROB dropped `rd`, and everything downstream still looked correct — `mepc`, `mcause`, `mtval`
were all right, one trap per fault. It surfaced thousands of instructions later as a corrupted
value inside ld.so. A lock-step comparison flags it **on the very commit where it happens**, as a
one-line register mismatch. The session cost of finding it by directed test was days; a cosim would
have cost seconds.

It also subsumes several probes written today: `[SUPPRESS]`, `[IWALK]`, `[C2]` and the A1
assertions are all narrow, hand-written approximations of "does the architectural state match the
golden model".

**Plan.**

| step | work |
|---|---|
| E1a | Emit a canonical per-commit record from `tracer.sv`: `pc, insn, {rd, value}, {mem addr, value}, privilege, and on trap {cause, epc, tval}`. The fields already exist; the format needs fixing |
| E1b | Drive `spike` in step mode over the same binary; compare records; stop at the first mismatch and print both sides |
| E1c | Wire it into the ACT runner so all 245 tests are cosim-checked, not just pass/fail-checked |
| E1d | Optionally use `sail_riscv_sim` as a second opinion — it is the model the spec is written in |

**Note a trace defect found while inspecting this:** `trace_core_00000001.log` logs the same
instruction on consecutive cycles (PC `0x80000000` `addi x18,x0,1` at cycles 409 and 410), so the
tracer currently emits per-cycle-at-WB rather than per-commit. E1a must fix that first, or every
comparison desynchronises immediately.

## E2 — CVA6's directed tests  *(done today, partially)*

CVA6's `verif/tests/custom` tests are self-contained: they declare `main`, install their own
`mtvec`/`handle_trap`, and exit with `a0` = 0 on pass. A ~30-line shim plus a linker script
(`scratchpad/cva6port/shim.S`, `link_cva6.ld`) maps that onto Concordia's harness (`a0` → `x20`,
`ecall` ends the sim).

**21 of 52 candidates build and run.** Most valuable:

| test | targets |
|---|---|
| `pmp/lsu_pipeline_store_test.S`, `_no_mmu_test.S` | **PMP in the LSU pipeline** — the same defect class as D4 |
| `pmp/` (13 total) | TOR/NAPOT, granularity, locked regions, decreasing/double entries, AMO access fault. Concordia uses `PMP_G=3` TOR, so `lsu_tor_test` and `locked_outside_tor_test` are directly on point |
| `lsu/false_4k_alias.S` | 4 KiB aliasing in the LSU |
| `issues/mret-mpv-rv64.S`, `xret-mprv-clear-rv64.S` | xret privilege — the P2/P2b area |
| `issues/i3317_reg_write.S`, `misaligned-branch-rvc-disabled.S` | regressions for real CVA6 bugs |

Not portable, correctly: 2 need the H extension, 2 use RV32-only opcodes (`c.jal`, `c.flw`), 2 need
Zbkb/F. 23 need `model_test.h`, a riscv-arch-test *target* hook absent here — and those are CSR
tests that overlap the 245 ACT suite, so low marginal value.

## E3 — Constrained-random generation (riscv-dv)

245 directed tests cannot cover a state space this size, and today proved the gaps are real: ACT
has **never** exercised `sret` S→U, which is the path every Linux userspace entry takes and where
the boot dies. A directed suite only covers what someone thought to write.

`corev-dv` generates legal random instruction streams with knobs for privilege transitions,
exception injection, page-table configuration and MMU stress. Combined with E1 it is
self-checking — no expected-value bookkeeping to write per test.

**This is the item that would have found the `sret` gap without anyone noticing it was a gap.**
Depends on E1; without a golden model, random tests have nothing to check against.

## E4 — Long-running soak

CVA6 runs CoreMark and Dhrystone. Concordia's longest sim workload is a 3000-iteration directed
loop. Bugs that need a specific cache/TLB/ROB state (exactly today's class) surface with runtime.
xv6-to-shell in Verilator is ~30-55 min and was ruled out as a routine gate, but a benchmark under
cosim is a better use of the same wall time because it self-checks.

## E5 — Functional coverage

CVA6 tracks ISA coverage (`verif/tests/custom/isacov`) and publishes coverage status. Concordia has
no coverage measurement, so "243/245 pass" says nothing about what fraction of the design was
exercised. Verilator supports `--coverage`. Lowest priority of the five, but it is what turns
"the tests pass" into "the tests cover".

## Recommended order

| # | item | why here |
|---|---|---|
| 1 | **E1** Spike lock-step cosim | catches the whole defect class at the commit where it happens; all assets present; subsumes several hand-written probes |
| 2 | E2 remaining CVA6 PMP/LSU tests | already built and running; near-zero cost |
| 3 | E3 riscv-dv | finds the gaps nobody thought to write, but needs E1 to be self-checking |
| 4 | E4 benchmarks under cosim | soak, reuses E1 |
| 5 | E5 coverage | measures what the above achieved |

E1 is the highest-value engineering task outstanding on this project — higher than any remaining
item in Appendices A-D, because those fix *known* bugs while E1 changes how fast the *next* one is
found.
