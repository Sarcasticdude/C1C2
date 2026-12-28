# Plan: Native APB4 Front Ends for All Peripherals

Status: **in progress** · 2026-11-26 (rev 3: implement-first execution order, §0) · Branch `linux_boot_apb`.

> **Rev 2.** Preparation work now lives in [PHASE0_PREP_PLAN.md](PHASE0_PREP_PLAN.md), which replaces step N0 below.
> - Errors: PSLVERR is added (rule 6 is superseded).
> - The Wishbone path stays permanently behind `CX_<P>_BUS_WB` (N6 changed).
> - Q8 is answered in [Q8_SPECULATIVE_MMIO.md](Q8_SPECULATIVE_MMIO.md): the core does issue speculative MMIO loads.
> - Decisions are in §8.
This is Phase 6 / §6 Tier 2 of [APB_PERIPHERAL_MIGRATION_PLAN.md](../APB_PERIPHERAL_MIGRATION_PLAN.md), expanded. It is based on the per-peripheral analyses in this folder; read the one for a block before working on it:

| Block | Analysis | Instances |
|---|---|---|
| UART (uart16550) | [UART.md](UART.md) | UART1 `0x2000_0000`, UART2 `0x2000_0080` |
| GPIO | [GPIO.md](GPIO.md) | `0x2000_0100` |
| SPI (simple_spi + `apb_spi_burst`) | [SPI.md](SPI.md) | SPI-flash `0x2000_0200`, SPI2/SD `0x2000_0280` |
| I2C (i2c_master) | [I2C.md](I2C.md) | `0x2000_0300` |
| PTC timer | [PTC.md](PTC.md) | `0x2000_0400` |
| PLIC | [PLIC.md](PLIC.md) | `0x2100_0000` |

## 0. Execution order (rev 3, 2026-11-26): implement everything first, fix bugs afterwards

This section overrides the per-phase exit gates in §5 and §6 wherever they conflict.

**Rule.** All implementation is done first, checked only by **scan tests**: fast tests, about 10 minutes per run in total.
- A bug found along the way is **logged, not fixed**, in [BUG_LOG.md](BUG_LOG.md): ID, phase, symptom, the scan test that shows it, first suspicion.
- Work continues unless the bug **blocks** the next step, i.e. the build fails or the scan run cannot start. A blocker gets the minimum change to unblock, logged as such.
- When implementation is complete, the bugs are fixed one by one, each with a test that fails before and passes after. Then the full sanity regression runs once.

**Adjustments (agreed 2026-11-26):**
1. **I1 (GPIO) is the pilot.** The five front ends share one pattern (strobes gated by `psel & penable`, `pready = 1`, lane rule, slot-port wiring). A bug in that *shared* pattern found during I1 is fixed immediately, before I2. Peripheral-specific bugs are logged and deferred as usual.
2. **Timing-critical scans early:** `apb_uart_b2b` (UART RBR→RBR zero-margin case, plan U-5) and `apb_spi2_burst` are in the scan set from I0 on.
3. **Bisect by define:** if the final regression fails, put converted peripherals back one at a time with `CX_<P>_BUS_WB` to localise it.

### 0.1 Scan tests (`scripts/scan.sh`, to be written in I0)

| Step | Content | Time |
|---|---|---|
| S1 lint | Verilator `-Wall` lint of every new/changed RTL file | < 1 min |
| S2 build | `PERIF_TEST` simulator, enforce mode | ~10 min, reused while RTL is unchanged |
| S3 A/B | `tests/unit/apb/run_ab.sh`: Wishbone path vs native front end, per converted peripheral, 3 seeds × 2000 transactions, plus the mutant self-check | 2-3 min |
| S4 APB unit | `tests/unit/apb/run.sh`, Verilator seeds only (VCS skipped: licence server) | ~5 min |
| S5 directed | ~20 perif tests in parallel: `apb_reg_sweep`, `apb_lane_sweep`, `apb_b2b`, `apb_decode_map`, `apb_hole_fault`, `apb_load_after_store`, `apb_irq`, `apb_err_rules`, `apb_err_read_fault`, `apb_gpio_is_parked*`, `apb_uart1/2_loopback`, `apb_uart1_txovr`, `apb_spif_fifo`, `apb_spi2_fifo`, `apb_spi2_burst`, `apb_uart_b2b`, `q8_*_csr_replay`, `mmio_bus_test`, and one `sb_*` per converted peripheral | 3-5 min |
| S6 build matrix | the same build with `CX_PERIPH_BUS_WB` (all Wishbone), so the debug path never rots | build only |

