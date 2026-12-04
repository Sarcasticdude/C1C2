# I2C (OpenCores i2c_master): Native APB4 Analysis

Status: analysis, 2026-11-26. Branch `linux_boot_apb`. No RTL is changed by this document.
Companion plan: [APB4_NATIVE_PLAN.md](APB4_NATIVE_PLAN.md). Line numbers are for the files as of
commit `2f25b90`. `top` means `src/soc/uncore/i2c/rtl/i2c_master_top.v`.

## 1. Identity and provenance

| Item | Finding |
|---|---|
| Upstream | OpenCores "I2C controller core" (Richard Herveille), CVS/SVN. GitHub mirror `freecores/i2c`, `rtl/verilog/` |
| Version | `i2c_master_top.v` rev 1.12 (2009-01-19) (`top:40-43`); `i2c_master_byte_ctrl.v` rev 1.8 (`i2c_master_byte_ctrl.v:40-43`); `i2c_master_bit_ctrl.v` rev **1.14** (2009-01-20, "Added clock synchronization logic, fixed slave_wait") (`i2c_master_bit_ctrl.v:40-59`); `i2c_master_defines.v` rev 1.3 (`i2c_master_defines.v:40-43`). Spec in repo: `src/soc/uncore/i2c/doc/i2c_specs.pdf` rev 0.8 |
| Exact upstream match | Our RTL is `freecores/i2c` commit **`7a1ae54`** ("remove time delay annotations", 2015-02-27), i.e. OpenCores SVN rev 76 (`dba90b2`) with the `#1` delays removed, **before** `4ed851d` ("add i2c slave support"). Verified by fetching both commits and diffing (`diff -w`): the only differences are the local edits D1-D6 below. Not the older 2009 GitHub tag `a6aa012`: that one has `wb_wacc = wb_cyc_i & wb_stb_i & wb_we_i`; ours and rev 76 have `wb_we_i & wb_ack_o` (`top:154`) |
| Licence | Header in every RTL file (`top:14-34`, same text in the other three): "may be used and distributed without restriction provided that this copyright statement is not removed from the file and that any derivative work contains the original copyright notice and the associated disclaimer", followed by an AS-IS / no-warranty disclaimer. This is a permissive, BSD-style notice: **not LGPL** (unlike uart16550), no copyleft, no patent clause. For silicon: keep the notice in any derived file (a modified `i2c_master_top.v` or a new file copied from it is a derivative work). Not verified: what licence the opencores.org project page lists. There is no separate LICENSE file in `src/soc/uncore/i2c/` |
| Git history here | Added in `4d81f95` (first commit), moved in `696d5a7` (2025-10-09, "resolved directory structure"); RTL unchanged since. `1f9cac1` only deleted a sim log |
| Other copies on disk | 20 copies of `i2c_master_top.v` under `/mnt/storage`. Two md5 groups: `aebbd434…` (this repo and all Concordia-2 forks, incl. `/mnt/storage/sohaib/concordia_2_multicore_lint_synth`, byte-identical in all four files) and `47c8eca9…` (Concordia-1, CSP-lite, RivRtos). The Concordia-1 copy differs from ours only in the `include guard (Vivado defines instead of `VCS_SIM`). None is pristine upstream: D2-D6 are in all of them, so they came in with the RivRtos lineage |
| Instance | `i2c_master_inst` at `src/soc/soc_top.sv:1490-1509`, behind `apb_i2c` (`soc_top.sv:1154-1160`) |
| F-numbers | **F5** (observation, no RTL change): SCL period = 5·(PRER+1) + 6 clocks, measured 31 clocks at PRER = 4 (`docs/PERIPHERAL_VERIFICATION.md:264`, `docs/PERIPHERAL_AS_BUILT.md:54-60`). F6 is a test-bench finding against the OpenCores *slave model*, not this RTL (`docs/PERIPHERAL_VERIFICATION.md:182,279`). No I2C RTL fixes were made |

Local differences from upstream `7a1ae54`:

| # | Difference | Where | Effect |
|---|---|---|---|
| D1 | `include "timescale.v"` removed; `include "i2c_master_defines.v"` wrapped in `` `ifndef VCS_SIM `` | `top:72-74`, `i2c_master_byte_ctrl.v:71-73`, `i2c_master_bit_ctrl.v:137-139` | build only |
| D2 | `reg dummy;` and a **blocking** `dummy = 1;` inside the CTR write case of a clocked block | `top:144`, `top:193` | no function (never read, no reset; synthesis removes it). Lint BLKSEQ. Remove in any rewrite |
| D3 | `dscl_oen` and `dout` given an async reset to 0 (upstream: no reset) | `i2c_master_bit_ctrl.v:186-189`, `:353-357` | reset-value only; `slave_wait` computes 0 after reset since `sSCL` resets to 1 (`:278`) |
| D4 | `filter_cnt <= clk_cnt >> 2` written as `clk_cnt[15:2]` | `i2c_master_bit_ctrl.v:252` | equivalent (width-lint fix) |
| D5 | `synopsys full_case parallel_case` misspelled `sinopsys` (so the pragmas are ignored); `synopsys enum_state` comments dropped | `i2c_master_bit_ctrl.v:404,408`, `i2c_master_byte_ctrl.v:199,230` | synthesis no longer applies full/parallel_case: removes a sim/synth mismatch source; the `default` arms keep the cases full |
| D6 | `begin/end` added around the `ST_WRITE` `if (core_ack)` body | `i2c_master_byte_ctrl.v:276-288` | equivalent (dangling `else` already bound to the inner `if`) |

