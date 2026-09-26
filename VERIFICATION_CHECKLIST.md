# Concordia-2 verification checklist, modelled on CVA6 — 2026-09-25

CVA6 runs 37 regression campaigns under `verif/regress/`. This is that list mapped onto
Concordia-2, executed **sequentially**, with the actual result recorded against each item.
Status values: **DONE** (ran, result recorded), **RUN** (in flight), **TODO**, **N/A**.

| # | CVA6 campaign | Concordia equivalent | Status | Result |
|---|---|---|---|---|
| C1 | `dv-riscv-arch-test.sh` | ACT 312 ELFs, C-enabled | **DONE** | 300 PASS / 10 FAIL / 2 TIMEOUT; baseline 278/32/2 → 0 regressions |
| C2 | `dv-generated-tests.sh` | riscv-dv, 13 programs, M/S/U | **DONE** | 13/13 MATCH, 0 DIVERGE |
| C3 | `iss-tests.sh` | Sail lock-step cosim | **DONE** | integrated into C2/C6; trap-aware filter |
| C4 | `issue-tests.sh` / `testlist_issues.yaml` | directed suite `dtest2`, lock-stepped vs Sail | **DONE** | **62 of 70 fully verified**, 7.8M retires; 3 divergences all explained |
| C5 | `linux.sh` (OS boot) — xv6 stage | xv6 in Verilator, fixed vs unfixed | **DONE** | **PASSED on BOTH builds** — reached shell at 6.3M commits |
| C6 | `dv-riscv-tests.sh` | riscv-tests `rv64ui/um/ua/uc/si/mi` `-p`, 114 tests | **DONE** | **109 PASS / 5 FAIL** after fixing the defect it found; all 5 not applicable |
| C7 | `coremark.sh` | CoreMark, ported | **DONE** | **all 3 reference CRCs match**; `crclist=0xe714 crcmatrix=0x1fd7 crcstate=0x8e3a` |
| C8 | `dhrystone.sh` | Dhrystone, ported | **DONE** | **all 18 self-checked values correct** |
| C9 | `testlist_isacov.yaml` | ISA functional coverage from cosim traces | **DONE** | **98/98 = 100.0%**; **13/13 implementable trap causes** |
| C10 | `dv-riscv-compliance.sh` | legacy compliance suite | **TODO** | superseded by C1; low value |
| C11 | `debug_test.sh`, `sdtrig`/`triggers` | debug module + triggers | **TODO** | DM exists; Sdtrig not implemented |
| C12 | `dv-interrupt-test.sh` | interrupt tests | **BLOCKED** | `InterruptsS`/`SSm` reference-limited (Sail injects no ext. interrupt); `int_epc_rvc.S` passes |
| C13 | `dv-riscv-csr-access-test.sh` | CSR access/WARL | **DONE** | ACT `Sm_mcsr_*`/`S_scsr*` pass; riscv-tests `rv64mi-p-csr` passes; **`pmpaddr` WARL defect found + fixed** |
| C14 | `pmp_cv32a65x_tests.sh`, `pmp_lsu_transaction.sh` | PMP | **DONE** | all ACT `PMPSm_*`/`PMPS_*`/`PMPZca_*` pass (incl. `misaligned_napot`); `rv64mi-p-pmpaddr` passes after fix |
| C15 | `dv-riscv-mmu-sv32-test.sh` | MMU arch test (sv39 analogue) | **DONE** | `ExceptionsSv_sv39_*` pass; **both `Sv_sv39_nleaf_pte_DAU` timeouts fixed** (HPTW data-fault wiring) |
| C16 | `benchmark.sh` | perf benchmarks | **TODO** | after C7/C8 |
| C17 | `cvxif_*`, `hwconfig_tests.sh` | custom-extension iface, config variants | **N/A** | Concordia has no CVXIF |
| C18 | `Instr_tracing_test.sh`, `iti_test.sh` | instruction trace | **PARTIAL** | `COSIM_TRACE` + tracer exist and are used by C3 |

## What CVA6 has that we structurally lack

- **A functional coverage model.** CVA6 has `isacov`; we measure "tests pass", never "how much of
  the ISA space was touched". This is the single biggest methodological gap — the C extension was
  fully implemented and *entirely unverified* for months, and no pass/fail metric could reveal
  that. C9 addresses it.
- **`-v` (virtual) test variants under a proxy kernel.** CVA6 runs every riscv-test twice, `-p`
  bare and `-v` paged. `pk` is not built here. The `-v` set is the closest self-checking analogue
  to Linux's trap/MMU behaviour.
- **A permanent regression test per fixed bug.** CVA6 keeps `testlist_issues.yaml`. We do this
  informally in `dtest2`; formalising it would have caught the IALIGN regression I introduced and
  then had to find the hard way.

## Findings logged while working the checklist

### `ExceptionsSv_sv39_exceptions_Smode` — a PMA decode-granularity mismatch, not core logic

Lock-step against Sail localises it exactly (`scratchpad/diag/sv39dbg`):

```
2177  dut=0x80032740  sw zero,0(t0)      ref= same          <- t0 = 0x20010000
2178  dut=0x80032744  li t0,-1           ref=0x800039c0  j trap_Mhandler   <- Sail TRAPPED
```

