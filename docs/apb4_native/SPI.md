# SPI (simple_spi): analysis for a native APB4 front end

> **Update 2026-11-26 (Q8):** speculative or replayed MMIO loads can pop SPDR, or consume a whole 8-byte SPI2 burst ([Q8_SPECULATIVE_MMIO.md](Q8_SPECULATIVE_MMIO.md)). The core fix is Phase 0 P0-2.

Branch `linux_boot_apb`, written 2026-11-26. No RTL was changed for this note. Cycle counts in
§6 come from a throw-away Verilator bench (apb_spi_burst + apb2wb_classic + simple_spi + fifo4,
driven with exact APB SETUP/ACCESS timing). It is not checked in; §8 proposes making it a real
test. "Speculation" marks anything not measured or read from code.

Abbreviations: `ss.sv` = `src/soc/uncore/spi/simple_spi.sv`, `f4.v` = `src/soc/uncore/spi/fifo4.v`,
`a2w` = `src/soc/apb/apb2wb_classic.sv`, `asb` = `src/soc/apb/apb_spi_burst.sv`,
`top` = `src/soc/soc_top.sv`, `br` = `src/soc/apb/axi_apb_bridge.sv`,
`JSP` = `/mnt/storage/cadence/downloads/extract/JASPER25.06.002/jasper_2025.06p002/doc/example_jasper_apps/designs/ipxact_design/simple_spi/`.

---

## 1. Identity and provenance

| Item | Finding |
|---|---|
| Upstream | OpenCores "simple_spi" by Richard Herveille: an MC68HC11E-style SPI master with 4-deep TX and RX FIFOs (`ss.sv:1-9, 63-67`). |
| Version | `simple_spi_top.v` CVS rev 1.5, 2004-02-28 (`ss.sv:37-57`). `fifo4.v` rev 1.1.1.1, 2002-12-22 (`f4.v:42`). |
| Licence | The OpenCores "BSD-like" notice: use and distribute without restriction, keep the copyright notice and disclaimer (`ss.sv:11-31`). |
| Spec | `src/soc/uncore/spi/docs/simple_spi.pdf` rev 0.1 (`docs/PERIPHERAL_AS_BUILT.md:12`). |
| Git history | Three commits. `4d81f95` (first commit, as `Concordia-3-main/...`) and `696d5a7` (move) carry the code. `2f25b90` (F3) changed **only the comments** of three divider rows. `git diff 4d81f95:... 2f25b90:...` shows nothing else. |

**Lineage (three levels).**

1. **freecores upstream rev 1.5** (fetched from `github.com/freecores/simple_spi`,
   `rtl/verilog/simple_spi_top.v`): `adr_i[1:0]` (4 registers), asynchronous **active-low**
   reset, no slave select. It already has `wfwe = wb_acc & (adr_i == 2'b10) & ack_o & we_i`,
   `ack_o <= wb_acc & !ack_o`, and the same divider table, including the 0010/0100/0101 rows
   whose comments do not match their values.
2. **ORPSoC variant** (on disk at `JSP/simple_spi.v`; its README says the slave-select register
   was added). Module renamed `simple_spi` "by Julius" (Baxter) (`JSP/simple_spi.v:47-48`).
   It has `adr_i[2:0]` and an SS register at index 4. Reset is **synchronous active-high**
   through `` `SIMPLE_SPI_RST_SENS `` (`JSP/simple_spi.v:45,119,162`). Its bus front end is
   identical to ours (`JSP/simple_spi.v:142,158,161-165`). The README's optional boot-up
   sequencer is not in that file (no `startup` match).
3. **Our copy** is the ORPSoC variant with these changes (from `diff` against `JSP/simple_spi.v`):
   - `.v` converted to `.sv` with an ANSI header. `slave_select_width=1` is now `SS_WIDTH=2`
     (`ss.sv:69-89`).
   - Every flop has an **asynchronous active-high** reset, `posedge rst_i`. That covers spcr,
     sper, ss_r, dat_o, ack_o, spif, wcol, inta_o, clkcnt, the FSM and tcnt (`ss.sv:119,146,165,
     188,197,215,250,279,345`). The port comment still says "synchronous" (`ss.sv:74`), which is
     wrong.
   - `dat_o` now has a reset (`ss.sv:147-148`). `clkcnt` has `default: 12'hfff` for espr 11xx
     (`ss.sv:272`); upstream had no default, so the counter held its value.
   - The unused `dwom`/`mstr` decodes are gone, and so are the `wfifo_*` alias wires.
   - Only the F3 comments differ in the divider table (`ss.sv:256-265`). The values match upstream.
   - `fifo4`: `default_nettype wire` (`f4.v:1`), the unused `wp_p2` removed, and `mem` and `gb`
     given an async reset (`f4.v:108-113,121`). Upstream `gb`/`mem` had no reset.
   - The sibling repos (`/mnt/storage/aqdas/CSP-lite/{RivRtos,Concordia-1}/.../simple_spi.sv`)
     have *other* local edits: `inta_o` from the `tirq` pulse, `tcnt` reloaded on an SPER write,
     and different `sck_o` idle handling. Our copy does **not** have them; it is upstream
     behaviour there.
