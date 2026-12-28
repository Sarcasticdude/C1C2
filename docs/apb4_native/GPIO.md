# GPIO: native APB4 front-end conversion analysis

Scope: `src/soc/uncore/gpio/gpio_top.sv` (instance `gpio_module`), its adapter `apb_gpio`
(`src/soc/apb/apb2wb_classic.sv`, DW=32, ADR_LO=2, ADR_W=3) in `src/soc/soc_top.sv`.
Branch `linux_boot_apb`, analysed 2026-11-26. No RTL was changed for this analysis.

**Headline finding (new, not in PERIPHERAL_AS_BUILT.md):** the IS write-1-to-clear branch is
gated by the address decode only, not by a write strobe (`gpio_top.sv:133`). While the bus
idles with `paddr[4:2] == 5`, IS stops latching edges, and the edges are lost for good. Through
the APB path this happens after any access to offset 0x14 of any peripheral, e.g. UART1 LSR
polling. Details in §3.4. A native front end fixes it as a side effect, and that is
software-visible (§7.7).

---

## 1. Identity and provenance

| Item | Finding | Evidence |
|---|---|---|
| What it is | An in-house rewrite "Modified from the OpenCores GPIO core", not the OpenCores RTL. It adds per-pin IE/IS and an `io_sel` pin-mux register. | `gpio_top.sv:1-7`; `docs/PERIPHERAL_AS_BUILT.md:62-64` |
| Upstream | OpenCores "WISHBONE GPIO" (`http://www.opencores.org/cores/gpio/`), author Damjan Lampret; last CVS revision in the shipped defines file is 1.8 (2003-12-17, "added ECLK and NEC registers"). Reference spec on disk: `src/soc/uncore/gpio/docs/gpio_spec.pdf` rev 1.1. | `gpio_defines.v:3-15,43-46`; `PERIPHERAL_AS_BUILT.md:62` |
| Licence | Upstream: LGPL 2.1 or later, (C) 2000 Authors and OPENCORES.ORG (header in `gpio_defines.v`). `gpio_top.sv` itself has **no licence or copyright header**, only a title block. See §9 Q4. | `gpio_defines.v:19-40`; `gpio_top.sv:1-7` |
| Upstream RTL on disk | **None found.** `find /mnt/storage -path '*gpio*' -name '*.v'` turns up only other in-house copies of the same `gpio_top.sv` (RivRtos, Concordia-2_ddr2, Concordia-2_exc), Cadence/Jasper example UVCs, and foundry pad models. No upstream `gpio_top.v`. | shell search |
| Upstream on the web | Not fetched. The freecores/gpio comparison is **unverified** and rests only on `gpio_defines.v`, which is upstream's own configuration file. | -- |
| `gpio_defines.v` | Upstream's defines file, shipped unchanged-looking and listed in the filelists, but **not used**: `gpio_top.sv` has no `` `include `` and uses no `GPIO_*` macro. | `src/filelist.f:260`; `src/verilator.f:132`; `gpio_top.sv` (no `` ` `` directives) |
| `bidirec.sv` | A tri-state pad helper. It is in the filelists but instantiated nowhere in `src/`. | `bidirec.sv:13-18`; `src/filelist.f:261` |
| Git history | `4d81f95` first commit (2025-09-01, already the current IS logic); `fcdb2a0` snapshot; `81a58e7` F9 fix. | `git log --follow` |

### Local deltas and findings

| ID | Delta | Status | Evidence |
|---|---|---|---|
| F7 | The map differs from spec rev 1.1. IS latches only for **OE=1** pins (spec: inputs). OE resets to all ones. Interrupts fire on both edges. IS is W1C. There are no CTRL/PTRIG/AUX/INTS/ECLK/NEC registers. `en_gpio` polarity is the opposite of io_mux's use. | Waived, decision open | `gpio_top.sv:81,127,139`; `PERIPHERAL_VERIFICATION.md:265`; `PERIPHERAL_AS_BUILT.md:76-83` |
| F9 | The io_sel byte lanes used `sel[1]`/`sel[2]`; now `sel[0]`/`sel[1]`. | Fixed in `81a58e7` | `gpio_top.sv:97-102`; `PERIPHERAL_VERIFICATION.md:267` |
| (new) | IS clear and the edge-latch hold are gated by `rgpio_is_sel` alone, not by `gpio_write` (§3.4). | **Not recorded anywhere** | `gpio_top.sv:133` |
| (sibling copy) | `/mnt/storage/MyResearch/existing-work/code/RivRtos/src/soc/uncore/gpio/gpio_top.sv:129` has `else if (rgpio_is_sel & gpio_write)` (the correct gating). Its line 135 also masks IS with `{17'h1ffff, ~io_sel_reg}`, so pins given to a peripheral don't interrupt. The Concordia-2_ddr2/_exc copies match ours (ungated). Which version came first is not established. | info | `diff` against the three copies |
| Synth fix | The readback uses `32'(…)` casts to avoid a Vivado Synth 8-693 zero-replication warning. | local | `gpio_top.sv:143-150` |

