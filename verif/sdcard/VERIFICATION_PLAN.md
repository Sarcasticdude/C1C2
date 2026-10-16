# SD Card Controller – Verification Plan

**Design under test:** `sdcard_wrap` (src/soc/sdcard/sdcard_wrap.sv), AXI slave 8 at 0x20003000–0x20003FFF.
**Method:** simulation (Verilator).

## Folder

| Folder | Contents |
|---|---|
| `tb/` | Standalone testbench: the wrapper + an SD card model, driven over AXI. An AXI rule checker watches every transaction |
| `model/` | SD card models. `sd_emulator.v`: LiteSDCard's emulator (every block holds the words 0, 1, 2 … 127). `sd_card_native_model.sv`: the same card serving a real disk image, with fault injection, used for the boot tests |
| `soc/` | Programs run on the full SoC by the CPU (regression suite `sdcard`). In simulation the SoC has the card model on the controller's pins |

## How to run

| What | Command |
|---|---|
| Standalone tests | `verif/sdcard/tb/run.sh` → one `RESULT <id> PASS/FAIL` line per test, ends with `TB PASS errors=0` |
| SoC tests | `scripts/regress.py <defines incl. DMA_EN=1 SDCARD_EN=1> --suites sdcard` |
| Card model tests | `verif/sdcard/tb/run_card_model.sh <sim_disk.hex>` |
| Boot tests (native 4-bit) | `scripts/regress.py <defines incl. DMA_EN=1 SDCARD_EN=1 SDCARD_NATIVE=1> --suites sdboot` |

## Status

**Pass** = run and passed · **Running** = in progress · **Not started** = still to be written

### Standalone tests (`tb/`)

| ID | Test | What it checks | Status |
|---|---|---|---|
| T01 | Core registers | A core register can be read and written through the bridge | Pass |
| T02 | RX register reset | RX_LEVEL, RX_THRESH, IRQ_EN and STATUS have their reset values | Pass |
| T03 | Underflow | A read of an empty FIFO returns SLVERR and sets UNDERFLOW; writing 1 clears it | Pass |
| T04 | Read burst rejected | A burst read of RX_DATA returns SLVERR on every beat and removes nothing | Pass |
| T05 | Card bring-up | The card is initialised and switched to 4-bit mode | Pass |
| T06 | Single block read | One 512-byte block fills the FIFO; level, status bit and interrupt are correct | Pass |
| T07 | Every master reads | Reads of RX_DATA from all four masters (16 each) each take the next 8 bytes, in order | Pass |
| T08 | Byte order and empty | The card's bytes come out in order (first byte in bits 7:0); afterwards the FIFO is empty and `irq` is off | Pass |
| T09 | FIFO full | 3 blocks into the 1 KB FIFO: the card pauses at 1024 bytes and resumes with no data lost | Pass |
| T10 | Flush | RX_FLUSH empties the FIFO; the next block reads correctly | Pass |
| P01 | Read and write together | A read and a write arrive in the same cycle (all four register-path combinations) | Pass |
| P02 | Back-to-back | 16 reads and 8 writes with no idle cycle between them | Pass |
| P03 | Slow master | The master holds off accepting responses for up to 12 cycles; data stays stable | Pass |
| P04 | Write burst rejected | A burst write returns SLVERR and writes nothing (RX registers and core registers) | Pass |
| P05 | AXI rules checker | No rule broken in the whole run (58,305 handshakes checked) | Pass |
| P06 | Store sizes | Byte and halfword stores change only their bytes; an 8-byte store returns SLVERR and writes nothing | Pass |
| P07 | Read-only and unused | Writes to RX_DATA / RX_LEVEL are ignored; unused offsets 0xC30–0xFFF read 0 | Pass |
| P08 | Masters interleaved | Reads from randomly chosen masters while the card is sending; data stays in order | Pass |
| P09 | Partial word | Transfers of 12, 3 and 8 bytes: the last word is zero-padded, nothing extra is added | Pass |
| P10 | Flush while reading | RX_FLUSH while the card is sending; the rest arrives in order, the next block is correct | Pass |
| P11 | Other interrupts | Underflow and command/data-done interrupts raise and clear `irq` | Pass |
| P12 | Card errors | A CRC error, a data timeout and a command timeout are each reported; the card works afterwards | Pass |
| P13 | 1-bit mode | A block read with a 1-bit data bus | Pass |
| P14 | Fastest SD clock | A block read at the highest SD clock (divider 2) | Pass |
| P15 | Reset | Reset during a card transfer and an open read: everything returns to reset values and works again | Pass |
| P17 | Random traffic | 2000 random register, burst, store-size, underflow and same-cycle operations against a model | Pass |

