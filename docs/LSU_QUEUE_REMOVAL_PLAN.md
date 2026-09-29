# Plan: Remove the LSU Queues from Concordia-2

**Goal.** Delete `load_unit` and `store_unit` and access memory directly from the
MEM stage, CVW/Wally-style. Performance loss is accepted.

**Non-goal.** Matching Wally's throughput. Wally hides cache latency by launching
the SRAM read from the *Execute*-stage address (`.NextSet(IEUAdrExtE[11:0])`,
`.PAdr(PAdrM)` — `cvw-main/src/lsu/lsu.sv:334-335`). Our `cvw_core_adapter` sees
one address and burns a `C_IDLE` setup cycle, so every access costs 2 cycles on a
hit (3 under `CVW_DATA_DOREG`). We keep the adapter as-is and eat the stall.

---

## 1. Why this is architecturally legal

Three properties of the current design make in-MEM memory access safe:

- **In-order issue.** Only one instruction occupies MEM.
- **Redirect at MEM, not at commit.** `data_path.sv:968` — branches, jumps, traps,
  `mret`/`sret`, `sfence.vma` and `fence.i` all redirect from MEM. A store that
  reaches MEM has no older unresolved branch in front of it.
  (`rob.commit_pc_select` is *not* a second redirect path: its only consumer is
  `csr_file.epc_on_trap` (`csr_file.sv:1248`), which picks the retiring
  instruction's target over `pc+4` when latching `mepc`. The commit-side redirect
  is commented out at `data_path.sv:949` and tagged "not needed" at `:7535`.)
- **Late completers cannot trap.** The ROB has four completion ports —
  `complete_wb` (`rob.sv:49`), `lsu_complete` (`:58`), `mul_complete` (`:80`),
  `div_complete` (`:85`). Only the LSU port can carry a fault, and in the target
  design it resolves in MEM.

**The one condition.** Today a load is *enqueued* in MEM and *issued later*, so
`mem_err_i` can return after a younger instruction has left MEM
(`lsu_controller.sv:122,141`). Removing the queues closes this by construction —
but only if loads stall MEM to completion. This is a requirement, not a freebie.

> The ROB is not the obstacle. It never was.

---

## 2. What already exists — do not rebuild

| Need | Already in the design |
|---|---|
| Interrupt-boundary plumbing | `int_boundary_ok = rob_head_commit & ~int_committed_busy` (`data_path.sv:6932`) — the *structure* stays; see the warning below for the one term that must be re-derived |
| Store cancel on its own fault | `dcache_wr_gated = (DTLBMissM \| ~is_dcacheable \| dmmu_serve_mem) ? 8'h00 : dcache_wstb` (`data_path.sv:3995`) — same mask-zeroing Wally uses |
| Blocking single-outstanding access template | the uncached MMIO FSM `uc_state_q` + `uncached_stall` (`data_path.sv:4590+`) |
| Pipeline hold plumbing | `lsu_stall` → pipeline controller (`data_path.sv:3380`) |
| Byte-mask generation | `bsel_decoder` (`lsu.sv:378`) — keep; no need to switch to Wally's replicate scheme |

### ⚠ `int_store_busy` must be re-derived, not reused

`int_committed_busy = atomic_unit_stall | int_store_busy`, and today
`int_store_busy = ~lsu_store_drained` — a queue-drain handshake that §5 deletes.
Delete it and the signal falls back to the `1'b0` arm at `data_path.sv:6929`,
leaving only `atomic_unit_stall` (HPTW / uncached / sfence) and
`rob_head_commit`. **Neither knows that a cacheable store is MEM-visible but not
yet committed** — which is exactly gate G3.

In the no-queue design this gets *simpler*, not harder: one flag, set when MEM
commits a cacheable store to the cache, cleared when that `rob_id` retires. One
bit replacing a queue-drain handshake. **Phase 1 deliverable**, because Phase 1
is where stores stop being gated on ROB commit.

---

## 3. Target architecture

```
MEM stage
  ├─ bsel_decoder ──────────────► wsel, aligned wdata     (unchanged)
  ├─ DMMU / PMA ────────────────► PAdr, is_dcacheable     (unchanged)
  ├─ cacheable  → cvw_core_adapter ► CVW cache            (direct, was via queue)
  └─ uncacheable → uc_state_q FSM                         (unchanged)

  MEM holds until ack.  No completed_q / committed_q / load queue.
```

Stores write the cache **in MEM, before ROB commit** — legal per §1, with the
interrupt boundary (§2) preventing a trap from being taken in front of a store
that is already architecturally visible.

---

## 4. Phases

### Phase 0 — Instrument the baseline (no RTL change)
Count cycles and committed stores on the current design so the regression after
Phase 3 is measured, not guessed. `rob_stcnt_i` (`csr_file.sv:44`) already
reports `{stores dispatched, stores committed}`.

### Phase 1 — Make MEM blocking, queues still present
Add `MEM_BLOCKING` define. Under it:
- Extend `lsu_stall_o` to hold MEM from request until `mem_ack_i | mem_err_i`.
- Force queue depth to 2 (`DEPTH=2` on `load_unit`/`store_unit`) — `DEPTH=1`
  gives `$clog2(1)=0` and zero-width pointers, which will not elaborate.
- Issue the store from `completed_q` the cycle it enters, not on ROB commit.
- Add the MEM-visible-store flag and wire it into `int_store_busy` (§2 warning).

This reaches the target *behaviour* while the queue RTL is still in place, so a
failure can be bisected against the old path. **Gate: full regression green.**

### Phase 2 — Adopt the CVW stall/flush contract, then bypass the queues

> **Approach change.** An earlier draft planned to rebuild the queue's
> guarantees outside the cache (`ld_ctx`, `ld_done_q`, a re-derived orphan
> tracker). Don't. The cache and the path to DDR are already CVW, and CVW's own
> LSU contract solves all three — it is currently **tied off** in our glue.
> Re-enable it instead of reimplementing it.

