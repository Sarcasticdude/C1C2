# Concordia-2 branch predictor

Branch `bp-predictor-m100`. Board: Alinx AXKU5, core at 100 MHz. Code paths below are relative to
`src/soc/core/`.

## 1. In one paragraph

Without a predictor, every taken branch or jump is only discovered in the MEM stage. Fetch then
restarts at the target and everything fetched after the jump is thrown away. That costs about 5
cycles per taken jump, which was 7.8% of the CPU time of a Linux boot. The predictor guesses the
next address **while the instruction is still in fetch**, so fetch goes to the target early. The
guess is checked later in the pipeline; only a wrong guess still costs the full redirect.

## 2. Status

| Phase | Define | What it adds | Status |
|---|---|---|---|
| 0 | — | Measure the cost of taken branches | done: ~5 cycles each, 7.8% of boot CPU time |
| 1 | `BP_PLUMB` | Carry the guess down the pipeline; redirect only on a wrong guess | done |
| 2 | `BP_JAL` | `jal` / `c.j`: target = PC + immediate | done |
| 3 | `BP_BHT` | Conditional branches: taken or not? | done |
| 4 | `BP_RAS` | Function returns | done |
| 5 | `BP_BTB` | Other indirect jumps (function pointers) | done |
| 6 | — | Guess at the fetch address itself (fewer bubbles) | not started |

Each define needs the one before it. The 100 MHz build sets all five (`wrap_axku5_m100_bp.tcl`).

## 3. How a prediction flows

| Step | Stage | What happens |
|---|---|---|
| 1 | IFU stage A -> C | The fetch address reads the I$ **and** the BHT and BTB rows for that word. |
| 2 | IFU push (word enters the FIFO) | The word is predecoded: is there a jump or branch in it, and where? If one is predicted taken, the guess (target) is stored with the word. |
| 3 | IFU, next cycle | Fetch jumps to the guessed target. The sequential access already started is killed. Nothing in IF/ID is cleared. |
| 4 | Aligner -> ID | The predicted instruction leaves the FIFO carrying `pred_taken` and `pred_target`. The rest of its word (wrong path) is dropped. |
| 5 | EXE | The real target is computed and compared with the guess; the result is registered. |
| 6 | MEM | The real direction is known. **Right guess:** nothing happens. **Wrong guess:** redirect and flush (section 5). |
| 7 | MEM | The tables learn from the real outcome, once per instruction. |

Why decide at the push (step 2) and not later: a taken branch costs about 5 cycles. Deciding at the
push saves about 3 of them; deciding at the aligner would save only 2 (measured in simulation).

## 4. The parts

| Part | Answers | Used for | Size and rules |
|---|---|---|---|
| **PC + imm adder** | Where does it go? | `jal`, `c.j` (always taken) | No table. The target is exact. |
| **BHT** | Taken or not? | Conditional branches (target = PC + imm) | 128 rows x 2 slots, 2-bit counters. Row = PC[8:2], slot = PC[1]. No entry yet: a backward branch is guessed taken. |
| **RAS** | Where does this return go? | `ret` (`jalr`/`c.jr` reading x1 or x5) | 8 entries. A call (writes x1 or x5) pushes PC+4 or PC+2; a return pops. |
| **BTB** | Where does this indirect jump go? | Other `jalr`, `c.jr`, `c.jalr` | 32 rows x 2 slots: valid, 8-bit tag, target. Starts empty. Written only when a target was wrong. |

A 32-bit instruction that starts in the upper half of a word (it spans two words) is never predicted.

## 5. When a guess is wrong

In MEM (`data_path.sv:1973`):

```
mispredict = (actually taken != guessed taken)
           | (taken and guessed taken, but the target differs)
```

On a mispredict:
1. Fetch restarts at the right address: the real target if taken, otherwise PC + 4 (or + 2).
2. Everything younger than the instruction is flushed: IF/ID, ID/EXE, the FIFO, the younger ROB entries.
3. The RAS stack pointer is restored to the value it had right after that instruction.
4. A BHT counter moves one step; a wrong indirect target is written into the BTB.

A wrong guess therefore costs the same as any taken branch did before the predictor.

## 6. Rules that keep it correct

1. **The ROB records the real outcome even when nothing is flushed.** The ROB writes "taken, target X"
   for every taken branch (`mem_record_fires`, `rob.sv:290`), but flushes younger entries only on a
   mispredict (`mem_flush_fires`, `rob.sv:292`). An interrupt on a correctly predicted jump must
   return to its target, not to PC + 4. Test: `b1_bp_epc`.
2. **Tables learn once per instruction.** A branch held in MEM keeps its outcome signal high for
   several cycles, so updates are filtered by ROB id (`data_path.sv:1981`, `:1996`).
3. **Only control-flow instructions carry a guess.** Bubbles and other instructions always have
   `pred_taken = 0`.
4. **The BTB is emptied when code may change meaning:** `fence.i`, `sfence.vma`, `satp` writes,
   debug resume.
5. **Safety net:** if the predecode at the push and the aligner ever disagree about where an
   instruction starts, the IFU refetches from the current instruction (`resync`, `ifu_v2b.sv:474`).
   It is asserted never to fire, and it never has.