### SoC tests (`soc/` and existing suites)

| ID | Test | What it checks | Status |
|---|---|---|---|
| S01 | `s1_regs` | The CPU reads and writes the core and RX registers (19 checks) | Pass |
| S02 | `s2_dma_rx` | The real DMA reading an empty RX_DATA stops with a bus error and sets UNDERFLOW; writing 1 clears it | Pass |
| S03 / P16 | `s3_card_dma` | Card to DRAM in the full SoC: the DMA copies 4 blocks from RX_DATA to DRAM, then the CPU reads a 5th block itself with 64-bit loads; every byte is checked | Pass |
| S04 | DMA suite | The existing DMA test still passes with the SD controller added | Pass |
| S05 | SD boot (SPI) | Booting from the SD card over SPI2 still works with the SD controller added | Pass |
| S06 | LSU and trap suites | The existing `lsuq` and `trapsafe` suites still pass | Pass |

### Card model tests (`tb/run_card_model.sh`)

The boot tests rely on the disk-image card model, so it is tested first.

| ID | Test | What it checks | Status |
|---|---|---|---|
| M01 | Read | Bring-up at 390 kHz, 4-bit, LBA 0, 1 and 64 match the disk image byte for byte | Pass |
| M02 | ACMD41 busy | The card stays busy for 5 ACMD41s; the loop runs 6 times | Pass |
| M03 | CRC fault | A flipped bit in LBA 1 is reported as a CRC error; a re-read is clean | Pass |
| M04 | Late power-up | The card ignores commands for 3 ms; CMD8 is retried until it answers | Pass |
| M05 | Voltage inquiry | ACMD41 with an empty voltage window never powers the card up | Pass |
| M06 | Identification clock | Bring-up faster than 400 kHz stops the simulation | Pass |

### Boot loader tests (native 4-bit, `sdboot` suite with `SDCARD_NATIVE`)

Each test boots stage 0 (boot ROM) → stage 1 → OpenSBI marker from the disk image, then checks
the hand-off **and** that the three copied artifacts (OpenSBI, kernel, DTB) match the image byte for byte.

| ID | Test | What it checks | Status |
|---|---|---|---|
| B01 | `sd_boot_native_cpu` | Full boot, stage 1 copies with the CPU, card in high speed (50 MHz) | Pass |
| B02 | `sd_boot_native_dma` | Same, stage 1 copies with the DMA | Pass |
| B03 | `sd_boot_native_cpu_25mhz` | CPU copies, card left at 25 MHz | Pass |
| B04 | `sd_boot_native_dma_25mhz` | DMA copies, card left at 25 MHz | Pass |
| B05 | `sd_boot_native_crc_stage0` | A CRC error during stage 0's read: stage 0 reads stage 1 again and boots | Pass |
| B06 | `sd_boot_native_crc_stage1_dma` | A CRC error in a DMA copy: stage 1 reads the block again and boots | Pass |
| B07 | `sd_boot_native_acmd41_busy` | The card stays busy for 5 ACMD41s | Pass |
| B08 | `sd_boot_native_late_powerup` | The card powers up 2 ms late: stage 0 retries until it answers | Pass |
| B09 | `sd_boot_native_real_rom` | The real boot ROM image and stage 1's real clock dividers, with the model enforcing ≤ 400 kHz during identification (it caught a wrong stage 1 divider during this work). The simulated core runs slower than 100 MHz, so the identification clock in this run is lower than on the board; at 100 MHz the divider gives 390 kHz. B01–B08 use a simulation-only ROM with a faster identification clock to keep run times short | Pass |

### Can the tests catch bugs?

Two bugs were planted in a copy of the wrapper and the standalone tests were run against it:

| Planted bug | Tests that failed |
|---|---|
| Byte strobes ignored on RX register writes | P06, P17 |
| RLAST set on every beat of a burst | T04, P05, P17 |

## Design fixes made during this work

| Found while writing | Problem | Fix |
|---|---|---|
| P06 | A byte or halfword store to an RX register overwrote the whole register | Byte strobes are honoured |
| P06 | An 8-byte store to an RX register silently wrote only the low half | Returns SLVERR and writes nothing (same rule as the register bridge) |