The Wishbone front end in `top:150-216` is **identical to upstream rev 76** apart from D2.

## 2. Bus modes and options: upstream vs ours

| Option | Upstream (rev 76 / `7a1ae54`) | Ours |
|---|---|---|
| Data width | 8-bit only (`wb_dat_i/o[7:0]`), no `wb_sel_i`. The core never had a 32-bit mode | same (`top:92-94`) |
| Address | `wb_adr_i[2:0]`, 8 byte registers | same (`top:92`) |
| `ARST_LVL` | parameter, default `1'b0` (active-low `arst_i`); `rst_i = arst_i ^ ARST_LVL` drives `negedge` async resets | same (`top:82`, `top:151`), not overridden at the instance (`soc_top.sv:1490`) |
| `wb_rst_i` | synchronous active-high reset, in parallel with `arst_i` | present (`top:183,202,266,285`), **tied `1'b0`** at the instance (`soc_top.sv:1492`) |
| `wb_err_o`, `wb_rty_o` | none | none |
| Slave mode (`sladr` at 0x07, `DEFAULT_SLAVE_ADDR`, `ARST_LVL` default `1'b1`) | only in later `freecores/i2c` commits `4ed851d`/`fc9a343` (2015-2022, not by Herveille) | **not present**; offset 7 reads 0 (`top:171`) |

## 3. Wishbone front end (`top:150-216`)

| Port | Width | Notes |
|---|---|---|
| `wb_clk_i` | 1 | = SoC `clk` = PCLK (`soc_top.sv:1491`) |
| `wb_rst_i` / `arst_i` | 1 / 1 | `1'b0` / `reset_n` (`soc_top.sv:1492-1493`) |
| `wb_adr_i` | 3 | from `paddr[4:2]` (`ADR_LO=2, ADR_W=3`) |
| `wb_dat_i` / `wb_dat_o` | 8 / 8 | `wb_dat_o` is a `reg` (`top:101`) |
| `wb_we_i`, `wb_stb_i`, `wb_cyc_i` | 1 each | adapter: `cyc = stb = psel & penable` (`apb2wb_classic.sv:56-57`) |
| `wb_ack_o` | 1 | registered (`top:102,157-158`) |
| `wb_inta_o` | 1 | registered level (`top:282-288`) |
| `wb_sel_i`, `wb_err_o` | absent | adapter `.wb_sel()` open, `.wb_err(1'b0)` (`soc_top.sv:1158,1160`) |

* **ACK**: `always @(posedge wb_clk_i) wb_ack_o <= wb_cyc_i & wb_stb_i & ~wb_ack_o;` (`top:157-158`).
  No reset on `wb_ack_o` (X until the first clock in sim; harmless since `cyc` is 0 then). ACK rises
  on the **first** clock edge after `cyc & stb` rise: STB->ACK latency = 1 clock, so a classic cycle
  is 2 clocks of STB. The `~wb_ack_o` term forces ACK low for one cycle, so a held STB would give an
  ACK every other cycle; the adapter drops STB in the cycle after ACK (APB `penable` falls), so each
  APB transfer gets exactly one ACK.