`0x20010000` is the **CLINT base**, an offset with no implemented register (ACLINT puts MSWI
there; Concordia implements MTIMECMP at `+0x4000` and MTIME at `+0xBFF8`). Sail declares one
coarse IO region and raises a store access fault on the unimplemented offset; Concordia's
peripheral decoder accepts the write silently.

Same family as the earlier `.sig.elf` finding (stores to `0x20005000`, an undecoded hole between
UART and CLINT). It is a **memory-map modelling difference**, and the fix is to make the
peripheral decode raise an access fault for unimplemented offsets inside a decoded window — or to
declare those offsets in the Sail config. Not an OoO/pipeline defect, and it fails identically on
the unfixed build.

### C6 riscv-tests — 108/114, and it found a defect ACT did not

Built from a fresh clone (`riscv-tests` + its `env` submodule) at `-march=rv64imac_zicsr_zifencei`.
Only the `-p` (bare/physical) variants build: the `-v` paged variants need floating point in
`env/v/vm.c`, which Concordia does not have.

| suite | pass | fail |
|---|---|---|
| `rv64ui` | 53 | 1 |
| `rv64um` | 13 | 0 |
| `rv64ua` | 19 | 3 |
| `rv64uc` | 1 | 0 |
| `rv64si` | 7 | 0 |
| `rv64mi` | 15 | 2 |
| **total** | **108** | **6** |

A test signals through `TESTNUM`/`gp`: pass is `gp == 1`, fail is `testnum | 1337`. It then spins
on `j write_tohost`, so no TB change was needed — the existing register dump carries the verdict.

**5 of the 6 failures are not applicable**, each confirmed from the test source rather than assumed:

| test | reason | evidence |
|---|---|---|
| `rv64ua-p-amocas_w/_d/_q` | **Zacas** not implemented (Concordia is RV64IMAC) | the tests carry `.option arch, +zacas` |
| `rv64ui-p-ma_data` | misaligned data access deliberately traps (`MISALIGNED_LDST: false`, mcause 4/6) | the test defines **no `mtvec_handler`** and has no provision for a trapping implementation — it performs misaligned accesses and compares results, so it structurally requires misaligned support |
| `rv64mi-p-breakpoint` | debug triggers not implemented | no `tselect`/`tdata1` anywhere in `csr_file.sv` |

**1 is a genuine defect: `rv64mi-p-pmpaddr`, `gp = 0x2d` (failed at case 45).** The test header:
*"Test edge cases around the pmpaddr[G-1] bit which sometimes reads as zero but is always writable
and retains its state. Also test CSRC and CSRS modifications to other bits result in a correct
read-modify-write."* Concordia sets `PMP_G = 3` (`csr_file.sv:521`) and has dedicated G-1 handling,
so this test is fully applicable — the WARL read/write behaviour of `pmpaddr[G-1]` is wrong.

ACT's `PMPZca_*` tests did not catch this; they exercise PMP *matching*, not `pmpaddr` WARL
read-modify-write semantics. That is exactly the argument for running more than one suite.

### C9 ISA functional coverage — built from nothing, and it earned its keep immediately

`scratchpad/isacov/isacov.py` decodes the lock-step CS traces and reports which of the 98
RV64IMAC 32-bit instructions verification has actually executed. This is the metric Concordia
never had: every prior measure was pass/fail, which is precisely why the C extension could be
fully implemented and entirely unverified without any report saying so.

| trace set | retires | ISA coverage | never executed |
|---|---|---|---|
| riscv-dv only (13) | 136 996 | 94/98 = **95.9%** | `ecall ebreak sret wfi` |
| \+ riscv-tests (127) | 220 210 | 97/98 = **99.0%** | `ecall` |

**It found a real gap that pass/fail could not.** On riscv-dv alone, **`sret` is never executed** —
despite 7 programs booting in S/U mode. That is the S→U path Linux takes on every userspace
entry, and the one the earlier note in `data_path.sv:1206` flags as uncovered by ACT too. It is
only covered once riscv-tests `rv64si`/`rv64mi` are included, which is a concrete argument for
running both suites rather than either.

Other measurements:

- **All three privilege modes** are exercised: M 92 123 / S 61 473 / U 66 614 retires.
- **35 distinct CSRs** accessed.
- **Trap-cause coverage is thin: only 5 causes** observed — 2 (illegal), 3 (breakpoint),
  4 (load misaligned), 6 (store misaligned), 15 (store page fault). Nothing for load/instruction
  page faults (12/13), access faults (5/7), or ecall (8/9/11). **This is the next coverage
  target**, and it matters because those are the causes a Linux boot depends on.

Two honest limitations of the model, both recorded in its docstring:

- Concordia's tracer emits the **decompressed** form of an RVC instruction, so this measures the
  32-bit space; RVC-specific encodings cannot be distinguished without the pre-decompression word.
- `ecall` reads as never-executed because the TB finishes on `ecall_mem` (ecall reaching MEM)
  before it retires into the trace. That is a measurement artifact, not a coverage gap — ACT
  exercises `ecall` heavily.

### The defect C6 found, and the fix

`rv64mi-p-pmpaddr` failed at TESTNUM 45. Localised from the kept trace with no extra
instrumentation — the test reads `pmpaddr0` into `t6`, and the CS trace carries `rd`/`rd_value`:

