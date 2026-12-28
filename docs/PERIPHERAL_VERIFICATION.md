# Peripheral verification: pin-level scoreboard and receiver tests

Status: **APPROVED 2026-10-09, Phases 1-4 done 2026-10-09** (open: §9.5). As-built behaviour: `docs/PERIPHERAL_AS_BUILT.md` · Branch `linux_boot_apb` · Written 2026-10-09
Follows `docs/APB_PERIPHERAL_MIGRATION_PLAN.md` (APB bus, done in simulation 2026-10-07).

This file is both the plan and the record. §9 is filled in as each phase finishes.

## 1. Why

The APB migration regression checked the peripherals at the **register** level (read/write
every register, FIFO counts, interrupts) and end to end only where something carries the data
back: the UART internal loopback, the SD card model (SPI2), OpenSBI/Linux/xv6 on UART1. What it
did **not** check:

| Gap | Detail |
|---|---|
| Pin output never compared | TB monitors print SPI MOSI, GPIO pins, UART TX edges; `regress.py` only checks `gp`. UART2 TX, I2C SCL/SDA, GPIO pins, PTC PWM: never checked. |
| ~~SPI-flash pin monitor is dead~~ | **Retracted 2026-10-09.** The monitor works (`SCK^` lines with MOSI 1,0,1,0,0,1,0,1 = 0xA5); my 10-07 count used `grep "SCK^"`, which matched nothing. Still true: its output is never *checked*. |
| Write-only data unverified | SPI-flash SPDR and I2C TXR writes have no readback, so a byte corrupted on the bus would go unnoticed. |
| Receive side from the pins | UART loopback is inside the 16550 (`MCR.LOOP`), bypassing the pins; SPI-flash MISO idles at 0; I2C has no slave. |
| "Expected" is not independent | The TB's `[UART]` console decode taps the UART's own Wishbone port: a byte corrupted on the bus is "expected" and "sent" alike. |

## 2. Approach: a three-tap scoreboard

Every data byte is recorded at three points and compared in order:

| Tap | Source | Independent of |
|---|---|---|
| **INTENT** | What the test means to send/receive: a table in the test's memory image, read by the TB straight from the behavioural DRAM model (no bus involved) | the bus and the IP |
| **BUS** | The APB transfer to/from the data register (`apb_paddr`/`apb_pwdata`/`apb_prdata`), plus the Wishbone access at the IP port | the IP and the pins |
| **PIN** | A TB model that decodes or drives the physical pin with the format/baud read from the IP's own configuration registers (hierarchical probe) | the bus |

Mismatch localisation: INTENT ≠ BUS → bus/bridge; BUS ≠ PIN → peripheral or its configuration.

Outputs, per test run:

- `periph_sb.log` in the run directory: one line per byte per tap
  `t=<ps> <periph> <TX|RX> <INTENT|BUS|PIN> idx=<n> 0x<byte> [flags]`.
- On ecall, one verdict line per active stream:
  `[SB] UART2 TX intent=256 bus=256 pin=256 mismatch=0 PASS`.
- `regress.py` (`perif` suite): a test that declares a scoreboard passes only if every `[SB]`
  line says PASS **and** `gp == 1`; any `[SB] ... FAIL` fails the test regardless of `gp`. The
  scoreboard log is kept next to the test log.

### 2.1 The INTENT table (test ↔ TB contract) -- revised by decision 1 (§8a)

A scoreboard test declares its streams once, in an `.sb_intent` section of its own image, with
the macros in `tests/directed/perif/sb_intent.h`:

```
header : magic 'SBIN' (u32), number of streams (u32)
stream : periph (u8), dir (u8: 0 TX, 1 RX), lcr (u8), flags (u8), dl (u16), count (u16),
         offset of the bytes (u32), offset of per-byte inject codes (u32, 0 = none)
data   : the bytes; optional inject codes (RX error injection)
```

- The **program** reads its bytes from this table (it is loaded with the image).
- The **Makefile** extracts the same section from the ELF (`scripts/sb_extract.py`) into
  `<test>.sbi`, a text file the scoreboard loads with `+sb_intent=<file>`.