#### 2a. What is tied off today

| Wire | Now | CVW intent |
|---|---|---|
| `cvw_core_adapter`: `assign Stall = 1'b0;` | tied | external pipeline stall into the cache — **KEEP TIED**, see §6b V1 |
| `cvw_core_adapter`: `assign FlushStage = 1'b0;` | tied | abort this stage's access |
| `cvw_core_adapter`: `CacheCommitted` | read, then discarded ("informational … unused here") | past the point of no return |
| `data_path.sv:2605` `hptw_flush` | captured, consumed nowhere | CVW `HPTWFlushW`, OR'd into `LSUFlushW` (`lsu.sv:278`) — **must be wired**, §6b V2 |
| `cvw_cache_wrap:321-322`: `ahbcacheinterface(.Stall(1'b0), .Flush(1'b0))` | tied | `.Flush` prevents a bus transaction from starting — un-tie. `.Stall` **KEEP TIED**, §6b V1 |

`buscachefsm` already implements the flush behaviour — `if (~HRESETn \| Flush)
CurrState <= ADR_PHASE;` (`:85`), plus `Flush` gating on `HTRANS`, `HWRITE`,
`BeatCntEn`, `CaptureEn`. The logic exists and is disabled.

#### 2b. How this closes the three load gaps

| Gap | Fix |
|---|---|
| Re-trigger (`ld_done_q`) | Surface `CacheStall` as `lsu_stall` directly. Completion becomes *the cycle `CacheStall` drops*, which is the same edge `exe_mem_reg_en` releases — so MEM advances and the request signals change together. No done flag, exactly as Wally (`CacheStall → DCacheStallM → LSUStallM → StallW → GatedStallW → cache.Stall`). |
| Context latch (`ld_ctx`) | Nothing outlives the stall, so nothing needs latching. |
| Orphaned load (`load_orphaned_q`) | Drive `FlushStage` from `rob_flush_i \| trap`. The cache aborts its own in-flight access; the external tracker and its 2026-08-04 hang fix are deleted, not re-derived. |

#### 2c. The one thing that is genuinely new: `CacheCommitted`

A flush must **not** abort an access that has already been issued to AXI —
AR/R and AW/W/B must still drain or the interconnect wedges. This is exactly
what `CacheCommitted` is for, and it is already produced by the cache and
already wired to `w_CacheCommitted` in `cvw_cache_wrap`.

Required work:
1. Add `CacheStall` and `CacheCommitted` as **output ports** of
   `cvw_cache_wrap` (today both are internal `w_*` only).
2. Un-tie **`FlushStage` only** in `cvw_core_adapter`.
   **`Stall` stays `1'b0` — see §6b V1.** Routing the pipeline stall into it
   deadlocks the HPTW (`Stall` gates the cache SRAM enable, `cachefsm.sv:217`,
   and `hptw_stall → atomic_unit_stall → lsu_stall`). CVW needs `Stall` because
   its cache is fed straight from the pipeline; our adapter already holds the
   request in `C_ACTIVE` until `CacheStall` drops. CVW's own guard for this is
   `GatedStallW = StallW & ~SelHPTW` (`lsu.sv:228`) — we avoid the problem
   instead of replicating the guard.
3. Un-tie `.Flush` on the `ahbcacheinterface` instance
   (`cvw_cache_wrap:321-322`), gated by `~CacheCommitted` so a committed bus
   transaction is never aborted mid-burst. Leave its `.Stall(1'b0)` tied, for
   the same reason as step 2 — CVW passes `GatedStallW` there too (`lsu.sv:351,368`).
4. Fold `CacheCommitted` into `int_committed_busy` (`data_path.sv:6931`) — this
   is Wally's `CommittedM` role and it also covers the §2 `int_store_busy`
   obligation for cacheable stores. Note CVW's full form is
   `CommittedM = SelHPTW | DCacheCommittedM | BusCommittedM` (`lsu.sv:227`); the
   `SelHPTW` and MMIO terms are already present via `atomic_unit_stall`, so only
   `CacheCommitted` is new.
5. **Wire `hptw_flush` — see §6b V2.** It is captured at `data_path.sv:2605` and
   consumed nowhere. CVW's `LSUFlushW = HPTWFlushW | FlushW` (`lsu.sv:278`) feeds
   both `cache.FlushStage` and `ahbcacheinterface.Flush`; ours must too.

The single `FlushStage` driver, collecting §2c-bis and §6b:

```systemverilog
assign dcache_flush_stage = (exception_mem      // this access's own fault, recorded in MEM
                           | rob_flush_i        // branch redirect / ROB flush
                           | trap               // committed trap from another entry
                           | hptw_flush)        // HPTW abandons the walk   (V2)
                          & ~CacheCommitted;    // never abort a committed AXI burst
```

**Note:** AXI is less forgiving than the AHB this FSM was written for. Wally can
drop `HTRANS` in the address phase; we go through `cvw_ahb_to_memout` to AXI,
where an accepted `ARVALID`/`AWVALID` is a commitment. Step 3's `~CacheCommitted`
gate is what makes the difference, and it is the item to verify hardest.

#### 2c-bis. Fault handling — adopt the CVW model wholesale

##### How CVW does it

Every LSU fault is **combinational in M**, in the same cycle as the access.
There is no pre-check, no latching, no cancel path (`cvw-main/src/mmu/mmu.sv`):

