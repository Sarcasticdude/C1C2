# AXKU5 bitstream: build files and pin assignments

Board: Alinx AXKU5 V1.1, `xcku5p-ffvb676-2-i`, 2 GB DDR4. Tools: Vivado 2018.2.

## Build

```bash
cd /home/ali/yocto_ACT/Concordia-2-axku5
scripts/build_axku5.sh
```

| Output | Path |
|---|---|
| Bitstream | `src/out_axku5/soc_top_synth_wrapper_y2.bit` |
| Status (check this first) | `src/out_axku5_status.log`: expect `critical defines OK` and `BIT OK` |
| Full log | `src/out_axku5_build.log` |

Board-tested bitstream: `src/out_axku5_fix/soc_top_synth_wrapper_y2.bit` (`d3abb18f`).
To program and boot it, see `docs/SD_BOOT_HOWTO.md`.

## Files

| File | Role |
|---|---|
| `scripts/build_axku5.sh` | Entry point: creates the DDR4 IP if missing, runs Vivado, checks the defines |
| `wrap_axku5.tcl` | Build settings: RTL fix flags, `BOARD_AXKU5`, `LSU_QL_TRAPSAFE`, output dir |
| `run_synthesis_y2.tcl` | Synthesis: picks the part, the AXKU5 top and the DDR4 IP when `BOARD_AXKU5=1` |
| `run_synth_then_impl_y2.tcl` | Implementation: clocks, CDC and reset-sync constraints, bitstream |
| `src/axku5/soc_top_synth_wrapper_axku5.sv` | Board top: ports, MMCME4 core clock (200 MHz × 6.5 / 128 = 10.15625 MHz) |
| `src/axku5/axku5_pins.xdc` | Pin assignments (below) |
| `src/axku5/create_ddr4_ip.tcl` | Creates the DDR4 IP in `src/axku5/ip/` (generated, not in git) |
| `src/soc/soc_top.sv` | SoC; the `DDR4_AXKU5` define swaps the Nexys MIG for the DDR4 IP |
| `scripts/program_axku5.tcl` | JTAG programming (cable `210512180081`) |
| `board/axku5/board_files/` | Vivado board file (GUI only; the scripted build does not need it) |

## Pin assignments

**Clock, reset, UART, LEDs, SD** (LVCMOS33 except the clock)

| Signal | Pin | Bank | Notes |
|---|---|---|---|
| `c0_sys_clk_p` / `_n` | K22 / K23 | 66 | 200 MHz differential, DIFF_SSTL12 |
| `CPU_RESETN` | J14 | 87 | KEY1, active low |
| `o_uart_tx` / `i_uart_rx` | AD15 / AE15 | 84 | CP2102 USB-UART, 57600 8N1 |
| `LED[0..3]` | J12, H14, F13, H12 | 87 | LED1–LED4, active high |
| `sd_sck` (CLK) | Y13 | 84 | SD in SPI mode |
| `sd_cmd` (MOSI) | AA13 | 84 | |
| `sd_dat0` (MISO) | W13 | 84 | pull-up |
| `sd_dat3` (CS) | AF14 | 84 | |
| `sd_cd` | AD14 | 84 | card detect, pull-up |

**DDR4** (data bank 67, address/command bank 66; I/O standards come from the IP)

| Byte lane | DQ (bit 0 → 7) | DM | DQS t / c |
|---|---|---|---|
| 0 (DQ0–7) | C16 G16 D15 G17 H17 H16 D16 E15 | G15 | E16 / E17 |
| 1 (DQ8–15) | B19 C17 B20 B15 A19 A15 A20 B17 | C18 | A17 / A18 |
| 2 (DQ16–23) | G20 D19 D20 F19 G21 E18 D18 F18 | H18 | F20 / E20 |
| 3 (DQ24–31) | C23 C22 A24 B22 A25 D21 B24 E21 | A22 | C21 / B21 |

| Signal | Pins |
|---|---|
| `adr[0..13]` | D26 D25 E26 C24 C26 F24 M26 B25 G26 B26 E25 H26 D23 F25 |
| `adr[14]` WE_n / `[15]` CAS_n / `[16]` RAS_n | K25 / E23 / F22 |
| `ba[0..1]`, `bg[0]` | M25 F23, K26 |
| `act_n`, `cs_n`, `cke`, `odt`, `reset_n` | J26, D24, L24, H24, L25 |
| `ck_t` / `ck_c` | G24 / G25 |

All pins were checked against the package in Vivado. The full DDR4 pinout passed
calibration on the board (example design: CAL PASS, 0 PRBS errors).

## DDR4 IP settings

DDR4-1600 (1250 ps), 200 MHz input clock, 32-bit components, CL 11 / CWL 9. AXI: 64-bit data,
6-bit ID, no narrow bursts. Memory part `MT40A512M16HA-075E` stands in for the board's
`MT40A512M16LY-062E`, which Vivado 2018.2 does not list (same 8 Gb ×16 layout, slower timings).

## Pitfalls

- **New RTL flag:** set it in `wrap_axku5.tcl` and add a matching `lappend DEFINES` line in
  `run_synthesis_y2.tcl`. Without that line the flag is silently left out of the bitstream.
  `build_axku5.sh` reports any critical define that is missing.
- **Core clock:** keep 10.15625 MHz. The device tree, OpenSBI, stage 1 and the boot ROM all
  assume it. `AXKU5_CORE_CDIV` is for fmax probing only.
- **Hold check:** `HOLD_CLEAN_GATE` is 0 for AXKU5. Reported hold slack includes an extra
  0.30 ns guard, so the real margin is positive.
- **DDR4 IP:** to regenerate it, delete `src/axku5/ip/` and rerun the build. Don't do this
  while another build is running; both use the same IP folder.
