# Concordia-2 — detailed notes (the README of `sdcard-150mhz-flagless`, kept for reference)

`dma-integration` plus an **SD card controller in native 4-bit mode**. The controller is LiteSDCard, an
AXI slave at `0x2000_3000`. The boot loaders use it to read the card at up to 50 MHz, and the DMA
copies the data into DRAM. The SD copy at boot drops from **33 s to about 2 s**.

- Block diagram: [docs/SD_CARD.md](SD_CARD.md)
- Tests and status: [verif/sdcard/VERIFICATION_PLAN.md](../verif/sdcard/VERIFICATION_PLAN.md)

This branch is `sdcard-axi-slave-150mhz` (`sdcard-axi-slave` with `axku5-150m` merged in: the same SoC,
with branch predictor, DMA and native SD, closed at **150.000 MHz**) with **every design flag built into
the RTL**.
- No define is needed to simulate or synthesise the 150 MHz design. Synthesis passes only the 5 board
  defines; simulation passes only its testbench switches and `C2_SAIL_COUNTER_COMPAT`.
- The design is unchanged: each flag was embedded in its own commit and checked by preprocessor
  equivalence. Record: [docs/FLAG_EMBED_2026-10-19.md](FLAG_EMBED_2026-10-19.md).
- Everything below the 150 MHz section is the 100 MHz `sdcard-axi-slave` README. Its build and
  regression commands describe that branch: here the 100 MHz wraps and the SPI-SD or no-DMA variants no
  longer build what their names say.

## 150 MHz

| Bitstream | SD | Timing at 150.000 MHz | Write the card (card in the PC) |
|---|---|---|---|
| **`bitstream/concordia2_axku5_m150_m2c_58132b50.bit`** (branch `flagless-m2c`: + 2-cycle D-MMU, PMP_PREDECODE, load-hit fixes, **150.000 MHz**) | native 4-bit | at 150.000 MHz: WNS +0.129 ns, true hold +0.011 ns | `sudo bash scripts/card_150m_sdnative.sh` |
| **`bitstream/concordia2_axku5_m145_flagless_adc21594.bit`** (this branch: flag-free RTL + EXE->ID forward, **145.000 MHz**) | native 4-bit | at 145.000 MHz: WNS +0.035 ns, true hold +0.010 ns | `sudo bash scripts/card_145m_flagless.sh` |
| **`bitstream/concordia2_axku5_m150_sdnative_e97e02a8.bit`** | native 4-bit | WNS +0.036 ns, true hold +0.011 ns | `sudo bash scripts/card_150m_sdnative.sh` |
| `bitstream/concordia2_axku5_m150_dma_ab853263.bit` | SPI | WNS +0.126 ns, true hold +0.010 ns | `sudo bash scripts/card_150m_dma.sh` |

- **Neither has been booted on silicon yet.**
- At 150 MHz the native SD card clock is 37.5 MHz in high speed (150/4), not 50 MHz, so the SD copy
  will take longer than the 2.0 s measured at 100 MHz.
- True hold is the reported hold plus the 0.30 ns guard the flow adds. The worst path is inside the
  DDR4 IP.
- Provenance, timing and verification for each bitstream: [bitstream/README.md](../bitstream/README.md).
  Every timing round: [docs/FMAX150_COMBINED_PLAN.md](FMAX150_COMBINED_PLAN.md).

**Boot with `make`.** The Makefile takes the newest `.bit` by file time, so name the bitstream. Both
150 MHz bitstreams have a settings file next to them (`bitstream/*.info`) because they have no build
log.

```bash
B=bitstream/concordia2_axku5_m150_sdnative_e97e02a8.bit
make info      BIT=$B          # native 4-bit, DMA 1, 150000000 Hz
make stage1    BIT=$B          # -> stage1/stage1-for-e97e02a8.bin, identical to stage1/stage1-150m-sdnative.bin (69bfb1d5)
make card-cmds BIT=$B          # card in the PC: prints the write commands (or run scripts/card_150m_sdnative.sh)
make boot      BIT=$B          # card in the board
```

**Build.** The design is placed and routed at 152.94 MHz (CDIV 8.5) and post-route optimised. Then the
core MMCM on the routed checkpoint is set to 6.0/8.0, which gives 150.000 MHz. This needs WNS of
−0.129 ns or better at 152.94 MHz.

```bash
WRAP=wrap_axku5_m150_d11e.tcl scripts/build_axku5.sh   # -> src/out_axku5_m150_d11e/ (WNS -0.147 at 152.94 MHz)
vivado -mode batch -source scripts/postroute_opt.tcl -tclargs \
    src/out_axku5_m150_d11e/soc_top_synth_wrapper_routed_y2.dcp src/out_axku5_m150_d11e_po    # -> po_routed.dcp (-0.091)
vivado -mode batch -source scripts/signoff150.tcl -tclargs \
    src/out_axku5_m150_d11e_po/po_routed.dcp src/out_axku5_m150_d11e_150m                     # -> bitstream at 150.000 MHz
```