## 2. Bus modes and options: upstream vs ours

| Option (upstream `gpio_defines.v`) | Upstream meaning | Ours |
|---|---|---|
| `GPIO_IOS` 1..32 (`:103`) | Number of I/O lines | Parameter `NO_OF_GPIO_PINS` = 32 (`gpio_top.sv:10`; `soc_top.sv:19`) |
| `GPIO_REGISTERED_WB_OUTPUTS` (`:130`) | Registers ack/err/dat_o (1 wait state) | ack is always registered (`gpio_top.sv:153-158`); dat_o is always **combinational** (`:145-150`) |
| `GPIO_STRICT_32BIT_ACCESS` (`:240`, off) | When defined, only 32-bit access is allowed; a non-32-bit access asserts err_o. (Upstream comment `:234-235` is self-contradictory about which setting asserts err_o.) | Absent. All byte lanes are writable; `wb_err_o = 0` (`gpio_top.sv:160`) |
| `GPIO_WB_BYTES4/3/2/1` (`:252-255`) | Number of byte lanes implemented | 4 lanes for IN/OUT/OE/IE/IS; IO_SEL has 2 lanes (bits 14:0) (`gpio_top.sv:85-108,134-137`) |
| `GPIO_FULL_DECODE`, `GPIO_ADDRHH..LL` (`:229,262-265`) | Full decode of adr[7:5] and adr[1:0]; err on misses | Partial decode `adr[4:2]` only (`gpio_top.sv:67`). No err. 0x18/0x1C read IO_SEL. |
| `GPIO_READREGS` (`:219`) | Readback of all registers | All registers read back (`gpio_top.sv:145-150`) |
| `GPIO_AUX_IMPLEMENT`, `GPIO_CLKPAD`, `GPIO_SYNC_*`, `GPIO_NO_NEGEDGE_FLOPS` (`:149-206`) | AUX inputs, external ECLK/NEC sampling clock, synchroniser choices | None. Fixed 2-flop sync on `wb_clk_i` (`gpio_top.sv:115-125`) |
| Register set (`:285-300`) | IN, OUT, OE, INTE, PTRIG, AUX, CTRL, INTS, ECLK, NEC | IN, OUT, OE, IO_SEL, IE, IS (§4) |
| Data width | 32-bit Wishbone with `sel[3:0]` | 32-bit, `wb_sel_i[3:0]` (`gpio_top.sv:18-19`) |

## 3. Wishbone front end (as built)

### 3.1 Ports (`gpio_top.sv:13-24`)

| Port | Width | Use |
|---|---|---|
| `wb_clk_i`, `wb_rst_i` | 1 | `wb_rst_i` is an **async active-high** reset on every flop (`:78,115,130,153`) |
| `wb_cyc_i`, `wb_stb_i` | 1 | `wb_acc = stb & cyc` (`:40`) |
| `wb_adr_i` | 5 | Only `[4:2]` is decoded (`:67`); `[1:0]` is tied to `2'b0` at the instance (`soc_top.sv:1474`) |
| `wb_dat_i` / `wb_dat_o` | 32 | dat_o is a combinational mux on `wb_adr_i` alone (`:145-150`). It does not depend on stb. |
| `wb_sel_i` | 4 | Byte-lane write enables (`:86-108,134-137`). Reads ignore it. |
| `wb_we_i` | 1 | `gpio_write = wb_acc & wb_we_i` (`:41`) |
| `wb_ack_o` | 1 | Registered: `ack <= wb_acc & ~ack` (`:153-158`) |
| `wb_err_o` | 1 | Constant 0 (`:160`) |
| `wb_inta_o` | 1 | `|(IE & IS)`, combinational from flops (`:166`) |

### 3.2 Ack, err, and latency

