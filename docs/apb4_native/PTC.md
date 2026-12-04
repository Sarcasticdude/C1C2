# PTC (PWM/Timer/Counter): native APB4 front-end analysis

Written 2026-11-26 on `linux_boot_apb` (HEAD `2f25b90`). Analysis only: no RTL was changed.
Clocks are core clocks (`clk`). On this SoC PCLK = `clk`: the bridge, the adapter and `ptc_top` all
run on `clk` (`src/soc/soc_top.sv:1080`, `:1584`).

**Summary.** The PTC already completes every APB transfer in the minimum 2 PCLK, because its ack is
combinational. Converting it to native APB4 saves no cycles. The only gain is removing a few LUTs of
adapter. The PTC is LGPL-2.1, and the chip plan replaces it with the in-house IPS-019 timer. The
recommendation is **not to convert it** (see §7.7).

## 1. Identity and provenance

| Item | Value | Source |
|---|---|---|
| Upstream | OpenCores "WISHBONE PWM/Timer/Counter" (`ptc`), author Damjan Lampret, http://www.opencores.org/cores/ptc/ (mirror: github.com/freecores/ptc) | `src/soc/uncore/ptc/ptc_top.v:3-16` |
| Version | `ptc_top.v` CVS rev 1.4 (2001-09-18); `ptc_defines.v` rev 1.2 (2001-08-21); spec PDF rev 0.2 | `ptc_top.v:48`, `ptc_defines.v` header (CVS log), `docs/PERIPHERAL_AS_BUILT.md:86` |
| Licence | **GNU LGPL v2.1 or later** | `ptc_top.v:27-31` |
| Chip plan | **Replaced by in-house IPS-019** (Timer/PWM/Watchdog, native APB4 slave at 0x00_1000_4000, 4 KB). IPS-019 calls the PTC "not in-house and LGPL-2.1 (copyleft, avoid for silicon)". It notes that removing the PTC changes the PLIC source and the DT for existing FPGA software | `CSP_IP_Specs/IPS-019_Timer.md:6`, `:24`, `:57`; `CSP_IP_Specs/README.md:34`, `:64-65` |
| In repo since | First commit `4d81f95` (2025-09-01). Only later change is `fcdb2a0` (2026-06-17) | `git log --follow src/soc/uncore/ptc/ptc_top.v` |
| F-numbers | None. The PERIPHERAL_VERIFICATION findings F1-F9 do not involve the PTC. The one PTC item is a resolved spec ambiguity, not an F-number: PWM period = LRC+1, high = LRC−HRC | `docs/PERIPHERAL_VERIFICATION.md:260-268`, `docs/PERIPHERAL_AS_BUILT.md:88-89` |

**How our copy differs from upstream.** Upstream was checked against github.com/freecores/ptc
`rtl/verilog/ptc_top.v` (rev 1.4). The on-disk copies at
`/mnt/storage/hammad/Concordia-2_toBeMerged/{Concordia-2_ddr2,Concordia-2_exc}/src/soc/uncore/ptc/`
differ from ours only in the read mux (item 8 below). Items 1-7 were already present in the first
commit `4d81f95`.

1. **`capt_pad_i` port removed.** Upstream port list: `gate_clk_pad_i, capt_pad_i, pwm_pad_o, oen_padoen_o`. Ours: `ptc_top.v:74`.
2. **Counter clock mux removed.** Upstream: `cntr_clk = CTRL.ECLK ? eclk_gate : wb_clk_i`. Ours: `cntr_clk = wb_clk_i`, with the original commented out (`ptc_top.v:193-194`). External-clock counting (ECLK) is gone.
3. **Capture clocks removed.** Upstream: `hrc_clk = CAPTE ? capt_pad_i : wb_clk_i` and `lrc_clk = CAPTE ? ~capt_pad_i : wb_clk_i`. Ours: both are `wb_clk_i` (`ptc_top.v:206-215`). Consequence: with CAPTE = 1, HRC and LRC copy CNTR **every clock** (`ptc_top.v:276-277`, `:291-292`). Capture does not work.
4. **Full address decode disabled.** Upstream computes `full_decoding` from `wb_adr_i[15:5]==0 && wb_adr_i[1:0]==0` under `PTC_FULL_DECODE`. Ours comments that out and hard-wires `full_decoding = 1'b1` (`ptc_top.v:236-242`), although `PTC_FULL_DECODE` is still defined (`ptc_defines.v:94`). Unmapped offsets therefore never give `wb_err_o`.
5. **PWM flop.** Upstream: `always @(posedge wb_clk_i) if (pwm_rst) … else if (hrc_match) …` with `pwm_rst = lrc_match | wb_rst_i`. Ours: async reset on `wb_rst_i`, then `lrc_match` and `hrc_match` (`ptc_top.v:362-368`). This is equivalent except that reset is now asynchronous.
6. **`int` renamed to `int_ptc`** (an SV keyword clash), and the `#1` delays were dropped (`ptc_top.v:163`, `:376-382`).
7. The `` `include "ptc_defines.v" `` is wrapped in `` `ifndef VCS_SIM `` (`ptc_top.v:65-67`).
8. **Read mux** (`fcdb2a0`): zero-extends through a dw-wide LHS slice instead of `{{dw-cw{1'b0}},…}`, which is a zero replication when cw = dw = 32. This was a Vivado Synth 8-693 fix with the same behaviour (`ptc_top.v:317-330`).