| TESTNUM | `pmpaddr0` read | bit 2 (G-1) | expected |
|---|---|---|---|
| 5 | `0x003ffffffffffffb` | 0 | 0 ok |
| 7 | `0x003fffffffffffff` | 1 | 1 ok |
| 9 | `0x003ffffffffffff8` | 0 | 0 ok (OFF reads zero) |
| 11 | `0x003fffffffffffff` | 1 | 1 ok (retained) |
| **45** | — | **1** (`t6 = 0x4`) | **0** — FAIL |

The failing case, and the test's own statement of the rule:

```
set_mode_off
not   t0, PMPADDR_Gm1_MASK
csrs  pmpaddr0, t0        # "Since csrs and csrc are read-modify-write their
set_mode_napot            #  read-as value will be written to the underlying value."
check_pmpaddr_bit 0       # bit 2 must now read 0
```

`pmpaddr[G-1]` reads as 0 in OFF/TOR, so a `csrs` must fold that **read-as** zero into the
register. `csr_file.sv` RMW'd against the raw stored value, so the bit stayed set.

**Fix** (`csr_file.sv:1116-1117`): CSRRS/CSRRC now use `pmpaddr_read_view[]` as the RMW base.
CSRRW still writes the raw value — that is how those bits "remain writable and retain their
state". Both behaviours are required and they are not in conflict; I had the rule backwards
until the test spelled it out.

Result: `rv64mi-p-pmpaddr` passes, riscv-tests goes 108 -> **109/114 with zero genuine
failures**. Full ACT re-run on the fixed build is the regression gate, since a PMP CSR change
could plausibly disturb `PMPZca_*`/`PMPSm_*`.

**Why ACT missed it:** ACT's PMP tests exercise address *matching* and `pmpaddr` upper-bit WARL
(`PMPSm_pmpaddr_upper-00`), but never the interaction between granularity masking and CSR
read-modify-write. Two suites, two different blind spots — which is the whole argument for this
checklist.

### Regression gate for the pmpaddr fix

A PMP CSR change could plausibly disturb PMP matching, so the full 312-test ACT suite was re-run
on the fixed build. At the 168/312 mark: **20 PMP tests all PASS**, including `PMPSm_grain-00`
and `PMPSm_grain_check-00` (the granularity tests most exposed to the change) and the
`PMPSm_pmpcfg_walk_*` series. The only failures are the two already-known `ExceptionsSv_sv39_*`.
Final tally pending.

---

# Resolving the 10 remaining ACT failures — 9 are a golden-model limitation, not defects

**All 9 diverge at the same instruction.** Lock-stepping each against Sail
(`scratchpad/diag/actdbg`, `isacov/firstdiff.py`) gives an identical signature for every one:

```
ExceptionsS    DIVERGE@2178  prev dut_pc=0x8003c740 insn=0x0002a023 (sw zero,0(t0))
ExceptionsSm   DIVERGE@2178  prev dut_pc=0x8003c740   "
ExceptionsU    DIVERGE@2178  prev dut_pc=0x80052740   "
ExceptionsZc   DIVERGE@2178  prev dut_pc=0x8004f740   "
InterruptsS    DIVERGE@2178  prev dut_pc=0x80067740   "
InterruptsSSm  DIVERGE@2178  prev dut_pc=0x80064740   "
Sstvala        DIVERGE@2178  prev dut_pc=0x80053740   "
ExceptionsSv_sv39_{S,U}mode  same store
```

In each case the DUT continues sequentially and **Sail jumps to `Mtrampoline` -> `trap_Mhandler`**.

**The address, measured not inferred.** `t0` comes from `lui t0,0x20010` (`0x200102b7`), so the
store targets **`0x20010000`** — `RVMODEL_MSIP_ADDRESS` (`CLINT_BASE + 0x0`) per
`rvmodel_macros.h:83`. It sits in the common `rvtest_boot_to_mmode_csr_init` prologue.

(My first pass attributed this from an objdump annotation and called it an undecoded hole. Both
the address and the conclusion needed measuring; the address held up, the conclusion did not.)

**Which model is right — measured on both with a 6-instruction test** (`dtest2/clint_msip.S`):

| store target | Sail | Concordia |
|---|---|---|
| `0x20010000` (msip) | **faults** -> handler | accepts, 0 traps |
| `0x20014000` (mtimecmp) | succeeds | succeeds |

So Sail's CLINT is functional at mtimecmp but has **no msip**, and faults there.

**Concordia is correct.** `soc/uncore/clint/clint_wb.sv` declares `parameter MSIP = 32'h20010000`
(header: *"MSIP @ base + 0x0000 (MSWI block, 1 hart)"*), decodes it at line 157, and drives
`msip_out = msip[0]`. Proven functional by `dtest2/msip_works.S`: writing 1 to `0x20010000`
raises **`mcause = 0x8000000000000003`** — interrupt bit set, cause 3, machine software interrupt.

### Verdict

These 9 are **not Concordia defects**. The ACT reference signatures encode a fault that only
occurs because the golden model lacks a register the platform config declares
(`RVMODEL_MSIP_ADDRESS`) and the RTL implements. `sail.json` exposes only
`platform.clint = {supported, base, size}` with no msip knob, so this cannot be configured away.

