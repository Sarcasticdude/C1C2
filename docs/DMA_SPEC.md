# Crypto DMA – Simple Spec

Source: `rtl/` (derived from the OpenTitan DMA, trimmed for the crypto engine).

## 1. What it does

The DMA copies data from one memory address to another over an AXI4 bus.
Software sets it up through registers, starts it, and waits for `done` or `error`.

| Mode | `TRANSFER_WIDTH` | How data moves |
|------|------------------|----------------|
| **Narrow copy** | 0 = 1 B, 1 = 2 B, 2 = 4 B | One AXI read, then one AXI write, per 1/2/4 bytes |
| **Stream (crypto)** | 3 = 16 B | Memory → `mm2s_axis` → external crypto core → `s2mm_axis` → Memory, in AXI bursts |

The DMA itself only copies (`OPCODE = 0`, COPY). Any other opcode is an error.
The testbench in `tb/` uses only narrow mode. The stream ports are tied off.

## 2. Block diagram

```
     AXI4-Lite (registers)                    AXI4 master (memory)
            │                                       ▲   │
   ┌────────▼─────────┐                  ┌──────────┴───▼──────────┐
   │ dma_axi_lite_    │                  │    dma_axi_datapath     │
   │ csr_adapter      │                  │  narrow 1/2/4 B engine  │
   └────────┬─────────┘                  │  mm2s / s2mm (stream)   │
            ▼                            └──────▲──────────┬───────┘
     dma_reg_top (CSRs) ◄──► dma.sv (control FSM)          │
                                          mm2s_axis ▼   ▲ s2mm_axis
                                           [ external crypto core ]
```

| File | Role |
|------|------|
| `dma.sv` | Top level: control FSM, address/byte counters, status, interrupts, alert |
| `dma_reg_top.sv`, `dma_reg_pkg.sv` | Generated register block |
| `dma_axi_lite_csr_adapter.sv` | AXI4-Lite slave → register bus |
| `dma_axi_datapath.sv` | AXI4 master: narrow engine and stream burst engine |
| `dma_axi_mm2s.sv`, `dma_axi_s2mm.sv` | Memory ↔ AXI-Stream (stream mode only) |
| `dma_pkg.sv` | Enums, FSM state codes, AXI widths |

## 3. Interfaces

| Port | Type | Notes |
|------|------|-------|
| `axi_lite_s` | AXI4-Lite slave, 32-bit data | Registers |
| `axi_m` | AXI4 master, 64-bit address, 128-bit data, ID 0 | Memory traffic |
| `mm2s_axis` / `s2mm_axis` | AXI-Stream 128-bit, out / in | Stream mode only |
| `intr_dma_done_o`, `intr_dma_chunk_done_o`, `intr_dma_error_o` | Level interrupts | Enabled by `INTR_ENABLE` |
| `alert_tx_o` | Fatal alert | FSM corruption, register fault, `ALERT_TEST` |

**Narrow mode on the AXI bus:** each access is a single beat (`LEN=0`, `SIZE=2`, 4 bytes)
at the 4-byte-aligned address. `WSTRB` selects the 1, 2 or 4 valid bytes.

## 4. Registers (offset from base)

| Offset | Name | Fields |
|--------|------|--------|
| 0x00 / 0x04 / 0x08 | `INTR_STATE` / `INTR_ENABLE` / `INTR_TEST` | [0] done, [1] chunk_done, [2] error |
| 0x10 / 0x14 | `SRC_ADDR_LO` / `HI` | 64-bit source address |
| 0x18 / 0x1C | `DST_ADDR_LO` / `HI` | 64-bit destination address |
| 0x34 | `CFG_REGWEN` | 0x6 = config writable, 0x9 = locked (while busy) |
| 0x38 | `TOTAL_DATA_SIZE` | Total bytes in the job |
| 0x3C | `CHUNK_DATA_SIZE` | Bytes per `GO` |
| 0x40 | `TRANSFER_WIDTH` | 0 = 1 B, 1 = 2 B, 2 = 4 B, 3 = 16 B |
| 0x44 | `CONTROL` | [3:0] opcode, [8] initial_transfer, [27] abort, [31] go |
| 0x48 / 0x4C | `SRC_CONFIG` / `DST_CONFIG` | [0] increment, [1] wrap at each chunk |
| 0x50 | `STATUS` | [0] busy, [1] done, [2] aborted, [3] error (write 1 to clear), [5] chunk_done |
| 0x54 | `ERROR_CODE` | [0] src addr, [1] dst addr, [2] opcode, [3] size, [4] bus |