`ptc_defines.v` was not diffed line by line against upstream. The values are listed in §2.

## 2. Bus modes and options: upstream vs our copy

There is only a WISHBONE B-classic 32-bit slave in both copies. The build options (`ptc_defines.v`)
and their values here:

| Define | Effect | Ours |
|---|---|---|
| `PTC_CW` | counter width | 32 (`ptc_defines.v:62`) |
| `PTC_IMPLEMENTED` | if undefined, the core is a stub that errors every access | defined (`:72`); stub at `ptc_top.v:389-406` |
| `PTC_READREGS` | if undefined, all reads return 0 | defined (`:84`) |
| `PTC_FULL_DECODE` | err on unmapped addresses | defined (`:94`) but **ineffective** (§1 item 4) |
| `PTC_STRICT_32BIT_ACCESS` | `wb_err_o` if `wb_sel_i != 4'b1111` | defined (`:105`); made moot by `FORCE_SEL=4'b1111` (§3) |
| `PTC_ADDRHH/HL/LH/LL` | 15/5/1/0, so `aw = 16` | `ptc_defines.v:110-113`, `ptc_top.v:78` |
| `PTC_OFS_BITS` | register select = `wb_adr_i[4:2]` | `ptc_defines.v:120` |
| `PTC_RPTC_*` | register words 0..3 = CNTR, HRC, LRC, CTRL | `ptc_defines.v:134-137` |

Upstream has no 8/16-bit or other bus variant. Sub-word access is either an error (STRICT) or a
write of the full 32 bits.

## 3. Wishbone front end in detail

* **Ports** (`ptc_top.v:85-96`): `wb_clk_i`, `wb_rst_i`, `wb_cyc_i`, `wb_adr_i[15:0]`, `wb_dat_i[31:0]`, `wb_sel_i[3:0]`, `wb_we_i`, `wb_stb_i` in; `wb_dat_o[31:0]`, `wb_ack_o`, `wb_err_o`, `wb_inta_o` out.
* **ack/err** (`ptc_top.v:173-186`): `wb_ack_o = cyc & stb & !wb_err_o`. With FULL_DECODE and STRICT defined, `wb_err_o = cyc & stb & (!full_decoding | sel != 4'b1111)` (`:176`). Because `full_decoding = 1` (`:242`) and the adapter forces `sel = 4'b1111` (§5), **`wb_err_o` is constantly 0 and `wb_ack_o = cyc & stb`**.
* **STB→ACK latency: 0 clocks.** ACK is combinational in the same cycle as STB. Nothing is registered in the bus path.
* **Write commit:** each register is written at the clock edge where `cyc & stb & we & (adr[4:2]==n)` (`ptc_top.v:247-250`, `:259`, `:274`, `:289`, `:304`). A write has no `sel` qualification: all bits `wb_dat_i[cw-1:0]` (or `[8:0]` for CTRL) are written.
* **Read:** `wb_dat_o` is a combinational mux on `wb_adr_i[4:2]` only (`ptc_top.v:320-330`). It is not gated by cyc/stb. Reads have **no side effects**.
* **Address as wired:** `wb_adr_i = {10'b0, ptc_wb_adr[3:0], 2'b0}`, where `ptc_wb_adr = paddr[5:2]` (`soc_top.sv:1589`, `:1163`). The decoder uses `wb_adr_i[4:2] = paddr[4:2]`, so `paddr[5]` reaches the core but is ignored. `paddr[7:6]` are dropped by the adapter (ADR_W = 4).
* **sel:** `FORCE_SEL=4'b1111` (`soc_top.sv:1163`, `apb2wb_classic.sv:76`). PSTRB is discarded.
* **Error cases upstream:** non-1111 sel, and with full decode, any address outside 0x0-0xF (`wb_adr_i[15:5]` or `[1:0]` non-zero). **Ours: none.**

## 4. Register map as integrated (base 0x2000_0400, 256 B APB window)

