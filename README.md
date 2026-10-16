# Concordia-2 — branch `dma-integration`

Branch `bp-predictor-m100` plus a **DMA** on the AXI crossbar (behind `DMA_EN`), used by stage 1 to
copy the SD-card payload into DRAM. DMA plan, status and measurements:
[docs/DMA_INTEGRATION_PLAN.md](docs/DMA_INTEGRATION_PLAN.md). With `DMA_EN` off the build is
cycle-identical to `bp-predictor-m100`.

## DMA

The DMA is OpenTitan's, trimmed for this SoC (no stream mode, 64-bit AXI, 8-byte transfers,
`ERROR_CODE` clear bug fixed): 1697 LUTs / 1703 FFs, down from 2667 / 1942.

| Part | Where |
|---|---|
| Data port: AXI4 master 3 (64-bit, one 8-byte beat per access) | `src/soc/dma/dma_wrap.sv` |
| Registers: crossbar slave 7, `0x2000_2000-0x2000_2FFF`, 32-bit `lw`/`sw` from the LSU's uncached path | `src/soc/dma/dma_lite_bridge.sv` (AXI4 64-bit -> AXI-Lite 32-bit, lane steering, `SLVERR` for `sd`/bursts) |
| Crossbar 4 masters / 8 slaves, address decode, PMA | `axi_intercon.sv/.vh`, `soc_top.sv`, `adrdecs.sv`, `pmachecker.sv` |
| Stage 1 copy through the DMA (source = SPI 8-byte burst register `0x2000_02A0`, 512-byte chunks, CRC checked by the CPU as before) | `stage1/stage1.c`, `make DMA_SD=1` |

Build: `WRAP=wrap_axku5_m100_bp_dma.tcl scripts/build_axku5.sh` -> `src/out_axku5_m100_bp_dma/`,
bitstream `882d5bdb` (committed as `bitstream/concordia2_axku5_m100_dma_882d5bdb.bit`), **routed WNS
+0.002 ns at 100 MHz**.

**Verification:** `regress.py` with `DMA_EN` **541/541** (waivers as on the base), including the new
`dma` suite (`tests/directed/dma/d1_memcpy.S`: 11 cases); `sdboot` with a DMA stage 1
(`sd_boot_stage1_dma`, now part of the `sdboot` suite when `DMA_EN` is set) passed in a separate run; 13/13 programs give core traces identical to `bp-predictor-m100` with
`DMA_EN` off and on; standalone DMA regression 773/773.

**Silicon (AXKU5, 100 MHz, fast-boot image), seconds from the stage 1 banner:**

| | Predictor, CPU copy (`d73da0ff`) | Predictor + DMA (`882d5bdb`) | Change |
|---|---:|---:|---:|
| SD copy (stage 1 -> OpenSBI) | 37.1 | 33.1 | **−10.8%** |
| Linux -> `/sbin/init` | 19.5 | 19.5 | 0 |
| `/sbin/init` -> `login:` | 32.5 | 33.0 | — |
| **Stage 1 -> `login:`** | **89.1** | **85.6** | **−3.9%** |

The SPI link sets the pace, not the copy: the SD clock is 12.5 MHz with a gap after every byte. A
25 MHz SD clock (CPU copy, one test boot) brought the copy to 23.5 s; it is not the default.

Software rules (D-cache is write-back with no invalidate): `fence.i` before a job, DMA destinations
never cached before the copy finishes, registers with 32-bit `lw`/`sw` only.

---

## Branch predictor (from `bp-predictor-m100`)

Concordia-2 on the Alinx AXKU5 at **100 MHz** with a **branch predictor**. Built on
`lsudq-cq-m100` (LSUDQ + committed store queue + AXI bursts + 100 MHz cuts, on origin) plus the
`ifu_v2b` fetch pipeline and PMU of `perf/fetch-pipeline` (21397c3, Qamar Moavia), ported in commit
a0e3128, which is part of this branch's history. Plan and design notes:
[docs/BRANCH_PREDICTOR_PLAN.md](docs/BRANCH_PREDICTOR_PLAN.md). The sections after the predictor
describe the base and still apply.

### Predictor design

Predictions are made when an I$ word is pushed into the `ifu_v2b` FIFO (push-side predecode with
RVC alignment tracking) and steer the fetch address in the next cycle; the prediction travels with
the instruction and is checked in EXE (target, registered) and MEM (direction). Only a mispredict
redirects fetch and flushes younger work; the ROB still records every taken outcome (interrupt EPC).

