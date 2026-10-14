# Peripherals as built: where the RTL differs from, or adds to, the core specs

Written 2026-10-14. The specs are the OpenCores PDFs next to each core (paths below). Each item was
measured on the pins by the pin-level scoreboard (`docs/PERIPHERAL_VERIFICATION.md`, findings
F1-F9) on Verilator. Software should rely on this file over the PDFs where they disagree.
Clocks are in core clocks (`core_clk` = 81.25 MHz / 8 = 10.15625 MHz on the boards).

APB map: UART1 `0x2000_0000`, UART2 `0x2000_0080`, GPIO `0x2000_0100`, SPI-flash `0x2000_0200`,
SPI2 (SD) `0x2000_0280`, I2C `0x2000_0300`, PTC `0x2000_0400`. Registers are 32-bit aligned (spec
register n is at offset 4·n).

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
| 0x18, 0x1C | -- | | read back IO_SEL, writes ignored |

All registers take byte-lane writes (IO_SEL lanes fixed 2026-10-09, F9).

**Interrupts (F7, waived, decision open):**
* IS bit i is set on **either** edge of input i when IE[i] = 1 **and OE[i] = 1**. A pin
  configured as an input (OE = 0) never interrupts; the spec intends interrupts on inputs.
  `sb_gpio_irq_spec` (XFAIL) tests the spec behaviour.
* No CTRL / PTRIG registers (no edge-polarity select, no global enable).
* An edge in the same clock as a write to IS is lost (the clear and the set are exclusive).
* IRQ = OR of (IE & IS), PLIC source 3.

## PTC -- spec `src/soc/uncore/ptc/docs/ptc_spec.pdf` rev 0.2

* **PWM (resolves a spec ambiguity):** period = **LRC + 1** clocks, high time = **LRC − HRC**.
  Measured: (HRC, LRC) = (10, 40) → 30 high / 41 period; (1, 100) → 99 / 101; (50, 60) → 10 / 61.
