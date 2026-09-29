# Concordia D-cache vs upstream CVW — divergence audit

Concordia's L1 D$/I$ **is** CVW's cache, vendored under `src/soc/core/cvw_cache/`.
That makes upstream (`/home/ali/Downloads/cvw-main/src`) an exact reference: any
functional divergence is a local edit, and local edits are where a silicon-only
wrong-data bug lives.

## Result

| module | vs CVW | verdict |
|---|---|---|
| `cacheLRU.sv` | **byte-identical** | clean |
| `subcachelineread.sv` | **byte-identical** | clean |
| `swbytemask.sv` | **byte-identical** | clean |
| `buscachefsm.sv` | **byte-identical** | clean |
| `cacheway.sv` | parameterization only (`P.X` → `X`) | clean |
| `cachefsm.sv` | param + additive `FENCEI_L1_DRAIN` output | clean |
| `ahbcacheinterface.sv` | param + `L2DBG` debug block (ifdef) | clean |
| `cache.sv` | param + `FENCEI_L1_DRAIN` + **`CVW_WBLINE_LATCH`** | flag OFF everywhere → clean as built |
| **`ram1p1rwe.sv` / `ram1p1rwbe.sv`** | **read structure CHANGED** | **the only functional divergence in the built design** |

## The divergence

    CVW upstream (both files):
        flopen #($clog2(DEPTH)) adrreg(clk, ce, addr, addrd);   // registered ADDRESS
        assign dout = RAM[addrd];                               // COMBINATIONAL read

    Concordia as built (no CVW_COMB_READ / CVW_DATA_DOREG / CVW_RW_EXCL set):
        always @(posedge clk) if (ce) dout <= RAM[addr];         // registered DATA

Two consequences, both absent upstream:

1. **Same-address R/W collision.** Read and write sit in *separate* `always` blocks with
   no mutual exclusion, so Vivado gives each its own port and infers a **dual-port
   RAMB36E1 (RAM_MODE=SDP)** — our own `CVW_RW_EXCL` comment states this was "verified on
   the routed checkpoint". Both ports then carry the same address on the same clock, so
   **every write is a same-address collision**, whose read data is undefined on 7-series
   BRAM. Zero-delay RTL simulation shows nothing. CVW's combinational read does not infer
   this structure.
2. **Read-old vs read-new.** CVW's comb read returns post-write content for a same-cycle
   write; the registered-data read returns pre-write content. CVW's own source comments on
   this ("Alternate read logic reads the old contents of mem[addr]"), i.e. upstream treats
   it as a deliberate behavioural difference, and the cache FSM was written against comb.

## Status of the two candidate fixes

| flag | what it does | built? | tested? |
|---|---|---|---|
| `CVW_RW_EXCL` | `if (ce & ~we) dout <= RAM[addr]` — restores single-port inference | **NEVER** (`src/out_ex` does not exist) | no |
| `CVW_COMB_READ` | restores CVW's exact structure | `src/out_cr2` (2026-09-17, md5 6e07d5e9) | **forkstress only** — FAILED (290 errs); never booted Linux |

`wrap_cr2.tcl` is NOT comparable to the current baseline: it predates `LSU_QUEUELESS`,
lacks `IMMU_PMP_TLBMISS_Q`, and carries 6 extra debug flags. Booting Linux on it would
confound several variables at once.

## Open reachability question — decides whether this is the bug

For a collision to corrupt a **load**, the RAM read output must be consumed on a cycle
where `we=1` on the same RAM. The in-code mitigation argument claims it cannot be:
*"the read output is not used on a write cycle: a store hit writes, and that cycle's
ReadDataLine is discarded (loads and writeback reads all have we=0)."*

**That claim is NOT verified against the cache FSM.** It must be checked before spending a
synthesis run — the same reachability discipline that killed three directed tests
(see DWORD_LOADPATH_REACHABILITY.md). Specifically: can a line-fill tag/data write
(`SetValidEN`, `SelectedWriteWordEn`) ever coincide with a read whose output reaches
`ReadDataWord` or `HitWay`? A colliding **tag** read is the more dangerous of the two —
it corrupts `Hit`, selecting the wrong way, which returns valid-looking data from the
wrong line with no fault: exactly the dword signature.

## Recommended experiment

Rebuild `wrap_lsu_pmpfix.tcl` with **exactly one flag added** (`CVW_RW_EXCL` first — it is
the minimal, targeted change) so the delta from the known-Linux-good baseline is one line,
then boot Linux. Do NOT validate on xv6/ACT alone: both pass on `out_iaf2`, which cannot
reach the kernel's first printk.

