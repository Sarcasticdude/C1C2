# Plan: can we replace TLB / MMU / Cache with upstream CVW?

Clean-slate feasibility study, 2026-09-24. Upstream reference:
`/home/ali/Downloads/cvw-main` (CORE-V-Wally). Written ignoring existing flags and
comments, from the source only.

**Verdict up front: replace nothing wholesale. The cache is already functionally
upstream; the TLB is a coherent derivative; the MMU carries load-bearing fixes.
The valuable action is a functional-equivalence audit, not a replacement.**

---

## 1. Raw divergence (changed lines, Concordia vs upstream)

| module | lines | guarded by ifdef? |
|---|---|---|
| `mmu/mmu.sv` | 155 | partly |
| `mmu/tlb/tlbcamline.sv` | 92 | **no** |
| `mmu/hptw.sv` | 89 | partly |
| `mmu/adrdecs.sv` | 77 | no |
| `mmu/tlb/tlb.sv` | 44 | partly |
| `mmu/tlb/tlbmixer.sv` | 31 | partly |
| `mmu/tlb/tlbcam.sv` | 13 | **no** |
| `mmu/tlb/tlbcontrol.sv` | 3 | no |
| `cvw_cache/ahbcacheinterface.sv` | 97 | **no** |
| `cvw_cache/ram1p1rwbe.sv` | 77 | no |
| `cvw_cache/ram1p1rwe.sv` | 52 | no |
| `cvw_cache/cache.sv` | 36 | partly |
| `cvw_cache/cacheway.sv` | 20 | no |
| `cvw_cache/cachefsm.sv` | 8 | yes |
| byte-identical | — | `adrdec`, `pmpchecker`, `pmpadrdec`, `tlbram`, `tlbramline`, `tlblru`, `cacheLRU`, `subcachelineread`, `buscachefsm` |

Raw line counts are **misleading**: most of the cache-side divergence is one mechanical
refactor, not logic.

---

## 2. What the divergences actually are

### 2a. Parameter-style refactor (cosmetic, pervasive)
Upstream: `module X import cvw::*; #(parameter cvw_t P, ...)`, using `P.AHBW`, `P.PA_BITS`.
Concordia: plain parameters. `ahbcacheinterface.sv` even documents it inline —
`parameter AHBW,  // AHB data width (was AHBW)`.

Accounts for essentially all of `ahbcacheinterface.sv` (97), and most of `cache.sv`,
`cacheway.sv`. **Zero functional content.**

### 2b. `USE_SRAM` / `CACHE_SRAMLEN` ASIC memory path (additive)
`ram1p1rwbe.sv`, `ram1p1rwe.sv`, `cacheway.sv` gain geometry-specific SRAM macros.
`cvw_cache_wrap.sv` sets `USE_SRAM = 0`, so the generic path is what builds. **Dead in
this configuration.**

### 2c. `FENCEI_L1_DRAIN` (guarded, LIVE, required)
Adds `FlushDone` through `cachefsm.sv` -> `cache.sv` -> wrapper so the SoC can wait for a
whole-cache flush. Upstream has no equivalent. **Must be preserved.**

### 2d. Sv57 removed; `PageType` narrowed 3 bits -> 2 bits
Upstream supports Sv39/48/57 with `PageType[2:0]` and picks `mux3`/`mux4`/`mux5` in
`tlbmixer` from `SV{39,48,57}_SUPPORTED`. Concordia dropped Sv57 and re-encoded:
`00 kilo / 01 mega / 10 giga / 11 tera`, consistently across `tlbcamline`, `tlbcam`,
`tlb`, `tlbmixer`, `hptw`. **Self-consistent and correct for an Sv39/48 design** — this
is a design decision, not drift.

### 2e. Live HPTW modifications (4 defines, all ON)
`HPTW_NATIVE_ACK`, `HPTW_NATIVE_INTACK`, `HPTWFIX`, `HPTW_STALE_ACK_FIX`. These exist
because upstream's walker assumes AHB ack semantics and this SoC is AXI behind an
adapter. **Load-bearing: reverting them is expected to break boot.**

---

## 3. Feasibility per area

### CACHE — technically easy, **worthless**
Blockers are only 2a (rewrite the wrapper to build a `cvw_t`) and re-adding 2c.
But after removing 2a/2b/2d-style noise the cache logic is **already upstream**:
`cacheLRU`, `subcachelineread`, `buscachefsm` are byte-identical; `cachefsm` differs only
by the guarded `FlushDone`; `cacheway`/`cache` differ only by parameter plumbing and the
`USE_SRAM` path. **Replacing it would change nothing functional and risks regressing a
booting design. Do not do it.**

### TLB — feasible, medium effort, no known defect it fixes
Requires:
1. add `SV32_SUPPORTED`, `SV39_SUPPORTED`, `SV48_SUPPORTED`, `SV57`, `SV57_SUPPORTED` to
   `cvw.sv` (the ONLY 5 fields upstream's struct has that ours lacks — 191 vs 199)
2. widen `PageType` 2 -> 3 bits: ~14 touchpoints outside `mmu/` (mostly debug probes)
3. accept Sv57 logic being synthesised (area) or set `SV57_SUPPORTED=0` so upstream
   instantiates `mux4`, matching today's behaviour exactly
Net effect on behaviour at `SV57_SUPPORTED=0`: **none**. It buys provenance, not a fix.

### MMU / HPTW — **highest risk, do not replace**
`hptw.sv` carries 4 live fixes for AXI ack semantics. Replacing means re-deriving each on
top of upstream, with boot as the only test. `mmu.sv` (155 lines) is the largest
divergence and mostly unguarded — it should be *audited*, not swapped.

---

## 4. Recommended action instead: functional-equivalence audit

Replacement is a large change justified by no specific defect. The cheap, high-value
alternative is to diff **functionally**, ignoring style:

1. **Normalise** both sides before diffing — rewrite upstream's `P.X` to bare `X` and drop
   the `import cvw::*` / `cvw_t P` header, so 2a vanishes from the diff.
2. Diff the normalised files. What remains is real logic.
3. For each surviving hunk classify: guarded feature / documented fix / **unexplained**.
4. Only the **unexplained** set needs investigation.

Expected outcome from the sampling already done: the unexplained set is small and
concentrated in `mmu.sv`.

### Targeted check worth doing regardless (cheap, static)
Verify the 2-bit `PageType` encoding (2d) is consistent in **every** consumer. One site
still assuming 3-bit semantics would compute a wrong physical address — which is exactly
the `cause=1` instruction-access-fault signature seen on Linux. Files to check:
`tlbcamline.sv`, `tlbcam.sv`, `tlb.sv`, `tlbmixer.sv`, `hptw.sv`, plus the `data_path.sv`
connections.

---

## 5. If a replacement is still wanted, stage it

| stage | scope | risk | gate |
|---|---|---|---|
| 1 | add the 5 `SV*_SUPPORTED` params to `cvw.sv`, unused | none | builds |
| 2 | swap `tlb/` for upstream at `SV57_SUPPORTED=0`, widen `PageType` to 3 bits | medium | ACT 243/0 |
| 3 | swap `cache/` for upstream, re-add `FENCEI_L1_DRAIN` | medium | ACT + xv6 on silicon |
| 4 | `mmu.sv` / `hptw.sv` | **high** | ACT + xv6 + Linux, per-fix A/B |

Never combine stages: with a non-deterministic Linux failure in play, a multi-module
change cannot be bisected.
