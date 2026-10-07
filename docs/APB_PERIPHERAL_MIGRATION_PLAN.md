# Peripheral Bus Migration Plan: Wishbone / per-port AXI → APB

Status: **DONE in simulation (Phases 0-5)**; silicon gates (§8.6) and deferred formal (Phase 5b) open · Branch: `linux_boot_apb` (cut from `imac_main` @ `336bff0`) · Written 2026-10-07

> Branch note: earlier drafts said `linux_boot_ahb`. That was a typo; that branch was deleted.
> All of this work is on `linux_boot_apb`.

## 1. Goal

Put every low-bandwidth, register-mapped peripheral behind **one AXI4 port on the
crossbar → one AXI4-to-APB bridge → an APB bus**. That lets us retire:

- the `axim2wbsp` pipelined-Wishbone bridge (`soc/axi2wb_bridge/*`, ~3.4 k lines), which wrote
  zero data on silicon;
- `wb_intercon` / `wb_mux` and its dead slave windows (IMEM, DMEM, CLINT, PLIC, UART1, SPI2);
- the STB-hold, `io_captured_addr` and swizzle glue in `soc_top.sv` (hw043/045/067/071 fixes);
- the per-peripheral AXI shims `uart_axi.sv` and `spi2_axi.sv` (and `wb_axi_slave` for the PLIC,
  if Phase 4 is done).

The **CLINT stays on its own 64-bit AXI port.** RV64 software does single 64-bit accesses to
`mtime`/`mtimecmp`. A 32-bit APB bus would split them into two transfers and risk torn reads
and spurious timer interrupts.

The software-visible address map does **not** change: no DTS, OpenSBI, stage-0 or test changes.

## 2. Current vs target topology

### Current

```
xbar idx0 (io) ─► axim2wbsp ─► STB-hold/swizzle glue ─► wb_intercon ─► UART2, GPIO, SPI-flash, I2C, PTC
xbar idx3      ─► spi2_axi      ─► simple_spi (SPI2)
xbar idx4      ─► uart_axi      ─► uart_top   (UART1)
xbar idx5      ─► wb_axi_slave  ─► clint_top  (64-bit)
xbar idx6      ─► wb_axi_slave  ─► plic_top   (32-bit)
xbar idx1 ram, idx2 boot ROM
```

### Target (after Phase 3; Phase 4 optional)

```
xbar idx0 (apb) ─► axi_apb_bridge ─► apb_decoder ─┬─ apb2wb_classic ─► uart_top   (UART1)
                                                  ├─ apb2wb_classic ─► uart_top   (UART2)
                                                  ├─ apb2wb_classic ─► gpio_top
                                                  ├─ apb2wb_classic ─► simple_spi (SPI-flash)
                                                  ├─ apb2wb_classic ─► simple_spi (SPI2)
                                                  ├─ apb2wb_classic ─► i2c_master_top
                                                  ├─ apb2wb_classic ─► ptc_top
                                                  └─ (Phase 4) apb2wb_classic ─► plic_top
xbar idx1 ram (axi_cdc → MIG), idx2 boot ROM, idx3 CLINT (wb_axi_slave, DW=64), idx4 PLIC (until Phase 4)
```

There are 7 crossbar slaves today, 5 after Phase 3 and 4 after Phase 4. Leaving everything on
per-port AXI would have needed about 11.

## 3. Address map (unchanged for software)

### AXI crossbar `AddrMap` (`axi_intercon.sv:527`) after Phase 3

| idx | Slave | Range (end exclusive) |
|---|---|---|
| 0 | APB bridge | `0x2000_0000`–`0x2000_1000` |
| 1 | DRAM (MIG) | `0x8000_0000`–`0x8800_0000` |
| 2 | Boot ROM | `0xFFFF_F000`–`0xFFFF_F400` |
| 3 | CLINT | `0x2001_0000`–`0x2002_0000` |
| 4 | PLIC | `0x2100_0000`–`0x2200_0000` |

Phase 4 removes idx 4 and adds a second rule `0x2100_0000`–`0x2200_0000 → idx 0`.

The two split IO rules (`0x80–0x280`, `0x300–0x1000`) and the UART1/SPI2 rules collapse into
one 4 KB rule.

### APB slot map (inside `apb_decoder`, same bases as today)

| PSEL | Peripheral | Base | Size | Data width | Notes |
|---|---|---|---|---|---|
| 0 | UART1 (16550) | `0x2000_0000` | 128 B | 8 | regs at 4-byte stride (`adr[4:2]`) |
| 1 | UART2 (16550) | `0x2000_0080` | 128 B | 8 | regs at 4-byte stride |
| 2 | GPIO | `0x2000_0100` | 256 B | 32 | `adr[4:2]`, byte strobes |
| 3 | SPI-flash | `0x2000_0200` | 128 B | 8 | `adr[4:2]` |
| 4 | SPI2 (SD card) | `0x2000_0280` | 128 B | 8 | `adr[4:2]`; stage-0 boot depends on it |
| 5 | I2C | `0x2000_0300` | 256 B | 8 | `adr[4:2]` |
| 6 | PTC | `0x2000_0400` | 256 B | 32 | `adr[5:2]`, **sel forced to 4'b1111** (see §6.5) |
| 7 | PLIC (Phase 4) | `0x2100_0000` | 16 MB | 32 | `adr[23:0]` |
| — | holes in `0x2000_0000`–`0x2000_1000` | | | | decoder answers **PSLVERR**, which the core takes as an access fault |

Today an access to a hole in the Wishbone window has no slave to ack it, so the bus hangs.
After the change it faults instead. That is a deliberate behaviour improvement, and §8 has a
test for it.

