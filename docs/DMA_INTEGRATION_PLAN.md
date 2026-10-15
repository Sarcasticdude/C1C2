# DMA integration plan: SD card -> DRAM

Goal: connect the DMA from `/home/ali/yocto_ACT/dma_standalone` to the Concordia-2 AXI crossbar and
use it to copy SD-card data into DRAM.
- The DMA's **AXI4-Lite register port** becomes a new **slave** on the crossbar.
- The DMA's **AXI4 data port** becomes a new **master** on the crossbar.
- The CPU programs the DMA with ordinary **uncached loads/stores** (the LSU uncached path).

Base: branch `bp-predictor-m100` (100 MHz AXKU5 build). Paths are relative to `src/` unless stated.

## 0. The DMA as it is now (optimized 2026-10-14)

The DMA in `dma_standalone` has been trimmed and widened for this use:

| Change | How |
|---|---|
| **Stream mode removed** (MM2S/S2MM burst engines, burst scheduler, stream muxing) | compiled only with `` `define DMA_STREAM ``; the SoC build does **not** define it |
| **64-bit AXI master** | `DMA_AXI_DATA_WIDTH` = 64 without `DMA_STREAM` (128 with it) |
| **8-byte transfers** | the copy engine's word is 64 bits (`DMA_NARROW_BYTES` = 8); `TRANSFER_WIDTH` = 3 now means **8 bytes** (it was the 16-byte stream mode). Each access is one beat, `LEN = 0`, `AxSIZE = 3` |
| **`ERROR_CODE` clear bug fixed** | cleared on the falling edge of `STATUS.error`; tests `E12`, `E21` |

Defining `DMA_STREAM` restores the original 128-bit stream DMA exactly (4-byte engine, 3 = 16 B).

Resources (Vivado 2018.2, out-of-context, `xcku5p`, whole DMA):

| Build | LUTs | FFs |
|---|---:|---:|
| Original (stream, 128-bit) | 2667 | 1942 |
| **Now (no stream, 64-bit, 8-byte engine)** | **1697** | **1703** |
| Saving | −970 (−36%) | −239 (−12%) |

Speed (testbench, ideal bus): a 4 KiB copy takes 5,632 cycles with 8-byte transfers, half of the
11,264 cycles with 4-byte transfers. The register block (`dma_reg_top`) is ~74% of the LUTs; much of it
is unused OpenTitan registers (optional Phase 1b).

Verified: standalone regression **773/773** at 64 bits (3 seeds) and **566/566** at 128 bits with
`DMA_STREAM`; stream smoke test passes.

## 0b. Integration status (2026-10-14, branch `dma-integration`)

| Phase | State | Evidence |
|---|---|---|
| 0, 1 | done | standalone 773/773 (64-bit) and 566/566 (`DMA_STREAM`); 773/773 against PULP AXI 0.25 |
| 2 | done | `soc/dma/dma_wrap.sv`, `soc/dma/dma_lite_bridge.sv` |
| 3 | done (`DMA_EN`) | `DMA_EN` off: 13/13 programs give core traces **identical** to `bp-predictor-m100`. `DMA_EN` on: also 13/13 identical (no DMA traffic, no timing change) |
| 4 | done | `tests/directed/dma/d1_memcpy.S` passes (11 cases: register read-back incl. the +4 lane, 1/2/4/8-byte copies, odd offsets and tails, multi-chunk, fixed source + wrap, misaligned-source error, bus error, rejected 8-byte `sd`); new regress suite `dma`. Abort and lock-while-busy are covered only by the standalone regression |
| 5 | done | `make DMA_SD=1` stage 1: `sdboot` sim loads all three images with the DMA, CRC checks pass (regress test `sd_boot_stage1_dma`) |
| 7 | done | bitstream `882d5bdb`, routed WNS +0.002 ns at 100 MHz; Linux boots to login on the AXKU5. SD copy 37.1 s -> **33.1 s (−10.8%)**, stage 1 -> login 89.1 s -> **85.6 s** |
| 1b, 6, 8 | not started | optional |

Measured in the `sdboot` simulation (real `mcycle`, bulk SCK = core/4, `SIM_SMALL` images):

| Copy | CPU loop (cycles) | DMA (cycles) | Change |
|---|---:|---:|---:|
| OpenSBI, 2 blocks | 83,910 | 75,583 | −9.9% |
| kernel, 2 blocks | 83,846 | 75,609 | −9.8% |
| DTB, 1 block | 47,211 | 43,117 | −8.7% |

Per extra block: CPU 36,699 cycles, DMA 32,466 (−4,233). The SPI wire time is 16,384 cycles per
block at core/4, so both are about 2x the wire time: the SPI gap after every byte, not the copy,
sets the pace (Phase 6 is the real speed-up). Board estimate, if the per-block saving holds at
100 MHz: 83,008 blocks x 4,233 cycles = ~3.5 s, so 39.1 s -> ~35.6 s. Only the board can confirm it.

Found while integrating: the core ignores bus errors on uncached accesses (`uc_error_q` has no
consumer), so an `SLVERR` from the bridge (an 8-byte `sd`, a burst) is silent. The bridge still
writes nothing in that case (d1 case E3).

## 1. The picture

```
                 uncached lw/sw                       AXI4 master (data)
   CPU (LSU) ─────────────────┐                  ┌──────────────────────┐
                              ▼                  │                      │
                 ┌──────── AXI crossbar ─────────┴─┐                    │
   masters:      │ M0 I$   M1 D$   M2 uncached+dbg  M3 DMA (new)        │
   slaves:       │ S0 io  S1 DRAM  S2 ROM  S3 SPI2  S4 UART1  S5 CLINT  │
                 │ S6 PLIC  S7 DMA regs (new)                           │
                 └───┬─────────────┬──────────────────────┬────────────┘
                     │ S7          │ S3                   │ S1
              dma_lite_bridge   spi2_axi + simple_spi   axi_cdc -> MIG id adapter -> DDR4
              (AXI4 64b -> AXI-Lite 32b)  (SD card)
                     │
                 DMA registers ──► DMA engine ── M3 ──► reads SPI2 data register, writes DRAM
