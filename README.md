# Concordia-2 — branch `lsudq-cq-m100`

Concordia-2 (RV64IMAC, Sv39, in-order with a ROB) on the Alinx AXKU5 board. On top of the
board port, this branch combines three things:

1. **LSUDQ**: a non-blocking load/store unit with a load queue and a separate store queue.
2. **Committed store queue (`LSUDQ_CQ`)**: a store retires as soon as it reaches the ROB head
   and is written to the D$ afterwards.
3. **AXI bursts (`AXI_BURST_*`)**: each 32-byte cache line moves as one 4-beat INCR burst
   instead of four single-beat transactions.

It also merges the **100 MHz** timing cuts (`m100_c7` set) from the `Concordia-2-axku5-cut3`
work, and adds a fast-boot Linux image.

Earlier branch notes (CLINT swizzle, default AXI routing, `REQ_DONE` fix) still apply; see
`git show 88e077f:README.md`.

## Builds

`WRAP=<wrap> scripts/build_axku5.sh` writes to `src/out_<wrap name without "wrap_">/`. The `.bit`
files are not in git; their md5s are listed so a rebuild can be checked.

| Wrap | Contents | Core clock | Bitstream md5 | Setup WNS | Silicon |
|---|---|---|---|---:|---|
| **`wrap_axku5_m100_cq_burst.tcl`** | 100 MHz cuts + LSUDQ + CQ + bursts | **100 MHz** | `233a2c7d` | 0.000 ns | not booted yet |
| `wrap_axku5_m100_cq.tcl` | 100 MHz cuts + LSUDQ + CQ, no bursts (bisect build) | 100 MHz | not built | — | — |
| `wrap_m100_c7.tcl` | 100 MHz cuts, queueless LSU (the cut3 reference) | 100 MHz | `6ea67581` | +0.151 ns | boots (cut3 tree) |
| `wrap_axku5_lsudq_cq_burst.tcl` | LSUDQ + CQ + bursts | 10.16 MHz | `1578176f` | +1.769 ns | login in 1094 s |
| `wrap_axku5_lsudq_cq.tcl` | LSUDQ + CQ | 10.16 MHz | `6a69529e` | +1.076 ns | login in 1254 s |
| `wrap_axku5.tcl` (default) | LSUDQ | 10.16 MHz | `4f422eb1` | +0.774 ns | login in 1264 s |

Hold numbers (WHS about −0.23 ns) include 0.30 ns of injected uncertainty; true hold slack is positive.
The 100 MHz build closes timing with **zero margin**, after post-route physical optimisation.
Its worst path runs from the fetch hold register to the uncached store data.

## The LSU, in short

| Part | Define | Behaviour |
|---|---|---|
| Load queue | `LSULQ`, `LSULQ_SV39` | Cacheable, fault-free loads leave MEM in one cycle with their physical address, under satp=Bare and Sv39. |
| Store queue | `LSUDQ` | Stores are queued (address, strobe, data). Loads may pass older stores unless their bytes overlap. |
| Committed store queue | `LSUDQ_CQ` | The store buffer (8 entries) is split by a commit pointer. When a store reaches the ROB head it moves into the committed region and the ROB retires it; it is written to the D$ later, in order. |
| Bursts | `AXI_BURST_DFILL`, `AXI_BURST_DWB`, `AXI_BURST_IFILL` | One INCR4 per 32-byte line for D$ refill and writeback, and for I$ refill of DRAM lines. ROM/MMIO instruction fills stay single-beat. The memory-side ID adapter holds off a new write address until the previous burst's data is through. |
| Optional | `LSUDQ_FWD`, `LSUDQ_AMOQ` | Store→load forwarding and queued AMOs (not with CQ). |

**Committed-queue rules:**
- Loads that overlap a committed store wait for its write.
- Forwarding and trap flushes use only the speculative region; committed stores survive traps.
- fence.i, sfence.vma, satp, MMIO, AMO, LR/SC and CSR instructions wait until the buffer is empty.
- Interrupts wait only for the speculative region.
- Uncached stores still retire after their ack.

**Known limits:**
- **Plain `fence`** is a no-op. That is safe with one hart and no DMA.
- **LR/SC with a jump between them** livelocks without `LSUDQ_AMOQ` (test `l11_amoq`, waived).
- **Hardware A/D-bit updates** are off (`ENVCFG_ADUE` = 0), so the page walker never writes.

Design and measurements:
- [docs/MEMORY_PATH_BOTTLENECK.md](docs/MEMORY_PATH_BOTTLENECK.md): the miss path, and why bursts help.
- [docs/LMBENCH_RESULTS.md](docs/LMBENCH_RESULTS.md): lmbench results and boot-phase comparison.

