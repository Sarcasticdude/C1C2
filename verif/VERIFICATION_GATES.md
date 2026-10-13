# Verification gates (mandatory for every RTL change)

A **gate** is the fixed set of checks below. An RTL change is accepted only when every required gate
passes **on the exact commit that is shipped**: any RTL edit after a gate run restarts the gate.
This applies to every person and agent changing the RTL. Owner decision, 2026-10-04.

## Rules
1. **Counts are part of the result.** Every result line states how many programs/seeds actually ran
   and how many were expected. A suite that ran fewer than its minimum is **INCOMPLETE**, never PASS.
   (Lesson: a riscv-dv "PASS" on 2 programs hid that 8 of 11 tests never generated a program.)
2. **Same inputs as the baseline.** Lock-step and random suites compare against results of the
   unmodified RTL (`verif` baseline) on the same programs; every difference is explained in
   `KNOWN_DIFFERENCES.md` or is a failure.
3. **A defect in the original core is claimed only with a reproducer on the unmodified RTL**
   (DEFECT_LOG evidence levels).
4. **Every new rule gets a check that would fail without it** (directed test, assertion or formal
   property) and a mutant/negative control showing that check fails on broken RTL.
5. **Coincidences need directed bias.** Random stimulus alone does not count as coverage for a
   same-cycle corner (e.g. redirect on an errored refill); add a forced scenario and report how many
   times it occurred.
6. **Independent review before sign-off** (one Codex + one Opus reviewer, read-only), then a re-run of
   the gates on the final commit.

## Tiers (owner, 2026-10-04): coverage, not volume
More random programs are not better unless they reach something new.
- **Smoke** (every RTL edit): a coverage-selected subset of each random suite (the fewest programs that
  together reach the full set's coverage bins, chosen with `fetchcov.py` / riscv-dv coverage), plus all
  directed tests. Target: under ~30 min.
- **Full** (sign-off of a step): every suite at its minimum count, once, on the commit that ships.
- **Empty coverage bin**: write a directed test or extend the generator; do not add seeds.
Status: the subset selection is to be built (next phase); until then the full set runs at sign-off.

## Gates and minimums

| gate | command | minimum | required for |
|---|---|---|---|
| G1 build | `build_sim.sh` (+ Vivado build for board work) | 0 errors; new warnings explained | every change |
| G2 board start-up flow | `board_flow.sh` | PASS | every change |
| G3 riscv-tests | `riscv_tests.sh` | 114 tests, identical to baseline test by test | every change |
| G4 Spike lock-step | `lockstep_suite.sh` on riscv-tests + `tests/**` directed | identical to baseline; all directed PASS | every change |
| G5 fetch random | `fetchgen_suite.sh <out> 20 1` | 160 programs, all PASS | every change |
| G6 riscv-dv | VCS-generated programs in `verif/generated/` (git-excluded) run with `dv_vcs_run.sh` + integrity checks (end path, trap causes, body coverage) | **13 base + 5 privileged tests x 100** for a release (PMP-enabled target); smoke subset per edit | release / step |
| G7 debug halt stress | `debug/halt_suite.sh` | halt_div, 3 seeds x 2 densities, all PASS | every change |
| G8 unit + formal (touched units) | `unit/ifu/run_v2b.sh`, `mutate_v2b.sh`, `formal/ifu_v2b` (`sby prove cover`, `mutate.sh`) | all seeds PASS, proof + covers PASS, every mutant killed | change in the unit |
| G9 PMU audit | `cycle_audit.py --v2-hw` (CoreMark, Dhrystone, nettle-aes) | ALL PASS | every change |
| G10 board | `bench` campaign (27 images) + Linux boot to login | same CRCs/instret, conservation PASS, Linux to runlevel 5 | release |
| G11 timing/area | routed build + `timing/` out-of-context run | WNS/LUT reported vs previous | every change touching logic |

## Current state of G6 (honest)
The repo's riscv-dv Python generator is an incomplete port (missing streams, a half-ported loop stream,
reserved-register and exclusion bugs; partial fixes on branch `verif/riscv-dv`). The reference
SystemVerilog generator runs on the owner's VCS machine: `~/ChipXPRT/riscv-dv-vcs-gen*/gen_vcs_all.sh`
(team `concordia2` target; PMP enabled because the core implements PMP; `riscv-dv/test/` restored from
`1f9cac1^`). Generated sets (1300 base + 500 privileged programs) live in `verif/generated/`
(git-excluded via `.git/info/exclude`) and are reused.

**Pass quality of the current sets (2026-10-05):** the sets were generated before the riscv-dv stack-step fix
(`verif/riscv-dv` `6384df8`), so the trap tests (`ebreak`, `ebreak_debug_mode`, `illegal_instr`,
`page_table_exception`, part of `sfence_exception`) end at their first or second trap, and `invalid_csr`
contains no invalid CSR access (see `KNOWN_DIFFERENCES.md`). The arithmetic, jump, loop, AMO, MMU, PMP-less
random and privileged random tests are unaffected (normal end, body coverage 50-100%). **Next regeneration on
the VCS machine uses the fixed bundles**; until then G6 counts as run, with that coverage limit stated.
