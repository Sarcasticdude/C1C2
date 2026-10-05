# Concordia-2 — SD-card boot plan and hardware mapping

**Status:** design plan, nothing implemented. Written 2026-09-29.
**Target:** Concordia-2 Y2 SoC on Digilent Nexys A7-100T.
**Goal:** replace the 35–40 minute JTAG image load with a boot that reads OpenSBI + kernel + DTB
off a microSD card.

---

## 1. Why

`BOOT_LINUX_RUNBOOK.md` documents today's flow: `chunked_load_board2.sh` pushes ~41 MB over
JTAG into DRAM, then resumes the core at `pc=0x80000000`. **Stage 3 alone is ~20 minutes**, and
the whole run is 35–40. Every RTL iteration that needs a Linux boot pays that cost.

The SoC already contains an SPI master that is wired, through the IO mux, to GPIO pins — and the
Nexys A7 has a microSD socket. The hardware gap is four package pins. The software gap is a real
bootloader.

---

## 2. Verdict

**Feasible, and most of the hardware already exists.** The work splits roughly:

| Area | Effort | Note |
|---|---|---|
| RTL | Small | ~5 edits, no new IP. SPI2 already instantiated and muxed. |
| Constraints | Trivial | 4 lines already present in `pin-assignment.xdc`, commented out. |
| Boot ROM | **Blocking** | Only 256 instructions backed; instruction-fetch only, no data path. |
| Software | Large | Two-stage loader must be written from scratch. |

The boot ROM is the real problem, not the SPI. See §5.

---

## 3. Current-state audit

### 3.1 What already exists

`simple_spi` (OpenCores, MC68HC11-style) is instantiated **twice** in
[soc_top.sv](../src/soc/soc_top.sv):

- `spi1` — SPI flash, Wishbone base `0x2000_0200`
- `spi2` — general purpose, Wishbone base `0x2000_0280` ← **this is the one to use**

