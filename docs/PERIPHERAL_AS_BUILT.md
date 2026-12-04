# Peripherals as built: where the RTL differs from, or adds to, the core specs

Written 2026-10-14, updated 2026-11-26 (APB4 Phase 0: F10-F12, error responses) and 2026-12-04
(native APB4 front ends). The specs are the
OpenCores PDFs next to each core (paths below). Each item was measured on the pins by the pin-level
scoreboard (`docs/PERIPHERAL_VERIFICATION.md`, findings F1-F9) or by the directed tests named, on
Verilator. Software should rely on this file over the PDFs where they disagree.
Clocks are in core clocks (`core_clk` = 81.25 MHz / 8 = 10.15625 MHz on the boards).

APB map: UART1 `0x2000_0000`, UART2 `0x2000_0080`, GPIO `0x2000_0100`, SPI-flash `0x2000_0200`,
SPI2 (SD) `0x2000_0280`, I2C `0x2000_0300`, PTC `0x2000_0400`. Registers are 32-bit aligned (spec
register n is at offset 4·n).

## Error responses (PSLVERR), all peripherals -- since 2026-11-26

Each APB slot has an `apb_slot_port` (`src/soc/apb/apb_slot_port.sv`) that checks every access
against the rules in `src/soc/apb/apb_err_pkg.sv`
(`docs/apb4_native/PHASE0_PREP_PLAN.md` §4.2). An illegal access never reaches the peripheral,
so it changes no state, and it is answered with PSLVERR (AXI SLVERR):

| Class | Illegal access |
|---|---|
| C1 | an offset that is not a defined register: register aliases (UART/SPI/I2C/GPIO offsets ≥ 0x20, PTC ≥ 0x10), GPIO `0x18/0x1C`, SPI `0x14-0x1C`, I2C `0x14/0x18/0x1C`, PLIC holes and contexts ≥ 2 |
| C2 | a write to a read-only register: UART LSR/MSR, GPIO IN, the SPI2 burst window, PLIC pending |
| C4 | a PTC write that is not a full 32-bit word |
| C7 | (only with `CX_APB_PROT_CHECK`) an unprivileged access, PPROT[0] = 0 |

What software sees:
* **Loads:** a load access fault (mcause 5), mtval = the address (F12).
* **Stores:** the write is dropped, **but no trap is taken**: uncached stores reach the bus only
  after they commit, so the core cannot report a store error precisely. Do not rely on a store
  fault; read the error-capture registers below instead.
* **Holes** (an address in the APB window that no slot decodes, e.g. `0x2000_0600`): the core's
  PMA (`adrdecs.sv`) has no region there, so loads **and stores** take a precise access fault
  (mcause 5 / 7) before the bus.
* `CX_APB_ERR_MODE` (`src/soc/apb/periph_cfg.svh`): 2 enforce (default), 1 shadow (logged in
  simulation only, behaves as before), 0 off.
* Before 2026-11-26 every one of these accesses answered OK: aliases read the aliased register,
  read-only writes were ignored, and a PTC byte write wrote the whole word with undefined lanes.

### Error-capture registers (BL-01, since 2026-12-04)

`src/soc/apb/apb_err_cap.sv`, APB slot 8 at **`0x2000_0700`** (256 B; a PMA region of its own in
`adrdecs.sv`, `ERRCAP_*` in `config.vh`). It records the **first** APB transfer that ends with
PSLVERR, from any slot (including its own) or a decoder hole, read or write. Reset by `wb_rst`.

