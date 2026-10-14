# Concordia-2 on AXKU5: fmax and Linux boot time (2026-10-07 .. 10-12)

The production core clock was **10.16 MHz**. After five rounds of RTL timing fixes, Linux boots to login on
silicon at **100 MHz** (9.8x clock). Time to login drops from **1335 s to 447 s (3.0x)**.

All changes are in this tree (`Concordia-2-axku5-cut3`), each behind its own `ifdef` flag (default off).
Every flag except `DFAULT_Q` and `CSR_ILL_NOSTALL` was checked cycle-identical in simulation
(`[GUARDCNT] cycles=` per test, ACT / riscv-tests / riscv-dv / trapsafe).

## Silicon boots (SD card, Linux to `my-soc login:`)

| Core clock | CDIV | Bitstream (`src/...`) | md5 | Signoff WNS | Flags | Login |
|---|---|---|---|---|---|---|
| 10.16 MHz | 128 | `out_axku5_fix` (production) | `d3abb18f` | met | — | 1334.6 s |
| 46.43 MHz | 28 | `out_axku5_cut3_c28rom` | `cd464f0f` | +0.119 | round 1 | 560.2 s |
| 72.22 MHz | 18 | `out_axku5_cut5_c18` | `3ba72909` | +0.106 | rounds 1-3 | 476.5 s |
| **100.0 MHz** | 13 | `out_axku5_m100_c7` | `6ea67581` | +0.151 | rounds 1-5 | **446.5 s** |
| 136.84 MHz | 9.5 | `out_axku5_m137_rt` | `8359130f` | +0.248 | rounds 1-6 + `ROM_SD_DIV512` | not booted yet |
| 144.44 MHz | 9 | `out_axku5_m144_rt` | `a32bdc9d` | +0.053 | rounds 1-6 + round 8 + `ROM_SD_DIV512` | not booted yet |
| **150.000 MHz** | 6.0/8.0 | `out_axku5_m150_rt_r8p` | `19ca1862` | +0.009 | rounds 1-6 + round 8 + `ROM_SD_DIV512` | **142.7 s*** |

All four boots ran the same kernel build: `6.6.123-yocto-standard #1 Mon Feb 9 22:44:34 UTC 2026`,
with an identical initmem size. The 10 and 46 MHz boots used the no-RSA image. The 72 and 100 MHz boots used
its lmbench variant, which was in the card's kernel slot. No boot had panics or faults.

Logs (in `Concordia-2-axku5/`): `sdboot_axku5_20261007_124949`, `_20261008_121156`, `_20261009_115300`,
`_20261012_093458`.