`spi2` is instantiated at [soc_top.sv:1661](../src/soc/soc_top.sv#L1661) and its four pins are
routed through [io_mux.sv](../src/soc/io_mux.sv) onto GPIO bits 0–4.

`io_sel_reg` resets to `15'h7fff` ([gpio_top.sv:82](../src/soc/uncore/gpio/gpio_top.sv#L82)), so
**SPI2 is already muxed onto the GPIO pins out of reset** — no software mux step is required.

### 3.2 What is missing

1. Those GPIO bits never leave the chip. In
   [soc_top_synth_wrapper.sv:250](../soc_top_synth_wrapper.sv#L250) they are consumed by
   `LED`/`SW`, and `.en_gpio()` is left dangling at
   [:266](../soc_top_synth_wrapper.sv#L266).
2. No microSD pins are constrained (all 8 lines are commented out in
   [pin-assignment.xdc](../src/soc/pin-assignment.xdc)).
3. No SD/GPT/bootloader software exists anywhere in the tree.
4. The boot ROM holds 5 instructions and cannot hold a loader.

This is the recurring pattern in this SoC: correct logic that was never connected. The SPI RTL
works; it just has no path to a package pin.

---

## 4. Hardware mapping

### 4.1 SPI2 register map

`adr_i` is `wb_m2s_spi_adr[4:2]` ([soc_top.sv:1665](../src/soc/soc_top.sv#L1665)), so registers
are at a 4-byte stride from base `0x2000_0280`:

| Address | Reg | Bits |
|---|---|---|
| `0x2000_0280` | **SPCR** control | `[7]` SPIE, `[6]` SPE, `[4]` MSTR (forced to 1 by HW), `[3]` CPOL, `[2]` CPHA, `[1:0]` SPR |
| `0x2000_0284` | **SPSR** status | `[7]` SPIF, `[6]` WCOL, `[3]` WFFULL, `[2]` WFEMPTY, `[1]` RFFULL, `[0]` RFEMPTY |
| `0x2000_0288` | **SPDR** data | write → TX FIFO, read → RX FIFO |
| `0x2000_028C` | **SPER** extension | `[7:6]` ICNT, `[1:0]` SPRE |
| `0x2000_0290` | **SS** slave select | `ss_o = ~ss_r` — see below |

**Slave-select polarity is inverted relative to the Xilinx IP that CVA6 uses.**
[simple_spi.sv:139](../src/soc/uncore/spi/simple_spi.sv#L139) drives `assign ss_o = ~ss_r`, so:

- Write `0x01` to `0x2000_0290` → **assert** CS (drives `ss_o[0]` low)
- Write `0x00` → **deassert** CS

Anyone porting CVA6's `spi.c` verbatim will get this backwards — that driver writes
`0xFFFFFFFE` to assert.

**`SPSR[7]` (SPIF) and `SPSR[6]` (WCOL) are write-1-to-clear.**
[simple_spi.sv:194](../src/soc/uncore/spi/simple_spi.sv#L194) implements
`spif <= (tirq | spif) & ~(wr_spsr & dat_i[7])`, and `wcol` has the same shape at `:203`. A
loader that polls SPIF without writing `0x80` back to `0x2000_0284` sees the *second* byte
complete instantly and every byte after that is garbage. Poll `RFEMPTY` (`SPSR[0]`) instead, or
clear SPIF explicitly after every transfer.

**FIFOs are 4 entries deep** — `reg [dw:1] mem[0:3]` with 2-bit pointers in
[fifo4.v:73-75](../src/soc/uncore/spi/fifo4.v#L73), versus 256 in the Xilinx core. CVA6's
`sd_copy` batches 64 bytes per round trip; that is not possible here. Plan for 4-byte batches at
most.

### 4.2 Clock divider — derived, do not trust the RTL comments

`espr = {sper[1:0], spcr[1:0]}` ([simple_spi.sv:182](../src/soc/uncore/spi/simple_spi.sv#L182)).
`sck_o` toggles once per `ena` pulse, and `ena` fires every `clkcnt+1` core cycles, so

```
f_sck = core_clk / (2 * (clkcnt + 1))
```

The inline comments in the case block are **wrong** (they claim `4'b0010` → /16 when `clkcnt=3`
gives /8, and `4'b0100` → /8 when `clkcnt=0x1f` gives /64). Use this table, computed from the
`clkcnt` reload values:

Core clock is **10.15625 MHz** (ui_clk 81.25 MHz ÷ 8, see
[soc_top_synth_wrapper.sv:121-129](../soc_top_synth_wrapper.sv#L121)).

| `espr` | `clkcnt` | Divider | f_sck @ 10.156 MHz |
|---|---|---|---|
| `0000` | `0x000` | /2 | **5.078 MHz** ← bulk transfer |
| `0001` | `0x001` | /4 | 2.539 MHz |
| `0010` | `0x003` | /8 | 1.270 MHz |
| `0101` | `0x007` | /16 | 635 kHz |
| `0011` | `0x00f` | /32 | **317 kHz** ← SD init (spec requires ≤ 400 kHz) |
| `0100` | `0x01f` | /64 | 159 kHz |
| `0110` | `0x03f` | /128 | 79 kHz |
| `0111` | `0x07f` | /256 | 40 kHz |

So: init with `SPER=0x00`, `SPCR=0x43` (SPE, CPOL=0, CPHA=0, SPR=11 → /32); switch to
`SPCR=0x40` (SPR=00 → /2) after ACMD41 succeeds. SD SPI mode is SPI mode 0, so CPOL=CPHA=0.

`SPCR` reads back with bit 4 set regardless — the HW ORs in `8'h10`
([simple_spi.sv:129](../src/soc/uncore/spi/simple_spi.sv#L129)).

### 4.3 Pin mapping: SPI2 → GPIO → package → SD card

The SD card's own pads carry dual names in the SD spec; SPI mode reuses four of them.

| SPI2 signal | `io_mux` GPIO bit | `io_sel` gate | Nexys A7 pin | SD card pad | SD-spec alt name |
|---|---|---|---|---|---|
| `o_mosi` | `o_gpio[0]` | `io_sel[0]` | **C1** | `SD_CMD` | CMD / **DI** |
| `i_miso` | `i_gpio[1]` | (ungated) | **C2** | `SD_DAT[0]` | DAT0 / **DO** |
| `o_sclk` | `o_gpio[2]` | `io_sel[2]` | **B1** | `SD_SCK` | CLK |
| `o_cs_n[0]` | `o_gpio[3]` | `io_sel[3]` | **D2** | `SD_DAT[3]` | DAT3 / **CS** |
| `o_cs_n[1]` | `o_gpio[4]` | `io_sel[4]` | — | unused | second slave, leave unrouted |

Support pins on the Nexys A7 socket:

| Signal | Pin | Purpose |
|---|---|---|
| `SD_RESET` | **E2** | Level-shifter / power enable. **Polarity MUST be verified** — see §6.5 |
| `SD_CD` | **A1** | Card detect |
| `SD_DAT[1]` | E1 | Unused in SPI mode |
| `SD_DAT[2]` | F1 | Unused in SPI mode |

All eight lines are already present as commented-out constraints in
[pin-assignment.xdc](../src/soc/pin-assignment.xdc) under `##Micro SD Connector`.

`io_sel` lives at **GPIO base + 0x0C = `0x2000_010C`**
([gpio_top.sv:64-75](../src/soc/uncore/gpio/gpio_top.sv#L64)). It resets to `0x7FFF`, so nothing
needs writing — but note the byte-enable quirk if you ever do write it: `io_sel_reg[7:0]` is
gated by `wb_sel_i[1]`, not `[0]`
([gpio_top.sv:98](../src/soc/uncore/gpio/gpio_top.sv#L98)). A write with the "obvious" byte
enables silently does nothing.

### 4.4 Memory map relevant to the loader

| Region | Range | Bus | Note |
|---|---|---|---|
| Boot ROM | `0xFFFFF000`–`0xFFFFFFFF` | none (inst mux) | decoder claims 4 KB, **only 1 KB backed**; reset PC = `0xFFFFF000` |
| WB imem | `0x80000000`–`0x8001FFFF` | Wishbone | legacy 128 KB |
| WB dmem | `0x80020000`–`0x8003FFFF` | Wishbone | legacy 128 KB, **data-accessible** |
| DRAM (MIG DDR2) | `0x80000000`–`0x87FFFFFF` | AXI | 128 MB |
| UART1 | `0x2000_0000` | Wishbone | console, 57600 8N1 |
| GPIO | `0x2000_0100` | Wishbone | `io_sel` at `+0x0C` |
| SPI flash (spi1) | `0x2000_0200` | Wishbone | |
| **SPI2** | `0x2000_0280` | Wishbone | |
| CLINT | `0x2001_0000` | Wishbone | |
| PLIC | `0x2100_0000` | Wishbone | |

**The WB imem/dmem ranges overlap DRAM.** `axi_intercon.sv` routes `0x80000000`–`0x88000000` to
MIG while the Wishbone decoder also claims `0x80000000`–`0x8003FFFF`; the comment at
[axi_intercon.sv:272-277](../src/soc/AxiInterconnect/axi_intercon.sv#L272) notes the WB decoder
"doesn't know about `0x80040000`+". **Do not make the SD loader resolve this.** Stage all image
payload at `0x80200000` and above, where only AXI decodes.

Target layout, matching the current JTAG flow exactly:

| Artifact | Size | Load address |
|---|---|---|
| `fw_jump.bin` (OpenSBI v1.4) | 270,752 B | `0x80000000` |
| `Image-console.bin` (kernel + initramfs) | 40,789,664 B | `0x80200000` |
| `my-soc-custom.dtb` | 2,999 B | `0x87F00000` |

Handoff: `pc=0x80000000`, `a0=0`, `a1=0x87F00000`.

---

## 5. Blockers

> **2026-09-29 — BLOCKER 5.0: FOUND AND FIXED. Gate 1 now PASSES.** Gate 1 first FAILED: the
> boot ROM is unreachable by the fetch path, for **two independent reasons**:
>
> **A.** `config.vh:172` sets `BOOTROM_BASE = 0x00001000` — the stock CVW default, never
> retargeted to this SoC's `0xFFFFF000`. No PMA region covers the reset PC, so the fetch is
> rejected by the core's PMA checker before any bus access. `C2_IAF_WITNESS` names the term:
> `PMA=1 PMP=0 TLBMiss=0`. One-constant fix.
>
> **B.** `rv64imac_top.sv:274` has `// assign inst_if = inst;` commented out — the core reads
> `icache_rdata` instead, so `soc_top`'s ROM/decoder/mux feeds a dangling port. Fixing A alone
> just moves the fault to the AXI decode gap.
>
> **Both are now fixed** (`adrdecs.sv` bootromdec + the ROM moved to a real AXI slave at xbar
> port 2), and gate 1 passes with 0 traps and all markers correct. The boot ROM executes for the
> first time. Bootloader work is unblocked. Full analysis, the step-by-step confirmation and the
> design choices: [BOOTROM_GATE1_RESULT.md](BOOTROM_GATE1_RESULT.md).

### 5.1 The boot ROM holds 256 instructions, not 4 KB — ~~BLOCKING~~ FIXED 2026-09-29

[rom.sv](../src/soc/core/rom.sv) declares `logic [31:0] rom [0:255]` while `addr` is 12 bits and
the index is `addr >> 2` (0..1023). The decoder `&current_pc[31:12]` claims the full 4 KB, but
only `0xFFFFF000`–`0xFFFFF3FF` is backed by storage. Reads above that return X in sim and
whatever the synthesis tool inferred on silicon.

`rom.mem` currently contains **5 instructions**. ~~The ROM path has never executed a real program
on this board~~ — **corrected 2026-09-29:** the ROM path has never executed *anything*, because
the core does not read the ROM port at all (blocker 5.0). Today's flow JTAG-loads and resumes at
`0x80000000`, bypassing the reset vector entirely, which is why nobody noticed.

**Fixed 2026-09-29** in [rom.sv](../src/soc/core/rom.sv) (original at `rom.sv.bak_romdepth`):

- `DEPTH_WORDS` parameter, default **1024** — storage now covers the whole decoded window.
- Index is `addr[IDX_BITS+1:2]`, exactly as wide as the array, so an out-of-bounds read is
  impossible by construction.
- The array is **explicitly zero-filled before `$readmemh`**. `rom.mem` is far shorter than the
  array is deep; without the pre-fill the unwritten entries are X in simulation but 0 after
  Vivado synthesis. `32'h00000000` is an illegal RV instruction, so overrunning the boot program
  traps loudly rather than executing stale contents.

Verified by simulation: indices 0/1 return the `rom.mem` words; indices 255, 256 and 1023 all
return `0x00000000` with no X. Index 256 was the out-of-bounds case before the fix.

**LUT cost — watch this.** The read is asynchronous, so this infers a distributed (LUT) ROM, and
the design already sits at **90.24% LUT utilisation** (57,209 / 63,400, from
`src/out_c2fix12/utilization_synth.rpt`). While `rom.mem` holds a handful of entries the rest
constant-folds away and the cost is near zero, but a full 1024-word boot program will cost
several hundred LUTs. Options if it gets tight: shrink `DEPTH_WORDS` to the smallest power of two
that holds the program, or convert to a synchronous read to land it in a BRAM (only 28.9% used).
The BRAM route adds a cycle, which would desynchronise the ROM path from `imem_inst` — soc_top
muxes the two one register stage downstream, so that is not a free change.

**The PD/ASIC path is still 1 KB.** `soc_top.sv` under `` `ifdef PD_BUILD `` instantiates
`tsmc_rom_1k` with `ADR = current_pc[9:2]` — 256 words. A boot program longer than 256
instructions is FPGA-only until a deeper hard macro exists.

### 5.2 The boot ROM is instruction-fetch only — SHAPES THE DESIGN

`rom_instance` is addressed by `current_pc[11:0]` and its output feeds a mux into the instruction
path ([soc_top.sv:1994-2008](../src/soc/soc_top.sv#L1994)). It is **not a bus slave**. A load
from `0xFFFFF0xx` does not read it.

Consequences: no string literals, no lookup tables, no `.rodata`, no initialised `.data`, no
`.bss` in the ROM. A normal C bootloader cannot run there.

**This is why the loader must be two-stage** (§7).

### 5.3 SPI2 never leaves the chip

`o_gpio[0..4]` drive `LED`, `i_gpio[1]` is `SW[1]`. MISO currently reads a switch.

### 5.4 `en_gpio` is dangling

`io_mux` computes per-pin direction and `soc_top_synth_wrapper` discards it with `.en_gpio()`.
Do not try to revive it for this — SPI2's directions are fixed (MOSI/SCLK/CS out, MISO in), so
hardwire them at the top level.

### 5.5 Throughput is unmeasured

Wire-time floor for 41.06 MB at 5.078 MHz, 1 bit/clock: **~65 seconds**. Everything above that is
MMIO polling overhead through AXI → `axi2wb_bridge` → Wishbone, at a 10.156 MHz core clock, with
a 4-deep FIFO that prevents batching.

**Do not put a projected number in a status report.** The honest claim is "35–40 min → single-digit
minutes, to be measured." Measuring it is a milestone (Gate 6), not an assumption.

---

## 6. RTL and constraint edits

Five edits. None touch the core.

### 6.1 `src/soc/core/rom.sv` — DONE 2026-09-29

Widened to a parameterised 1024 words with explicit zero-fill. See §5.1 for details and the LUT
caveat. Original preserved at `src/soc/core/rom.sv.bak_romdepth`.

### 6.2 `soc_top_synth_wrapper.sv` — new top-level ports — DONE 2026-09-29

Six ports added (original at `soc_top_synth_wrapper.sv.bak_sdpins`):

```systemverilog
    output logic        sd_sck,
    output logic        sd_cmd,     // MOSI
    input  logic        sd_dat0,    // MISO
    output logic        sd_dat3,    // CS, active low
    output logic        sd_reset,   // level-shifter enable — polarity UNRESOLVED
    input  logic        sd_cd,      // card detect
```

All six names cross-checked against both XDC files — every `get_ports sd_*` now resolves.

### 6.3 `soc_top_synth_wrapper.sv` — GPIO rewiring — DONE 2026-09-29

```systemverilog
wire [31:0] i_gpio_w = {15'b0, sd_cd, SW[15:2], sd_dat0, SW[0]};

assign sd_cmd  = o_gpio_w[0];   // io_sel[0] selects spi2_mosi
assign sd_sck  = o_gpio_w[2];   // io_sel[2] selects spi2_sclk
assign sd_dat3 = o_gpio_w[3];   // io_sel[3] selects spi2_ss0
assign sd_reset = o_gpio_w[9];
```

Two bits are carved out of the switch/LED block:

- **GPIO[1] in** — SPI2 MISO. `SW[1]` is displaced and no longer readable by software.
  `io_mux.sv` taps `i_gpio[1]` combinationally (`assign spi2_miso = i_gpio[1]`), bypassing the
  GPIO peripheral's 2-FF input synchroniser, so the SPI path takes no extra latency.
- **GPIO[16] in** — `sd_cd`, readable at RGPIO_IN (`0x2000_0100`) bit 16, through the GPIO
  peripheral's synchroniser.

`LED = {o_gpio_w[15:1], init_calib_complete_w}` is unchanged, so LEDs 2–4 now mirror SPI
activity — a free bring-up indicator, useful at gate 3.

**`sd_reset` is driven from GPIO[9], not a constant** — a change from the original plan. Its
polarity is unresolved (§6.5), and a hardcoded guess costs a multi-hour rebuild to flip.
GPIO[9] passes through `io_mux` unconditionally
([io_mux.sv:92](../src/soc/io_mux.sv#L92)) and is mirrored on LED[9]. `rgpio_out` resets to 0,
so the pin is **LOW out of reset**; software flips it by writing bit 9 of RGPIO_OUT
(`0x2000_0104`). Determining the correct level is now a one-instruction experiment on the
board rather than a rebuild.

Verified: Verilator elaborates the wrapper with zero errors or warnings on any edited line
(remaining errors are only missing Xilinx primitives and MIG IP, which Verilator cannot see).

### 6.4 `src/soc/pin-assignment.xdc`

Uncomment and rename under `##Micro SD Connector`:

```tcl
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports sd_sck]
set_property -dict {PACKAGE_PIN C1 IOSTANDARD LVCMOS33} [get_ports sd_cmd]
set_property -dict {PACKAGE_PIN C2 IOSTANDARD LVCMOS33} [get_ports sd_dat0]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33} [get_ports sd_dat3]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports sd_reset]
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS33} [get_ports sd_cd]
```

`pin-assignment-bscan.xdc` needs the same block if the BSCAN variant is built.

### 6.5 `SD_RESET` (E2) — RESOLVED 2026-09-30

**Nexys A7 Reference Manual, §11 MicroSD Slot:**

> "Once control over the SD bus is passed from the microcontroller to the FPGA, the `SD_RESET`
> signal needs to be **actively driven low** by the FPGA to power the microSD card slot."

**It is already correct with no software action.** `SD_RESET` is driven from GPIO[9] and
`rgpio_out` resets to 0, so the pin is LOW from reset and the card is powered.

**HAZARD, now documented in `rom_stage0.S`:** every progress-code write stores the whole 32-bit
RGPIO_OUT, so a progress code that set bit 9 (`0x200`) would **cut power to the card mid-boot**.
The chosen codes avoid bit 9. Keep it that way.

**Also from §11, and it changes an assumption:** the board has an on-board PIC24 that *shares the
SD bus* with the FPGA. Before configuration the PIC24 owns the card over SPI; once a bitstream is
loaded it **power-cycles the slot** and releases the bus, so the card resets its state machines.

Two consequences, both favourable:
- The card is **freshly powered** when stage 0 starts, which is exactly what the 74-clock + CMD0
  sequence assumes.
- Stage 0's **unbounded CMD0 retry rides out that power cycle for free** — no explicit delay
  needed. Had stage 0 used a bounded retry it could have failed the race.

The manual's §11 does not state `sd_cd` polarity. Stage 0 does not read it, so this is not
blocking; stage 1 should confirm empirically before relying on it.

### 6.6 Build-flow note

If any of this is put behind a `define`, remember that a sim-verified define is silently dropped
from the bitstream unless `run_synthesis_y2.tcl` has a matching `lappend` line — the define
reaches Verilator but not synthesis, and the flag appears to do nothing on silicon. Prefer
unconditional RTL here; there is no reason to gate it.

---

## 7. Software architecture

The instruction-only ROM (§5.2) forces a two-stage loader.

### Stage 0 — WRITTEN 2026-09-29, VERIFIED TO CMD0 ONLY: `src/soc/core/rom_stage0.S`

**143 instructions** (572 bytes), 113 spare in the 256-word ROM. `.option norvc`, no stack, no
memory constants. Nested calls use separate link registers (`ra` for `spi_xfer`, `s8` for
`send_cmd`, `s9` for `wait_r1`) because there is nowhere to put a stack frame.

**Verified in simulation only as far as CMD0** (`verilator_bootrom.f`, 0 traps). Everything
after that is untested — see the boundary note below.

| Register | Value | Proves |
|---|---|---|
| `x23` (s7) | `0x0001` | SPER+SPCR written, progress code stored to RGPIO_OUT |
| `x15` (a5) | `0` | all 10 power-up dummy bytes **completed** — SPI genuinely shifts |
| `x12`/`x13` | `0x40`/`0x95` | CMD0 frame and its real CRC7 built correctly |
| `x24`/`x25` | `0xfffff060`/`0xfffff064` | `send_cmd` and `wait_r1` entered; the no-stack link scheme works |

It then loops in the CMD0 retry forever, which is **correct**: `tb_mig_top` has no SD card model,
so nothing ever answers. `x15 == 0` is the key discriminator — a broken SPI path would hang inside
`xwait` with the counter part-way down, not at zero.

**Progress codes on the LEDs** make silicon bring-up possible with no JTAG. Each milestone ORs a
bit into RGPIO_OUT (`0x2000_0104`); on a hang the LEDs say which step failed:

| LED value | Reached |
|---|---|
| `0x0001` | SPI configured (317 kHz) |
| `0x0002` | CMD0 accepted — card in SPI mode |
| `0x0004` | CMD8 accepted |
| `0x0008` | ACMD41 done — card ready |
| `0x0010` | CMD18 issued |
| `0x0020` | 32 KB copied |
| `0x8000` | jumping to stage 1 (LED15) |

#### VERIFIED END TO END 2026-09-29 against `tb/sd_card_spi_model.sv`

```
traps = 0
x23 = 0x803f    every progress bit: SPI|CMD0|CMD8|ACMD41|CMD18|copied|jumping
x28 = 0x5a5     STAGE 1 MARKER -- this instruction arrived over the SPI wire
[SD_MODEL] CMD12 stop after lba=128     (64 blocks from LBA 64, correct)
[TB_MIG]   Test ECALL detected           (stage 1 ran to completion)
```

**Both addressing modes verified.** The same run repeated with `HIGH_CAP = 0`:

| | `HIGH_CAP=1` (SDHC) | `HIGH_CAP=0` (SDSC) |
|---|---|---|
| CMD18 argument | `0x00000040` (block 64) | `0x00008000` (byte 64x512) |
| traps | 0 | 0 |
| `x23` progress | `0x803f` | `0x803f` |
| `x28` stage-1 marker | `0x5a5` | `0x5a5` |
| CMD12 | stop after lba=128 | stop after lba=128 |

So the CMD58/CCS branch added after review is exercised and correct in both directions. That
branch existed precisely to stop an SDSC card silently loading sector 0 and jumping into garbage.

`x28 = 0x5A5` is the load-bearing result. That instruction was generated by the card model as
payload bytes, clocked over SPI one bit at a time, reassembled by `simple_spi`, read by stage 0
through MMIO, stored into DRAM byte by byte, jumped to, then fetched from DRAM and executed.
**The whole chain works: ROM -> SPI -> card -> DRAM -> jump -> stage 1.**

The model found one real bug on its first working run, which is exactly what it was built for:

> **RV64 LUI sign-extension.** `lui s4, 0x80100` does not give `0x0000000080100000`. LUI
> sign-extends bit 31 into [63:32], so every DRAM address (`0x8xxxxxxx`) came out as
> `0xFFFFFFFF8xxxxxxx`, matched no PMA region, and took a store access fault on the very first
> byte written (cause 7, `mtval=0xffffffff80100000`) -- then cascaded into 121 719 traps via
> `mtvec=0`. Fixed with `slli`/`srli` zero-extension on both the copy pointer and the jump
> target. The SPI (`0x2...`) and ACMD41 (`0x4...`) constants were safe only because their
> bit 31 is clear.

That bug would have cost a two-hour bitstream and an inconclusive board session. The model cost
~200 lines.

#### Original note on the untested surface (now closed for SDHC)

**Was: everything between "CMD0 sent" and "32 KB in DRAM":** CMD8's R7 tail,
CMD55/ACMD41 retry, CMD58/CCS decode, CMD18 streaming, the `0xFE` token wait, the 512-byte inner
loop, CRC discard, CMD12. That is the bulk of the logic and **none of it is exercised**, because
`tb_mig_top` has no SD card model.

A bitstream gives one bit of feedback per ~2 hours. **A crude SD model in the TB — answering
CMD0/CMD8/ACMD41/CMD58 and streaming a token plus 512 bytes — turns gates 4 and 5 into seconds.**
The attach point is the `soc_top` boundary, where `o_sclk`/`o_mosi`/`i_miso`/`o_cs_n` already
exist. This is the same reasoning that made `BOOT_FROM_ROM` worth building, and it should come
before any stage-0 bitstream.

Two correctness items handled after review:
- **CMD58/CCS.** ACMD41 with HCS=1 *requests* high capacity but does not guarantee it. On an SDSC
  card CMD18's argument is a byte address, not a block number — sending an LBA would read sector 0
  and jump into garbage, silently. Stage 0 now reads OCR bit 30 and shifts the address by 9 when
  CCS is clear.
- **`START_LBA = 64` is duplicated** — once in `rom_stage0.S` and once in the `dd` recipe in §8
  (`seek=64`). Change both together; it is the next silent-divergence trap in this series.

### Stage 0 — design notes

Runs at `0xFFFFF000`. Every constant is an immediate; no memory constants of any kind. Budget
~150–250 instructions, which fits the widened 1024-entry ROM with room to spare.

1. Set `SPCR = 0x43` (SPE, mode 0, /32 → 317 kHz), `SPER = 0x00`.
2. 10 × `0xFF` with CS deasserted (≥ 74 clocks, SD power-up requirement).
3. CMD0 with CS asserted → expect `0x01`. Loop until it returns.
4. CMD8 (`arg=0x1AA`, `crc=0x87`) → check voltage + `0xAA` echo.
5. CMD55 / ACMD41 (`arg=0x40000000`, HCS=1) until `0x00`.
6. `SPCR = 0x40` (/2 → 5.078 MHz).
7. CMD18 from a **fixed LBA**, copy a **fixed block count** to `0x80100000`, CMD12.
8. `jr` to `0x80100000`.

No GPT parsing, no UART, no error reporting beyond hanging. Keep it minimal — every line here is
hard to debug.

**Stage 0 needs no CRC code at all.** In SPI mode the card ignores command CRCs after CMD0; only
CMD0 (`0x95`) and CMD8 (`0x87`) need real ones, and both are hardcoded immediates. Send `0x01`
as CMD18's CRC byte and discard the two data-block CRC bytes without computing CRC16. CVA6's
`sd_copy` computes CRC7 for CMD18 and CRC16 per block — do not port that into the ROM; the
tables will not fit and the checking belongs in stage 1.

Scratch space, if stage 0 needs any: WB dmem at `0x80020000` (128 KB, data-accessible). The ROM
is not.

### Stage 1 — C, runs from DRAM

Loaded by stage 0 at `0x80100000` (above the WB imem/dmem overlap, below the kernel target).
Ordinary C with full `.rodata`/`.data`/`.bss`.

- UART1 driver (`0x2000_0000`) for progress and errors.
- GPT parse: read LBA1 header, LBA2 entry array, locate partitions **by type GUID** — do not
  copy CVA6's `gpt_find_boot_partition`, which ignores its `size` argument and unconditionally
  takes entry 0.
- Copy `fw_jump.bin` → `0x80000000`, kernel → `0x80200000`, DTB → `0x87F00000`.
- CRC16 check per block.
- Set `a0=0`, `a1=0x87F00000`, jump to `0x80000000`.

### Reference material

CVA6's bootrom is the closest working example of SD-over-SPI on a RISC-V SoC and is worth
reading, but **do not port it directly**:

| File | Reusable? |
|---|---|
| [`cva6/corev_apu/fpga/src/bootrom/src/sd.c`](../../cva6/corev_apu/fpga/src/bootrom/src/sd.c) | **Yes** — command framing, CRC7/CRC16, CMD18 flow are protocol, not hardware |
| [`.../src/gpt.c`](../../cva6/corev_apu/fpga/src/bootrom/src/gpt.c) | Structs yes; the search logic is broken, rewrite it |
| [`.../src/spi.c`](../../cva6/corev_apu/fpga/src/bootrom/src/spi.c) | **No** — Xilinx `axi_quad_spi` registers, 256-deep FIFO, inverted CS. Rewrite for `simple_spi`. |

Note also that CVA6 links its DTB into the boot ROM (`.incbin` in `startup.S`) and passes a ROM
address in `a1`. **That is not possible here** (§5.2) — Concordia-2's DTB must come off the card
into DRAM.

---

## 8. SD card layout

Follow the CVA6/ariane-sdk convention so existing tooling applies:

```bash
sudo sgdisk --clear \
  --new=1:2048:+128M --typecode=1:3000 \
  --new=2           --typecode=2:8300 \
  /dev/sdX
```

Partition 1 (type `3000`, ONIE boot) holds the raw payload; partition 2 is spare.

**Stage 1 blob:** stage 0 reads it from a fixed LBA outside any partition. Reserve LBA 34–2047 —
the ~1 MB gap GPT leaves between the entry array and the first partition. Stage 0 hardcodes
`LBA=64`, 64 blocks (32 KB), copied to `0x80100000`.

**Inside partition 1**, fixed block offsets from `first_lba`. Stage 1 hardcodes these; it uses
the GPT only to find `first_lba`, not to find individual files:

| Offset from `first_lba` | Blocks | Bytes | Artifact | Destination |
|---|---|---|---|---|
| `+0` | 1,024 | 512 KB | `fw_jump.bin` (270,752 B, padded) | `0x80000000` |
| `+1024` | 81,920 | 40 MB | `Image-console.bin` (40,789,664 B) | `0x80200000` |
| `+82944` | 64 | 32 KB | `my-soc-custom.dtb` (2,999 B, padded) | `0x87F00000` |

Total 82,944 blocks = 40.5 MB, inside the 128 MB partition. **`Image-console.bin` is 79,667
blocks and the slot is 81,920** — check the real size before writing the card; it has grown
before.

Write with `dd`:

```bash
P1=$(sgdisk -i 1 /dev/sdX | grep 'First sector' | awk '{print $3}')
dd if=fw_jump.bin        of=/dev/sdX bs=512 seek=$((P1))        conv=fsync
dd if=Image-console.bin  of=/dev/sdX bs=512 seek=$((P1+1024))   conv=fsync
dd if=my-soc-custom.dtb  of=/dev/sdX bs=512 seek=$((P1+82944))  conv=fsync
dd if=stage1.bin         of=/dev/sdX bs=512 seek=64             conv=fsync
```

---

## 8b. FULL CHAIN VERIFIED IN SIMULATION — 2026-09-30

```
[UART] === Concordia-2 stage 1 ===
[UART]   addressing: block (SDHC)
[UART] GPT ok, entries at lba 00000002, n=0004
[UART]   part 0: first=000000c8 last=000000ff
[UART] OpenSBI -> 80000000 . ok
[UART] kernel  -> 80200000 . ok
[UART] dtb     -> 87f00000 . ok
[UART] stage1: jumping to OpenSBI
x29 = 0x6c5      <- the payload at 0x80000000 EXECUTED
0 traps
```

boot ROM -> stage 0 -> SPI -> SD card -> DRAM -> stage 1 -> GPT -> three artifacts with
CRC16 checked -> fence.i -> jump -> executed. Against `tb/sd_card_spi_model.sv` serving a
real disk image (`stage1/mkdisk.py`) with real CRC-16/XMODEM.

### Bugs the simulation caught that a bitstream would not have

| Bug | Symptom on hardware |
|---|---|
| **RV64 `lui` sign-extension** — `lui s4,0x80100` gives `0xFFFFFFFF80100000` | store access fault on the first byte, 121 719-trap cascade |
| **UART THRE never asserts un-initialised** — `lsr5 = (tf_count==0 && thre_set_en)`, and `thre_set_en` needs the baud timer | LEDs frozen at stage 0's code, no serial, no fault. Near-undiagnosable blind. |
| **No `fence.i` before the handoff** | stage 1 reported every step OK, then executed *stale memory* instead of the image it had just written. **No fault at all.** |

The last one is the important one. Stage 1 wrote the artifacts through the D-cache and jumped;
instruction fetch does not see those stores without a barrier. In simulation it landed on the
testbench's preloaded program (`x18=0x111 x19=0x222 x21=0xc0de` — the two-store probe) and ran
it happily. Stage 0 had the same latent bug and only worked because nothing had ever touched
`0x80100000`. Both now do `fence rw,rw` + `fence.i` before jumping, and `-march` carries
`_zifencei`.

**Keep the testbench's stale preload at `0x80000000`.** It is the detector: with zeroed memory a
missing fence would fault on an illegal instruction, which reads as a copy problem. With a valid
stale program it reproduces the real silent-corruption shape.

## 9. Bring-up gates

Each gate is a separate bitstream. Do not skip ahead — a failure at gate 4 with gates 1–3
unverified is unbounded debug.

| Gate | Test | Pass criterion |
|---|---|---|
| **1** | ROM executes at all | **PASSED ON SILICON 2026-09-29.** 256-instruction payload runs from `0xFFFFF000`; x18/x19/x22/x23 = 111/222/333/7AB read back over JTAG. Sim and board agree. |
| **1b** | UART works from ROM | Next — stub prints one character on UART1 (`0x2000_0000`) |
| **2** | ROM depth | **PASSED.** 256 words, all distinct, all fetched (marker at word 254). ROM sized to 1 KB; contents cost +51 LUTs, so depth is not a constraint. |
| **3** | SPI2 reaches pins | ILA or scope on B1/C1/D2 shows SCLK toggling at 317 kHz and CS moving. LEDs 2–4 mirror the same signals. |
| ~~3b~~ | `sd_reset` polarity | **RESOLVED from the reference manual 2026-09-30 — no board run needed.** Drive LOW; already correct at reset. See §6.5. |
| **4** | Card responds | CMD0 returns `0x01`; CMD8 echoes `0xAA`; ACMD41 returns `0x00` |
| **5** | Single block | `sd_copy` of LBA 1 yields a valid GPT signature `EFI PART` |
| **6** | Bulk + timing | 41 MB copied, CRC16 clean, **wall-clock measured and recorded here** |
| **7** | Full boot | Root shell on `/dev/ttyUSB0`, zero kernel faults, matching `BOOT_LINUX_RUNBOOK.md` |

Gate 1 is deliberately the cheapest possible test: it needs no SD hardware, no UART
configuration, and no knowledge of the UART divisor default (unverified — `src/soc/uncore/uart`
has not been audited for a reset-default baud rate). `o_gpio[1]`, `[7]`, `[9]` and `[15]` pass
through [io_mux.sv](../src/soc/io_mux.sv) unconditionally regardless of `io_sel`, and
`LED = {o_gpio_w[15:1], init_calib_complete_w}`, so bit 15 reaches LED15 with nothing in the
way. `rgpio_oe` resets to `0xFFFFFFFF`, so no direction setup is needed either.

Build gate 1 first — it de-risks the largest unknown in the plan (whether the reset-PC → ROM →
IF/ID → store path works on silicon at all) for almost no effort. Gate 3 needs no card inserted.

Add one more probe at gate 5, which costs nothing and answers open question 4: have stage 1
store a sentinel to `0x80000000` and read it back, then store to `0x80200000` and read that
back. If the first readback differs from the second's behaviour, core stores to `0x80000000` are
landing in WB imem rather than MIG.

---

## 10. Open questions

1. **`SD_RESET` polarity** (§6.5). Blocking. Resolve from the board schematic, not from recall.
2. **Does the ROM fetch path work on silicon?** It has never been exercised. Gate 1 answers this
   and may itself uncover defects — the reset-PC → ROM → IF/ID path is untested territory.
3. **Actual throughput** (§5.5). Unknown until gate 6.
4. ~~**Which decoder do core stores to `0x80000000` hit?**~~ **RESOLVED 2026-09-30 — NOT AN
   ISSUE.** Two-store probe run in sim (`0 traps`):

   | store | address | in which decoders | readback |
   |---|---|---|---|
   | sentinel A | `0x80001000` | AXI DRAM rule **and** WB imem window | `0x111` correct |
   | sentinel B | `0x80200000` | AXI DRAM rule only (control) | `0x222` correct |
   | re-read A | `0x80001000` | — | `0x111`, no aliasing |

   Core stores reach DRAM throughout the overlap. `addr_decode.sv` is one-hot and the AXI DRAM
   rule matches first, so the Wishbone imem window is simply unreachable at those addresses. The
   concern came from the runbook only proving `0x80000000` via the **debug module** (a different
   AXI master); the core's own path is now shown to work.

   Evidence is simulation, but the decode being tested lives in the xbar, which is identical RTL
   on silicon — the behavioural-vs-MIG difference is downstream of the routing decision.
   **Stage 1 may write OpenSBI to `0x80000000` directly. No relocation workaround needed.**

5. **Card compatibility.** ACMD41 with HCS=1 assumes SDHC. SDSC cards use byte addressing in
   CMD18 rather than block addressing; decide whether to support them or fail cleanly.

---

## 11. Not in scope

- Linux-side SD access after handoff. That needs an `mmc-spi-slot` node under an SPI controller
  node in the DTB plus a matching Linux driver for `simple_spi` (which, unlike Xilinx's
  `xps-spi`, has no in-tree driver). The current flow boots from an initramfs baked into
  `Image-console.bin`, so nothing depends on this.
- 4-bit SD mode. Would need a real SD controller; DAT1/DAT2 (E1/F1) are wired to the socket but
  unused.
- Replacing the JTAG path. Keep `chunked_load_board2.sh` working as the fallback.
