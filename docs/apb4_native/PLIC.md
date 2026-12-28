# PLIC: native APB4 front-end analysis

> **Update 2026-11-26 (Q8):** the core *does* issue speculative MMIO loads and replays them after a flush ([Q8_SPECULATIVE_MMIO.md](Q8_SPECULATIVE_MMIO.md)). A discarded claim read leaves that source wedged. This is a core fix (Phase 0, P0-2) and a prerequisite for N3.

Written 2026-11-26 on `linux_boot_apb` (HEAD `2f25b90`). Analysis only: no RTL was changed.
PCLK = `clk` (`src/soc/soc_top.sv:1080`, `:1794`). Paths below are under `src/soc/uncore/plic/`
unless stated otherwise.

**Summary.** The PLIC's "Wishbone" front end is four lines in `plic_top.sv:31-34`. `plic_core` already
has a plain read/write-strobe register interface. A native APB4 front end is therefore a
near-zero-logic rewrite of `plic_top`. It keeps today's 2-PCLK zero-wait timing and changes nothing
software can see. The one thing to get right is the claim side effect, which is single-shot today
only because PREADY is 1 in the first ACCESS cycle.

## 1. Identity and provenance

| Item | Value | Source |
|---|---|---|
| Origin | **In-house.** It has no licence header, author or upstream URL (`plic_top.sv:1-3`, `plic_core.sv:1-12`, `plic_gateway.sv`, `plic_pkg.sv:1-3`). IPS-023 classes it "In-house … Evolution of the existing repo PLIC" | `CSP_IP_Specs/IPS-023_PLIC.md:5-6` |
| Spec followed | RISC-V PLIC (SiFive layout). The comments cite the "RISC-V PLIC spec" | `plic_core.sv:8-11` |
| Licence | none stated (in-house) | |
| History | `4d81f95` first commit (2025-09-01): single M context, 6 sources. `eece5fc` (2026-05-06): added the S-mode context (`NUM_CONTEXTS` 1 → 2, per-context enable, threshold and claim). `1f9cac1` (2026-09-09): AUDIT-FIX PLIC-B3/B4/B5, which takes the CVW (Wally) `plic_apb.sv` as a *reference*. It is not derived from it | `git log --follow`; `plic_pkg.sv:6-9`, `:15-18`; `plic_core.sv:196-201` |
| Copies on disk | `/mnt/storage/hammad/Concordia-2_toBeMerged/{…_ddr2,…_exc}/src/soc/uncore/plic/` hold the **pre-`eece5fc`** version: 1 context, `NUM_SOURCES=6`, priority read decode `< 32` (aliasing). `plic_top.sv` and `plic_gateway.sv` are identical to ours | `diff` |
| F-numbers | None (F1-F9 are UART/SPI/I2C/GPIO; `docs/PERIPHERAL_VERIFICATION.md:260-268`). The audit IDs are PLIC-B3, B4 and B5. B1 and B2 are not referenced anywhere in `src/` or `docs/` | |

## 2. Bus modes and options

There is one bus mode: a "Wishbone" classic slave, 32-bit data, 24-bit **byte** address
(`plic_top.sv:10-20`). There are no build options except the parameters `NUM_SOURCES_P` and
`NUM_CONTEXTS_P` (`plic_top.sv:6-9`, `plic_pkg.sv:10-20`). The per-context addresses are
**hard-coded for exactly 2 contexts** (`plic_core.sv:39-45`, `:79-82`, `:122-131`, `:144-147`),
so `NUM_CONTEXTS_P` is not really a free parameter. The stale comment and enum in `plic_pkg.sv:33-36`
say "Only machine-mode context". IPS-023 wants AXI4-Lite with an APB4 variant, 64 sources and
16 contexts (`IPS-023_PLIC.md:16-34`). That is a future evolution and out of scope here.

## 3. Front end in detail

