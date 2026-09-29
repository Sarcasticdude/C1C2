# Executable spec — fetch/MMU/ROB rework

Companion to `FETCH_MMU_REWORK_PLAN.md`. The plan says *what and why*; this says *exactly what to
change*, and verifies the result instruction-by-instruction before any RTL is written.

## 0. Gaps closed since the plan (measured 2026-09-25)

| gap | resolution |
|---|---|
| C-2 prerequisite: can the L2 report the erroring line address? | **Yes.** `l2_cache_outport.sv:700` `read_addr_q` latches the refill base address and is already exported as `dbg_rf_araddr_o:93`. C-2 is a port addition, not new logic |
| A2: is a trap still guaranteed if `commit` is withheld? | **Yes.** `csr_file.sv:1386  trap = (take_interrupt \| exception_i) & ~dont_trap`, with `exception_i = commit_exception` (`data_path.sv:7153`). `dont_trap` is an external debug input, independent of `commit`. Asserting `commit_exception` while withholding `commit` still traps |
| B-3: what releases the `DFAULT_PRECISE` hold? | **The naive condition is measured to deadlock.** See §1 |
| Is "dies at Btrfs loaded" diagnostic? | **No.** `modprobe`, the kernel's first usermode helper, launches right after Btrfs registers. Two unrelated bugs both stall there because that is simply where userspace begins. Stop treating the location as a fingerprint |

## 1. B-3 — the corrected hold condition  *(the pivot; previous form is known-broken)*

`data_path.sv:3689` records a measured failure of exactly the approach the plan proposed:

> *"MEASURED: gating release on `precheck_done_q|precheck_fault_q` alone deadlocks. The pre-check
> only advances while `dmmu_serve_mem` holds, and that is suppressed by `uncached_stall`; an
> UNCACHED (MMIO) store therefore NEVER resolves its pre-check... Linux does MMIO constantly and
> stalled dead at "Btrfs loaded" -- twice, with and without a counter bound."*

So the release condition must never wait on something that can fail to arrive. The current code
solves half of it with `is_dcacheable` (an uncached store is not a pre-check candidate, so it is
never held). What remains broken is the *other* end: the hold releases on `~precheck_fault_q`,
i.e. the instant the fault is **detected**, so the store is not still at the head when the fault
is **delivered**. Measured consequence: `DFAULT_PRECISE` standalone leaves `auipc_pf.S` at
2999/3000.

**Spec.** Follow BOOM's model, which the existing comment already names: an entry is unsafe until
an explicit clear that always eventually arrives (`lsu_clr_unsafe`). Replace the negated-pending
release with an explicit delivered flag.

```systemverilog
// set when the deferred fault is actually STAMPED into this memop's own ROB entry
logic dfault_delivered_q;
always_ff @(posedge clk or negedge reset_n)
  if (!reset_n)                                 dfault_delivered_q <= 1'b0;
  else if (mem_wb_reg_en | mem_wb_reg_clr)      dfault_delivered_q <= 1'b0;  // memop left MEM
  else if (exception_mem & dfault_fire)         dfault_delivered_q <= 1'b1;  // stamp happened

wire precise_block_w = memop_in_mem & mem_write_req_mem
                     & is_dcacheable                 // never hold an uncached/MMIO store
                     & ~precheck_clean_q             // resolved clean  -> release
                     & ~dfault_delivered_q;          // fault delivered -> release
```

**Termination argument (required before implementing).** For a cacheable memop in MEM exactly one
of three things happens, and each releases the hold:
1. the pre-check resolves clean → `precheck_clean_q` → release;
2. the pre-check faults → the fault is stamped → `dfault_delivered_q` → release;
3. the memop is flushed out of MEM → `mem_wb_reg_clr` → both flags clear and `memop_in_mem` drops.

No path waits on `dmmu_serve_mem` continuing to advance, which is what deadlocked before.
Uncached stores are excluded by `is_dcacheable`, so the MMIO circular wait cannot recur.

**Gate.** `auipc_pf.S` must reach **0** mismatches with `DFAULT_ATTRIB_FIX` **off**. If it does,
`dfault_fire`, `pf_q`, `dfault_pc_q`, `DFAULT_DEFER_EPC` and `DFAULT_ATTRIB_FIX` are all deletable
(B2). If it does not, the deferral stays and only B2's later steps are dropped.
Deadlock watch: `[HB]` max consecutive head-hold must stay bounded (currently 3), and one Linux
boot must pass "Btrfs loaded" — that is the exact signature the earlier attempt failed on.