4. **Local F-numbers** (`docs/PERIPHERAL_VERIFICATION.md:262-266`, `docs/PERIPHERAL_AS_BUILT.md:14-42`):
   - F3: divider codes 0010/0100/0101 give /8, /64, /16, against the datasheet's /16, /8, /64.
     Kept as built because stage 1 uses 0010.
   - F4: SCK is low while SPE=0, whatever CPOL is.
   - F8: the SS register at +0x10 is not in the datasheet.
   - None of the three touches the bus front end.

## 2. Bus options: upstream against our copy

The core has never had a bus-width option. Every version is an **8-bit classic Wishbone slave**
with no `sel_i`, no `err_o`, no `rty_o` and no `cti/bte` (`ss.sv:72-82`). The differences are:

| Option | freecores 1.5 | ORPSoC / ours |
|---|---|---|
| Address bits | 2 (4 regs) | 3 (5 regs; idx 5-7 read 0) (`ss.sv:77,151-158`) |
| Slave select | none | `ss_r` at idx 4, `ss_o = ~ss_r` (`ss.sv:134-139`) |
| Reset | async low | ORPSoC sync high; ours async high |

No 32-bit mode, debug registers or `ifdef` paths were removed from our copy, because none ever
existed.

## 3. Wishbone front end in detail

- **Ports** (`ss.sv:73-82`): `clk_i`, `rst_i`, `cyc_i`, `stb_i`, `adr_i[2:0]`, `we_i`,
  `dat_i[7:0]`, `dat_o[7:0]` (registered), `ack_o` (registered), `inta_o` (registered).
- **Decode** (`ss.sv:115-116`): `wb_acc = cyc_i & stb_i` and `wb_wr = wb_acc & we_i`. Nothing
  else is decoded: there is no select line and no address range check.
- **ACK** (`ss.sv:165-169`): `ack_o <= wb_acc & !ack_o`. With STB held, ACK rises **1 clock
  after STB** and falls after one cycle. If STB stays high, ACK toggles 0,1,0,1, which is one
  access every 2 clocks. `asb` relies on this toggling (§5.3).
- **Read data** (`ss.sv:146-159`): `dat_o` is re-registered **every clock** from `adr_i`, not
  gated by the access. In the ACK cycle it holds the register value sampled at the end of the
  previous cycle.
- **Register writes** (`ss.sv:126-136`, `185`, `194`, `203`): SPCR, SPER, SS and the SPSR W1C
  bits commit on `wb_wr` with **no ACK qualifier**. They therefore commit in **both** clocks of
  a 2-clock access. That is idempotent, but the SPSR W1C clear is applied over 2 cycles, so a
  `tirq` that lands in the second cycle is cleared with it.
- **FIFO strobes** (`ss.sv:142,162`): `wfwe = wb_acc & adr==2 & ack_o & we_i` and
  `rfre = wb_acc & adr==2 & ack_o & ~we_i`. Each is qualified by **ACK**, so it fires only in
  the second (ACK) cycle, exactly once per access.
- **Why hw071 happened**:
  - The old `axim2wbsp` bridge was a *pipelined* Wishbone master with `stall` tied low. It held
    STB for one cycle (T1), dropped it in T2, and zeroed the data in T2
    (`docs/SD_BOOT_SILICON_BLOCKER.md:49-63`, quoting the old `soc_top` comment).
  - simple_spi raises ACK in T2, but `wb_acc` is already 0 in T2, so `wfwe` never fires. The TX
    byte is lost, SPIF never sets, and the driver hangs.
  - Plain register writes did commit in T1. The fixes were, in order: an STB-hold block,
    `spi2_axi.sv`, and now APB, which holds PSEL&PENABLE until PREADY (`a2w:6-13`;
    `docs/APB_PERIPHERAL_MIGRATION_PLAN.md:219,384`).