```systemverilog
assign LoadPageFaultM       = TLBPageFault & ReadNoAmoAccessM;                    // :164
assign StoreAmoPageFaultM   = TLBPageFault & (WriteAccessM | (|CMOpM));           // :165
assign LoadAccessFaultM     = (PMALoadAccessFaultM | PMPLoadAccessFaultM | ...) & ~TLBMiss;   // :159
assign StoreAmoAccessFaultM = (PMAStoreAmoAccessFaultM | PMPStoreAmoAccessFaultM | ...) & ~TLBMiss; // :160
assign LoadMisalignedFaultM = DataMisalignedM & ReadNoAmoAccessM & MisalignedAllowedM;        // :149
```

`& ~TLBMiss` is the whole TLB-miss story: on a miss no fault is reported, the
HPTW runs, and the access replays.

**There is no gate that suppresses a faulting store's cache write.** The trap's
own flush is the suppression, in one combinational cycle:

```
TLB/PMA/PMP  →  LoadPageFaultM / StoreAmoAccessFaultM      (mmu.sv, combinational)
             →  ExceptionM                                  (trap.sv:85)
             →  TrapM = (ExceptionM & ~CommittedF) | InterruptM   (trap.sv:91)
             →  FlushWCause = TrapM & ~WFIInterruptedM      (hazard.sv:75)
             →  FlushW → LSUFlushW → cache FlushStage       (lsu.sv:278,333)
             →  SelectedWriteWordEn & ~FlushStage           (cacheway.sv:97)  ← WRITE KILLED
```

Interrupts are handled separately: `InterruptM = (|ValidIntsM) & InstrValidM &
(~wfiM | wfiW)`, *"suppress interrupt if the memory system has partially
processed a request"* (trap.sv:70) — our `int_boundary_ok` equivalent.

##### Why this is now available to us

Concordia's pre-check FSM exists for one reason, stated in its own comment
(`data_path.sv:3740`):

> *"The store commits BEFORE it is translated (proved: gating that commit starves
> the page walker — the LSU then has no address, lsu_va=0, and the walk loops
> forever)."*

**That circular dependency is a queue artifact.** The store commits from the ROB
→ enters `comm_q` → is issued → only *then* translated. With no queue the store
is translated in MEM *before* it commits, exactly like CVW, and the walker takes
its address from the frozen MEM stage. The circle does not exist.

Our `trap` is already the right shape —
`trap = (take_interrupt | exception_i) & ~dont_trap` (`csr_file.sv:1375`) vs CVW's
`TrapM = (ExceptionM & ~CommittedF) | InterruptM`.

##### Implementation

**Step 1 — route the trap into the cache.** Requires §2c (export `CacheStall` /
`CacheCommitted`, un-tie `FlushStage`):