* ACK is registered from `stb & cyc`, which are combinational from the adapter
  (`apb2wb_classic.sv:56-57`). Inputs are not sampled into the GPIO first. **STB→ACK = 1 clock**:
  STB rises in the first ACCESS cycle and ACK is high in the second (`gpio_top.sv:157`). The
  `& ~ack` term drops ACK after one cycle even if STB stays high.
* ERR is never asserted (`:160`). Unmapped offsets 0x18/0x1C read IO_SEL and ignore writes
  (`:62,145-150`; the `unsed_sel` outputs at `:68` are not used anywhere).

### 3.3 Write commit timing

`gpio_write` is **not** qualified by `~wb_ack_o` (`:41,84`). A write is applied in **both**
ACCESS cycles (cycle 1 ACK=0, cycle 2 ACK=1). This is harmless because every write target is
idempotent: plain register load (OUT/OE/IO_SEL/IE), and `IS & ~d` for IS. Writes take effect at
the end of the first ACCESS cycle. That is "commit at access start", which the verification log
also notes (`PERIPHERAL_VERIFICATION.md:248`).

### 3.4 Defect: IS clear is not qualified by an access

```systemverilog
// gpio_top.sv:130-141
end else if (rgpio_is_sel) begin            // <- address decode only: no wb_acc / gpio_write
    if (wb_sel_i[0]) rgpio_is[7:0] <= rgpio_is[7:0] & ~wb_dat_i[7:0];
    ...
end else begin
    rgpio_is <= rgpio_is | (rgpio_oe & (rgpio_ie & edge_));
end
```

* `rgpio_is_sel` is decoded from `wb_adr_i[4:2]` (`:64-75`). That is `paddr[4:2]`
  (`apb2wb_classic.sv:59`), and `paddr` is **broadcast to every slave whether PSEL is set or not**
  (`apb_decoder.sv:26`; `soc_top.sv:1138`).
* The bridge **holds** `paddr`, `pwdata` and `pstrb` after a transfer ends. S_IDLE does not
  reassign them (`axi_apb_bridge.sv:200-227`). Reads drive `pstrb = 0000` (`:225`); writes keep
  their strobes (`:239`).
* So whenever the last APB address had `[4:2] == 5` (offset 0x14 of *any* slot: GPIO IS, UART1/2
  LSR `apb_common.h:32`, an offset-0x14 register of SPI/I2C/PTC):
  * After a read: `wb_sel_i = 0`. No lane is cleared, the latch branch is skipped, and IS is
    **frozen**. Edges arriving in that window are dropped, because `edge_` is a 1-cycle pulse
    (`:127`).
  * After a write: IS keeps being ANDed with `~pwdata` on the held lanes every cycle, and the
    latch is still skipped.
* Confirmed in a scratch Verilator run of `gpio_top` (not committed). With IE[20]=1 and OE=1,
  pin 20 toggled while `adr` idled at 0x14 (both W1C and read residue), IS stayed `0`. With `adr`
  idling at 0x00, IS latched `0010_0000`.
* Practical impact (inference): a GPIO edge that arrives while software is polling UART LSR (any
  console `putchar` loop) or polling GPIO IS is lost. `sb_gpio_irq_spec.S:16` polls IS this way,
  but it is XFAIL for F7 anyway, which hides this. `apb_irq.S:76-79` passes because its last APB
  access before waiting is the IE write (offset 0x10).
* The as-built note "an edge in the same clock as a write to IS is lost"
  (`PERIPHERAL_AS_BUILT.md:83`) understates this. The window is the whole time the address is
  parked at 0x14, not one clock.

## 4. Register map as integrated

Base `0x2000_0100`, 256 B window (`soc_top.sv:1064,1092-1097`). The adapter passes `paddr[4:2]`
(`apb2wb_classic.sv:59`), so registers **alias every 32 B** across 0x00-0xFF. `paddr[1:0]` are
zero from the bridge (`axi_apb_bridge.sv:222,237`), and sub-word position comes from PSTRB.

