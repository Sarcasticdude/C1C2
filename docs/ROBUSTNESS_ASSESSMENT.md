# Robustness assessment, 2026-09-25

Scored against `FETCH_MMU_REWORK_PLAN.md`. Every rating is anchored to a measurement; where
nothing was measured that is stated instead of guessed.

## 1. The finding that dominates everything else

| path | live concurrent assertions |
|---|---|
| `soc/core/rob/rob.sv` | 4 SVA properties — **all behind `ifdef FORMAL`, which is OFF in every shipped filelist** |
| `soc/core/mmu/mmu.sv` | **0** (the one `assert` hit is the word in a comment) |
| `soc/core/data_path.sv` | **0** real assertions; 41 mentions in comments only |

The design runs with **no** self-checking on the ROB, MMU or fetch paths. That is the mechanical
reason a silently discarded register write survived 245 ACT tests, four bitstreams and several
Linux bring-ups: nothing in the design was capable of objecting.

No amount of added test count compensates for this. A test can only fail on state it observes;
the destroyed write was observable only as a wrong value thousands of instructions later, inside
ld.so.

## 2. Scorecard

Rating: **A** verified by measurement · **B** verified by construction/code-read · **C** plausible
but unmeasured · **D** known gap.

| area | rating | evidence |
|---|---|---|
| TLB datapath | **A** | `tlblru`, `tlbram`, `tlbramline`, `pmpchecker`, `pmpadrdec` byte-identical to CVW; `tlbcontrol` 3 diff lines |
| D-side PMP timing | **A** | combinational on live PA/access-type under `PMP_DATA_FAULT_ENFORCE` — CVW/CVA6 parity |
| HPTW walk ownership | **A** | `hptw.sv:135/138` qualify with `~DTLBWalk`, latched at walk start (CVA6 `walking_instr`) |
| ROB exception attribution | **B** | `DFAULT_ATTRIB_FIX` takes 7 directed tests 2999→0; fallback fires 0/957; **but off in baseline and unvalidated on silicon** |
| ACT regression gate | **A** | 243/0/2 with timeout names compared, not just counts |
| Flag hygiene | **A** | 7 dead flags removed; `verilator -E` byte-identical across 4 define sets |
| I-side PMP staleness | **D** | registered PA+privilege, gated only by stale `TLBMiss_q`, no operand-correspondence check |
| Fetch-fault attribution | **D** | `icache_fetch_err_i` ORed in with no address qualification |
| Excepting entry retires | **D** | unique to Concordia among all four cores; converts misattribution into corruption |
| Self-checking / assertions | **D** | see §1 |
| `sret` S→U coverage | **D** | ACT enters U via `mret` only — stated in `data_path.sv:1206` |
| Concurrent-exception arbitration | **C** | no arbitration, but two exceptions never coexist in any test built |
| Silicon Linux | **D** | dies at `modprobe`, cause unexplained |

**Overall: the datapath is in good shape; the fault-reporting and self-checking layers are not.**
Every A/B above is a datapath or parity result. Every D is about how a fault is addressed,
delivered, or detected.

## 3. Why the same class of error kept recurring

Four mechanisms, all evidenced this session:

| # | mechanism | evidence |
|---|---|---|
| 1 | **No detection.** Faults were attributed wrongly and nothing checked | §1 |
| 2 | **An active masking layer.** `DFAULT_DEFER_EPC` overrode the reported PC with the faulting instruction's own, so `mepc`/`mcause`/`mtval` were all *correct* and one trap fired per fault. Every trap-level check passed while a register write was destroyed | `robgap_epc.S`: 0 bad `mepc` of 2000, 1999 destroyed writes **in the same log** |
| 3 | **Local patching of a structural problem.** 18 flags on these paths; `TRAP_PRIV_FETCH` and `IMMU_PMP_COHERENT` were both abandoned *after regressing* | `FLAG_CLEANUP_2026-09-25.md` |
| 4 | **A structural coverage hole.** The path the failure sits on (`sret` S→U, first userspace program) is exercised by no test | `data_path.sv:1206` |

Mechanism 2 is the most important and the least obvious: the design contained a feature whose
effect was to make a real defect look like correct behaviour.

## 4. What the plan changes — guarantees vs mitigations

Distinguish the two. A *guarantee* fires deterministically; a *mitigation* reduces likelihood.

| plan item | type | effect on recurrence |
|---|---|---|
| **A1** assertions (BOOM `rob.scala:440`) | **guarantee** | Fires on iteration 1 of `auipc_pf.S` under baseline. Converts this entire class from silent to loud. Two lines, sim-only, no silicon risk |
| **A2** do-not-retire an excepting entry (CVA6 `commit_stage.sv:170`) | **guarantee** | Even with a wrong stamp, the victim's result is no longer destroyed — the machine traps and re-fetches. Removes the corruption *outcome*, not just the cause |
| **B2** delete the deferral + EPC override | **guarantee** | Removes masking mechanism 2 at the source. A future misattribution can no longer look precise |
| **C-2** bundle the fault with its address | **guarantee** | Misattribution becomes structurally impossible on the fetch path, as in CVA6 |
| **C-3/C-4** one privilege source; PMP verdict in ITLB | mitigation | Removes windows; correctness still depends on the surrounding logic |
| **C-1** `IWALK_EXACT` | mitigation | Narrows a measured 61,769-cycle window; **0** faults observed inside it, so no measured effect |
| test debt (`sret` S→U) | mitigation | Closes hole 4 for one path; says nothing about other uncovered paths |

Four of the seven are guarantees rather than probability reductions. That is the substantive
answer to "will it come back": for **this** defect class, after A1+A2+B2, recurrence is not a
probability — a recurrence is *detected deterministically* and its worst outcome is a spurious
trap rather than silent corruption.

## 5. Honest residual risk

| risk | why it remains |
|---|---|
| The `modprobe` fault is unexplained | Four hypotheses tested and eliminated. Until stage 0 identifies the term, no claim about silicon correctness is supportable — regardless of design quality |
| A1/A2/B2 are **not implemented** | The plan describes them; only `IWALK_EXACT` is written. Current robustness is the "before" column |
| Assertions cover what someone thought to assert | A1 catches the known invariant. An unknown invariant is still unguarded |
| ACT cannot reach timing-dependent silicon bugs | The store-loss and ld.so bugs both needed silicon. ACT is a regression gate, not a discovery tool |
| `DFAULT_PRECISE`'s hold releases on fault *detection* | Measured: 2999→2999 standalone. B-3 must widen it or B2 does not work |

## 6. Bottom line

- **Datapath robustness: high**, and verifiable — large parts are byte-identical to CVW.
- **Fault-reporting robustness: low**, and this is where every open defect sits.
- **Detection robustness: currently near zero**, and this is the cheapest thing to fix.
- **Chance the same class recurs *silently* after A1+A2+B2: very low**, because those three are
  detection/outcome guarantees rather than mitigations.
- **Chance a *new* defect appears in an uncovered path: unchanged** until the coverage holes
  close. The `sret` S→U hole is the one known example; there is no basis for assuming it is the
  only one.

Recommended order, by value per unit of risk: **A1 → A2 → B-3 → B2 → C-2**. A1 and A2 are cheap,
sim-only, and would have caught this session's defect on day one.
