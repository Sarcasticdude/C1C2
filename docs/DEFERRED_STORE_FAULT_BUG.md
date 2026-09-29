# Deferred store page fault is blamed on the wrong instruction

**Status:** root-caused and reproduced on silicon; fix implemented behind two flags, sim-verified,
silicon verification in progress. **Not yet landed.**
**Date:** 2026-09-22 / 2026-09-23
**Affects:** Concordia-2 RV64 Y2 SoC (Nexys A7 / XC7A100T)
**Files:** `src/soc/core/data_path.sv`, `src/soc/core/rob/rob.sv`
**Flags:** `DFAULT_ATTRIB_FIX`, `DFAULT_PRECISE` (both default **OFF**)

---

## 1. Symptom

Linux `init` exits 127: `ld.so` aborts on a corrupted `libc` hash header. A directed in-kernel
test (DIAG11) measured it precisely, stable across 5 boots and 3 bitstreams:

| observation | value |
|---|---|
| corrupt 32-byte lines per boot | 408–411 |
| location | **all in cache set 1** = page offset `0x20`, the 2nd line of essentially every page |
| dword 0 correct | **100%** of corrupt lines |
| dwords 1/2/3 correct | 4–12% / 0.5% / 0.7% |
| wrong data equals content from | **exactly −128 bytes** (390/409) |
| missing data found elsewhere in destination | **nowhere** |
| requires a page fault | pre-faulting: 8,132 mismatches → **0** |

`read()` into a buffer was corrupt; `mmap` of the same file was clean; userspace `memcpy` was clean.

---

## 2. Root cause

A store **retires from the ROB before its MEM-stage address translation (pre-check) completes**.
This is deliberate: `commit_store = is_store && (ROB_ST_READY | lsu_st_direct_valid)` — a store
retires as soon as the store queue accepts it, with no dependency on translation. A load, by
contrast, retires only when `complete`, which requires its data, so **a faulting load can never
retire early. The asymmetry is stores-only.**

When the pre-check later reports a page fault, the store may be gone, so `DFAULT_DEFER_EPC`
delivers the late fault **to whatever is at the ROB head right now** and overrides `epc` with the
store's own PC:

```systemverilog
// data_path.sv, ROB instantiation -- THE DEFECT
.rob_id_mem (dfault_fire ? rob_head : rob_id_mem),
```

When the head is an **older, still-in-flight instruction**, that is wrong in four compounding ways:

1. The fault is stamped on an innocent older entry (`rob_entries[rob_head].exception <= 1`).
2. The ROB's selective flush `(i - head) > (rob_id_mem - head)` degenerates to **distance 0**, so it
   wipes *everything younger than the head* — the remaining in-flight loads **and** the store.
3. That head then "commits" an exception it never caused → `trap` → full ROB reset (`rob.sv`).
4. `sepc` points at the **store**, i.e. *past* the flushed loads, so they are **never re-executed**.

Their register writebacks are lost. The registers keep their previous values, and the following
stores faithfully write those **stale** values to memory.

### Why the symptom looked like memory corruption

The kernel copies in an unrolled block: load N doublewords into N registers, then store all N.
Registers hold the *previous* block's data until reloaded. If the last three loads lose their
writeback, the last three stores write the previous block's values. Nothing is wrong with the
cache, DRAM or the datapath — the values written are simply the wrong ones.

---

## 3. Evidence chain

1. **Flight recorder (DRAM ring, source-B tap).** First valid capture (`drops=0`, 131,072 records,
   12,880 complete refill lines, all at page offset `0x20`). Every corrupt DIAG11 value was found
   **already in DRAM**, delivered by a refill in its own slot. One PA's history:
   code → `0xcc` poison → then **7 byte-identical corrupt refills**. So the read/fill path is
   innocent and the line was already wrong in memory. This *inverted* the investigation.
2. **The −128 lives in file/buffer space only.** Destination pages descend in PA
   (`0x821eb000`, `0x821ea000`, `0x821e9000`), so in physical space the wrong data's home is
   nowhere near the corrupt line. No aliasing or address-decode theory survives that.
3. **Bare-metal reproducer** (`PFDISP`): 128-byte unrolled copy into a faulting page →
   `loadside=365, storeside=0` on silicon. A **witness** store of the same registers to a second
   buffer was *also* stale, proving the **load/register writeback** is at fault, not the store path.
4. **RTL simulation** reproduced it, and the design's own assertion named the mechanism:
   ```
   [LSU_STALE_ASSERT] STALE lsu_complete id=9/10/11 valid=0 num=0 head=0 data=..4068/..4070/..4078
   ```
   exactly three dropped loads, carrying the three corrupt offsets.
5. **The design printed the defect verbatim:**
   ```
   CSR_DBG: strap! sepc <= epc_on_trap=0x800002b8 (cinst_pc=0x800002ac) trap_cause=15
   ```
   committing instruction = the load at offset 104; `sepc` = the faulting store. Trap delivered at
   an older instruction, `epc` jumping past it.
