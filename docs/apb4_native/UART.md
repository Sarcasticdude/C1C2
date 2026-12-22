# UART (uart16550): Native APB4 Analysis

> **Update 2026-11-26 (Q8):** speculative or replayed MMIO loads can pop RBR or clear LSR/IIR/MSR bits twice or uselessly ([Q8_SPECULATIVE_MMIO.md](Q8_SPECULATIVE_MMIO.md)). This is independent of the bus front end, and the core fix is Phase 0 P0-2.

Status: analysis, 2026-11-26. Branch `linux_boot_apb`. No RTL is changed by this document.
Companion plan: [APB4_NATIVE_PLAN.md](APB4_NATIVE_PLAN.md).

## 1. Identity and provenance

| Item | Finding |
|---|---|
| Upstream | OpenCores `uart16550` (Gorban, Lampret, Mohor), rev 0.6. Reference copy on this machine: `/mnt/storage/cadence/downloads/extract/JASPER25.06.001/.../opencores/uart16550/rtl/` |
| Licence | GNU LGPL v2.1 or later (file headers). Silicon risk tracked as PDD OQ-33 and IPS-003 §9.1 |
| Our copy | `src/soc/uncore/uart/` (`uart_top.v`, `uart_wb.v`, `uart_regs.v`, `uart_transmitter.v`, `uart_receiver.v`, `uart_tfifo.v`, `uart_rfifo.v`, `raminfr.v`, `uart_sync_flops.v`, `uart_defines.v`) |
| In repo since | First commit `4d81f95`, already in its 8-bit-only form |
| Instances (FPGA SoC) | `uart16550_0` = UART1 (console, APB slot 0, `0x2000_0000`) at `src/soc/soc_top.sv:1403`; `uart16550_1` = UART2 (APB slot 1, `0x2000_0080`) at `src/soc/soc_top.sv:1435`. The CSP chip plans three (UART0/1/2, IPS-003) |

Differences from upstream:

| # | Difference | Where |
|---|---|---|
| D1 | **32-bit bus mode removed from the source.** No `DATA_BUS_WIDTH_8`, `UART_ADDR_WIDTH` or `UART_DATA_WIDTH` defines; register addresses are hard-coded `3'dN`. Upstream default is the 32-bit mode | `uart_defines.v:139-150` vs upstream `uart_defines.v:135-164` |
| D2 | Ports are 8-bit only: `wb_adr_i[2:0]`, `wb_dat_i/o[7:0]`, no `wb_sel_i`, no `wb_dat32_o` | `uart_top.v` port list, `uart_wb.v` |
| D3 | `uart_debug_if.v` (debug registers at 0x08/0x0C, 32-bit mode only) not vendored | `src/soc/uncore/uart/` listing |
| D4 | ACK FSM walks `1→2→3→0` (upstream `1→2`, then `2,3→0`): one more idle clock after each ACK | `uart_wb.v` FSM, upstream `uart_wb.v` "2,3:" case |
| D5 | F1/F2 (2026-10-09): RX overrun keeps the 16 queued bytes and drops the new one; THR write to a full TX FIFO is dropped. Upstream overwrote a queued entry | `uart_rfifo.v:195-275`, `uart_tfifo.v`; `docs/PERIPHERAL_AS_BUILT.md` |
| D6 | Local debug additions: `ILA_UARTINT` `mark_debug` attributes, `ViDBo` `tf_push` port, `PRESCALER_PRESET_HARD` option | `uart_top.v`, `uart_wb.v`, `uart_regs.v:505-575` |
| D7 | `raminfr.v` has an async reset on the RAM array (upstream has none) | `raminfr.v:106-113` |
| D8 | F3 (2026-12-11): the one-character THRE/TEMT blocking after a THR write into an empty FIFO is removed (`block_cnt`, `block_value`, `thre_set_en`); THRE = TX FIFO empty, as `UART_spec.pdf` states | `uart_regs.v`, `lsr5`/`lsr6`; §7 table, row "THRE delay removed" |
| D9 | F2 (2026-12-15), changed by DB-2 (2026-12-22): PE/FE/BI of a new top-of-FIFO character are not lost when an LSR read falls in the clock where the flag is set. Upstream cleared the bit in that clock and the flag was never shown. Since DB-2 the read in that clock returns the flag and clears it (D16); from F2 to DB-2 the flag was stored and shown one read later | `uart_regs.v`, LSR bits 2-4 |
| D10 | F4 (2026-12-15): LSR[7] = error character (PE/FE/BI) in the RX FIFO only. Upstream also set it on an overrun (`rf_error_bit \| rf_overrun`) | `uart_regs.v`, `lsr7` |
| D11 | F5 (2026-12-15): LSR[7] is also cleared by the RX FIFO reset (FCR[1]). Upstream cleared it by an LSR read only | `uart_regs.v`, `lsr7r` |
| D12 | F7 (2026-12-15): re-synchronisation after a framing error, as a 16550 does. If the stop bit is 0, the line is still 0 and a data or parity bit was 1 (so it cannot be a break), the character is pushed at once and the bad stop bit is taken as the start bit of the next character. Upstream waited in `sr_push` until the line went high. An all-zero character still waits for break detection or line high. `rf_push` is now also cleared in `sr_rec_prepare` | `uart_receiver.v`, `sr_push`, `maybe_break` |
| D13 | F9-a (2026-12-15): `int_o` is the OR of all pending interrupts, each with its own clear term. Upstream used a priority chain that gave 0 for one clock when the highest pending interrupt was cleared while a lower one was still pending | `uart_regs.v`, `int_o` |
| D14 | DB-1 (2026-12-22): LSR[7] is set when a character with PE/FE/BI enters the RX FIFO (`rf_error_push`, new `uart_rfifo` output `error_push`) and is cleared by an LSR read or FCR[1], as UART_spec says ("cleared upon reading from the register"). Upstream set it on a rise of "some error in the FIFO", so a new error character did not set it again while an older one was still in the FIFO. This replaces the N1 change of 2026-12-17 (bit kept at 1 until the error was reported, as the PC16550D does). Kept from N1: the push-and-pop case of `uart_rfifo` clears the flags of the popped slot | `uart_regs.v`, `lsr7r`; `uart_rfifo.v` |
| D15 | N3 (2026-12-17): PE/FE/BI are also set in the clock where a new character comes to the top of the RX FIFO (`rf_pop_d`). Upstream set them on a rise only, so the second of two error characters in a row never showed its flag after an LSR read of the first | `uart_regs.v`, LSR bits 2-4 |
| D16 | DB-2, DB-3 (2026-12-22): the value returned by an LSR read (`lsr_rd`) includes the set conditions of that clock for bits 2-4 (PE/FE/BI), 5 (THRE), 6 (TEMT) and 7. Upstream returned the registers, which are loaded one clock later, and a native APB read lands in that clock: 2 PCLK after an RBR read for the flags of the new top character, 2 PCLK after FCR[2] for THRE. The read in that clock also clears bits 2-4 and 7. The interrupt logic still uses the registers; its timing is unchanged | `uart_regs.v`, `lsr_rd` |
| D17 | DB-4 = F9-b (2026-12-22): `iir` is the priority encoding of the pending interrupts in the current clock (combinational). Upstream registered it, one clock later, so an IIR read 2 PCLK after an RBR read that removed the RDA interrupt still returned RDA and did not clear THRE. The THRE clear uses the same value, so the read that returns THRE clears it. `int_o` is still registered: IIR can show an interrupt one PCLK before `int_o` rises | `uart_regs.v`, `iir` |

ChipXPRT header notes recording D1-D4 were added to `uart_top.v`, `uart_wb.v` and `uart_defines.v` on 2026-11-26.

## 2. Bus modes

| Mode | Upstream | Our copy |
|---|---|---|
| 8-bit (`DATA_BUS_WIDTH_8`) | 3-bit address, 8-bit data, no `wb_sel_i` | **The only mode** (hard-wired) |
| 32-bit (upstream default) | 5-bit address; `wb_sel_i` picks the byte lane and the low 2 address bits; registers packed at byte offsets 0-7; `LITLE_ENDIAN` define for lane order; debug registers at 0x08/0x0C read with `sel = 1111` | Removed |

Decision (IPS-003 v0.3): keep the 8-bit build. The 32-bit mode packs registers at byte offsets 0-7 and would break `reg-shift = <2>`.

## 3. Wishbone front end (`uart_wb.v`)