| Define | Part | Size |
|---|---|---|
| `BP_PLUMB` | prediction fields IF/ID->EXE->MEM, mispredict redirect/flush, ROB record/flush split | — |
| `BP_JAL` | `jal` / `c.j` target = PC + imm at the push | — |
| `BP_BHT` | 2-bit counters, static backward-taken fallback, trained once per ROB id | 128 rows x 2 |
| `BP_RAS` | return stack (link x1/x5), pointer repair on a mispredict | 8 entries |
| `BP_BTB` | other indirect jumps, 8-bit partial tag, cleared on fence.i/sfence/satp/dbg resume | 32 rows x 2 |

Build: `WRAP=wrap_axku5_m100_bp.tcl scripts/build_axku5.sh` -> `src/out_axku5_m100_bp/`,
bitstream `d73da0ff`, **routed WNS +0.146 ns at 100 MHz**.

**Verification (all five defines on):** `regress.py` **538/538** (waivers as on the base;
`sdboot` passed); `verif/` gates: fetch random lock-step vs Spike 160/160, directed 4/4, debug-halt
stress 24/24, 18,874 predictions with 0 push/aligner resyncs; new directed tests `b1_bp_epc`
(~5,300 interrupts on predicted jumps, EPC checked) and `b2_bp_deep` (recursion deeper than the RAS,
retrained indirect calls, alternating branches). `BP_PLUMB` alone is cycle-identical to the base.

**Silicon (AXKU5, 100 MHz, fast-boot image; base `6d2e9586` and predictor `d73da0ff` booted back to
back from the same card, PMU read over JTAG right after `login:`):**

| | Base | Predictor | Change |
|---|---:|---:|---:|
| Stage 1 -> `login:` (wall clock) | 94.1 s | 89.1 s (89.6 s on a second boot) | **−5.3%** |
| CPI over the boot (non-WFI cycles / instructions, PMU) | 6.82 | 6.24 | **−8.5%** |
| Branch-redirect cost per G instructions (base: every taken branch; predictor: mispredicts only) | 5.30 s | 0.97 s | −82% |
| Post-login workload: 10 x (`ls -lR /` + `md5sum /bin/busybox*`), `/proc/uptime` | 545.2 s | 503.8 s | **−7.6%** |

No faults in either boot or workload. The two PMU reads cover slightly different windows (1.341 G vs
1.384 G instructions), so per-instruction figures are the comparable ones. Wall-clock boot gains less
than CPI because uncached MMIO (SD polling, console) stays ~32 s. Sim: Dhrystone −7.1% cycles, LR/SC
loop −16.7%.

**Not updated:** the `ifu_v2b` unit testbench and formal proof (`verif/unit/ifu`, `verif/formal/ifu_v2b`)
are not BP-aware (the predicted redirect breaks the formal invariant `fva == c_va + 4`); they still
pass without the BP defines. System-level lock-step, the regression and silicon cover the BP logic.

Next step (not done): predict at the fetch address (stage A, plan phase 6) to remove the remaining
~2 bubbles per taken prediction.

---

## Base branch `lsudq-cq-m100-fetch`

Concordia-2 (RV64IMAC, Sv39, in-order with a ROB) on the Alinx AXKU5 board at **100 MHz**. This
branch is `lsudq-cq-m100` plus the **fetch pipeline and PMU** of `perf/fetch-pipeline`
(commit 21397c3, Qamar Moavia), ported onto our LSU and AXKU5 flow:

1. **LSUDQ**: a non-blocking load/store unit with a load queue and a separate store queue.
2. **Committed store queue (`LSUDQ_CQ`)**: a store retires as soon as it reaches the ROB head
   and is written to the D$ afterwards.
3. **AXI bursts (`AXI_BURST_*`)**: each 32-byte cache line moves as one 4-beat INCR burst.
4. **100 MHz timing cuts** (`m100_c7` set) from the `Concordia-2-axku5-cut3` work.
5. **`ifu_v2b` fetch unit**: decoupled fetch with a pipelined I$ lookup (one lookup per cycle on
   hits, 4-word FIFO, aligner for RVC/straddles); fetch no longer freezes the pipeline.
6. **PMU**: real `mcycle`/`minstret`, 16 Zihpm counters, and a 24-category cycle classifier
   (read-only M-mode CSRs `0xFD0`-`0xFE7`).

Earlier branch notes (CLINT swizzle, default AXI routing, `REQ_DONE` fix) still apply; see
`git show 88e077f:README.md`.

## The fetch-pipeline port