```

## 2. Address map

| Region | Address | Notes |
|---|---|---|
| DMA registers (new slave S7) | `0x2000_2000 - 0x2000_2FFF` | free today; the DMA decodes 512 B and aliases above |
| SPI2 (SD card) | `0x2000_0280 - 0x2000_02FF` | existing |
| SPI2 8-byte burst register | `0x2000_02A0` (offset 0x20) | existing (used by stage 1 today); each 8-byte read clocks 8 SD bytes, first byte in `[7:0]`. **The DMA's source.** |
| DRAM | `0x8000_0000 - 0x87FF_FFFF` | the MIG adapter only keeps 128 MB of address |

## 3. Facts that shape the design

1. **The SD controller is SPI and full-duplex.** Every byte read needs a byte sent, and the DMA can
   only copy (read, then write). So the DMA reads the SPI **8-byte burst register**, which clocks the
   8 bytes itself (`spi2_axi.sv:42-59`). With 8-byte transfers this needs **no SPI change**.
2. **The DMA master is 64-bit, like the bus** (section 0). Each access is one 8-byte beat
   (`LEN = 0`, `AxSIZE = 3`), one transaction at a time; there are no bursts.
3. **The DRAM path wants 8-byte (`AxSIZE=3`) beats** (the DDR4 IP has narrow bursts off). The DMA now
   issues `AxSIZE = 3` itself, with byte strobes for 1/2/4-byte transfers, as the core's uncached path
   does; no conversion is needed.
4. **The CPU's uncached path always sends 64-bit beats.** A 32-bit register at +4 arrives on
   `wdata[63:32]` with `wstrb=0xF0`, but the DMA's AXI-Lite port is 32-bit and rejects that. A
   bridge moves the lane (same idea as the proven `wb_axi_slave.sv`).
5. **No free interrupt line.** The PLIC has 7 sources, all used, and source 8 needs a decode fix.
   Version 1 polls `STATUS`; the interrupt is a later phase.
6. **The D-cache is write-back with no invalidate.** The DMA writes DRAM directly. Software must not
   hold destination lines in the D-cache (rule in section 6).
7. **One clock domain.** The DMA runs on `core_clk`. The only clock crossing stays the existing
   `axi_cdc` in front of DRAM.

## 4. How a 512-byte SD block is copied

The CPU keeps the SD protocol (commands, start token, CRC). The DMA only moves the data bytes.

| Step | CPU (stage 1) | DMA |
|---|---|---|
| once | Send `CMD18` (read multiple blocks) | — |
| once | Program the DMA: `SRC` = `0x2000_02A0` (increment 0, **wrap 1**), `DST` = DRAM buffer (8-byte aligned; increment 1, wrap 0), `TOTAL` = N x 512, `CHUNK` = 512, `WIDTH` = 3 (8 bytes) | — |
| per block | Poll SPI until the `0xFE` start token | — |
| per block | Write `CONTROL` = `0x8000_0100` (first block) or `0x8000_0000` (later blocks) | Reads 8 bytes from SPI, writes them to DRAM, 64 times |
| per block | Poll `STATUS.chunk_done`, then write 1 to clear it | Stops after 512 bytes |
| per block | Read the 2 CRC bytes exactly as today | — |
| end | Send `CMD12`, check `STATUS.done`/`error` | — |

Rules:
- The CPU must not touch SPI while the DMA is busy.
- `wrap = 1` on the source is required; otherwise the hardware moves the source address forward by
  512 after each block.
- CRC handling in stage 1 stays exactly as it is now. This work does not change it.

## 5. Phases (each ends with a check)

### Phase 0: measure and compile check (no SoC changes) — **done** (numbers in section 0b)
1. In simulation, count the cycles per 512-byte block of today's stage-1 loop (burst register), using
   the `sdboot` SD model. Estimate the DMA's cycles for the same block. *(to do)*
2. Compile the DMA against the SoC's own PULP AXI 0.25 (`axi_pkg`, `axi_intf`) instead of its 0.39
   copy; the two cannot both be loaded. If 0.25 lacks a symbol, add a small shim. *(to do)*
3. ~~Vivado 2018.2 out-of-context synthesis~~ **done**: the OpenTitan primitives synthesize (section 0).
4. **Check:** Verilator builds it against PULP 0.25. Write down the measured and estimated cycles per block.

### Phase 1: patch the DMA (in `dma_standalone`) — **done**
Stream mode compiled out, 64-bit master, 8-byte transfers, `ERROR_CODE` fix (section 0).
`sim/run.sh` passes 773/773 at 64 bits and 566/566 with `DEFINES=DMA_STREAM`.

### Phase 1b (optional): trim the register block
Remove the unused OpenTitan registers (SHA digest `0x58-0x94`, range check `0x24-0x30`, handshake /
LSIO `0x98-0x14C`, ASID `0x20`) from the generated `dma_reg_top.sv` / `dma_reg_pkg.sv`; they hold
most of the remaining flip-flops. **Check:** regression unchanged, resources measured again.

### Phase 2: wrapper and register bridge (new files in `soc/dma/`) — **done**
1. `dma_wrap.sv`: flat ports around the DMA (its ports are SV interfaces). Built **without** `DMA_STREAM`.
   - AXI4 master: 64-bit data and `AxSIZE = 3` natively (no converter, no size change), 32-bit
     address (the DMA's upper 32 address bits must be 0, else bus error).
   - `AxCACHE = 0` (device-safe), ID 0.
   - Stream ports: the DMA drives MM2S to idle itself; the wrapper only holds S2MM `tvalid = 0`.
   - Ties off the alert input (`ALERT_RX_DEFAULT`, not all zeros) and the RACL inputs.
2. `dma_lite_bridge.sv`: AXI4 slave (64-bit, from the crossbar) to AXI-Lite master (32-bit, to the DMA).
   - 32-bit accesses only: for `addr[2] = 1` move `wstrb[7:4]`/`wdata[63:32]` down to the low half.
   - Return read data in both 32-bit halves.
   - Single beat only; an 8-byte store or a burst gets `SLVERR`.
3. **Check:** a small Verilator test of wrapper + bridge with an AXI memory model; the DMA copies
   DRAM-like memory correctly at 64 bits.

### Phase 3: crossbar, address map, PMA (behind a new define `DMA_EN`) — **done**
1. Crossbar (`soc/AxiInterconnect/axi_intercon.sv`, `axi_intercon.vh`):
   - `NoMasters` 3 -> 4 (DMA in slot 3). Slave ID width stays 6.
   - `` `error `` if `CT_TRACE_WRITER_XBAR` (the debug writer that also uses slot 3) is set too.
   - `en_default_mst_port` widens to 4 bits.
   - `NoSlaves` 7 -> 8, `NoAddrRules` 8 -> 9, new rule `0x2000_2000 - 0x2000_3000` -> slave 7.
