# Flag cleanup 2026-09-25 — fetch-side / MMU privilege

Prerequisite for `FETCH_MMU_REWORK_PLAN.md`. Revert with
`docs/FLAG_CLEANUP_2026-09-25.revert.patch`.

## Removed

| flag | why it was removed | evidence |
|---|---|---|
| `TRAP_PRIV_FETCH` | v1 substituted a predicted privilege for **every** fetch in the window; regressed `sv39_exceptions_{U,S}mode` | measured, `run_synthesis_y2.tcl` notes |
| `TRAP_PRIV_FETCH2` | commit-bound disarm; still regressed | measured |
| `TRAP_PRIV_FETCH3` | no substitution + scoped mask. `out_combo` (md5 `140da45585a8`) carried all three and failed **identically** to `out_dfafix` | on-silicon, 2026-09-25 |
| `MRET_PRIV_FETCH_FIX` | `out_iaf2` (md5 `6d97526d`) produced no printk at all | on-silicon |
| `MRET_PRIV_DATA_FIX` | its own comment states it is inert without `MRET_PRIV_FETCH_FIX`; never enabled in any filelist | code-read |
| `IMMU_PMP_COHERENT` | re-inserts the csr_file PMP CARRY4 cascade into the fetch path — the back-edge the registered cut exists to break | documented abandonment |
| `IMMU_PMP_PA_MATCH` | written 2026-09-25 against the wrong term; evidence points at `icache_fetch_err_i`, not the PMP path | see `IAF_HANDLE_EXCEPTION.md` |

Also removed: `wire trap_entry_af_mask = 1'b0;` — constant-zero residue of
`TRAP_PRIV_FETCH3`. Its two uses `(instr_access_fault_if & ~trap_entry_af_mask)` simplified to
`instr_access_fault_if`. Logically identical.

## Lines removed

| file | lines |
|---|---|
| `soc/core/data_path.sv` | 201 (+ ~60 lines of stale comment replaced by 9) |
| `soc/core/csr_file.sv` | 10 |
| `soc/core/mmu/mmu.sv` | 31 (+ 2 comment blocks rewritten) |
| `soc/tb/tb_mig_top.sv` | 5 (`[WEDGE_WD]` block referencing removed signals) |
| `run_synthesis_y2.tcl` | 13 |
| `wrap_combo.tcl` / `wrap_tpf3.tcl` / `wrap_lsu_iaf2.tcl` | 3 / 3 / 2 |
| 11 experiment filelists | 21 `+define+` lines |

## Stale comments removed

These documented code that no longer exists and would mislead a reader into thinking a fix is
present:

- the 26-line `MRET_PRIV_FETCH_FIX` rationale (the mret M→{S,U} race) → 4-line pointer
- the 27-line `MRET_PRIV_DATA_FIX` rationale (the D-side analog) → 5-line pointer
- `mmu.sv` "timing-safe alternative to `IMMU_PMP_COHERENT`" → reworded, and now states plainly
  that the gate does **not** check operand correspondence (open item D4)
- `mmu.sv` `IMMU_PMP_COHERENT` block that actually preceded **D-side** code → rewritten to
  describe what that code does, citing CVW `mmu.sv:124` and CVA6 `pmp/src/pmp.sv`
- one line in the `SRET_PRIV_FETCH` block referring to a comment that is now gone

The measured facts in those blocks are preserved in `FETCH_MMU_REWORK_PLAN.md` (D2/D4), so
nothing is lost — only the false implication that the fixes are in the design.

## Verification

Per the `ifdef-cleanup-recipe`: explicit edit list, **every** `ifdef`/`else`/`endif` anchor
asserted before mutating, applied bottom-up per file, no generic remover. No candidate sat in an
`ifdef/elsif` chain (checked explicitly — that is what once deleted `STQ_ROBUST`).

Nesting handled: `TRAP_PRIV_FETCH`'s if-arm contained `TRAP_PRIV_FETCH2`/`3`, and
`MRET_PRIV_DATA_FIX` contained `MRET_PRIV_FETCH_FIX`; removing the outer blocks removed the
nested ones, and each `else`-arm (the live baseline code) was kept.

`verilator -E` before/after, blank lines and `` `line `` directives stripped, across four define
sets (`pmpq`, `suppress`, `dfafix`, `ctw`; 30189/30300/30318/30862 lines, non-empty):

- After flag removal alone: **byte-identical** in all four.
- After the comment cleanup: the **only** diff is the `& ~1'b0` simplification shown above, in
  all four — and it sits in `final_instr_af_if`, which is dead code whenever
  `IFAULT_DELIVER_FIX` is set (it is set in every shipped filelist).

Gates: Verilator build `rc=0`; ACT 245 in progress, must be **243 PASS / 0 FAIL / 2 TIMEOUT**
with the same two timeout names (`priv_Sv_sv39_nleaf_pte_DAU_{S,U}mode`).

## Kept deliberately

| flag | why |
|---|---|
| `SRET_PRIV_FETCH` | **live in baseline**; without it xv6 livelocks on `initcode` VA `0xe4`. It is the D2 defect, but removing it needs P2b (one-event redirect) first |
| `DFAULT_PRECISE` | off and not load-bearing, but it is a working implementation of BOOM's unsafe-until-proven-safe invariant that P2/P4 may reuse |
| `IMMU_PMP_TLBMISS_Q` | live in baseline; the registered cut stays until P4a |
| `DFC_BASE`, `DFALLBACK_DBG`, `MMUPRIV_PROBE`, `IAFPROBE`, `GIVEUP_DETECT` | measurement infrastructure; stage 0 of the plan needs them |
