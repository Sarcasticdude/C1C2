# Concordia-2 branch predictor: implementation plan

**Status 2026-10-13: phases 1-5 implemented, verified (regress 538/538, verif gates, directed BP
tests) and booted on the AXKU5 at 100 MHz (bitstream d73da0ff, WNS +0.146 ns): stage 1 -> login
−5.3%, boot CPI −8.5%, post-login workload −7.6% (matched back-to-back boots). See README.md.
Phase 6 not started; unit TB / formal not BP-aware.**

Base: branch `lsudq-cq-m100-fetch` (ifu_v2b + PMU + LSUDQ/CQ + AXI bursts, AXKU5, 100 MHz).
Reference design: CVA6 `core/frontend/` (bht.sv, btb.sv, ras.sv, frontend.sv).
File references are to `src/soc/core/` unless stated. DP = data_path.sv, IFU = ifu/ifu_v2b.sv,
PE = perf/c2_perf_events.sv.

## 1. Why

Silicon, Linux boot to login at 100 MHz (bitstream 6d2e9586, PMU read over JTAG after login):
taken branches/jumps cost **7.34 s = 7.8 %** of the 94.6 s of non-idle cycles (`REDIRECT_BRANCH`),
plus part of `ICACHE_MISS` (10.9 %), which also charges the refill after a redirect.
Concordia-2 has no predictor: every taken branch, `jal` and `jalr` redirects fetch from MEM.

## 2. Today's control-flow path (what changes)

| Step | Stage | Where |
|---|---|---|
| Fetch address `fva`, I-MMU, I$ index | IFU stage A | IFU:191-206, 339, 370 |
| I$ tag/PA compare, word pushed to FIFO (DEPTH 4) | IFU stage C | IFU:312-337 |
| Aligner: RVC/straddle split, decompress, `t_pc`, `t_pc_next` | IFU aligner -> IF/ID | IFU:240-294, 380-382 |
| Decode `branch`/`jump`/`jal`, imm | ID | decode_control.sv:84-99, DP:1057-1065 |
| Compare (SUB/SLT) and target `pc_jump_exe = (base+imm) & ~1` (base = rs1 for jalr) | EXE | DP:1309-1325, alu.sv:159 |
| Taken decision `pc_sel_mem = do_branch \| jump` | MEM | branch_controller.sv:22-35 |
| Redirect: `pc_sel_mem_v` (**not** gated by `inst_valid_mem`) -> IFU `redirect_any`, target `pc_jump_mem` | MEM | DP:532-541, IFU:105-114 |
| Flush: `branch_hazard = pc_sel_mem` clears IF/ID, ID/EXE, EXE/MEM | MEM | hazard_controller.sv:38, pipeline_controller.sv:49-59 |
| ROB: `flush_rst`, records `pc_select<=pc_sel_mem`, `next_pc<=pc_jump_mem` (used for the interrupt EPC) | MEM | rob.sv:219, 278-279, 363-383; DP:4395-4397 |

## 3. Target design: which part goes in which stage

**Revision 2026-10-13 (measured, chosen by the user): predict at the I$ push (stage C), not at the
aligner.** Sim (branchy, 513 taken redirects): on an I$ hit the target reaches the aligner 3 cycles
after the MEM redirect and MEM 2 cycles later, so a taken branch costs ~5 commit slots. Saving per
redirect point: ID registered 1, aligner registered 2, **stage C push registered 3** (more when fetch
runs ahead), stage A ~5. The predecode therefore runs on the word as it is pushed into the FIFO
(CVA6 `instr_scan` style) with a push-side RVC parse (`ps_strad`), the prediction is stored with
the word, and `fva` is steered in the next cycle. The aligner only attaches the stored prediction
to its token and drops the rest of that word. The table below is superseded where it says "aligner".