`ab853263` (SPI SD) was built the same way from `wrap_axku5_m150_d8e.tcl` on `sdcard-axi-slave-150mhz`,
without the post-route pass. On this branch that wrap would build the native-SD design, because SD
and DMA can no longer be turned off. Placement varies by about ±0.3 ns from run to
run, so a rebuild may need a post-route pass, or more than one.

**Boot ROM.** The tracked `src/soc/core/rom_native.mem` is the 150 MHz image (558b4b6b, from
`scripts/build_rom.sh -DDIV_ID=380 -DDIV_RUN=6`). To run this design at 100 MHz, run `scripts/build_rom.sh` with no
arguments first. That rebuilds the 100 MHz image (40527ad9).

**Regression.** The design needs no defines. `src/m150_sdnative_defines.txt` (and `regress.py`'s
default) now holds only `C2_SAIL_COUNTER_COMPAT`, which makes the counters match Sail for ACT and
riscv-dv.

```bash
scripts/regress.py -j 8 --out /home/ali/yocto_ACT/regress_scratch/m150
```

The result was act 310/312, rvtests 109 (+5 N/A), dv 13/13, dtest2 9 PASS, lsuq 18/18, trapsafe
10/10, dma 1/1, sdcard 3/3, sdboot 9/9, bootrom and dhrystone. The only assertion hits were the
baseline ones.

Cycle cost compared with the 100 MHz core:

| Flag | Cost |
|---|---|
| `BP_PREDECODE_Q` | +1.76% |
| `DIV_PIPE` | +1 cycle per DIV/REM: +0.017% overall, +2.9% on the worst divide test |
| `ITLB_Q` | +0.009% |
| `DC_SETTLED_FSM` | fences only |
| Every other timing flag | none |

`IRQ_DEST_FIX` is a bug fix. Without it, an M-mode interrupt could be taken in S-mode when an S-mode
interrupt was pending at the same time. Test: `tests/directed/dtest2/irq_dest.S`.

## Boot time

Alinx AXKU5, 100 MHz core, fast-boot kernel. Seconds from the stage 1 banner, measured on the board.

| | Predictor, CPU copy | Predictor + DMA | **This branch** |
|---|---:|---:|---:|
| Bitstream | `d73da0ff` | `882d5bdb` | **`3b43a54c`** |
| SD card link | SPI | SPI | **native 4-bit, 50 MHz** |
| SD copy (41 MB) | 37.1 | 33.1 | **2.0** |
| Linux → `/sbin/init` | 19.5 | 19.5 | 19.6 |
| `/sbin/init` → `login:` | 32.5 | 33.0 | 32.5 |
| **Stage 1 → `login:`** | 89.1 | 85.6 | **54.1** |

The console timestamps are accurate to about 0.5 s. The copy is limited by the card (about 25 MB/s at
50 MHz), not by the DMA, which can drain about 43 MB/s.

## Builds

| Build | Wrap script | SD | Timing at 100 MHz |
|---|---|---|---|
| SD controller, card on SPI | `wrap_axku5_m100_bp_dma_sdcard.tcl` | SPI (boot unchanged) | not built |
| **Native SD (the one to use)** | `wrap_axku5_m100_bp_dma_sdcard_native.tcl` | native 4-bit | WNS +0.017 ns |

```bash
WRAP=wrap_axku5_m100_bp_dma_sdcard_native.tcl scripts/build_axku5.sh   # -> src/out_axku5_m100_bp_dma_sdcard_native/
scripts/build_rom.sh                                                    # boot ROM images, if rom_stage0*.S changed
```

For another core clock, rebuild the native boot ROM with its dividers, e.g. at 150 MHz:
`scripts/build_rom.sh -DDIV_ID=380 -DDIV_RUN=6`.

## Regression

The define set for this branch:

```bash
D=""; for d in LSU_QL_TRAPSAFE=1 LSULQ=1 LSULQ_SV39=1 LSUDQ=1 LSUDQ_CQ=1 AXI_BURST_DFILL=1 \
    AXI_BURST_DWB=1 AXI_BURST_IFILL=1 HPTW_WALKPC_Q=1 TRAP_DMMU_CUT=1 INTB_SFENCE_Q=1 DCACHE_PADR_Q=1 \
    DMMU_VA_REG=1 RST_BYP_EXE=1 DFAULT_Q=1 CSR_ILL_NOSTALL=1 PRECHK_HOLD_Q=1 DSTALL_NO_DTLB=1 \
    ROB_ALLOC_FREE=1 HPTW_OWN_Q=1 C2_SAIL_COUNTER_COMPAT BP_PLUMB=1 BP_JAL=1 BP_BHT=1 BP_RAS=1 \
    BP_BTB=1 DMA_EN=1 SDCARD_EN=1 SDCARD_NATIVE=1; do D="$D --define $d"; done
```

