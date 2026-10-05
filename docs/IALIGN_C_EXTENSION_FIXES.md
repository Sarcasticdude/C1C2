# IALIGN=16 (C extension) fixes — 2026-09-25

Concordia-2 implements C (`misa = 0x8000_0000_0014_1105`, bit 2 set), so **IALIGN = 16**.

**Three** places in the RTL assumed IALIGN = 32 and are fixed here. A **fourth** change I made
to `MEDELEG_WR_MASK` was **wrong** and has been reverted -- that site was already correct. It is
kept in the table below because the reason it was wrong is the most transferable lesson on this
page: CVW parameterizes it on `P.ZCA_SUPPORTED`, but Sail -- which is what the ACT signatures
are generated from -- does not. **Where CVW and Sail disagree, Sail is binding.**

## Summary

| # | Site | Was | Now | Reference | Severity |
|---|------|-----|-----|-----------|----------|
| 1 | `data_path.sv:6849` `inst_addr_malign_mem` | `pc_sel_mem_v & \|pc_jump_mem[1:0]` | `pc_sel_mem_v & pc_jump_mem[1] & ~misa_csr_reg[2]` | cvw `ifu.sv:405` | **fatal** — every taken RVC branch to a 2-mod-4 target trapped |
| 2 | `csr_file.sv:451/471` `MEPC/SEPC_WR_MASK` | `...FFFC` (clears bit[1]) | `IALIGN16 ? ...FFFE : ...FFFC` | cvw `csr.sv:204` | **fatal** — any trap at a 2-mod-4 PC recorded `mepc = pc−2` |
| 3 | `csr_file.sv` `MEDELEG_WR_MASK` | `...B3FF` | **REVERTED — `...B3FF` kept** | measured against Sail | **was wrong**; see below |
| 4 | `csr_file.sv:1277/1279` interrupt `epc` | `cinst_pc + 4` | `commit_seq_next_pc_i` (pc+2 or pc+4) | — | **fatal** — an interrupt after any RVC instruction skipped the next one |

`MISA_VAL` is now the single source of truth: `assign misa = MISA_VAL` and
`IALIGN16 = MISA_VAL[2]` derive from one constant, so **rule 2** cannot drift from `misa` again.
(Rule 3 no longer references `IALIGN16` at all, since it was reverted to an unconditional
constant.) No new `ifdef` flags were added.

## Measured results

Each fix has a directed test that **fails on the unfixed build and passes on the fixed one** —
so none of these passes is vacuous.

### Fix 1 — spurious instruction-address-misaligned on taken RVC branches

`scratchpad/dtest2/branch_misalign.S`: two taken `beq`s differing only in their own alignment.

| build | x21 (via 2-mod-4 branch) | x22 (via 4-mod-4 branch) | x18 stage | x20 err | x23 traps |
|-------|---|---|---|---|---|
| before | **0** | 1 | 3 (stuck) | 0 | 0 |
| after  | **1** | 1 | 99 (end) | 0 | 0 |

Measured mechanism (`IADU_PROBE` + `BRPROBE`, `scratchpad/diag/iap_run.log`):

- The branch adder was **correct**: `pc_exe=0x80000056 imm=8 target=0x8000005e`.
- The redirect reached IF1 correctly (`ipc1=0x8000005e`, t=201550000).
- A **second flush** fired one cycle later (t=202350000) — the spurious trap — and fetch
  resumed at `0x80000068`, executing the garbage word `0x8b930000`.

This is a regression introduced earlier in the same session: the check was widened to
`|pc_jump_mem[1:0]` to make the *pre-C* ACT config (`Zca: false`) trap on `+6` targets. Once C
was enabled it fired on every legal 2-mod-4 target.

It explains why all 11 riscv-dv programs wedged: riscv-dv's prologue is
`csrr t0,mhartid` / `c.li t1,0` / `beq t0,t1,+4`, which puts a taken 32-bit branch at
`0x80000006` — 2-mod-4.

### Fix 2 — mepc/sepc lost bit[1]

`scratchpad/dtest2/mepc_rvc.S` (new): `ebreak`/`c.ebreak` at both alignments, 4 cases. The
handler resumes from *expected pc + size* rather than the `mepc` it read, so a wrong `mepc` is
recorded without cascading into a runaway.