\* The 150 MHz boot (2026-10-14, `sdboot_axku5_20261014_125223`) reached login on silicon. The **user-space image on the card had
changed** since the 100 MHz boot. The kernel and command line are identical (6.6.123 #1, initmem 20408K), but:
- an init step logs `credit-entropy: kernel RNG seeded` right after `/sbin/init`, so the ~260 s entropy wait is gone;
- `sshd` is no longer started.

Only the stage 1 -> OpenSBI and OpenSBI -> init phases are directly comparable with the earlier boots. See the 150 MHz column below.

## Boot time by phase (seconds)

| Phase | 10.16 MHz | 46.43 MHz | 72.22 MHz | 100 MHz | 150 MHz* | Speedup @100 |
|---|---|---|---|---|---|---|
| SD copy of 41 MB (stage 1 -> OpenSBI) | 252.8 | 71.1 | 46.1 | 47.1 | **32.0** | 5.4x |
| Kernel boot (OpenSBI -> `/sbin/init`) | 188.3 | 50.6 | 37.0 | 30.5 | **26.1** | 6.2x |
| init -> `crng init done` (udev, entropy wait) | 298.3 | 266.8 | 262.8 | 261.3 | 1.0* | 1.1x |
| `crng` -> runlevel 5 | 412.5 | 107.1 | 77.1 | 62.1 | 52.5* | 6.6x |
| runlevel 5 -> login | 158.2 | 40.1 | 28.5 | 23.0 | 6.1* | 6.9x |
| **Total, stage 1 -> login** | **1310.1** | **535.7** | **451.5** | **424.0** | **117.7*** | **3.1x** |

The 150 MHz column marked * ran a different user-space image (no entropy wait, no sshd), so it is not comparable.
- **SD copy:** 1.47x faster than 100 MHz, because stage 1's bulk SPI is /8 = 18.75 MHz vs 12.5 MHz.
- **Kernel boot:** 1.17x faster for a 1.5x clock, because the DDR4 runs on its own clock and memory latency grows in core cycles.
- **`crng` -> runlevel 5:** 1.18x faster, if that part of the image is unchanged.

Absolute milestones (seconds from console capture start):

| Milestone | 10.16 | 46.43 | 72.22 | 100 |
|---|---|---|---|---|
| Stage 1 banner | 24.5 | 24.5 | 25.0 | 22.5 |
| OpenSBI | 277.3 | 95.6 | 71.1 | 69.6 |
| `Run /sbin/init` | 465.6 | 146.2 | 108.1 | 100.1 |
| `crng init done` | 763.9 | 413.0 | 370.9 | 361.4 |
| `INIT: Entering runlevel: 5` | 1176.4 | 520.1 | 448.0 | 423.5 |
| `my-soc login:` | 1334.6 | 560.2 | 476.5 | 446.5 |

### Why login is 3x faster, not 10x
- **Entropy wait (init -> crng), about 260 s at every clock.** udev blocks until the kernel's random pool
  initialises. That wait barely changes with the core clock (1.1x). It is now 62% of the 100 MHz boot.
- **SD copy capped by the SPI clock.** Stage 1 uses SPI /4 at 46 and 72 MHz (11.6 and 18.1 MHz SCK). At
  100 MHz it uses /8 (12.5 MHz), because /4 would be 25 MHz, the card's limit. So the copy is no faster at
  100 MHz than at 72 MHz.
- **CPU-bound phases scale 6-7x for a 9.8x clock.** The DDR4 interface keeps its own clock, so memory latency
  in core cycles grows with frequency.

### Same image, different designs (fast-boot image `Image-console-fast.bin`, md5 ff9beb04)
The fast-boot initramfs credits entropy at init and drops sshd. Times in seconds, measured from the stage 1 banner.

| Build | Clock | SD copy | Kernel boot | init -> login | Total |
|---|---|---|---|---|---|
| this tree: rounds 1-8, `out_axku5_m150_rt_r8p` | 150 MHz | **32.0** | 26.1 | 59.6 | 117.7 |
| other session: + LSUDQ / CQ / AXI bursts / fetch (`Concordia-2-axku5-m100f`) | 100 MHz | 39.1 | 20.0 | 35.0 | 94.1 |
| other session: + branch predictor (`Concordia-2-axku5-bp`) | 100 MHz | 37.1 | 19.5 | 32.5 | 89.1 |

- At 150 MHz this tree wins only the SD copy, which is SPI-clock-bound.
- The other session's 100 MHz builds are faster in the kernel and user space: about 1.3x and 1.7x.
- Their AXI burst refill, load/cache queues and branch predictor are worth more than a 1.5x clock on a design that is DDR-latency-bound.
- The way to combine both is to port these timing flags onto that branch, or those features onto this one.

## fmax progression (signoff WNS measured at a failing target)

| Build | Adds | Target | WNS | fmax |
|---|---|---|---|---|
| cut3 | `ICACHE_PADR_Q`, `HPTW_WALKPC_Q`, `TRAP_DMMU_CUT` | 50 MHz | -1.072 | 47.5 MHz |
| cut3 | (same) | 81.25 MHz | -6.656 | 52.7 MHz |
| cut4b | `INTB_SFENCE_Q`, `DCACHE_PADR_Q`, `DMMU_VA_REG`, `IF2_HOLD_ONLY`, `SPAN_VA_CMP`, `RST_BYP_EXE` | 81.25 MHz | -1.241 | 73.8 MHz |
| cut5 | `DFAULT_Q`, `CSR_ILL_NOSTALL` | 100 MHz | -1.078 | 90.3 MHz |
| cut6 | `PRECHK_HOLD_Q`, `DSTALL_NO_DTLB`, `ROB_ALLOC_FREE` | 100 MHz | -0.451 | 95.7 MHz |
| **cut7** | `HPTW_OWN_Q` | 100 MHz | **+0.151** | **>= 100 MHz** (met) |
| cut7 | (same) | 152.9 MHz | -1.640 | 122.4 MHz |
| cut8 | `PC_CORR_BIT1`, `WDATA_SRC_LIVE`, `RST_BYP_NOCLR`, `IRQ_PEND_3WAY`, `ROB_CLR_CTRL`, `PRECHK_1CLEAN` | 152.9 MHz | -0.622 | 139.7 MHz |
| cut8 + `ROM_SD_DIV512` (m150_d8) | (same) | 152.9 MHz | -0.520 | 141.7 MHz |
| cut8, Explore placement (m150_e8) | (same) | 152.9 MHz | -0.519 | 141.7 MHz |
| cut8 + round 8, Explore (m150_r8e) | `DTLB_VA_CORE`, `SELHPTW_Q`, `DBG_CSR_ILL_PIPE`, `BARE_PMP_EXE` | 152.9 MHz | -0.332 | 145.6 MHz |

**150.000 MHz deploy bitstream (`out_axku5_m150_rt_r8p`, 2026-10-14).**
- **How it was made:** m150_r8p = cut8 + round 8, `ExtraPostPlacementOpt` placement, placed and routed at 152.94 MHz,
  where it routed at WNS -0.118, i.e. 6.656 ns achieved. The routed DCP was then retargeted with
  `scripts/retarget_clk.tcl ... 6.0 8.0`: `CLKFBOUT_MULT_F` 6.5 -> 6.0 and `CLKOUT0_DIVIDE_F` 8.5 -> 8.0. That gives VCO
  1200 MHz and a core of exactly 150.000 MHz (6.667 ns). Placement and routing are unchanged.
- **Signoff:**
  - setup WNS +0.009, 0 failing endpoints;
  - true hold WHS +0.010 with the 0.30 ns guard removed (0 hold violations);
  - fully routed (108,664 nets, 0 routing errors);
  - inter-clock core_clk -> ui_clk +3.815;
  - 0 combinational loops;
  - DRC: the same 38 warnings, 0 errors.
- **SD images:**
  - `stage1/stage1-150m.bin`: UART_DIV 163, SD init /512 = 293 kHz, bulk /8 = 18.75 MHz;
  - `linux/fw_jump-150m.bin`;
  - `linux/my-soc-150m.dtb`: timebase 50,000,000, clock-frequency 150,000,000.
- **Round 8** (`DTLB_VA_CORE`, `SELHPTW_Q`, `DBG_CSR_ILL_PIPE`, `BARE_PMP_EXE`) is regression-verified but not yet run on silicon.

**144.44 MHz deploy bitstream (`out_axku5_m144_rt`).**
- **How it was made:** m150_r8e (cut8 + round 8, Explore placement) retargeted to `CLKOUT0_DIVIDE_F` 9.0 (13/18). Placement and routing are unchanged.
- **Signoff:** WNS +0.053, 0 failing setup endpoints. Inter-clock core_clk -> ui_clk is +3.835. WHS -0.245 is against the 0.30 ns hold guard. 0 combinational loops. DRC has the same 38 warnings and 0 errors.
- **Verification of round 8:** regression-verified (act 310/312, rvtests 109, dv 13/13, trapsafe 10/10, 0 new SVA hits). Not yet run on silicon.
- **SD images:** `stage1-144m.bin` (`fb5d7f8c`), `fw_jump-144m.bin` (`45a2852d`), `my-soc-144m.dtb` (`a742621a`, timebase 48,148,148).

**136.84 MHz deploy bitstream (`out_axku5_m137_rt`).** This is the routed m150_d8 checkpoint with the core MMCM
`CLKOUT0_DIVIDE_F` changed from 8.5 to 9.5 and `core_clk` redefined (13/19). Placement and routing are
unchanged. Signoff: WNS +0.248, 0 failing setup endpoints. Inter-clock core_clk -> ui_clk is +4.015. WHS -0.232
is against the injected 0.30 ns hold guard, the same as m150_d8. 0 combinational loops; DRC has the same 38
warnings and 0 errors.

Every build placed directly at a looser target came out worse: 144.4 MHz -0.686, 136.8 MHz -0.344,
130 MHz -0.941 (115.8 MHz). That is why the deploy bitstream is a retarget of the 152.9 MHz run. Round 7
(`ROB_XRET_UNBLK`, `DMMU_TP_SPLIT`) is regression-clean and cycle-identical, but its first build regressed to
-1.782 (synthesis retiming folded a new flop into the D-TLB/PMP cone). See docs/FMAX150_PLAN.md.

fmax = 1 / (target period + abs(WNS)). It is valid only for builds that failed their target. A met
constraint is a lower bound. Every round removed a live D-MMU/TLB verdict from a combinational path into the
trap, stall or ROB logic. The critical path went from 56-63 to 23-25 logic levels, with 0 combinational
loops (5 before cut3).

**Cycle cost.**
- `DFAULT_Q`: +1 cycle per faulting paged load/store.
- `CSR_ILL_NOSTALL`: illegal-CSR traps fire earlier (slightly fewer cycles).
- `INTB_SFENCE_Q` / `TRAP_DMMU_CUT`: an interrupt can be taken up to 1 cycle later.
- All other flags: cycle-identical in simulation.

## Reproduce a boot

The SD image set must match the bitstream's clock:
- `stage1/stage1-<f>m.bin` (`make CORE_HZ=<Hz>`)
- `linux/fw_jump-<f>m.bin`
- `linux/my-soc-<f>m.dtb`

Sets exist for 46, 72, 81, 100, 130, 137, 144 and 153 MHz. The kernel slot is clock-independent. The boot ROM initialises the SD card at /256 (`rom.mem`, up to 102 MHz). Builds with
`ROM_SD_DIV512` use /512 (`rom_512.mem`, up to 204 MHz); the 136.84 MHz bitstream is one of these.

To boot 136.84 MHz, use `stage1/stage1-137m.bin`, `linux/fw_jump-137m.bin`, `linux/my-soc-137m.dtb` and
`src/out_axku5_m137_rt/soc_top_synth_wrapper_y2.bit` in the commands below.

```bash
cd /home/ali/yocto_ACT/Concordia-2-axku5-cut3            # card in the PC reader
sudo tools/write_slot.sh stage1  stage1/stage1-100m.bin
sudo tools/write_slot.sh opensbi linux/fw_jump-100m.bin
sudo tools/write_slot.sh dtb     linux/my-soc-100m.dtb
cd /home/ali/yocto_ACT/Concordia-2-axku5                 # card back in the board
WAIT_LOGIN=1 scripts/boot_sd.sh /home/ali/yocto_ACT/Concordia-2-axku5-cut3/src/out_axku5_m100_c7/soc_top_synth_wrapper_y2.bit
```