```systemverilog
// cvw_core_adapter: was `assign FlushStage = 1'b0;`
assign FlushStage = flush_stage_i;                 // new input
// data_path: drive it
assign dcache_flush_stage = (exception_mem | rob_flush_i | trap) & ~CacheCommitted;
```

⚠ **`FlushStage` is for *foreign* flushes only.** An access's *own* fault never
reaches the cache: `mem_read_i` / `mem_write_i` are already fully fault-gated at
`data_path.sv:3305` (see step 2b), combinationally in MEM, and that gate is not
queue-dependent. `FlushStage` exists here solely for a trap or branch redirect
from *another* instruction arriving while this access is in flight — i.e. the job
`load_orphaned_q` does today.

⚠ **`exception_mem`, not `trap`, is the load-bearing term** for the one case
where the two overlap (a fault recorded in MEM whose trap is taken later). CVW takes
synchronous exceptions *in M* — `TrapM` is combinational from the fault
(`trap.sv:91`). **We take them at commit**: the fault is only *recorded* in MEM
(`rob_entries[rob_id_mem].exception <= exception_mem`, `rob.sv:599`) and taken
later via `commit_exception` → `csr_file.exception_i`. By then the store's access
has completed and MEM has advanced. Driving `FlushStage` from `trap` alone would
kill the write **one or more cycles too late**. `rob_flush_i | trap` still belong
there, for flushes caused by *other* instructions.

`cacheway.sv:97` then kills the write with no help from us. **Do not** also add a
`~precheck_fault_q` term to `dcache_wr_gated` — that was the stop-gap for keeping
the pre-check; with FlushStage live it is redundant.

**Step 2 — delete the pre-check FSM.** All of it:
`dmmu_serve_mem`, `precheck_done_q`, `precheck_clean_q`, `precheck_fault_q`,
`precheck_lpf_q`, `precheck_spf_q`, `precheck_laf_q`, `precheck_saf_q`,
`dprecheck_hold`, `dprecheck_st_pending`, `dprecheck_uc_block`, `precise_block_w`,
`dsettle`, and the `DPRECHECK` / `DFAULT_DEFER_EPC` / `STORE_FAULT_CANCEL`
ifdef families.

Fault signals simplify to the CVW form:

```systemverilog
// was: lpf_mem_eff = (LSULoadPageFaultM & dmmu_serve_mem) | precheck_lpf_q;
assign lpf_mem_eff = LSULoadPageFaultM;
assign spf_mem_eff = LSUStoreAmoPageFaultM;
```

The `& ~DTLBMissM` qualifier stays — it is CVW's `& ~TLBMiss`.

**Step 2a — give stores a completion signal.** Deleting `ROB_ST_READY` leaves
`rob.sv:403` with no way to retire a store: `lsu_rob_complete_comb` (`lsu.sv:837`)
covers loads, store-forward hits and AMO only. Add the store term:

```systemverilog
wire store_access_done = mem_write_req_mem & ~CacheStall & ~dfault_any_now;
assign lsu_rob_complete_comb = ... | store_access_done;
assign lsu_rob_id_comb       = store_access_done ? mem_rob_id_mem_i : ...;
```

A faulting store retires on its `exception` bit instead, via the existing
`rob_entries[head].exception` arm of `rob.sv:403` — unchanged.

**Step 2b — DO NOT TOUCH the MEM-stage fault gate or the misalign / bare-mode-PMA
path.** The `mem_read_i` / `mem_write_i` gating at `data_path.sv:3305` is
Concordia's *primary* fault suppression and is already the CVW pattern —
per its comment, *"a faulting access neither performs the memory op nor advances
the pipeline before the trap. Verified by exc_fault_matrix.S."* Likewise It looks like
pre-check machinery and is not. `ld_misalign_raw` / `st_misalign_raw`
(`data_path.sv:3429-3447`) and the `mem_stage_pma` instance are already the CVW
pattern — per their own comment, they *"fire combinationally before the LSU queue
is written, so [they] correctly gate mem_read_i / mem_write_i and raise the
exception in-stage."* They never depended on the queue. Unchanged.

(Note the CVW MMU's own `LoadMisalignedFaultM` / `StoreAmoMisalignedFaultM` are
left unconnected at both instantiations — `:1279`, `:2796` — so the hand-rolled
path is the live one.)

**Step 3 — keep HPTW fault re-attribution.** CVW routes the MMU's raw
`LSU*FaultM` through `hptw` (`lsu.sv:203-205`), which re-attributes them to
`LoadAccessFaultM` / `StoreAmoPageFaultM` / `HPTWInstr*FaultF` depending on whose
walk is in flight. We already have the equivalent (`hptw_instr_page_fault`,
`hptw_instr_access_fault`, `iwalk_pc_match`). **Unchanged** — it is orthogonal to
the queues.

**Step 4 — bus error.** `inport_error_o = w_inport_ack & (mo_err_hold_q |
(mem_out_ack_i & mem_out_error_i))` (`cvw_cache_wrap:396`) is qualified by the
ack pulse this plan deletes. Re-qualify on the `CacheStall` falling edge. CVW has
no counterpart (AHB `HRESP` is handled inside `buscachefsm`), so this one is ours
to get right.

##### Ordering constraint

Steps 1 and 2 must land **together, in the commit that removes the queue**.
Step 1 alone double-suppresses (harmless). Step 2 alone removes the only
suppression there is → silent wrong-path stores.

##### What this deletes

`DPRECHECK`, `DFAULT_DEFER_EPC`, `STORE_FAULT_CANCEL`, `st_cancel_i`,
`st_cancel_rob_id_i`, `st_cancel_rgen_i`, `st_head_busy_i`, plus the
`precise_block_w` MMIO-deadlock workaround and its "`is_dcacheable` is the real
discriminator" special case — that bug class cannot occur once the store is
translated before it commits.

#### 2d. Then bypass the queues
Drive `mem_addr_mem_o` / `mem_wdata_mem_o` / `mem_wsel_mem_o` straight from the
MEM-stage signals instead of the queue-head mux (`lsu.sv:730-753`).

**The AMO path keeps its queue routing until Phase 3.**
`mem_wsel_mem_o = amo_store_issue ? amo_st_bsel : st_bsel_out` (`lsu.sv:753`)
still reads `st_bsel_out` from `store_unit`, and `lsu_controller`'s `AMO_DRAIN`
state exists to drain the queues. Bypass the non-AMO leg only, or no AMO test
passes this phase's gate. Queues remain instantiated and are read by AMO alone.

#### 2d-0. VERIFIED IN RTL: the request-acceptance cycle must also stall

> Found while implementing `lsu_ql.sv` (2026-09-23) and confirmed by test: the
> ACT run went from TIMEOUT to PASS with this one change.

This plan said the MEM freeze *is* the request-hold mechanism, replacing the
queue's latch. True in steady state, but it omits the **entry** cycle. Something
must stall MEM *before* the LSU FSM knows a transaction exists:

```systemverilog
// WRONG — stall keyed off FSM state
assign lsu_stall_o = (txn_q == T_BUSY) | ...;
```

`T_IDLE` is the cycle in which the request is accepted and the context latched.
With stall low during it, MEM advances, and the next instruction's request is
dropped on the floor — its start condition is now blocked by `txn_q != T_IDLE`.
The access never issues and the load never writes back.

**Symptom to recognise:** the core spins on an indirect jump through a register
that stayed 0 (`jalr x0,x14,0` with `x14=0`), a few hundred instructions in.

```systemverilog
// RIGHT — stall from the moment the request appears until it completes
assign lsu_stall_o = ((req_ld_raw | req_st_raw) & ~ld_done_q)
                   | (txn_q == T_BUSY) | amo_active | (req_amo_raw & ~amo_done_q);
```

The old `lsu` never had this hazard because the queue absorbed the entry cycle:
`ld_valid_i` enqueued unconditionally and the controller issued later. Removing
the queue removes that absorption, so the stall must cover it explicitly.

**Two obligations in 2d:**

1. **HPTW replay — RESOLVED, no work needed.** An earlier draft called this the
   highest-risk item. It is not. `atomic_unit_stall` includes
   `hptw_stall | hptw_pipeline_stall` (`data_path.sv:6488`) and
   `exe_mem_reg_en` is gated by it (`pipeline_controller.sv:69`), so MEM is
   frozen for the whole walk. A store gated off by `DTLBMissM`
   (`dcache_wr_gated → 8'h00`) re-presents itself when the walk completes,
   because the MEM stage never moved. The queue was redundant here too.

1b. **`lsu_txn_busy` must be re-sourced.** The store pre-check gate is
   `dmmu_serve_mem = memop_in_mem & ~precheck_done_q & ~precheck_fault_q
   & ~uncached_stall & ~dsettle & ~lsu_txn_busy` (`data_path.sv:3697`), and
   `lsu_txn_busy_o = load_in_progress | store_in_progress | amo_active`
   (`lsu.sv:229`) — two of three are queue-controller state. Becomes
   `CacheStall | uncached_stall | amo_active`. Note `store_settled_o =
   ~w_CacheStall` (`cvw_cache_wrap:404`) already builds half of this.