- **Error cases**:
  - The core has no error output. `apb_spif` ties `wb_err` to 0 (`top:1152`) and `asb` drives
    `pslverr=0` (`asb:108`).
  - Indices 5-7 read 0, and writes there are ignored (`ss.sv:157`).
  - **Upstream hazards that are kept today.** Both were confirmed in the bench:
    - Reading SPDR while the RX FIFO is empty still pops. `fifo4` has no underflow guard
      (`f4.v:94-99`), so after one such read SPSR reads `0x04`: RFEMPTY=0 on an empty FIFO,
      and the FIFO is corrupted.
    - Writing SPDR while the TX FIFO is full sets WCOL (`ss.sv:143,203`) **and still pushes**
      (`f4.v:113`). This overwrites an entry; after the 6th fast write SPSR reads `0x41`, and
      the full flag is lost.
    - Software avoids both: it polls RFEMPTY and never queues more than 4 bytes
      (`stage1/stage1.c:509-515,536`).

## 4. Register map as integrated

Both instances use one register per 32-bit word, index `paddr[4:2]`. SPI-flash base is
`0x2000_0200` and SPI2 base is `0x2000_0280`, each with a 128 B window (`top:1088-1095`).
Reads are 8 bits zero-extended to 32 (`a2w:73`, `asb:111`). Writes take the **lowest strobed
byte** (`a2w:65-71`, `asb:80-86`).

| Off | Name | Acc | Reset | Bits / side effects (each must happen exactly once per APB transfer unless idempotent) |
|---|---|---|---|---|
| 0x00 | SPCR | RW | `0x10` | [7] SPIE, [6] SPE, [5] (stored, unused), [4] MSTR (always forced 1 on write, `ss.sv:129`), [3] CPOL, [2] CPHA, [1:0] SPR. **SPE=0 clears both FIFOs, the FSM, SPIF and WCOL, and reloads tcnt** (`ss.sv:191,200,227,238,287,348`). Stage 1 `spi_reset()` relies on this (`stage1.c:658-662`). Idempotent. |
| 0x04 | SPSR | R / W1C | `0x05` (bench, SPE=0) | [7] SPIF, W1C via `dat[7]`. [6] WCOL, W1C via `dat[6]` (`ss.sv:185-203`). [3] WFFULL, [2] WFEMPTY, [1] RFFULL, [0] RFEMPTY (`ss.sv:205-211`). Reads have no side effect. |
| 0x08 | SPDR | W: TX push / R: RX pop | -- | **Write pushes the TX FIFO** (`wfwe`, `ss.sv:142`). With SPE=1 the FSM starts shifting on the next clock (`ss.sv:308-312`). **Read pops the RX FIFO** (`rfre`, `ss.sv:162`). **Not idempotent: must fire exactly once.** |
| 0x0C | SPER | RW | `0x00` | [7:6] ICNT (SPIF after 1/2/3/4 bytes, `ss.sv:179,344-357`), [1:0] ESPR. `espr={SPER[1:0],SPCR[1:0]}` sets SCK = clk/(2·(clkcnt+1)), table at `ss.sv:259-273` (F3). |
| 0x10 | SS | RW | `0x00` | `ss_o = ~ss_r[1:0]`: write 1 to assert CS (`ss.sv:134-139`; `stage1.c:596`). |
| 0x14-0x1C | -- | RO 0 | 0 | Writes ignored (`ss.sv:157`). |
| 0x20-0x7F, **SPI-flash** | alias | | | `a2w` decodes only `paddr[4:2]` (`a2w:59`), so the five registers **alias every 32 B** across the window. The bench showed a read of +0x20 returning SPCR. |
| 0x20-0x7F, **SPI2** | BURST | R | 0 | See §5.3. Writes are swallowed (PREADY at once, no core access, `asb:112-114`). A read with `paddr[2]=1` returns `hi_q` (`asb:115-117`). |

Interrupt: `inta_o <= spif & spie`, registered and level-sensitive (`ss.sv:215-219`). SPIF sets
when `tirq` fires after ICNT+1 bytes (`ss.sv:357`).