| Offset | SoC address | Name | Width | Access | Reset | Read / write side effects | Evidence |
|---|---|---|---|---|---|---|---|
| 0x00 | 0x2000_0100 | IN | 32 | RO (writes ignored) | 0 (sync flops) | Reads `sync1`, the pins after a 2-flop sync. No side effect. | `gpio_top.sv:117-123,145` |
| 0x04 | 0x2000_0104 | OUT | 32 | RW, byte lanes | 0 | Drives `o_gpio`. None. | `:80,85-89,161` |
| 0x08 | 0x2000_0108 | OE | 32 | RW, byte lanes | `0xFFFF_FFFF` | Drives `en_gpio`. It also gates IS latching (F7). | `:81,91-95,139,162` |
| 0x0C | 0x2000_010C | IO_SEL | 15 (bits 31:15 read 0) | RW, lanes 0-1 only | `0x7FFF` | Drives io_mux (1 = peripheral owns the pin). Changing it moves pins between peripherals. | `:82,97-102,150,163`; `soc_top.sv:158` |
| 0x10 | 0x2000_0110 | IE | 32 | RW, byte lanes | 0 | Feeds the IRQ and IS latch | `:83,104-108,139,166` |
| 0x14 | 0x2000_0114 | IS | 32 | R / **W1C**, byte lanes | 0 | Set on **either** edge when IE&OE. Write 1 clears. A read has no side effect. **Defect §3.4:** latching stalls while `paddr[4:2]==5`. | `:127,130-141` |
| 0x18, 0x1C | 0x2000_0118/11C | -- | 32 | RO alias | -- | Read IO_SEL; writes ignored | `:62,150` |

**Nothing must happen exactly once per access.** No register pops, clears on read, or self-clears.
The only write side effect (IS W1C) is idempotent. This matches the migration plan's
"Plain registers with no side effects" (`APB_PERIPHERAL_MIGRATION_PLAN.md:386`), apart from the
§3.4 defect.

## 5. Integration in `soc_top.sv`

| Item | Value | Evidence |
|---|---|---|
| Adapter | `apb2wb_classic #(.DW(32), .ADR_LO(2), .ADR_W(3))`, no FORCE_SEL, so `wb_sel = pstrb` | `soc_top.sv:1138-1144`; `apb2wb_classic.sv:74-78` |
| Decoder slot | `APB_GPIO = 2`, BASE `0x2000_0100`, MASK `0xFFFF_FF00` | `soc_top.sv:1088-1097` |
| WB address | `.wb_adr_i({gpio_wb_adr, 2'b0})` (3-bit adapter output padded to 5) | `soc_top.sv:1474` |
| Error | `gpio_wb_err` (constant 0) goes to `pslverr` | `soc_top.sv:1144,1481` |
| Clock / reset | `clk`; `wb_rst = ~reset_n \| dbg_ndmreset` (the same expression as the bridge reset) | `soc_top.sv:1048-1049,1080,1471-1472` |
| Interrupt | `gpio_irq` goes to PLIC `int_sources` bit 2, which is **PLIC source 3** (`SRC_GPIO`) | `soc_top.sv:1482,1804`; `apb_common.h:67` |
| Pads | `o_gpio/en_gpio/i_gpio` connect through `io_mux` (`i_gpio_/o_gpio_/en_gpio_`). `io_sel[14:0]` gives pins 0-14 to SPI-flash/SPI2/I2C/PTC/UART2. | `soc_top.sv:142-196,1484-1487`; `io_mux.sv:106-115` |
| Params | `NO_OF_GPIO_PINS = 32`, `NO_OF_SHARED_PINS = 15` | `soc_top.sv:19-20,1467-1469` |
| Nets to delete on conversion | `gpio_wb_*` declarations and `gpio_rdt` | `soc_top.sv:1119-1120,1128` |

## 6. Current APB timing (through the adapter)

| Phase | Cycle | What happens |
|---|---|---|
| SETUP | 1 | `psel=1, penable=0`; `wb_stb=0` (`apb2wb_classic.sv:56`). `wb_dat_o` already shows the addressed register. |
| ACCESS #1 | 2 | `wb_stb=1`, `ack=0`, so `pready=0`. A write is committed at this clock edge (§3.3). |
| ACCESS #2 | 3 | `ack=1`, so `pready=1` (`apb2wb_classic.sv:60`). The bridge captures `prdata` (`axi_apb_bridge.sv:263,289`). A write is re-applied (idempotent). |

**Reads and writes both take 3 PCLK (1 SETUP + 2 ACCESS, one wait state).** Bridge AXI overhead
(IDLE/W/RESP states, `axi_apb_bridge.sv:200-300`) comes on top, is the same for every slave,
and is not counted here. An `sd` to GPIO is two APB writes (`:237-246`) = 2 × 3 PCLK. An `ld`
outside the wide window is one APB read (`apb_lane_sweep.S:6`).

## 7. Native APB4 conversion

### 7.1 What is replaced and what stays