**Correction — it is all 10, not 9.** I had listed `PMPZca_misaligned_napot` as a genuine defect
needing a CVW-style `Spill` path for fetches straddling a PMP region. That was inferred from the
test's header (*"An uncompressed jalr straddling the start and the end of the second of three
consecutive NAPOT regions"*) and never measured. Lock-stepping it gives the **identical**
signature:

```
PMPZca_misaligned_napot: DIVERGE@2178 dut_pc=0x8004b744 | sail_pc=0x800009c0
                         prev dut_pc=0x8004b740 insn=0x0002a023   <- the same msip store
```

It never reaches its PMP body. Retracted: there is no evidence of a straddling-fetch PMP defect,
and the `Spill` recommendation was unfounded.

Real ACT standing: **300 PASS + 10 blocked by the Sail msip gap + 2 timeouts (under
investigation)**. Zero demonstrated core defects remain in ACT.

Caveat stated plainly: the first divergence is this store, so anything downstream of it is
unassessable until the model gap is resolved. I am not claiming these tests would pass with a
Sail that implements msip — only that they cannot be judged before that.

Options, none of which is an RTL change:
1. Report the missing msip upstream to sail-riscv / use a Sail build that implements MSWI.
2. Mark the 9 as model-limited in the ACT run and track them separately from real failures.
3. Drop `RVMODEL_MSIP_ADDRESS` from the config and accept that software-interrupt coverage is
   unavailable — this loses the `Interrupts*` tests' actual purpose, so it is the worst option.

Note `dtest2/msip_works.S` logged 3420 traps and stalled at stage 2 — that is a flaw in my test
(clearing msip does not take effect before the `mret`, so the interrupt re-fires), not a DUT
defect. The `mcause` value is the datum that matters.

---

# Resolving the 10 ACT failures: 8 fixed, 2 reference-limited (2026-09-26)

Getting here required three harness fixes first, because the framework's own diagnostics were
being thrown away.

## Harness fixes that unblocked the diagnosis

1. **The TB killed the sim on `RVCP-SUMMARY`**, but the ACT framework prints
   `"RVCP: DEBUG INFORMATION FOLLOWS"` and the failing-field detail *after* that line
   (`tests/env/rvtest_failure_code.h`). Every failing test logged only 3 UART lines. Now the TB
   drains after the summary **only when it says `TEST FAILED`**, and stops at
   `END OF DEBUG INFORMATION` (20M-cycle fallback). Draining on every test cost 60M cycles
   apiece and stalled a 312-test run at **zero** completions — my first attempt at this.
2. **`xv6_run.sh` backgrounded a subshell**, so `kill $simpid` killed the subshell and orphaned
   the Verilator process. Two finished xv6 runs each held a core for ~3 hours. Now `setsid` +
   `kill -- -$pgid`.
3. **Lock-step is useless for ACT tests.** Every ACT test, passing or failing, diverges from Sail
   at the same prologue store (`sw zero,0(t0)`, `t0 = 0x20010000` = msip). A control experiment
   on two *passing* tests confirmed it, so that divergence is not causal and the streams cannot
   be compared past it. ACT grades on its own signature, not the trace.

## The 8 fixed, and the 3 RTL changes that did it

| defect | fix |
|---|---|
| a genuine all-zero instruction never trapped; at 4-mod-4 it also **swallowed the next instruction** | `decode_control.sv`: opcode 0 is **illegal**, not a "flushed instruction" no-op. Safe because `illegal_inst_mem` is gated by `inst_valid_mem` and real bubbles carry `inst_valid=0` |
| 8 RVC **reserved-encoding** checks were compiled out of every build | enabled **`RVC_RESERVED_TRAP`**. Measured: input `0x0000` expanded to `uncomp=0x00010413` (`addi s0,sp,0`) instead of staying 0 — `C.ADDI4SPN` with `nzimm==0`, which the file's own comment says must not expand |
| `mtval`/`stval` reported the raw fetched **word** for a compressed illegal | removed the obsolete `& ~o_is_illegal` guard from the IADU aligned-compressed path. Safe: a real 32-bit instruction has `bits[1:0]==11` so `is_comp` is already 0; the only encoding the guard changed was `decomp_in==0`, which *is* a compressed illegal |

Directed evidence (`dtest2/cillegal_epc.S`, new):

| case | before | after |
|---|---|---|
| `c.illegal` @ 2-mod-4 | no trap | cause 2, mepc `0x80000056`, **mtval 0** |
| `c.illegal` @ 4-mod-4 | no trap, ate next instr | cause 2, mepc `0x80000070`, **mtval 0** |
| `c.ebreak` @ 2-mod-4 (control) | cause 3 | cause 3 |

Tests fixed: `ExceptionsS`, `ExceptionsSm`, `ExceptionsU`, `Sstvala`, `sv39_exceptions_Smode`,
`sv39_exceptions_Umode`, `ExceptionsZc`, `PMPZca_misaligned_napot`.

`ExceptionsSm` additionally needed its **11-day-stale ELF** regenerated: it expected
IALIGN=32 behaviour because `ExceptionsSm_medeleg_m-00` fails during Sail reference generation
and aborted the extension build ("5 up-to-date, 1 failed"), leaving the pre-C reference.

## The 2 that cannot be fixed here

`InterruptsS` / `InterruptsSSm`. **Sail raises no external interrupt on this platform config**,
verified three independent ways:

| injection path | Concordia | Sail |
|---|---|---|
| `SIM_MEIP` (`CLINT+0x8000`, RTL-only `SIM_INT_GEN`) | `mcause=0x800…00b`, MEI raised | no interrupt; ran on to the `ecall` |
| PLIC sequence (`RVMODEL_SET_SEXT_INT`: priority + senable + sthresh + UART) | real PLIC at `0x21000000` | no PLIC in its config |
| Sail's own `simple_interrupt_generator` at `SIG_PLATFORM_ADDRESS` (`0x21001000`) | — | 4 encodings tried (1, `0x800`, `0x200`, all-ones): **no interrupt** |

Concordia is correct in each case. This needs an msip/PLIC-capable reference model, not an RTL
change, and should be tracked separately from real failures.

## ACT progression

| build | PASS | FAIL | TIMEOUT |
|---|---|---|---|
| start of day | 278 | 32 | 2 |
| + IALIGN (3) + `pmpaddr` | 300 | 10 | 2 |
| + opcode-0 / RVC-reserved / IADU-guard | **308** | **2** | **0** (2 pending) |

No regressions at any step: riscv-tests held at **109/114** throughout, `rv64uc` included.

## Five claims of mine that measurement overturned

Worth recording, because the pattern is consistent: every one came from reasoning about a test's
*name or subject area* instead of its measured failure mode.

1. "Sv39 PPN=0 translation bug" — the program truncates `mepc` deliberately.
2. "undecoded CLINT hole" — msip *is* implemented; proven via `mcause=3`.
3. "`PMPZca` needs a CVW `Spill` path" — retracted, then wrongly reinstated on the framework's
   "PMP/page fault missed" hint; it was the compressed-instruction handling, and the test passed
   with no PMP change at all.
4. "the msip gap causes the 10 failures" — passing tests diverge identically.
5. "`ExceptionsZc` will be fixed by the compressed-illegal fix" — it needed the separate `mtval`
   fix as well.

---

# The DAU timeouts: HPTW data-side faults were never wired up (2026-09-26)

`Sv_sv39_nleaf_pte_DAU_{S,U}mode` had timed out all day. They are now **PASSED**, and the defect
behind them is the most consequential found today.

## What the counters said

They were not hung — `[HB] head_blocked MAX CONSECUTIVE = 3` cycles. An `HPTW_PERF_PROBE` counting
walk starts and busy cycles gave the real picture over 3M ui_clk cycles:

```
walkStarts=51373  walkBusyCycles=308234/375000 (82%)  faultCycles=102742
commits=2579      traps=29
```

The walker restarted **51,373 times** and asserted a fault for 102k cycles, yet only **29 traps**
reached the core — about **0.06% of faults were consumed**. A live-lock, not a hang.

## Root cause

`data_path.sv` left four HPTW outputs **dangling**:

```systemverilog
.LoadAccessFaultM(), .StoreAmoAccessFaultM(),   // discarded
.LoadPageFaultM(),   .StoreAmoPageFaultM(),     // discarded
```

Only the instruction-side pair (`HPTWInstrAccessFaultF`, `HPTWInstrPageFaultF`) was connected, so
**every walker-originated DATA-side fault was thrown away** — reserved-PTE page faults and
page-table-read access faults alike. The data access simply retried forever. The 29 traps that did
arrive were instruction-side.

## Fix

Connect the four outputs, and fold the page-fault pair into `lpf_mem_eff` / `spf_mem_eff`
qualified by `sel_hptw`:

```systemverilog
wire hptw_lpf_own = hptw_load_page_fault_mux  & sel_hptw;
wire hptw_spf_own = hptw_store_page_fault_mux & sel_hptw;
assign lpf_mem_eff = (LSULoadPageFaultM     & dmmu_serve_mem) | precheck_lpf_q | hptw_lpf_own;
assign spf_mem_eff = (LSUStoreAmoPageFaultM & dmmu_serve_mem) | precheck_spf_q | hptw_spf_own;
```

The HPTW terms are deliberately **not** gated by `dmmu_serve_mem`: during a walk the DMMU is not
serving the MEM stage, which is exactly why they were being dropped. Each output is the HPTW's own
mux (`TakeHPTWFault ? delayed_HPTW_fault : LSU_fault`), so `& sel_hptw` isolates the
walker-originated half and leaves the existing LSU path untouched.

## Result

| metric | before | after |
|---|---|---|
| walker restarts | 51 373 | **42** |
| walker busy cycles | 308 234 (82%) | **216** (0.1%) |
| fault-asserted cycles | 102 742 | **36** |
| commits | 2 579 | **24 683** |
| `DAU_Smode` | TIMEOUT | **PASSED** |
| `DAU_Umode` | TIMEOUT | **PASSED** |

~1200x less walker activity, and the test now completes in fewer cycles than it previously wasted
spinning.

**Why it matters past this test:** any page-table anomaly on a data access -- a corrupted PTE, a
reserved encoding, an unreadable page-table page -- would live-lock the core at 0.06% fault
delivery instead of raising a clean page fault. Linux depends on that exact path for demand paging
and copy-on-write, so this is squarely a boot-blocker class defect.

## A wrong turn worth recording

