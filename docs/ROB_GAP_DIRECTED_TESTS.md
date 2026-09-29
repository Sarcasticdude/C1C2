# Concordia-2 ROB-interface gap: directed tests

Tests live in `scratchpad/dtest2/`. Built with
`riscv64-unknown-linux-gnu-gcc -march=rv64imac_zicsr_zifencei -nostdlib -nostartfiles -T link.ld`.
Run with `./obj_dir_<cfg>/Vtb_mig_top +act_bin=<test>.bin +sim_timeout=6000000`.

## The gap

`data_path.sv:7710` (baseline, `DFAULT_DEFER_EPC` without `DFAULT_ATTRIB_FIX`):

```systemverilog
.rob_id_mem (dfault_fire ? rob_head : rob_id_mem),
```

`dfault_fire = pf_now | pf_q` (`data_path.sv:3963`); `pf_q` holds for the whole time the
faulting memop is parked in MEM. So for that window every MEM-stage ROB event is indexed by
`rob_head` rather than by the instruction it belongs to. In `rob.sv:632-650` **one** block,
indexed by `rob_id_mem`, drives seven entry fields plus the selective-flush range, `tail`
and `num_entries`:

```systemverilog
if (pc_sel_mem | sfencevmaM | fenceiM | exception_mem | trap_mret_mem | trap_sret_mem) begin
  rob_entries[rob_id_mem].pc_select      <= pc_sel_mem;
  rob_entries[rob_id_mem].exception      <= exception_mem;   // ASSIGNED, not set
  rob_entries[rob_id_mem].exception_code <= exception_code_mem;
  rob_entries[rob_id_mem].mtval_value    <= mtval_mem;
  ...
  for (int i = 0; i < DEPTH; i++)
    if ((i[PTR_WIDTH-1:0] - head) > (rob_id_mem - head)) rob_entries[i] <= '0;
  tail <= (rob_id_mem + 1) % DEPTH;
end
```

BOOM v4 gives every ROB-directed message its own `Valid(UInt(robAddrSz.W))`, so this cannot
happen: `rob.scala:436` stamps `rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx))` — the
exception carries the *faulting* uop's index — and `rob.scala:440` asserts
`rob_unsafe(...)` on the stamped row.

## Why it stayed invisible

The trap report is **correct**. `DFAULT_DEFER_EPC` captures the faulting instruction's PC in
`dfault_pc_q` (`data_path.sv:3987`) and overrides the ROB's `commit_exception_pc`, and
`exception_code` / `mtval_value` are the store's own. So `mepc`, `mcause` and `mtval` all name
the real faulting instruction, one trap per fault, handler returns cleanly.

The damage is elsewhere: the instruction sitting at `rob_head` gets `exception <= 1` stamped on
it, and `rob.sv:847`

```systemverilog
commit_reg = rob_entries[head].reg_write & ~rob_entries[head].exception;
```

**silently discards its register write.** The victim has `complete=1` and the correct result
already in `rd_data`. There is no trap on it, no re-execution, nothing to repair it.

## Results (baseline = `obj_dir_suppress` / `obj_dir_dfcb`; fixed = `obj_dir_dfafix`)

| test | what it checks | baseline | + `DFAULT_ATTRIB_FIX` |
|---|---|---|---|
| `auipc_pf.S` | value of `x27` after an `auipc`/`addi` pair + faulting store | **2999/3000 wrong**, delta `0x60c` | 0/3000 |
| `robgap_epc.S` | `mepc` names the faulting store | 0 bad of 2000 (report is correct) | 0 |
| `robgap_epc.S` | `[SUPPRESS]` destroyed writes | **1999** (victim `pc=0x800000e0` `rd=x27` `complete=1` `rd_data=0x7ffe9ad0`) | **0** |
| `robgap_consist.S` | opcode at `mepc` is a STORE (`0x23`) | 0 inconsistent — but see caveat below | — |
| `robgap_consist.S` | `[SUPPRESS]` destroyed writes | **1998** | — |
| `robgap_coincide.S` A | two `li`s before a faulting store, checked in software | **1499 lost of 1500** | **0** |
| `robgap_coincide.S` B | same with `sfence.vma` after the store | **1500 lost of 1500** | **0** |
| `robgap_coincide2.S` | as above but an indirect `jalr` (control) | identical: 2999 of 3000 | — |
| `robgap_age2.S` | forward progress, store-first phase | **stalls: counter 0, 7935 faults** | completes, 2000 faults |
| `robgap_age3.S` | as above, phases swapped to expose the victim | **7813 faults for 1000 iters** | — |
| `robgap_livelock.S` | store-first loop in isolation (control) | **passes** — 500/500, `SUPPRESSED=0` | passes |