- The **pin models take baud and frame format from the declared stream** (`lcr`, `dl`), not from
  the DUT registers: a bus fault that misprograms DL/LCR then shows up as a timing/format
  mismatch instead of being followed silently. (A probe mode reading `uart_regs.dl/.lcr` exists
  only for decoding consoles that have no INTENT.)

## 3. TB verification components (new: `src/tb/periph_vip/`)

All are bound in `tb_mig_top.sv` under `+define+PERIF_TEST`, so the normal regression build is
unchanged.

| Component | Function |
|---|---|
| `uart_pin_mon.sv` | Decodes a TX pin. Baud = clk / (16 × DL), format from LCR (5-8 data bits, none/odd/even/stick parity, 1/1.5/2 stop), both read live from `uart_regs.dl` / `.lcr`. Samples mid-bit; flags framing and parity errors. Instances: UART1 (`O_UART_TX_PAD`), UART2 (`o_gpio[6]`). |
| `uart_pin_drv.sv` | Drives an RX pin (UART1 `I_UART_RX_PAD`, UART2 `i_gpio[7]`) from a byte queue at the DUT's configured baud, or at a deliberately skewed one. Error injection: parity error, framing error (stop bit low), break (line low ≥ 1 frame), baud skew ±n %. Idles HIGH. |
| `spi_pin_mon.sv` | Decodes SCK/MOSI/MISO/SS per CPOL/CPHA read from `spcr`; replaces the dead `[PERIF_SPI]` monitor (root-caused first, §5). |
| `spi_miso_model.sv` | Drives SPI-flash MISO (`i_gpio[9]`): `+spif_miso=loop` (MOSI → MISO) or `=pattern` (bytes from the INTENT RX stream). |
| `i2c_slave_model.sv` | Open-drain SCL/SDA with pull-ups (supersedes `+i2c_pullup`), 7-bit address 0x50, 256-byte memory (24C02-style: write pointer + data, random/sequential read), ACK/NACK, logs every byte on the wire. |
| `gpio_pin_chk.sv`, `pwm_mon.sv` | Compare GPIO pins with RGPIO_OUT/OE (pins 15-31 always GPIO; 0-14 only when `io_sel` gives them to GPIO); measure PTC PWM high/low periods on `o_gpio[5]`. |
| `periph_sb.sv` | The scoreboard: INTENT loader, BUS taps (APB + IP Wishbone ports), PIN taps from the models above, in-order compare, `periph_sb.log`, `[SB]` verdicts at ecall. |

One TB stimulus default changes: **UART2 RX (`i_gpio[7]`) idles HIGH** instead of 0. Today it
sits low (a permanent break), which is why the loopback tests have to let a half frame drain
first. Every existing test is re-run to confirm nothing depended on it.

## 4. Phase 1: UART1 and UART2 (both directions)

Tests (`tests/directed/perif/`, each runs on UART1 and UART2 via an `.inc` like today):

| ID | Test | Checks |
|---|---|---|
| U1 | `sb_uart_tx` | All 256 byte values, then text, at 4 formats (8N1, 7E1, 8O2, 5N1) and 2 divisors. INTENT = BUS = PIN for every byte; no framing/parity flags. |
| U2 | `sb_uart_rx` | TB drives 256 bytes on the RX pin; the program reads RBR and compares with INTENT itself (gp), and the scoreboard compares PIN(driven) = BUS(RBR read) = INTENT. Formats as U1. |
| U3 | `sb_uart_echo` | TB sends N bytes; the program echoes each RBR → THR; the scoreboard compares the decoded TX pin with what the TB sent. End to end, both directions, independent of the DUT's own TX. |
| U4 | `sb_uart_rx_err` | Injected parity error → LSR.PE; framing → LSR.FE; break → LSR.BI and a 0x00 byte; 17+ bytes unread → LSR.OE with 16 retained; ±2 % baud skew still received clean; ±6 % detected as errors. Each with the right IIR cause. |
| U5 | `sb_uart_rx_irq` | RX interrupts through the PLIC: RDA at FIFO trigger levels 1/4/8/14, character timeout (CTI) with < trigger bytes, RLS on an error. |
| U6 | `sb_uart_ext_loop` | `+uart_ext_loop`: TB wires TX pin → RX pin; N bytes out and back through the real pins. |