* **`plic_top` ports** (`plic_top.sv:11-24`): `wb_clk_i`, `wb_rst_i`, `wb_cyc_i`, `wb_stb_i`, `wb_we_i`, `wb_adr_i[23:0]`, `wb_dat_i[31:0]`, `wb_sel_i[3:0]` in; `wb_dat_o[31:0]`, `wb_ack_o` out. There is **no `wb_err_o`**. `int_sources[7:1]` come in and `irq_pending_vec[1:0]` go out.
* **The whole front end** (`plic_top.sv:31-34`): `wb_acc = cyc & stb`; `wb_write = wb_acc & we`; `wb_read = wb_acc & ~we`; **`wb_ack_o = wb_acc`**. Ack is combinational and has no address decode.
* **STB→ACK latency: 0 clocks.**
* `plic_core` takes `wb_addr_i[23:0]`, `wb_wdata_i`, `wb_write_i`, `wb_read_i`, `wb_sel_i` and `wb_rdata_o` (`plic_core.sv:20-26`). These are already plain strobes. Every write commits at the clock edge where `wb_write_i` is high. The claim side effect commits at the edge where `wb_read_i` is high (§4).
* **sel:** `wb_sel_i = PSTRB` (`apb2wb_classic.sv:76`, `soc_top.sv:1782`, no FORCE_SEL). Priority uses `sel[0]` only (`plic_core.sv:64`) and enable uses `sel[0]` only (`:78`). Threshold has per-byte lanes (`:123-131`). Claim and complete ignore sel (`:144-147`). Reads ignore sel; the bridge drives PSTRB = 0 on reads (`axi_apb_bridge.sv:225`).
* **Read data** is combinational, and is 0 unless `wb_read_i` (`plic_core.sv:193-220`).
* **Errors: none.** Unmapped offsets read 0 and writes are ignored. `wb_err` is tied 0 at the adapter (`soc_top.sv:1788`).

## 4. Register map as integrated (base 0x2100_0000, 16 MB APB window)

Two contexts: **0 = hart 0 M-mode, 1 = hart 0 S-mode** (`plic_core.sv:5-7`). Seven sources: ID 1 PTC,
2 I2C, 3 GPIO, 4 SPI2, 5 SPI-flash, 6 UART1, 7 UART2 (`soc_top.sv:1804`; DT `interrupts` per node).

| SoC address | Register | Width / access | Reset | Side effects / notes |
|---|---|---|---|---|
| 0x2100_0000 | priority[0] (reserved) | reads 0 (`plic_core.sv:203-204`) | | A write decodes (`[23:5]==0`, `:63`) and indexes `priority_o[0]`, outside `[1:7]`. That is a no-op in simulation; the synthesis behaviour was not checked |
| 0x2100_0004 + 4·(i−1), i=1..7 | priority[i] | [2:0] RW, needs `pstrb[0]` | 0 | (`:57-66`, `:206`) |
| 0x2100_0020-0x2100_0FFF | none | read 0, write ignored | | |
| 0x2100_1000 | pending[7:1] | RO, bit 0 = 0 | 0 | Writes ignored (`:91-111`, `:209-210`) |
| 0x2100_2000 | enable ctx 0 (M) [7:1] | RW, needs `pstrb[0]`, bit 0 = 0 | 0 | (`:71-85`, `:213`) |
| 0x2100_2080 | enable ctx 1 (S) [7:1] | same | 0 | (`:81-82`, `:214`) |
| 0x2120_0000 | threshold ctx 0 | **32-bit** RW, byte lanes | 0 | All 32 bits are stored (`THRESHOLD_WIDTH=32`, `plic_pkg.sv:20`). `irq_o = max_prio > thr` (`plic_core.sv:177`) |
| 0x2120_0004 | **claim/complete ctx 0** | R: ID [2:0]; W: ID | | see below |
| 0x2120_1000 | threshold ctx 1 | as ctx 0 | 0 | |
| 0x2120_1004 | **claim/complete ctx 1** | as ctx 0 | | |
| rest of 16 MB | none | read 0, write ignored, no error | | |