| Part | Lookup stage | Predicts | Verified in | Updated in |
|---|---|---|---|---|
| Pre-decode (branch/jal/jalr/call/return) | aligner (after decompress) | instruction class | — | — |
| **JAL target** = `t_pc + imm` | aligner | always taken, exact target | EXE (target compare) | none |
| **BHT** 2-bit counters, 256 entries (128 rows x 2 halfword slots) | stage C (indexed by word VA, read with the I$) -> FIFO metadata | branch direction | MEM | MEM, once per rob_id |
| Static fallback (backward = taken) | aligner | direction when BHT slot invalid | MEM | — |
| **RAS** 8 entries, circular, pointer checkpoint | aligner (top-of-stack register) | `ret` target | EXE compare, MEM | push/pop at aligner (speculative), repair on mispredict |
| **BTB** 64 entries (32 rows x 2), valid + partial tag + target | stage C (word VA) -> FIFO metadata | other `jalr` target | EXE compare, MEM | MEM on target mismatch |
| Predicted redirect of `fva` | IFU, **registered**: cycle after the token transfers | — | — | — |
| Mispredict detect + redirect | compare in EXE (registered), decide in MEM | — | — | — |

Rules:
- A prediction is only made for a token the aligner decodes as control flow; a non-control
  instruction always carries `pred_taken = 0` (no aliasing-induced redirects of plain code).
- Straddling 32-bit instructions are predicted only when complete (`T_STRADDLE`).
- Tables index by **virtual** PC (fetch is virtual, Sv39 at stage A). Sizes are parameters.

## 4. New signals (pipeline bus fields)

Add to IF/ID, ID/EXE, EXE/MEM (lib.sv structs), cleared with every bubble/flush:
`pred_taken`, `pred_target[63:0]`, `pred_src[1:0]` (none/BHT-or-static/RAS/BTB),
`ras_ckpt` (pointer + top value), `bht_idx/slot` (or recompute from PC).

`pc_plus_4` stays the **sequential** PC through the whole pipe (JAL/JALR link value and ROB
`seq_next_pc` depend on it).

MEM-stage definitions (all gated by `inst_valid_mem`, deduplicated on `rob_id_mem`):
```
actual_taken   = pc_sel_mem                              // unchanged branch_controller
tgt_mismatch_q = (pc_jump_exe != pred_target_exe)        // computed in EXE, registered to MEM
mispredict_mem = inst_valid_mem & ( (actual_taken != pred_taken_mem)
                                  | (actual_taken & pred_taken_mem & tgt_mismatch_mem) )
redir_target   = actual_taken ? pc_jump_mem : pc_plus_4_mem   // new arm: predicted-taken, actually not
```

## 5. Phases (each behind its own define, each bisectable)

### Phase 0 — measure (no RTL)
On the board after login, program over JTAG (M-mode): HPM set 2 bits 4-7 (cond branch, taken
branch, JAL, JALR), set 4 bit 13 (redirect events), and read with the classifier bank around a
fixed workload (e.g. `ls -R /`, a busybox script loop, lmbench lat_ctx). Compute
`REDIRECT_BRANCH / redirect_events` = cycles per taken redirect, and the mix. This ranks phases 2-5.

### Phase 1 — `BP_PLUMB`: plumbing, predictor tied off (must be cycle-identical)
1. Add the bus fields of §4; all predictions forced to "not taken".
2. MEM: replace the redirect condition `pc_sel_mem_v` by `mispredict_mem` in IFU input,
   `branch_hazard` (hazard_controller.sv:38) and `flush_rst` (rob.sv:219). This also applies the
   missing `inst_valid_mem` gate (DP:532-541, DEFECT_LOG F12).
3. **ROB split (correctness, not performance):** `mem_flush_fires` (flush younger) uses
   `mispredict_mem`; the **record** of `pc_select <= actual_taken`, `next_pc <= pc_jump_mem`
   (rob.sv:278-279) must still fire for every correctly predicted taken branch, or an interrupt
   taken on it gets EPC = pc+4 (DP:4395-4397 select). PMU set 2 bit 5 (`retire_redirect`) keeps
   meaning "taken".
4. IFU: new redirect target arm `pc_plus_4_mem` for "predicted taken, actually not".
5. Misaligned-target trap (DP:4114) stays on `actual_taken`.
6. Gate: with predictions tied off, the commit trace (tracer cycle column) of the full regression is
   identical to the pre-change build; all suites pass.