Not in scan (run once at the end): the full perif suite (130+ tests), fault injection, JTAG sweep, boot ROM, SD boot, OpenSBI, xv6, the core suites.

### 0.2 Implementation steps

| Step | Work | Scan after it |
|---|---|---|
| I0 | `scripts/scan.sh`, `BUG_LOG.md`. Close Phase 0 from the regressions already running: compare with the baseline, read the shadow log. **Anything found is logged**, not fixed | — |
| I1 | GPIO native front end (§5 N1), selected when `CX_GPIO_BUS_WB` is undefined; A/B side B | S1-S6 |
| I2 | I2C native front end (N2): copied `i2c_master_apb.v`, registered read path kept; A/B bench for I2C | S1-S6 |
| I3 | PLIC native ports (N3): claim qualified by the completing cycle, SVA "one claim per transfer"; A/B bench for PLIC | S1-S6 |
| I4 | SPI (N4): `simple_spi` front-end split (deferred P0-9), then `simple_spi_apb #(BURST_EN)` for both instances; burst FSM ported unchanged; TB probes in `tb_mig_top.sv:543-556` updated; A/B bench for SPI | S1-S6 |
| I5 | UART (§6 steps U-1 to U-6): `uart_apb.sv` + `uart_apb_top.sv` around the unchanged `uart_regs`; `uart1_wb_*` probe wires and `uart16550_0.regs` kept; A/B bench for UART | S1-S6 |
| I6 | Default flipped to native (`CX_PERIPH_BUS_WB` no longer defined by default); Wishbone path kept selectable. Docs (IPS, `PERIPHERAL_AS_BUILT.md`, `BITSTREAM_DEFINES.md`) updated to the implemented state | S1-S6 on both defaults |

The PTC stays on the Wishbone path (N7; replaced by IPS-019 on the chip).

**Progress (2026-12-04)**

| Step | State | Files | A/B (3-5 seeds, mutant caught) | Scan |
|---|---|---|---|---|
| I1 GPIO | done | `gpio_core.sv`, `gpio_top.sv` (wrapper), `periph/gpio_apb.sv` | 0 mismatches | `scan_i1` + `scan_i1_s6`: pass apart from BL-05 |
| I2 I2C | done | `periph/i2c_master_apb.v` | 0 mismatches, ~290 pin changes/seed | with I3 |
| I3 PLIC | done | `periph/plic_apb.sv` (instance `plic_inst`, `core_i`, `gateway_pending` kept) | 0 mismatches, ~170 non-zero claims/seed | `scan_i3`: S2-S5 pass apart from BL-05 (S1/S6 failed for script/in-progress reasons, TB-02) |
| I4 SPI | done | `spi_core.sv` (split, body unchanged), `simple_spi.sv` (wrapper), `periph/simple_spi_apb.sv` (`BURST_EN`) | SPI-flash and SPI2: 0 mismatches over 5 x 3000 transactions, 10-14k pin changes, ~190 burst pairs, ~60 FIFO-full chains | `scan_i4`: S1-S5 pass apart from BL-05 |
| I5 UART | done | `periph/uart_apb.sv` (one file; instance `regs` kept; `uart1_wb_*` probe wires driven from APB) | cycle-aligned bench: 0 mismatches over 5 x 4000 transactions | `scan_i5` + `scan_i5_s1`: S1-S6 pass apart from BL-05 |
| I6 | done | `periph_cfg.svh` (default native; `CX_PERIPH_BUS_WB` = all Wishbone; PTC always Wishbone), `scan.sh` S2 builds the default; docs: `PERIPHERAL_AS_BUILT.md`, `BITSTREAM_DEFINES.md`, IPS-003/004/005/007/023 (cx-docs v0.5/0.4/0.3/0.4/0.3) | all five benches pass | `scan_i6`: S1-S6 pass apart from BL-05; preprocessor check confirms native instances in the default and all-Wishbone with `CX_PERIPH_BUS_WB` |
| Bug fixes (§0.3) | done | BL-01..BL-06, see BUG_FIX_PLAN.md and BUG_LOG.md | SPI and PLIC re-run after BL-06 / BL-04: 0 mismatches | `bl01`: S1-S6 pass, S5 31/31 |
| Final verification (§0.4) | done | [NATIVE_RESULTS.md](NATIVE_RESULTS.md), [PHASE0_RESULTS.md](PHASE0_RESULTS.md) | all benches pass (VCS not run: licence) | both configurations: no test changed status against the baselines |

