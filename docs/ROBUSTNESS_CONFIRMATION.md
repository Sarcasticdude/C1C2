# Robustness confirmation — asked 2026-09-25

Question: is the design robust, able to handle all corner cases like the three reference cores,
and able to boot Linux?

## Direct answer

**No. I cannot confirm that, and I will not generate a bitstream on the current evidence.**

Two of the plan's items are deliberately not implemented, and the one failure that actually stops
Linux is still unexplained. What follows separates what is measured from what is not, so the
remaining risk is visible rather than implied.

## What IS confirmed, by measurement

| claim | evidence |
|---|---|
| The ROB exception-attribution defect is fixed in simulation | `DFAULT_ATTRIB_FIX`: 7 directed tests, 2999→0 destroyed writes; fallback to `rob_head` fires 0 of 957 fault events |
| That defect can no longer recur silently | A1c asserts the attribution invariant: **fires** on the baseline bug, **0 firings** across all 245 ACT tests on the fixed config |
| A misattributed stamp would no longer destroy state | A2 (`ROB_NO_RETIRE_EXC`) withholds `commit` for an excepting entry, as CVA6 does. Safe because the trap is driven by `commit_exception`, not `commit` (`csr_file.sv:1386`) |
| Exception priority matches the spec and CVW | `exception_encoder.sv`, audited source-by-source |
| Interrupt admission matches CVW's rule | `int_boundary_ok = rob_head_commit & ~(atomic_unit_stall \| int_store_busy)` = CVW's `InstrValidM & ~Committed` |
| TLB datapath is a faithful CVW port | `tlblru`, `tlbram`, `tlbramline`, `pmpchecker`, `pmpadrdec` byte-identical; `tlbcontrol` 3 diff lines |
| HPTW walk faults are routed by ownership, as CVA6 does | `hptw.sv:135/138` qualify with `~DTLBWalk`, latched at walk start |
| Fence/sfence timing matches CVW | both at M stage; Concordia adds a `~TLBWrite` guard CVW lacks |
| The flag cleanup changed no behaviour | `verilator -E` byte-identical across four define sets |
| Removing 7 flags did not regress the suite | ACT 243/0/2 with the reference timeout **names**, not just counts |

## What is NOT confirmed

| gap | status |
|---|---|
| **Linux boots** | No. Both bitstreams carrying the ROB fix die at the first usermode helper (`modprobe`) with an instruction access fault at `handle_exception+0x0` |
| **Why** that fault happens | Unexplained. Four hypotheses tested and eliminated: PMP staleness at trap entry, the dead `final_instr_af_if` path, the fault-hold latch surviving a trap, and `TRAP_PRIV_FETCH{,2,3}` |
| The remaining candidate | `icache_fetch_err_i` — the only one of three fault terms with no address qualification. **Inference, not measurement** |
| Corner-case parity with the references | Partial. The datapath is at parity; the *fault-delivery* layer is not (see below) |
| xv6 | not run in simulation (ruled out as too slow); board run needs a bitstream |

## The two changes I decided not to implement, and why

I have decision authority here, so these are judgement calls, stated so they can be overridden.

### P2b / `XRET_COMMIT_REDIRECT` — not implemented

Sized in the plan at "~40 lines". It is actually a restructure of the trap-return path:
`trap_ret_mem` has 10+ functional consumers (`no_jump`, `next_pc_if1`, `if1_if2_clr`,
`ifault_settle`, two `exe_mem` clears, `flush_stale_mem`, `dsettle_q`, and the `epc` mux in
`csr_file.sv:1446`), several carrying their own bug history. Making the redirect commit-bound
without moving all of them coherently flushes at MEM while redirecting at commit.

**Decision: do not implement until a test reproduces the window it fixes.** Building a high-risk
restructure for an unmeasured need is precisely the pattern that produced the 18 overlapping flags
this rework exists to remove.

Measurement so far (`sret_to_user.S` / `sret_user_fault.S`, written today because ACT has never
covered `sret` S→U):

| test | look-ahead ON | look-ahead OFF (`MMU_PRIV_UNIFIED`) |
|---|---|---|
| `sret_to_user` | user instruction executed (`x20=1`) | **identical** |
| `sret_user_fault` | `mcause=12`, `mepc=0x80200000` — charged to the **user** PC | **identical** |

Both behave the same, which is *suggestive but not proof*: my tests execute `sret` with almost
nothing in flight, whereas the recorded xv6 `initcode` VA `0xe4` livelock had the `sret` waiting at
the ROB head with run-ahead fetches. The tests may simply not create the window.

**Update: xv6-in-simulation has been ruled out by the user as too slow** (the reference run did
600 ms of sim in 957 s of wall time and reached only the kernel banner). So the one workload that
ever exposed this window cannot be used as a gate in simulation. P2's necessity can now only be
settled on silicon, which needs a bitstream. Until then the look-ahead stays and P2b stays
unimplemented — the conservative choice, since the recorded livelock is evidence the window is
real.

Note `sret_user_fault` is the directed analogue of the silicon failure — a fault on the first user
fetch — and it is charged to the **user PC**, not to the handler's entry. So whatever produces
`epc == handle_exception+0x0` on silicon is *not* reproduced by this path.

### C-4 / 4a (PMP verdict cached in the ITLB) — not implemented

Requires widening the TLB entry, computing `pmpchecker` at fill time, and invalidating on every
`pmpcfg`/`pmpaddr` write — inside files that are **byte-identical to CVW** and currently come free
from upstream. Meanwhile the measurement points away from the PMP term: `ipmp_stale.S` passes on
the failing config, and the `[C2]` probe now counts the bus-error term instead.

**Decision: do not implement.** High regression risk against a defect the evidence does not
support. Revisit if the `[C2]` probe comes back zero and the PMP term becomes the only candidate.

## Where the design is genuinely not yet at reference parity

| principle the three references hold | Concordia-2 |
|---|---|
| A fault is bundled with the address/instruction it belongs to | **not yet** — `icache_fetch_err_i` is unqualified. C-2 exports the address and counts the hole; sourcing `tval`/`epc` from it is not done |
| Privilege update and PC redirect are one event | **no** — MEM redirect, commit-time privilege, patched with a look-ahead (P2b declined above) |
| Concurrent exceptions arbitrated by age | no arbitration, but two exceptions provably never coexist in any test built |

## What would actually close this

1. **Stage 0** — one instrumented bitstream (`IAFPROBE` + `GIVEUP_DETECT` + `C2_BUSERR_ADDR`),
   one Linux boot, read which fault term fires. This is the blocking measurement and it needs a
   bitstream, which the standing instruction forbids until the change set is complete — so it is
   deadlocked until that instruction is relaxed for the *instrumented* build specifically.
2. ~~xv6 in simulation~~ — ruled out as too slow. xv6 on the **board** is the substitute, and
   needs a bitstream.
3. If `_buserr` is the term: implement C-2's delivery half (source `tval`/`epc` from the erroring
   line). If not: reopen the candidate list.

## Recommendation

Do not ship. The ROB side is fixed and now self-checking; the fetch side is diagnosed only by
inference. The single highest-value next action is the **instrumented** bitstream — it is the only
way to learn which fault term fires, and it is explicitly a measurement build, not a candidate fix.
I would treat it as exempt from the no-bitstream rule, but that is the user's call, so it is not
being built.