2. **Store→load forwarding removal.** `st_fwd_hit`, `st_fwd_bsel_i`/
   `st_fwd_data_i` into `load_unit`, `fwd_hit_any_w`/`fwd_comp_all_w` out of
   `store_unit` (`lsu.sv:347`) and `STFWD_BSEL_NONZERO` all go.

   **Nothing replaces it.** Forwarding exists because a queued store's data is
   not yet in the cache; with a blocking MEM the store's ack precedes any
   younger load entering MEM, so the cache is always the source of truth.

   Note we do *not* need Wally's `StoreStallD`
   (`cvw-main/src/ieu/controller.sv:476`). That is a single-port SRAM structural
   hazard created by Wally launching the read from the E-stage address — the
   same hazard its `STATE_ADDRESS_SETUP` exists for. Our adapter's `C_IDLE`
   already sits between every pair of accesses and serialises them.

   Optional follow-on: `forwarding_unit.sv:72` forces the ROB path for a load in
   MEM "(data still in LSU queue)". That premise dies — the load has its data by
   end of MEM — so normal MEM/WB register forwarding becomes available. Correct
   either way; performance only.

### Phase 3 — Rewire AMO (do **not** rewrite it)

> ⚠ An earlier draft of this plan said to replace `amo_unit` with an inline RMW
> modelled on `cvw-main/src/lsu/atomic.sv`. **Do not do that.** It would discard
> three silicon-proven fixes that Wally's `atomic.sv` has no equivalent of:
> `AMO_W_ADDR2_FIX` (the `addr[2]` word select for `.w` AMOs — the cgroup_init
> refcount corruption, `amo_unit.sv` header comment), the F-A3 reservation-
> invalidate-on-trap required by Priv 1.12 §8.5 for Linux `cmpxchg`, and the
> documented hw_009 decision on LR/SC width matching. `amo_unit` is already
> correct and already blocking. Keep it.

**Most of the AMO path already matches the target model:**

| Property | Status |
|---|---|
| AMO stalls the pipeline for its whole duration | already — `amo_active_o` folds into `lsu_stall_o` (`lsu_controller.sv:156`) |
| AMO store bypasses the store queue | already — `AMO_STORE_WRITE` "Issue memory write directly (bypass store queue)" |
| AMO does not use the ROB store-commit path | already — `lsu_amo_set_store_o = 1'b0` (`lsu.sv:972`) |
| Reservation / trap-kill are queue-independent | already — keyed on `flush_i`, `trap_i`, `amo_state` |

**Three queue dependencies must be rewired:**

1. **Trigger.** `IDLE: if (amo_at_head_i && ld_has_entry_i && ...)` where
   `amo_at_head_i = ld_is_amo` = `load_unit.is_amo_o`, i.e. *the load-queue
   head*. Becomes "MEM holds a valid AMO".
2. **Retirement.** `ld_unqueue_o = amo_complete_o` (`lsu_controller.sv:143`) —
   the AMO retires by dequeuing from the load queue. Must instead drive
   `lsu_complete` / `lsu_rob_id` to the ROB and release the MEM stall.