## 4. New RTL blocks

Everything goes in a new `src/soc/apb/` directory.

### 4.1 `axi_apb_bridge.sv`: AXI4 slave → APB4 master

Start from `soc/core/wb_axi_slave.sv`. Its FSM is silicon-proven: it honours `awlen`/`arlen`,
lets writes win a tie, and registers every output. We change the back end from classic
Wishbone to APB, and fix the one known gap: it only writes the first beat of a write burst.

**Parameters:** `ID_WIDTH = 6` (`AxiIdWidthSlaves`), `AXI_DW = 64`, `APB_DW = 32`, `ADDR_W = 32`.

**Ports:**
- an AXI4 slave port, with the same ports as `wb_axi_slave` plus `awsize/arsize` and
  `awprot/arprot`;
- an APB4 master port: `paddr, pprot, psel, penable, pwrite, pwdata[31:0], pstrb[3:0]`,
  `prdata[31:0], pready, pslverr`.

**FSM:**

```
S_IDLE      : AW (priority) or AR handshake. Latch addr, id, len, size, burst. beat=0, err=0.
S_WR_W      : accept ONE W beat (wready=1), latch wdata/wstrb/wlast        -> S_SETUP
S_RD_GO     :                                                              -> S_SETUP
S_SETUP     : psel=1, penable=0                                            -> S_ACCESS
S_ACCESS    : psel=1, penable=1; wait pready. err |= pslverr.
              if 8-byte access and first half done -> addr+=4, S_SETUP (second half)
              write: if !wlast  -> addr += 2^size (INCR) , S_WR_W
                     else       -> S_WR_RESP
              read : latch prdata into rdata lane       -> S_RD_RESP
S_WR_RESP   : bvalid, bresp = err ? SLVERR : OKAY                          -> S_IDLE on bready
S_RD_RESP   : rvalid, rresp = pslverr_of_beat ? SLVERR : OKAY, rlast=(beat==len)
              on rready: last ? S_IDLE : (addr += 2^size, beat++, S_RD_GO)
```

**Rules the bridge must enforce. Each one gets an SVA in §8.1.**

1. **One APB transfer per AXI beat**, plus a second transfer for the upper half of an 8-byte
   access. No beat is dropped and none is repeated. This fixes the `wb_axi_slave` first-beat-only
   limitation.
2. **Lane selection uses `addr[2]`.**
   - Writes: `pwdata = addr[2] ? wdata[63:32] : wdata[31:0]` and
     `pstrb = addr[2] ? wstrb[7:4] : wstrb[3:0]`.
   - Reads: `rdata` puts the 32-bit word on the lane matching `addr[2]`. Replicating it in both
     halves, as `wb_axi_slave` DW=32 does, is also legal and simpler; pick one and test it.
   - This is the exact class of bug that hit the CLINT at `+4` (see the `g_dw64` comment in
     `wb_axi_slave.sv`). Cover every offset in tests.
3. **~~8-byte accesses (`size==3`) become two APB transfers~~ — AMENDED 2026-10-07.** `AxSIZE`
   does not carry the access width on this SoC: the core's uncached master and the debug-module
   FSM drive `size = 3` for *every* access (`UC_AXSIZE_REAL` is undefined in
   `axi_intercon.vh`) and encode the real width in `wstrb` and the real word in `addr[2]`.
   Splitting on `size` would turn every `lw` at a `+0` offset into two reads, and reads have
   side effects (MCR at `+0x10` would drag LSR at `+0x14` along and clear its error bits). So:
   - **write:** one APB write per 32-bit half whose `wstrb` nibble is non-zero, low half first
     (an `sd` gives two; a beat with no strobes gives none);
   - **read:** one APB read of the word `addr[2]` selects, returned in **both** halves of
     `rdata` (the old Wishbone path never read two registers either).
   - **8-bit slaves:** read data is zero-extended (not replicated as `uart_axi.sv` did, which
     made `lwu` of SCR return `0x42424242`); write data is the lowest strobed byte.
4. **`paddr`, `pwrite`, `pwdata`, `pstrb` and `pprot` are registered** and stay stable from SETUP
   until the `pready` cycle. Do not drive them combinationally from AXI inputs. The silicon-only
   zero-data failures all came from paths whose outputs could move mid-transfer.
5. **`penable` drops the cycle after `pready`.** So between two transfers there is always at
   least one cycle with `stb=0` at the Wishbone adapters. That resets every
   `ack <= cyc & stb & ~ack` slave and rules out double writes and double FIFO pops.
6. **Optional `APB_PREADY_WDOG` define:** after N cycles without `pready`, finish the transfer
   with SLVERR so a broken peripheral can't wedge the core. This follows the project's existing
   `*_WDOG` pattern. Default it off until it's needed.
7. **Reset is `~reset_n | dbg_ndmreset`,** the same as the existing shims.

`wrap` bursts are not supported. Treat them as INCR: no master issues them, and the core's
uncached path and the debug FSM are single-beat (`data_path.sv:3429`). Add an assertion so a
WRAP burst gets noticed.

### 4.2 `apb_decoder.sv`: one APB master → N APB slaves

- **Parameters:** `N_SLV`, plus `BASE[N]` and `MASK[N]` arrays, the same style as `wb_intercon`'s
  `MATCH_ADDR`/`MATCH_MASK`.
- **Request fan-out:** `psel_o[i] = psel_i & hit[i]`. `paddr`, `penable`, `pwrite`, `pwdata` and
  `pstrb` are broadcast to all slaves.
- **Response mux:** `prdata`, `pready` and `pslverr` come from the hit slave.
- **No hit (hole):** answer `pready=1, pslverr=1, prdata=0` immediately.
- **Assert** that `hit` is one-hot-or-zero.
- A slot with `MASK = 0` is disabled, so a slot can be reserved before it is wired.

