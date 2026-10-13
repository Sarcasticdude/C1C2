# Known differences on the baseline RTL (before any fetch change)

The regression gate for an RTL change: the same programs pass as on the baseline, and the programs
below differ for exactly these reasons and no others. Baseline = branch `perf/fetch-pipeline` at
c13b610 (RTL identical to `benchmarking` 1765bc3+). Reference model: Spike 1.1.1-dev configured as
Concordia-2 (`env.sh`: RV64IMAC + Zicsr/Zifencei/Zicntr/Zihpm, 8 PMP regions, 32-byte grain).

## riscv-tests (`riscv_tests.sh`): 107 PASS, 2 PASS-STOP, 5 FAIL
| test | verdict | reason |
|---|---|---|
| rv64si-p-scall, rv64mi-p-scall | PASS-STOP | the TB stops at the first ecall; the test's deliberate ecall is that one, so its trap path is not checked by this verdict (the lock-step run checks the instructions before it) |
| rv64ua-p-amocas_w/_d/_q | FAIL | Zacas not implemented (expected); see the defect below |
| rv64mi-p-breakpoint | FAIL | debug triggers (Sdtrig) not implemented |
| rv64ui-p-ma_data | TIMEOUT | misaligned loads/stores trap by design (no misaligned support); the test's handler loops past the timeout |

## Lock-step vs Spike (`lockstep_suite.sh`): 109 PASS, 4 FAIL, 1 INCOMPLETE
| test | difference | reason |
|---|---|---|
| rv64mi-p-breakpoint | Spike takes a trigger trap, the DUT does not | Sdtrig not implemented |
| rv64mi-p-ma_fetch | misa write: Spike clears misa.C, the DUT keeps it | misa.C is WARL; Concordia hardwires C=1 (legal); the test then takes a different path |
| rv64ua-p-amocas_w, rv64ua-p-amocas_d | DUT executes amocas.w/.d (0x28b6a72f) without trapping; Spike raises illegal instruction | **pre-existing DUT defect**: an AMO with an unimplemented funct5 (Zacas) is not decoded as illegal. Not in the fetch path; logged for a separate fix |
| rv64ui-p-ma_data | DUT-TIMEOUT: Spike reaches tohost after 5,076 retirements, the DUT runs until the TB timeout | misaligned accesses: Spike passes the test's checks, the DUT traps and the handler loops (see above) |

(rv64ua-p-amocas_q: identical to the DUT/Spike reference behaviour; illegal on both.)

## riscv-dv, VCS-generated sets (`verif/generated/`, fetch RTL, 2026-10-04/05)
Runner: `RUNS/scripts/dv_vcs_run.sh` (lock-step + `dv_check.py` integrity: end path, trap causes, body
coverage). Every non-PASS below was run on the original RTL (`wt/base`) as well.

| set | result | differences and reasons |
|---|---|---|
| PMP (13 tests x 100) | 1193 PASS | 6 `illegal_instr` FAIL: reserved RVC / undecoded encodings execute (F13, F15, pre-existing); 100 `full_interrupt` CC-FAIL: needs the riscv-dv interrupt agent/TB hooks (not applicable to this TB); 1 `ebreak_25` assertion stop (F16, pre-existing, no architectural effect) |
| privileged (5 tests x 100) | 469 PASS | 31 `sfence_exception` FAIL: U-mode `sfence.vma` does not trap (F18, pre-existing, identical first mismatch on the original) |

**Pass quality (generator/environment, not the DUT):**
- **Stack-step bug in the generator:** `push_gpr_to_kernel_stack` stepped the kernel stack by 4 before an `sd`
  (RV64), so every second trap entry took a store-misaligned exception inside the handler, which overwrote the
  cause and ended the program through `mmode_exception_handler`. Both the DUT and Spike trap misaligned
  accesses, so lock-step matched. Effect: `ebreak`, `ebreak_debug_mode`, `illegal_instr`, `page_table_exception`
  and part of `sfence_exception` stopped at their first or second trap (body coverage 0-23%). Fixed in the
  generator (branch `verif/riscv-dv` `6384df8`, VCS bundles `~/ChipXPRT/riscv-dv-vcs-gen*`); the sets in
  `verif/generated/` predate the fix and must be regenerated. Checked by hand-patching 5 programs: body
  coverage 23% -> 74% (`illegal_instr_0`), 9% -> 88% (`sfence_12`), 1% -> 78% (`ebreak_0`), 2% -> 92%
  (`ebreak_debug_mode_0`; the two ebreak programs then exposed F16).
- `unaligned_load_store`: the core traps misaligned accesses (legal; no misaligned support) and the riscv-dv
  handler does not emulate them, so each program ends at its first misaligned access.
- `invalid_csr`: with `+boot_mode=u` the generator emits CSR instructions only for an M-mode body, so these
  programs contain no invalid CSR access (they pass as U-mode random programs, not as CSR tests).
- `page_table_exception` (after the stack fix): Spike's boot ROM leaves `a1=0x20` and has ROM/DTB content at
  physical 0x0-0xfff; the DUT starts with `a1=0` and nothing there. The handler saves/restores the
  uninitialised `a1` and later reads low memory, so lock-step differs on those values (same addresses).
- `ebreak_debug_mode`: the TB has no debug ROM, so `ebreak` traps to the M-mode handler (cause 3).

## ACT4 (riscv-arch-test `97f85e034`, 315 ELFs, `~/ChipXPRT/act-build/`), fetch RTL
274 self-check PASSED + lock-step PASS; 34 self-check PASSED with Spike-only differences (counters, FS,
NA4 PMP); 4 self-check FAILED identically on the original RTL (`InterruptsS-00`, `InterruptsSSm-00`,
`InterruptsU-00`, `sv39_svnapot_not_supported_Smode`); 3 assertion stops (`sv39_exceptions{,_Zaamo,_Zalrsc}_Umode`)
removed by F17 (assertions qualified for the trap cycle; behaviour identical to the original RTL).