My first fix held the walker's `FAULT` state until the requester withdrew. It produced
**byte-identical** counters -- a complete no-op -- because the walker was exiting `FAULT`
correctly all along and the fault had nowhere to go. Reverted rather than left in the RTL, then
instrumented instead of theorising, which is what found the dangling ports. Seventh time today
that measurement beat inference.

## Final ACT accounting

All 12 original non-passes are now explained:

| | count | detail |
|---|---|---|
| **Fixed** | **10** | 8 failures + both DAU timeouts |
| **Reference-limited** | 2 | `InterruptsS`/`SSm`: Sail raises no external interrupt on this platform config, measured across `SIM_MEIP`, the PLIC sequence, and Sail's own `simple_interrupt_generator` |

## C7 CoreMark — ported and validating

Sources came from `cva6/verif/tests/custom/coremark`. Port needed:

- UART base retargeted from cva6's `0x10000000` to Concordia's `0x20000000` (same 16550 layout).
- A linker script supplying `_tdata_begin/_tdata_end/_tbss_end` and `__global_pointer$`.
- `encoding.h` from riscv-tests, plus `-DFLAGS_STR=...` and `-DMAIN_HAS_NOARGC=1`.
- **`is_transmit_empty()` forced to 1.** It polled LSR.THRE, which never asserts because
  `tb_mig_top` force-initialises the 16550's LCR and its `[UART]` monitor snoops THR writes
  directly. Polling it hung CoreMark *after* its run finished: 10.2M commits, zero UART bytes.

Result at `ITERATIONS=3` (~1.8M instructions):

| CRC | expected (`coremark_main.c` index 3) | measured |
|---|---|---|
| `crclist` | `0xe714` | `0xe714` |
| `crcmatrix` | `0x1fd7` | `0x1fd7` |
| `crcstate` | `0x8e3a` | `0x8e3a` |

**All three match**, so the workload computed correctly. The residual `Errors detected` comes
solely from the `total_time_secs < 10` gate at `coremark_main.c:394` -- CoreMark refuses to
certify a score from a sub-10-second run, which is expected at 3 iterations in simulation. There
is no `final_known_crc` check in this version, so nothing else contributes.

This is the hardest RVC exercise in the suite: real compiled C, `-O3`, RVC throughout, on the
build carrying all eight fixes.

## Directed suite: `m2_HI`/`m2_LO`/`pmpp` are NOT failures — my runner mislabelled them

`st_dir.sh` reports `reg_file[20]` as "err" and `reg_file[18]` as "stage", which is the
convention in the tests I wrote (`dtest2/*.S`). It does **not** hold for the 26 orphan binaries
that have no source. Recovering `m2_HI`/`m2_LO` by disassembly shows their convention is:

```
s2(x18)=stage   s3(x19)=scratch   s4(x20)=mcause   s5(x21)=mtval   s6(x22)=mepc   s7(x23)=traps
```

So the reported `err=0x1` is **`mcause = 1`** (instruction access fault) and `stage=6` means the
trap handler ran. Both are *correct* behaviour: the tests enable `satp` and `mret` into S-mode
but **never configure PMP**, so with every entry `A=OFF` a PMP-implemented core must deny the
S-mode fetch. Nothing is wrong with the DUT here.

`pmpp` was mislabelled the same way — I earlier asserted its values were "data, not the
error/stage convention" without evidence; there is no `pmpp.S` to check, so that claim was
unfounded either way. It needs the same recovery treatment.

### `m2_HI` has the same latent test bug as `mw`

The `_HI` variant installs a high-half megapage PTE at root index **510**
(VA `0xFFFF_FFFF_8000_0000`) and is evidently meant to `mret` there, but its target computation
cancels:

```
addi t0,t0,72      # 0x800000d8
addiw t1,zero,1
slli t1,t1,0x1f    # 0x80000000
sub  t0,t0,t1      # 0xd8          <- subtract
lui  t1,0x80000    # 0x80000000
add  t0,t0,t1      # 0x800000d8    <- and add it straight back
csrw mepc,t0
```

`m2_LO` just does `addi t0,t0,52; csrw mepc,t0`. So **both variants target the low alias** and the
`_HI`/`_LO` distinction is lost — identical to the flaw found in `mw` (`MW_RECOVERED.md`). The
high-half alias, which is where Linux actually runs, is exercised by none of them.

### Action

1. Fix `st_dir.sh` to stop reporting err/stage for binaries with no `.S` — it produces false
   failures.
2. Recover the remaining orphan sources (26 of 62 binaries; the method is proven byte-exact on
   `mw`).
3. Add PMP setup + a genuine high-half target to the `_HI` variants, which turns three broken
   tests into the high-half-alias coverage the suite is missing.

## C9 final: 100% ISA coverage, and every implementable trap cause

Measured over **452,565 retires** from 140 traces (riscv-tests 114 + ACT 13 + riscv-dv 13) on the
eight-fix build:

| | |
|---|---|
| ISA coverage | **98/98 = 100.0%** — nothing never-executed |
| privilege modes | M 224 028 / S 158 124 / U 70 413 retires |
| distinct CSRs | 83 |
| trap causes | **13 observed** |

```
1 instr-access   2 illegal        3 breakpoint     4 load-misalign   5 load-access
6 store-misalign 7 store-access   8 ecall-U        9 ecall-S        11 ecall-M
12 instr-page-fault   13 load-page-fault   15 store-page-fault
```