6. **Block size predicts the offsets** (the decisive tie to Linux), measured on the *unfixed* build:

   | block | corrupt page offsets | delta |
   |---|---|---|
   | 16 dw (128 B) | `0x68 / 0x70 / 0x78` | −128 |
   | **8 dw (64 B)** | **`0x28 / 0x30 / 0x38`** | −64 |
   | **Linux DIAG11** | **`0x28 / 0x30 / 0x38`** | −128 |

   The offsets are a *function of block size*; the 8-doubleword block reproduces Linux's offsets
   exactly (3 positions out of 512 per page). Linux's delta is −128 rather than −64, consistent
   with the kernel copy being **software-pipelined** (stale register carries data from two blocks
   back). Same mechanism, different register-reuse distance.

---

## 4. Why 13 earlier directed tests missed it

- **PFCOPY** copies **one doubleword at a time** (load, store, load, store). A register is never
  reused across a block, so a displacement is **impossible by construction**. It passed 200/200.
- **PFSTORE / PFUNROLL** test for a **lost** store (`value == its own address`). A displaced value
  is still a *valid* value, so they score it as a pass.

Lesson: the tests checked for the wrong failure mode, not for insufficient stress.

---

## 5. The fix — two halves, each insufficient alone

### `DFAULT_ATTRIB_FIX` — pin the fault on the instruction that caused it
Record the late fault on the **faulting instruction's own ROB entry** when that entry is still
live, so the ROB's in-order commit delivers the trap when it reaches the head. Fall back to
`rob_head` (bit-for-bit the original path) when the entry has already retired.
Target **and** liveness are frozen at the arming cycle — see §6.

This is BOOM's rule: `rob_exception(GetRowIdx(io.lxcpt.bits.uop.rob_idx))` (v4 `rob.scala:437`),
trap only when that entry reaches the head (`:447`).

### `DFAULT_PRECISE` — don't declare a store safe while it might still fault
Hold **only that store's own entry** at the head until its pre-check resolves, gating **both**
`commit` (the head advance) **and** the combinational commit outputs.

This restores BOOM's invariant, asserted at `rob.scala:441`:
*"An instruction marked as safe is causing an exception."*