## 2. A1 — ROB exception-stamp assertions  *(sim only)*

```systemverilog
`ifdef ROB_ASSERT
  // the stamped entry must exist
  a_exc_entry_valid: assert property (@(posedge clk) disable iff (!reset_n)
    exception_mem |-> rob_entries[rob_id_mem].valid);
  // BOOM rob.scala:440 -- an entry that already produced its result cannot later except
  a_exc_entry_unsafe: assert property (@(posedge clk) disable iff (!reset_n)
    (exception_mem && !rob_entries[rob_id_mem].is_store) |->
      !rob_entries[rob_id_mem].complete);
`endif
```

`a_exc_entry_unsafe` fires on iteration 1 of `auipc_pf.S` under the baseline. Note the four
pre-existing `ROB_ASSERT` invariants do **not** catch this (measured: 2999 destroyed writes, none
fired) — they cover occupancy, the valid window, completion-not-dropped and complete-is-sticky.

## 3. A2 — do not retire an excepting entry

```systemverilog
if (head_ready && !head_blocked) begin
  commit_exception      = rob_entries[head].exception;   // OUTSIDE the commit branch
  commit_exception_code = rob_entries[head].exception_code;
  commit_exception_pc   = rob_entries[head].pc;
  commit_mtval          = rob_entries[head].mtval_value;
  if (!rob_entries[head].exception) begin
    commit     = 1'b1;
    commit_reg = rob_entries[head].reg_write;
    ...
  end                                                    // else: no commit, no rd write
end
```

Safe per §0 Q2: the trap is driven by `commit_exception`, not by `commit`. The entry is removed by
the existing whole-ROB trap flush (`rob.sv:538`), not by a commit.

**Risk to gate.** `commit` also drives `rob_head` advance, RST release (`rst.sv:87`) and store
retirement. Required checks: `[HB]`-style bounded-hold counter; `noprog_forward_progress`
(`data_path.sv:6181`) must still be satisfied; ACT + xv6 + 1 Linux boot.

## 4. C-2 — bundle the fetch fault with its address

```systemverilog
typedef struct packed { logic valid; logic [5:0] cause; logic [63:0] tval; } ifault_t;
```

Carried in the IF1→IF2→ID pipeline registers beside the PC. Producers:

| producer | `tval` source |
|---|---|
| IMMU permission/PMA/PMP | the VA it checked (`hptw_pcspill`) |
| HPTW (I-walk, `~DTLBWalk`) | `iptw_vaddr_stable` |
| I$ bus error `icache_fetch_err_i` | **`read_addr_q`** from `l2_cache_outport` (new port; §0 Q1) |

Delivery compares nothing. `ifault_settle`, `af_if1_hold_q` and `iwalk_pc_match` all become
removable.

## 5. Instruction-wise verification

Every architectural trap source in RV64IMAC, with where it is detected, whether an instruction
identity accompanies it today, and what the rework changes. **Ready** = correct today.