```
APB ──► apb2wb_classic (DW=8) ──► uart_wb ──we_o/re_o, wb_adr_int, wb_dat8_i──► uart_regs
                                     ◄── wb_dat_o (registered) ◄── wb_dat8_o (combinational) ──┘
```

| Item | Behaviour |
|---|---|
| Input sampling | `wb_adr_is`, `wb_we_is`, `wb_cyc_is`, `wb_stb_is`, `wb_dat_is` are flops of the inputs, every clock |
| ACK | FSM state 0: if `stb_is & cyc_is`, set `wb_ack_o <= 1`, `wre <= 0`, go to 1. States 1, 2, 3: ACK 0. Back to 0 |
| Register strobes | `we_o = we_is & stb_is & cyc_is & wre`, `re_o = ~we_is & stb_is & cyc_is & wre`. `wre` is 1 only in state 0, so **each strobe is a 1-clock pulse per access** |
| Read data | `wb_dat_o <= wb_dat8_o` every clock (registered). `wb_dat8_o` is the combinational register mux in `uart_regs` (`uart_regs.v:410-423`), addressed by the sampled `wb_adr_is` |
| Write data | `wb_dat8_i = wb_dat_is` (sampled) |
| Error | None. `wb_err` does not exist; the adapter is wired with `.wb_err(1'b0)` (`soc_top.sv:1401`) |
| STB→ACK latency | **2 clocks**: STB rises in APB ACCESS cycle A; `stb_is` is 1 in A+1 (where `we_o`/`re_o` fire); `wb_ack_o` is 1 in A+2 |

The adapter (`apb2wb_classic.sv`) is combinational: `wb_stb = wb_cyc = psel & penable`, `pready = wb_ack`, write byte = lowest strobed byte of `PWDATA`, read = `{24'h0, wb_dat_i}`.

## 4. Register map as integrated

UART1 base `0x2000_0000`, UART2 base `0x2000_0080` (128 B slots). Register *n* at `base + 4n` (`PADDR[4:2]`). Offsets `0x20-0x7F` alias registers 0-7 (only `PADDR[4:2]` is decoded). Any access size works: a store writes the lowest strobed byte, a load returns the register zero-extended.

| Off | Name | Access | Reset | Side effect (must happen **once** per access) | RTL |
|---|---|---|---|---|---|
| 0x00 | RBR (DLAB=0) | R | — | **Pops the RX FIFO** (`rf_pop`, registered, 1 clock after `re_o`); resets the char-timeout counter; can clear LSR.DR | `uart_regs.v:426-437, 448` |
| 0x00 | THR (DLAB=0) | W | — | **Pushes the TX FIFO** (`tf_push`, registered; **held 1 for every clock `we_o` is 1**); clears LSR.THRE/TEMT and the THRE interrupt | `uart_regs.v:549-581, 449, 691, 702` |
| 0x00 | DLL (DLAB=1) | R/W | 0 | Write starts the divisor counter (`start_dlc`) | `uart_regs.v:561-570` |
| 0x04 | IER (DLAB=0) | R/W | 0 | — | `uart_regs.v:489-512` |
| 0x04 | DLM (DLAB=1) | R/W | 0 | — | same |
| 0x08 | IIR | R | 0xC1 | **Read clears a pending THRE interrupt** (`iir_read`) | `uart_regs.v:446`, THRE pending logic `uart_regs.v:843-847` |
| 0x08 | FCR | W | `fcr=11` | Bits 1/2 pulse RX/TX FIFO reset | `uart_regs.v:516-529` |
| 0x0C | LCR | R/W | 0x03 | Bit 7 = DLAB | `uart_regs.v:481-486` |
| 0x10 | MCR | R/W | 0 | — | `uart_regs.v:532-537` |
| 0x14 | LSR | R | 0x60 | **Read clears OE/PE/FE/BI/EI** (`lsr_mask`, rise-detected) | `uart_regs.v:445, 451-461, 645-680` |
| 0x18 | MSR | R | — | **Read clears the delta bits** (`msi_reset` pulse) | `uart_regs.v:447, 464-475` |
| 0x1C | SCR | R/W | 0 | — (present in RTL although the spec says removed, F8) | `uart_regs.v:541-546` |

How robust each side effect is to a strobe longer than 1 clock (matters for the front-end design):

