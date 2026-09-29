# Plan: align Concordia-2's sfence.vma / TLBFlush with CVW

Status: proposal, 2026-09-24. Motivated by the open ld.so "bad word" failure
(`_dl_setup_hash: bitmask_nwords` not a power of two == "init exit 127"), for which a
dropped TLB flush is the last untested mechanism.

## 1. What each core does

`tlbcamline.sv` is **byte-identical** in both cores:

```systemverilog
flopenr #(1) validbitflop(clk, reset, WriteEnable | TLBFlush, ~TLBFlush, Valid);
```

A simultaneous write and flush is therefore already resolved in hardware: the data
written is `~TLBFlush = 0`, so **the flush wins**. No external gating is required for
correctness of that conflict.

| | CVW | Concordia-2 |
|---|---|---|
| I-side | `TLBFlush = sfencevmaM & ~StallMQ` (ifu.sv:187) | shared `TLBFlush` |
| D-side | `.TLBFlush(sfencevmaM)` raw (lsu.sv:246) | shared `TLBFlush` |
| term | one-shot only | `sfencevmaM_pure & ~sfencevma_seen_q & ~DTLBWriteM & ~ITLBWriteF` |

## 2. Why our extra terms exist (do NOT remove the one-shot)

data_path.sv:1084-1098 documents a **silicon livelock**: the older form
`sfencevmaM & ~Exec_to_mem_prev` held TLBFlush HIGH across a pipeline stall (sfence
resident in MEM while an HPTW walk ran ~14 cycles). When the walker asserted
`DTLBWriteM`, the held-high flush forced the new entry's valid bit to 0, the re-lookup
missed again, and the walker re-walked forever (Linux `__set_fixmap`).

CVW hit the identical problem and says so in ifu.sv:181-184:
> "we're still in the stalled sfence instruction, so if itlbflushf == sfencevmaM,
> tlbflush would never drop and the tlbwrite would never take place after the
> pagetable walk. by adding in ~StallMQ, we are able to drop itlbflush after a cycle"

So **the one-shot is load-bearing in both cores.** CVW's `~StallMQ` and our
`~sfencevma_seen_q` are two spellings of the same idea. Ours is arguably more robust
(it keys off the flush actually firing rather than off a stall edge).

**Note CVW's D-side has NO such protection** (raw `sfencevmaM`). Copying CVW's D-side
literally would re-introduce our documented livelock. This is a case where CVW is not
the safer reference; possibly a latent CVW bug.

## 3. The actual divergence: `& ~DTLBWriteM & ~ITLBWriteF`

This term has **no CVW counterpart**. It suppresses the flush whenever a TLB write is in
flight. Because `sfencevma_seen_q` latches *only when TLBFlush actually fires*, nothing
records a flush that never happened. If `sfencevmaM_pure` is high for a single cycle and
a DTLB/ITLB fill lands in that cycle, the flush is **silently lost** and stale entries
survive -> a later load reads the WRONG PHYSICAL PAGE and returns a valid-looking but
wrong word. That is precisely the ld.so symptom, and it is non-deterministic.

## 4. Proposed change (minimal)

Behind `SFENCE_CVW_PARITY`, drop only the two suppression terms:

```systemverilog
assign TLBFlush = sfencevmaM_pure & ~sfencevma_seen_q;   // one-shot retained
```

**Why this is safe against the original livelock:** the livelock needed TLBFlush held
high for *many* cycles so that every walker retry was invalidated. With the one-shot it
is high for exactly one cycle. If that single cycle coincides with a TLB write, the
flush wins and that write is discarded -- costing **one extra page-table walk**, not an
infinite loop, because `seen_q` prevents the flush repeating.

## 5. Known trade-off (argue this before committing)

The current suppression has an accidental virtue: by deferring the flush until after the
in-flight write completes, it *also* flushes an entry that a pre-sfence walk just
installed from possibly stale PTEs. Removing it means a walk that started before the
sfence can install its entry *after* the flush and survive.

Architecturally sfence.vma must order against such a walk, so the fully correct fix is
to abort or replay an HPTW walk in flight at sfence time. CVW does not do this either.
Options, in increasing cost:
  a. remove the suppression only (this plan) -- closes the drop hole, leaves the
     in-flight-walk window that CVW also has;
  b. (a) plus re-arm: latch a "flush pending" bit that retries until it fires, so the
     flush can never be lost *and* is not lost when deferred;
  c. (a) plus abort any HPTW walk in flight when sfencevmaM asserts -- architecturally
     cleanest, most invasive.
**Recommend (b)**: it is nearly as small as (a) and strictly dominates it -- a pending
flush is retried rather than dropped, which fixes the hole without relying on the
single-cycle coincidence never happening.

## 6. Verification

1. `sfence_drop.S` currently CANNOT fail: with the blocking queueless LSU the load's
   DTLB fill completes before the sfence reaches MEM, so `DTLBWriteM` is already low.
   Rewrite it to drive an **I-side** fill (`ITLBWriteF`) across the sfence -- place the
   sfence on a page whose ITLB entry is being filled as it is fetched -- or leave an
   HPTW walk in flight.
2. ACT gate: must stay 243 PASS / 0 FAIL / 2 TIMEOUT (`act_mmup` reference).
3. The livelock regression that motivated the original fix: Linux `__set_fixmap`
   path, i.e. a full boot; xv6 boot as the fast smoke test.
4. Bitstream + Linux boot; success = no `_dl_setup_hash` assertion.

## 7. Risk

Low-to-moderate. The change is one line behind a flag, macro-off byte-identical. The
principal risk is re-opening the 2026-06-14 silicon livelock; section 4 argues the
one-shot prevents it, but ACT plus a full Linux boot are required evidence, not the
argument alone.