| cause | trap | raised by | detected | identity carried today | after rework | covering test |
|---|---|---|---|---|---|---|
| 0 | instr addr misaligned | any fetch | IF | PC in pipeline reg | ready | n/a (RVC: impossible) |
| 1 | instr access fault | any fetch | IF | **no** — `icache_fetch_err_i` unqualified | C-2 bundles `read_addr_q` | `ipmp_stale.S`, `iaf_buserr.S` |
| 1 | instr access fault (I-walk) | any fetch | HPTW | `iwalk_pc_match` (page-granular) | C-1 exact, then C-2 bundles | ACT sv39 |
| 2 | illegal instruction | any | ID/EXE | PC in pipeline reg | ready | ACT `Zicsr`, `ExceptionsU` |
| 3 | breakpoint | `ebreak` | ID | PC in pipeline reg | ready | ACT `ExceptionsS` |
| 4 | load addr misaligned | `LB..LD` | MEM | `rob_id_mem` | ready | ACT `ExceptionsU` |
| 5 | load access fault | `LB..LD` | MEM | `rob_id_mem`, or `rob_head` if deferred | B-3/B2 remove the deferral | `robgap_age3.S` |
| 6 | store/AMO addr misaligned | `SB..SD`, AMO | MEM | `rob_id_mem` | ready | ACT `ExceptionsU` |
| 7 | store/AMO access fault | `SB..SD`, AMO | MEM | `rob_id_mem`, or `rob_head` if deferred | B-3/B2 | `robgap_epc.S` |
| 8/9/11 | ecall U/S/M | `ecall` | ID | PC in pipeline reg | ready | ACT `ExceptionsU/S/Sm` |
| 12 | instr page fault | any fetch | IF or HPTW | same as cause 1 | C-1 + C-2 | ACT sv39 |
| 13 | load page fault | `LB..LD` | MEM | **`rob_head` when deferred** | B-3/B2 | `auipc_pf.S`, `robgap_age3.S` |
| 15 | store/AMO page fault | `SB..SD`, AMO | MEM | **`rob_head` when deferred** | B-3/B2 | `auipc_pf.S`, `pfsuppress.S`, `robgap_coincide.S` |
| int 1/5/9 | S sw/timer/ext | async | commit | `int_boundary_ok` | ready | ACT `InterruptsSm` |
| int 3/7/11 | M sw/timer/ext | async | commit | `int_boundary_ok` | ready | ACT `InterruptsSm` |

Non-trapping instructions that redirect or change state, checked for the same identity property:

| instruction | effect | identity today | verdict |
|---|---|---|---|
| `BEQ..BGEU`, `JAL`, `JALR` | PC redirect at MEM | shares `rob_id_mem` | hygiene (A3); measured unreachable inside the fault window (`[DFCB] branch/xret=0`) |
| `MRET`, `SRET` | redirect + privilege change | shares `rob_id_mem`; privilege look-ahead on `sret` S→U | **C-3/P2b**; `sret` S→U **untested** — see §6 |
| `FENCE.I` | I$ invalidate + refetch at MEM | shares `rob_id_mem` | ready (CVW parity), hygiene only |
| `SFENCE.VMA` | TLB flush + refetch at MEM | shares `rob_id_mem` | ready (CVW parity + extra `~TLBWrite` guard) |
| `CSRRW/S/C` on `satp` | translation change | `satp_wr_mem` joins the redirect | ready |
| `WFI` | stall until interrupt | `int_boundary_ok` | ready |
| `LR/SC`, AMO | reservation + RMW | `lsu_amo_rob_id` carries its own id | ready |
| `MUL/DIV` | long latency, no trap | `rob_id` on writeback | ready (`complete_wb` guard is open but 0 clobbers measured) |

**Coverage conclusion.** Of the 16 architectural trap sources, 11 are already correct. The five
that are not (causes 1, 5, 7, 12, 13, 15 — the fetch faults and the deferred memory faults) are
exactly what C-1/C-2 and B-3/B2 address. No trap source is left unhandled by the plan, and no plan
item exists without a trap source it serves.

## 6. Test debt that must exist before C-3

| test | covers | why it does not exist |
|---|---|---|
| `sret_to_user.S` | `sret` S→U, first user fetch of a U page, both MMU verdicts across the boundary | ACT enters U via `mret` only (`data_path.sv:1206`) |
| `sret_user_fault.S` | `sret` S→U where the first user instruction page-faults and access-faults | same |
| `mmio_store_hold.S` | an uncached store at the ROB head under `DFAULT_PRECISE` — the exact MMIO deadlock measured at `data_path.sv:3689` | never written; the deadlock was found on silicon |

`mmio_store_hold.S` is mandatory before B-3: it is the regression test for the failure that killed
the previous attempt.

## 7. Sizing

| item | RTL | new tests | sim runs | silicon |
|---|---|---|---|---|
| ROB_ASSERT default-on | 1 filelist line | — | ACT | no |
| A1 | ~10 lines | — | ACT | no |
| A2 | ~15 lines, `rob.sv` commit block | — | ACT + xv6 | 1 boot |
| B-3 | ~12 lines + 1 flag | `mmio_store_hold.S` | ACT + 7 ROB tests | 1 boot |
| B2 | deletes ~120 lines, 5 flags | — | ACT + 7 ROB tests | 1 boot |
| C-1 | done | — | done | no |
| C-2 | ~60 lines + 1 L2 port | — | ACT + `iaf_buserr.S` | 1 boot |
| C-3/P2b | ~40 lines, redirect path | 2 `sret` tests | ACT + xv6 | 1 boot |
| C-4 | ~50 lines, ITLB entry + invalidate | — | ACT + timing | 1 boot |