| Offset | Register | Fields |
|---|---|---|
| 0x00 | STATUS (W1C) | [0] VALID: an error was captured (W1C also clears ADDR/INFO); [1] OVERFLOW: another error came while VALID |
| 0x04 | ADDR (RO) | PADDR of the captured transfer |
| 0x08 | INFO (RO) | [0] WRITE; [6:4] CLASS: 1 C1, 2 C2, 3 DECERR, 4 C4, 5 DEV (the device's own PSLVERR), 7 C7; [10:8] PPROT; [15:12] PSTRB; [19:16] SLOT (0-8, 0xF = hole) |

Other offsets are C1 and writes to ADDR/INFO are C2 (and are captured themselves). While VALID = 1
a new error only sets OVERFLOW, so ADDR/INFO always describe the first error since the last clear.
DECERR is only reachable by a bus master other than the core (the core's PMA faults holes first).
There is no interrupt (option C in `docs/apb4_native/BUG_FIX_PLAN.md` §6, not built): poll it, e.g.
after a driver's probe or from a periodic check. Tests: `apb_err_cap` (scan S5), unit bench
`tb_apb_err_cap` (`tests/unit/apb/run.sh`).

## Native APB4 front ends -- since 2026-12-04

UART1/2, GPIO, SPI-flash, SPI2 and I2C, and the PLIC, are APB4 completers in their own right
(`src/soc/apb/periph/*_apb.*`, `docs/apb4_native/APB4_NATIVE_PLAN.md`). The register cores are
unchanged; only the bus front end was replaced. Software sees no change apart from speed:

| Peripheral | PCLK per register access, before -> now |
|---|---|
| UART | 4 -> 2 |
| GPIO, SPI, I2C | 3 -> 2 |
| PLIC | 2 -> 2 |
| PTC | 2 (still on the Wishbone path; replaced by IPS-019 on the chip) |

* Every register side effect (UART THR push / RBR pop / IIR-LSR-MSR clear, SPI SPDR push/pop,
  SPSR W1C, GPIO IS W1C, I2C command, PLIC claim/complete) fires exactly once, in the APB ACCESS
  cycle. The A/B benches (`tests/unit/apb/run_ab.sh`) compare each front end with the old
  Wishbone path transaction by transaction; the UART bench is cycle-aligned.
* The SPI2 burst window (+0x20) keeps the silicon-proven per-byte sequence and timing.
* `+define+CX_PERIPH_BUS_WB` (all) or `CX_<P>_BUS_WB` (one) restores the Wishbone path, e.g.
  to bisect a problem (`docs/BITSTREAM_DEFINES.md`).

## Peripheral reads and interrupts (core fix F11, 2026-11-26)

An uncached read has its side effect at the peripheral (RBR/SPDR pop, LSR/IIR/MSR clear, PLIC
claim). Before F11, an interrupt taken while such a load was waiting or completing squashed it
after the read had reached the bus, and the load then ran again: the side effect happened twice
(a lost UART byte, a lost PLIC claim that left the source wedged). Fixed in
`src/soc/core/data_path.sv` (`UC_RD_INT_GUARD`, on by default; `+define+NO_UC_RD_INT_GUARD`
disables it for comparison). Tests: `q8_uart_csr_replay`, `q8_plic_csr_replay` (perif suite).
Details: `docs/apb4_native/Q8_SPECULATIVE_MMIO.md`.

## SPI (simple_spi) -- spec `src/soc/uncore/spi/docs/simple_spi.pdf` rev 0.1

**SCK divider (finding F3, decided 2026-10-14: keep the RTL).** One SCK period is 2·(clkcnt+1)
core clocks, with clkcnt loaded from `espr = {SPER[1:0], SPCR[1:0]}`:

| espr | as built | datasheet §3.5.2 | |
|---|---|---|---|
| 0000 | /2 | /2 | |
| 0001 | /4 | /4 | |
| **0010** | **/8** | /16 | differs |
| 0011 | /32 | /32 | |
| **0100** | **/64** | /8 | differs |
| **0101** | **/16** | /64 | differs |
| 0110 | /128 | /128 | |
| 0111 | /256 | /256 | |
| 1000 | /512 | /512 | |
| 1001 | /1024 | /1024 | |
| 1010 | /2048 | /2048 | |
| 1011 | /4096 | /4096 | |
| 11xx | /8192 | -- | not in the datasheet (clkcnt 0xFFF) |

Software that depends on it: stage 1 `SPCR_DIV8` (espr 0010, 1.27 MHz for the SD data phase).
Stage 0 uses 0011 (/32) and 0000 (/2), the same in both tables. Guarded by `sb_spif_div00..11`
(perif suite), which measure the SCK period on the pin.

* **SCK while disabled (F4):** with SPCR.SPE = 0, SCK is driven low whatever CPOL is. In modes 2/3
  the line goes high only once SPE is set, so set SPE (and the mode) **before** asserting SS,
  otherwise a slave sees a spurious edge.
* **Slave select (F8):** the datasheet says the core has no SS; the RTL has an SS register at
  offset `0x10` (register 4, `ss_o`, read-back), which drives the SS pin through io_mux.
* Writing SPCR with SPE = 0 resets both FIFOs and the state machine (stage 1 `spi_reset()` uses it).
* **Empty / full FIFO (B2, upstream behaviour, kept 2026-11-26):** reading SPDR with the RX FIFO
  empty still pops and corrupts the FIFO pointers (SPSR then reads 0x04); writing SPDR with the TX
  FIFO full sets WCOL **and** overwrites a queued entry. Poll SPSR (RFEMPTY / WFFULL) first, as
  stage 0/1 do.
* **SPI2 burst window (B3):** the 16-bit burst watchdog counts the whole 8-byte burst, so a burst
  at a divider of /1024 or slower always returns all-ones. Use /512 or faster (stage 1 uses /2).
* **Interrupt gated with SPE (BL-06, ChipXPRT change, 2026-12-04):** `inta_o = SPIF & SPIE & SPE`
  (upstream: `SPIF & SPIE`). Upstream, an SPCR write that set SPIE while clearing SPE, with SPIF
  set, raised `inta_o` for one clock, which the PLIC latched as an interrupt with nothing in SPSR.
  With SPE = 0 SPIF is cleared anyway, so the gate removes only that glitch. Guarded by
  `apb_spi_irq_glitch` (scan S5) and the TB monitor `irq_pulse_mon` (any PLIC input high for
  fewer than 2 clocks).

## UART (uart16550) -- spec `src/soc/uncore/uart/docs/UART_spec.pdf` rev 0.6

* **Scratch register (F8):** the spec says SCR is removed; the RTL has it at register 7 (`+0x1C`),
  read/write, and software uses it.
* **FIFO full (F1/F2, fixed 2026-10-09):** RX overrun keeps the 16 characters already in the FIFO
  and drops the new one (LSR.OE set), as the spec says. A THR write to a full TX FIFO is dropped;
  the 16 queued characters are sent unchanged. Before the fix both cases overwrote a queued entry.
* Break: a line held low for at least one frame gives one 0x00 character with LSR.BI and LSR.FE.
* Baud = core_clk / (16·DL).

## I2C (i2c_master) -- spec `src/soc/uncore/i2c/doc/i2c_specs.pdf` rev 0.8

* **SCL period (F5):** longer than the spec's 5·(PRER+1). After releasing SCL the bit controller
  holds the phase until it sees SCL high through its input synchroniser and filter (clock
  synchronisation / stretching, `slave_wait` in `rtl/i2c_master_bit_ctrl.v`). Measured:
  PRER = 4, nominal 25, actual **31** core clocks (+6). Measured at this one setting only; size
  PRER for the wanted maximum rate, not the exact one.
* **Reset (BL-02, 2026-12-04):** the I2C now resets on `wb_rst = ~reset_n | dbg_ndmreset`
  (synchronous, `wb_rst_i` / `rst`), like every other peripheral; `arst_i` stays on `reset_n`.
  Before, a debugger's "reset the system" (DMCONTROL.ndmreset) left PRER, CTR and the command
  state running. Guarded by `apb_i2c_ndmreset` (`+ndm_pulse_i2c`: the TB pulses ndmreset and
  checks PRER = 0xFFFF).
* **Bus recovery after any reset (software):** a reset of the master in the middle of a transfer
  (power-on, ndmreset) can leave a slave driving SDA low. Software must recover the bus after
  every reset before the first transfer: if SDA is low, clock SCL up to 9 times until the slave
  releases SDA, then send a STOP. The core has no recovery command; use the GPIO/pinmux to drive
  SCL by hand, or issue a START + STOP and check SR.AL / SR.BUSY.

## GPIO (gpio_top, in-house) -- reference spec `src/soc/uncore/gpio/docs/gpio_spec.pdf` rev 1.1

`gpio_top.sv` is an in-house rewrite, not the OpenCores core. Its map:

| Offset | Register | Reset | Notes |
|---|---|---|---|
| 0x00 | IN | -- | pins after a 2-flop synchroniser |
| 0x04 | OUT | 0 | drives `o_gpio` |
| 0x08 | OE | `0xFFFF_FFFF` | drives `en_gpio`, 1 = output |
| 0x0C | IO_SEL | `0x7FFF` | bits 0..14: 1 = pin belongs to a peripheral via io_mux, 0 = GPIO. Bits 15..31 are always GPIO |
| 0x10 | IE | 0 | interrupt enable |
| 0x14 | IS | 0 | interrupt status, write 1 to clear |
| 0x18, 0x1C | -- | | PSLVERR (C1). Before 2026-11-26: read back IO_SEL, writes ignored |

All registers take byte-lane writes (IO_SEL lanes fixed 2026-10-09, F9).

**Interrupts (F7, waived, decision open):**
* IS bit i is set on **either** edge of input i when IE[i] = 1 **and OE[i] = 1**. A pin
  configured as an input (OE = 0) never interrupts; the spec intends interrupts on inputs.
  `sb_gpio_irq_spec` (XFAIL) tests the spec behaviour.
* No CTRL / PTRIG registers (no edge-polarity select, no global enable).
* An edge in the same clock as a write to IS is lost (the clear and the set are exclusive).
* **IS latching after an access at offset 0x14 (F10, fixed 2026-11-26):** the write-1-to-clear
  branch was selected by the address alone. PADDR keeps its last value between transfers and goes
  to every slave, so after any APB access at offset 0x14 (UART LSR polling, a GPIO IS read, PLIC
  priority[5]) IS stopped latching edges until the bus moved elsewhere. Now qualified with the
  write. Tests: `apb_gpio_is_parked`, `apb_gpio_is_parked_plic` (both failed before the fix).
* IRQ = OR of (IE & IS), PLIC source 3.

## PTC -- spec `src/soc/uncore/ptc/docs/ptc_spec.pdf` rev 0.2

* **32-bit writes only:** a byte or halfword write gets PSLVERR and is dropped (C4). Before
  2026-11-26 the adapter forced all byte strobes on, so a narrow write wrote the whole word with
  undefined upper lanes.

* **PWM (resolves a spec ambiguity):** period = **LRC + 1** clocks, high time = **LRC − HRC**.
  Measured: (HRC, LRC) = (10, 40) → 30 high / 41 period; (1, 100) → 99 / 101; (50, 60) → 10 / 61.