### Phase 2 — `BP_JAL`: fetch-stage JAL (no tables) — IMPLEMENTED at the push (see §3 revision)
Implemented in `ifu_v2b.sv` under `BP_JAL`: push-side predecode of `jal` / `c.j` (the low halfword
first; a `jal` straddling two words is not predicted), FIFO metadata `q_pv/q_ph/q_pt`, registered
`pr_v` -> `pred_redir` (kills C / the walk, steers `fva`, keeps the FIFO and IF/ID), aligner token
`t_pred` (carries the prediction, pops its word, `cursor <= target`), and a `resync` safety net
(refetch from the head token if the push and aligner parses ever disagree; asserted never to fire).
Original text (aligner variant):
1. Aligner pre-decode: `jal`/`c.j` (and calls) -> `pred_taken=1`, `pred_target = t_pc + imm`.
2. **New IFU redirect kind "predicted"** (registered): in cycle t the jal token transfers to ID
   normally; at t+1 `pred_redir_q` acts like `redirect_any` *inside* the IFU (drop younger FIFO
   words, kill C/walk, `fva/cursor <= pred_target_q`, no transfer that cycle) but does **not**
   clear IF/ID. Any external redirect (mispredict, trap, xRET, fence, dbg_ret) in t+1 wins and
   cancels it.
3. Update the checks this breaks: assertion IFU:417 (redirect without IF/ID clear: exempt the
   predicted kind), PC-sequence checker IFU:438-445 (`exp_pc = pred_target` after a predicted
   token), formal `ifu_v2b_fv.sv:101-113` (`fva == c_va+4`, cursor invariants), and the
   `tb_ifu_v2b` scoreboard (model the predicted redirect).
4. JAL never mispredicts (target exact); EXE compare must still be wired (later phases need it).

### Phase 3 — `BP_BHT`: conditional branches
1. BHT read at stage C commit/push, indexed by the word VA (row) — the two halfword slots of the
   row go into the FIFO entry with the word (2 x {valid, taken}).
2. Aligner: branch token -> slot by `t_pc[1]`; valid ? counter MSB : static (imm sign).
   Predicted taken -> Phase 2 mechanism with `pred_target = t_pc + imm`.
3. Update at MEM for every valid conditional branch, once per rob_id (PE:196-212 pattern;
   `pc_sel_mem` re-fires while MEM is held), skipped in debug mode. Counter reset `10`,
   valid reset 0. Write port conflicts with the C-stage read: write wins / read-old is fine.
4. Implementation: distributed RAM/flops (256 x 3 bit); keep the read off the I$ tag path.

### Phase 4 — `BP_RAS`: returns
1. RISC-V hint convention (link = x1 or x5): `jal/jalr` with rd=link -> push `t_pc_next`;
   `jalr` with rs1=link, rd!=link -> pop and predict top; rd=link and rs1=link, rs1!=rd -> pop
   then push; rs1=rd=link -> push only.
2. 8 entries, circular buffer + pointer, updated speculatively at the aligner transfer.
3. Each predicted instruction carries `ras_ckpt` (pointer + overwritten top); on any mispredict
   / trap / xRET / fence / dbg_ret restore from the redirecting instruction's checkpoint (or reset
   the RAS on trap/dbg_ret — simpler, costs only returns after a trap).
4. Target verified by the EXE compare (rs1 + imm vs `pred_target`).

### Phase 5 — `BP_BTB`: other `jalr`
1. BTB read at stage C push with the BHT (word-VA row, 2 slots); store the selected
   {valid, target} in the FIFO entry (lower slot wins if both halves are jalr).
2. Entry = valid + partial tag (e.g. 8 VA bits above the index) + target. **Empty at reset**;
   valid bits cleared on `fence.i`, `sfence.vma`, `satp` write and `dbg_ret`.
3. Predict only for a `jalr` token that is not a return; written at MEM only on target mismatch
   (or first resolution), once per rob_id, not in debug mode.

### Phase 6 (optional, later) — zero-bubble lookup at stage A
Index BTB/BHT with `fva` and steer the next `fva` in the same cycle (removes the remaining
predicted-redirect bubbles). Needs a tag/type check before predicting and is on the 19-level
redirect -> `commit` -> `fva+4` path: only after Phases 2-5 are measured on silicon.

## 6. Cross-cutting rules

- **Flushes:** trap, xRET, fence.i, sfence.vma, satp write and `dbg_ret` cancel any pending
  `pred_redir_q`, restore/reset the RAS, and (BTB) clear valid bits. The BHT is not flushed
  (direction hints only).