## Also found: `CVW_WBLINE_LATCH` is a latent hazard (currently OFF)

`cache.sv` gates this in:

    wire wb_active = SelBusBeat & ~SelFetchBuffer;
    always_ff @(posedge clk) if (!wb_active) WbLine_q <= ReadDataLineCache;
    wire [LINELEN-1:0] WbReadDataLine = wb_active ? WbLine_q : ReadDataLine;
    subcachelineread(.PAdr(WordOffsetAddr), .ReadDataLine(WbReadDataLine), .ReadDataWord);

`ReadDataWord` is the word returned **to the CPU**. The stated intent is writeback-only,
but the mux sits in the shared path, so while `wb_active` is high a load would read
`WbLine_q` — a frozen copy of the *victim* set. Not set in any wrap today; do not enable
it without moving the mux off the CPU return path.

---

# Part 2 — MMU/TLB vs CVW, framed by "kernel boots, userspace fails"

## Why the framing matters

The kernel never exercises most of the translation machinery:

| | kernel | userspace |
|---|---|---|
| page size | mega/gigapages (linear map) | **4 KiB leaves** |
| `G` bit | global | **non-global** |
| ASID | effectively one | **non-zero, changes per switch** |
| `satp` | written once | **rewritten every context switch** |
| `sfence.vma` | rare | **constant** (fork/COW, demand paging, mmap, mprotect) |

So a defect in ASID matching, non-global eviction, 4 KiB-level VPN compare, or TLB
invalidation is *invisible until PID 1 execs* — exactly where this bug appears.

## MMU/TLB comparison result: CVW-EQUIVALENT (negative result)

| module | vs CVW | verdict |
|---|---|---|
| `tlbram.sv`, `tlblru.sv` | **byte-identical** | clean |
| `tlbcamline.sv` | older CVW rev (2-bit PageType, no SV48/57) | match terms map 1:1 for Sv39 — **equivalent** |
| `tlbcam.sv`, `tlb.sv` | 2-bit PageType + `UCPDBG` observation ports | **equivalent** |
| `tlbcontrol.sv` | `SV48Mode` port removed | **equivalent** |
| `tlbmixer.sv` | **mux4 w/ live terapage mask** (CVW uses mux3 in Sv39-only) | divergence, but **UNREACHABLE** |
| `hptw.sv` PPN select | ungated L3 term, `!= SV48` vs `== SV39` | divergence, but **UNREACHABLE** |

Both "unreachable" verdicts rest on the same fact:
`InitialWalkerState = (SvMode == P.SV48) ? L3_ADR : L2_ADR`, so in Sv39 the walker enters
at `L2_ADR` and **`L3_RD` is never visited**. `PageType` (hptw.sv:245-252) can therefore
only take 2'b00/01/10, so the terapage mask and the L3 PPN term are dead code here.
`MMU_CVW_PARITY` guards both and is set in no wrap. Latent, not this bug.

NB the multi-match OR-merge (`or_rows`, `tlbramline`) is **CVW's own design**, not a local
edit — `tlbram.sv` is byte-identical. A not-one-hot CAM match OR-merges PPNs upstream too.