Other registers in the map are OpenTitan leftovers and do nothing.

## 5. How to run a copy

1. Check `STATUS.busy = 0`. Clear old status bits (write 1s to `STATUS`).
2. Write `SRC_ADDR`, `DST_ADDR`, `TOTAL_DATA_SIZE`, `CHUNK_DATA_SIZE`, `TRANSFER_WIDTH`,
   `SRC_CONFIG`, `DST_CONFIG`.
3. Write `CONTROL = 0x8000_0100` (go + initial_transfer, opcode COPY).
4. Wait for `STATUS.done`, `STATUS.chunk_done` or `STATUS.error`.
5. For a multi-chunk job: after each `chunk_done`, write `CONTROL = 0x8000_0000` (go only).

**Chunks:** if the chunk size is smaller than the total, the DMA stops after each chunk
and waits for another `GO`. Byte counts are kept between chunks.

**Addresses:**
- *increment = 1:* the address moves forward by the width after each access.
- *increment = 0:* every access in a chunk uses the same address (e.g. a FIFO register).
  With wrap = 0, the address moves forward by the chunk size at the start of the next chunk.
- *wrap = 1:* each chunk starts again at the programmed address.

**Tail:** the last chunk may end with 1–3 extra bytes that are not a multiple of the width.

## 6. Abort

Write `CONTROL.abort = 1` (`0x0800_0000`).

- The DMA stops issuing new AXI requests.
- A request already sent to memory cannot be cancelled. The DMA waits for its response
  (R or B), discards it, and only then stops.
- `STATUS.busy` stays 1 until that response arrives. Then `busy = 0` and `aborted = 1`.
- Software must wait for `busy = 0` before starting the next transfer.
- In stream mode the in-flight packet is finished first, so the crypto core never sees half a packet.

## 7. Errors

| Error | `ERROR_CODE` bit | When |
|-------|------------------|------|
| Source address | 0 | Source not aligned to the width |
| Destination address | 1 | Destination not aligned to the width |
| Opcode | 2 | Opcode is not COPY |
| Size | 3 | Total or chunk = 0; a non-final chunk not a multiple of the width; bad width; stream-mode size or address rules broken |
| Bus | 4 | AXI `SLVERR`/`DECERR` on a read or write, or the 64-bit address overflows |

The configuration errors (bits 0–3) are found at `GO`, before any data moves.
On any error the DMA sets `STATUS.error`, raises `intr_dma_error_o`, and stops.
Software clears it by writing 1 to `STATUS.error`.

## 8. Limits

| Item | Value |
|------|-------|
| Max total per job | 4 GiB − 1 (0xFFFF_FFF0 in stream mode) |
| Narrow mode | 1 AXI beat per 1/2/4 bytes; one access at a time |
| Stream mode bursts | Up to 256 × 16 B = 4 KiB; never crosses a 4 KiB boundary |
| Stream mode rules | Addresses and sizes multiples of 16 B; increment on; wrap off |

## 9. Fixed issue: `ERROR_CODE` clear

`ERROR_CODE` was not cleared when software cleared `STATUS.error`, and it *was* wiped when software
cleared another `STATUS` bit while `error` was still set. The clear in `dma.sv` tested
`status.error.qe & status.error.q`, but `qe` is a registered copy of any `STATUS` write, so it arrived
after `q` was already 0.

**Fix (2026-10-14):** `ERROR_CODE` is cleared on the falling edge of `STATUS.error`, unless a new
error is latched in the same cycle (`status_error_q && !status.error.q && !set_error_code`).
Tests: `E12` (cleared by W1C of error) and `E21` (kept when other bits are cleared); both fail with
the old condition and pass with the fix.
