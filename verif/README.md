# Concordia-2 regression (`verif/`)

**Mandatory checks for any RTL change: [VERIFICATION_GATES.md](VERIFICATION_GATES.md).**

Self-contained regression for RTL changes, added on the `perf/fetch-pipeline` branch. It does not
modify the original team's setup (`src/tb`, `riscv-dv/`, their flows): it builds its own simulator
models, uses `riscv-dv/` read-only, and writes everything under `verif/results/`.

```bash
cd verif
./fetch.sh                                   # pinned riscv-tests + Sail release -> third_party/
./build_sim.sh                               # src/obj_dir_vperf (fast) + src/obj_dir_vtrace (lock-step trace)
./selftest/run.sh                            # negative controls: every grader must reject bad results
./riscv_tests.sh  results/<tag>/riscv_tests  # 114 riscv-tests, clean-end + gp verdict
./lockstep_suite.sh results/<tag>/lockstep_rt results/<tag>/riscv_tests/build/*.elf
./fetchgen_suite.sh results/<tag>/fetchgen 20 1   # fetch-focused random programs, lock-stepped
python3 fetchcov.py results/<tag>/fetchgen/lockstep/runs/*/spike.log   # what they exercised
./riscv_dv.sh results/<tag>/riscv_dv 2 100   # riscv-dv pygen programs, lock-stepped (slow generator)
```

| file | role |
|---|---|
| `env.sh` | tool paths, ISA, Spike configured as Concordia-2 (Zicntr/Zihpm, 8 PMP regions, 32-byte grain); all overridable |
| `build_sim.sh` | Verilator 5.028 models from `src/filelist_ver.f`; rebuilt when RTL/TB is newer or the configuration (filelist + defines + tool version) changes |
| `run_one.sh` | one image in its own directory (`+act_bin`), `sim.log` (+ `cosim_trace.log` for the trace model) |
| `judge_sim.sh` | how a simulation ended: CLEAN only if the final ECALL reached MEM and its trap fired, with no warning, assertion or simulator error |
| `rt_verdict.sh` | riscv-tests verdict: CLEAN and gp=1, a7=93 |
| `cosim.py` | lock-step DUT vs Spike: every non-trapping retirement compared (pc, instruction, privilege, rd value); compressed instructions checked against `rvc.py`, an independent RV64C expander; the whole DUT trace must be covered |
| `lockstep.sh`, `lockstep_suite.sh` | trace-model simulation + Spike + `cosim.py`, in parallel |
| `gen/fetchgen.py`, `fetchgen_suite.sh` | fetch stress: RVC density 0/50/90/100%, halfword branch/jump targets, line and page straddles, calls/loops, indirect jumps, self-modifying code |
| `fetchcov.py` | coverage of the reference stream (density, straddles, target alignment, fence.i, self-modified execution) |
| `riscv_dv.sh` | the repo's riscv-dv (Python generator) read-only; known generator issue patched in the output only |
| `KNOWN_DIFFERENCES.md` | baseline results and the exact reason for every non-pass |
| `selftest/` | negative and positive controls of the graders |