| What | Command | Time | Result |
|---|---|---|---|
| Everything | `scripts/regress.py -j 8 $D` | hours | |
| SD controller in the SoC | `scripts/regress.py $D --suites sdcard` | ~2 min | 3/3 |
| Native boot, 9 cases | `scripts/regress.py -j 8 $D --suites sdboot` | ~15 min (`sd_boot_native_real_rom` longer) | 9/9 |
| Unchanged SPI boot | same, without `SDCARD_NATIVE=1` | ~50 min | 2/2 |
| Controller alone | `verif/sdcard/tb/run.sh` | ~5 min | 26/26 |
| Card model | `verif/sdcard/tb/run_card_model.sh <sim_disk.hex>` | ~10 min | 6/6 |

- `--test <name>` runs a single test.
- `--out <dir>` sets the output directory. Use `/home/ali/yocto_ACT/regress_scratch/...`: the root disk is small.
- A test passes on its own checks, not just on finishing. The boot tests compare every copied byte
  against the disk image.

## Writing the SD card (card in the PC)

| Card location | Holds | Must match |
|---|---|---|
| LBA 64 | stage 1 | the bitstream (SD mode, DMA, core clock) |
| partition 1 +0 | OpenSBI `linux/fw_jump-<MHz>m.bin` | the core clock |
| partition 1 +1024 | kernel `linux/Image-console-fast.bin` | — |
| partition 1 +82944 | device tree `linux/my-soc-<MHz>m.dtb` | the core clock |

Run everything from the repository root.

**1. Build the stage 1 for the bitstream you will boot.** Use the newest bitstream, or add `BIT=...`:

```bash
make stage1                       # -> stage1/stage1-for-<bitstream md5>.bin
make card-cmds                    # prints the exact commands below for this bitstream
```

**2a. New or blank card.** This partitions the card and writes all four images. **It erases the card.**

```bash
lsblk -d -o NAME,SIZE,RM          # find the card: the small disk with RM=1
sudo STAGE1_BIN=stage1/stage1-for-<md5>.bin OPENSBI=linux/fw_jump-100m.bin \
     KERNEL=linux/Image-console-fast.bin DTB=linux/my-soc-100m.dtb \
     scripts/prepare_sd_card.sh /dev/<card>
```

It asks you to type the device name again before erasing anything.

**2b. Card already partitioned.** Rewrite only what changed. Stage 1 changes with every bitstream;
the other three only change when the core clock does.

```bash
sudo STAGE1_BIN=stage1/stage1-for-<md5>.bin tools/write_stage1.sh
sudo tools/write_slot.sh opensbi linux/fw_jump-100m.bin
sudo tools/write_slot.sh dtb     linux/my-soc-100m.dtb
sudo tools/write_slot.sh kernel  linux/Image-console-fast.bin
```

`tools/write_stage1.sh` and `tools/write_slot.sh` find the card themselves. All three scripts refuse
anything that is not a removable disk, and verify every write by reading it back. Each write must end
with `VERIFIED` (or `OK`); a `MISMATCH` means it did not reach the card, so run it again.

For another core clock, use that clock's `fw_jump-<MHz>m.bin` and `my-soc-<MHz>m.dtb`.
`make card-cmds` picks them from the bitstream's clock.

## Booting (card in the board)

| Command | Does |
|---|---|
| `make info` | Shows which bitstream it will use and its settings (SD mode, DMA, clock), console and cable |
| `make boot` | Programs the FPGA, records the console to `sdboot_axku5_<date>/`, and follows the boot to `login:` |
| `make login` | Same, then logs in as root |
| `make release` | Frees the console if an earlier capture still holds it |

The Makefile names no files: it takes the newest bitstream and reads its settings from the build
log. Override with `BIT=`, `SDCARD_NATIVE=`, `DMA_EN=` or `CORE_HZ=`.

- **Power-cycle the board when switching between an SPI and a native bitstream.** The card keeps its
  mode until it loses power.
- A good boot prints `sd: native 4-bit, high speed, divider 002`, three `... ok` lines, then
  `stage1: jumping to OpenSBI`.
- If stage 1 reports read errors, run it at 25 MHz: build it with `SD_HS=0` and rewrite stage 1.