Caveat on `robgap_consist.S`: its handler decodes the opcode at `mepc` but never reads
`mcause`, so it assumes the cause is 15. An instruction-access fault, or a fault on the
handler's own `lw t1,0(t0)`, would register as a false inconsistency. Its "0 inconsistent"
result is corroborated independently by `robgap_epc.S`, which compares `mepc` against the
faulting store's address directly, so the conclusion stands — but the row overstates what the
code checks. Gate it on `mcause == 15` before citing it alone.

`robgap_coincide.S` is the strongest test because it needs no RTL probe: the handler compares
the two registers written immediately before the faulting store against their expected
constants, so it fails from software alone and can run on silicon.

Victim in phase A: `pc=0x80000118 rd=x10 complete=1 rd_data=0x33334444` — the `addiw`
completing `li x10,0x33334444`, i.e. the instruction immediately before the store, with its
correct value already computed.

## Silicon relevance

The ld.so failure has the same shape:

```
1660c: auipc s11,0xfffea     # s11 = B + 0x60C
16610: addi  s11,s11,-1548   # s11 = B          <- write LOST
16614: sb    a3,-538(s6)     # first write to the .data page -> store page fault
```

Measured on silicon: `l_addr = 0x906FA60C`, low bits `0x60C` = exactly the `addi` immediate,
i.e. `s11` kept the `auipc` value. Same mechanism, same delta.

## `robgap_age3.S`: the mechanism, and the same pattern arriving unbidden

`robgap_age2.S` phase B made zero forward progress on baseline (`stage=5`, counter `x19=0`,
7935 faults) while the fixed build completed (`stage=99`, `x19=1000`, 2000 faults = one fault
per iteration). My first explanation was wrong: I guessed the faulting store, being first in the
loop body, left the previous iteration's `addi x19,x19,1` at `rob_head`.
`robgap_livelock.S` isolates exactly that loop and **passes on baseline** (`x19 = 500 = x24`,
`stage=99`, `SUPPRESSED=0`), so a store-first loop by itself does not destroy the counter.

`robgap_age3.S` swaps the phase order so the store-first phase runs first and its `[SUPPRESS]`
victims are the ones printed (the print caps at 10). That gives the mechanism directly:

```
[SUPPRESS] reg write THROWN AWAY: head=13 rd=x29 pc=000000008000010c complete=1 rd_data=0000000080000118
```

and `pc=0x8000010c` is:

```
0000000080000100 <sloopA>:
    80000100:	00400913          	li	s2,4
    80000104:	00000d13          	li	s10,0
    80000108:	00000e97          	auipc	t4,0x0
    8000010c:	010e8e93          	addi	t4,t4,16 # 80000118 <contA>   <-- WRITE DESTROYED

0000000080000110 <loopA>:
    80000110:	000e0483          	lb	s1,0(t3)                        <-- load page fault
    80000114:	000f0023          	sb	zero,0(t5)

0000000080000118 <contA>:
```

The victim is the **`addi` of an `auipc`/`addi` pair** — byte-for-byte the ld.so pattern — with
`complete=1` and the correct result `0x80000118` already in `rd_data`, thrown away. `t4` (`x29`)
keeps the `auipc` value `0x80000108`, off by the `addi` immediate (16).

That register is the handler's return target (`csrw mepc, x29`), so control returns to
`0x80000108` instead of `contA`, and the loop cannot make progress: 7813 load-page faults where
1000 were expected. The counter `x19` is never the victim — the return address is.