## 8. Can this boot Linux?

Honest answer: **the plan is necessary but not provably sufficient.**

Sufficient-for-Linux would require that the `modprobe` instruction access fault is one of the
defects listed. It is not yet known to be. Four hypotheses have been tested and eliminated
(PMP staleness at trap entry, the dead `final_instr_af_if` path, the hold latch surviving a trap,
`TRAP_PRIV_FETCH`). The remaining candidate is the unqualified `icache_fetch_err_i`, which C-2
fixes — but that is inference, not measurement.

Therefore **stage 0 stays a blocking prerequisite**: one bitstream with `IAFPROBE` +
`GIVEUP_DETECT` + `MMUPRIV_PROBE`, one Linux boot, read CSR `0xFC0[1]` and
`dbg_iaf_term_{pmapmp,buserr,hptw}`. If `_buserr` is the term, C-2 is the fix and the plan is
sufficient. If it is not, a new item is required and the ordering changes.

Implementation may begin on items that are correct independently of that answer — ROB_ASSERT, A1,
A2, and `mmio_store_hold.S` — because each is a guarantee or a test, not a bet on the diagnosis.
B-3 onward should wait for stage 0.


## 9. Sizing corrections (measured 2026-09-25, while implementing)

Two plan items were badly under-sized. Correcting them here rather than discovering it mid-change.

### P2b / `XRET_COMMIT_REDIRECT` — sized "~40 lines", actually a path restructure

Making the xret redirect commit-bound is not one condition. `trap_ret_mem` has **10+ functional
consumers** that must move coherently, or the pipeline flushes at MEM while the redirect happens
at commit:

| consumer | line | role |
|---|---|---|
| `no_jump` | 983/985 | PC-select enable |
| `next_pc_if1` | 994 | the redirect itself |
| `if1_if2_clr` | 1282 | IF1→IF2 flush |
| `ifault_settle_q` / `ifault_settle` | 1375-1376 | fetch-fault settle window |
| `exe_mem` clear | 2909/2911 | EXE→MEM flush |
| `flush_stale_mem` | 2928 | stale-MEM tracking |
| `dsettle_q` | 3696 | D-side settle window |
| `epc` mux | `csr_file.sv:1446` | `trap_mret_mem ? mepc : sepc` |

Several carry their own bug history (`VCS-XZ-FIX`, `flush_stale_mem`). This is the riskiest item
in the plan and needs its own session with the `sret` tests as the gate — not a bolt-on.

### C-4 / 4a (PMP verdict cached in the ITLB) — touches pristine CVW files

`tlblru.sv`, `tlbram.sv`, `tlbramline.sv`, `pmpchecker.sv`, `pmpadrdec.sv` are **byte-identical to
CVW**. Caching a per-entry PMP verdict means widening the TLB entry, computing `pmpchecker` at
fill time, and invalidating on every `pmpcfg`/`pmpaddr` write. That is a TLB restructure of files
we currently get for free from an upstream reference, and the measurement does **not** point at
the PMP term (the evidence points at `icache_fetch_err_i`). Deferred on value, not difficulty.

### What was implemented instead: P2 alone, as a measurement

`MMU_PRIV_UNIFIED` sets `immu_priv_pretrap = immu_priv_base`, removing the sret S→U look-ahead
without commit-binding the redirect. That is deliberately *not* a shipping configuration — it is
the experiment that answers whether P2b is required:

| `sret_to_user.S` with `MMU_PRIV_UNIFIED` | conclusion |
|---|---|
| fails (spurious fault on the first user fetch) | the look-ahead is load-bearing; **P2b is required** and P2 cannot ship alone |
| passes | the look-ahead is dead weight; P2 can ship without P2b |

The recorded xv6 `initcode` VA `0xe4` livelock predicts the first outcome. Either way the answer
is measured in one sim run instead of assumed.