## 5. Integration

### 5.1 Instances, clock, reset, IRQ, pads

| | SPI-flash `spi1` | SPI2 `spi2` |
|---|---|---|
| APB slot | 3 (`top:1086-1087`) | 4 |
| Front end | `apb2wb_classic #(DW=8, ADR_LO=2, ADR_W=3) apb_spif`, FORCE_SEL unused, `wb_sel` open, `wb_err=0` (`top:1146-1152`) | `apb_spi_burst apb_spi2` (`top:1352-1358`) |
| Core | `top:1316-1334` | `top:1360-1376` |
| Clock | `clk`, the same clock as the bridge (PCLK = core clock) | `clk` |
| Reset | `wb_rst = ~reset_n \| dbg_ndmreset` (`top:1048-1049`), async inside the core | Core: `wb_rst`. `asb`: the same expression, used synchronously (`top:1353`, `asb:124-125`) |
| IRQ | `spi_flash_irq` -> PLIC `int_sources[4]`, source ID 5 (`top:1804`; `tests/directed/perif/apb_common.h:69`) | `spi2_irq` -> `int_sources[3]`, ID 4 |
| Pads | `io_mux`: MOSI `o_gpio[8]`, SCLK `[10]`, SS0 `[11]`, SS1 `[12]`, MISO `i_gpio[9]`, each muxed by `io_sel[n]` (`src/soc/io_mux.sv:60-64,91-95,131`) | MOSI `o_gpio[0]`, SCLK `[2]`, SS0 `[3]`, SS1 `[4]`, MISO `i_gpio[1]` (`io_mux.sv:66-70,80-84,130`) |

`apb_pprot` is routed to the checker only (`top:1092,1172-1175`). No SPI instance sees PPROT.

### 5.2 Bridge behaviour that matters for SPI

- PCLK is the core clock. All APB outputs are flops, and PENABLE drops the cycle after PREADY
  (`br:24-30`).
- A read is ONE APB read of the word `addr[2]` selects, with `paddr={araddr[31:2],2'b00}`. It is
  returned in both 32-bit halves (`br:15-21,222`). Writes produce one APB write per strobed half
  (`br:12-16,230-247`).
- 64-bit read window `WIDE_RD_BASE=0x2000_02A0`, `MASK=0xFFFF_FFE0` (`top:1078`): a read of
  `0x2A0..0x2BF` with `addr[2]=0` becomes **two** APB reads, low word then high word, with PSEL
  held high between them (`br:32-36,133,279-285`).
- Holes in the IO window get PSLVERR from the decoder (`src/soc/apb/apb_decoder.sv:44-45`).

### 5.3 The `apb_spi_burst` burst window

**Register path** (`paddr[6:5]==0`): `wb_cyc=wb_stb=psel&penable`, `pready=wb_ack`,
`prdata={24'h0,dat}`. This is functionally identical to `a2w` DW=8 (`asb:87,97-103,109-111`).

**Burst path** (`paddr[6:5]!=0`, read, `paddr[2]=0`):

- In the first ACCESS cycle the FSM leaves B_IDLE: it clears `acc` and `cnt` and enters B_SYNC
  (`asb:136-140`). `pready=(st==B_DONE)` (`asb:119`). PREADY is therefore **stretched**: the
  bridge sits in S_ACCESS for the whole burst.
- While `busy` (SYNC, WRITE, POLL, READ), the FSM drives `cyc=stb=1` **continuously** and moves
  only the address and WE (`asb:91-96`). simple_spi's ACK toggles every 2 clocks (§3), so each
  FSM step is one Wishbone access of 2 clocks. Per byte (`asb:22-27,141-161`):
  - SYNC: read SPSR until RFEMPTY=1. This protects against reading a stale `dat_o` just after a
    pop.
  - WRITE: write SPDR=0xFF. The TX push is `wfwe` on the ACK cycle.
  - POLL: read SPSR until RFEMPTY=0.
  - READ: pop SPDR and shift it in, `acc <= {dat, acc[63:8]}`, so the first byte lands in [7:0].
- After 8 bytes, B_DONE: PREADY=1 with `acc[31:0]`, `hi_q <= acc[63:32]`, back to IDLE
  (`asb:162-165`).