Fetch side and PMU are taken unchanged from 21397c3: `rv64imac_top.sv`, `cvw_icache_wrap.sv`, the
CVW cache, `mmu.sv` and `c2_perf_events.sv` are byte-identical; `ifu_v2b.sv` adds only a sim-only
`BOOT_FROM_ROM` reset arm. Our back end, LSU and AXKU5 flow are kept; their directory restructure
is not taken. Their `verif/` tree (fetch unit/formal/random/halt tests, Spike lock-step) is included.

Integration changes needed on our side:
- **Debug resume** also kills the LSU queues (`trap_i = rob_flush_all`), since the ROB is reset.
- **Debug halt** (their F11 drain-then-halt) also waits for committed stores to reach the D$.
- **AMOs** never start in a trap cycle (their F14) in `lsulq`/`lsudq`.
- **ROB** writes the PMU instruction class under `ROB_ALLOC_FREE`.
- Obsolete 100 MHz fetch cuts dropped: `ICACHE_PADR_Q`, `IF2_HOLD_ONLY`, `SPAN_VA_CMP`
  (synthesis now errors if a wrap sets the last two, or `PC_CORR_BIT1`).
- `C2_SAIL_COUNTER_COMPAT` is in the regression defaults (Sail-matching counters for ACT/dv only;
  the bitstream has the real PMU).

Two latent LSU bugs, hidden by the old front end's bubbles, were exposed and fixed:
- **LR/SC hang:** with `lr.w`/`sc.w` back-to-back in MEM, the SC saw the LR's leftover AMO-done
  guard and left MEM unexecuted. The guard is now ROB-id-qualified (`amo_done_here`, their F1).
- **Interrupt starvation:** a load loop kept the load queue full, and interrupts wait for it to be
  empty (`l6_irqlive`: 2 of 20 interrupts). While an interrupt is pending, ID now stops
  dispatching until the queue drains (`int_drain_stall`, new `csr_file` port `int_pending_o`).

Known: a debug halt request does not wake WFI (same as 21397c3), so halting an idle Linux waits
for the next interrupt. Under LSUDQ a few PMU categories are attributed differently (LSU exception
hold counts as ITLB, CSR waits for the queue count as OTHER).

## Builds

`WRAP=<wrap> scripts/build_axku5.sh` writes to `src/out_<wrap name without "wrap_">/`. The `.bit`
files are not in git (except the DMA build in `bitstream/`); their md5s are listed so a rebuild can be checked.

| Wrap | Contents | Core clock | Bitstream md5 | Setup WNS | Silicon |
|---|---|---|---|---:|---|
| **`wrap_axku5_m100_bp_dma.tcl`** | predictor build + DMA (`DMA_EN`) | **100 MHz** | `882d5bdb` | +0.002 ns | **login 85.6 s after stage 1** |
| `wrap_axku5_m100_bp.tcl` | fetch build + branch predictor | 100 MHz | `d73da0ff` | +0.146 ns | login 89.1 s after stage 1 |
| `wrap_axku5_m100_cq_burst_fetch.tcl` | 100 MHz cuts + LSUDQ + CQ + bursts + ifu_v2b + PMU | **100 MHz** | `6d2e9586` | +0.001 ns | **login in 117.6 s** |
| `wrap_axku5_m100_cq_burst.tcl` | 100 MHz cuts + LSUDQ + CQ + bursts (pre-merge; old fetch cuts, does not build on this branch) | 100 MHz | `233a2c7d` | 0.000 ns | login in 137.6 s |
| `wrap_axku5_m100_cq.tcl` | 100 MHz cuts + LSUDQ + CQ, no bursts (bisect build) | 100 MHz | not built | — | — |
| `wrap_m100_c7.tcl` | 100 MHz cuts, queueless LSU (the cut3 reference) | 100 MHz | `6ea67581` | +0.151 ns | boots (cut3 tree) |
| `wrap_axku5_lsudq_cq_burst.tcl` | LSUDQ + CQ + bursts | 10.16 MHz | `1578176f` | +1.769 ns | login in 1094 s |
| `wrap_axku5_lsudq_cq.tcl` | LSUDQ + CQ | 10.16 MHz | `6a69529e` | +1.076 ns | login in 1254 s |
| `wrap_axku5.tcl` (default) | LSUDQ | 10.16 MHz | `4f422eb1` | +0.774 ns | login in 1264 s |

Hold numbers (WHS about −0.23 ns) include 0.30 ns of injected uncertainty; true hold slack is positive.
The 100 MHz builds close timing with **zero margin**, after post-route physical optimisation.
The fetch build's worst path runs from the page-walker state register to a PMU `hpm_cnt` enable.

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