3. **Operands.** `amo_op_i`, `rs2_data_i` and `addr_i` all come from the load-
   queue head (`amo_unit`'s own comment: "addr_i == ld_addr_o, stable through
   the AMO"; `store_aligner amo_store_alignment_unit` uses `ld_addr_o[2:0]`).
   Re-source from the MEM-stage registers. **This is safe precisely because
   `amo_active` stalls the pipeline** — MEM holds the AMO stable for the whole
   sequence, which is the same stability guarantee the queue was providing.

**Delete `AMO_DRAIN`.** It exists only to wait for `comm_empty_i` (committed
store queue empty). With no store queue there is nothing to drain; the state
becomes vacuous. Net simplification.

**Also deletable:** `lsu_st_direct_valid_o` (`lsu.sv:979`) — a deadlock escape
hatch for a full `comp_q`, which cannot exist without the queue.

---

#### 3a. The enabling fact

`amo_active` folds into `lsu_stall`, and `pipeline_controller.sv:68-70`:

```systemverilog
assign exe_mem_reg_en = core_running & ~( div_conflict | lsu_stall | atomic_unit_stall | ...);
assign mem_wb_reg_en  = core_running & ~(                lsu_stall | atomic_unit_stall | ...);
```

`lsu_stall` freezes **both** the EXE→MEM and MEM→WB registers. The MEM-stage
signals are therefore held stable for the entire AMO sequence — exactly the
guarantee the load queue was providing. The queue was a redundant latch.

Better still, the MEM-stage AMO operands are *already* LSU ports (`lsu.sv:27-30`):

```systemverilog
input logic                  is_amo_mem_i;
input logic [4:0]            amo_op_mem_i;
input logic [DATA_WIDTH-1:0] rs2_data_mem_i;
```

#### 3b. The substitution table

Every load-queue-head reference in the AMO path maps to a MEM-stage signal:

| Site | Today | Becomes |
|---|---|---|
| `lsu.sv:716,723` AMO ld/st phase addr | `ld_addr_o` | `amo_ctx.addr` |
| `lsu.sv:717,724` fun3 | `ld_funct3_o` | `amo_ctx.funct3` |
| `lsu.sv:357-360` `amo_st_bsel_decoder` | `ld_funct3_o`, `ld_addr_o[2:0]` | `amo_ctx.funct3`, `amo_ctx.addr[2:0]` |
| `lsu.sv:364-371` `amo_store_alignment_unit` | `ld_addr_o[2:0]`, `ld_funct3_o` | `amo_ctx.addr[2:0]`, `amo_ctx.funct3` |
| `lsu.sv:868` ROB id on completion | `ld_rob_id_o` | `amo_ctx.rob_id` |
| `lsu_controller.sv:211` trigger | `amo_at_head_i && ld_has_entry_i` | `is_amo_mem_i && mem_read_i && ~amo_done_q` — **`mem_read_i`, not `is_amo_mem_i` alone** (see 3c-ter) |
| `amo_unit.amo_op_i` / `rs2_data_i` / `addr_i` | load-queue head | `amo_ctx.*` |
| `lsu_controller.sv:143` retire | `ld_unqueue_o = amo_complete_o` | drop; `amo_complete` already drives `lsu_rob_complete_comb` (`lsu.sv:837`) |

#### 3c. Why a small AMO context register is unavoidable

**Do not read the MEM-stage signals combinationally throughout the sequence.**
`exe_mem_reg_clr` is *not* gated by `lsu_stall` (`pipeline_controller.sv:62`):

```systemverilog
assign exe_mem_reg_clr = div_conflict | core_halted | branch_hazard | sfencevmaM | fenceiM | trap | trap_ret;
```

A trap mid-AMO clears the EXE/MEM register **while the FSM is still running**.
`amo_killed_q` (`lsu_controller.sv:194`) correctly suppresses the write, but the
FSM still has to walk to `AMO_COMPLETE` and report a ROB id — which would by then
be garbage. Today the load queue still holds the entry, which is why this works.

**Therefore:** latch an AMO context on the `IDLE → AMO_LOAD` transition.

```systemverilog
// ~5 registers, latched once at AMO start, stable to AMO_COMPLETE
typedef struct packed {
  logic [ADDR_WIDTH-1:0] addr;
  logic [2:0]            funct3;
  logic [4:0]            op;
  logic [DATA_WIDTH-1:0] rs2;
  logic [ROB_BITS-1:0]   rob_id;
} amo_ctx_t;
```

This is a one-entry purpose-built latch, not a queue: no occupancy counters, no
head/tail, no `rob_id` recycling, no generation tags. It replaces both queues for
the AMO path. Note `amo_unit` already latches its own `stored_addr`, `result_ff`
and `computed_val_ff` — `amo_ctx` is the same pattern extended to the operands
the queue used to hold.

#### 3c-bis. `amo_done_q` — mandatory re-trigger guard

There is no `mem_valid` port; `is_amo_mem_i` is the only MEM-stage AMO signal.
Today `ld_unqueue_o = amo_complete_o` pops the queue, and *that* is what stops
the AMO re-firing. Remove it and after `AMO_COMPLETE` the FSM returns to IDLE
while `is_amo_mem_i` is still asserted (MEM has not advanced yet) → the AMO
re-triggers on the same instruction, forever.

Use the proven in-house pattern: `uc_done_q` in the uncached FSM exists for
precisely this — *"prevents the same MEM-stage instruction from re-firing UC"*
(`data_path.sv:4639`), set on completion and cleared when the MEM-stage rob_id
changes (`rob_id_mem != uc_busy_rob_id_q`, `:4672`).

```systemverilog
// set at AMO_COMPLETE, cleared when a different instruction reaches MEM
if (amo_state == AMO_COMPLETE)                    amo_done_q <= 1'b1;
else if (amo_done_q && (mem_rob_id_mem_i != amo_ctx.rob_id)) amo_done_q <= 1'b0;
```

Add this in Phase 3 **step 1**, alongside `amo_ctx` — it shares `amo_ctx.rob_id`.

#### 3c-ter. The AMO trigger MUST inherit the fault gate

`is_amo_mem_i` is a raw MEM-stage port with no fault qualification. Today the AMO
cannot start on a faulting access because its enqueue is
`ld_valid_i = mem_read_i & ~amo_active` (`lsu.sv:394`), and `mem_read_i` is the
fully fault-gated signal from `data_path.sv:3305`:

```systemverilog
.mem_read_i(mem_to_reg_req_mem & ~load_addr_malign_mem & ~store_amo_addr_malign_mem
            & ~load_access_fault_mem & ~lpf_mem_eff & ~flush_stale_mem
            & ~giveup_lsu_suppress & ~atomic_malign_mem),
```

Triggering on `is_amo_mem_i` alone would let a page-faulting or misaligned AMO
begin its read-modify-write. Gate the trigger on `mem_read_i` as well.

Note `~atomic_malign_mem` in that list: a misaligned AMO is suppressed there, not
in `amo_unit`. And `store_fault_cancel_mem` carries `& ~is_atomic_mem`
(`data_path.sv:3916`) — AMOs were *never* covered by the store-cancel path, so
nothing is lost when it is deleted.

#### 3c-quater. VERIFIED IN RTL: latch `amo_unit.wdata_o` before the store phase

> Found while implementing `lsu_ql.sv` (2026-09-23). Three symptoms, one cause:
> all 18 `Zaamo` ACT tests FAIL, both `Zalrsc` FAIL, and xv6 dies with
> `panic: release` (spinlocks are built on `amoswap`).

`amo_unit.wdata_o` is **combinational with a `'0` default** (`amo_unit.sv:183`).
It is only valid while the unit is in `EXECUTE` — or `IDLE`+`enable_i` for SC.
By the time the FSM reaches its store phase the unit has returned to IDLE, so
reading `wdata_o` there writes **zero to memory** for every AMO.

```systemverilog
// WRONG — reads wdata one state after it stopped being valid
store_aligner u_amo_store_align (.wdata(amo_u_wdata), ...);

// RIGHT — capture on the done edge, store from the latch
A_COMPUTE: if (amo_u_done) begin
    amo_wdata_q <= amo_u_wdata;    // still valid this cycle
    ...
end
store_aligner u_amo_store_align (.wdata(amo_wdata_q), ...);
```

The old `lsu` had exactly this latch (`amo_wdata_latched`). §3b's substitution
table lists the *address/funct3* sites to re-source but does not mention the
write-data latch, because it was reading as part of `amo_unit` rather than part
of the plumbing. **Add it to the §3c `amo_ctx` work: the AMO needs a write-data
latch as well as an operand context.**

#### 3d. Flush recovery

`lsu_controller.sv:112,170` use `amo_at_head_i` to recover from a flush
(`flush_prev && !amo_at_head_i && amo_state != IDLE`). The intent is "the AMO I
was working on is gone — reset the FSM". With no queue this becomes
`flush_prev && !is_amo_mem_i && amo_state != IDLE`, but **verify this against the
trap case above**: after `exe_mem_reg_clr`, `is_amo_mem_i` drops, which is the
correct trigger — but the FSM must still reach `AMO_COMPLETE` and retire the
`amo_ctx.rob_id` rather than abandoning it, or the ROB head wedges. This is the
same failure mode as a dropped `lsu_complete` (`rob.sv:343`).

#### 3e. Order within Phase 3

1. Add `amo_ctx` **and `amo_done_q`**; latch at AMO start. Leave everything else
   reading the queue. No behaviour change — gate: regression byte-identical.
2. Repoint the §3b table sites from `ld_*_o` to `amo_ctx.*`. Queue still
   instantiated, now unread by the AMO path.
3. Repoint the trigger to `is_amo_mem_i`; delete `AMO_DRAIN`.
4. Drop `ld_unqueue_o = amo_complete_o`.

Step 1 is the safety net: if steps 2-4 regress, the diff is small and the context
register is provably correct in isolation.

### Phase 4 — Delete
Remove `load_unit.sv`, `store_unit.sv`, `store_buffer.sv`, and from
`lsu_controller.sv` the `transaction_in_progress` FSM and unqueue logic.

---

## 5. What this deletes by construction

The entire store-loss bug class disappears. No `rob_id` recycling across a queue
handoff, no `completed_q → committed_q` transfer, and these become dead:

- `ROB_GEN_TAG` generation tags *for stores* (still needed for loads/mul/div
  completions into the ROB)
- `STQ_ROBUST`, `st_alive_i`, `st_rgen_i`, `commit_rgen_i`
- `STORE_FAULT_CANCEL`, `st_cancel_rob_id_i`, `st_cancel_rgen_i`
- `HPTW_STORE_ORDER_FIX` / `store_drained_o` — **replaced in two steps**:
  Phase 1 substitutes the one-bit MEM-visible-store flag of §2 (there is no
  `CacheCommitted` yet); Phase 2c step 4 then retires that flag in favour of
  `CacheCommitted`, which is the real CVW mechanism. Do not leave both wired.
- `ROB_ST_READY` and the `lsu_st_direct_valid` path in `rob.sv`

Deleted by the Phase 2 CVW-contract work (§2b, §2c-bis):

- the `data_path` handshake FSM `IDLE/WAIT_ACCEPT/WAIT_ACK/REQ_DONE` and
  `dummy_ack` (`data_path.sv:6165+`) — `CacheStall` replaces it
- `lsu_controller`'s `transaction_in_progress` / `load_in_progress` /
  `store_in_progress` FSM
- `load_orphaned_q`, `ld_flushed_now`, `orphan_match`, `orphan_rob_id_q` and the
  2026-08-04 hang fix — `FlushStage` makes the cache clean up its own access
- the whole pre-check family: `DPRECHECK`, `DFAULT_DEFER_EPC`, `dmmu_serve_mem`,
  `precheck_*_q`, `dprecheck_hold`, `dprecheck_st_pending`, `dprecheck_uc_block`,
  `precise_block_w`, `dsettle`
- store→load forwarding: `st_fwd_hit`, `st_fwd_bsel_i`, `st_fwd_data_i`,
  `fwd_hit_any_w`, `fwd_comp_all_w`, `STFWD_BSEL_NONZERO`
- `l2req_hold_active_w` / `L2REQ_HOLD_ON_STALL` — the frozen-request hold is now
  the MEM freeze itself
- `sfence_drain_stall` (`data_path.sv:6535`) — a pure store-queue drain
  (`sfencevmaM & ~lsu_store_drained`). `fencei_drain_stall` is unrelated and stays.

`rob_head_is_store_o` and the store-commit handshake in `rob.sv:819` also go:
a store's ROB entry can simply be marked complete in MEM like any other
instruction.

---

## 6. Correctness gates

| Gate | Check |
|---|---|
| G1 | `fence.i` / self-modifying-code test still passes (store visibility vs I$) |
| G2 | Page-fault on store: no cache write, correct `mtval`, correct `mepc` |
| G3 | Interrupt taken between a MEM-visible store and its ROB commit → store must survive |
| G4 | DTLB-miss store replays exactly once after the walk (Phase 2 obligation 1) |
| G5 | AMO: back-to-back `lr`/`sc`, reservation cleared across a trap (Priv 1.12 §8.5), `.w` AMO at `addr[2]==1` (the `AMO_W_ADDR2_FIX` case) |
| G5b | `amo_rdata_latched` still captures on the right ack edge (`lsu.sv:256-258`); re-check `AMO_RDATA_SETTLE` timing since Phase 1 changes when the ack lands relative to MEM |
| G6 | MMIO store ordering unchanged (UC FSM path untouched) |
| G7 | Linux boot to shell on silicon |
| G8 | Bus error on a cached load/store still raises an access fault after the ack pulse is removed (§2c-bis step 4) — no CVW template, verify from scratch |
| G9 | `FlushStage` timing: a store faulting in MEM must have its write killed *in the same cycle*, not at commit (§2c-bis step 1). A ROB-commit-gated trap is too late. |
| G10 | AXI abort semantics: a flush arriving after `ARVALID`/`AWVALID` is accepted must **not** abort — `~CacheCommitted` gate holds under back-to-back misses |
| G11 | Flush arriving mid-MMIO transaction (UC FSM, `uc_state_q`) — `FlushStage` does not reach it; verify the transaction still drains (§6b V4) |
| G12 | HPTW walk completes while the pipeline is stalled — proves `Stall` was left tied to 0 (§6b V1). A hang here is the deadlock. |

G3, G5 and G8 are the ones this plan actually risks. G4 (HPTW replay) is
resolved by the MEM freeze — see Phase 2d item 1 — but keep the gate as a
regression check.

---

## 6a. Bug class this plan is structurally blind to

Both defects found during implementation (§2d-0, §3c-quater) were
**validity-window** errors — a signal read one cycle outside the window in which
it holds meaning:

| Defect | Signal | Window |
|---|---|---|
| §2d-0 | `lsu_stall_o` | must cover the request-ACCEPTANCE cycle, not just `T_BUSY` |
| §3c-quater | `amo_unit.wdata_o` | valid only in `EXECUTE`; `'0` by the store phase |

Neither is visible to lint, elaboration, or static code reading — and this plan
was written entirely from static reading. The still-open items G8 (bus-error
re-qualification) and G10 (`~CacheCommitted` under back-to-back misses) are the
same shape, so expect them to need simulation and silicon rather than analysis.

---

## 6b. Verification against CVW — gaps found

Systematic pass over every `SelHPTW` / flush / committed mechanism in
`cvw-main/src/lsu/lsu.sv`, tested against this plan.

### V1 — DEADLOCK. Do **not** drive the adapter's `Stall` from the pipeline.

§2c previously said "un-tie `Stall` / `FlushStage`". The `Stall` half is wrong.

CVW drives `.Stall(GatedStallW & ~SelSpillE)` where
`GatedStallW = StallW & ~SelHPTW` (`lsu.sv:228,333`). That `~SelHPTW` exists for
exactly one reason: during an HPTW walk the *pipeline* is stalled, and feeding
that stall into the cache would freeze the very cache the walker is using.
`cachefsm.sv:217` makes it concrete — `Stall` gates the SRAM clock enable:

```systemverilog
assign CacheEn = (~Stall | StallConditions) | (CurrState != STATE_ACCESS) | reset | InvalidateCache;
```

In Concordia `hptw_stall → atomic_unit_stall → lsu_stall`. Routing that to
`Stall` without `~sel_hptw` **deadlocks**: walk stalls pipeline → pipeline stalls
cache → walker's access never completes.

**Resolution: keep `assign Stall = 1'b0;`.** We do not need it. CVW needs `Stall`
because its cache is fed directly from the pipeline and must be held when the
pipeline stalls for a *non-cache* reason. Our `cvw_core_adapter` already holds
the request in `C_ACTIVE` until `CacheStall` drops. Only `FlushStage` gets
un-tied.

### V2 — `FlushStage` must include the HPTW's own flush

CVW: `assign LSUFlushW = HPTWFlushW | FlushW;` (`lsu.sv:278`), and that is what
feeds both `cache.FlushStage` and `ahbcacheinterface.Flush`.

We already capture the signal — `.HPTWFlushW(hptw_flush)` (`data_path.sv:2605`) —
and **never consume it**. `hptw_flush` is declared at `:2382` and referenced
nowhere else. It is dead today; once `FlushStage` is live it becomes
load-bearing. Corrected driver:

```systemverilog
assign dcache_flush_stage = (exception_mem | rob_flush_i | trap | hptw_flush) & ~CacheCommitted;
```

### V3 — `sfence_drain_stall` dies with the queue

`sfence_drain_stall = sfencevmaM & ~lsu_store_drained` (`data_path.sv:6535`) is a
pure store-queue drain. Add to the §5 delete list. `fencei_drain_stall`
(`:4376`) is a different mechanism and **stays**.

### V4 — the uncached path has no `CacheCommitted` equivalent

CVW keeps two: `CommittedM = SelHPTW | DCacheCommittedM | BusCommittedM`
(`lsu.sv:227`). Our §2c folds in `CacheCommitted` only. For *interrupts* we are
covered — `uncached_stall` is already inside `atomic_unit_stall` →
`int_committed_busy`. But `FlushStage` does not reach the UC FSM at all (MMIO
bypasses the cache), so a flush arriving mid-MMIO-transaction is unprotected.
Pre-existing, not introduced here — but now it is the only unguarded abort path.
See gate G11.

### V5 — `DisableTranslation` parity (note only)

CVW: `SelHPTW | FlushDCacheM` (`:241`). Ours: `sel_hptw` alone
(`data_path.sv:2772`), because our fence.i drains at the wrapper
(`FENCEI_L1_DRAIN` / `fencei_l1_busy_o`) rather than through the MMU. Different
by design, unaffected by this plan. Do not "fix" it.

### Confirmed NOT gaps

- `CommittedM = SelHPTW | ...` — covered: `atomic_unit_stall` includes
  `hptw_stall`, and it feeds `int_committed_busy`.
- fence.i under the stall contract — `STATE_FLUSH` is in the `CacheStall` list
  (`cachefsm.sv:159`), so the pipeline stalls automatically.
- Back-to-back access SRAM hazard (`STATE_ADDRESS_SETUP`) — the adapter's
  `C_IDLE` already sits between every pair of accesses.
- CVW spill / `ZICCLSM` misaligned handling (`align.sv`, `SelSpillE`) — we fault
  on misaligned instead, so there is no spill path to replicate.
- `CMOpM` / Zicbom — not implemented here; `CacheCMOpM` ties to 0.

---

## 7. Expected cost

Every cacheable load and store stalls MEM 2 cycles on a hit (3 under
`CVW_DATA_DOREG`), plus full miss latency, with no background drain of committed
stores. Store-heavy code regresses most. Accepted.

Recovering it later is a separate project: feed `NextSet` from the EXE-stage
address and split the adapter across E/M, i.e. wire the cache the way Wally does.