- The second APB read (`paddr[2]=1`) returns `hi_q` with PREADY at once (`asb:115-117`).
- Watchdog: a 16-bit `wdog` counts **every busy cycle of the whole burst** and is reset only when
  not busy (`asb:132-133`). When it saturates, `acc` becomes all-ones and the FSM goes to DONE
  (`asb:141-143,148-150`). It is **not per byte**. The bench measured:

  | Divider | Result |
  |---|---|
  | /512 | 32 851 clk, OK |
  | /1024 | the watchdog fires at 65 535 busy cycles; returns `0xFFFF_FFFF`, wdog=1 |

  So **the burst only works at divider ≤ /512**. After a watchdog abort the shifter can still be
  mid-byte, leaving a byte in RX. The next burst then spins in SYNC until its watchdog fires,
  unless software drains RX first. Stage 1 drains RX before bursting (`stage1.c:572-573`).
- A burst read at an address the bridge does not widen (`0x2C0..0x2FF`, or a 32-bit `lw` at
  `0x2A0`) still clocks 8 bytes, but the caller gets only bytes 0-3. Bytes 4-7 wait in `hi_q`.
  (A `lw` is still widened by the bridge, because the window check ignores size, `br:133`.)

**What software relies on:**

- Stage 0 (`src/soc/core/rom_stage0.S`):
  - Uses `sw`/`lw` on SPCR, SPER, SS and SPDR, and polls SPSR.RFEMPTY (`:36-47,78-84,252-258`).
  - Never uses the burst and never uses SPIF. Divider /32, then /2 (`:164`).
- Stage 1 (`stage1/stage1.c`):
  - Accesses the registers as 32-bit volatiles (`:18-22`). `xfer()` writes SPDR, polls
    RFEMPTY and reads SPDR (`:509-515`).
  - `SPI_BURST_REG` is a `uint64_t` at SPI2+0x20, with `SPI_BURST 1` (`:29,34`).
  - `read_bytes()` drains RX first, then reads one `ld` per 8 bytes (`:565-581`).
  - Dividers /32, /8 (F3 code 0010) and /2 (`:547-549`); the burst runs at /2.
  - `SPI_BATCH 0`: never more than one byte in flight in normal use (`:536`).