| Replace (in `gpio_top.sv`) | Lines |
|---|---|
| WB ports `wb_cyc_i/stb_i/adr_i/dat_i/sel_i/we_i/dat_o/ack_o/err_o` become APB4 `psel, penable, pwrite, paddr[4:2], pwdata, pstrb, pprot (unused), prdata, pready, pslverr` | `13-24` |
| `wb_acc`, `gpio_write` | `37-41` |
| IS clear qualifier: `rgpio_is_sel` becomes `rgpio_is_sel & wr_en` | `133` |
| ACK flop (deleted), `wb_err_o` | `152-160` |
| In `soc_top.sv`: the `apb_gpio` adapter, the `gpio_wb_*` nets, and the port map | `1119-1120,1128,1138-1144,1471-1481` |

**Kept unchanged:** the decoder (`64-75`, fed from `paddr[4:2]`), the register write bodies
(`85-109`), the synchroniser/edge logic (`115-127`), the IS set term (`139`), the readback mux
(`145-150`), the pad/irq assigns (`161-166`), io_mux, and the PLIC wiring. Keep the define
convention from the plan (`APB_NATIVE_GPIO`, `APB_PERIPHERAL_MIGRATION_PLAN.md:389`) so the
adapter build stays one flag away.

### 7.2 Proposed front end

```systemverilog
wire wr_en = psel & penable & pwrite;   // exactly one cycle per transfer (pready = 1)
// no read side effects: nothing to qualify with ~pwrite
assign pready  = 1'b1;
assign pslverr = 1'b0;
assign prdata  = <existing mux at 145-150, selects from paddr[4:2]>;
// write block (84): `else if (wr_en)`, with wb_sel_i -> pstrb, wb_dat_i -> pwdata
// IS block (133):   `else if (rgpio_is_sel & wr_en)`
```

`prdata` is combinational from `paddr`, which is stable from SETUP (`axi_apb_bridge.sv:222`). It
is therefore valid in the ACCESS cycle where `pready = 1`. Optional: gate `prdata` with `psel`.
The decoder already muxes by hit (`apb_decoder.sv:42-53`), so this is not needed.

### 7.3 PSTRB

Byte-lane behaviour does not change. Today `wb_sel = pstrb` unmodified (`apb2wb_classic.sv:76`),
and the native version uses `pstrb[i]` in the same places. IO_SEL still has only lanes 0-1, and
`pstrb[3:2]` are ignored for it (`gpio_top.sv:101-102`). Reads carry `pstrb = 0000`
(`axi_apb_bridge.sv:225`) and are unaffected.

### 7.4 PSLVERR

Keep it at `0`, as today (`gpio_top.sv:160`). Optional, and **not** recommended without a
decision: return an error for offsets 0x18/0x1C or for writes to IN. That would change software
behaviour (today they are silently ignored).

### 7.5 PPROT

Not used today (the bridge drives it, `axi_apb_bridge.sv:209,218`; the adapter has no `pprot`
port). Recommend leaving it unused.

### 7.6 Wait states and cycles after

`pready = 1` always is safe. Every write is a single-cycle register load, and every read is a
combinational mux of flops. **2 PCLK per read and per write** (SETUP + 1 ACCESS), against 3 today.
A write commits at the end of the ACCESS cycle, the same edge as ACCESS #1 today, so `o_gpio`
timing relative to SETUP is unchanged. IN is sampled one cycle earlier (still the synchronised
value).

### 7.7 Software-visible changes and risks

| Item | Change? | Note |
|---|---|---|
| Register map, reset values, aliasing, lanes | None | Same decode and bodies |
| Latency | 3 → 2 PCLK per access | Not architecturally visible |
| Write applied once instead of twice | None (idempotent) | §3.3 |
| **IS latching while the address is parked at 0x14** | **Yes: edges that are lost today will now be latched** | Fixes §3.4. Any software that relied on it is implausible (inference), but this is a behaviour change and needs sign-off (§9 Q1). |
| Edge in the same cycle as a real IS write | Still lost (W1C branch and set term are exclusive, `:133-140`) | Could be changed to `IS <= (IS & ~clr) \| set`. That is a separate decision (§9 Q2). |
| Replicating only the adapter's timing (keeping the ungated `:133`) | -- | Possible but pointless: the defect would remain. |

**Effort:** about 30 changed lines in `gpio_top.sv` plus about 15 in `soc_top.sv` and the define
plumbing; under a day including regressions. **Risk:** low. The register core is untouched and
there are no read side effects. The one intentional behaviour change is the §3.4 fix.