2. `soc_top.sv`: instantiate `dma_wrap` + `dma_lite_bridge`; reset = the peripheral reset.
3. PMA, so the core may access the new window (otherwise every access faults): `rv64gc/config.vh`,
   `cvw.sv`, `shared/parameter-defs.vh`, `mmu/adrdecs.sv` (new decoder, widen `SelRegions`),
   `pmachecker.sv`. The region is uncached by default.
4. Build lists: `read_verilog` lines in `run_synthesis_y2.tcl`, entries in `filelist_ver.f`, and a
   `lappend DEFINES DMA_EN=1` line (or the define silently never reaches the bitstream).
5. **Check:** with `DMA_EN` off the regression is cycle-identical to today; with it on the full
   regression still passes.

### Phase 4: CPU-driven DRAM -> DRAM copy (first real use) — **done**
1. Directed test `tests/directed/dma/d1_memcpy.S`: the CPU programs the DMA through uncached `sw`/`lw`,
   copies 1, 2, 4, 8-byte and odd-length buffers DRAM -> DRAM, polls `STATUS`, compares.
2. Also test: abort, a bad address (error and `ERROR_CODE`), locked config while busy.
3. **Check:** all pass; `regress.py` passes with `DMA_EN` on.

### Phase 5: SD -> DRAM in simulation — **done**
1. No SPI change: the DMA reads the existing 8-byte burst register (`0x2000_02A0`).
2. Stage 1: a `sd_read` variant that uses the DMA per section 4 (behind a build flag, the old loop stays).
3. **Check:** the `sdboot` simulation loads the images and they match the files byte for byte;
   compare cycles per block with Phase 0.