- The plan records that dropping the burst window broke the SD boot (CRC mismatch)
  (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:577-579`). SPI-flash has no software user in the boot
  flow, only tests.

## 6. Current APB timing (PCLK = core clock)

Counted from SETUP to the completing edge (bench):

| Access | PCLK | Why |
|---|---|---|
| Any register read or write, either instance | **3** (1 wait state) | SETUP (1), then ACCESS 1 with `wb_acc=1`, ACK=0, then ACCESS 2 with ACK=1 and PREADY=1. ACK is a flop of `wb_acc` (`ss.sv:169`). |
| SPI2 burst low word, /2 | **211** (~26/byte, of which 16 is wire time) | 1 SETUP + 1 IDLE->SYNC + 8 × (SYNC 2 + WRITE 2 + POLL 2·k + READ 2) + DONE 1. Each step is a 2-clock Wishbone access, and POLL repeats until the 8 SCK periods (16 clk) plus FIFO latency have passed. |
| Burst low word, /8 | 595 (~74/byte vs 64 wire) | |
| Burst low word, /32 | 2131 (~266/byte vs 256 wire) | |
| Burst high word (`paddr[2]=1`) | **2** (0 wait) | |
| Burst-window write | **2** (0 wait, swallowed) | |
| 64-bit `ld` of SPI_BURST_REG, APB side | 211 + 2 = 213 at /2 | Bridge: SETUP/ACCESS for low, then SETUP/ACCESS for high, PSEL held (`br:279-285`). The AXI handshake cycles come on top. |

Exactly once: the bench counted `wfwe`=1 per SPDR write and `rfre`=1 per SPDR read through
`a2w`, and 8/8 per burst.

## 7. Native APB4 conversion

**What to replace in `simple_spi.sv`**

- Lines 72-82: the ports become `psel, penable, pwrite, paddr[4:2], pwdata[7:0]` (after lane
  select), `prdata[7:0], pready, pslverr`.
- Lines 115-116: `wb_acc`/`wb_wr`.
- Line 142: `wfwe`. Lines 146-159: the `dat_o` block, if it moves to a mux. Line 162: `rfre`.
  Lines 164-169: `ack_o`. Line 185: `wr_spsr`.

**What stays untouched**

- The SPCR/SPER/SS registers (lines 119-136 keep their bodies, with a new enable), SPSR and
  SPIF/WCOL (`:187-211`).
- The IRQ, the FIFOs, the divider (F3 unchanged), the shift FSM and tcnt (`:215-357`), and
  `fifo4.v` entirely.

**Proposed front end** (speculation: a design, not built):

```
wire acc   = psel & penable;
wire wr    = acc &  pwrite;              // commits once: PREADY=1 in the first ACCESS cycle
wire rd    = acc & ~pwrite;
assign pready  = 1'b1;  assign pslverr = 1'b0;
// register writes on `wr` (was wb_wr); wr_spsr = wr & adr==1
assign wfwe = wr & (adr == 3'd2);
assign rfre = rd & (adr == 3'd2);
// prdata: keep dat_o registered from paddr every clock (PADDR is valid from SETUP, so
// dat_o is valid in the first ACCESS cycle: same sample point as today, one cycle earlier),
// or a combinational mux of spcr/spsr/rfdout/sper/ss_r (a 5:1 x 8-bit mux, trivial).
```

**Zero wait states are feasible.**

- Every write side effect fits one cycle.
- Every read source is a flop or a FIFO output, and PADDR is stable from SETUP.
- Register accesses go from **3 to 2 PCLK**.
- Each write commits once instead of twice, so the SPSR-W1C window that can swallow a `tirq`
  shrinks from 2 cycles to 1. This is a timing change only.
- The two upstream hazards (pop when empty, push when full) are kept as they are, unless a human
  decides otherwise (§9).

**One wrapper or two?**

- Recommendation: replace `asb` and `a2w`-for-SPI with **one `simple_spi_apb`** (or the front
  end inside `simple_spi` under `` `APB_NATIVE_SPI ``, as plan Tier 2 says,
  `docs/APB_PERIPHERAL_MIGRATION_PLAN.md:370-390`), with a parameter `BURST_EN`.
- SPI-flash uses `BURST_EN=0` and must keep the **32 B aliasing** of 0x20-0x7F to stay
  software-identical. SPI2 uses `BURST_EN=1`.
- A separate `asb` that keeps a Wishbone-like internal handshake to a native core would keep two
  front ends alive, which is the reason to merge.

**Burst under a native core**

- The FSM can drive `wfwe`/`rfre` and read `rfempty` directly (single cycles), which removes the
  2-clock-per-step Wishbone cadence. Expected about 16+~4 clk/byte at /2 instead of ~26
  (speculation).
- The **SYNC step** guarded against the registered `dat_o` lag. With direct `rfempty` it is
  redundant, but keep it: it costs 1 cycle and the FSM is silicon-proven.
- Make the watchdog **per byte**, or say in writing that bursts need ≤ /512 (§9). Either way the
  all-ones-on-timeout result and the 2-read split stay the same.

**Policies**

| Item | Policy |
|---|---|
| PSTRB | Keep lowest-strobed-byte selection and `pstrb==0` -> byte 0. The bridge never issues an all-zero write (`br:248-249`). Do not reject partial strobes: `sb`/`sh`/`sw` must all work (`a2w:16-17`). |
| PSLVERR | Always 0, as today. That includes idx 5-7 and burst-window writes; decoder holes already fault. |
| PPROT | Ignore, as today. |

**Software-visible changes: none**, apart from speed (2 PCLK per register access, faster burst).
The register map, reset values, W1C, FIFO depth, aliasing, the burst result and its byte order
all stay the same.

**Effort and risk**

- About 40 lines of front end plus a reworked burst FSM. Roughly 1 day of RTL and 1-2 days of
  regressions, including the multi-hour `sdboot` (speculation).
- Risk is **medium**. SPI2 is on the stage-0/stage-1 SD boot path (risk R6,
  `docs/APB_PERIPHERAL_MIGRATION_PLAN.md:401`), and the burst FSM is the silicon-proven part.
  SPI-flash alone is low risk.
- Suggested order:
  1. SPI-flash native, behind `APB_NATIVE_SPI`.
  2. SPI2 register path, with the old Wishbone-cadence burst FSM ported 1:1.
  3. Optionally, burst speed-up and a per-byte watchdog as a separate commit.

## 8. Verification

**Existing**

| Test | Covers |
|---|---|
| `tests/directed/perif/apb_spif_fifo.S`, `apb_spi2_fifo.S` (body `apb_spi_fifo.inc`, T7) | 3-byte TX push, WFEMPTY, no WCOL (a duplicate push is caught), RX count = 3. Exactly-once on SPDR. |
| `apb_spi2_burst.S` | Two back-to-back `ld` of +0x20 return 0 (MISO idle), RX empty afterwards, `sd` to the window is swallowed (SPCR unchanged), a normal byte still works. |
| `apb_reg_sweep.S:61-62` | SPER walk on both instances. |
| `apb_decode_map.S:51` | Map check of SPER on both instances. |
| `apb_b2b.S:8` | Back-to-back SPI-flash accesses. |
| `apb_irq.S:85-117` | SPIF -> inta -> PLIC on both instances, W1C. |
| `sb_spif_{tx,rx,loop}_m0..m3`, `sb_spif_div00..11`, `sb_spi2_tx_m0..m3` (`sb_spi.inc`) | Pin-level scoreboard: all 4 modes, all 12 dividers (F3 as built), RX via `spi_miso_model`, loopback 4-byte FIFO bursts. |
| `perif_spi_tx_test`, `perif_spi2_tx_test` (`riscv-dv/custom_tests/plan_e/`) | Original hw071 regressions. |
| `scripts/regress.py` `sdboot` (`:34,543-567`), with `src/tb/sd_card_spi_model.sv` | Stage 0 + stage 1 burst copy end to end. `pv_s4` compared 37 503 SPI2 bytes pin = bus (`docs/PERIPHERAL_VERIFICATION.md:245`). |
| `tests/unit/apb/run.sh:10-14` | **Lint only** for `apb_spi_burst`. No unit TB exists for `asb` or `simple_spi`. The bridge TB `src/tb/apb/tb_axi_apb_bridge.sv` does not include SPI. |

**New tests needed**

1. A unit TB `tests/unit/apb_spi/`:
   - Native `simple_spi_apb` against the current `a2w`/`asb`+`simple_spi` as a reference model,
     both driven with random APB traffic (register access, SPDR push/pop, burst lo/hi, window
     writes) with `apb_checker` attached.
   - Compare `prdata`, PSLVERR, pin traces, and `wfwe`/`rfre` pulse counts (exactly once).
   - The throw-away bench behind §6 is the seed for this.
2. Directed tests:
   - SPSR W1C of SPIF and WCOL separately (currently only in `apb_irq`).
   - SPCR SPE=0 flush.
   - `sb`/`sh` to SPDR at non-zero lanes (lowest-strobe rule).
   - SPI-flash +0x20 alias read-back.
   - SPI2 `lw` at +0x24 returns `hi_q`.
   - Burst after a watchdog abort.
3. Burst at /8 and /32 with the SD model returning a pattern, so the data is non-constant. The
   current test sees only zeros.
4. Re-run `perif`, `sdboot` and `opensbi` with `APB_NATIVE_SPI` on and off: identical results
   are required (Tier 2 rule, `docs/APB_PERIPHERAL_MIGRATION_PLAN.md:389`).

## 9. Open questions for a human

1. **Underflow and overflow**: keep the upstream behaviour (an SPDR read on empty pops and
   corrupts RX; an SPDR write on full sets WCOL *and* overwrites), or gate `rfre` with
   `~rfempty` and `wfwe` with `~wffull`? Gating is a software-visible change, though no shipped
   software triggers it.
2. **Burst watchdog**: it covers the whole burst, so the burst fails at ≤ /1024. Make it per
   byte, or document the limit? Neither stage 0 nor stage 1 bursts below /2 today.
3. **SPI-flash aliasing** at +0x20..0x7F: keep it, or answer PSLVERR? Keeping it is the "no
   change" choice. PSLVERR would be cleaner but is visible.
4. Is the burst **speed-up** wanted, given the FSM was "ported cycle for cycle" because it was
   silicon-proven? Or must the first native step keep its cadence exactly?
5. One module with `BURST_EN`, or a front end inside `simple_spi.sv` under an `ifdef`?
   (Plan Tier 2 asks for a define per IP.)
6. Fix the wrong reset comment (`ss.sv:74`, "synchronous") while the file is open? This is
   documentation only.
7. Not verified: whether any silicon software other than stage 0/1 (Linux driver, DTS) uses
   either SPI. No DTS or driver reference was found in this repo search, which was limited to
   `.c/.h/.S/.dts/.py`.