PULP's `axi_lite_to_apb` does this as well, but it needs struct types and equal AXI-Lite/APB
widths. A ~40-line plain-port decoder fits `soc_top`'s style and is trivial to verify.

### 4.3 `apb2wb_classic.sv`: APB slave → classic Wishbone master

This is how the peripheral slaves change in Tier 1 (§6): the OpenCores IP stays as it is, and a
thin adapter sits in front of it.

```systemverilog
module apb2wb_classic #(
    parameter int DW        = 32,     // 8 or 32: slave data width
    parameter int ADR_LO    = 2,      // first paddr bit the slave decodes
    parameter int ADR_W     = 3,      // number of address bits the slave takes
    parameter logic [3:0] FORCE_SEL = 4'b0000  // non-zero: drive this instead of pstrb (PTC)
)(
    input  logic        psel, penable, pwrite,
    input  logic [31:0] paddr, pwdata,
    input  logic [3:0]  pstrb,
    output logic [31:0] prdata,
    output logic        pready, pslverr,
    output logic [ADR_W-1:0] wb_adr,
    output logic [DW-1:0]    wb_dat_o,
    input  logic [DW-1:0]    wb_dat_i,
    output logic [DW/8-1:0]  wb_sel,
    output logic        wb_we, wb_cyc, wb_stb,
    input  logic        wb_ack, wb_err
);
    assign wb_cyc   = psel & penable;        // ACCESS phase only
    assign wb_stb   = wb_cyc;                // held until pready by APB rules
    assign wb_we    = pwrite;
    assign wb_adr   = paddr[ADR_LO +: ADR_W];
    assign wb_dat_o = pwdata[DW-1:0];
    assign wb_sel   = (FORCE_SEL != 0) ? FORCE_SEL[DW/8-1:0] : pstrb[DW/8-1:0];
    assign pready   = wb_ack | wb_err;
    assign pslverr  = wb_err;
    assign prdata   = {{(32-DW){1'b0}}, wb_dat_i};
endmodule
```

Why it is correct for every peripheral on this SoC:

- **Address, data, write enable and strobes never move during the access.** APB requires them to
  be stable from SETUP until `pready`, and the bridge registers them (§4.1 rule 4). That is
  exactly the classic-Wishbone guarantee the old pipelined bridge broke, which was the hw071
  root cause.
- **`stb` is held until `ack`, then drops for at least one cycle** (§4.1 rule 5). Each slave
  therefore sees exactly one access per APB transfer.
- **Slaves with a combinational `ack`** (`ptc_top.v:173`) complete in zero wait states. Slaves
  with a registered `ack` (gpio, i2c, simple_spi, uart_wb) add one or more wait states. Both
  are legal.

## 5. Phased execution

Each phase sits behind a define, so the previous build stays one flag away until silicon
proves the new path. A phase is not done until its exit gate passes.

### Phase 0: Baseline (no RTL change)

1. Run out-of-context synthesis of `soc_top` on the current tree and record LUT, FF and BRAM
   counts for:
   - `axi_intercon`
   - `axi2wb_bridge_inst`
   - `wb_intercon0`
   - `uart_axi_inst`, `spi2_axi_inst`, `clint_axi_inst`, `plic_axi_inst`
   - core-clock WNS
2. Run the full regression and the `PERIF_TEST` directed set (§8.3) on VCS and Verilator.
   Archive the logs as the reference.
3. Record the current silicon reference for this bitstream: SD stage-0 boot, OpenSBI banner,
   Linux shell, and UART1 SCR `0xA5` write/readback.

**Exit gate:** the numbers are written down in this doc's appendix.

### Phase 1: New blocks plus unit verification (no SoC change)

1. Write `axi_apb_bridge.sv`, `apb_decoder.sv` and `apb2wb_classic.sv` in `src/soc/apb/`.
2. Write `src/soc/apb/apb_checker.sv`, a bindable SVA module (§8.1).
3. Write the unit test bench `src/tb/apb/tb_axi_apb_bridge.sv` (§8.2).
4. ~~Formal proof~~: **deferred** to after Phase 5 (see §8.2). Not part of this phase's gate.

**Exit gate:** the unit TB passes 10 k random transactions with zero assertion failures, under
both VCS and Verilator lint (`-Wall` clean).

### Phase 2: Move the five Wishbone peripherals (`+define+APB_PERIPH`)