* **`wb_wacc = wb_we_i & wb_ack_o`** (`top:154`; the migration plan cites "line 158", which is the ACK
  line). Write commit is a **1-cycle pulse in the ACK cycle**, so each register is written exactly
  once per access. Note it does not include `cyc/stb`; it relies on ACK only following a valid cycle.
* **Read data**: registered, sampled **every clock unconditionally** from `wb_adr_i` (`top:161-173`),
  no qualification by `cyc/stb/we`. Since `paddr` is already valid and stable in APB SETUP, the
  flop holds the right register from the first ACCESS cycle; in the ACK cycle it holds the value
  sampled one clock earlier (first ACCESS cycle). It is valid together with ACK.
* **Reads have no side effects** anywhere in the core (RXR, SR, CR, TXR are plain reads; IF is cleared
  by writing IACK, not by reading SR).
* **Errors**: none. All 8 offsets acknowledge; unmapped writes (5, 6, 7) are ignored (`top:195`),
  offset 7 reads 0 (`top:171`).

## 4. Register map as integrated (base `0x2000_0300`)

Spec register *n* is at `0x2000_0300 + 4·n` (`paddr[4:2]`). Only bits [7:0] are used; reads
zero-extend to 32 bits (`apb2wb_classic.sv:73`). The 256-byte window (`soc_top.sv:1101,1105`)
decodes only `paddr[4:2]`, so the 8 registers alias every 32 bytes across `0x300-0x3FF`, and
`paddr[1:0]` is ignored.

| Off | Read | Write | Reset | Side effects / notes |
|---|---|---|---|---|
| 0x00 | PRERlo | PRERlo | `0xFF` | `top:179,191`. Prescale: PRER = clk/(5·SCL) − 1; actual period is +6 clocks (F5). Change only with CTR.EN = 0 (spec rev 0.8, not enforced in RTL) |
| 0x04 | PRERhi | PRERhi | `0xFF` | `top:179,192` |
| 0x08 | CTR | CTR | `0x00` | `top:180,193`. bit7 EN (`core_en`, `top:228`), bit6 IEN (`top:229`); bits 5:0 stored, read back, unused |
| 0x0C | RXR | TXR | RXR `0x00`, TXR `0x00` | Read returns the byte controller's shift register `sr` (`i2c_master_byte_ctrl.v:170-181`), which is also loaded from TXR at the start of a write and shifts during a transfer, so RXR is only meaningful after a read command completes. Write sets TXR (`top:194`) |
| 0x10 | SR | CR | SR `0x00`, CR `0x00` | **SR** (`top:291-296`): 7 RxACK, 6 Busy, 5 AL, 1 TIP, 0 IF; no read side effect. **CR write is dropped unless CTR.EN = 1** (`top:206`). CR bits: 7 STA, 6 STO, 5 RD, 4 WR, 3 ACK, 0 IACK (`top:220-225`). **Self-clearing** in every cycle without a write (`top:209-216`): STA/STO/RD/WR (`cr[7:4]`) cleared on `done | i2c_al`; `cr[2:1]` (reserved) and IACK (`cr[0]`) cleared the next cycle. ACK (`cr[3]`) is **not** cleared. IACK clears IF (`top:278`); TIP = RD\|WR, one cycle after CR (`top:277`); AL is set by `i2c_al`, cleared when STA is written (`top:275`) |
| 0x14 | TXR | ignored | `0x00` | readback, not in spec rev 0.8 (`top:169`) |
| 0x18 | CR | ignored | `0x00` | readback of the live CR (`top:170`) |
| 0x1C | `0x00` | ignored | — | `top:171` |

Must happen exactly once per access: the CR write (one command per write; a repeated commit after
`done` would re-issue STA/WR) and the IACK pulse. Today `wb_wacc` guarantees it (`top:154`). Reads:
nothing (no read side effects).

## 5. Integration (`src/soc/soc_top.sv`)

