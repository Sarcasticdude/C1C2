# rvgen bugs encountered

Versions tested: **rvgen** at HEAD of [LogicX-Tatsu/rvgen](https://github.com/LogicX-Tatsu/rvgen) (cloned via `rvgen-patches/setup.sh`). Python 3.11 (bootstrapped via `uv`), PyYAML only — no constraint solver. Used as the default Verilator-flow test generator (`RVGEN=1` when `VERILATOR=1`).

Project: [Concordia-2](https://github.com/mhammad059/Concordia-2) — RV64IMAC SoC. Found these while ramping up the rvgen-driven Verilator regression. Our local patches live under `rvgen-patches/`.

---

## 1. `LrScInstrStream.build()` allows `dest == base`, breaking LR/SC tests

**Severity:** generated `riscv_amo_test` mismatches Spike on a misaligned-AMO trap. Reproducible on stock targets (RV32A or RV64A).

### Repro

Run `riscv_amo_test` with `RVGEN=1` and ITER ≥ 10 against any RV64IMAC core. Several seeds (we saw it on iter 0 specifically) emit assembly where the LR's `rd` and `rs1` are the same register:

```asm
# generated (offending)
lr.w  x10, (x10)         # dest == base
sc.w  x11, x12, (x10)    # rs1 was the loaded value, not the original address
```

After the LR, `x10` holds the **loaded data**, not the original effective address. The SC then uses `x10` as a base address and writes to a now-arbitrary location — usually triggering a misaligned-store-AMO fault, occasionally writing into instruction memory.

### Root cause

In `rvgen/instr/stream/amo.py` (or wherever `LrScInstrStream` lives — varies by rvgen version), the random-register draw for `dest`/`status` doesn't exclude `base`. Patch:

```diff
-rd_pool = ALL_REGS
+rd_pool = ALL_REGS - {base}
 dest = random.choice(rd_pool)
 ...
-status_pool = ALL_REGS
+status_pool = ALL_REGS - {base}
 status = random.choice(status_pool)
```

Our patch is at `rvgen-patches/0001-amo-streams-distinct-base-dest.patch`. With it applied, `riscv_amo_test` PASSES at ITER=10 (10/10) on the same seed range that previously failed.

### Suggested fix

Apply the patch upstream. The constraint "LR's dest must differ from its base" is universally true for any test that wants the SC to work — there's no scenario where the current behavior is intended.

---

## 2. Missing `rv64imac` target

**Severity:** No stock target for the most common open-source RV64 SoC profile; users must supply their own.

### What rvgen ships

- `rv32imac` ✓
- `rv64imc` ✓
- `rv64imcb` ✓ (with bitmanip)
- `rv64gc` ✓
- ... but **no `rv64imac`**.

### Why this matters

The minimal RV64 profile that supports Linux requires `IMAC + Zicsr + Zifencei` (atomics for OpenSBI / kernel locking, compressed for kernel image size). It's the natural default for embedded RV64 SoCs that don't need the F/D extensions. Most academic / open-source RV64 cores target this profile (BOOM v3 small config, CVA6-mini, our Concordia-2, etc.).

### Workaround

Supply a user target via `--user_dir <path>/user/targets/`:

```yaml
# rvgen-patches/rv64imac.yaml
target: rv64imac
isa: rv64imac
xlen: 64
support_unaligned_load_store: true
# ...same shape as the stock rv64imc target plus the A extension
```

`rvgen-patches/setup.sh` copies this into `rvgen/user/targets/rv64imac.yaml`. Then `rvgen --target rv64imac --user_dir rvgen/user ...` works.

### Suggested fix

Add `rv64imac` to rvgen's stock target set. Its definition is essentially `rv64imc` + the A-extension instruction list copied from `rv32imac`.

---

## Adjacent rough edges

- **`--help_targets` doesn't show user targets** unless you also pass `--user_dir`. Reasonable, but confusing for first-time users — a smoke test for "is rvgen usable" prints the built-in target list and the user's freshly-added `rv64imac.yaml` won't appear unless they remember the `--user_dir` flag. Either auto-detect a `./user/` adjacent to the rvgen install, or document the flag prominently in `--help`.
- **Setup is fiddly without `uv`**. rvgen requires Python 3.11+, and on systems with older Python defaults the install fails silently in confusing ways (`pip install -e .` against a 3.9 interpreter "succeeds" but produces a broken venv). The `rvgen-patches/setup.sh` we wrote uses `uv` to bootstrap 3.11 specifically because pip alone doesn't surface the version mismatch cleanly. Worth either pinning Python in `pyproject.toml` strictly, or adding a setup script that uses `uv` to upstream rvgen.

---

## What's good (in case the maintainer reads the bugs section first)

For context on why we picked rvgen over pyflow:

| | rvgen | pyflow (riscv-dv) |
|-|-------|-------------------|
| Setup | `bash rvgen-patches/setup.sh` (1 min) | pyvsc compat fixups (4 files patched) + recursion-limit bump |
| Python | 3.11+, PyYAML only | 3.x, pyvsc 0.9.4, pandas, ... |
| 70/70 ITER=10 wallclock | **~52 s** | ~90 s after fixups |
| Failure mode | clean (regenerates) | constraint relaxations sometimes emit hanging assembly |
| Code complexity | small, readable | large, reflective |

We default `RVGEN=1` for our Verilator regression and keep pyflow as `RVGEN=0` fallback. After fixing the two bugs above, rvgen has been the better tool for our use case.

---

## Project context

- **Concordia-2:** RV64IMAC SoC. https://github.com/mhammad059/Concordia-2
- **rvgen integration:** `riscv-dv/Makefile` invokes rvgen when `RVGEN=1` (default for `VERILATOR=1` flow). Patches under `rvgen-patches/`.
- **Workarounds documented in:** CLAUDE.md Common Issue #25.
