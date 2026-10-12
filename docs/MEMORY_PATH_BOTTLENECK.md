# Memory-path bottleneck (D$ miss), measured in simulation

2026-10-09. The default core (LSUDQ). All numbers are core cycles per 32-byte D$ line.

## How it was measured

- **Monitor:** a bound sim-only monitor timestamps every handshake at two points:
  - `l2_cache_outport` (line request/ack, AR/R/AW/W/B);
  - the RAM `axi_cdc`, on both its core and its ui side.
- **Microbenchmark:** one access per line, cold D$, run at N = 256 and N = 512. Taking Δ/256 removes the fixed setup cost.
- **Sim vs silicon:** the sim's ui:core clock ratio is 8:1 (silicon ≈ 19.7:1), and its DDR is a near-zero-latency behavioral model.

## Per line

| Loop (4 instructions per line) | Cycles |
|---|---:|
| Read hit | 18 |
| Read miss, clean | 43 |
| Write miss (write-allocate fill) | 48 |
| Read miss that evicts a dirty line | 77 |

**Clean line fill**, from the outport request to its ack: **33 cycles**.

| Part | Cycles | Where |
|---|---:|---|
| 4 single-beat reads, done one after another | 4 × 7 = 28 | `l2_cache_outport.sv:649` (`arlen = 0`) |
| Gaps between beats | 3 × 1 = 3 | |
| Request → first AR, last R → ack | 2 | |

**One beat (AR → R = 7 cycles):**

| Part | Cycles | Where |
|---|---:|---|
| R data synced back into the core clock | 4.1 | `axi_cdc.sv:101` (`CDC_RDATA_SYNC_FIX`, 3-stage sync) |
| Xbar AR spill registers | 2.0 | `axi_intercon.sv:453` (`CUT_ALL_AX`) |
| AR into the ui domain | 0.5 | `axi_cdc` |
| Memory + `axi_mig_id_adapter` | 0.4 | sim model; ~1–1.5 on silicon (estimate) |

**Dirty miss (+34 cycles).**
- The writeback is 4 single-beat writes (`l2_cache_outport.sv:281`), 6 cycles each, mostly the B response syncing back (3.1).
- The request FIFO pops the write only after its 4th B (`l2_cache_outport.sv:663`), so the refill waits 18–20 cycles behind it.

**Core side**, outside the memory path: about 10 cycles per line.

## Conclusion

- **DDR4 is not the bottleneck.** It is ~0.4 cycles per beat in sim and an estimated ~1–1.5 on silicon.
- **The bottleneck is protocol serialization:** every 8-byte beat is its own AXI transaction, one at a time. Each one pays the clock-crossing round trip (about 5 cycles) and the xbar AR registers (2 cycles).
- **Shares of the clean 33-cycle fill:**

  | Part | Share |
  |---|---:|
  | R clock-crossing resync | 50% |
  | Xbar AR registers | 24% |
  | Handshake gaps | 15% |
  | AR crossing + memory | 11% |
- **Matches silicon:** 33 + ~5 (real DDR4) + ~10 (core) is close to the ~46-cycle miss penalty that lmbench measured.

## What would help (estimates, not built)

| Change | Saves | Risk |
|---|---|---|
| 4-beat bursts for fill and writeback (one AR or AW per line) | ~20 cycles per clean miss, ~15–18 more per dirty miss | Outport FSM and id-adapter must handle bursts |
| Pop the writeback from the FIFO when accepted, so the refill overlaps it | ~18 cycles per dirty miss | Same-address hazard; `read_block_w` exists for it |
| Drop the xbar AR spill registers | 8 cycles per line | Timing: WNS is only +0.77 ns |
| 2-stage R sync instead of 3 | 4 cycles per line | Reverts a silicon CDC fix; not advised |

The store-only lmbench tests (`wr`, `cp`) are a separate, core-side limit:
- Stores issue only at the ROB head, and the ROB waits for each D$ ack.
- So stores never overlap each other: about 6.7 cycles per store even on a D$ hit (inferred from lmbench, not measured here).