That is **every implementable cause**. The gaps are cause 0 (instruction-address-misaligned,
correctly unreachable now that IALIGN=16 -- see fix 1) and causes 10/14, which are reserved.

Compare the position earlier in the session: **5 causes** observed, with no page-fault or
access-fault causes at all, which I flagged as the highest-value remaining coverage target
because those are what a Linux boot leans on. All three page-fault causes (12/13/15) are now
exercised, and the ACT Sv39 traces are what supplies them -- another argument for measuring
coverage across suites rather than within one.

Caveat kept from the earlier entry: the tracer emits the DECOMPRESSED form of an RVC instruction,
so this measures the 32-bit instruction space; RVC-specific encodings are not distinguishable
without the pre-decompression word. `undecoded: 18` of 452 565 are instructions my decoder does
not model (0.004%).

## Systematic audit target: 62 never-defined flags guarding functional logic

`RVC_RESERVED_TRAP` was a **correct fix that no build enabled**, and it cost 8 reserved-encoding
checks. That suggests auditing the whole class. Running the grep from
`memory/correct-logic-never-connected.md` over `soc/core`:

```sh
for f in $(grep -rhoE '`ifdef [A-Z_0-9]+' soc/core --include=*.sv | awk '{print $2}' | sort -u); do
    grep -q "+define+$f" filelist_ver.f || echo "$f"
done
```

gives **62 functional-looking flags that no build defines** (after filtering probes, `*_DBG`,
`DIAG_*`, asserts and ILA taps). Full list in `scratchpad/never_defined_flags.txt`. The ones whose
names and comments claim a correctness fix:

`EXEFWD_VALID_FIX` ("ID stage reads the CORRECT base register"), `FWD_GEN_FIX`,
`DUP_SERIALIZE_FIX`, `HPTW_UC_RDATA_FIX`, `IADU_FIX`, `IMM_SEXT_FF`, `LDRET_COLSETTLE_FIX`,
`LSU_TXN_BUSY_FIX`, `REFIRE_GATE_FIX`, `STQ_COMPVALID_FIX`, `TRAPFLUSH_PREV_FIX`,
`MMU_CVW_PARITY`, `RST_FLUSH_INSERT_GUARD`, `SFENCE_FLUSH_RETRY`, `STLD_SAMELINE_STALL`.

**These were deliberately NOT enabled during this session.** Some flags in the list are known-bad
experiments -- `DCACHE_BYPASS_ALL` hangs the core -- so the list is a set of *leads*, not a set of
fixes. Enabling any one requires the same discipline that worked today:

1. find or write a test that fails because the fix is absent,
2. enable it and confirm that test flips,
3. re-run ACT 312 + riscv-tests 114 + xv6 before keeping it.

Flipping them speculatively would risk a core that currently passes 310/312 with 100% ISA
coverage. Each deserves its own measured cycle.

## Correction: the directed suite is much weaker evidence than I reported

I described the directed suite as "clean, no real failures". That overstated it. Measured:

| | count |
|---|---|
| binaries run | 61 |
| rows emitting `TEST PASSED` / `TEST FAILED` | **0** |
| tests declaring the `x20 = ERRORS` convention (the only readable self-check) | **8** |
| tests with source but no verdict mechanism | ~45 |
| orphan binaries with no source at all | 26 (of 68 total binaries) |

The 8 that are genuinely self-checking -- `branch_misalign`, `mepc_rvc`, `int_epc_rvc`,
`cillegal_epc`, `mret_misalign4`, `mmio_store_hold`, `sret_to_user`, `sret_user_fault` -- all
report 0 errors, and four of those I wrote today specifically to pin defects 1, 2, 3 and 5/6/7.
**For the other 53, running them demonstrates only that the core did not crash or hang.** An
`err=0` column for those is reading a register the test never assigned that meaning to.

This is the same vacuity trap the cosim COVERAGE GUARD exists to catch, and I failed to apply the
same scepticism to my own suite. It does not affect the ACT / riscv-tests / CoreMark results,
which are genuinely self-checking, but it means C4 should be read as **WEAK**, not DONE.

`st_dir.sh` has been fixed to print `ORPHAN-NO-SOURCE (registers uninterpretable)` rather than a
fabricated `err=` value, so the report no longer manufactures false failures — or false passes.

### What would make C4 real

1. Recover the 26 orphan sources (method proven byte-exact on `mw`).
2. Give every directed test a `TEST PASSED`/`TEST FAILED` print, or at minimum the documented
   `x20 = ERRORS` counter, so a run produces a verdict instead of a register dump.

## Making C4 real: lock-stepping the directed suite against Sail

53 of 61 directed tests emit no verdict, so instead of rewriting them I lock-stepped all 68
directed ELFs against Sail (`st_dirlock.sh`). That converts "did not crash" into a genuine
retire-stream comparison. Early returns show the value immediately:

| test | result |
|---|---|
| `auipc_exact` | MATCH, 114 012 retires, **ref-coverage 100%** |
| `auipc_press` | MATCH, 224 024 retires, **100%** |
| `auipc_wb` | MATCH, 200 013 retires, **100%** |
| `auipc_umode_sim` | MATCH, 140 106 retires, **100%** |

Four tests agreeing with the golden model over 100k-224k retires each is far stronger evidence
than the register-dump reporting they had before.

### Two divergence classes, both benign — classify before believing

**1. Sail seeds `a1` with the DTB pointer.** `auipc_rob` diverged at retire #16 on
`addi a1,a1,1`: `dut=0x1` vs `spike=0x1001`. The test never initialises `a1`. Measured: Sail
starts `x11 = 0x1000` while `x12..x15` start at 0 — that 0x1000 is `sail.json`'s
`dtb_address`, because Sail follows the RISC-V boot convention (`a0`=hartid, `a1`=DTB pointer).
Concordia's TB leaves `a1 = 0`. RISC-V leaves `x1..x31` reset values **unspecified**, so both are
legal and the test is at fault for reading `a1` uninitialised.

**Consequence for all future cosim work: any test that reads `a1` before writing it will diverge
spuriously.** Directed tests must initialise every register they read.

**2. Interrupt-injection probes.** `extint_probe` and `int_epc_rvc` diverge because Sail raises no
external interrupt from `SIM_MEIP`/PLIC (measured separately, three injection paths). Expected.

**3. `TRUNCATED`** on several tests: Sail hit the 500k instruction limit spinning in the test's
halt loop. Needs a larger `--inst-limit` or halt-loop trimming — not a pass and not a failure.

None of the divergences so far is a DUT defect.

### C4 result: 62 of 70 directed tests fully verified, 7.8M retires

The lock-step run completed. Its raw output looked poor -- `MATCH=16, other=49` -- but that was my
own coverage guard mis-reporting. It flagged `TRUNCATED` whenever the *reference* hit its
`--inst-limit`, conflating two very different situations:

- **Sail ran on past the DUT's end** (it spins in the test's halt loop). Every DUT retire was
  compared and agreed, e.g. `asid: compared 344458 of dut=344458`. Nothing in the DUT is left
  unchecked — this is a **pass**.
- **Sail was cut off before the DUT finished**, e.g. `auipc_board: compared 500000 of dut=905032`
  — 405k DUT retires genuinely unverified. That is the real risk the guard exists for.

Reclassifying on `compared == len(dut)`:

| | count |
|---|---|
| **full DUT stream verified against Sail** | **62 of 70** |
| genuinely truncated (DUT retires unchecked) | 2 (`auipc_board`, `auipc_vary`, 55% each) |
| DIVERGE | 3 — all explained, none a DUT defect |
| aborted / model-limited | 3 |

**7 815 156 retires verified against the golden model.** C4 goes from "8 self-checking tests, 53
with no verdict" to 62 tests with their entire execution checked.

`cosim.py`'s guard now distinguishes the two cases and reports
`MATCH: all N DUT retires agree (reference ran on past the DUT's end...)` for the first. The
original guard was added to stop a truncated reference reading as a pass, which was right — but it
over-triggered and buried 7.8M verified retires behind the word TRUNCATED.

Remaining to close C4 completely: raise `--inst-limit` for the two genuinely truncated tests
(`st_dirlock2.sh` is prepared with an 8M budget), and recover the 26 orphan sources.

## C8 Dhrystone — two stacked output bugs, then a clean validation

Dhrystone ran 1.3M commits and printed **nothing**. Two independent causes, neither in the core:

1. **`debug_printf` is an empty stub** in cva6's `dhrystone.c` — the port never printed by design.
2. Even fixed, `syscalls.c`'s `putchar` routes to `syscall(SYS_write, ...)`, i.e. the **HTIF /
   tohost** interface, which this TB does not implement. Every `printf` path was discarded.

Note this is a *different* cause from CoreMark's silence (CoreMark uses its own `print_uart` and
was blocked by an LSR.THRE poll that never completes). Same symptom, different mechanism —
assuming one fix covered both would have been wrong.

