> **Branch `nv-eth`:** Concordia-2 on the Digilent Nexys Video with a gigabit Ethernet NIC (line rate full duplex on silicon). See [NEXYS_VIDEO_ETH.md](NEXYS_VIDEO_ETH.md).

# Concordia-2 on the Alinx AXKU5 — 150 MHz

A 64-bit RISC-V core (RV64IMAC, Sv39) that boots Linux from an SD card on the Alinx AXKU5 FPGA board,
running at **150 MHz**.

| | |
|---|---|
| Bitstream | `bitstream/concordia2_axku5_m150_m2c_58132b50.bit` |
| Core clock | 150.000 MHz |
| SD card | native 4-bit mode, with the DMA copying the boot images into DRAM |
| Linux | 6.6, booting from the SD card to a root shell |

## 1. Program the SD card

Do this with the micro-SD card in your PC's card reader, not in the board. Run the commands from the
top of this repository.

**Card already set up for Concordia-2.** This rewrites the four boot images: stage 1, OpenSBI, the device
tree and the kernel.

```bash
sudo bash scripts/card_150m_sdnative.sh
```

- The script finds the card by itself.
- It refuses any disk that is not a removable card.
- It checks every write by reading it back.
- It ends with `CARD READY for 150 MHz`.

**New or blank card.** This partitions the card first, so **it erases everything on the card**.

```bash
lsblk -d -o NAME,SIZE,RM          # the card is the small disk with RM=1, e.g. sdb
sudo STAGE1_BIN=stage1/stage1-150m-sdnative.bin OPENSBI=linux/fw_jump-150m.bin \
     KERNEL=linux/Image-console-fast.bin DTB=linux/my-soc-150m.dtb \
     scripts/prepare_sd_card.sh /dev/sdb    # use the name lsblk showed
```

## Peripheral bus (from branch `linux_boot_apb`, merged into this line)

Every register-mapped peripheral now sits behind **one** crossbar port and an APB bus:

```
xbar idx0 -> axi_apb_bridge -> apb_decoder -+- UART1 0x20000000   +- SPI2 0x20000280 (+burst window)
                                            +- UART2 0x20000080   +- I2C  0x20000300
                                            +- GPIO  0x20000100   +- PTC  0x20000400
                                            +- SPI-flash 0x20000200  +- PLIC 0x21000000
xbar idx1 DRAM (MIG)   idx2 boot ROM   idx3 CLINT (own 64-bit port)
xbar idx4 DMA registers   idx5 SD card   idx6 NIC (ETH_NV)   last: mailbox (C1C2)
```

It replaced `axim2wbsp` + `wb_intercon` + the STB-hold/swizzle glue and the per-device
`uart_axi` / `spi2_axi` / PLIC `wb_axi_slave` shims (crossbar 7 -> 4 slaves). The address
map is unchanged, so no software changes; an access to a hole in the APB windows now
faults instead of hanging. RTL in `src/soc/apb/`; plan, results and area in
[`docs/APB_PERIPHERAL_MIGRATION_PLAN.md`](docs/APB_PERIPHERAL_MIGRATION_PLAN.md).

## What this branch fixes

The script asks you to type the device name again before it erases anything.

## 2. Boot the core

1. Put the card in the board's micro-SD slot.
2. Connect both USB cables (JTAG and UART) to the PC.
3. Power the board on, then run the command below. It needs Vivado 2018.2, at the path set in the Makefile
   (`/opt/Xilinx/2018.2`), to program the FPGA.

```bash
make boot BIT=bitstream/concordia2_axku5_m150_m2c_58132b50.bit
```

This does three things:
- programs the FPGA;
- records the console to a new `sdboot_axku5_<date>/` folder;
- follows the boot until `login:`, about 70 s.

A good boot prints these, in order:

```
=== Concordia-2 stage 1 ===
sd: native 4-bit, high speed, divider 004
stage1: jumping to OpenSBI
OpenSBI v1.4
Linux version 6.6.123 ...
my-soc login:
```

**Get a shell.**
- `make login BIT=...` does the same as `make boot` and also logs in as `root`. There is no password.
- To type commands yourself, stop the recording with `make release`, then open the console:

```bash
make release
screen /dev/serial/by-id/usb-Silicon_Labs_CP2102N_* 57600
```

Exit `screen` with `Ctrl-a` then `k`, then answer `y`.

If the card was last booted with an SPI-mode bitstream, power-cycle the board first.

## 3. Speed-up

Measured on the board with the same benchmark binaries every time (bare-metal, `-O2`). Boot time is
measured from the stage 1 banner to `login:`.

| Build | Board, clock | CoreMark/s | CoreMark CPI | DMIPS | Embench (× M4 @16 MHz) | Boot to `login:` |
|---|---|---:|---:|---:|---:|---:|
| Original core | Nexys A7, 10.16 MHz | 6.8 | 4.18 | 3.4 | — | JTAG load, ~30 min |
| `3b43a54c`: branch predictor, DMA, native SD | AXKU5, 100 MHz | 130.7 | 2.13 | 75.9 | 4.07 | 54.1 s |
| `e97e02a8`: + 150 MHz timing work | AXKU5, 150 MHz | 190.6 | 2.19 | 109.6 | 5.83 | — |
| **`58132b50`: + EXE->ID forward, faster load hits, 2-cycle D-MMU** | **AXKU5, 150 MHz** | **226.0** | **1.85** | **124.1** | **6.50** | **41.6 s** |

How this build compares:

| | vs `e97e02a8` (150 MHz) | vs `3b43a54c` (100 MHz) | vs the original core |
|---|---:|---:|---:|
| CoreMark | 1.19× | 1.73× | 33× |
| Dhrystone | 1.13× | 1.64× | 36× |
| Embench | 1.12× | 1.60× | — |

CPI is clock cycles per instruction, so lower is better. This build needs 16% fewer cycles than
`e97e02a8` for the same CoreMark work:
- the EXE->ID forward removes false multiply-hazard stalls;
- an L1 cache hit now takes 5 cycles instead of 7.

## More detail

- [bitstream/README.md](bitstream/README.md): how each bitstream was built, its timing and its
  verification.
- [docs/FLAG_EMBED_2026-10-19.md](docs/FLAG_EMBED_2026-10-19.md): the design has no compile-time
  flags; how they were built in and checked.
- [docs/REGRESSION.md](docs/REGRESSION.md): running the regression (`scripts/regress_full.sh`), what
  it uses and the expected result.
- [docs/README_DETAILED.md](docs/README_DETAILED.md): the full previous README (SD controller, builds,
  regression, `make` targets).