**Claim (read)** (`plic_core.sv:139-148`, `:91-111`, `:154-179`, `:217-218`):
* `claim_id[c]` is the highest-priority source that is pending and enabled for context c. Ties go to the lowest ID, because the compare is a strict `>` along a linear chain (`:165-171`). It is **not** qualified by the threshold, which agrees with the spec.
* The read returns `claim_id[c]` combinationally. In the same clock, `claim_sig[c] = wb_read_i & addr==CLM` clears `ip_reg[claim_id]` at the next edge (`:100-108`).
* It fires **once per clock that `wb_read_i` is high**. So it is single-shot only because ACCESS lasts exactly one clock (§6). With wait states, a second cycle would claim the *next* source and return a different ID than the first cycle. Which ID gets lost would depend on when the bridge samples.
* A claim with nothing pending returns 0 and clears nothing (`:104`, `claim_id==i` with i ≥ 1).
* If a gateway sets a pending bit in the same clock, the set wins (`:105-108`). This is harmless: a gateway in WAIT_COMPLETE cannot re-request (`plic_gateway.sv:55-57`).

**Complete (write)** (`plic_core.sv:144-147`, `:182-188`; `plic_gateway.sv:50-59`):
* `complete_id_o = wdata[2:0]` for one clock. The gateway with that ID leaves WAIT_COMPLETE. If its source is still high it goes to REQUEST (re-pend), otherwise to IDLE.
* Deviations from the spec, none of which matter to current software:
  * The completion is not checked against the context's enables.
  * It completes a gateway whichever context wrote.
  * Only `wdata[2:0]` is used, so writing 9 completes source 1.
  * `pstrb` is ignored.

**Gateways** (`plic_gateway.sv:22-62`): a 2-flop synchroniser, then a level-sensitive FSM IDLE → REQUEST (a 1-clock pending pulse) → WAIT_COMPLETE. From source to pending is about 4 clocks.

**Exactly-once accesses:** a claim read (it clears pending) and a complete write (it releases the gateway). A doubled complete is harmless if the source has not re-requested. Every other register is idempotent.

## 5. Integration

