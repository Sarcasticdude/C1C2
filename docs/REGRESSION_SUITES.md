# Concordia-2 regression suites (CVA6-style)

DUT sim: Verilator, `src/tb/tb_mig_top.sv` + `src/filelist_ver.f`. Reference model: Sail.
Categories follow CVA6 `verif/regress`. Status as of 2026-10-07 (after the APB peripheral-bus
migration, `docs/APB_PERIPHERAL_MIGRATION_PLAN.md`); supersedes `VERIFICATION_CHECKLIST.md`.

## Simulation

| # | CVA6 category | Suite | Scope | Pass rule | Result |
|---|---|---|---|---|---|
| 1 | riscv-arch-test | ACT (UDB/Sail) | 312 ELFs: rv64i 132, priv 180 | `RVCP-SUMMARY: TEST PASSED` | **310/2** (10-06). Fails: priv InterruptsS, InterruptsSSm (Sail has no msip/PLIC) |
| 2 | riscv-tests | riscv-tests `-p` | 114: ui/um/ua/uc/si/mi | gp == 1 | **109/5** (09-26); 5 N/A: amocas×3, ma_data, breakpoint |
| 3 | generated + ISS compare | riscv-dv `c2_*` vs Sail | 13 programs, M/S/U, Sv39, MMU, AMO, unaligned | every retire matches, 0 dropped | **13/13** (09-26) |
| 4 | generated (legacy) | riscv-dv vs Spike CSV | 7 families × 10 | trace match | 14/14 run (09-09); inputs lost, not reproducible |
| 5 | custom / issue | `dtest2` directed | 61 `.S`, 8 self-checking | x20 == 0 / Sail match | 8/8 self-check; Sail: 16 match, 3 diverge, 49 other of 70 (09-26) |
| 6 | issue | `LSU_QL_TRAPSAFE` directed (`tests/directed/lsu_ql_trapsafe`) | IRQ / exception vs `sd` bursts, divu | magic + 0 mismatches, no hang | Baseline hangs 6/9 run; fix passes 10/10 (10-06) |
| 7 | benchmark | Dhrystone (`tests/benchmarks/dhrystone`), CoreMark | -O3, RVC | every "should be" value / CRC | **Dhrystone 20/20** (10-07); CoreMark unverified, not in `regress.py` |
| 8 | coverage | isacov (cosim traces) | opcodes, traps, CSRs | report | 98/98 opcodes (doc only, unverified) |
| 9 | smoke | Boot ROM gate 1 (`src/soc/core/rom_gate1.S`) | reset at 0xFFFFF000 → ROM fetch, store, ecall | first commit in ROM, markers x18–x22 | **PASS** (10-07) |
| 10 | system | SD-boot (SD model) | stage0 → stage1 → load | UART milestones + SPI2 MISO pin = APB read data (`+sd_spi_check`) | **PASS** (10-09, 37503 bytes compared) |
| 11 | linux / OS | xv6 | boot to shell | `init: starting sh` | PASS, 6.3M commits (09-26) |
| 12 | peripheral / issue | `perif` (`tests/directed/perif`, +PERIF_TEST) | 49 register-level tests (plan_e + `apb_*`) + 66 pin-level scoreboard tests `sb_*` / `apb_uart*_txovr` (UART/SPI/I2C/GPIO/PTC, docs/PERIPHERAL_VERIFICATION.md) | gp == 1, and every `[SB]` verdict PASS (INTENT = BUS = PIN) | **111/115 + 4 XFAIL** (F3, F7) (10-09) |
| 12a | checker self-test | `sbfault` | 14 fault injections (APB write/read data, UART pin TX/RX) into scoreboard tests | the test must FAIL | **14/14 detected** (10-09) |
| 13 | debug | `jtag` (JTAG_TEST + APB_DM_SWEEP) | DTM/DM checks + T10 peripheral sweep via the debug module | no [FAIL] beyond 5 known pre-existing | **PASS**, 106 checks (10-07) |
| 14 | system | `opensbi` (`linux/` images) | OpenSBI on UART1 after PLIC + CLINT init | `OpenSBI v` + `Platform Name` | **PASS** (10-07); full run to `Linux version` also passes (~2 h) |

## Silicon

| Board | Test | Result |
|---|---|---|
| Nexys A7 | Linux via JTAG (c2fix12, `130b5ddb`) | root login (09-26) |
| Nexys A7 | SD boot (`a29dfce2`) | login 1/2 |
| Nexys A7 | xv6 shell (`db2654ae`) | interactive shell (09-15, per notes; no log kept) |
| AXKU5 | DDR4 example (PRBS) | CAL PASS, err=0 |
| AXKU5 | SD boot, unfixed | froze in ssh-keygen (ILA: lsu_ql ghost store) |
| AXKU5 | SD boot + 3× RSA-2048 (`d3abb18f`, fix) | login 4/4, stress 2/2 (10-07) |

## Running
`scripts/regress.py` runs rows 1–3, 5–7 (Dhrystone) and 9–14 (653 tests, 10-09) with per-test logs and status
(PASS / FAIL / TIMEOUT / ERROR / XFAIL waived / NOCHECK / SKIP).
```
scripts/regress.py                    # all suites (builds the simulator, +LSU_QL_TRAPSAFE)
scripts/regress.py --ext M            # one extension (--ext list for the map)
scripts/regress.py --test t2_exc      # one test by name (globs ok)
scripts/regress.py --suites dhrystone,bootrom   # one or more suites
scripts/regress.py --suites perif,jtag          # peripheral bus (builds the PERIF_TEST / JTAG_TEST sims)
tests/unit/apb/run.sh                          # APB bridge unit TB (20 seeds x 10k, Verilator + VCS)
tests/unit/periph_vip/run.sh                   # peripheral TB models vs spec golden/hand vectors (+ mutate_*.sh)
scripts/regress.py --suites perif,sbfault      # pin-level scoreboard + its fault-injection self-test
scripts/regress.py --bin my.elf --check x20   # ad-hoc directed test
scripts/regress.py --list --suites act,rvtests # show tests only
BOARD=axku5 STRESS=1 scripts/boot_sd.sh       # silicon
```
Output: `regress_runs/<time>/{run.log, results.csv, summary.md, <suite>/<test>.log}`.
Exit 1 on any FAIL / TIMEOUT / ERROR.

## Gaps vs CVA6
- No step-and-compare: traces are diffed offline.
- No functional coverage closure (no covergroups; isacov ignores RVC).
- riscv-dv: 13 programs, one seed set, no PMP/debug/interrupt tests.
- Interrupts unverifiable against Sail (no msip/PLIC model).
- No riscv-tests `-v`, debug/Sdtrig or CSR-access suites.
- Directed suite (`dtest2`) has no testlist; drivers and results are untracked (scratchpad).
- `dtest2` no-check tests that hit the 600 s wall limit under load report NOCHECK, not TIMEOUT.
- `LSU_QL_TRAPSAFE` is not in `filelist_ver.f` (sim default ≠ AXKU5 bitstream).