| SoC address | Reg | Width / access | Reset | Side effects |
|---|---|---|---|---|
| 0x2000_0400 | RPTC_CNTR | 32 RW | 0 | **Write loads the counter.** It wins over restart and increment in that cycle (`ptc_top.v:304-309`). It increments when `EN & !stop & !gate` (`:308`). |
| 0x2000_0404 | RPTC_HRC | 32 RW | 0 | Write loads it (`:274-275`). While CTRL.CAPTE = 1 it is overwritten with CNTR every clock (§1 item 3). |
| 0x2000_0408 | RPTC_LRC | 32 RW | 0 | Same as HRC (`:289-292`). |
| 0x2000_040C | RPTC_CTRL | [8:0] RW, [31:9] read 0 | 0 | **Write replaces all 9 bits, including INT** (`:259-260`). INT=0 clears the interrupt. INT=1 raises it from software. **A CTRL write in the same clock as an `int_ptc` event drops the event**, because write has priority over the sticky set (`:259-262`). CNTRRST (bit 7) is a level, not self-clearing: it holds CNTR at 0 while set (`:346-347`, `:306`). |
| +0x10..+0x1C | (none) | read = CNTR (case `default`, `:328`); write ignored | | none |
| +0x20..+0xFF | aliases | 32-byte period (paddr[5], [7:6] not decoded) | | as aliased reg |

* CTRL bits (`ptc_defines.v:154-162`): EN 0, ECLK 1, NEC 2, OE 3, SINGLE 4, INTE 5, INT 6, CNTRRST 7, CAPTE 8.
* ECLK and NEC as built: `gate = (gate_clk_pad_i ^ NEC) & ~ECLK`, with `gate_clk_pad_i` tied 0 (`ptc_top.v:226`, `:231`; `soc_top.sv:1600`). So NEC=1 with ECLK=0 **stops the counter**, and ECLK=1 does not select an external clock.
* Interrupt: `wb_inta_o = CTRL.INT` (`ptc_top.v:387`). It is a level and sticky. INT sets when INTE and a match (HRC or LRC) was registered the clock before (`:373-382`, `:261-262`).
* **"Exactly once" matters only for writes.** A duplicated CNTR write would lose one count. A duplicated CTRL write one clock later could clear an INT set in between. Reads are idempotent.

## 5. Integration

* Adapter: `apb2wb_classic #(.DW(32), .ADR_LO(2), .ADR_W(4), .FORCE_SEL(4'b1111)) apb_ptc` (`soc_top.sv:1162-1169`). `wb_err` is connected (`ptc_wb_err`), so a PTC err would become PSLVERR (`apb2wb_classic.sv:60-61`), but it is constant 0 (§3).
* APB slot 6, `BASE 0x2000_0400`, `MASK 0xFFFF_FF00` (`soc_top.sv:1097-1104`). Path: AXI xbar io port → `axi_apb_bridge` → `apb_decoder` (`soc_top.sv:1078-1112`).
* Clock `clk`. Reset `wb_rst = ~reset_n | dbg_ndmreset` (`soc_top.sv:1049`), used as an **asynchronous** active-high reset in every PTC flop (`ptc_top.v:256`, `:271`, `:286`, `:301`, `:362`, `:376`). The bridge uses the same expression as a synchronous reset (`soc_top.sv:1081`).
* Interrupt: `ptc_irq` → PLIC `int_sources[0]` = **source ID 1** (`soc_top.sv:1597`, `:1804`). DT `ptc@20000400`, `compatible = "concordia,ptc-pwm"`, `interrupts = <1>` (decompiled `linux/my-soc-custom.dtb`). No mainline Linux driver has that compatible. Whether one exists out of tree was not checked.
* Pads: `pwm_pad_o` → `o_gpio[5]` when `io_sel[5]` (`io_mux.sv:86`). `oen_padoen_o` → `en_gpio[5] = ~pwm_padoen_o` (`io_mux.sv:112`). `gate_clk_pad_i = 0` (`soc_top.sv:1600`).
* Glue: only the address padding `{10'b0, adr, 2'b0}` (`soc_top.sv:1589`).

## 6. Current APB timing

* The bridge registers PSEL, PENABLE and PADDR (`axi_apb_bridge.sv:24-30`, `:256-259`). SETUP is 1 PCLK.
* ACCESS: `pready = wb_ack | wb_err = psel & penable` combinationally (`apb2wb_classic.sv:56`, `:60`; `ptc_top.v:173`), so PREADY = 1 in the first ACCESS cycle.
* **Read = 2 PCLK, write = 2 PCLK per APB transfer** (zero wait states, the APB minimum). The write commits at the end of the ACCESS cycle. Read data is combinational from PADDR and is sampled by the bridge at `done_xfer` (`axi_apb_bridge.sv:261`, `:288`).
* AXI-level overhead (not PTC-specific): read is AR accept (S_IDLE) + SETUP + ACCESS + S_RD_RESP. Write is AW accept + S_WR_W + SETUP + ACCESS + S_WR_RESP (`axi_apb_bridge.sv:200-306`).