| Strobe | If held N > 1 clocks |
|---|---|
| THR write (`tf_push`) | **Pushes up to N times** (set every clock `we` is high). Must be single-cycle |
| RBR read (`rf_pop`) | Pops every *other* clock (`if (rf_pop) rf_pop <= 0`). Must be single-cycle |
| LSR read | Safe (rise-detected) |
| IIR, MSR read | Effectively safe (re-clearing a cleared flag) |
| FCR write | Safe (reset pulses are level while written) |

Data-timing facts that a zero-wait front end relies on:

- The register read mux is combinational from the address (`uart_regs.v:410-423`).
- The RX FIFO RAM has an asynchronous read port (`raminfr.v:116`), and `uart_rfifo.v:295-296` says `data_out` is "only valid one clock after pop".
- `rf_pop` is registered, so the pop lands 1 clock after the read strobe. The next RBR read must be at least 2 clocks later. APB guarantees this (SETUP + ACCESS).

## 5. Integration (`src/soc/soc_top.sv`)

| Item | UART1 | UART2 |
|---|---|---|
| Adapter | `apb_uart1`, `#(.DW(8), .ADR_LO(2), .ADR_W(3))`, `soc_top.sv:1395` | `apb_uart2`, same params, `soc_top.sv:1130` |
| Clock / reset | `wb_clk_i = clk` (PCLK = core/bus clock on FPGA; 62.5 MHz `clk_apb` on CSP); `wb_rst_i = wb_rst` (active high) | same |
| Interrupt | `int_o → uart1_irq` → PLIC source (`soc_top.sv:1804`, list `{uart2_irq, uart1_irq, …}`) | `uart2_irq` |
| Pads | `stx_pad_o → o_uart1_tx`, `srx_pad_i ← i_uart1_rx`; RTS/DTR unconnected; CTS/DSR/RI/DCD tied 0 | TX/RX on GPIO pins 6/7 per `PERIPHERAL_VERIFICATION.md` |
| TB dependencies | `tb_mig_top.sv:499-501` (`[UART1_WR]` trace) and `:2149-2191` (console decoder) probe `DUT.uart1_wb_stb/we/cyc/ack/adr/dat_o`. `tb_mig_top.sv:3336-3338, 3660` poke/force `DUT.uart16550_0.regs.dl/lcr/enable` | — |
| Scoreboard | `src/tb/periph_vip/periph_sb.sv` taps **APB** (`psel/penable/pready/paddr/pwdata/prdata`), not Wishbone, so it is independent of the front end | same |

## 6. Current APB timing

| Cycle | APB | Wishbone / core |
|---|---|---|
| S | SETUP (`psel=1, penable=0`) | STB 0 |
| A | ACCESS, `pready=0` | STB 1 |
| A+1 | ACCESS, `pready=0` | `stb_is=1`, **`we_o`/`re_o` pulse**, `wb_dat_o` captures the read data |
| A+2 | ACCESS, `pready=1` | `wb_ack_o=1` → transfer ends |

**4 PCLK per access, read or write** (APB minimum is 2). The FSM then sits in states 2/3. A back-to-back transfer is still safe: the next STB is sampled in state 0 at the earliest.

## 7. Native APB4 conversion

### What changes and what stays

| Keep unchanged | Replace |
|---|---|
| `uart_regs.v`, `uart_transmitter.v`, `uart_receiver.v`, FIFOs, `raminfr.v`, `uart_sync_flops.v`, `uart_defines.v` (all LGPL core) | `uart_wb.v` (front end) and the `apb2wb_classic` instance |
| Register map, offsets, reset values, interrupt | `uart_top.v` → new top that instantiates `uart_regs` directly (keep instance name `regs`) |

### Proposed front end (`uart_apb.sv`, in-house, permissive licence, separate file)

```systemverilog
// Zero-wait APB4 completer for uart_regs. One ACCESS cycle per transfer.
wire access = psel & penable;                 // pready = 1, so ACCESS is exactly 1 clock
assign we_o   = access &  pwrite;             // 1-clock pulse: one tf_push / one register write
assign re_o   = access & ~pwrite;             // 1-clock pulse: one rf_pop / one clear-on-read
assign adr    = paddr[4:2];
assign dat8_i = pstrb[0] ? pwdata[7:0]  : pstrb[1] ? pwdata[15:8] :
                pstrb[2] ? pwdata[23:16]: pstrb[3] ? pwdata[31:24] : pwdata[7:0];
assign prdata = {24'h0, dat8_o};              // combinational from uart_regs' read mux
assign pready = 1'b1;
assign pslverr = 1'b0;
```