Proof the checker can fail (every phase): a sim-only fault injector
`+define+SB_INJECT_FAULT=<n>` flips one data bit at one tap (APB pwdata of the k-th THR write, the
decoded pin byte, an RX byte the driver sends); each injection must turn the matching test FAIL
with a pointed `[SB]` message, then the define is removed.

**Exit:** U1-U6 pass on both UARTs; every fault injection detected; full `perif` suite and
`sdboot` still pass with the UART2 RX default changed.

## 5. Phase 2: SPI-flash (and SPI2 in the SD boot)

1. ~~Root-cause the dead `[PERIF_SPI]` monitor~~ -- not dead (see §1, retracted); an instrumented run counted the same
   16 SCK edges on `spi1.sck_o`, `soc_top.o_flash_sclk` and the pin `o_gpio[10]`. Replace it with the checked `spi_pin_mon`.

| ID | Test | Checks |
|---|---|---|
| S1 | `sb_spif_tx` | Bytes written to SPDR (BUS) = bytes on MOSI (PIN) = INTENT, in all 4 CPOL/CPHA modes and 3 clock dividers; SS asserted around each byte as programmed. |
| S2 | `sb_spif_rx` | `+spif_miso=pattern`: MISO bytes (PIN) = SPDR reads (BUS) = INTENT. |
| S3 | `sb_spif_loop` | `+spif_miso=loop`: 4-byte FIFO bursts out and back, all modes. |
| S4 | SPI2 in `sdboot` | Attach `spi_pin_mon` to the SD pins in the existing SD boot run; every command/response/data byte logged (no INTENT, BUS = PIN only). |

**Exit:** S1-S3 pass; SD boot still passes with the monitor attached; fault injection detected.

## 6. Phase 3: I2C

| ID | Test | Checks |
|---|---|---|
| I1 | `sb_i2c_write` | Write pointer + 16 bytes to the slave: TXR writes (BUS) = bytes on SDA (PIN) = slave memory = INTENT; RxACK = 0 for each. |
| I2 | `sb_i2c_read` | Random and sequential read back: slave bytes (PIN) = RXR reads (BUS) = INTENT; master NACKs the last byte. |
| I3 | `sb_i2c_nack` | Wrong address → SR.RxACK = 1, STOP issued, bus released; slave memory untouched. |
| I4 | timing | SCL frequency from PRER matches the programmed value ±1 cycle; START/STOP setup/hold ≥ 1 SCL quarter. |

**Exit:** I1-I4 pass; `apb_irq` moved to the slave model and still passes.

## 7. Phase 4: GPIO and PTC

| ID | Test | Checks |
|---|---|---|
| G1 | `sb_gpio_out` | Walking patterns on RGPIO_OUT/OE: pins equal OUT where OE=1 (pins 15-31; 0-14 with `io_sel` cleared), and released where OE=0. |
| G2 | `sb_gpio_in` | TB drives patterns on input pins: RGPIO_IN = pins (after the 2-flop synchroniser); edge interrupts on the right bits only. |
| G3 | `sb_gpio_iosel` | Clearing `io_sel` bits hands pins between a peripheral and GPIO and back without glitches on the other pins. |
| P1 | `sb_ptc_pwm` | PWM on `o_gpio[5]`: high time = HRC, period = LRC (counter clocks), for 3 settings; OE behaves per CTRL.OE. |

**Exit:** G1-G3, P1 pass.

## 8. Integration and acceptance (all phases)

- New tests join the `perif` suite automatically (`tests/directed/perif/Makefile` builds
  `sb_*.S`); per-test plusargs (`+uart_ext_loop`, `+spif_miso=…`) in `regress.py` `PERIF_ARGS`.
