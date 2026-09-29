# Dead-flag cleanup — 2026-09-23

Removes 8 RTL macros that **nothing anywhere can define**, plus their guarded code.
Net: **-99 lines** across 6 files. Emitted RTL is provably unchanged.

## What was removed

| Flag | Sites | Why it was dead |
|---|---|---|
| `SFENCE_BUGGY` | data_path.sv:1121 | Self-described *"POSITIVE CONTROL (TB-only): re-enable the ORIGINAL BUGGY sfence form"*. Nothing set it; the fixed one-shot in the `else` is what ships. |
| `RED_NO_LDBASE` | data_path.sv:1931 | *"gate-SDF auipc-drop repro ONLY"* — a concluded experiment. |
| `HPTW_NOCUT` | data_path.sv:2587 | HPTW path experiment. |
| `DPRECHECK_NOHOLD` | data_path.sv:3369 | DPRECHECK hold-disable experiment. |
| `COMPLETE_WB_GUARD` | rob.sv:626 | Superseded by `STQ_ROBUST`, which implements the same `{in-range, valid, !complete}` guard and **is** in the shipped define set. |
| `ROBSTALL_FAST` | rob.sv:428 | Sim-only `ROBSTALL_LIMIT` override (1024 vs production 1048576). Its sibling `ROBSTALL_INJECT_*` family no longer exists in the RTL at all. |
| `STFWD_DISABLE` | lsu.sv ×4, lsu_controller.sv ×2 | Store-forwarding disable knob. Removed the `fwd_hold_i` port on **both** sides (declaration + connection), so no pin count changes. |
| `DM_RST_DECOUPLE` | soc_top.sv:3310, tb_mig_top.sv:4356 | Debug-reset decoupling experiment; the `else` (baseline) arm is what ships. |

`run_synthesis_y2.tcl:1237` had a comment referencing the now-nonexistent
`ROBSTALL_FAST` / `ROBSTALL_INJECT_*` family; it was updated, not deleted.

### Three of these were intentional hooks, not debris

`SFENCE_BUGGY`, `ROBSTALL_FAST` and `DM_RST_DECOUPLE` were deliberately-authored
knobs rather than leftovers — a positive control for a fixed bug, a sim-only
threshold override, and an experiment with a matching tb arm carrying three
`jcheck`s. A repo-wide survey (`*.tcl`, `*.sh`, `Makefile*`, `*.f`, `*.vc`, `*.do`,
`*.py`, plus every `` `define `` in the RTL) confirmed **nothing anywhere sets them**,
so they were unreachable and are removed under the "unused" criterion. They are
called out separately here so they can be restored deliberately if wanted; the
other five are unambiguous debris.

## Rollback

`docs/flag_cleanup_2026-09-23_revert.patch` reverts exactly this cleanup and
nothing else (the working tree carries unrelated uncommitted work, so `git diff`
is not a clean rollback for it):

    patch -R -p1 < docs/flag_cleanup_2026-09-23_revert.patch

The patch is **pure deletion except for a single added line** —
`` `ifdef STQ_ROBUST ``, the `elsif`→`ifdef` promotion — which is itself a compact
proof that no other logic was rewritten.

## What was deliberately KEPT

These are *also* never-settable, but each is a **candidate fix for a documented
defect**, not a concluded experiment. They are dormant fixes, not dead code:

- `MRET_PRIV_DATA_FIX`, `MRET_PRIV_FETCH_FIX2` — MRET privilege handling
- `REFIRE_GATE_FIX` — *"ANTI-REFIRE ONE-SHOT (2026-07-31)"*, mirrors the sfence one-shot
- `TRAPFLUSH_PREV_FIX` — the `trap_flush_prev` stale-MEM defect fix
- `RVC_RESERVED_TRAP` — *"AUDIT-FIX RVC-M1"*: C.ADDI4SPN with nzimm==0 is RESERVED

## Why this cleanup is safe (the verification that a previous attempt lacked)

A prior cleanup **deleted the verified bug-1 fix (`STQ_ROBUST`)** because its
generic remover tracked `else`/`elsif` with a single marker that the trailing
`else` overwrote. That failure mode is specifically defended against here.

1. **No generic remover.** An explicit, hand-verified edit list with `assert`s on
   every `ifdef`/`else`/`endif` anchor line before mutation. Edits applied
   bottom-up per file so earlier spans don't shift later ones.
2. **The one `elsif` chain was special-cased.** `COMPLETE_WB_GUARD` is
   `ifdef COMPLETE_WB_GUARD / elsif STQ_ROBUST / else / endif`. Handled as:
   delete arm A only, then **rewrite** `` `elsif STQ_ROBUST `` → `` `ifdef STQ_ROBUST ``.
   Verified after the fact by indentation: the surviving arm's continuation line
   is at 48 spaces (the STQ_ROBUST arm), not 40 (the deleted arm).
3. **Preprocessed-identity sweep, non-vacuous.** `verilator -E` over all 6 touched
   files under **all 25 filelist define sets** (150 comparisons), comparing emitted
   code with `` `line `` directives stripped: **0 diffs, 0 empty outputs**.
   The empty-output check matters: 3 spans sit behind `ROBSTALL_CLASS` /
   `STFWD_BSEL_NONZERO`, which are OFF in the shipped set — under that set alone the
   comparison would have passed while proving nothing. Under `ROBSTALL_CLASS`,
   rob.sv's emitted code grows 303→381 lines, confirming the region is live.
4. **Every surviving arm confirmed present** in emitted code in at least one config,
   so no span was dark in all of them.
5. **Lint gates at baseline**: implicit nets 2/2, missing pins 14/14.
6. **Full Verilator elaboration + compile: 0 errors.**
7. **Functional regression, all PASSED, 0 stale LSU completions**:
   `b_pfcow`, `b_pfrawf`, `b_pffencei`, `b_pfad`, `b_pfcopy`, `pfcopy_sim`.
8. **`fwd_hold_i` has zero remaining references repo-wide**, and `lsu_controller`
   is instantiated exactly once (`lsu.sv:670`) — so removing the port from both
   the declaration and the connection cannot have orphaned a site in a file
   outside the elaborated filelist.
9. **ACT 243 regression: 243 / 243 PASSED, 0 TEST FAILED** (2026-09-23 18:11).
   (A raw `grep -L` over the log dir shows 34 files without a PASS line; those are
   `trace_core_*.log` instruction-trace artifacts emitted by `+define+tracer`, not
   result logs. 243 result logs, all passing.)

## Note

`verilator.f` is a 4-define stub; the real sim define set is `filelist_ctw.f` (119
defines). `filelist_ctw.f` does not list `soc/debug/commit_trace_writer.sv`, which
Vivado auto-finds but Verilator needs explicitly — a pre-existing gap, unrelated to
this cleanup, worked around here by appending that file for the verification build.