- **Wrong-path fetch safety:** BTB/RAS targets send fetch to arbitrary VAs. Fetch faults are
  carried as tokens and only act at commit (IFU:15-17); the late bus errors this adds are absorbed
  by `C2_BUSERR_DRAMONLY` / `C2_BUSERR_PCQUAL` — directed test required (§7).
- **Speculative table updates:** a MEM-stage update by an instruction later killed by an older trap
  only pollutes a hint; allowed.
- **Debug:** no table updates while halted/in debug mode; `dbg_ret` resets RAS and pending redirect.
- **PMU (contract change, bump schema 0x0002_0000 -> 0x0003_0000):** `REDIRECT_BRANCH` becomes
  "mispredict refill"; add category `REDIRECT_PRED` (bubbles after a predicted redirect, new CSR
  0xFE8) and set 2/4 events: mispredict cond / jalr / ret, predicted-taken, BTB hit, RAS hit/miss.
  Update `cycle_audit` reference model. The PMU is then no longer identical to 21397c3.
- **Timing (100 MHz, WNS 0.000; fetch OOC +0.081 ns):** predicted redirect registered; target
  compare in EXE registered to MEM (no 64-bit compare in MEM); BHT/BTB read in parallel with the
  I$ read at stage C, not in the aligner. Run `verif/timing/fetch_ooc.tcl` before every full build.
  Fallbacks: precompute `fva+4`, register the aligner output, or CDIV 14 (~93 MHz, needs new
  stage1 / fw_jump FDT / DTB).
- **Defines:** `BP_PLUMB`, `BP_JAL`, `BP_BHT`, `BP_RAS`, `BP_BTB` (each implies the previous),
  `lappend` lines in run_synthesis_y2.tcl and a new wrap (define pass-through trap).

## 7. Verification (every phase)

Gates: full `scripts/regress.py` (act, rvtests, dv vs Sail, dtest2, trapsafe, lsuq, dhrystone,
bootrom, xv6), `verif/` G4 directed lock-step, G5 `fetchgen_suite.sh <out> 20 1` (160 programs),
G7 halt stress, G8 `unit/ifu/run_v2b.sh` + formal `ifu_v2b` (+ mutants), PMU_ASSERT, then the
100 MHz build and a Linux boot on the AXKU5 (compare boot phases and the PMU bank with today).

New directed tests (verif/tests/bp/):
1. Mispredict both ways: predicted taken/not taken vs actual, every branch type, RVC and 32-bit.
2. RVC branch at `pc[1]=1`; two control instructions in one fetch word; straddling `jal`.
3. Predicted target that crosses a page / hits an ITLB miss / faults (fault charged only if committed).
4. Deep call/return chains (> RAS depth), recursion, tail calls (`jalr x0` non-return), x5 links.
5. **Interrupt on a correctly predicted taken branch: EPC = target** (Phase 1 ROB split).
6. Debug halt and resume in the middle of a wrong path; halt while `pred_redir_q` is pending.
7. Self-modifying code / `fence.i` with stale BTB entries; `sfence.vma` / `satp` change with
   aliased VAs.
8. Branch held in MEM by a long stall (uncached store): table updated exactly once.
9. Wrong-path BTB target to an undecoded address: no committed fault, bus-error counters as expected.
10. fetchgen: add a `predict` profile (loops with data-dependent exits, indirect jump tables,
    deep calls); keep `branchy`.

## 8. Expected gain and success criteria

Upper bound = the measured `REDIRECT_BRANCH` share (7.8 % of active boot cycles) plus the
redirect-induced part of `ICACHE_MISS`. Each phase reports, on silicon: boot-phase times (as in
`docs/LMBENCH_RESULTS.md`), the PMU bank, mispredict rate per type, and WNS. A phase ships only if
all gates pass, timing closes at 100 MHz, and boot time does not regress.

## 9. Open decisions

1. BHT size (256 vs 512) and BTB size/tag width — decide from Phase 0 numbers.
2. RAS repair: checkpoint restore vs reset on mispredict (start with reset; measure ret mispredicts).
3. Whether the PMU contract change is acceptable to the fetch-pipeline owner (21397c3).