Two things follow:

1. **The pattern is not special to how I wrote `auipc_pf.S`.** ld.so loses the `addi` of
   `auipc s11,0xfffea` / `addi s11,s11,-1548`, leaving `s11` off by the immediate. Here the same
   pair loses the same way, off by 16 — but it arrived by accident, in an unrelated test's
   preamble, rather than being placed there. That it reproduces unbidden rules out my having
   constructed a contrived case; it is *not* independent evidence for the ld.so mechanism, since
   it is the same construction. The evidence for ld.so remains the silicon measurement
   `l_addr = 0x906FA60C`, low bits `0x60C`.
2. **The defect is not store-specific.** The faulting instruction here is `lb` (phase A is
   load-first; `mtval` tallies 7813 load-page faults). Load and store page faults both destroy
   an innocent older instruction's write.

Note the distinction the `[SUPPRESS]` probe does not draw: a victim with `complete=0` that *is*
the faulting instruction is correct behaviour (a faulting load legitimately writes no `rd`).
Only a victim with `complete=1` that is not the faulting instruction is the defect. `robgap_age.S`
and `robgap_age2.S` phase A report the former; `robgap_age3.S`, `robgap_epc.S`,
`robgap_consist.S` and `robgap_coincide.S` report the latter.

## The age-arbitration gap is still untested

`robgap_age2.S` was built to test BOOM's `IsOlder` arbitration
(`rob.scala:670`), which Concordia has no equivalent of. It is non-vacuous in the sense that
both pages appear in `mtval` — but with the fix they appear **1000 each, one per phase**, never
concurrently, and there is exactly one fault per iteration. The older exception traps before the
younger memop is ever served, so two exceptions never coexist and nothing is arbitrated.
Reported age is correct in both orders (`x20=0`, `x21=0`), but that is because the situation
cannot arise, not because arbitration was shown to work. Testing it would need two faults
resolved in the same cycle, which the single-occupancy MEM stage appears to preclude — the same
structural reason `[DFCB]` reads zero.

## Vacuous / void tests — do not cite

- `robgap_age.S` — **void.** Intended to test age arbitration between concurrent exceptions
  (BOOM `rob.scala:670` `IsOlder(...)`, which Concordia has no equivalent of). `mtval` never
  once showed the second page (`x23=0`), so the two faults never coexisted and nothing was
  arbitrated. Its `SUPPRESSED=2000` is the *faulting load's own* `rd` (`complete=0`), which is
  correct behaviour, not the defect. Superseded by `robgap_age2.S`, which runs both orders and
  tallies per-page `mtval` as an explicit vacuity witness.
- Earlier vacuous tests, kept only as a record: `auipc_wb.S`, `auipc_press.S`, `auipc_exact.S`,
  `auipc_rob.S`, `auipc_board.S`, `auipc_umode_sim.S`, `wbclobber.S`, `trapu.S`,
  `auipc_pf_lin.S` (handler mapped the page permanently -> `FAULTS=1`, n=1 proves nothing).

## Resolved: the broader shared-index hazard is NOT reachable

The shared index predicts more than the lost write: a branch redirect, `sfence.vma`, `fence.i`
or `mret`/`sret` reaching MEM inside the window should *also* be applied to `rob_head`, which
would (a) clear an already-stamped exception via `exception <= exception_mem` with
`exception_mem=0`, losing the trap entirely, and (b) flush every entry younger than the head
rather than younger than the redirecting instruction, with `tail <= head+1`.

Measured, and it does not happen. `DFC_BASE` / `[DFCB]` is a standalone copy of the
`DFAULT_COINCIDE_DBG` counter placed outside `ifdef DFAULT_ATTRIB_FIX` — the original is nested
inside it at `data_path.sv:4010`, so it could never instrument the baseline. On the baseline
hardware, over 6000 fault events:

```
[DFCB] events applied to rob_head while dfault_fire: branch/xret=0  fence/sfence=0  exception=6000  total=6000
```