The A/B benches found one test-infrastructure bug (TB-01 in BUG_LOG.md: the APB master ended Wishbone transfers a cycle early); fixed in all benches, earlier results re-run.

### 0.3 Bug fixing (after I6)

1. Order bugs in `BUG_LOG.md` by severity:
   - **blocker**: wrong data, hang, or lost access;
   - **major**: a protocol or rule violation without data loss;
   - **minor**: lint, docs, test-only.
2. For each bug, in that order:
   - write or point to a test that fails;
   - fix it in its own change;
   - show the test passing;
   - rerun the scan;
   - mark it fixed in the log.
3. Open design items, such as store-error reporting and the I2C debug reset, stay in the log as **decision needed**. They are not fixed without a decision.

### 0.4 Final verification (after all fixes)

The full sanity set, compared with the 2026-11-26 baseline (`regress_runs/sanity_pre_p0`, `core_pre_p0`), on both defaults (native and `CX_PERIPH_BUS_WB`):
- perif, sbfault, JTAG sweep, boot ROM, SD boot, OpenSBI, xv6;
- core suites;
- unit benches.

Then OpenSBI → Linux in simulation, and the bitstream-define build. Results go in `PHASE0_RESULTS.md` and a `NATIVE_RESULTS.md`.

## 1. Goal and non-goals

**Goal.** Each peripheral is an APB4 completer in its own right. No `apb2wb_classic` and no Wishbone signals remain between `apb_decoder` and the register file. The RTL then matches the IP specs (IPS-003/004/005/007/023), there is one bus protocol to verify, and register accesses get faster.

**Non-goals.**
- **No software-visible change.** Offsets, aliases, widths, reset values, side effects and interrupts stay as they are. The only exceptions are the bug fixes in §3, each of which needs its own sign-off.
- The register cores, FIFOs, shifters and counters do not change.
- The address map, the AXI side and the CLINT (which stays on its own 64-bit AXI port) do not change.
- No APB5 features (`PWAKEUP`, user signals, parity).

## 2. What the analyses found

### 2.1 Current state

| Block | Origin / licence | STB→ACK | PCLK per access now | Side effects that must fire once per access | Read data path |
|---|---|---|---|---|---|
| UART | OpenCores uart16550, **LGPL-2.1+**, 8-bit-only build | 2 clk (inputs sampled + registered ACK) | **4** | RBR pop, THR push (repeats if held), IIR/LSR/MSR clear-on-read | Combinational mux, registered in `uart_wb` |
| GPIO | In-house rewrite of OpenCores GPIO (LGPL heritage, no header) | 1 clk | **3** | IS write-1-to-clear only (idempotent) | Combinational |
| SPI | OpenCores simple_spi (ORPSoC variant), BSD-style | 1 clk | **3**; burst 211 at /2 | SPDR write = TX push, SPDR read = RX pop (both fire only in the ACK cycle); SPSR W1C | Registered from address |
| I2C | OpenCores i2c_master (freecores `7a1ae54`), BSD-style | 1 clk | **3** | CR command write (only if CTR.EN); IACK self-clears | Registered from address |
| PTC | OpenCores ptc, **LGPL-2.1+**; replaced by IPS-019 on CSP | 0 (combinational) | **2** (already minimum) | CNTR write loads, CTRL write replaces INT | Combinational |
| PLIC | In-house | 0 (combinational) | **2** (already minimum) | **Claim read** clears pending every clock the read strobe is high; complete write | Combinational |

### 2.2 Gain

| Block | Now → native (PCLK) | Gain |
|---|---|---|
| UART | 4 → 2 | ½ the latency of every console and 8250-driver access |
| GPIO | 3 → 2 | small |
| SPI | 3 → 2; burst: unchanged at first | SD boot polling loops |
| I2C | 3 → 2 | small |
| PTC | 2 → 2 | none |
| PLIC | 2 → 2 | none; the claim side effect becomes explicit instead of relying on `pready=1` in the first ACCESS cycle |

## 3. Bugs found during the analysis (separate from the conversion)

None of these is caused by the adapters. Each must be **decided by a human first**, and fixed in its own commit with its own F-number in `docs/PERIPHERAL_AS_BUILT.md`. A conversion must never silently change one of them.