## THE DIVERGENCE: sfence.vma suppression — **RETRACTED as unreachable, see below**

    CVW (src/lsu/lsu.sv:246):   .TLBFlush(sfencevmaM)        // UNCONDITIONAL
    Concordia (data_path.sv:1163, as built):
        assign TLBFlush = `SFENCE_REQ & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF;

The flush is suppressed whenever a TLB write lands in the same cycle. Because
`~sfencevma_seen_q` makes it a **one-shot**, a suppressed flush is not deferred — it is
**lost**, and the `sfence.vma` silently becomes a no-op.

Consequence: a stale TLB entry survives an invalidate. Later accesses to that VA translate
through the **old PPN** and read the **previous physical page** — plausible data, wrong
location, **no fault**. That is the dword signature, and it explains the otherwise odd fact
that `0x834` occurs **nowhere in ld.so**: it never came from that file.

ld.so is the worst-case workload for this — it `mmap`s each ELF segment then `mprotect`s
RELRO, so the failing access sits a few instructions after a burst of invalidates.

## Status of the fix — NEVER BUILT

`SFENCE_FLUSH_RETRY` (data_path.sv:1150-1161) latches a blocked flush and replays it:

    wire sfence_flush_blocked = `SFENCE_REQ & ~sfencevma_seen_q & (DTLBWriteM | ITLBWriteF);
    ... if (TLBFlush) sfence_pending_q <= 0; else if (sfence_flush_blocked) sfence_pending_q <= 1;
    assign TLBFlush = ((`SFENCE_REQ & ~sfencevma_seen_q) | sfence_pending_q) & ~DTLBWriteM & ~ITLBWriteF;

| | status |
|---|---|
| RTL | present, ifdef-gated |
| ACT (sim) | clean — validated via `filelist_sfr.f` / `src/obj_dir_sfr` |
| **synthesis hook in run_synthesis_y2.tcl** | **DOES NOT EXIST** |
| set in any wrap | **no** |
| ever in a bitstream / on silicon | **NEVER** |

It cannot even reach a bitstream today — the hook must be added first.

## Recommended experiment

1. Add a `SFENCE_FLUSH_RETRY` hook to run_synthesis_y2.tcl (mirroring the
   `IMMU_PMP_TLBMISS_Q` hook at ~720-735).
2. Build `wrap_lsu_pmpfix.tcl` + that one flag — **exactly one line of delta** from the
   known-Linux-good baseline, so any behaviour change is attributable.
3. Validate by **booting Linux**, not xv6/ACT: both pass on `out_iaf2`, which cannot reach
   the kernel's first printk.


---

# Part 3 — 2026-09-24 20:10 RETRACTION: the sfence drop is NOT reachable

Derived from the RTL, not from the in-code comment (which is WRONG).

## Derivation

    else if (~`SFENCE_REQ)  sfencevma_seen_q <= 1'b0;   // re-arm (priority)
    else if (TLBFlush)      sfencevma_seen_q <= 1'b1;   // latch
    assign TLBFlush = `SFENCE_REQ & ~sfencevma_seen_q & ~W;   // W = DTLBWriteM|ITLBWriteF

`seen_q` latches only when TLBFlush fires, so TLBFlush RETRIES every cycle where W==0.
A flush is lost **iff W is high on EVERY cycle the sfence occupies MEM**.

Durations, both from RTL:
- `sfencevmaM_pure = exe_mem_bus_o.is_sfencevma & inst_valid_mem` — holds as long as the
  sfence occupies MEM (1 cycle unstalled, N cycles while stalled).
- `LEAF` has **no self-loop** (`LEAF: -> UPDATE_PTE or IDLE`), so
  `DTLBWriteM`/`ITLBWriteF = (WalkerState==LEAF & ~HPTWUpdateDA) & ...` is a strict
  **1-cycle pulse**.

So a drop needs the sfence's LAST MEM cycle to be exactly the LEAF cycle.

## Why that cannot happen

    hptw.sv:349   assign HPTWStall = (WalkerState != IDLE & WalkerState != FAULT)
                                   | (WalkerState == IDLE & TLBMissOrUpdateDA);

At `LEAF`: `LEAF != IDLE` and `LEAF != FAULT` => **HPTWStall = 1**. It feeds
`atomic_unit_stall` (data_path output, line 139) -> controller -> `exe_mem_reg_en = 0`
(data_path input, line 118) -> **MEM is frozen on the LEAF cycle**. data_path.sv:1106
states the consequence directly: "sfencevmaM held high and exe_mem_reg_en=0".

Therefore the sfence cannot retire on the LEAF cycle. The next cycle the walker is in
IDLE, W=0, the sfence is still in MEM, and **TLBFlush fires**. The window is CLOSED.

`HPTWStall` here is byte-identical to CVW's (cvw hptw.sv:339), so this is not a divergence.

## Consequences

- **`SFENCE_FLUSH_RETRY` is a no-op in normal operation.** Do NOT spend a synthesis run on
  it on the strength of the comment. (Earlier recommendation in Part 2: withdrawn.)
- The in-code comment at data_path.sv:1145-1151 is **incorrect** — it reasons only about
  `sfencevma_seen_q` and ignores that the walk freezes MEM during the very cycle it
  worries about. Do not trust it.
- **Only residual path:** `atomic_unit_stall = ((hptw_stall | hptw_pipeline_stall)
  & ~hptw_wdog_release & ~l2ack_wdog_release) | ...`. A watchdog release forces the stall
  low WHILE HPTWStall is high, reopening the window. `out_pmpfix` does set
  `L2_OUTPORT_WDOG` / `L2_GIVEUP_FAULT`. Narrow and abnormal, but it is the only way in —
  and it is checkable in sim by asserting that no `*_wdog_release` ever coincides with
  `WalkerState == LEAF` while an sfence sits in MEM.

## Method note

Three directed tests earlier today were structurally incapable of failing because the
window was never proven open first. This one was caught BEFORE the test was written, by
deriving durations and the stall interlock from RTL. Comments in this tree have now been
wrong twice (this, and `LDALIGN_LATCH`'s "current Linux login blocker"). Derive from code.