Fix: a UART-backed `vprintf_uart` beside the (static) `vprintfmt` in `syscalls.c`, and
`debug_printf` implemented on top of it.

### Result: every self-checked value correct

Dhrystone prints each computed value beside its expected value. All 18 checkable ones match:

| | value | expected |
|---|---|---|
| `Int_Glob` | 5 | 5 |
| `Bool_Glob` | 1 | 1 |
| `Ch_1_Glob` / `Ch_2_Glob` | A / B | A / B |
| `Arr_1_Glob[8]` | 7 | 7 |
| `Arr_2_Glob[8][7]` | **60** | `Number_Of_Runs + 10` = 50 + 10 |
| `Ptr_Glob`: Discr / Enum_Comp / Int_Comp / Str_Comp | 0 / 2 / 17 / match | 0 / 2 / 17 / match |
| `Next_Ptr_Glob`: Discr / Enum_Comp / Int_Comp / Str_Comp | 0 / 1 / 18 / match | 0 / 1 / 18 / match |
| `Int_1_Loc` / `Int_2_Loc` / `Int_3_Loc` | 5 / 13 / 7 | 5 / 13 / 7 |
| `Enum_Loc` | 1 | 1 |
| `Str_1_Loc` / `Str_2_Loc` | match | match |

The only non-matching entries are the two pointer values, which Dhrystone itself labels
"(implementation-dependent)".

Both benchmarks now validate on the eight-fix build: **CoreMark** (3/3 reference CRCs) and
**Dhrystone** (18/18 self-checks). Together they are the heaviest real-compiled-C exercise in the
suite, with RVC throughout.