| # | Block | Defect | Evidence | Proposal |
|---|---|---|---|---|
| B1 | GPIO | **IS clear is decoded from the address only, not qualified by a write** (`gpio_top.sv:133`; `rgpio_is_sel` comes from `wb_adr_i[4:2]` alone, `:64-75`). `PADDR` is shared by every slave and holds its value after each transfer. So after any APB access at offset 0x14 (GPIO IS, **UART LSR polling**, …), IS stops latching new edges, and they are lost. | Confirmed in a Verilator throw-away bench (GPIO analysis). The RivRtos copy already gates it with `gpio_write`. Hidden today because `sb_gpio_irq_spec` is XFAIL for F7 | **Fix first**, as F10, before Phase N1: `else if (rgpio_is_sel & gpio_write)`. Software-visible (edges are no longer lost), so it needs sign-off |
| B2 | SPI | Reading SPDR with the RX FIFO empty still pops and corrupts the FIFO pointers. Writing SPDR with the TX FIFO full sets WCOL **and** overwrites an entry | SPI.md §4, measured | Upstream behaviour; stage 0/1 avoid it. Decide: keep and document, or fix (like UART F1/F2) |
| B3 | SPI2 burst | The 16-bit burst watchdog counts the whole 8-byte burst, so at divider /1024 or slower every burst returns all-ones | SPI.md §5.3, measured | Document the /512 limit now; per-byte watchdog as a later step |
| B4 | I2C | `wb_rst_i` is tied to `1'b0` (`soc_top.sv:1492`). The I2C is reset only by `reset_n`, not by the debug module's `ndmreset` like the other peripherals (`soc_top.sv:1049`) | I2C.md §5 | Wire the reset to `wb_rst` in the native wrapper. Needs sign-off: it changes debug-reset behaviour |
| B5 | PLIC | The claim fires once only because the adapter gives `pready=1` in the first ACCESS cycle. If a wait state is ever added, it double-claims | `plic_core.sv:139-148` | Handled by design in Phase N3 (qualify with the completing cycle) |

## 4. Common rules for every native front end

Taken from the APB4 spec (IHI 0024D) and the analyses.

1. **Zero wait states.** `pready = 1`. Every transfer is SETUP + 1 ACCESS = 2 PCLK. Not one block needs a wait state, except the SPI2 burst window, which keeps its own `pready` stall.
2. **Single strobes.**
   - Write commit: `wr = psel & penable & pwrite`.
   - Side-effect read: `rd = psel & penable & ~pwrite`.
   - With `pready = 1` each is exactly one clock wide, so a push, pop, claim or clear fires once.
   - Any block that ever adds a wait state must AND these with `pready`.
3. **Address.** Decode `paddr[4:2]` (or wider, as each block does today), so the aliasing stays identical. `paddr` must **only** be used together with `psel` for anything that changes state. B1 is what happens otherwise.
4. **Read data.**
   - `prdata` must be valid in the ACCESS cycle.
   - A combinational mux from `paddr` is allowed (UART, GPIO, PTC, PLIC).
   - Blocks with a registered read mux (SPI, I2C) can keep it registered, because `paddr` is already valid in SETUP. This is shown in each analysis.
   - 8-bit blocks return the byte zero-extended in `prdata[7:0]`.