| Topic | Decision |
|---|---|
| Write commit | `psel & penable & pwrite`. With `pready = 1` this is exactly 1 clock, so `tf_push` fires once |
| Side-effect reads | `psel & penable & ~pwrite`. 1 clock, so `rf_pop`, IIR/LSR/MSR clears fire once. Read data is taken in the same cycle, before the registered pop lands |
| `prdata` | Combinational from the read mux, valid in the `pready` cycle. Path: `paddr` (flop in the bridge) → 8:1 mux → `prdata` → decoder mux → bridge flop. Short at 62.5 MHz |
| Write data hold (F1, 2026-12-10) | `tf_push` is a flop in `uart_regs`, and `uart_transmitter` stores `wb_dat_i` in the `tf_push` clock, i.e. the clock **after** ACCESS. `uart_wb` held the byte in `wb_dat_is`; the first `uart_apb` (sketch above) did not, so the FIFO took whatever the bus carried one clock later: the next write's byte on back-to-back writes, byte 0 when the master drives `PSTRB = 0000` on the idle bus. Fix in `uart_apb.sv`: `dat8_q` captures `dat8_i` in the write ACCESS cycle; `uart_regs.wb_dat_i = (access & pwrite) ? dat8_i : dat8_q`. `uart_regs` unchanged. In the SoC the bridge holds `PWDATA/PSTRB` after a transfer, except for a 64-bit store with strobes in both halves (THR + IER word), which pushed the high word's byte. Benches: `tb_uart_apb_thr.sv` (directed), `tb_periph_ab_uart.sv` (now inverts `PWDATA/PSTRB` after every transfer) |
| THRE delay removed (F3, 2026-12-11) | Upstream `uart_regs` loaded `block_cnt` with about one character time (minus the stop bit) on a THR write that found THRE = 1, and forced LSR.THRE, LSR.TEMT and so the THRE interrupt to 0 until it expired. `UART_spec.pdf` says THRE = 1 when the transmitter FIFO is empty. `block_cnt` / `block_value` / `thre_set_en` are removed: `lsr5 = (tf_count == 0) & ~tf_push`, `lsr6 = lsr5 & (tstate == idle)`. A THR write still clears THRE/TEMT at once (`fifo_write`); THRE returns when the byte has moved to the shift register (2-3 baud16 ticks with an idle transmitter), TEMT when the character is out. `~tf_push` covers the clock in which a written byte is on its way into the FIFO. This is a change to the shared core: both UARTs and the Wishbone debug build. With divisor 0 the transmitter never pops, so THRE still stays 0 after the first write (see `SD_BOOT_PLAN.md`). Bench: `tb_uart_apb_thr.sv` step 5 |
| 16550 behaviour fixes (2026-12-15 to 2026-12-22) | From the verification reports of 2026-12-14 (F2, F4, F5, F7, F9-a) and 2026-12-21 (DB-1, DB-2, DB-3, DB-4); deviations D9-D17. Each was reproduced before the fix and is checked by `src/tb/apb/tb_uart_apb_rx16550.sv` (run by `tests/unit/apb/run_ab.sh`). N3 (found on the design side) was fixed on 2026-12-17. F6 (break gives BI without FE) is closed: UART_spec does not require FE and the VIP no longer checks it. No finding is open. |
| PSTRB | Keep today's rule (lowest strobed byte). A store with `PSTRB = 0` cannot happen: the bridge sends no APB write for an all-zero nibble (`axi_apb_bridge.sv` header) |
| PSLVERR | Always 0, same as today. Do **not** add errors for the `0x20-0x7F` alias range: `PSLVERR` becomes an AXI SLVERR and an access fault, which is software-visible. The UART2 RS-485 `RS485_CTRL` at +0x40 (CSP) needs the alias range anyway |
| PPROT | Ignored (application-zone peripheral, IPS-003 §7) |
| Wait states | None needed. `pready = 1` |
| Cycles after | **2 PCLK** per access (from 4) |
| Software-visible change | None intended: same offsets, widths, reset values, side effects, IRQ. Only latency changes |

### Behaviour changes to check (not visible to correct software, but the tests must prove it)