| Item | Value |
|---|---|
| Adapter | `apb2wb_classic #(.DW(8), .ADR_LO(2), .ADR_W(3)) apb_i2c` (`soc_top.sv:1154`), APB slot 5 (`:1098`), base `0x2000_0300`, mask `0xFFFF_FF00` (`:1099-1105`) |
| Clock | `clk` (= PCLK, same domain as the APB bridge) (`:1491`) |
| Reset | `arst_i = reset_n`, `wb_rst_i = 0` (`:1492-1493`). **Unlike the bridge and the other peripherals** (`~reset_n \| dbg_ndmreset`, `:1049,1173`) the I2C is **not** reset by the debug-module `ndmreset`. Pre-existing; unchanged by the APB migration (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:275`) |
| Interrupt | `wb_inta_o` -> `i2c_irq` -> PLIC `int_sources[1]` (`:1804`), PLIC source id **2** (`plic_top.sv:44` uses `int_sources[i-1]`; `tests/directed/perif/apb_common.h:66`). Level, registered, = IF & IEN (`top:288`) |
| Pads | `scl/sda_pad_o` are constant 0 in the bit controller; open drain is via `*_padoen_o` (active-low enable). `io_mux` puts them on GPIO 13/14 when `io_sel[13]/[14]` = 1 (`src/soc/io_mux.sv:97-98,123-124,133-134`); `io_sel` resets to `0x7FFF` (I2C selected). On the FPGA wrappers `en_gpio` is left open (`src/soc_top_synth_wrapper.sv:317`; Nexys ties its own `oen_gpio`, `src/soc/nexys_a7_fpga_top.sv:88`), so there is **no real open-drain I2C pad on the boards**; the pins reach LEDs/switches. The pad wrapper for silicon must implement `oen=0 -> drive 0, oen=1 -> Hi-Z` with pull-ups |
| Prescaler vs APB clock | The core counts `wb_clk_i` = PCLK. Boards: 10.15625 MHz (`docs/PERIPHERAL_AS_BUILT.md:6`) -> PRER = 19 for 100 kHz nominal, PRER = 4 for ~406 kHz nominal (~328 kHz actual, F5). A native APB front end keeps the same clock, so PRER values do not change. If the chip ever puts the APB on a different clock, PRER must be re-sized |

## 6. Current APB timing (through `apb2wb_classic`)

Cycle by cycle, for both reads and writes (`apb2wb_classic.sv:56-60`, `top:154-173`):

| PCLK | APB | Wishbone | Core |
|---|---|---|---|
| T0 | SETUP (`psel=1, penable=0`) | `cyc=stb=0` | `wb_dat_o` samples reg[`paddr[4:2]`] at end of T0 |
| T1 | ACCESS, `pready=0` | `cyc=stb=1`, `ack=0` | `ack` set at end of T1; `wb_dat_o` re-sampled |
| T2 | ACCESS, `pready=1` | `ack=1` | read: `prdata = wb_dat_o` (value from T1); write: `wb_wacc=1`, registers update at end of T2 |
| T3 | `penable=0` | `ack` cleared (`~wb_ack_o`) | — |

**3 PCLK per transfer (1 SETUP + 2 ACCESS, one wait state), reads and writes alike.** CR's command
bits take effect at the end of T2; TIP follows one clock later. The bridge's AXI-side states
(`S_WR_W`, `S_WR_RESP`, `S_RD_RESP`, `src/soc/apb/axi_apb_bridge.sv:145-151,256-298`) add their own
cycles on top; they do not change.

## 7. Native APB4 conversion

### What changes and what stays

* **Replace**: `top:153-173` (the `wb_wacc` wire, the ACK flop, the `wb_dat_o` mux keyed on `wb_adr_i`)
  and the Wishbone ports `top:76-103`. Delete D2 (`top:144,193`).
* **Keep unchanged**: the register blocks `top:175-216` (only the enable term name changes), status/IRQ
  `top:257-296`, `i2c_master_byte_ctrl.v`, `i2c_master_bit_ctrl.v`, `i2c_master_defines.v`.
* **Remove**: the `apb_i2c` adapter instance and the `i2c_wb_*` wires (`soc_top.sv:1123-1124,1154-1160`).

Recommended packaging: a new file `i2c_master_apb.v` derived from `i2c_master_top.v` (keep the
Herveille header + disclaimer, add a change note), selected by `` `ifdef APB_NATIVE_I2C `` in
`soc_top.sv` as the plan requires (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:389`). A thin wrapper
around the unmodified `i2c_master_top` cannot remove the wait state, because the registered ACK and
`wb_wacc = we & ack` are inside it.

### Proposed front end (sketch)

```verilog
input  [31:0] paddr;  input psel, penable, pwrite;  input [31:0] pwdata;  input [3:0] pstrb;
input  [2:0]  pprot;                                   // ignored
output [31:0] prdata; output pready, pslverr;

wire [2:0] adr = paddr[4:2];
// PSTRB: same lane pick as apb2wb_classic.sv:65-71 (lowest strobed byte; none -> byte 0)
wire [7:0] wdat = pstrb[0] ? pwdata[7:0]  : pstrb[1] ? pwdata[15:8] :
                  pstrb[2] ? pwdata[23:16]: pstrb[3] ? pwdata[31:24] : pwdata[7:0];
wire wacc = psel & penable & pwrite;      // pready == 1: exactly one cycle per transfer
assign pready  = 1'b1;
assign pslverr = 1'b0;
reg [7:0] rdat;                            // unchanged mux, top:161-173, keyed on adr
always @(posedge clk) case (adr) ... endcase
assign prdata = {24'h0, rdat};
// register blocks top:175-216 with wb_wacc -> wacc, wb_adr_i -> adr, wb_dat_i -> wdat
```

* **PSTRB**: the core has no byte enables. Keep today's behaviour exactly: any store size (`sb/sh/sw`)
  to any byte of the word writes the register with the lowest strobed byte; `pstrb = 0` writes
  `pwdata[7:0]` (`apb2wb_classic.sv:70`). Whether a write with no strobes should instead be dropped is
  an open question (Q3); changing it would be software-visible only to code that does such writes.
* **PSLVERR**: tie 0 (today `wb_err=0`, `soc_top.sv:1160`). Reserved offsets keep reading 0/TXR/CR and
  ignoring writes. Holes outside the 256 B window are already faulted by the decoder.
* **PPROT**: ignore (no secure/privileged registers; today the adapter has no PPROT input).
* **Zero wait state is feasible without a combinational read path**: the existing registered mux samples
  on every clock, and `paddr` is valid from SETUP, so `rdat` is correct throughout ACCESS. `prdata` stays
  a flop output. (A combinational 8:1 x 8-bit mux from `paddr` is the alternative; not needed.)
* **Cycles after**: 2 PCLK per read and per write (APB minimum), saving 1 PCLK per access.
* **Software-visible changes: none intended.** Same offsets, widths, reset values, aliasing,
  zero-extension, lane pick, exactly-once CR/IACK write. Timing deltas that correct software cannot
  observe, but tests must cover:
  * read data is sampled at the end of SETUP instead of the first ACCESS cycle (one clock earlier);
  * a write commits one clock earlier (end of ACCESS T1 instead of T2);
  * *(speculative, check)*: an SR read whose SETUP immediately followed a CR write's ACCESS would sample
    TIP before it rises (TIP lags CR by one clock, `top:277`). Today that margin is one clock larger.
    The bridge cannot issue a read SETUP directly after a write ACCESS (it passes `S_WR_RESP`/`S_IDLE`,
    `axi_apb_bridge.sv:271-294`), and software polls TIP/IF anyway, so it should be harmless.
* **Effort**: small: ~30 changed lines in a copy of `i2c_master_top.v`, plus ~10 in `soc_top.sv`.
  **Risk**: low. The core has no read side effects, no FIFO, and the write commit is already a one-cycle
  pulse; the only exactly-once item is the CR/IACK write, which `psel & penable & pwrite` with
  `pready = 1` preserves. Area/timing gain is a handful of LUT/FF (adapter + ACK flop); per the plan
  (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:356-359`) the gain alone may not justify the change.

## 8. Verification

### Existing coverage

| Test | Path | Covers |
|---|---|---|
| APB bridge/decoder unit | `tests/unit/apb/run.sh` | bridge + decoder + `apb_checker` only; lints `apb2wb_classic` but **does not instantiate the I2C** |
| Register sweep T1 | `tests/directed/perif/apb_reg_sweep.S:63-64` | PRERlo/PRERhi write/readback |
| Back-to-back T3 | `tests/directed/perif/apb_b2b.S:7,16,25` | PRERlo store/load interleaved with other slaves |
| Decode map | `tests/directed/perif/apb_decode_map.S:52` | slot 5 decode |
| Load after store | `tests/directed/perif/apb_load_after_store.S:20-23` (`sb` :21, `lbu` :22) | `sb`/`lbu` on PRERhi |
| Interrupt T11 | `tests/directed/perif/apb_irq.S:42-70` | IF -> `wb_inta_o` -> PLIC source 2, IACK clear, TIP poll |
| Config | `perif_i2c_cfg` (source in `riscv-dv/custom_tests/plan_e/`, per `tests/directed/perif/Makefile:6,12`; not in this checkout) | register config |
| Pin-level scoreboard I1-I4 | `tests/directed/perif/sb_i2c.S`, `sb_i2c.inc`, `sb_i2c_ocref.S`; models `src/tb/periph_vip/i2c_slave_vip.sv`, `i2c_bus_mon.sv`, `oc_i2c_slave_model.v`; `src/tb/periph_vip/periph_sb.sv` | writes/reads/NACK against an EEPROM model and the OpenCores slave model; SCL period (F5) |
| Fault injection | `scripts/regress.py:413` (`sb_i2c` `apbw:7`, `apbr:3`) | proves the scoreboard catches a corrupted TXR write / RXR read |
| Model self-test, mutants | `tests/unit/periph_vip/run.sh:29-38`, `tests/unit/periph_vip/mutate_i2c.sh`, `scripts/vip_golden/i2c_golden.py` | TB models, 8/8 mutants caught (`docs/PERIPHERAL_VERIFICATION.md:237`) |

### New tests needed

1. **Unit TB for `i2c_master_apb`** (new, e.g. `tests/unit/apb/i2c/`): bind `apb_checker` to its APB
   port; random APB reads/writes with random idle gaps and back-to-back SETUP-after-ACCESS; assert
   `pready` in the first ACCESS cycle, `pslverr == 0`, and that CR/IACK are written exactly once per
   write (count `wacc` pulses = number of APB writes).
2. **Equivalence vs the current path**: same stimulus into `apb2wb_classic + i2c_master_top` and into
   the native block, I2C pins looped to `i2c_slave_vip.sv`; compare `prdata` per transfer, the
   register state, `scl/sda_padoen_o` traces (allowing the one-clock commit shift) and `wb_inta_o`.
   Optionally a formal check (SBY/Jasper) with the pin side abstracted.
3. **Lane/size sweep for I2C**: `sb/sh/sw/sd` and `lbu/lhu/lwu/ld` at every byte of each I2C word,
   incl. `pstrb=0` writes if the bridge can produce them (`apb_lane_sweep.S` does not touch I2C today).
4. **Every-offset read/write sweep** incl. CTR, TXR via 0x14, CR via 0x18, offset 0x1C = 0, writes to
   0x14-0x1C ignored, aliasing at `+0x20`, and CR write dropped while CTR.EN = 0.
5. **CR-write then immediate SR read** (TIP must read 1) from the core and through the debug module.
6. Re-run unchanged: `apb_reg_sweep`, `apb_b2b`, `apb_decode_map`, `apb_load_after_store`, `apb_irq`,
   `perif_i2c_cfg`, `sb_i2c`, `sb_i2c_ocref`, `sbfault` suite, Linux boot.

## 9. Open questions for a human

1. **Do it at all?** Saving is 1 PCLK per I2C access and a few LUT/FF; I2C is slow-bus traffic. The plan
   already calls Phase 6 unlikely to be worth it (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:356-359`).
2. **Reset**: should the I2C also reset on `dbg_ndmreset` like the other peripherals (`soc_top.sv:1049`
   vs `:1492-1493`)? A native conversion is a natural moment, but it is a behaviour change, so decide
   separately.
3. **PSTRB = 0 writes**: keep writing `pwdata[7:0]` (today) or drop them?
4. **Licence**: confirm the permissive Herveille header is acceptable for the CSP silicon IP list and
   that notice retention in derived files is enough (no opencores.org licence field was checked).
5. **Keep the debug readbacks** at 0x14 (TXR) and 0x18 (CR)? They are upstream behaviour but not in spec
   rev 0.8; keeping them is the no-software-change default.
6. **Silicon pads**: who owns the open-drain pad cell + pull-up for SCL/SDA (the FPGA wrappers leave
   `en_gpio` open)? Independent of the bus conversion.
7. Not verified: whether any software (bootloader, Linux `i2c-ocores` driver, which uses `reg-shift = 2`
   and `reg-io-width = 1` or 4) relies on a specific access size; the native block keeps all sizes
   working, so this should not matter.