**Silicon, 100 MHz, fast-boot image, capture start → `login:` (seconds):**

| Phase | Pre-merge (`233a2c7d`) | This branch (`6d2e9586`) | Change |
|---|---:|---:|---:|
| Boot ROM → stage 1 | 24.5 | 23.5 | −1.0 s |
| Stage 1 → OpenSBI (SD copy) | 44.6 | 39.1 | −12% |
| Linux → `/sbin/init` | 24.5 | 20.0 | −18% |
| `/sbin/init` → `login:` | 43.5 | 34.5 | −21% |
| **Total** | **137.6** | **117.6** | **−14.5%** |

PMU classifier over the whole boot (JTAG read after login; 94.6 s of non-WFI cycles, CPI 6.83):
MMIO 33.9%, LSU hit 17.9%, retire 14.6%, I$ miss 10.9%, **taken-branch redirect 7.8%**, D$ miss
7.5%. The 24 categories sum to `mcycle` exactly.

## Verification (`scripts/regress.py`, Verilator)

| Config | Result |
|---|---|
| LSUDQ + CQ | 538 tests, 0 FAIL / 0 TIMEOUT |
| LSUDQ + FWD + CQ | 538, 0 FAIL |
| LSUDQ + CQ + bursts | 538, 0 FAIL; DDR fault-injection stress 75/75 |
| 100 MHz cuts + LSUDQ + CQ + bursts | 537 / 538. `sdboot` fails in sim with the new ROM, as it does in the cut3 tree itself; see below. |
| **+ ifu_v2b + PMU (this branch)** | 537 / 538, same `sdboot` failure. Fetch gates from `verif/`: ifu unit 20/20 seeds, fetch random lock-step vs Spike 160/160, directed 4/4, debug-halt stress 18/18 (with `PMU_ASSERT`). |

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

Booting has two parts:
1. **Write the SD card**, with the card in the PC. This is manual.
2. **Boot the board**, with the card in the board: `make boot`.

### Card layout

| Where on the card | What | Loaded to | Depends on |
|---|---|---|---|
| LBA 64 (64 blocks) | stage 1 | `0x80100000` | the bitstream: SD mode (SPI or native), DMA, core clock |
| partition 1 start (LBA 2048), +0 | OpenSBI `fw_jump` | `0x80000000` | the core clock |
| partition 1 +1024 | Linux kernel `Image` | `0x80200000` | nothing |
| partition 1 +82944 | device tree (`.dtb`) | `0x87F00000` | the core clock |

Stage 0 is in the bitstream's boot ROM and loads stage 1. Stage 1 then loads the other three.

OpenSBI `fw_jump` copies its **embedded** device tree over the card's DTB. Bootargs and DTB edits on
the card therefore have no effect.

### Writing the SD card

Do this with the card in the PC. The scripts find the card themselves: they refuse anything that is
not a single removable disk, and they read every write back with `O_DIRECT` to verify it.

1. **New card only (once).** Partition it. This **erases the card**. Find its device with
   `lsblk -d -o NAME,SIZE,RM` (`RM=1` means removable), then:
   ```bash
   sudo scripts/prepare_sd_card.sh /dev/<the card>
   ```
   It writes the default 10 MHz images from `linux/` (`fw_jump.bin`, `Image-console.bin`,
   `my-soc-custom.dtb`) and `stage1/stage1.bin`, and stops if one is missing. Step 3 replaces them
   with the images your bitstream needs.
2. **Build the stage 1 that matches the bitstream:**
   ```bash
   make stage1                 # newest bitstream; or: make stage1 BIT=path/to.bit
   ```
   - It reads the SD mode, DMA and core clock from the bitstream's build log.
   - The result is `stage1/stage1-for-<bitstream md5>.bin`.
   - If the build log is not in this tree, pass the settings yourself:
     `SDCARD_NATIVE=0|1 DMA_EN=0|1 CORE_HZ=<Hz>`.
3. **Print the write commands, then run them:**
   ```bash
   make card-cmds              # LINUX_DIR=<dir> if the images are not in linux/
   ```
   - It prints one `sudo tools/write_stage1.sh` and one `sudo tools/write_slot.sh <slot> <file>` per
     payload. It does not run them.
   - Images are picked by the core clock: `fw_jump-<MHz>m.bin`, `my-soc-<MHz>m.dtb` and
     `Image-console-fast.bin`.
   - Override any of them with `OPENSBI=`, `DTB=` or `KERNEL=`.
   - Only stage 1 changes between bitstreams of the same clock. Rewrite the payloads when the clock
     changes.