1. **Inputs are no longer sampled.** `we_o`/`re_o` and the data come straight from APB flops, one clock earlier relative to the core's internal state. Back-to-back hazards:
   - RBR → RBR: pop registered at the end of ACCESS; the next ACCESS is ≥ 2 clocks later (SETUP between). The new FIFO head is visible. Zero margin: covered by test N3.
   - RBR → LSR: `lsr0r` (DR) is updated from `rf_pop`, same timing as above.
   - THR → LSR: LSR.THRE clears on `fifo_write` (same clock as `we_o`). Visible in the next ACCESS.
2. **Upstream FSM dead time gone.** States 1-3 gave ≥ 3 idle clocks after every access; native gives 1 (the SETUP). No `uart_regs` logic was found that needs more than 1 idle clock. N3 covers it.
3. **`lsr_mask` rise detect:** `lsr_mask_condition` now falls in each SETUP cycle, so back-to-back LSR reads each clear the error bits. Same as today.

### TB and tooling impact

- The console decoder and `[UART1_WR]` trace in `tb_mig_top.sv` probe `DUT.uart1_wb_*`. Keep `uart1_wb_adr/dat_o/we/cyc/stb/ack` as wires in `soc_top.sv` driven from the native front end (`stb = cyc = psel & penable`, `ack = access`), or move the decoder to the APB tap. **Keeping the wires is lower risk.**
- Keep the hierarchy `uart16550_0.regs` so the `tb_mig_top.sv:3336-3338, 3660` pokes still resolve.

### Effort and risk

- About 2 days: front end + top (½ day), `soc_top` define switch (½ day), regressions (1 day).
- **Risk: medium**, the highest of the peripherals, because RBR, THR, IIR, LSR and MSR all have access side effects. The other cores have at most two.

## 8. Verification

Existing (must pass unchanged before and after):

| Test | Path | Covers |
|---|---|---|
| APB bridge unit test + lint | `tests/unit/apb/run.sh` | Bridge, decoder, adapters (lint) |
| APB directed suite | `tests/directed/perif/apb_*.S`: `apb_uart1_loopback`, `apb_uart2_loopback`, `apb_uart1_txovr`, `apb_uart2_txovr`, `apb_reg_sweep`, `apb_lane_sweep`, `apb_b2b`, `apb_irq`, `apb_decode_map`, `apb_hole_fault`, `apb_load_after_store` | Register access, lane behaviour, back-to-back, IRQ, map |
| Scoreboard suite U1-U6 | `tests/directed/perif/sb_u*.S`, `src/tb/periph_vip/` (`periph_sb.sv`, `uart_pin_mon.sv`, `uart_pin_drv.sv`) | TX/RX all bytes, formats, errors, IRQs, external loopback; fault injection 14/14 |
| `mmio_bus_test` | (perif suite) | Zero-extended reads (`lwu` of SCR) |
| Boot | OpenSBI + Linux on UART1 (sim and FPGA) | Driver-level |

New tests for the conversion:

| ID | Test | Checks |
|---|---|---|
| N1 | APB protocol | `apb_checker.sv` bound on the UART slot: `pready` = 1, `prdata` stable/valid in the `pready` cycle |
| N2 | Single-shot side effects | Formal or SVA: exactly one `tf_push` per THR write transfer, one `rf_pop` per RBR read transfer, one `lsr_mask` per LSR read |
| N3 | Back-to-back stress | `apb_b2b`-style: RBR,RBR,…; RBR,LSR; THR×17 (full FIFO, F2); LSR,LSR with errors pending; IIR read during THRE |
| N4 | A/B equivalence | Run the U1-U6 and `apb_uart*` suites with `APB_NATIVE_UART` off and on. Identical `[SB]` and console output |
| N5 | Linux boot | Console through to login prompt with the native UART1 |

## 9. Open questions for a human

1. Keep the `uart1_wb_*` probe wires in `soc_top.sv` (low risk), or move the TB console decoder to the APB tap?
2. Licence: the new front end `uart_apb.sv` would be a separate in-house file. Does that help the OQ-33 position, or is the clean-room 16550 (IPS-003 §9.1 option b) going ahead anyway? If the clean-room core goes ahead, it should be native APB4 from the start, and this conversion is FPGA-only.
3. Should D4 (the extra FSM state) and D7 (RAM reset) be recorded as F-numbers in `PERIPHERAL_AS_BUILT.md`?