* Adapter: `apb2wb_classic #(.DW(32), .ADR_LO(0), .ADR_W(24)) apb_plic` (`soc_top.sv:1782-1788`), with `wb_adr = paddr[23:0]`. `paddr[1:0]` is always 0 from the bridge (`axi_apb_bridge.sv:222`, `:237`, `:244`).
* APB slot 7, `BASE 0x2100_0000`, `MASK 0xFF00_0000` (`soc_top.sv:1097-1104`). The crossbar routes `0x2100_0000-0x2200_0000` to the io port (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:68`; Phase 4 record `:567`).
* Instance: `plic_top #(.NUM_SOURCES_P(7), .NUM_CONTEXTS_P(2))` (`soc_top.sv:1790-1806`, `:1759`).
* Clock `clk`. Reset `wb_rst = ~reset_n | dbg_ndmreset` (`soc_top.sv:1049`) becomes `rst_n = !wb_rst_i`, an **asynchronous** active-low reset in every flop (`plic_top.sv:43`, `:58`; `plic_core.sv:59` etc.; `plic_gateway.sv`).
* Outputs: `irq_mode_vec[0]` → `m_external_irq` (OR `sim_meip`), `[1]` → `s_external_irq` (OR `sim_seip`) (`soc_top.sv:1766-1767`).
* DT (decompiled `linux/my-soc-custom.dtb`): `interrupt-controller@21000000`, `compatible = "sifive,plic-1.0.0", "riscv,plic0"`, `reg = <0x21000000 0x1000000>`, `riscv,ndev = <7>`, `interrupts-extended = <&intc 11 &intc 9>`, so context 0 = MEIP and context 1 = SEIP. Software: OpenSBI v1.4 and Linux 6.6.123 (`linux/README.md:7-8`).
* No pads. Glue: none besides the adapter.

## 6. Current APB timing

* SETUP is 1 PCLK, because the bridge registers PSEL, PENABLE and PADDR (`axi_apb_bridge.sv:256-259`).
* In ACCESS, `pready = wb_ack = psel & penable` combinationally (`apb2wb_classic.sv:56`, `:60`; `plic_top.sv:34`).
* **Read = 2 PCLK, write = 2 PCLK** (zero wait). The write commits, and the claim clears pending, at the end of the single ACCESS cycle. The bridge samples PRDATA (the claim ID) on that same edge (`axi_apb_bridge.sv:261`, `:288`).
* Any AXI read, including a 64-bit `ld`, is **one** APB read of the word `addr[2]` selects (`axi_apb_bridge.sv:15-22`). Two things follow. An `ld` at 0x2120_0000 reads only the threshold and does not touch the claim register. The 64-bit wide-read window covers SPI2 only (`soc_top.sv:1078`).
* The PRDATA path for a claim is combinational: the 7-deep priority chain, the decoder mux and the bridge flop. That is fine at the board clock. It would not scale to IPS-023's 64 sources at 250 MHz (speculation; not timed).

## 7. Native APB4 conversion

1. **What to replace:** only `plic_top.sv` (its WB ports and lines 31-34) and the `apb2wb_classic` instance (`soc_top.sv:1782-1788`). `plic_core.sv` and `plic_gateway.sv` stay unchanged, because their interface is already strobe-level. **Rewriting `plic_top` as the APB slave is simpler than writing a new register block**: the register block is already there.
2. **Proposed front end** (`plic_top` with APB4 ports):
   ```
   acc        = psel & penable;          // pready tied 1: ACCESS is exactly one PCLK
   wb_write_i = acc &  pwrite;
   wb_read_i  = acc & ~pwrite & pready;  // write pready explicitly so claim stays single-shot
   wb_sel_i   = pstrb;   wb_addr_i = paddr[23:0];   prdata = wb_rdata_o;
   pready = 1'b1;       pslverr = 1'b0;
   ```
   If a wait state is ever added (for example, registered PRDATA for timing), the claim must fire in the PREADY cycle only, and PRDATA must hold the ID that was claimed. That needs a captured `claim_id` flop. It must not recompute the ID after the clear.
3. **PSTRB:** pass it through as `sel`, exactly as today. Priority and enable keep needing `pstrb[0]`, threshold keeps per-byte lanes, and claim/complete keep ignoring it. Linux and OpenSBI use only 32-bit `readl`/`writel`, so all strobes are 1111.
4. **PSLVERR:** 0 always, as today. IPS-023 requires reserved addresses to read 0 with writes ignored and no bus error (`IPS-023_PLIC.md:49`). Linux probes nothing there.
5. **PPROT:** ignore it. S-mode Linux and M-mode OpenSBI both access the PLIC, and U-mode cannot map it. Gating on `pprot` would only add risk.
6. **Zero wait:** already the case, and kept. **Cycles after: 2 PCLK read, 2 PCLK write, unchanged.** The gain is only removing the adapter.
7. **Software-visible changes: none,** provided the decode, the reset values, the 32-bit threshold storage and the claim/complete semantics in §4 are kept bit-exact. What OpenSBI v1.4 and Linux 6.6 `irq-sifive-plic.c` need is listed below. This list comes from knowledge of the upstream sources; they were not re-read for this note.
   * Enable words must be readable. Linux `plic_toggle` does a read-modify-write.
   * The claim register is read in a loop until it returns 0 (`plic_handle_irq`), so every read must claim exactly once.
   * Complete is `writel(hwirq, claim)`. On 6.x, mask and unmask are priority writes of 0 and 1.
   * Thresholds: Linux writes 0 to the S context. OpenSBI writes the M threshold and zeroes the enables for the M and S contexts at warm init.
   * Context numbers come from `interrupts-extended` (0 = M, 1 = S), and `riscv,ndev = 7`.
   * Suspend paths read back priority and enable.
8. **Effort and risk:** RTL about 0.5 day; it is a port-list change plus 6 lines. Verification is the larger part (§8), including a multi-hour OpenSBI/Linux sim. Risk is **low in logic, medium in consequence.** The PLIC is on the interrupt path that took longest to bring up (`docs/APB_PERIPHERAL_MIGRATION_PLAN.md:324-325`), so the native front end should go behind a define (`APB_NATIVE_PLIC`) for an A/B regression.
9. **Optional clean-ups, kept out of the bus change because each is RTL behaviour:**
   * Gate the priority write on `index != 0` (`plic_core.sv:63-64`).
   * Width-correct the `{(32-N){1'b0}, ip_reg}` concatenations: they are 33 bits, truncated (`:210`, `:213-214`).
   * Delete the stale `plic_context_e` (`plic_pkg.sv:33-36`).

## 8. Verification

Existing tests:
* Unit: `tests/unit/apb/run.sh` (bridge, decoder, checker; `apb2wb_classic` lint only). There is no PLIC unit TB.
* SoC `perif` suite:
  * `tests/directed/perif/apb_irq.S`: every source through context 0, checking claim ID, complete and MEIP drop (`:163-190`).
  * `sb_u1_irq.S` and `sb_u2_irq.S`: UART IRQs via PLIC IDs 6/7.
  * `apb_reg_sweep.S` (`PLIC_PRIO(1)`, `:67`) and `apb_decode_map.S` (`:27`).
* `riscv-dv/custom_tests/plan_e/`: `st_plic_{min,pri,rb,2sw}.S`, `st_v_plic_off4.S`, `plic_{en_read_repro,irq_inject,smode_decode}_test.S`, `vm_int_plic_during_walk.S`, `mmio_during_irq_test.S`.
* System: the `opensbi` suite (`scripts/regress.py:570`; passes on "Platform Name", printed after PLIC init) and `xv6`.
* `apb_checker` SVA at the bridge port (`soc_top.sv:1172-1175`).

New tests needed:
* An `apb_checker` instance on PSEL[7].
* **Claim-once:** two sources pending at different priorities. One claim must return the higher one, and pending must show only it cleared. Repeat with back-to-back claims and with `ld`/`lw`/`lwu`/`lbu` at the claim address.
* **Claim/complete per context:** an S-context claim (0x2120_1004) and S-threshold masking. Today only `plic_smode_decode_test` touches context 1.
* **Hole and alias sweep:** reads of 0x2100_0000, 0x2100_0020-0x0FFC, 0x2100_1004, 0x2100_2004, 0x2100_2084, 0x2120_0008 and 0x2120_2000 return 0 and writes have no effect. No PSLVERR.
* **Byte-lane writes:** `sb` to the threshold's upper bytes lands; `sb` to enable byte 1 is ignored.
* **Equivalence** of old adapter + `plic_top` vs the native `plic_top` under random APB traffic plus random sources. This can be a lockstep Verilator TB or a formal check of the two front ends.
* **Full regression with Linux to the shell prompt** (`docs/BOOT_LINUX_RUNBOOK.md`), not just the OpenSBI banner, so that the S-mode claim loop is exercised.

## 9. Open questions for a human

1. Is the core guaranteed never to issue a speculative or replayed load to the io window? The claim side effect relies on it; the bus side is safe. This was not checked here.
2. Convert now, or wait for the IPS-023 rewrite (64 sources, 16 contexts, AXI4-Lite + APB4 variant, pipelined max tree)? If waiting, should the native `plic_top` be the seed of that rewrite?
3. Keep the 32-bit threshold storage? IPS-023 says 3 bits (`IPS-023_PLIC.md:16`). Narrowing it is a read-back change.
4. Should complete be checked against the context's enable, as the spec says? That is a behaviour change, invisible to Linux and OpenSBI.
5. Is the priority[0] write's out-of-range index harmless in Vivado and in the ASIC flow? Check the netlist or fix it in RTL.