## 8. Verification

### 8.1 Existing coverage

| Test | Path | Covers |
|---|---|---|
| `sb_gpio_out` (G1) | `tests/directed/perif/sb_gpio_out.S` | OUT/OE walking patterns, pins checked by `gpio_pin_chk` |
| `sb_gpio_in` (G2) | `tests/directed/perif/sb_gpio_in.S` | IN via TB loopback 16-23→24-31, all 256 values |
| `sb_gpio_iosel` (G3) | `tests/directed/perif/sb_gpio_iosel.S` | IO_SEL handover |
| `sb_gpio_iosel_byte` | `tests/directed/perif/sb_gpio_iosel_byte.S` | F9 byte lanes |
| `sb_gpio_irq_spec` (XFAIL, F7) | `tests/directed/perif/sb_gpio_irq_spec.S`; waiver `scripts/regress.py:104` | Input-pin interrupt per spec |
| `apb_irq` (GPIO part) | `tests/directed/perif/apb_irq.S:71-84` | IE/IS W1C → PLIC source 3 claim/complete |
| `apb_reg_sweep` | `tests/directed/perif/apb_reg_sweep.S:60` | OUT RW sweep |
| `apb_lane_sweep` | `tests/directed/perif/apb_lane_sweep.S:1-12` | sb/sh/sw/ld lanes on OUT/OE |
| `perif_gpio_rw`, `perif_gpio_test` | `riscv-dv/custom_tests/plan_e/` (`tests/directed/perif/Makefile:11`) | Legacy RW |
| Checker self-test | `tests/unit/periph_vip/tb_gpio_pwm_chk.sv`, run by `tests/unit/periph_vip/run.sh:77-87` | `src/tb/periph_vip/gpio_pin_chk.sv` |
| `tests/unit/apb/` | `tests/unit/apb/run.sh` | Bridge/decoder only. Lints `apb2wb_classic`. **No GPIO.** |

### 8.2 New tests the conversion needs

1. **Unit (new, e.g. `tests/unit/apb/tb_gpio_apb.sv`):** a native APB4 master drives
   `gpio_top`. It checks `pready=1` in the first ACCESS cycle, 2-cycle transfers, back-to-back
   transfers, PSTRB lanes on every register including IO_SEL lanes 2-3 being ignored, and reads
   with `pstrb=0`. Add `apb_checker.sv` assertions on the GPIO slot.
2. **IS regression for §3.4:** toggle an enabled pin while the bus is idle with `paddr` parked
   at 0x14. Cover both the W1C-residue and read-residue cases, and the case where `paddr` is
   parked at UART LSR 0x2000_0014. Expect IS set. It **fails on today's build and passes after**,
   so add it as XFAIL first.
3. **Directed:** an `sb_gpio_irq_poll` that polls `lwu G_IS` while the TB toggles an OE=1 pin.
   The same thing in a loop that polls UART LSR between IS checks.
4. **Equivalence:** re-run the whole `perif` suite plus `sb_*` with and without `APB_NATIVE_GPIO`.
   Everything identical except (2)/(3).
5. Lint `gpio_top` with `verilator --lint-only -Wall` in `tests/unit/apb/run.sh` (today only the
   APB blocks are linted, `run.sh:10-15`).

## 9. Open questions for a human

1. **§3.4 defect:** fix it as part of the conversion (accepting the software-visible change), or
   fix it first in the WB build as its own F-number? The RivRtos copy already has the
   `& gpio_write` gating.
2. Should an edge in the same cycle as an IS write be kept (`IS <= (IS & ~clr) | set`)?
3. F7 is still open: input-pin interrupts, OE reset value, edge polarity, and whether to adopt
   the RivRtos io_sel masking of IS (`RivRtos/.../gpio_top.sv:135`). Decide before or apart from
   the bus change?
4. Licence: `gpio_top.sv` says "Modified from the OpenCores GPIO core" (LGPL 2.1+) but carries
   no licence header. Is it a derivative that needs the LGPL notice?
5. Should `gpio_defines.v` and `bidirec.sv` (unused) be dropped from the filelists?
6. Should 0x18/0x1C and the 32 B aliases return PSLVERR (would change software), or stay as today?
7. Plan §5 Phase 6 says to do Tier 2 only if area/timing justify it
   (`APB_PERIPHERAL_MIGRATION_PLAN.md:356-360`). For GPIO, is the §3.4 fix plus the 1-cycle
   saving enough justification?
