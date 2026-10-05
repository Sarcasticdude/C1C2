# Pre-build verification: UART-on-AXI + SPI burst read

**Date:** 2026-10-01
**Goal:** one bitstream carrying two independent fixes, verified hard enough
that a failed 70-minute build is not how we find a problem.

Both changes apply the *same already-proven remedy*: give the peripheral its own
AXI front end instead of the shared pipelined→classic Wishbone bridge. That
bridge is where hw071 lives, and `spi2_axi.sv` already proved on silicon that a
dedicated FSM cures it.

---

## 1. What is being changed

| Change | Why | Evidence it is needed |
|---|---|---|
| UART1 → AXI slave 4 (`uart_axi.sv`) | every WB write reaches the register with **zero data** | LCR holds reset value `0x03`; writing `0x83` leaves it reading `0x00`. Reads perfect (`IIR=c1 LCR=03 LSR=60`). MCR (`addr[2]=0`) fails identically to LCR (`addr[2]=1`), so not the swizzle. SCR probe reads `a5` in sim, `00` on silicon. |
| SPI burst read at `0x200002A0` | byte path is **580 core cycles/byte** vs **16** of wire time | measured on silicon: 12.6 MB of kernel in ~720 s = 17.5 KB/s → 40.5 MB in ~40 min, no better than the JTAG load it replaces. Wire limit for the same payload is 67 s. |

---

## 2. Bugs caught during verification (each would have cost a build)

**`NoAddrRules` was still 3.** `AddrMap` became `'{UART, SPI2, ROM, DRAM}` →
`AddrMap[3]=UART`, but `xbar_cfg.NoAddrRules` was left at `32'd3`, so the
crossbar would read only `addr_map_i[2:0] = {SPI2, ROM, DRAM}` and **silently
drop the UART rule**. `0x20000000` would fall through to the default Wishbone
port and the bitstream would contain the fix while never using it — the
"correct logic, never connected" class. Fixed to `32'd4`.

**The RFEMPTY stale-byte race.** `simple_spi.sv` pops the RX FIFO with
`rfre = wb_acc & (adr_i==2) & ack_o & ~we_i` — on the **ACK cycle** — and
`fifo4`'s read pointer only advances on the next edge, so `RFEMPTY` still reads
0 for one cycle afterwards. Software never sees that window because ~190 core
cycles separate its MMIO accesses; a hardware loop polling the next cycle would
latch the stale byte and corrupt **exactly one byte in eight** — which still
parses a GPT and still "boots". The FSM therefore waits for `RFEMPTY=1` *before*
each write (`S_BST_SYNC`), not merely for data after it.

**`cp` through a symlink in the A/B harness.** `src/sim_disk.hex` is a symlink
into `stage1/`, so copying onto it would have written *through* and made both
A/B variants share one disk image — the comparison would have passed
meaninglessly. Now the link is removed first.

**Verilator parses "Verilator" in a comment as a lint pragma.** Failed the build
until reworded. (Third time this trap has appeared in this project.)

---

## 3. Safety properties held deliberately

**Stage 0 cannot be patched.** It lives in the boot ROM; if the burst decode
broke it the bitstream would be unbootable with no recovery but another build.
Offsets ≥ `0x20` previously *aliased* onto the five real registers, but
`rom_stage0.S` touches only 0/4/8/12/16 and `stage1.c` only 0/4/8/16 — both
verified by grep. Claiming `addr[6:5] != 0` changes nothing live.

**Burst is opt-in from stage 1.** `SPI_BURST 0` falls back to the byte loop with
a **5-second card write, not a rebuild**. Keep that property in any later edit.

**Writes to the burst window are swallowed.** Offset `0x20` would otherwise
alias onto SPCR (`addr[4:2]=0`) and corrupt the control register. `wr_discard`
answers OKAY without touching the bus.

**Burst watchdog.** A burst drives the AXI R channel; a card that never answers
would wedge the FSM and with it the core's uncached load, unrecoverable without
a reset. 65536 cycles = 6.5 ms at 10.15625 MHz, against 16 cycles/byte at /2 and
256 at /32 — cannot fire in normal operation.

**No double-write on THR.** Holding STB until ACK would transmit a character
twice if `we_o` were level-sensitive. `uart_wb.v`'s `wre` one-shot pulses `we_o`
exactly once at T1, and `stb_is` falls before `wre` returns high at wbstate 3.

**The DM is not stranded.** The `axi2wb_bridge` is an AXI *slave* on xbar master
port 0, so debug-module accesses reach Wishbone *through* the crossbar. DM
accesses to `0x20000000` now route to `uart_axi` like everything else; the
`wb_s2m_uart1_ack = 0` tie-off is purely defensive and unreachable.

**UART2, GPIO, I2C untouched.** The window stops at `0x20000080`, exactly where
`serial@20000080` begins (`UART1_END_ADDRESS = 0x2000007f` in `config.vh`
independently confirms the bound).

---

## 4. Build-plumbing checks

- `uart_axi.sv` added to **all 7** filelists *and* `run_synthesis_y2.tcl`.
- Source chain verified end to end: `wrap_bootrom.tcl` → `run_synth_then_impl_y2.tcl`
  → `run_synthesis_y2.tcl`. Only the last carries a source list.
- Verilator lint: **exit 0**. (Remaining `WIDTHEXPAND` warnings are pre-existing
  `config.vh` constants.)

---

## 5. Resource risk

Last build: 56925 / 63400 Slice LUTs = **89.79%**. Estimated additions: ~1035
(5th crossbar master port, from the measured 2→3 cost), ~180 (`uart_axi`), ~200
(burst FSM) → **~92.0%**, about 1890 LUTs below 95%. Tight but feasible. Watch
the post-synthesis utilization report; abort rather than spend 50 minutes of
place-and-route on a doomed run.

---

## 6. Functional gates — ALL must pass before building

| Gate | Pass criterion |
|---|---|
| UART on AXI | console output **non-empty** in sim, `0042 SCR = a5` |
| Burst byte-identity | `T_FOLD1` **bit-identical** with `SPI_BURST` 1 and 0 |
| Full chain, both variants | `reg_file[29] = 0x6c5` |
| Stage 0 regression | stage 1 runs at all — if the ROM broke, there is no trace |

`T_FOLD1` is the one that matters. It is an order-sensitive FNV fold over all
512 bytes of LBA 1, so it changes if any byte is dropped, duplicated or moved.
A burst path corrupting one byte in eight would still find the GPT, still parse
the partition table and still jump to OpenSBI — "it boots" does not discriminate.