6. **Guesses are only hints.** A stale or aliased table entry can cost a mispredict but never a wrong
   result, because every guess is checked in EXE/MEM.

## 7. Where the code is

| What | File:line |
|---|---|
| Prediction fields in the pipeline registers | `lib.sv:333`, `:392`, `:442` |
| Push-side predecode: where instructions start | `ifu/ifu_v2b.sv:313` |
| Guess made (`pd_hit`, target) | `ifu/ifu_v2b.sv:396` |
| Fetch steered to the guess (`pred_redir`) | `ifu/ifu_v2b.sv:269`, `:556` |
| Aligner hands the guess to ID (`t_pred`) | `ifu/ifu_v2b.sv:471` |
| BHT / RAS / BTB storage | `ifu/ifu_v2b.sv:214`, `:226`, `:243` |
| BHT and BTB rows read with the fetch address | `ifu/ifu_v2b.sv:515` |
| RAS pointer repair | `ifu/ifu_v2b.sv:627` |
| Target compare (EXE) | `data_path.sv:1909` |
| Mispredict and redirect target (MEM) | `data_path.sv:1973` |
| BHT / BTB training (once per ROB id) | `data_path.sv:1981`, `:1996` |
| ROB: record vs flush | `rob/rob.sv:224`, `:290`, `:292` |
| Pipeline flush on a mispredict | `hazard_controller.sv:43` |

## 8. Build and test

```bash
# simulation, full regression with the 100 MHz define set + the predictor
D=""; for d in LSU_QL_TRAPSAFE=1 LSULQ=1 LSULQ_SV39=1 LSUDQ=1 LSUDQ_CQ=1 \
    AXI_BURST_DFILL=1 AXI_BURST_DWB=1 AXI_BURST_IFILL=1 HPTW_WALKPC_Q=1 TRAP_DMMU_CUT=1 \
    INTB_SFENCE_Q=1 DCACHE_PADR_Q=1 DMMU_VA_REG=1 RST_BYP_EXE=1 DFAULT_Q=1 CSR_ILL_NOSTALL=1 \
    PRECHK_HOLD_Q=1 DSTALL_NO_DTLB=1 ROB_ALLOC_FREE=1 HPTW_OWN_Q=1 C2_SAIL_COUNTER_COMPAT \
    BP_PLUMB=1 BP_JAL=1 BP_BHT=1 BP_RAS=1 BP_BTB=1; do D="$D --define $d"; done
python3 scripts/regress.py -j 16 $D

# predictor directed tests (self-checking; also part of the lsuq suite)
tests/directed/lsulq/b1_bp_epc.S    # interrupts on predicted jumps, EPC checked
tests/directed/lsulq/b2_bp_deep.S   # recursion deeper than the RAS, retrained indirect calls

# 100 MHz bitstream for the AXKU5
WRAP=wrap_axku5_m100_bp.tcl scripts/build_axku5.sh      # -> src/out_axku5_m100_bp/
```

Test status with all five defines:
- `regress.py`: 538/538.
- `verif/` gates: fetch random programs in lock-step with Spike 160/160, directed 4/4, debug-halt
  stress 24/24; 18,874 predictions, 0 resyncs.
- With only `BP_PLUMB` (guesses tied to "not taken") the core is cycle-identical to the base.
- **Not covered:** the `ifu_v2b` unit testbench and formal proof (`verif/unit/ifu`,
  `verif/formal/ifu_v2b`) do not know the predictor; they still run without it.

## 9. Results

AXKU5 at 100 MHz, bitstream `d73da0ff` (routed WNS +0.146 ns). Compared with the base `6d2e9586`,
both booted back to back from the same SD card:

| | Base | Predictor | Change |
|---|---:|---:|---:|
| Stage 1 -> `login:` | 94.1 s | 89.1 s | −5.3% |
| Cycles per instruction over the boot (PMU) | 6.82 | 6.24 | −8.5% |
| Post-login workload (10 x `ls -lR /` + `md5sum`) | 545.2 s | 503.8 s | −7.6% |
| Branch-redirect cost per G instructions | 5.30 s | 0.97 s | −82% |

The last row compares every taken branch (base) with mispredicts only (predictor). The boot gains
less than CPI because ~32 s of it is SD-card and console I/O.

Simulation: Dhrystone −7.1% cycles, an LR/SC loop −16.7%.

## 10. Next steps

1. **Phase 6: guess at the fetch address (stage A).** Look up the tables with the fetch address and
   steer the very next fetch, saving the remaining ~2 bubbles per taken jump. Needs a tag or type bit
   in the tables (the instruction is not decoded yet) and sits on the fetch unit's most timing-critical
   path, so check out-of-context timing first.
2. Make the `ifu_v2b` unit testbench and formal proof aware of the predicted redirect.
3. PMU: give the bubbles after a correct prediction their own category (they are counted as `FETCH`
   today) and add per-type mispredict events.
4. Tune sizes (BHT rows, BTB rows, RAS depth) from mispredict counts on Linux.
