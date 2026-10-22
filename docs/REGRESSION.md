# Regression

## Run it

```bash
scripts/regress_full.sh /path/to/an/output/dir      # about 2 h on a many-core machine
```

The script does three things:
1. Builds the simulator once.
2. Runs every suite in parallel.
3. Runs trapsafe last.

It prints one line per suite at the end. Notes:
- The output directory can be anywhere, but use a disk with a few GB free.
- To run only some suites, set `SUITES`, e.g. `SUITES="dma sdcard"`.
- To run one test, use `scripts/regress.py --test <name>`.

## What it uses

All tests and their configuration are in this repository.

| Suite | Tests | Where |
|---|---:|---|
| act | 312 | `tests/act/elfs` (RISC-V architectural tests, prebuilt) |
| rvtests | 114 | `tests/riscv-tests/isa` |
| dv | 13 | `tests/dv` (riscv-dv programs, compared against Sail with `tests/dv/sail.json` and `scripts/cosim.py`) |
| dtest2 | 70 | `tests/directed/dtest2` |
| lsuq | 18 | `tests/directed/lsulq` |
| trapsafe | 10 | `tests/directed/lsu_ql_trapsafe` |
| dma | 1 | `tests/directed/dma` |
| sdcard | 3 | `verif/sdcard/soc` |
| bootrom, sdboot, dhrystone | 11 | `src/soc/core/rom_gate1.S`, `stage1/`, `tests/benchmarks/dhrystone` |

These files make up the configuration:
- `src/filelist_ver.f`: the simulation file list. It also sets the testbench switches.
- `src/verilator_bootrom.f`: the boot-ROM simulator.
- `src/m150_sdnative_defines.txt`: the only define, `C2_SAIL_COUNTER_COMPAT`. It makes `mcycle`/`minstret` count like Sail. The design itself needs no defines.
- `scripts/regress.py`: suites, waivers and checks.

## Tools it needs (not in the repository)

The Sail reference simulator for the dv suite **is** in the repository: `tools/sail/sail_riscv_sim`
(0.13.1, needs only glibc; see `tools/sail/README.txt`). `$SAIL` overrides it.


| Tool | Version used | Where it is looked for |
|---|---|---|
| Verilator | 5.028 | `PATH` |
| RISC-V GCC (`riscv64-unknown-linux-gnu-`) | as in `/opt/riscv/bin` | `/opt/riscv/bin`, or set `CROSS` |
| Python 3 | — | `PATH` |

## Expected result

Recorded 2026-10-20 for this branch's design (`regress_scratch/flagless_m2c`):

| Suite | Result |
|---|---|
| act | 310 PASS, 2 XFAIL (waived) |
| rvtests | 109 PASS, 5 XFAIL (waived: no Zacas, no Sdtrig, misaligned access traps by design) |
| dv | 13/13 |
| dtest2 | 9 PASS, 61 NOCHECK (programs without a self-check, which run to their end) |
| lsuq | 18/18 |
| dma | 1/1 |
| sdcard | 3/3 |
| bootrom + sdboot (9 native-SD boots) + dhrystone | 11/11 |
| trapsafe | 10/10 |

Assertion hits are expected from only two assertions, and the counts move a little with timing:
- `fml_completion_never_dropped`: 8 hits, in interrupt-timing tests;
- an unnamed one: 24 hits.

Any other assertion, or any FAIL, TIMEOUT or ERROR, is a real failure.