- Every phase ends with the full regression (`scripts/regress.py --suites all`): no change outside
  `perif`, `perif` 100 %.
- Records: each phase adds a row to §9 with commit, run directory and counts; failures found in
  the RTL are listed with their fix.
- Out of scope here: silicon (a UART2 TX↔RX jumper / host echo script repeats U3 and U6 on the
  board; added to the APB plan's §8.6 gate list), and native-APB peripheral front ends.

**Effort estimate:** Phase 1 ≈ 2 days (scoreboard + UART models are the bulk), Phase 2 ≈ 1 day,
Phase 3 ≈ 1.5 days (slave model), Phase 4 ≈ 1 day.

**Decisions needed before starting**

1. INTENT via a fixed-address table in the test image (§2.1): OK?
2. Change the UART2 RX idle default to HIGH (§3): OK?
3. I2C slave and SPI-flash MISO as small in-house models rather than vendor flash/EEPROM models
   (licensing, speed): OK?

## 8a. Feasibility analysis and decisions (2026-10-09)

### Sources of truth found in the repo

| Spec | File | Notes for this work |
|---|---|---|
| UART16550 core spec rev 0.6 (Gorban) | `src/soc/uncore/uart/docs/UART_spec.pdf` | baud = clk/(16·DL); LCR format/parity/stick/break; LSR, IIR priorities, FCR triggers 1/4/8/14; break = line low ≥ 1 frame → one 0x00 char |
| Simple SPI datasheet rev 0.1 (Herveille) | `src/soc/uncore/spi/docs/simple_spi.pdf` | SPCR/SPSR/SPDR/SPER; SCK divide table 2..4096; MSB first; CPOL/CPHA; 4-deep FIFOs; RX overwrite, WCOL |
| I2C-Master core spec rev 0.8 (Herveille) | `src/soc/uncore/i2c/doc/i2c_specs.pdf` | PRER = clk/(5·SCL) − 1; CTR/TXR/RXR/CR/SR bits |
| GPIO / PTC specs (OpenCores) | `src/soc/uncore/{gpio,ptc}/docs/*.pdf` | `gpio_top.sv` is an in-house rewrite: its map differs from the PDF, so the RTL comments are the GPIO reference |
| NXP UM10204 (I2C bus), Motorola SPI block guide | not in repo | public standards; cited for wire-level rules the core specs don't restate |

**Spec ≠ RTL (recorded, not "fixed" silently):** the UART spec says "the scratch register is
removed", but the RTL has SCR at register 7 and software uses it; the SPI spec says "this core
does not [have slave select]", but the RTL has an SS register at offset 0x10 (`ss_o`).

### Third-party models found, and their state

| Model | State | Use |
|---|---|---|
| OpenCores `i2c/bench/verilog/i2c_slave_model.v` (Herveille/Sheahan, rev 1.7) | Usable, but **itself faulty**: `mem` is declared `[3:0]` while it ACKs and indexes addresses 0-15 (`mem[mem_adr[3:0]]`, ack `sr <= 15`), so writes to 4-15 are lost and reads return X. Has `specify` timing checks for 100/400 kHz (ignored by Verilator). | Second, independent I2C reference **after** a documented fix in a local copy (`mem [15:0]`), cross-checked against the in-house slave on the same bus. |
| OpenCores `i2c/bench/verilog/spi_slave_model.v` | Entirely commented out; mode 0 only. | Not usable. |
| uart16550 RTL itself | Independent of my code, but it is the DUT. | Cross-check only: a VIP/RTL disagreement is resolved against the spec, never by assuming either is right. |
| `src/tb/sd_card_spi_model.sv` | In-house, but the SD boot it serves matched silicon with a real card. | Already the SPI2 reference. |
| Synopsys VC VIP (SVT) | **Licensed** (I2C, SPI, APB, AXI; no UART) but **not installed** (no `DESIGNWARE_HOME`, no install tree). | Optional upgrade: needs the VIP package downloaded from SolvNet. Not required for this plan. |

### Decision 1 -- INTENT: extract from the ELF at build time (changed from §2.1)

| Option | Independent of bus | Depends on | Verdict |
|---|---|---|---|
| Read the table from the behavioural DRAM model at t=0 | yes | `u_behavioral_mem` internals and preload timing; breaks on the MIG/DDR model | rejected |
| TB generates the data from a seed, test regenerates it | yes | two implementations of the same PRNG (one more thing that can be wrong) | rejected |
| **Test declares the bytes once (`sb_intent` section); the Makefile extracts them from the ELF into `<test>.sbi` (`$readmemh` format); the TB loads it with `+sb_intent=`** | yes | a small extractor, itself checked against `readelf`/`objdump` output | **chosen** |

The `.sbi` file is also the human-readable record of what the test intended.

### Decision 2 -- UART2 RX idles HIGH: confirmed by the spec

A UART frame starts with a 1→0 transition (start bit); the spec's BI definition is "the line is
held in logic 0 for a time of one character". An RX line idling at 0 is therefore a permanent
break, not an idle line. UART1's TB RX pad already idles at 1. No existing test reads UART2 RX
(the `plan_e` UART2 tests only touch registers), so the change is safe; the full `perif` suite
re-runs to prove it.

### Decision 3 -- in-house models, verified against the specs, not trusted

Vendor models: none installed (above). So the models are written in-house, **strictly from the
spec text**, and treated as unverified until they pass all of:

1. **Spec golden vectors** -- hand-derived from the spec tables, with the spec section cited next
   to each vector (e.g. 'A' = 0x41, 7E1: `0 1000001 0 1`, LCR §4.5). Small, exact, reviewable.
2. **Independent reference implementation** -- a Python generator written separately from the SV
   models, from the same spec tables, producing expected pin timelines for every format/mode; the
   SV models must reproduce/decode them sample-exactly.
3. **Cross-check with third-party code** -- UART VIP vs the uart16550 RTL; I2C VIP vs the
   OpenCores slave model (fixed copy) on the same bus; SPI vs the SD-card path. Any disagreement is
   settled against the spec and recorded in §9.
4. **Mutation of the models themselves** -- each model is deliberately broken in the classic ways
   (LSB/MSB swap, parity polarity, off-by-one bit count, wrong CPHA edge, missed repeated START)
   and the model's unit TB must catch every one.
5. **Fault injection into the DUT path** -- per phase (§4), each checker must fail on a corrupted
   byte at each tap.

Only after 1-4 pass does a model enter the SoC regression. Each model gets its own unit TB under
`tests/unit/periph_vip/`.

## 9. Records

### 9.1 Runs

All runs on Verilator; VCS cross-check blocked (§9.5). Runs are under `regress_runs/`.

| Date | Phase | Run | Result | Notes |
|---|---|---|---|---|
| 10-09 | models | `tests/unit/periph_vip/run.sh` | ALL PASS | UART/SPI/I2C golden + hand vectors, 15 scoreboard scenarios, 6 GPIO/PWM scenarios |
| 10-09 | models | `mutate_uart.sh` / `mutate_spi.sh` / `mutate_i2c.sh` | 12/12, 8/8, 8/8 caught | each mutant fails a named check; hangs/crashes counted as INCONCLUSIVE, none left |
| 10-09 | 1 UART | `pv_u1` | 22/24, 2 FAIL | `sb_u1_ovr`, `sb_u2_ovr` fail: finding F1 |
| 10-09 | 1 UART | `pv_txovr_prefix` | 0/2 | new `apb_uart{1,2}_txovr` fail before the fix: F2 |
| 10-09 | 1 UART | `pv_fifofix`, `pv_irq` | 4/4 (after the test's own timeout bug was fixed) | FIFO fix F1/F2; IRQ via PLIC 6/7 |
| 10-09 | 1 UART | `pv_sbfault` | 8/8 faults detected | apbw/apbr/pintx/pinrx on UART1 and UART2 |
| 10-09 | 1 (full) | `pv_phase1_full` | 539 PASS, 7 XFAIL, 61 NOCHECK, 0 FAIL | `--suites all` on the Phase-1 code |
| 10-09 | 2 SPI | `pv_spi` | 20 PASS, 5 FAIL, 3 XFAIL | the 5 FAILs were my test/model bugs (spurious CPOL=1 edge before SS; MISO model not SS-gated), not RTL |
| 10-09 | 2 SPI | `pv_spi2` | 25 PASS, 3 XFAIL | XFAIL = F3 divider |
| 10-09 | 2 SPI2-SD | `pv_s4` | PASS | `SPI2-SD RX pin=37503 bus=37503 compared=37503 mismatch=0` during the SD boot |
| 10-09 | 3 I2C | `pv_i2c`, `pv_i2c_b` | `sb_i2c` FAIL | intent missing a byte; case-sensitive compare (both mine) |
| 10-09 | 3 I2C | `pv_i2c_c` | 4/4 | `sb_i2c` 22 TX / 16 RX bytes; `sb_i2c_ocref` 9 / 4 against the OpenCores model |
| 10-09 | 4 GPIO/PTC | `pv_gp` | 7 PASS, 3 FAIL, 1 XFAIL | checker assumed commit after PREADY; gpio_top commits at access start (checker bug, fixed) |
| 10-09 | 4 GPIO/PTC | `pv_gp_prefix` | `sb_gpio_iosel_byte` FAIL | **real RTL bug** F9 |
| 10-09 | 4 GPIO/PTC | `pv_gp_fix` | 7/7 (+ irq_spec XFAIL F7) | after F9 |
| 10-09 | all | `pv_sbfault2` | 13/14 | `sb_gpio_in@apbw:20` not detected: the fault flipped bit 0, the test uses bits 16..23 (my fault choice, not a checker hole) |
| 10-09 | all | `pv_sbfault3` | **14/14** | `+sb_fault=<tap>:<k>[:<bit>]`; GPIO fault now flips bit 16 |
| 10-09 | final | `pv_final_full` | **653, 0 FAIL** (§9.6) | `--suites all` on the final code |
| 10-14 | F3 | `pv_f3_keep` | perif 114 PASS, 1 XFAIL (F7) | divider tests expect the as-built table; RTL change is comments only |

### 9.2 Findings in the RTL

| # | Block | Finding | Evidence | Action |
|---|---|---|---|---|
| F1 | uart16550 `uart_rfifo.v` | RX FIFO RAM written on push even when full: on overrun the oldest unread entry is overwritten (read back 0x41, then 0x31..0x3F instead of 0x30..0x3F). Spec rev 0.6 LSR[1]: the character in the shift register is lost, FIFO contents kept | `sb_u{1,2}_ovr` FAIL in `pv_u1` | **Fixed**: `.we(push & ((count < fifo_depth) \| pop))` |
| F2 | uart16550 `uart_tfifo.v` | same on TX: the 20th write to a full FIFO replaced entry 2 on the wire | `apb_uart{1,2}_txovr` FAIL in `pv_txovr_prefix` | **Fixed**, same gating |
| F3 | simple_spi | divider codes {ESPR,SPR} = 0010 / 0100 / 0101 give /8, /64, /16; datasheet table says /16, /8, /64. Other 9 codes match | SCK period measured on the pin, `sb_spif_div*` | **Kept as built** (decision 2026-10-14): stage 1 `SPCR_DIV8` uses 0010 = /8; documented in `docs/PERIPHERAL_AS_BUILT.md`; `sb_spif_div02/04/05` now expect the as-built values and pass |
| F4 | simple_spi | with SPE = 0 SCK idles low regardless of CPOL | pin monitor | observation; tests assert SS only after SPE |
| F5 | i2c_master | SCL period = 5·(PRER+1) + 6 clocks (clock-synchronisation stretch through the pad/sync path) | `i2c_mon` scl_per_min/max | observation; checker allows `dl..2·dl` and prints the excess |
| F7 | gpio_top | in-house map differs from the OpenCores GPIO spec rev 1.1: interrupts only for OE=1 pins (spec: inputs), OE resets to all ones, both edges, write-1-to-clear, no CTRL/PTRIG; `en_gpio` polarity opposite to io_mux's use (unconnected on the boards) | `sb_gpio_irq_spec` | **Waived, decision needed** |
| F8 | docs | UART spec says SCR is removed (RTL has it, software uses it); SPI spec says no SS (RTL has SS at +0x10) | spec text | recorded only |
| F9 | gpio_top | io_sel byte lanes wired to `sel[1]`/`sel[2]` instead of `sel[0]`/`sel[1]`: a byte store to byte 0 was dropped, a store to byte 1 wrote io_sel[7:0] and a store to byte 2 wrote io_sel[14:8]; full-word stores (all that software does today) were unaffected | `sb_gpio_iosel_byte` FAIL in `pv_gp_prefix` | **Fixed** |
| PTC | ptc | PWM period = LRC + 1 clocks, high = LRC − HRC (resolves the spec's ambiguity about the reset cycle) | `pwm_mon`, three settings a/b/c | recorded; `pwm_mon` accepts LRC or LRC+1 |

### 9.3 Findings in the test environment (models that would have lied)

| Item | Problem | Caught by |
|---|---|---|
| UART driver / monitor | changed and sampled on the same edge (Verilator NBA race) | hand vectors; driver now changes on negedge |
| UART golden | all-zero frame through the first stop bit must be BI+FE | hand vector (spec LSR[4]) |
| UART monitor | `valid` held during a break | unit TB |
| SPI monitor | `samp` queue declared in a loop not reset by Verilator | golden vectors |
| SPI fake master | period 5 vs 4 clocks | unit TB C4 |
| I2C OpenCores model | `mem[3:0]` (4 bytes) in the published model; as an unaddressed bystander it corrupts SDA (F6) | C3 cross-check; used only alone (`+i2c_ocref`) |
| GPIO checker | modelled commit after completion | `pv_gp`, fixed before trusting it |
| My 10-07 claim "SPI monitor dead" | grep error | retracted in §1 |

### 9.4 Hand vectors (spec-cited)

UART: 9 (8N1 0x55, 0x00, 7E1, 8O2, 5N1.5, stick 0/1, break, framing). SPI: 2 (mode 0 0xA5, mode 3).
I2C: 2 (one fully literal write with ACK). All in `scripts/vip_golden/*_golden.py --selftest`.

### 9.5 Blockers and open items

* **VCS**: license server rejects `VCS-BASE-COMPILE` ("Request rejected by filter") since 10-09; the
  planned VCS cross-run of the unit TBs is pending. Environment issue, not ours to fix.
* **Synopsys VIP** (I2C/SPI/APB SVT) is licensed but not installed; optional third opinion.
* F3 decided 2026-10-14: keep the RTL, document it (`docs/PERIPHERAL_AS_BUILT.md`).
* Decision for the owner: F7 (GPIO interrupt semantics).

### 9.6 Final regression

`regress_runs/pv_final_full`, 2026-10-09, `scripts/regress.py --suites all` on the final code
(uart FIFO fix F1/F2, gpio io_sel fix F9, all models and tests): **653 tests, 0 FAIL, 0 TIMEOUT.**

| Suite | Total | PASS | XFAIL | NOCHECK |
|---|---|---|---|---|
| act | 312 | 310 | 2 | |
| rvtests | 114 | 109 | 5 | |
| dv | 13 | 13 | | |
| dtest2 | 69 | 8 | | 61 |
| trapsafe | 10 | 10 | | |
| perif | 115 | 111 | 4 (F3 ×3, F7) | |
| sbfault | 14 | 14 | | |
| jtag, dhrystone, bootrom, sdboot (with S4), opensbi, xv6 | 6 | 6 | | |

The core-suite XFAILs are the pre-existing waivers (no Zacas/Sdtrig, misaligned traps, Sail has no PLIC).