5. **PSTRB.**
   - 8-bit blocks: write the lowest strobed byte (today's adapter rule).
   - GPIO: per-byte lanes.
   - PTC: full word (today's `FORCE_SEL = 4'b1111`).
   - PLIC: pass `pstrb` through as today.
   - `PSTRB = 0` never reaches a slave, because the bridge drops all-zero nibbles.
6. **PSLVERR** (rev 2): illegal accesses are answered by the wrapper's `apb_err_filter` with the per-block rules of PHASE0_PREP_PLAN.md §4, before the front end sees them. A native front end itself raises PSLVERR only for state-based classes C5/C6, which are off by default.
7. **PPROT** is ignored by every block in this plan. Secure-zone blocks on the CSP chip (mailbox and others) are outside this plan.
8. **Reset.** Active-high `presetn`-derived `wb_rst` (`~reset_n | dbg_ndmreset`) for all blocks. For the I2C, see B4.
9. **Licence hygiene.** The new front ends are in-house files with a ChipXPRT header (`src/soc/apb/periph/*_apb.sv`). Where the old front end lives inside an LGPL file (UART `uart_wb.v`, `uart_top.v`; PTC), we add a new top and leave the LGPL files untouched. We do not edit LGPL code further.
10. **One define per block** (rev 2): `CX_<P>_BUS_WB` selects the Wishbone path inside `<p>_apb_wrap.sv`; `CX_PERIPH_BUS_WB` selects it for all blocks. Native is the default once that block's N-phase passes. Both paths stay buildable **permanently** for debugging. Documented in `docs/BITSTREAM_DEFINES.md`. (Rev 1's `APB_NATIVE_<X>` names are replaced; read them as "`CX_<X>_BUS_WB` undefined".)

## 5. Phases

Order is lowest risk first. Each phase is one commit series, behind its define, and has to pass its exit gate before the next starts.

| Phase | Block | Effort | Risk | Depends on |
|---|---|---|---|---|
| P0 | **Phase 0: preparation** ([PHASE0_PREP_PLAN.md](PHASE0_PREP_PLAN.md)): wrappers, PSLVERR, PPROT, B1, Q8 | ~8-10 d + core fix | low-medium | — |
| N1 | GPIO | ½ d + regress | low | N0 |
| N2 | I2C | ½ d + regress | low | N0 |
| N3 | PLIC | ½ d + regress | low logic / high consequence | N0 |
| N4 | SPI (both instances, one wrapper) | 1 d + 1-2 d regress (SD boot) | medium | N0 |
| N5 | UART (both instances) — **detailed in §6** | 2 d | medium | N0, ideally N1-N4 |
| N6 | Cleanup: remove `apb2wb_classic`, defines become default | ½ d | low | N1-N5 on FPGA |
| — | PTC | **not converted** (see N7) | — | — |

### N0. Infrastructure (before any block) — superseded by Phase 0 (P0-1, P0-4, P0-10); kept for reference

1. Make `src/soc/apb/apb_checker.sv` bindable per slot: a `bind` in the TB on each `apb_sel[i]` with SVAs for:
   - `pready` known;
   - `prdata` known when `psel & penable & pready & ~pwrite`;
   - `pslverr` only with `pready`;
   - no `pready` outside `psel`.
2. Add an "A/B" regression mode to `tests/directed/perif/Makefile`: run the same list with `+define+APB_NATIVE_<X>` off and on, and diff `[SB]`, console and `gp` results.
3. Add a per-block **reference-compare unit TB** template, `src/tb/apb/tb_periph_ab.sv`:
   - It drives one random APB stream into two copies of the block, old (adapter + Wishbone core) and new (native).
   - It compares `prdata` and `pslverr` per transfer, plus a list of internal side-effect strobes (push, pop, claim) per transfer.
   - A cycle offset is allowed, because the old path is slower.
4. Write a **B1 regression test first** (`sb_gpio_is_parked`: poll UART LSR at 0x14, toggle a GPIO input, expect IS set). It should FAIL today. Fix B1 as F10 once a human agrees, and see it pass. Then remove the XFAIL on `sb_gpio_irq_spec` if F7 permits.

Exit: the checker is bound and silent on today's design; the A/B harness runs; the B1 decision is recorded.

### N1. GPIO

- **Change.** In `gpio_top.sv`, replace the Wishbone ports, `wb_acc`/`gpio_write`, the ACK flop and `wb_err` with APB ports (GPIO.md §7). The register core and the edge logic stay.
  - In-house file, so it may be edited in place under `APB_NATIVE_GPIO`. Alternatively, create `gpio_apb.sv` and keep `gpio_top.sv` frozen. **Pick the second for the A/B TB.**
- **Rules.**
  - `wr = psel & penable & pwrite`, gating every register write, including IS (keeps B1 fixed).
  - `pstrb` gives the byte lanes.
  - `prdata` is the existing combinational mux.
- **Tests.**
  - A/B unit TB;
  - `sb_gpio_*`, `apb_irq`, `apb_reg_sweep`, `apb_lane_sweep`, `perif_gpio_*`, `tb_gpio_pwm_chk`;
  - `sb_gpio_is_parked`.
- **Exit.** All pass with the define on and off; checker silent; Verilator `-Wall` lint clean.

### N2. I2C

- **Change.** New `i2c_master_apb.v`: a copy of `i2c_master_top.v` with the Wishbone front end replaced (BSD-style licence, so keep the Herveille notice). `i2c_master_byte_ctrl`/`bit_ctrl` unchanged. `wb_wacc` becomes `psel & penable & pwrite`. The registered read mux is kept (loaded from `paddr` in SETUP).
- **B4:** connect the reset to `wb_rst` only if a human agrees. Otherwise keep `1'b0` and leave it as an open item.
- **Tests.**
  - A/B unit TB, including CR write then SR read back-to-back;
  - `sb_i2c_*` with `i2c_slave_vip` and the OC model;
  - add the I2C to `apb_lane_sweep` (currently missing).
- **Exit.** As N1.

### N3. PLIC

- **Change.** Rewrite `plic_top.sv` ports to APB under `APB_NATIVE_PLIC`. `plic_core` already takes read/write strobes, so only about 10 lines change (PLIC.md §7).
  - `claim = psel & penable & ~pwrite & pready & (addr == CLM_*)`. The `& pready` is written explicitly (B5), even though `pready = 1`.
  - Add an SVA: at most one `claim_sig[c]` per transfer.
- **Tests.**
  - A/B unit TB;
  - new: two pending sources with one claim (returns the highest and clears only it); S-context claim/threshold; hole sweep; byte-lane writes;
  - `apb_irq`, U5 (`sb_uart_rx_irq`);
  - **full Linux boot to shell** (the PLIC is on the interrupt path of everything).
- **Open item to settle before N3.** Can the core issue a speculative or replayed load to the I/O window? The claim side effect assumes it cannot. PLIC.md §9 flags this as unchecked. Confirm from the LSU (non-cacheable loads are issued only at commit) before merging.

### N4. SPI (SPI-flash + SPI2)

- **Change.** One in-house wrapper, `simple_spi_apb.sv #(BURST_EN)`, for both instances (SPI.md §7):
  - It replaces the about 40-line Wishbone front end of `simple_spi.sv` (ports, `wb_acc`, ACK, `wfwe`/`rfre`).
  - Registers, FIFOs, divider and shifter stay. The core logic is moved into `simple_spi_core.sv` without logic change, so both the old and new tops can instantiate it.
  - `wfwe = psel & penable & pwrite & (adr == SPDR)`; `rfre` likewise for reads.
  - `BURST_EN = 1` (SPI2) absorbs `apb_spi_burst.sv`. **Port its burst FSM as is**: same cadence, same watchdog (B3), same `hi_q` behaviour. Any speed-up is a later, separate change.
  - SPI-flash keeps its 32-byte register aliasing over `0x20-0x7F`.
- **B2:** keep the upstream behaviour unless a human decides otherwise.
- **Tests.**
  - A/B unit TB, including SPSR W1C bits, the SPE=0 flush, non-zero byte lanes, alias offsets, and the burst with a **non-constant data pattern** (today only zeros);
  - `apb_spif_fifo`, `apb_spi2_fifo`, `apb_spi2_burst`, `sb_spi*`, `perif_spi*`;
  - **the `sdboot` suite** (multi-hour), then SD boot on FPGA.
- **Exit.** As N1, plus SD boot to Linux on FPGA.

### N5. UART — see §6.

### N6. Cleanup

Once N1-N5 have run on the FPGA for at least one full regression cycle and a Linux boot:

1. Make the native path the default (`CX_PERIPH_BUS_WB` undefined).
2. **Rev 2: keep** `apb2wb_classic` and the Wishbone branches inside the wrappers permanently for debugging. Keep a `CX_PERIPH_BUS_WB` build in the nightly regression. Nothing is deleted.
3. Update:
   - `APB_PERIPHERAL_MIGRATION_PLAN.md` (Phase 6 status);
   - `PERIPHERAL_AS_BUILT.md`;
   - the cycle counts in IPS-003/004/005/007/023;
   - the cx-docs copies.
4. Re-run the area/timing appendix (`scripts/synth_area_axku5.tcl`) and record the delta.

### N7. PTC: not converted

The PTC already completes in 2 PCLK, so there is no gain. It is LGPL, and the CSP chip replaces it with the in-house native-APB4 timer (IPS-019). Keep it behind `apb2wb_classic` on the FPGA until IPS-019's timer lands, then delete both. If the timer slips past N6, a 1-2 h conversion is described in PTC.md §7.

## 6. UART: detailed plan (Phase N5)

Analysis: [UART.md](UART.md). Applies to both FPGA instances (UART1 console, UART2) and to the three CSP instances (UART0/1/2, with the RS-485 DE wrapper on UART2).

### 6.1 Design

```
apb_decoder ──psel/penable/pwrite/paddr/pwdata/pstrb──► uart_apb_top (new, in-house)
                                                          ├─ uart_apb      (new front end, ~40 lines)
                                                          └─ uart_regs  "regs"  (LGPL core, unchanged)
                                                               ├─ uart_transmitter / uart_tfifo
                                                               └─ uart_receiver / uart_rfifo / raminfr
```

- `uart_wb.v` and `uart_top.v` are **not edited**. `uart_apb_top.sv` replaces `uart_top` and instantiates `uart_regs` directly, with instance name `regs` (the TB pokes `uart16550_0.regs.*`).
- `uart_apb_top` keeps the `uart_top` pad, interrupt and `baud_o` ports, so the soc_top glue for pads and IRQ is unchanged.

Front end (`src/soc/apb/periph/uart_apb.sv`):

| Signal | Logic | Why |
|---|---|---|
| `access` | `psel & penable` | One clock per transfer, because `pready = 1` |
| `we_o` | `access & pwrite` | One `tf_push` per THR write (it would push once per clock if held) |
| `re_o` | `access & ~pwrite` | One `rf_pop` / IIR / LSR / MSR clear per read |
| `adr` | `paddr[4:2]` | Same 4-byte stride and 32-byte aliasing as today |
| `dat8_i` | lowest strobed byte of `pwdata` | Today's adapter rule |
| `prdata` | `{24'h0, regs.wb_dat_o}` | Combinational mux (`uart_regs.v:410-423`); value before the registered pop lands |
| `pready` | `1'b1` | 2 PCLK per access |
| `pslverr` | `1'b0` | As today; offsets `0x20-0x7F` keep aliasing (CSP needs +0x40 for `RS485_CTRL`) |

`we_o`/`re_o` are only ever used together with `psel` (rule 3), so the shared, parked `PADDR` cannot trigger a UART side effect. B1 is the GPIO version of that mistake.

### 6.2 Timing proof obligations

These must be shown by test N3 below, not assumed:

| Sequence | Why it is safe | Margin |
|---|---|---|
| RBR read → RBR read | `rf_pop` registers at the end of ACCESS; the FIFO pointer moves 1 clock later; the next ACCESS is ≥ 2 clocks later | **0 clocks** — tightest case |
| RBR read → LSR read | `lsr0r` (DR) updates from `rf_pop`, same timing | 0 clocks |
| THR write → LSR read | THRE/TEMT clear on `fifo_write` in the write's ACCESS clock | 1 clock |
| THR × 17 (TX full) | F2: the 17th write is dropped, one push per write | — |
| LSR read → LSR read with errors pending | `lsr_mask` is rise-detected; `access` falls in every SETUP | — |
| IIR read with THRE pending | `thre_int_pnd` clears once | — |

### 6.3 Steps

| Step | Work | Files | Done when |
|---|---|---|---|
| U-1 | Write `uart_apb.sv` and `uart_apb_top.sv` with a ChipXPRT header. Verilator `-Wall` lint clean | `src/soc/apb/periph/` | Lint clean |
| U-2 | Unit A/B TB: old `apb2wb_classic + uart_top` vs new `uart_apb_top`, shared serial loopback. Random APB stream (all 8 offsets + aliases, all sizes, DLAB toggling). Compare `prdata`, IRQ, TX pin bitstream, and counts of `tf_push`/`rf_pop`/`lsr_mask`/`msi_reset` per transfer | `src/tb/apb/tb_uart_ab.sv`, `tests/unit/apb/run.sh` | 20 seeds × 10 k transfers, 0 mismatches |
| U-3 | SVAs in `uart_apb_top`: `$onehot0` of the push/pop strobes per transfer; `tf_push` count = THR-write count; `rf_pop` count = RBR-read count | same | Assertions on in all runs |
| U-4 | Integrate in `soc_top.sv` under `APB_NATIVE_UART` for UART1 and UART2. Drive the probe wires `uart1_wb_adr/dat_o/we/cyc/stb/ack` from the APB signals (`stb = cyc = access`, `ack = access`, `adr = paddr[4:2]`, `dat_o = dat8_i`), so the `tb_mig_top.sv` console decoder and `[UART1_WR]` trace keep working | `src/soc/soc_top.sv`, filelists (`src/filelist*.f`, `src/verilator.f`, `run_synthesis_y2.tcl`) | Both defines build in Verilator and VCS |
| U-5 | New directed test `apb_uart_b2b.S` (test N3 in UART.md): RBR,RBR,…; RBR,LSR; THR×17; LSR,LSR with errors; IIR during THRE; on both UARTs | `tests/directed/perif/` | Passes on both paths |
| U-6 | Full A/B regression: `apb_uart*`, `apb_b2b`, `apb_reg_sweep`, `apb_lane_sweep`, `apb_irq`, `mmio_bus_test`, U1-U6 scoreboard with fault injection 14/14, `tests/unit/apb/run.sh` | — | Identical `[SB]`/console/`gp` results on and off |
| U-7 | Linux boot in simulation to the login prompt with `APB_NATIVE_UART` | — | Same console transcript as the legacy path |
| U-8 | FPGA bitstream with the define; OpenSBI + Linux console; UART2 loopback with a jumper | `docs/BITSTREAM_DEFINES.md` | Boots; no lost or doubled characters at 115 200 Bd under `cat` of a large file |
| U-9 | Docs: UART.md status; IPS-003 (§3, §9.3: 2 PCLK; front end is in-house); `PERIPHERAL_AS_BUILT.md`; cx-docs IPS-003 | docs | Reviewed |
| U-10 (CSP) | Third instance and the UART2 RS-485 DE wrapper on `uart_apb_top`: `RS485_CTRL` at +0x40 is decoded in `uart_apb` from `paddr[6:2]` before the core's alias, and DE comes from `tf_count`/`tstate` | IPS-003 §2/§5 | CSP integration, not FPGA |

### 6.4 Risks and mitigations

| Risk | Mitigation |
|---|---|
| Lost or doubled RX bytes from the 0-clock margin on RBR→RBR | U-2 counts pops; U-5 stresses it; U-3 asserts it. Fallback: register `re_o`-qualified data and set `pready` one clock later (3 PCLK, still better than 4) |
| TB console decoder breaks | Probe wires kept (U-4) |
| Hierarchical pokes `uart16550_0.regs.*` break | Instance names `uart16550_0` and `regs` kept |
| LGPL derivative grows | No LGPL file edited; new files in-house. Clean-room 16550 (IPS-003 §9.1 option b) remains the silicon plan, and should be native APB4 from the start using `uart_apb.sv`'s rules |
| Hidden dependence on the old 3-clock dead time | A/B TB with random back-to-back traffic (U-2) |

Rollback: build without `APB_NATIVE_UART`. The legacy path stays until N6.

## 7. Verification summary

| Gate | Applies to |
|---|---|
| Verilator `-Wall` lint of every new file | all |
| `apb_checker` bound per slot, 0 assertion failures | all |
| A/B unit TB, 20 seeds × 10 k transfers, 0 mismatches | all |
| Existing perif suite identical with the define on and off | all |
| Scoreboard fault injection still 14/14 detected | UART, SPI, I2C, GPIO |
| SD boot suite and SD boot on FPGA | SPI |
| Linux boot to shell in sim and on FPGA | PLIC, UART (and once after N6) |
| VCS cross-run | blocked by the licence server (`PERIPHERAL_VERIFICATION.md` §9.5); do it when available |

## 8. Decisions (defaults applied 2026-11-26; see also PHASE0_PREP_PLAN.md §8)

| # | Question | Decision |
|---|---|---|
| Q1 | B1 GPIO IS-clear fix as F10, before N1? | Fix (recommended) |
| Q2 | B2 SPI empty-pop / full-push: keep upstream or fix? | Keep, document |
| Q3 | B3 burst watchdog: per-byte, or document the /512 limit? | Document |
| Q4 | B4 I2C reset on `ndmreset`? | Leave as is, open item |
| Q5 | PSLVERR on holes and aliases anywhere? | **Changed by request: yes**, classes C1/C2/C4, rolled out off → shadow → enforce (Phase 0) |
| Q6 | PTC: skip conversion and wait for IPS-019? | Skip |
| Q7 | UART: keep the `uart1_wb_*` probe wires or move the console decoder to the APB tap? | Keep wires |
| Q8 | PLIC: confirm the core never issues speculative or replayed I/O loads | **Answered: it does, for loads** ([Q8_SPECULATIVE_MMIO.md](Q8_SPECULATIVE_MMIO.md)). Core fix in Phase 0 P0-2 is a prerequisite for N3 |