| build | x20 err | x24 first bad mepc | x25 case | x27 traps | x18 stage | A/B/C/D arrived |
|-------|---|---|---|---|---|---|
| before | **2** | `0x80000064` (trap PC was `0x80000066`) | 1 | 8327 (runaway) | 5 (stuck) | 1/1/1/**0** |
| after  | **0** | — | — | 4 | 99 (end) | 1/1/1/1 |

`mepc = 0x80000064` for a trap at `0x80000066` is exactly `pc − 2`. `mcause = 3` (breakpoint)
in both builds, so the traps really fired.

The mask was applied on **every trap entry**, not just on CSR writes, so `mret`/`sret` resumed
two bytes early — mid-instruction in RVC code.

Silent until now because the directed tests are `.option norvc` and xv6's trap PCs happened to
be 4-mod-4. It could not have stayed silent in Linux, where RVC is pervasive.

### Fix 4 — interrupt epc after a compressed instruction

`scratchpad/dtest2/int_epc_rvc.S` (new): a straight chain of 400 `c.addi x21,1`. Every entry is
2 bytes, so `pc+4` lands on another `c.addi` boundary — a wrong epc skips exactly one increment
per interrupt and is otherwise silent.

| build | x21 increments (want 400) | x22 in-chain interrupts | x20 err | x18 stage |
|-------|---|---|---|---|
| before | **376** | 25 | 1 | 99 |
| after  | **400** | 25 | 0 | 99 |

Same 25 in-chain interrupts either way, so the comparison is controlled: 24 increments lost
before, none after.

The ROB now carries `seq_next_pc` per entry, written at dispatch from `pc_plus_4_id` (the IF2
bus field `is_comp_if2 ? pc_plus_2_if2 : pc_plus_4_if2`). The existing `next_pc` field could not
be used — it is written only for redirecting instructions, which is why an earlier attempt to
use `commit_next_pc` unconditionally read garbage.

### Fix 3 — REVERTED. medeleg[0] stays writable

This one was **wrong**, and it is the clearest lesson of the day.

I masked `medeleg[0]` read-only 0 on two grounds: CVW does it
(`MEDELEG_MASK = ZCA_SUPPORTED ? 16'hB3FE : 16'hB3FF`), and a pre-existing comment in
`csr_file.sv` recorded Sail's value as `0xcb3fe` — bit 0 clear. The reasoning is sound in
isolation: with IALIGN=16 the exception can never be raised, so the bit may be read-only 0.

Then I measured it instead of trusting the comment. `scratchpad/dtest2/medeleg_warl.S`
writes `-1` to `medeleg` and reads it back:

| model | `medeleg` readback | bit 0 |
|---|---|---|
| Sail (`concordia2-rv64ima`, `Zca: supported: true`) | `0x00000000000CB3FF` | **SET** |
| Concordia after the revert | `0x00000000000cb3ff` | **SET** — matches |

Sail keeps the bit writable. The old comment was simply wrong, and CVW and Sail genuinely
disagree here. **ACT signatures are generated from Sail, so Sail is the binding reference,
not CVW.** Reverted to `16'hB3FF` unconditionally.

`mideleg` reads back `0x222` on both, and `misa` is `0x8000000000141105` on the DUT.

**The conflict, and how it was settled.** `Sm_mcsr_access-00` *fails* at `0xB3FF` and *passes*
at `0xB3FE`, which looked like evidence that fix 3 was doing real work and my Sail measurement
was somehow off. Two checks settled it:

1. The test writes **all-ones** to `medeleg` -- the same value my probe used -- and then masks
   the readback with **`0xdbbfe`** before signing. **Bit 0 is clear in that mask**, so the test
   is indifferent to `medeleg[0]`.
2. A full ACT run with fix 3 reverted: **PASS=300 FAIL=10 TIMEOUT=2**, a byte-identical failure
   set to the run containing it, and `Sm_mcsr_access` **PASS**.

So fix 3 never affected any ACT test; **fix 2 rescued `Sm_mcsr_access`**. The revert stands on
the direct Sail measurement at no cost.

## Scope note

With `misa.C` hardwired to 1, `inst_addr_malign_mem` is now permanently 0 and the RTL is
C-only-correct by construction. The `*.bak_noC` ACT configs will disagree with it; they are dead
configs, not a signal.

## ACT: before/after on the same 312 ELFs

Two full runs of the C-enabled suite, identical harness, differing only in the RTL.

| build | PASS | FAIL | TIMEOUT |
|---|---|---|---|
| fix 1 only (baseline) | 278 | **32** | 2 |
| fixes 1 + 2 + 3 + 4 | 300 | **10** | 2 |
| fixes 1 + 2 + 4 (fix 3 reverted) -- **final** | 300 | **10** | 2 |

The last two rows have identical failure sets, which is what proves fix 3 was inert.

The 10 remaining failures are a **strict subset** of the 32: **22 tests fixed, 0 regressions.**

Fixed by fixes 2/4:

| group | tests |
|---|---|
| `rv64i_Zca_Zca-c.*` | `c.addi c.jalr c.jr c.li c.lw c.mv c.sdsp c.slli c.swsp` (9) |
| `priv_PMPZca_*` | `aligned_{napot,off,tor} cret_{napot,tor} legal_lwrx misaligned_{off,tor}` (8) |
| CSR access/walk | `Sm_mcsr_access Sm_mcsr_addr Sm_scsr_from_m S_scsr S_scsr_addr` (5) |

These are exactly the tests that trap at 2-mod-4 PCs or take interrupts in RVC code, which is
what fixes 2 and 4 correct.

## Still failing (10), and 2 timeouts

```
priv_ExceptionsS_ExceptionsS-00          priv_InterruptsS_InterruptsS-00
priv_ExceptionsSm_ExceptionsSm-00        priv_InterruptsSSm_InterruptsSSm-00
priv_ExceptionsSv_sv39_exceptions_Smode  priv_PMPZca_PMPZca_misaligned_napot-00
priv_ExceptionsSv_sv39_exceptions_Umode  priv_Sstvala_Sstvala-00
priv_ExceptionsU_ExceptionsU-00
priv_ExceptionsZc_ExceptionsZc-00
TIMEOUT priv_Sv_sv39_nleaf_pte_DAU_Smode / _Umode
```

All 10 fail identically in the baseline, so none is a regression.

`PMPZca_misaligned_napot-00` is the one interesting survivor -- the only `PMPZca_*` still
failing -- and its own header says it exercises *"an uncompressed jalr straddling the start and
the end of the second of three consecutive NAPOT regions."* A 32-bit fetch straddling a PMP
region boundary needs **both** halves checked; Concordia checks one PA per fetch. CVW handles
this with its `Spill` path (`ifu.sv:152 if(P.ZCA_SUPPORTED) begin : Spill`). A structural IFU
gap adjacent to the IALIGN work but distinct from it, and not a regression. The two timeouts are
`Sv_sv39_nleaf_pte_DAU_{S,U}mode`; their cause has **not** been established (they are not the
previously-recorded `mhpmevent` timeouts — that was a misattribution on my part).

## riscv-dv lock-step

| stage | result |
|---|---|
| before the IALIGN fixes | all 11 wedged at retire #22, 300k+ garbage retires |
| after the IALIGN fixes | 2 M-mode **MATCH**; 9 S/U diverged at retire ~#195 |
| + drop all trapped entries | divergence moved to ~#201 -- **wrong direction** |
| + drop only *fetch*-faulted entries | **11 of 11 MATCH, 0 DIVERGE** |

Getting the filter right took two attempts, and the second is the informative one. Dropping
*every* trapped entry over-corrected: a side-by-side index diff showed the DUT running one
**ahead** of Sail from the handler onward, because Sail **does** list an instruction whose
*execution* faults (the misaligned `sd` at `0x80001002`, Sail step [201]). Only a *fetch* fault
is unlistable by a golden model -- no instruction was ever fetched. Hence
`FETCH_FAULT_CAUSES = {0, 1, 12}` in `load_dut`, with the cause carried as an 8th `CS` field.

**Residual risk, and how to guard it.** This filter trades a false-positive `DIVERGE` for a
possible false-negative `MATCH`: a **genuinely spurious** DUT fetch fault is now dropped and the
streams re-align to `MATCH`. That is exactly the defect class fix 1 was — so the verdict alone
is no longer sufficient. `dv_compare.sh` prints `dropped N` as its own column for this reason.
**A nonzero drop count must be corroborated against a trap at the same point in the Sail trace
before the `MATCH` is believed.** For the current 9 S/U programs that corroboration is done: the
one dropped entry per program is the `mret` to the program's self-truncated `mepc`, and Sail
traps there too.

**These MATCHes are not full passes, and the reason is not the core.** The 9 S/U programs stop
after ~270 retires (0.3-0.4% of Sail's 67-79k reference) because the *generated program* aborts
itself:

```
80000198: slli s4,s4,0x34   #  mepc_setup masks the init address:
8000019a: srli s4,s4,0x34   #    0x800001ee -> 0x1ee
8000019e: csrw mepc,s4
800001ea: mret              #  -> 0x1ee, PMP denies -> instruction access fault
80001000: mtvec_handler     #  routes the unexpected trap to ...
80002770: test_done: li gp,1 ; ecall    #  <- the TB ends the test here
```

Every instruction the DUT executes agrees with Sail, including the jump to `test_done`. Sail
simply keeps going past the `ecall` because it does not treat `ecall` as exit. So this is a
**riscv-dv target-config coverage limit** (`mepc_setup` producing a 12-bit `mepc`), not a DUT
defect. Raising S/U coverage means fixing the generator config, and is the obvious next task.

The 2 M-mode programs reach 15144 and 9339 retires (15-22% coverage) and stop the same way.

## Directed suite (61 binaries: 57 pre-existing + `branch_misalign` + `mepc_rvc` + `int_epc_rvc` + `medeleg_warl`)

Run on the **shipped** config (`obj_dir_final`, fix 3 reverted): 61 binaries, and the only
non-clean rows are the same pre-existing three. Critically **`deleg` passes** (`err=0
stage=9`) — that is the test that exercises delegation, so the reverted `medeleg` mask is
covered by a real test and not just by the ACT diff.

All zero-error except `m2_HI`/`m2_LO` and `mw`, and all three are pre-existing:

- `m2_HI` **times out identically on the unfixed and fixed builds** (rc=124).
- `mw` is a **broken orphan test**, and carries no signal either way. It has no `.S` source in
  the tree. With `--assert` it aborts on `a_exc_entry_unsafe` (rob.sv A1b) at the *identical*
  simulation time 12844750000 on both the unfixed and fixed builds. Rebuilt **without**
  `--assert`, it never terminates: it spins in an instruction-access-fault loop at
  `VA=0xffffffff8000011c` (`PA=0xffffff8000011c`, `PMA=1 PMP=0 TLBMiss=0`, `satp` Sv39 on) past
  200k retires. The PA is far beyond DRAM, so PMP denying it is correct. A1b flags the stamp
  that happens during that loop; whether A1b is sound is therefore untestable from this binary.
  **Recommendation: recover the source or drop `mw` from the suite** -- it currently only
  produces an abort that looks like a failure.
- `pmpp` reports `err=0xf00 stage=0x20000000`, which are data values in that test, not the
  error/stage convention.

None of the three is affected by the IALIGN fixes.

## Final state and verification

Final RTL: fixes 1, 2 and 4 in; fix 3 reverted. `MISA_VAL` is the single source of truth
(`assign misa = MISA_VAL`, `IALIGN16 = MISA_VAL[2]`), so the IALIGN rules cannot drift from
`misa`. No new `ifdef` flags; the temporary `BRPROBE`, `IADU_PROBE` and `XRET_SV39_PROBE`
diagnostics have all been removed (the last one's header stated the misdiagnosis above, and a
stale comment misleads the next reader).

`obj_dir_final` builds clean (rc=0, no new width/range warnings) and re-passes the four
directed measurements:

| test | result |
|---|---|
| `branch_misalign` | stage 99, err 0, x21=1 (2-mod-4 branch arrives), x22=1 |
| `mepc_rvc` | stage 99, err 0, all four alignments resume exactly |
| `int_epc_rvc` | stage 99, err 0, **x21=400/400**, 25 in-chain interrupts |
| `medeleg_warl` | **x19=0xcb3ff** (matches Sail), mideleg 0x222, misa 0x8000000000141105 |

Suite totals on the final configuration: **ACT 300 PASS / 10 FAIL / 2 TIMEOUT of 312**
(baseline 278/32/2, zero regressions) and **riscv-dv 11 of 11 MATCH, 0 DIVERGE** with the
coverage caveat above.

## riscv-dv S/U coverage: a bug in riscv-dv's own PMP defaults — FIXED

The 9 S/U programs self-aborted after ~270 instructions. Root cause is a degenerate case in
`riscv-dv/src/riscv_pmp_cfg.sv`:

```systemverilog
function bit [XLEN-1:0] assign_default_addr_offset(int num_regions, int index);
  offset = pmp_max_offset / (num_regions - 1);   // num_regions == 1 -> divide by zero -> 0
  offset = offset * index;                        // index 0 -> 0
```

`pmp_num_regions` defaults to **1**, so the single TOR entry's top collapses onto `main`
exactly, permitting only `[0, main)`. But riscv-dv also generates page tables and places them
**above** `main` (observed at `0x80012000`, ~64 KiB above `main = 0x80002778`). With one PMP
entry configured and no entry matching, an S/U access is denied — so the HPTW's implicit
page-table read faults:

```
MMU_DBG[D]: LoadAccessFault VA=0x80012000 PA=0x80012000 PMA=0 PMP=1
```

`PMA=0 PMP=1`: the address is in DRAM; PMP refused it. **Concordia was correct; the generated
program was wrong.** The walk fails, the fetch takes an instruction access fault, and
riscv-dv's own handler routes the unexpected trap to `test_done`.

Note the `mepc_setup` 12-bit mask is **not** a bug: riscv-dv deliberately runs S/U programs at
virtual addresses starting from 0x0, keeping the low 12 bits as the page offset
(`riscv_asm_program_gen.sv:816`, "Virtual address starts from address 0x0").

**Fix (config only, no RTL):** `+pmp_num_regions=2 +pmp_max_offset=400000` on the 7 S/U tests in
`riscv-dv/target/concordia2/testlist.yaml`. Two regions give TOR tops at `main` and
`main + 4 MiB`, so `[0, main+4MiB)` is permitted and the page tables are covered. Verified in the
regenerated program: `pmpcfg0 = 0xf0f` (both entries TOR|X|W|R), `pmpaddr1 = (main+0x400000)>>2`.

### Result

| | before | after |
|---|---|---|
| programs matching | 11 of 11 | 11 of 11 |
| retires (S/U) | 262–270 | **2 969 – 18 923** |
| reference coverage | 0.3–0.4% | **4.2–30.3%** |
| fetch-faulted entries dropped | 1 per S/U program | **0 on every program** |

`dropped 0` everywhere is the stronger result: the verdicts no longer depend on the fetch-fault
filter at all, so the residual risk noted above does not apply to these runs.

Two harness gotchas worth recording:

- `run.py --target concordia2` fails with *"Unsupported pre-defined target"* — `--target` only
  accepts run.py's hardcoded list. Use **`--custom_target target/concordia2`**.
- `--isa rv64imac` makes gcc reject every `csr*` and `fence.i` in the generated assembly. Pass
  **`--gcc_opts="-march=rv64imac_zicsr_zifencei"`** — the `=` form, because argparse cannot take
  a value starting with `-`. A `gcc_opts` containing `march` overrides run.py's default.

11 of 12 programs rebuilt; `c2_amo_s_0` failed to generate and is absent.

## Next tasks, in the order I would take them

1. **`ExceptionsSv_sv39_*` (2 FAIL) + `Sv_sv39_nleaf_pte_DAU_*` (2 TIMEOUT)** -- all four are
   Sv39 page-table behaviour and are plausibly one defect. Highest-value remaining ACT group.
2. **`PMPZca_misaligned_napot`** -- PMP checking of a 32-bit fetch straddling two regions; needs
   a CVW-style `Spill` path in the IFU.
3. **`ExceptionsS/Sm/U/Zc`, `InterruptsS/SSm`, `Sstvala` (7 FAIL)** -- trap/`stval` reporting
   rules; these need per-test signature diffs, which the harness does not currently emit.
4. **`mw` high-half variant** -- `mw.S` is recovered byte-exact (`MW_RECOVERED.md`), and it
   exposed a flaw in the test: a cancelling `sub`/`add` means the high-half mapping it installs
   is never exercised. Fixing that settles whether megapage PA composition is wrong, which
   matters because Linux runs from exactly that alias.
5. **Raise riscv-dv coverage further** -- still only 4–30%; the programs now end on their own
   `test_done` rather than on a fault, so the next limit is `instr_cnt`/program length.

## Not claimed

The unexplained `modprobe` instruction-access fault and the ld.so register loss are **not**
attributed to these fixes. ld.so is already root-caused to the ROB exception stamp
(`DFAULT_ATTRIB_FIX`). Fixes 2 and 4 do change post-trap control flow in RVC code, so they are
worth re-checking against the `modprobe` fault once Linux runs again -- as a hypothesis, not a
conclusion. I briefly claimed the riscv-dv divergence reproduced the open
`linux-instr-access-fault` in simulation; it does not, and that bug remains open.

---

# The riscv-dv S/U divergence: a trace-path defect, not a core defect (2026-09-25)

With the four IALIGN fixes in, the riscv-dv programs no longer wedge at retire #22. The two
M-mode programs now lock-step **MATCH** for 15144 and 9339 retires. All nine S/U-mode programs
diverged at retire ~#195 — at the `mret` that first enters S-mode.

## Two wrong diagnoses, and what the probe actually showed

I first read this as an Sv39 translation bug: the fetch PA came out as `0x1ee` = `VA & 0xFFF`,
which looks exactly like a zero PPN, and the delivered fault was cause 1 (instruction **access**
fault) where cause 12 (**page** fault) seemed due. I also tied it to the open
`linux-instr-access-fault`. **Both readings were wrong.**

`XRET_SV39_PROBE` (data_path.sv, `scratchpad/diag/dvdbg/xsv.log`) showed:

```
MMU_DBG[I]: InstrAccessFault VA=0x1ee PA=0x1ee PMA=1 PMP=0 TLBMiss=0
[XSV] pc_if1=0x1ee PA=0x1ee | itlbmiss=0 selhptw=0 | iaf=1 | priv=3 satp=8000000000080012
```

`VA` itself is `0x1ee`. No translation is involved — privilege is still M, so translation is
off and PA = VA. The **program** truncates `mepc` deliberately:

```
80000190: auipc s4,0x0        # s4 = 0x80000190
80000194: addi  s4,s4,94      # s4 = 0x800001ee  (init)
80000198: slli  s4,s4,0x34    # << 52
8000019a: srli  s4,s4,0x34    # >> 52  -> keeps only the low 12 bits -> 0x1ee
8000019e: csrw  mepc,s4       # mepc = 0x1ee, on purpose
```

The DUT's arithmetic is exactly right — retire #173 = `0x1ee0000000000000`, #174 = `0x1ee`. So
`mret` to `0x1ee` in M-mode, with PMP denying it, is **correct**, and both DUT and Sail trap.

## The real discrepancy

The DUT emits **one extra trace entry** at `0x1ee` before the trap; Sail emits none.

`rvfi_valid` is deliberately asserted for an excepting ROB head (`data_path.sv`
RVFI_RETIRE_FIX) so that an instruction whose register write was destroyed still appears —
that is what made the ROB stamp defect visible, and it is worth keeping. But a trapped
instruction does not retire, so no golden model emits it. Keeping it desynchronised the
comparison by one at the first fault, which surfaced as a spurious DIVERGE on 9 of 9 S/U
programs.

The ROB is correct here: `commit` excludes excepting entries (`ROB_NO_RETIRE_EXC`), so nothing
is architecturally committed. Only the trace was wrong.

**Fix, in the trace path only — the core is untouched:**

- `tb/tb_mig_top.sv`: a 7th `CS` field carrying `commit_exception`.
- `scratchpad/cosim/cosim.py`: `load_dut` drops entries with that flag set. Traces written
  before the field existed have 6 fields and still parse.

`rob_head_commit` also drives `int_boundary_ok`, so it was left alone rather than narrowed.

## Not the Linux instruction-access-fault

I briefly claimed this reproduced the open `linux-instr-access-fault` in simulation. It does
not. The access fault here is PMP correctly denying a low physical address that the test asked
for. That bug remains open and unreproduced in sim.
