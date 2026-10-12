# lmbench memory results (AXKU5, 2026-10-09)

lmbench 3 memory benchmarks on silicon, under Linux, for four LSU builds. Same board, same SD
card, same kernel; only the bitstream changes.

| Build | LSU | Bitstream md5 | Login (s) |
|---|---|---|---|
| Queueless | `lsu_ql` (blocking, no queues) | `d3abb18f` | 1338.9 |
| LSULQ | + load queue (Bare and Sv39) | `5427437a` | 1327.8 |
| LSUDQ | + separate store queue (**this branch's default**) | `4f422eb1` | 1293.4 |
| AMOQ | + store->load/AMO forwarding + queued AMOs (optional) | `d8f34d81` | 1289.0 |

**Setup.** Core 10.15625 MHz (1 cycle = 98.5 ns). Kernel `linux/Image-console-noRSA-lmb.bin`
(md5 `379df2da`). lmbench from intel/lmbench `27b43ae`, static rv64imac. Each test ran **once**
(`-N 1`, `ENOUGH=500000`), so differences within about ±3% are noise. Raw data: one CSV per build
in [`tests/benchmarks/lmbench/data/2026-10-09/`](../tests/benchmarks/lmbench/data/2026-10-09/).

## Tests

| Test | Loop body | Stresses |
|---|---|---|
| `rd` | 32-bit load of every 4th word (1 per 16 B), summed | load issue |
| `frd` | 32-bit load of every word, summed | load issue (4× the loads of `rd`) |
| `wr` | 32-bit store to every 4th word | store issue |
| `fwr` | 32-bit store to every word | store issue (4× the stores of `wr`) |
| `rdwr` | load then store the same word, every 4th word | load→store to one address |
| `cp` | load from one buffer, store to another, every 4th word | load + store mix |
| `bzero` | glibc `bzero` (memset to 0) | library store stream |
| `bcopy` | glibc `bcopy` (memmove) | library load + store stream |
| `lat_mem_rd` | `p = *p` pointer chase, 64-byte stride | load-to-use latency |

`bw_mem` reports buffer bytes per second, so `rd` (one load per 16 B) shows more MB/s than `frd`.
Sizes: 8 KB fits the 16 KB D$; 64 KB and 1 MB miss.

## Bandwidth (MB/s, higher is better)

| Size | Test | Queueless | LSULQ | LSUDQ | AMOQ |
|---|---|---:|---:|---:|---:|
| 8 KB | `rd` | 18.56 | 23.52 | 23.71 | 23.16 |
| 8 KB | `wr` | 24.33 | 24.45 | 24.33 | 24.17 |
| 8 KB | `rdwr` | 11.04 | 12.62 | 12.75 | 12.77 |
| 8 KB | `cp` | 9.58 | 9.66 | 9.65 | 9.71 |
| 8 KB | `frd` | 4.88 | 6.32 | 6.43 | 6.40 |
| 8 KB | `fwr` | 6.49 | 6.48 | 6.50 | 6.51 |
| 8 KB | `bzero` | 10.08 | 9.98 | 10.39 | 10.40 |
| 8 KB | `bcopy` | 4.37 | 5.01 | 5.20 | 5.04 |
| 64 KB | `rd` | 5.00 | 5.23 | 5.48 | 5.34 |
| 64 KB | `wr` | 3.39 | 3.39 | 3.43 | 3.33 |
| 64 KB | `rdwr` | 2.96 | 3.05 | 3.08 | 3.09 |
| 64 KB | `cp` | 1.99 | 2.01 | 2.00 | 2.00 |
| 64 KB | `frd` | 2.82 | 3.39 | 3.35 | 3.34 |
| 64 KB | `fwr` | 2.38 | 2.45 | 2.63 | 2.59 |
| 64 KB | `bzero` | 2.83 | 2.80 | 2.93 | 2.93 |
| 64 KB | `bcopy` | 1.66 | 1.72 | 1.82 | 1.82 |
| 1 MB | `rd` | 5.15 | 5.51 | 5.38 | 5.48 |
| 1 MB | `wr` | 3.40 | 3.42 | 3.44 | 3.45 |
| 1 MB | `rdwr` | 2.92 | 3.05 | 3.09 | 3.08 |
| 1 MB | `cp` | 1.98 | 2.01 | 1.99 | 1.95 |
| 1 MB | `frd` | 2.90 | 3.32 | 3.38 | 3.40 |
| 1 MB | `fwr` | 2.46 | 2.45 | 2.60 | 2.64 |
| 1 MB | `bzero` | 2.84 | 2.84 | 2.99 | 3.00 |
| 1 MB | `bcopy` | 1.58 | 1.73 | 1.85 | 1.82 |

## Bandwidth change vs queueless

| Size | Test | LSULQ | LSUDQ | AMOQ |
|---|---|---:|---:|---:|
| 8 KB | `rd` | +27% | +28% | +25% |
| 8 KB | `wr` | 0% | 0% | -1% |
| 8 KB | `rdwr` | +14% | +15% | +16% |
| 8 KB | `cp` | +1% | +1% | +1% |
| 8 KB | `frd` | +30% | +32% | +31% |
| 8 KB | `fwr` | 0% | 0% | 0% |
| 8 KB | `bzero` | -1% | +3% | +3% |
| 8 KB | `bcopy` | +15% | +19% | +15% |
| 64 KB | `rd` | +5% | +10% | +7% |
| 64 KB | `wr` | 0% | +1% | -2% |
| 64 KB | `rdwr` | +3% | +4% | +4% |
| 64 KB | `cp` | +1% | +1% | +1% |
| 64 KB | `frd` | +20% | +19% | +18% |
| 64 KB | `fwr` | +3% | +11% | +9% |
| 64 KB | `bzero` | -1% | +4% | +4% |
| 64 KB | `bcopy` | +4% | +10% | +10% |
| 1 MB | `rd` | +7% | +4% | +6% |
| 1 MB | `wr` | +1% | +1% | +1% |
| 1 MB | `rdwr` | +4% | +6% | +5% |
| 1 MB | `cp` | +2% | +1% | -2% |
| 1 MB | `frd` | +14% | +17% | +17% |
| 1 MB | `fwr` | 0% | +6% | +7% |
| 1 MB | `bzero` | 0% | +5% | +6% |
| 1 MB | `bcopy` | +9% | +17% | +15% |

## Load latency (ns per dependent load, lower is better)

`lat_mem_rd 1 64`: pointer chase (`p = *p`), 64-byte stride. Every load depends on the previous
one, so no queue can overlap them.

| Array | Queueless | LSULQ | LSUDQ | AMOQ |
|---|---:|---:|---:|---:|
| 512 B | 1026 | 1018 | 1038 | 1021 |
| 8 KB | 1032 | 1039 | 1016 | 1014 |
| 16 KB | 1028 | 1024 | 1019 | 1018 |
| 32 KB | 5505 | 5525 | 5467 | 5471 |
| 64 KB | 5542 | 5621 | 5499 | 5478 |
| 256 KB | 5563 | 5531 | 5541 | 5603 |
| 1 MB | 5515 | 5528 | 5539 | 5516 |
| **Median, D$ hit (≤16 KB)** | 1023 | 1022 | 1023 | 1021 |
| **Median, D$ miss (≥20 KB)** | 5528 | 5519 | 5516 | 5500 |

## Summary

1. **Load queue (LSULQ)**: the largest gain, up to +30% on load streams that hit the D$
   (`rd`, `frd` at 8 KB) and +14% to +20% on `frd` that misses.
2. **Store queue (LSUDQ)**: +6% to +11% on store streams that miss (`fwr`), and `bcopy` reaches
   +17% at 1 MB. LSULQ alone left stores flat.
3. **AMOQ**: equal to LSUDQ within noise; the benchmark loops contain no AMOs.
4. **Latency is unchanged**: about 1020 ns (≈10 cycles) on a hit and about 5500 ns (≈56 cycles)
   on a miss in every build. The queues cost dependent loads nothing.
5. `wr` and `cp` do not move in any build: something other than the LSU limits them (not measured).

## Boot progress (2026-10-09)

Same board, card and kernel (`Image-console-noRSA-lmb.bin`) for every build; one boot each, so
differences of about ±1% are within boot-to-boot noise. LSUDQ+CQ is the committed store queue
(`LSUDQ_CQ`, bitstream `6a69529e`, branch `lsudq-cq`): stores retire without waiting for their D$
write.

| Phase (s) | Queueless | LSULQ | LSUDQ | AMOQ | LSUDQ+CQ |
|---|---:|---:|---:|---:|---:|
| SD load (stage 1 → OpenSBI) | 253 | 252 | 234 | 234 | 234 |
| Kernel boot (→ init) | 188 | 185 | 181 | 181 | 180 |
| Init → `crng init done` (includes the entropy wait) | 298 | 298 | 297 | 296 | 296 |
| `crng init done` → runlevel 5 | 414 | 405 | 399 | 399 | 393 |
| Runlevel 5 → login (sshd, host keys) | 158 | 155 | 151 | 151 | 149 |
| **Stage 1 → login** | **1313** | **1298** | **1264** | **1264** | **1254** |
| Change vs queueless | — | −1.1% | −3.7% | −3.8% | −4.5% |

1. The store queue (LSUDQ) gives most of the gain, mainly in the SD load (−7.5%), where stage 1
   stores every byte it reads.
2. The committed queue saves another 10 s (−0.8% vs LSUDQ), in the CPU-bound init scripts and
   key generation.
3. About 256 s of every boot is udev waiting for kernel entropy (`crng init done`); it does not
   depend on the LSU or the core clock (also 256 s at 46 and 76 MHz), so no LSU change moves it.

## Reproduce

```bash
tests/benchmarks/lmbench/build.sh /path/to/lmbench            # -> tests/benchmarks/lmbench/out/
linux/make_image_lmbench.py linux/Image-console-noRSA.bin tests/benchmarks/lmbench/out \
    linux/Image-console-noRSA-lmb.bin
sudo tools/write_slot.sh kernel linux/Image-console-noRSA-lmb.bin   # 10 MHz images in the other slots
scripts/run_lmbench.sh lsudq=src/out_axku5/soc_top_synth_wrapper_y2.bit \
    queueless=src/out_axku5_queueless/soc_top_synth_wrapper_y2.bit     # ~30 min per build
```

On the board, `lmb` runs the whole set by hand (after logging in on the console).