### Why both are needed
| case | head vs faulting store | needs |
|---|---|---|
| PFDISP / Linux | store live, head is an **older** load | `DFAULT_ATTRIB_FIX` (the hold never fires — store isn't at the head) |
| sv39 ACT tests | store already retired, head is one past it | `rob_head` fallback (original path) |
| Linux boot failure | store retires *after* the fault is stamped, discarding it | `DFAULT_PRECISE` |

Measured cost: head-hold **max 16–90 consecutive cycles**, bounded, consistent with a
translation walk. No deadlock.

### Gating commit was tried before and wedged — why it works now
`data_path.sv` records that gating commit desynchronised the ROB from the LSU. The reason is
findable: `commit` (head advance) **is** gated by `~lsu_rob_stall`, but the **combinational commit
outputs are not**, so the store unit consumed `commit_store` while the ROB never advanced.
Gating both fixes it.

The other stated reason — that gating starves the page-table walker — is **mostly wrong**:
`dprecheck_hold` already keeps the memop in MEM, so `dmmu_serve_mem` persists and the walker keeps
`mem_addr` (`data_path.sv`, `.IEUAdrExtM`), exactly as CVW does.

---

## 6. Failed attempts (do not repeat)

| attempt | PFDISP | ACT | Linux boot |
|---|---|---|---|
| v1 — always use the store's entry | 0 ✅ | **214/243**, 29 sv39 regressions ❌ | — |
| v2 — liveness re-evaluated every cycle | **8** ❌ | 220/243 (partial) | — |
| v3 — target+liveness frozen at arm | 0 ✅ | 243/243 ✅ | **panic 2/2** ❌ |
| v4 — v3 + qualified `epc` override | 0 ✅ | 243/243 ✅ | expected to fail (change is a no-op) |
| **v3 + v5 combined** | 0 ✅ | pending | pending |

- **v1** assumed the store's entry is always live. It isn't — that's why `rob_head` exists.
- **v2** re-derived the target each cycle. `exception_mem` holds ~10 cycles while `pf_now` re-fires
  for *later* MEM instructions, so the target drifted `12 → 13 → dead → rob_head`, re-stamping the
  innocent load after four correct cycles. **Decide the target once.**
- **v3** broke the Linux boot 2/2 with `Oops - instruction access fault, epc=handle_exception+0x0/0x8`.
  A control A/B (2 boots each, same image) reached DIAG11 2/2, so v3 *caused* it. Timing is excluded:
  `WHS=-0.041 / THS=-6.278` are identical on all three builds (pre-existing, inside the MIG IP).
- **v4** targeted an `epc`-hijack hypothesis that measurement **refuted**: with timer interrupts
  active, foreign traps in the armed window on the live path are **zero**, so v4 ≈ v3.

**v3 alone is dangerous:** it passed silicon PFDISP (365→0), ACT 243/243 and all bare-metal
regression, and still broke the boot. **Directed tests + ACT are not sufficient evidence to land a
change in this area. Linux must be in the gate.**

---

## 7. Reproducer

`/home/ali/act_runs/forkstress/forkstress.S`, mode `PFDISP`:

```
-DPFSTORE -DPFDISP -DPFPAGES=128 -DPFCLEAR        # 128-byte block
-DPFSTORE -DPFDISP -DPFPAGES=128 -DPFCLEAR -DPFD8 # 64-byte block == Linux's offsets
```

Silicon (~2 min, no rebuild):
`TTY=/dev/ttyUSB0 board_directed/boot_bin_board2.sh <bit> pfdisp.bin`
Sim (~4 min): `obj_*/Vtb_mig_top +act_bin=pfdisp_sim.bin +act_finish +sim_timeout=900000000000`

The fill pattern is `value == its own address`, so `got − expected` prints the byte displacement
directly. A **witness** buffer receives the same registers, separating a bad store
(`witness` correct) from a stale register (`witness` equally wrong).

Useful probes (sim only): `LSU_STALE_ASSERT` (dropped load completions),
`DFAULT_PRECISE_DBG` (head-hold total / max consecutive).

---

## 8. Verification status

| gate | result |
|---|---|
| sim PFDISP (combined) | `loadside=0`, stale=0 ✅ |
| sim PFDISP + timer interrupts | `loadside=0`, stale=0 ✅ |
| directed battery (pfcow, pfrawf, pffencei, pfad, pfcopy) | PASSED, stale=0, head-hold ≤90 ✅ |
| `pfraw` (20k-iteration eviction stress) | in progress |
| ACT 243 | pending (control baseline = **243/243**) |
| bitstream `out_both` | building; both defines confirmed resolved in synthesis |
| silicon PFDISP / pfcopy / pfstore | pending |
| **Linux ×2 reaching DIAG11** | **pending — the decisive gate** |

Control baseline for every comparison: ACT **243/243**, PFDISP `loadside=12`, stale=12.

---

## 9. Open risks

1. **The Linux failure mechanism is inferred, not measured.** The story — v3's stamped exception
   discarded by an early retirement, leaving `dfault_armed_q` set so a later trap inherits a stale
   `epc` — fits every observation but was never reproduced. If it's wrong, `DFAULT_PRECISE` fixes
   nothing and the boot fails identically.
2. **Interrupts while the head is held.** An interrupt trap wipes the ROB with the held store's
   pre-check pending. Believed benign (the store re-executes and re-faults) but not measured, and
   Linux has far more interrupt traffic than any directed test.
3. **The page-table walker** runs in cacheable DRAM concurrently under Linux and barely at all
   bare-metal. Historically where this design surprises.
4. **A login prompt needs more than this fix** — the instruction-access-fault defect
   (`init` faults fetching `handle_exception`) is independent and still open.

---

## 10. Tooling traps that cost real time

- **`set ::FLAG 1` in a wrap does nothing** without an explicit `lappend DEFINES FLAG=1` bridge in
  `run_synthesis_y2.tcl`. `SBEAT_RID_MATCH` was built this way and produced a **fix-less bitstream**;
  the fix looked like it had failed. Always grep the synthesis log for the define.
- **Declaration-after-use** is silent in Verilator but becomes an implicit 1-bit net in Vivado
  (Synth 8-992) — it truncated a 64-bit counter here. The pre-flight implicit-net gate catches it.
- **Adding ROB ports** is how the `STQ_ROBUST` interface was once silently dropped: the net stays
  declared, is never driven, and nothing warns. The `check_pins.sh` baseline catches it.
- **`puthex` does `mv s10, ra`** — nothing live may sit in `s10` across a print in `forkstress.S`.
  **PFCOPY has this latent bug** (source base in `s10`, prints from inside its verify loop); it
  survived only because it never found a mismatch. Had it found corruption it would have crashed
  instead of reporting it.
- **A JTAG dump of ~32 MB exceeds a 600 s timeout**; gdb was killed mid-dump and a **stale** ring
  file was silently re-parsed. Dump only what the header says was written, and `rm -f` first.
- **A parser that reports "all lines at offset 0x20? YES" on zero lines** is vacuously true. Gate
  captures explicitly (`header magic`, `drops == 0`, `records > 0`) and fail loudly on empty.
- **CSR `0xdcd` is `{cap2,cap3}` in mainline but was repurposed as `DUPFILL`** in the `out_dup`
  build. Don't mix decodes across bitstreams.
- **Log-file count is not progress** — ACT logs are created at test *start*. Count `TEST PASSED`.