`soc_top.sv`, under `` `ifdef APB_PERIPH ``:

1. Replace the `axim2wbsp` instance on the `io_*` port with `axi_apb_bridge`. The `io_*` wires
   from `axi_intercon` are reused unchanged.
2. Instantiate `apb_decoder` with slots 1, 2, 3, 5 and 6 (UART2, GPIO, SPI-flash, I2C, PTC).
   Leave slots 0 and 4 unmapped for now; UART1 and SPI2 are still on their own crossbar ports,
   which win the decode.
3. Instantiate one `apb2wb_classic` per peripheral and rewire each peripheral's `wb_*` inputs
   from `wb_m2s_<p>_*` to the adapter. Keep the address slicing exactly as it is today:

   | Peripheral | DW | ADR_LO | ADR_W | FORCE_SEL |
   |---|---|---|---|---|
   | UART2 `uart16550_1` | 8 | 2 | 3 | – |
   | GPIO `gpio_module` | 32 | 2 | 3 | – (the GPIO input is `{adr[4:2], 2'b0}`: keep the `2'b0` pad at the instance) |
   | SPI-flash `spi1` | 8 | 2 | 3 | – |
   | I2C `i2c_master_inst` | 8 | 2 | 3 | – (still `wb_rst_i=0`, `arst_i=reset_n`; unchanged) |
   | PTC `ptc_top_inst` | 32 | 2 | 4 | `4'b1111` (instance pads `{10'b0, adr, 2'b0}`) |

4. Exclude the old path under `` `ifndef APB_PERIPH ``:
   - `axim2wbsp`
   - the `io_captured_addr` capture
   - the `bridge_wb_*` STB-hold, swizzle and `keep` nets
   - the dead `dbg_wb_*` / `store_aligner` / `load_aligner` swizzle block, which the debug
     module no longer uses; it now goes through the `sb` AXI master
   - `wb_intercon0` and all `wb_m2s_*` / `wb_s2m_*` declarations and tie-offs
5. `axi_intercon.sv`: no change in this phase. idx 0 keeps its two rules.
6. `tb_mig_top.sv:495`: the `PERIF_TEST` monitor probes `DUT.wb_m2s_io_*`. Add an `APB_PERIPH`
   variant that probes the APB bus (`psel & penable & pready & pwrite`: print `paddr` and
   `pwdata`).
7. Add `+define+APB_PERIPH` and the three new files to `filelist.f`. Keep the old bridge files
   listed for now, because the `ifndef` build still needs them.

**Exit gate:** all of §8.3 and §8.4 pass with `APB_PERIPH` on and off, with identical results,
plus silicon gate §8.6 items 1–5.

### Phase 3: Move UART1 and SPI2 onto APB, and shrink the crossbar

1. `apb_decoder`: enable slot 0 (UART1, `0x2000_0000`) and slot 4 (SPI2, `0x2000_0280`).
2. Rewire `uart16550_0` and `spi2` through `apb2wb_classic` (DW=8, ADR_LO=2, ADR_W=3). Remove
   the `uart_axi_inst` and `spi2_axi_inst` instances.
   - **Check before deleting `uart_axi.sv`:** its header says it relies on Wishbone `wre`
     one-shot behaviour so that THR is not pushed twice. Read that section and confirm
     `apb2wb_classic` meets the same condition. It should, by §4.1 rule 5, and §8.3 test T5
     proves it.
3. `axi_intercon.sv`:
   - `NoSlaves` 7 → 5.
   - Renumber: CLINT 5 → 3, PLIC 6 → 4.
   - Replace the UART1, SPI2 and two IO rules with the single `0x2000_0000`–`0x2000_1000 → 0`
     rule.
   - Delete the SPI2/UART1 slave port blocks (~lines 152–235 and 745–900) and their `o_*`/`i_*`
     ports.
   - Fix the `rule_t [7:0] AddrMap` array size: it must equal `NoAddrRules` in `xbar_cfg`.
   - `AxiIdWidthSlaves` is unchanged because `NoMasters` is unchanged, so the downstream
     `ID_WIDTH(6)` parameters stay valid.
4. Update `axi_intercon.vh`, which claims to be generated by `axi_intercon_gen`. That generator
   (and FuseSoC) is not installed anywhere on this machine, so hand-edit it and remove the
   `AUTOGENERATED` claim. Also update the `soc_top` port hookups for `spiax_*`, `uartax_*`,
   `clintax_*` and `plicax_*`.

**Exit gate:** §8 repeated in full, plus silicon gate §8.6 in full. The SD boot gate matters
most, because stage 0 uses SPI2.

### Phase 4 (optional): Move the PLIC onto APB

Do this only once Phase 3 has run Linux on silicon with no faults. The PLIC is on the interrupt
path that took longest to bring up. Recommended: do it, because the PLIC is a pure 32-bit
register slave. It is low priority, though.

1. Add `apb_decoder` slot 7 at `0x2100_0000`, mask `0xFF00_0000`. Instantiate `apb2wb_classic`
   with DW=32, ADR_LO=0, ADR_W=24 (`plic_top` takes a byte address `adr[23:0]`, as
   `wb_axi_slave` passes it today).
2. Crossbar: `NoSlaves` 5 → 4. Point the PLIC rule at idx 0 (the decoder now sees two windows).
   Remove `plic_axi_inst`.
3. Re-run the PLIC tests in §8.3 and the interrupt part of §8.6.

### Phase 5: Cleanup

1. Delete `soc/axi2wb_bridge/`, `soc/WishboneInterconnect/`, `soc/core/uart_axi.sv` and
   `soc/core/spi2_axi.sv`. Keep `wb_axi_slave.sv`, because the CLINT still uses it.
2. Remove the `APB_PERIPH` define. The APB path becomes the only path, and the `ifndef` blocks
   are deleted.
3. Update every place that still names the old blocks:
   - `src/filelist.f`, `src/verilator.f` and the other `filelist_*.f` variants;
   - `run_synthesis_y2.tcl` (`read_verilog $SOC_DIR/axi2wb_bridge/*` at ~line 1803, plus the
     `wb_m2s_*` ILA comments around line 188);
   - `src/soc/ila_mark_debug.xdc` (`wb_m2s_uart1_*` probes at line 91): replace them with APB
     probes (`*apb_psel*`, `*apb_penable*`, `*apb_pready*`, `*apb_paddr*`, `*apb_pwdata*`);
   - `src/soc/warning_waivers.tcl:32` (axi2wb waiver);
   - the `rob.sv:534` comment that mentions the `FORMAL` macro collision with `axi2wb_bridge`.
4. Update `docs/LINUX_BRINGUP_GUIDE.md`, `README.md` and any bus diagram to the new topology.
5. Run Phase 0's synthesis again and fill in the appendix with before/after numbers.

### Phase 5b (deferred): Formal proof of `axi_apb_bridge`

After Phase 5 and a fully passing regression on the APB-only tree. Scope as in §8.2.

### Phase 6 (optional, per peripheral): Native APB front ends

See §6, Tier 2. Do this only if the area or timing numbers from Phase 5 show the adapters
matter. They should be a few LUTs each, so this is unlikely to be worth the IP surgery.

## 6. Changing the peripheral slaves

### Tier 1 (the plan above): keep the IP, put an adapter in front

None of the OpenCores or in-house peripheral RTL changes. Only the bus they see changes: the
holding, lane and stride behaviour that used to be rebuilt in `soc_top` glue is now guaranteed
by the APB protocol and the bridge. The only peripheral-specific settings are the adapter
parameters in the Phase 2 table.

### Tier 2 (optional): replace each peripheral's Wishbone interface with native APB

Each IP has a small, separate bus front end that can be swapped without touching the core
logic. The rule for all of them:

- writes commit on `psel & penable & pwrite`, with `pready = 1`, which happens exactly once per
  transfer;
- reads with side effects (FIFO pops, interrupt-status clears) commit on
  `psel & penable & ~pwrite & pready`, also exactly once;
- `prdata` must be valid in the `pready` cycle.

| IP | Wishbone front end to replace | Notes |
|---|---|---|
| uart16550 | `uart_wb.v` (state machine at line 190) → new `uart_apb.v` feeding `uart_regs` the same `we_o/re_o/adr/dat` | RBR read pops the RX FIFO, IIR read clears THRE, THR write pushes TX. Check `uart_regs`' `re_o` timing so each happens exactly once. This is the riskiest of the five. |
| simple_spi | `wb_acc` / `ack_o` logic (`simple_spi.sv:167`) | TX FIFO write (`wfwe`) and RX FIFO read (`rfre`) must stay single-shot. Today `wfwe` needs `stb & ack` in the same cycle (hw071), so the native version is simpler. |
| i2c_master_top | `wb_ack_o` and `wb_wacc = we & ack` (line 158) | Becomes `psel & penable & pwrite`. The CR command bits self-clear and are unaffected. |
| gpio_top | `wb_acc` / `wb_ack_o` (line 152) | Plain registers with no side effects. Trivial. |
| ptc_top | combinational ack and err (line 173) | Decide whether a non-`4'b1111` strobe gives PSLVERR (upstream behaviour) or is ignored (today's forced sel). Keep today's behaviour. |

Each conversion is its own commit behind its own define (`APB_NATIVE_UART`, …). The same
§8 tests pass before and after.

## 7. Risk register

| # | Risk | Likelihood | Mitigation |
|---|---|---|---|
| R1 | Byte-lane or `addr[2]` mistake (the CLINT `+4` class of bug) | Medium | §4.1 rule 2; test T2 sweeps every offset and access size; SVA on lane select |
| R2 | Side-effect register accessed twice (double TX char, lost RX byte) | Low | §4.1 rule 5; tests T5 and T6 count TX-line characters and FIFO levels |
| R3 | Silicon-only fault that zero-delay sim can't show (the history here) | Medium | Registered APB outputs (§4.1 rule 4); no combinational AXI→APB paths; ILA on the APB bus from the first bitstream; UART1 SCR probe as the first silicon check |
| R4 | Crossbar renumbering breaks routing to CLINT or PLIC | Low | T9 checks every slave's decode; the `AddrMap` array size is checked by the `addr_decode` assertions |
| R5 | Hole accesses used to hang and now fault | Low (it's an improvement) | T8; make sure no software relies on probing holes |
| R6 | Stage-0 SD boot depends on SPI2 | High impact | SPI2 moves only in Phase 3, after Phase 2 is proven on silicon; `sd_card_spi_model.sv` sim boot before any bitstream |
| R7 | Debug module path (`sb` master when halted) differs from the core's | Low | T10 runs the register sweep through the debug module (OpenOCD `mww`/`mdw`) as well as from the core |
| R8 | Separate synthesis scripts drift from `filelist.f` | Medium | Phase 5 step 3 lists every file; grep for `axi2wb`/`wb_intercon` must come back empty |

## 8. Verification plan

### 8.1 Assertions (`apb_checker.sv`, bound to the bridge's APB port and to every decoder output)

APB4 protocol:

- `psel & ~penable |=> psel & penable`: SETUP is always followed by ACCESS.
- `psel & penable & ~pready |=> psel & penable & $stable({paddr,pwrite,pwdata,pstrb,pprot})`.
- `psel & ~penable |=> $stable({paddr,pwrite,pwdata,pstrb,pprot})`.
- `psel & penable & pready |=> ~penable`: one transfer per access.
- `~psel |-> ~penable`.
- `pslverr |-> psel & penable & pready`.
- Decoder: `$onehot0(psel_o)`, and the hit slave matches `paddr`.

AXI side of the bridge:

- valid stays high until ready, and the payload is stable while valid is high (AW, W, AR, B, R).
- `rlast` is high exactly on beat `arlen`.
- one B per AW, and `arlen+1` R beats per AR.
- Bridge invariant: number of APB transfers = beats + (number of 8-byte beats). Use a counter
  property.
- No WRAP bursts (warning assertion).

Enable these in every sim (VCS `bind`, Verilator `--assert`).

Implementation notes (Phase 1): `PENABLE` is broadcast, so a checker on decoder output *i*
takes `.penable(penable && psel_o[i])`. The checker has an `abort` input: an
`APB_PREADY_WDOG` time-out deliberately ends a transfer without `PREADY`, and the checker skips
that cycle and the next.

### 8.2 Unit level (`tb/apb/tb_axi_apb_bridge.sv`)

- **Test bench:** an AXI4 master driver (random size 0–3, offset, len 0–7, INCR) feeding the
  bridge and decoder, with 8 APB slave models.
- **Slave models:** behavioural register files with random `pready` latency (0–5 cycles),
  programmable `pslverr`, and a "side-effect" register that counts accesses.
- **Scoreboard:** a reference memory model predicts read data and `bresp`/`rresp`, and checks
  the APB transaction log against expected beats, addresses, lanes and strobes.

Directed cases:

1. Single byte, half, word and dword at every offset in 0–7 of a slot.
2. 8-byte access split into two transfers; read data assembled correctly.
3. Write burst with `len=3`: four APB writes at incrementing addresses (the regression for
   `wb_axi_slave`'s first-beat-only gap).
4. Read burst.
5. AW and AR in the same cycle: write wins and the read is served next.
6. W arriving before AW, and AW before W.
7. `bready`/`rready` held low for many cycles: no lost or duplicated response.
8. PSLVERR on a middle beat of a burst gives SLVERR in `bresp`, and the R beat carries its
   own `rresp`.
9. Hole address: PSLVERR, then SLVERR or DECERR back to AXI, and no hang.
10. Reset in the middle of a transfer: comes back to IDLE cleanly.
11. With `APB_PREADY_WDOG`: a stuck slave times out with SLVERR.

Random: 10 k transactions per seed, at least 20 seeds, with zero scoreboard or SVA errors.

**Formal: deferred.** Done only after Phase 5, once every regression passes on the final
APB-only tree. Tooling on this machine: SymbiYosys/yosys and open-source SMT solvers are **not**
installed; Synopsys VC Formal (`vcf` X-2025.06, `VC-FORMAL-FSV` licensed) is. Pick one then. Prove:

- (a) every AW eventually gets a B and every AR gets `len+1` R beats, given a fair `pready` and
  ready inputs;
- (b) the §8.1 APB properties hold;
- (c) the transfer-count invariant holds.

The bridge FSM is under ~10 states, so bounded proofs plus k-induction should close quickly.

### 8.3 SoC level: directed tests (`riscv-dv/custom_tests/plan_e`, `+define+PERIF_TEST`)

Existing tests. Run each one before the change (reference) and after every phase:

- `perif_uart_cfg.S`, `perif_uart2_cfg.S`, `perif_uart_tx_test.S`
- `perif_gpio_rw.S`, `perif_gpio_test.S`
- `perif_spi_tx_test.S`, `perif_spi2_tx_test.S`
- `perif_i2c_cfg.S`, `perif_ptc_timer.S`
- `st_uart_min.S`, `st_uart_rb.S`, `st_uart_2sw.S`, `st_v_uart_off0.S`, `st_v_uart_same.S`,
  `refcnt_collide_uart.S`
- `mmio_bus_test.S`, `mmio_during_irq_test.S`, `smode_uncached_mmio_test.S`
- PLIC: `st_plic_*.S`, `plic_*_test.S`, `st_v_plic_off4.S`, `vm_int_plic_during_walk.S`
- CLINT (routing check after the renumbering): `clint_*.S`, `st_v_clint_same.S`,
  `test_clint_sd.S`

New tests to add:

| ID | Test | Checks |
|---|---|---|
| T1 | `apb_reg_sweep.S` | Write and read every RW register of all 7 (8) peripherals with a walking pattern (UART SCR, GPIO out/dir, PTC LRC/HRC, I2C PRER, SPI SPER). Covers every slot. |
| T2 | `apb_lane_sweep.S` | GPIO (32-bit) and UART SCR (8-bit): `sb/sh/sw/sd` and `lb/lbu/lh/lw/ld` at every legal offset. Compare against expected lane placement. Includes `ld`/`sd` (8-byte split). |
| T3 | `apb_b2b.S` | Back-to-back stores to different peripherals with no gap, then read-back. |
| T4 | `apb_load_after_store.S` | Store then immediately load the same register (single-outstanding ordering). |
| T5 | `apb_uart_thr_once.S` | Write N characters to THR. The `PERIF_UART` monitor must see exactly N frames: no duplicate push. |
| T6 | `apb_uart_rbr_once.S` | TB drives N characters on RX. Reading RBR N times returns them in order and LSR.DR then clears: no double pop. |
| T7 | `apb_spi_fifo.S` | Push 4 bytes to SPI TX FIFO; `PERIF_SPI` monitor sees 4 bytes on MOSI; RX FIFO level is correct. |
| T8 | `apb_hole_fault.S` | Load and store to a hole (for example `0x2000_0500`, `0x2000_0FF8`): expect a load/store access fault trap (mcause 5/7), no hang, and the trap handler returns. |
| T9 | `apb_decode_map.S` | One access to each crossbar slave (DRAM, ROM read, CLINT `mtime`, PLIC priority, APB slots): proves the renumbered `AddrMap`. |
| T10 | debug-module sweep | Halt the core and run T1's register writes and reads via the debug module abstract access (the `sb` master path). Use the existing JTAG/remote-bitbang flow in sim, or OpenOCD `mww`/`mdw` on the board. |
| T11 | interrupt per peripheral | UART RX, GPIO, SPI, I2C and PTC raise their irq. The PLIC claim/complete path works (the source numbers don't change, but this is the end-to-end check after the bus change). |

Pass criterion: `gp=1` (the existing `perif_*` convention), monitor output matches the expected
counts, and zero SVA failures.

### 8.4 SoC level: regression and boot sims

1. Full riscv-dv regression (VCS on the VM via `make all`, plus local Verilator). Pass rate must
   match the Phase 0 baseline exactly.
2. Stage-0 SD boot in simulation with `tb/sd_card_spi_model.sv`: the SPI2 path. Required
   before any Phase 3 bitstream.
3. OpenSBI boot to banner in simulation: UART1 path plus CLINT/PLIC init.
4. Optional, long: Linux boot to `console_init` in simulation (tracer off).

### 8.5 Area and timing

- Out-of-context synthesis after Phases 2, 3 and 5. Fill in the appendix table.
- Expected direction: crossbar LUT/FF down (two fewer master ports after Phase 3), bridge
  logic down (`axim2wbsp`'s FIFOs and skid buffers replaced by a ~10-state FSM), and a small
  number of new LUTs for the decoder and adapters. Investigate any increase before moving on.
- Core-clock WNS must not get worse. The APB path is fully registered, so it should improve.

### 8.6 Silicon gates (each bitstream, in order; stop at the first failure)

ILA on `apb_psel`, `apb_penable`, `apb_pready`, `apb_pwrite`, `apb_paddr` and `apb_pwdata[7:0]`
for the first bitstream of every phase.

1. JTAG attach. OpenOCD `mww 0x2000001C 0xA5` then `mdw 0x2000001C` gives `0xA5`. This is the
   UART1 SCR probe that failed on the old bridge; for Phase 2, use UART2 SCR at `0x2000009C`.
2. GPIO: write the LED pattern and see the LEDs; read back the same value.
3. PTC: start the counter, read it twice, and see it increment.
4. I2C: write PRER and read it back.
5. Stage-0 SD boot completes and the 32 KB read checksum matches (Phase 3 and later: the SPI2
   path).
6. OpenSBI banner on UART1.
7. Linux boots to an interactive root shell with zero faults, and `cat /proc/interrupts` shows
   the timer ticking.
8. Soak: Linux idle for 30 minutes plus a UART RX interrupt test, if a serial node is enabled
   for the test.

## 9. Effort estimate

| Phase | Work | Estimate |
|---|---|---|
| 0 | Baseline measurements | 0.5 day |
| 1 | 3 RTL blocks + SVA + unit TB | 3–4 days |
| 2 | Integrate 5 peripherals, TB monitor, tests T1–T9, silicon gates 1–4 | 3 days |
| 3 | UART1/SPI2 + crossbar shrink, full §8, silicon gates 1–8 | 2–3 days |
| 4 | PLIC (optional) | 1 day |
| 5 | Cleanup, docs, area report | 1 day |
| 6 | Native APB front ends (optional) | 1 day per peripheral, UART 2 |

Critical path: Phases 1 → 2 → 3, about 2 weeks including silicon turnarounds.

## 10. Execution record (2026-10-07)

All commits on `linux_boot_apb`. Simulator: Verilator 5.028 unless noted. Regression runs are
under `regress_runs/` (not in git).

| Phase | Commit | Result |
|---|---|---|
| 0 | `0900070` | Baseline on the unmodified RTL: act 310 + 2 waived, rvtests 109 + 5 waived, dv 13/13, dtest2 8/8 self-checking, trapsafe 10/10, Dhrystone 20/20, boot ROM pass; new `perif` suite 36/37; SD boot pass; OpenSBI -> `Linux version` pass. Area: Appendix A. |
| 1 | `0900070` | Bridge, decoder, adapter, checker: `-Wall` lint clean; unit TB 20 seeds x 10k random transactions, with and without `APB_PREADY_WDOG`, plus VCS 3 seeds each: all pass, 0 SVA failures. Five injected bridge bugs (dropped high half, stuck PENABLE, wrong lane, `addr[2]` ignored on reads, BRESP ignoring errors) are each caught. |
| 2 | `26688b4` | `APB_PERIPH` (5 peripherals): every suite identical to Phase 0; perif 47/48 (`mmio_bus_test` waits for Phase 3). |
| 3 | `26688b4` | UART1/SPI2 on APB, xbar 7 -> 5: every suite identical; perif 48/48; jtag (T10) pass; **SD boot pass** (stage 0 over APB SPI2, stage 1 burst copy of OpenSBI/kernel/DTB all `ok`); **OpenSBI full banner -> `Linux version`** at the same commit count and sim time as the baseline. |
| 4 | `26688b4` | `APB_PLIC`, xbar 5 -> 4: every suite identical; perif 48/48; jtag pass. |
| 5 | `a0d1bb1` | Wishbone fabric and shims deleted, defines removed. **Final run (`5765cd3`, 573 tests): act 310 + 2 waived, rvtests 109 + 5 waived, dv 13/13, dtest2 8/8 (61 no-check), trapsafe 10/10, perif 49/49, jtag pass, Dhrystone, boot ROM, SD boot, OpenSBI, xv6 (`init: starting sh`) all pass; 0 FAIL / TIMEOUT / ERROR.** |

**Deviations from the plan, and why**

1. **§4.1 rule 3 amended** (no read split on `size`): `AxSIZE` is always 3 on this SoC, so splitting
   would read neighbouring registers with side effects. Writes split by `wstrb` half; reads are one
   transfer replicated into both halves.
2. **8-bit reads zero-extend**, not replicate. `uart_axi.sv` replicated the byte, so `lwu` of UART1
   SCR read `0x42424242` and `mmio_bus_test` failed on the baseline; it passes now.
3. **SPI2 burst window kept.** `spi2_axi.sv` had a burst read (SPI2+0x20, one 64-bit load = 8 SPI
   bytes) that `stage1.c` uses for the whole SD payload copy; dropping it broke the SD boot sim
   (CRC mismatch). `apb_spi_burst.sv` ports that FSM cycle for cycle, and the bridge has an
   optional 64-bit read window (`WIDE_RD_BASE/MASK`, two APB reads) used only for it.
4. **Phase 3 shares `APB_PERIPH`** with Phase 2 instead of its own define; `APB_PLIC` gated Phase 4.
5. **`axi_intercon.vh` hand-edited**: `axi_intercon_gen` is not available here. The file says so.
6. **T10** runs in the existing `JTAG_TEST` bench (`+define+APB_DM_SWEEP`), regress suite `jtag`.
   That bench has 5 failures on the unmodified tree too (debug-module DRAM/resume checks, not the
   bus); they are listed by name in `regress.py` and any other failure fails the suite.
7. **OpenSBI gate** (`opensbi` suite) passes on `Platform Name`, printed after OpenSBI's PLIC and
   CLINT init; the console is polled at the real baud rate, so the full boot to the kernel's first
   line takes ~2 h of simulation.

**Defects found along the way**

- *Old Wishbone path, GPIO byte stores lost:* `apb_lane_sweep` fails on the legacy build (sb to GPIO
  OUT does not land); passes on APB.
- *Old netlist had peripherals optimised away:* in the Phase 0 synthesis UART2 is 32 LUT / 46 FF
  and SPI-flash 4 LUT / 5 FF (a full 16550 is ~420 / 545): consistent with the silicon "every
  Wishbone write carries zero data" history. On APB they synthesise in full (Appendix A).
- *Test bug:* `mmio_during_irq_test.S` compared a 3-bit PLIC priority against values up to 200.
- *Runner bugs:* `regress.py` never created its build directory; a relative `--out` broke Verilator's
  `--Mdir`; a skipped suite after a failed build reported PASSED.

**Not done here (needs hardware or is deferred)**

- §8.6 silicon gates 1-8 (bitstream, ILA, OpenOCD `mww/mdw`, Linux shell, soak). The ILA probe set
  in `ila_mark_debug.xdc` is already switched to the APB nets.
- Phase 5b formal (deferred by decision, after this regression).
- §8.5 timing after implementation: only post-synthesis estimates below.

## Appendix A: Area/timing results (AXKU5 xcku5p, Vivado 2018.2, synthesis only)

`scripts/synth_area_axku5.tcl`, `wrap_axku5.tcl` flag set. Phase 3/4 were not synthesised
separately; Phase 5 is the final APB-only netlist.

| Block | Phase 0 LUT / FF | Phase 5 LUT / FF |
|---|---|---|
| `axi_intercon` (xbar) | 5393 / 4763 | 4451 / 4350 |
| `axim2wbsp` (+ glue in soc_top) / `axi_apb_bridge` | 527 / 337 | 542 / 237 |
| `wb_intercon` / `apb_decoder` + `apb2wb_classic` | 1 / 1 (flattened) | in soc_top (flattened) |
| `uart_axi` + `spi2_axi` + PLIC `wb_axi_slave` / `apb_spi_burst` | 776 / 349 | 97 / 121 |
| CLINT `wb_axi_slave` (kept) | 97 / 196 | 175 / 198 |
| UART2 / SPI-flash / GPIO / I2C (were partly optimised away) | 32/46, 4/5, 98/71, 75/65 | 416/546, 93/133, 107/240, 126/139 |
| **Total** | **64056 / 54172** | **65080 / 53863** |
| Post-synth WNS / TNS (core clock path, not the bus) | -0.929 / -102.2 ns | -0.929 / -102.2 ns |

Bus fabric alone (xbar + bridge + shims): 6,696 LUT / 5,449 FF -> 5,090 LUT / 4,708 FF. The total
rises by ~1k LUT only because UART2, SPI-flash, GPIO and I2C are no longer optimised away.

## Appendix C: Tool inventory (checked 2026-10-07)

| Tool | Version | Used for |
|---|---|---|
| Verilator | 5.028 | sim, `--assert`, `-Wall` lint (SVA `bind`, `\|=>`, `$stable`, `$onehot0` OK) |
| VCS | X-2025.06 (local, licensed) | sim, SVA `bind` |
| Vivado / hw_server | 2018.2 (xcku5p supported) | OOC synthesis, ILA, bitstream |
| OpenOCD | 0.12.0+dev | silicon gate 1, T10; sim via `+define+JTAG_RBB` |
| RISC-V GCC | `riscv64-unknown-linux-gnu-gcc` 15.2 (no `-elf` toolchain; Makefiles fall back) | tests |
| Sail / Spike | 0.13.1 / yes | reference models |
| VC Formal | X-2025.06 | deferred formal (Phase 5b) |
| **Missing** | SymbiYosys, yosys, SMT solvers, `axi_intercon_gen`, FuseSoC | see §8.2, Phase 3 step 4 |

## Appendix B: Files touched

New:
- `src/soc/apb/axi_apb_bridge.sv`
- `src/soc/apb/apb_decoder.sv`
- `src/soc/apb/apb2wb_classic.sv`
- `src/soc/apb/apb_checker.sv`
- `src/tb/apb/tb_axi_apb_bridge.sv`
- tests `riscv-dv/custom_tests/plan_e/apb_*.S`

Modified:
- `src/soc/soc_top.sv`
- `src/soc/AxiInterconnect/axi_intercon.sv` and `axi_intercon.vh`
- `src/tb/tb_mig_top.sv`
- `src/filelist.f`, `src/verilator.f` and the `filelist_*.f` variants
- `run_synthesis_y2.tcl`
- `src/soc/ila_mark_debug.xdc`
- `src/soc/warning_waivers.tcl`
- docs

Deleted (Phase 5):
- `src/soc/axi2wb_bridge/`
- `src/soc/WishboneInterconnect/`
- `src/soc/core/uart_axi.sv`
- `src/soc/core/spi2_axi.sv`