4. **Card into the board.**

Images by core clock:

| Core clock | OpenSBI slot | DTB slot | Kernel slot |
|---|---|---|---|
| 10.16 MHz | `fw_jump.bin` (`f6387a9d`) | `my-soc-custom.dtb` (`5232d515`) | any `Image-console*.bin` |
| 100 MHz | `fw_jump-100m.bin` (`c7ba2c54`) | `my-soc-100m.dtb` (`2496b3c2`) | `Image-console-fast.bin` (`ff9beb04`) |

**Fast-boot kernel:**
- built by `linux/make_image_fastboot.py`, from `Image-console-noRSA-lmb.bin`;
- result `Image-console-fast.bin`, md5 `ff9beb04`;
- it removes udev's ~256 s entropy wait: `S01credit-entropy` credits fixed bytes via `RNDADDENTROPY`;
- **not secure**; lab use only;
- it also removes sshd/host-key generation and the failing network script.

### Booting the board (`make`)

The Makefile names no specific file, so it works on any branch.
- **Bitstream:** the newest `.bit` in `bitstream/` or `src/out_*/`, unless you pass `BIT=...`.
- **Settings:** read from that bitstream's build log by `scripts/boot_info.sh`.

| Command | What it does |
|---|---|
| `make info` | Shows the bitstream it picked, its SD mode / DMA / core clock, and whether the console and JTAG cable are present. Run this first |
| `make boot` | Programs the FPGA over JTAG, captures the console (`sdboot_axku5_<date>/console.log`, timestamped), and follows the boot to `login:` |
| `make login` | Same, then logs in as root |
| `make boot-only` | Programs and starts the capture, then returns |
| `make program` | Programs the FPGA only |
| `make release` | Stops a console capture an earlier boot left running (it holds the console) |

**Power-cycle the board when you switch between an SPI-mode and a native-mode SD bitstream.** A card
keeps the mode it was first started in until it loses power. Reprogramming over JTAG does not
remove power.

What a good native boot prints:
```
=== Concordia-2 stage 1 ===
sd: native 4-bit, high speed, divider 002
OpenSBI -> 80000000  ok
kernel  -> 80200000  ok
dtb     -> 87f00000  ok
stage1: jumping to OpenSBI
```

If stage 1 reports read errors at high speed:
- build it at 25 MHz: `make -C stage1 clean && make -C stage1 SD_NATIVE=1 DMA_SD=1 SD_HS=0 CORE_HZ=<Hz>`;
- write it with `sudo STAGE1_BIN=stage1/stage1.bin tools/write_stage1.sh`. Without `STAGE1_BIN` the
  script writes the main tree's `stage1.bin`.

More: [docs/SD_BOOT_HOWTO.md](docs/SD_BOOT_HOWTO.md), [docs/AXKU5_BUILD_GUIDE.md](docs/AXKU5_BUILD_GUIDE.md),
[docs/REGRESSION_SUITES.md](docs/REGRESSION_SUITES.md).

## Open items

- **DMA:** the core ignores bus errors on uncached accesses (`uc_error_q` has no consumer), so a DMA
  register `SLVERR` is silent. No interrupt yet (PLIC source 8 needs a decode fix); stage 1 polls.
- **`lsudq.sv:1128` "rob_id N queued twice (SQ)"** fires 24 times in trapsafe `t5_div_ill` /
  `t5_div_ld` (both PASS) on `bp-predictor-m100` too. Not yet triaged.
- **Bursts on silicon.** They booted Linux at 10 MHz, but the md5 data-integrity check against a
  non-burst build has not been run.
- **Debug halt during WFI** waits for the next interrupt (inherited from 21397c3).
- **Branch prediction:** none yet; plan in [docs/BRANCH_PREDICTOR_PLAN.md](docs/BRANCH_PREDICTOR_PLAN.md)
  (on branch `bp-predictor`).
- **`sdboot` sim at 100 MHz:** the new ROM leaves SPER=1, and the default stage 1 (no `CORE_HZ`) does
  not reset it, so the sim SD copy is too slow. `stage1-100m.bin` resets it on the board.
- **Known sim assertions:**
  - `rob.sv fml_completion_never_dropped` fires on misaligned-load traps in the baseline too (no
    flush `disable iff`).
  - `a_exc_entry_unsafe` fires twice in the non-self-checking dtest2 `mw` / `mw_recov` with the 100
    MHz set. Not yet triaged.