## 7. Native APB4 conversion

1. **What to replace:** only `ptc_top.v:173-186` (ack/err) and the `wb_cyc_i & wb_stb_i` term in the four selects (`:247-250`), plus the port list. Counter, PWM and interrupt logic stay. Equivalent native form (proposal):
   `acc = psel & penable; pready = 1'b1; pslverr = 1'b0; wr_n = acc & pwrite & (paddr[4:2]==n); prdata = mux(paddr[4:2])`.
   That is exactly what `apb2wb_classic` + `ptc_top` compute today.
2. **PSTRB:** keep today's behaviour. **Ignore PSTRB and write all 32 bits** (equals `FORCE_SEL=1111`). Today a `sb`/`sh` to a PTC register writes the full word, unstrobed lanes included, with whatever PWDATA carries there. What the LSU drives on unstrobed lanes was not checked. Honouring PSTRB per byte would be a software-visible change (see §9).
3. **PSLVERR:** keep **0 always**. Upstream's STRICT error on partial strobes would make today's silent full-word sub-word writes trap. That is software-visible, and the plan says to keep today's behaviour (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:387`).
4. **PPROT:** ignore it, as today. The adapter has no PPROT input (`apb2wb_classic.sv:31-42`).
5. **Zero wait states:** already the case. The native version is 2 PCLK per transfer, the same as today: **no cycle gain**. The only saving is the adapter's few LUTs. Appendix A of the plan does not split them out (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:614-620`).
6. **Software-visible changes: none,** if the address decode (paddr[4:2], aliases, +0x10..+0x1C reading CNTR), forced full-word writes and no-error policy are kept bit-exactly.
7. **Effort and risk:** RTL about 1-2 h, plus a re-run of `perif`. Risk is low. Value is near zero, for three reasons. (a) No timing gain. (b) Editing `ptc_top.v` deepens an LGPL derivative that the chip plan drops. A separate `ptc_apb.sv` wrapper around the unchanged core would just re-implement `apb2wb_classic`. (c) IPS-019 is native APB4 by design (`IPS-019_Timer.md:24`). **Recommendation: leave the PTC on `apb2wb_classic` until IPS-019 replaces it.**

## 8. Verification

Existing tests:
* Unit: `tests/unit/apb/run.sh` covers the bridge, decoder and checker (`src/tb/apb/tb_axi_apb_bridge.sv`). `apb2wb_classic` is only linted there (`run.sh:10-14`). There is no PTC unit TB.
* SoC `perif` suite (`scripts/regress.py:344`):
  * `tests/directed/perif/sb_ptc_pwm_{a,b,c}.S` + `sb_ptc_pwm.inc` check the PWM pin with `src/tb/periph_vip/pwm_mon.sv`.
  * `apb_irq.S` checks PTC → PLIC ID 1 claim/complete and the CTRL-write INT clear (`apb_irq.S:28-41`).
  * `apb_reg_sweep.S` covers HRC/LRC RW (`:65-66`), and `apb_decode_map.S` covers PTC+P_LRC (`:52`).
  * `riscv-dv/custom_tests/plan_e/perif_ptc_timer.S`.
* The APB protocol SVA `apb_checker` is bound at the bridge port only (`soc_top.sv:1172-1175`).

New tests needed if converted:
* Bind `apb_checker` on the PTC slot (PSEL[6]).
* `sb`/`sh` to each register. This pins the full-word-write behaviour, which no test covers today.
* Reads of +0x10..+0x1C and the alias at +0x20/+0x40, which must match today.
* CNTR write while running (one load, no lost or extra count).
* A CTRL write coinciding with a match (documents the dropped-INT race).
* An equivalence check, old adapter + core vs native, under random APB traffic (Verilator lockstep or formal). This is cheap because both are pure combinational front ends.

## 9. Open questions for a human

1. Convert at all, given IPS-019 replaces the PTC and there is no cycle gain? (Recommendation: no.)
2. If converted: keep ignoring PSTRB (full-word write on `sb`/`sh`), or honour byte lanes? The second is safer in principle but software-visible.
3. Should the dropped full decode (`ptc_top.v:236-242`) stay? Today holes read CNTR and writes are ignored, with no PSLVERR.
4. The ECLK, NEC and CAPTE bits do not behave as the spec describes (§4). Document them in `PERIPHERAL_AS_BUILT.md`, or mask them? Is there an out-of-tree `concordia,ptc-pwm` Linux driver that uses them?