### Phase 6 (optional, the real speed-up): faster SPI
The copy is limited by the SPI link, not the CPU: 12.5 MHz SCK and a gap after every byte.
1. Keep the SPI TX FIFO full so bytes go out back to back.
2. Raise SCK from /8 to /4 (25 MHz, the SD default-speed limit).
3. **Check:** `sdboot` simulation, then the board.

### Phase 7: board (AXKU5, 100 MHz) — **done** (section 0b)
1. Build the bitstream with `DMA_EN`; check timing at 100 MHz.
2. Write the DMA stage 1 to the card; boot Linux; check the loaded images by checksum against the
   host files.
3. Compare stage 1 -> OpenSBI time with today's 39.1 s.

### Phase 8 (later)
- Interrupt: PLIC source 8 (fix the priority decode for IDs >= 8, update the DTB including OpenSBI's
  embedded copy). Then stage 1 or a Linux driver can sleep instead of polling.
- Linux driver: needs DMA buffers outside the D-cache, or a cache-invalidate instruction.

## 6. Software rules (for any DMA user)

1. Use 32-bit `lw`/`sw` for DMA registers only (`ld`/`sd` get `SLVERR`). Write `SRC_ADDR_HI` /
   `DST_ADDR_HI` as 0.
2. Destinations must be inside DRAM `0x8000_0000 - 0x87FF_FFFF`.
3. Before starting: `fence.i` (writes back dirty D-cache lines over the destination).
4. Do not read a destination buffer through the cache until the DMA has finished with it.
5. `WIDTH` 0/1/2/3 = 1/2/4/8 bytes. Addresses must be aligned to the width (error otherwise); every
   chunk except the last must be a multiple of the width.
6. After `done` or `error`, write 1s to `STATUS` to clear it before the next job.

## 7. Expected gain (honest)

Today stage 1 copies 42.5 MB in 39.1 s at 100 MHz. The SPI wire time alone at 12.5 MHz is about 27 s.
- **DMA only (Phases 0-5):** at most ~10 s faster. Like today's stage-1 loop, the DMA reads the SPI
  burst register 8 bytes at a time, but it then does one 8-byte DRAM write instead of the CPU's 8 byte
  stores and loop. The SPI link still sets the pace, so the gain may be small. Phase 0 measures it.
- **DMA + faster SPI (Phase 6):** the wire time drops to ~14 s, so the copy could approach 15-18 s.
- The DMA also frees the CPU during the copy, which matters later for a Linux driver.

## 8. Risks

| Risk | Mitigation |
|---|---|
| OpenTitan primitives do not synthesize in Vivado 2018.2 (`parameter type`, interface ports) | **resolved**: out-of-context synthesis passes (section 0) |
| PULP AXI 0.39 vs 0.25 | build against 0.25, small shim if needed |
| DDR4 narrow-access issues | **resolved**: the DMA issues `AxSIZE=3` with strobes, as the core does |
| Vivado 2018.2 xsim sizes parameter casts like `N'(x)` wrongly | seen while widening the DMA; avoid them in new RTL (use shifts / sized temporaries) |
| Someone builds the SoC with `DMA_STREAM` | the SoC wrapper is 64-bit only; add an `` `error `` if `DMA_STREAM` is defined in the SoC build |
| Stale D-cache data | rules 3-4 in section 6 |
| Timing at 100 MHz (WNS +0.146 ns today) | the DMA is off the core's critical paths; register its outputs if needed |