## Results

**Simulation, per 32-byte line (core cycles):**

| Case | Single beats | Bursts |
|---|---:|---:|
| Clean read miss | 43 | 22 |
| Read miss evicting a dirty line | 77 | 38 |

**Store loops** that hit the D$ are 29% faster with the committed queue.

**Silicon, 10.16 MHz, stage 1 → Linux login:**
- queueless LSU: 1313 s;
- LSUDQ: 1264 s;
- LSUDQ + CQ: 1254 s;
- LSUDQ + CQ + bursts: **1094 s** (−16.6% vs queueless).

The fast-boot image below takes off about another 350 s on top of that (estimate).

## Verification (`scripts/regress.py`, Verilator)

| Config | Result |
|---|---|
| LSUDQ + CQ | 538 tests, 0 FAIL / 0 TIMEOUT |
| LSUDQ + FWD + CQ | 538, 0 FAIL |
| LSUDQ + CQ + bursts | 538, 0 FAIL; DDR fault-injection stress 75/75 |
| **100 MHz cuts + LSUDQ + CQ + bursts** | 537 / 538. `sdboot` fails in sim with the new ROM, as it does in the cut3 tree itself; see below. |

The `lsuq` suite has 16 directed tests (L1–L16): queues, Sv39 S/U, traps and interrupts, forwarding,
committed-store RAW, bursts with dirty evictions, fence.i/sfence and MMIO/AMO ordering. Sim-only
assertions check:
- every committed store is written exactly once, in order;
- no load issues ahead of an overlapping store;
- the burst AXI protocol (4 beats, `rlast`/`wlast`, payload held stable);
- the cut3 equivalence arguments (`a_dstall_nodtlb_*`, `a_prechk_hold_equiv`), refined for LSUDQ.

**Merge check:**
- With the 100 MHz cut defines off, the merged `data_path.sv` equals the 10 MHz CQ+burst version,
  apart from a functionally identical refactor.
- With the LSU defines off, it equals the cut3 snapshot exactly.

`TB_CORE_DIV2` (sim-only) runs the core at ui/2, close to the 100 MHz build's clock ratio.

## Booting

Boot images depend on the core clock. The kernel image does not.

| Clock | stage1 slot | opensbi slot | dtb slot |
|---|---|---|---|
| 10.16 MHz | `Concordia-2/stage1/stage1.bin` (`4e6fb13f`) | `fw_jump.bin` (`f6387a9d`) | `my-soc-custom.dtb` (`5232d515`) |
| 100 MHz | `stage1-100m.bin` (`f37c1452`) | `fw_jump-100m.bin` (`c7ba2c54`) | `my-soc-100m.dtb` (`2496b3c2`) |

**Fast-boot kernel:**
- built by `linux/make_image_fastboot.py`, from `Image-console-noRSA-lmb.bin`;
- result `Image-console-fast.bin`, md5 `ff9beb04`;
- it removes udev's ~256 s entropy wait: `S01credit-entropy` credits fixed bytes via `RNDADDENTROPY`;
- **not secure**; lab use only;
- it also removes sshd/host-key generation and the failing network script.

OpenSBI `fw_jump` copies its **embedded** device tree over the card's DTB, so bootargs and DTB edits
on the card have no effect.

```bash
sudo tools/write_slot.sh kernel /path/to/Image-console-fast.bin    # plus the 3 clock-matched slots
WAIT_LOGIN=1 scripts/boot_sd.sh src/out_axku5_m100_cq_burst/soc_top_synth_wrapper_y2.bit
```

More: [docs/SD_BOOT_HOWTO.md](docs/SD_BOOT_HOWTO.md), [docs/AXKU5_BUILD_GUIDE.md](docs/AXKU5_BUILD_GUIDE.md),
[docs/REGRESSION_SUITES.md](docs/REGRESSION_SUITES.md).

## Open items

- **Bursts on silicon.** They booted Linux at 10 MHz, but the md5 data-integrity check against a
  non-burst build has not been run.
- **The 100 MHz merged build** has not been booted. If it fails, bisect with `wrap_axku5_m100_cq.tcl`
  (no bursts) and with a build that has more timing margin.
- **`sdboot` sim at 100 MHz:** the new ROM leaves SPER=1, and the default stage 1 (no `CORE_HZ`) does
  not reset it, so the sim SD copy is too slow. `stage1-100m.bin` resets it on the board.
- **Known sim assertions:**
  - `rob.sv fml_completion_never_dropped` fires on misaligned-load traps in the baseline too (no
    flush `disable iff`).
  - `a_exc_entry_unsafe` fires twice in the non-self-checking dtest2 `mw` / `mw_recov` with the 100
    MHz set. Not yet triaged.