Zero branch redirects, zero fence/sfence. The reason is structural: `pf_q` is cleared by
`mem_wb_reg_en | mem_wb_reg_clr` (`data_path.sv:3960-3962`), so the window is open *exactly*
while the faulting memop occupies MEM, and MEM is single-occupancy — no other MEM-stage event
can coexist with it.

Two controls confirm this is structural rather than an artifact of branch prediction:

- `robgap_coincide.S` uses `xor`/`bnez` alternating every iteration; `robgap_coincide2.S`
  replaces it with an indirect `jalr`, which a simple frontend cannot predict. **Both produce
  byte-identical results** (`branch/xret=0`, 2999 destroyed writes) — so the branch never
  reaches MEM inside the window either way.
- phase B places `sfence.vma` in the instruction slot immediately after the faulting store and
  still yields `fence/sfence=0`: the trap flushes it before it reaches MEM.

Consequence: `DFAULT_ATTRIB_FIX` is sufficient. No additional fix is needed for the other
MEM-stage ROB events, because they cannot reach the window.

## Status of the fix

`DFAULT_ATTRIB_FIX` stamps the deferred fault on the faulting store's own entry when that entry
is still live, falling back to `rob_head` only if it has already retired:

```systemverilog
.rob_id_mem (dfault_fire ? (dfault_use_tgt_w ? dfault_tgt_id_w : rob_head) : rob_id_mem),
```

- destroyed writes: **1999 -> 0** on `robgap_epc.S`; `auipc_pf.S` mismatches **2999 -> 0**.
- ACT suite, `DFAULT_ATTRIB_FIX` alone: **243 PASS / 0 FAIL / 2 TIMEOUT**.
- ACT suite, combined with `TRAP_PRIV_FETCH{,2,3}` (`out_combo`): **243 / 0 / 2**. Synthesis
  started 10:45.

Counts alone would not establish "matches the reference", because the gate is `FAIL==0 &&
PASS>=243` — a newly timing-out test masked by a newly passing one is invisible to it. Compared
by **name**, the reference (`act_pmpq`, the silicon baseline, and `act_suppress`) times out on
exactly `priv_Sv_sv39_nleaf_pte_DAU_Smode` and `priv_Sv_sv39_nleaf_pte_DAU_Umode`, and
`act_dfafix`, `act_combo` and `act_tpf3` time out on the same two names and no others. (`act_base`
is an older config with 32 timeouts and is not the reference; nor are `act_ql`/`act_ql4`.)

### The fix is conditional — measured, and it never falls back

`DFAULT_ATTRIB_FIX` stamps the faulting memop's own entry only while that entry is still live;
otherwise it falls back to `rob_head`, where the original defect is still live:

```systemverilog
.rob_id_mem (dfault_fire ? (dfault_use_tgt_w ? dfault_tgt_id_w : rob_head) : rob_id_mem),
```

`SUPPRESSED=0` on a directed test only shows the fallback did not fire *there*. `DFALLBACK_DBG`
counts `dfault_fire & ~dfault_use_tgt_w` directly:

| workload | `dfault_fire` | stamped own entry | fell back to `rob_head` |
|---|---|---|---|
| `robgap_coincide.S` | 6000 | 6000 | **0** |
| `robgap_age3.S` | 2003 | 2003 | **0** |
| `auipc_pf.S` | 6000 | 6000 | **0** |
| 58 sv39/`Exceptions` ACT tests | 957 | 957 | **0 in every test** |

(56 of those 58 PASS with `DFAULT_ATTRIB_FIX`; the other two are the known
`priv_Sv_sv39_nleaf_pte_DAU_{S,U}mode` timeouts, which also time out on the baseline.)

So on every workload measured the fix is complete, not partial. This does **not** explain the
`out_dfafix` silicon regression ("dies at Btrfs loaded", IAF 5/5), which therefore needs a
different cause — the `TRAP_PRIV_FETCH` work exists for that, and `out_combo` is the test of it.

Not yet answered on silicon: an earlier `out_dfafix` bitstream (md5 `ecaf310e`) died earlier in
the boot, at "Btrfs loaded", with an instruction access fault 5/5 — which is why the
`TRAP_PRIV_FETCH` work was combined with it rather than shipped alone.
