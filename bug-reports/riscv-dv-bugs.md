# riscv-dv (pyflow) bugs encountered

Versions tested: **riscv-dv** vendored copy at `riscv-dv/pygen/` (Google's Python port of riscv-dv). Python 3.11 + **pyvsc 0.9.4**. Pyflow generation runs as `python3 run.py --simulator pyflow --target rv64imac --test <name>`.

Project: [Concordia-2](https://github.com/mhammad059/Concordia-2) — RV64IMAC SoC. Bugs surfaced while bringing up Verilator regression with pyflow as the test generator (later replaced with rvgen — see separate `rvgen-bugs.md` for issues there).

---

## 1. Multiple constraint-solver compat issues with pyvsc 0.9.4

**Severity:** generation aborts with Python exceptions in stock setup.

### Symptoms

`pyflow` test generation under pyvsc 0.9.4 raises a variety of attribute / type / recursion errors during constraint solving across multiple test classes. Each requires its own try/except patch in user code.

### Files we had to patch (under `riscv-dv/pygen/pygen_src/`)

| File | Issue |
|------|-------|
| `riscv_amo_instr_lib.py` | constraint constructor expected by tests not supported by pyvsc 0.9.4 |
| `riscv_callstack_gen.py` | similar — recursion/constraint mismatch |
| `riscv_instr_stream.py` | constraint init fails on certain randomization patterns |
| `riscv_asm_program_gen.py` | unhandled exception in test prologue gen |
| `test/riscv_instr_base_test.py` | base-test setup needs try/except + recursion-limit bump (50000) to make it through |

Each was patched with a try/except fallback that catches the constraint-solver exception, reduces the constraint set, and retries. The full diff is on the `verilator_fix` branch.

### Suggested fixes

- **Pin a known-good pyvsc version** in `requirements.txt` (current public pyflow setup doesn't pin pyvsc; users get whatever pip resolves to and breakage varies).
- **Guard the constraint constructions** with version checks on pyvsc, or migrate to a constraint-solver-API that's stable across pyvsc versions.
- Update the riscv-dv docs to call out the pyvsc version dependency.

---

## 2. Pyflow constraint relaxations produce semantically broken assembly

**Severity:** generated tests can run forever, fill disk with multi-GB Spike traces, hang regression.

### Repro

`riscv_arithmetic_basic_test_3.S`, `_5.S`, `_8.S` (pyflow-generated, several different seeds): the generated assembly contains an **infinite loop without an exit condition** — typically a backward branch with the wrong predicate or an unconditional `jal` that returns to itself. When the test reaches that block it spins forever.

We observed:
- Spike took >1 hour per test before manual kill.
- Spike trace logs grew to **100+ GB** before disk filled.
- riscv-dv `compare` step waited on Spike forever — entire regression hung.

### Cause

When pyvsc constraint solving fails to find a satisfying assignment, `riscv_amo_instr_lib.py` / `riscv_instr_stream.py` (after our patches) fall back to a relaxed assignment. The fallback doesn't always preserve the test's structural invariants — specifically, it can produce branch sequences whose loop-exit is unreachable.

### Workarounds

1. **Wrap Spike with `timeout 60`** in the riscv-dv flow (caller-side defense). 60 seconds is plenty for any sane test.
2. Switch generators. We replaced pyflow with [rvgen](https://github.com/LogicX-Tatsu/rvgen) (pure-Python, no constraint solver, deterministic) and got 70/70 PASS at ITER=10 in ~52 seconds. See `rvgen-bugs.md` for the small set of issues we found there.

### Suggested fixes (riscv-dv)

- The pyflow-side constraint fallbacks should refuse to emit a test if the relaxation breaks structural invariants (better to report "couldn't generate" than to emit a hanging test).
- Add a soft-timeout per generated test so a runaway test in the regression doesn't take down the whole flow.
- Document the pyvsc compatibility requirement and the existence of these failure modes prominently.

---

## 3. Recursion limit too low for default targets

**Severity:** RecursionError aborts generation on RV64 targets.

`riscv-dv/pygen/pygen_src/test/riscv_instr_base_test.py` needs `sys.setrecursionlimit(50000)` (vs Python's default 1000) for RV64 targets to complete generation. Without it, deeply recursive constraint solving overruns the stack on `riscv_arithmetic_basic_test`, `riscv_jump_stress_test`, and `riscv_rand_jump_test` at moderate iteration counts.

Bumping the limit globally in the test base is a hack — the real fix is to refactor whichever recursive constraint construction is going that deep, or to memoize.

---

## Adjacent rough edges

- The **target naming convention** is inconsistent: rvgen ships `rv32imac` + `rv64imc` + `rv64imcb` but no `rv64imac`. riscv-dv pyflow has the same gap. We had to provide our own `rv64imac.yaml` for both. Adding rv64imac to the canonical target list would cover the most common open-source RV64 SoC profile.
- The **Spike compare flow** has no per-test sandbox: failed tests can corrupt the working dir's `trace_*.csv` files. We added per-iteration scratch dirs as a workaround in our riscv-dv/Makefile.

---

## Project context

- **Concordia-2:** RV64IMAC SoC. https://github.com/mhammad059/Concordia-2
- **Vendored riscv-dv:** `riscv-dv/pygen/` — Google's Python port.
- **Setup that surfaced the issues:** Python 3.11, pyvsc 0.9.4 (whatever pip resolved at setup time), Verilator 5.028, Spike from `/opt/riscv/bin/`.
- **Migration path that worked:** moved to rvgen (`RVGEN=1` is the default when `VERILATOR=1` in our riscv-dv/Makefile). Pyflow retained as `RVGEN=0` fallback but not recommended.
- **Workarounds documented in:** CLAUDE.md Common Issue #18.
