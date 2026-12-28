# APB4 Native Conversion: Bug-Fix Plan and Design Decisions

Status: **done 2026-12-04**: all six items fixed and committed (BL-05 `f87361e`, BL-03 `e49db1e`, BL-04 `56ece1b`, BL-06 `1eb98a4`, BL-02 `7ba3328`, BL-01 `12e7272`, D3.2 `7f7c8f1`); final verification in [PHASE0_RESULTS.md](PHASE0_RESULTS.md) and [NATIVE_RESULTS.md](NATIVE_RESULTS.md). Accepted 2026-12-04 (all recommendations: BL-01 option B1, BL-02 option A, BL-06 option A + pulse monitor, D3.1 A, D3.2 keep defines, one commit per bug). Companion to [BUG_LOG.md](BUG_LOG.md) and [APB4_NATIVE_PLAN.md](APB4_NATIVE_PLAN.md) §0.3.

Implementation steps I1-I6 are done. BL-05 is fixed and committed (`f87361e`). BL-03 is fixed and committed. This plan covers the remaining items and the follow-up decisions BL-03 raised. Every fix follows the same rule as before: a test that fails first, the fix, the test passing, the scan, a log entry, one commit per bug.

## 1. Summary

| ID | Severity | Kind | Recommendation | Needs your decision? | Effort |
|---|---|---|---|---|---|
| BL-03 | major | fixed, not committed | Keep "uncached reads only at the ROB head" for all uncached reads; confirm cost in the final regression | D3.1, D3.2 (defaults proposed) | done + measurement |
| BL-04 | minor | lint | Fix the two width expressions; no behaviour change | no | 1 h |
| BL-06 | minor | upstream SPI glitch | Gate the IRQ with SPE (one line in `spi_core.sv`); add a TB monitor for one-cycle IRQ pulses on all sources | D6.1 (default proposed) | ½ day |
| BL-02 | decision | I2C reset | Reset the I2C on `dbg_ndmreset` like every other peripheral | **yes** | ½ day |
| BL-01 | decision | store errors silent | Error-capture register block now (option B); interrupt (C) or precise stores (D) as separate later work | **yes** | 1-2 days for B; C +1 day; D 1-2 weeks |

Proposed order: BL-03 commit → BL-04 → BL-06 → BL-02 → BL-01 → final verification (§7). The two cheap fixes go first so the final regression covers them. BL-02 and BL-01 wait for your decisions; they do not block anything else.

## 2. BL-03: uncached reads only at the ROB head (fixed, open follow-ups)

Fix as built: `uc_rd_fire_ok` requires `rob_id_mem == rob_head` (`data_path.sv`, `UC_RD_HEAD_ONLY`). Tests `q8_exc_replay` and `q8_exc_plic_replay` failed before and pass after; scan S5 26/26; the Q8 sweeps pass.

**D3.1 Scope: all uncached reads, or only regions with read side effects?**

| Option | For | Against |
|---|---|---|
| **A. All uncached reads (as built)** | Simple and PMA-independent. Correct for every current and future MMIO device. MMIO reads are rare; waiting for older instructions costs a few cycles | Slightly slower MMIO polling loops behind long-latency instructions |
| B. Only regions marked "read side effects" (a PMA bit per region) | Idempotent MMIO (e.g. ROM, status-only blocks) keeps the speculative path | Needs a new PMA attribute and a table to maintain; a wrong entry silently brings BL-03 back; no measured benefit |

Recommendation: **A**. Measure the cost in the final regression: compare OpenSBI and xv6 boot cycle counts with the 2026-11-26 baseline. Revisit only if the difference is above 1 %.

**D3.2 The comparison defines `NO_UC_RD_HEAD_ONLY` and `NO_UC_RD_INT_GUARD`.**
Recommendation: keep both through FPGA bring-up (they make A/B on hardware a rebuild, not a code change). List them in `BITSTREAM_DEFINES.md`, which is missing `NO_UC_RD_HEAD_ONLY` today. Remove both at the tape-out RTL freeze.

## 3. BL-04: PLIC width lint (no behaviour change)

Facts: `ip_reg` and `en_reg[c]` are `[NUM_SOURCES_P:0]` (8 bits, bit 0 = source 0, always 0). The read-back `{{(32-NUM_SOURCES_P){1'b0}}, ip_reg}` is 25 + 8 = 33 bits; truncation drops a zero pad bit, so bit *k* already reads as source *k*, as the PLIC spec requires. Line 104 compares a 3-bit `claim_id` with an `int` loop index.

Fix: pad with `32-NUM_SOURCES_P-1` bits (`plic_core.sv:210,213,214`), and compare `claim_id[c] == SOURCE_ID_WIDTH'(i)` (`:104`).

Test: `verilator --lint-only -Wall` of `plic_core` must be clean (fails today). Behaviour must be unchanged: run the PLIC A/B bench, `apb_reg_sweep`, `q8_plic_*`, and add one check to `apb_err_rules` or a new `apb_plic_bits.S`: raise source 6, read pending, and expect exactly bit 6.

## 4. BL-06: spurious one-clock SPI interrupt

Mechanism (`spi_core.sv`): `irq <= spif & spie`. An SPCR write that sets SPIE while clearing SPE, with SPIF set, makes `irq` high for one clock: SPIE is new, and SPIF clears only one clock later because of `~spe`. The PLIC gateway synchronises its input and latches any one-clock pulse as a request, so the PLIC shows SPI pending with nothing set in SPSR. Both front ends do this; it is upstream behaviour.

| Option | Change | Remark |
|---|---|---|
| **A. `irq <= spif & spie & spe`** | 1 line | When SPE = 0, SPIF is being cleared anyway, so the gate removes only the glitch. No other timing changes |
| B. Compute `irq` from the next-state SPIF | ~5 lines | Same result, larger diff to upstream |
| C. Document only | none | Leaves a spurious interrupt that a Linux handler sees as "IRQ with no cause" |

Recommendation: **A**. `simple_spi` is BSD-style, so editing it is allowed; record the change in the file header and in `PERIPHERAL_AS_BUILT.md`.

Test (fails before): new `apb_spi_irq_glitch.S`. Run one byte with SPIE = 0 until SPIF = 1. Enable PLIC source SPI-flash (and SPI2 as a second case) with MEIE off. Write SPCR = SPIE | ~SPE. Wait, then read PLIC pending and claim: expect 0. The SPI A/B bench must still pass (both sides share `spi_core`).

**D6.1 Look for the same class of glitch elsewhere?** Recommendation: yes, cheaply. Add a TB monitor (`src/tb/periph_vip/irq_pulse_mon.sv`, bound in `tb_mig_top`) that reports any PLIC input high for fewer than 2 clocks. Run it over the perif suite once. Anything it finds becomes BL-07 and later. It costs about 2 hours and covers UART, I2C, GPIO, PTC and both SPIs at once.

## 5. BL-02: I2C ignores the debug-module reset (decision)

Facts: every peripheral resets on `wb_rst = ~reset_n | dbg_ndmreset`; the I2C has `wb_rst_i = 0`, `arst_i = reset_n`, in both front ends. So a debugger "reset the system" (ndmreset) leaves the I2C prescaler, control and command state running, unlike the rest of the SoC.

| Option | Change | Remark |
|---|---|---|
| **A. Synchronous reset from `wb_rst`** (`.rst(wb_rst)` / `.wb_rst_i(wb_rst)`) | 2 lines in `soc_top.sv` | Same as every other peripheral. `arst_i` stays on `reset_n` |
| B. Asynchronous: `arst_i = reset_n & ~dbg_ndmreset` | 1 line | Puts a debug signal into an async reset path; worse for STA and reset-domain checks |
| C. Keep and document | none | Debug resets behave differently for one block |

Caveat for A and B: resetting the master in the middle of a transfer can leave a slave holding SDA low. This is the same as a power-on reset mid-transfer. Software must run the standard bus recovery (up to 9 SCL pulses, then STOP) after any reset. Add this to `PERIPHERAL_AS_BUILT.md` and IPS-005.

Recommendation: **A**. Test (fails before): a TB-driven check in `jtag` style. Program PRER = 0x1234, pulse `dbg_ndmreset` from the TB, and read PRER: expect the reset value 0xFFFF. Run it on both bus configurations.

## 6. BL-01: store errors take no trap (decision)

Facts: a load that gets PSLVERR takes a precise load access fault (F12). An uncached store is posted: it reaches the bus from the committed-store queue after the store has retired, so when BRESP = SLVERR arrives there is no instruction left to trap on. The illegal store is blocked (no state changes); software is not told.

| Option | What software sees | Change | Effort | Risk |
|---|---|---|---|---|
| A. Status quo, documented | nothing | none | 0 | none |
| **B. Error-capture registers** | Sticky, write-1-to-clear: valid, overflow (a second error while valid), address, write/read, error class (C1/C2/C4/C7, or DECERR from a decoder hole), PPROT. Read by firmware, a debugger, or a periodic check | New small register block. Where: (B1) a 9th APB slot (needs a decoder slot and a PDD map entry), or (B2) an M-mode custom CSR group (no bus change, M-mode only). The slot ports already compute the class; the bridge already sees DECERR | 1-2 days | low |
| C. B + an interrupt | An imprecise "bus error" interrupt with the address and class in B's registers | B, plus a PLIC source: source 8 needs `NUM_SOURCES` 7 → 8, so the claim ID width grows from 3 to 4 bits, and DT / OpenSBI change | +1 day | low-medium |
| D. Precise store faults | A store access fault on the store itself, like loads | Uncached stores become non-posted. Issue them only at the ROB head (the same mechanism as BL-03) and retire on BRESP; SLVERR → store access fault (mcause 7). Every MMIO store then waits a full bus round trip (~10-20 core clocks) | 1-2 weeks incl. verification | medium-high: commit path, interaction with F11 and the store queue |

Notes:
- SiFive's cores solve the same problem with a "bus-error unit" (capture registers plus an interrupt), i.e. option C. Precise MMIO store faults (D) are unusual in Linux-class cores because posted MMIO writes matter for performance.
- B/C also catch errors from other bus masters later (DMA, debug module), which D does not.
- For the CSP, a secure SoC, an illegal access should at least be detectable; that argues against A.

Recommendation: **B now (B1, a 9th APB slot, if the PDD map can take it; otherwise B2)**. Add C when a Linux driver or OpenSBI hook is planned. Treat D as a separate core change with its own plan, only if precise store faults become a requirement.

Test (fails before): extend `apb_err_rules.S`. After each illegal store, read the capture registers: expect valid, the address, write = 1, the class; clear; check that overflow is set by two errors in a row.

## 7. Verification after the fixes

Per fix: its failing-then-passing test, `scripts/scan.sh` (S1-S6), the A/B benches when an RTL block with a bench changed.

Once, after all fixes (APB4_NATIVE_PLAN.md §0.4): the full sanity set on **both** configurations (native default and `CX_PERIPH_BUS_WB`), compared with `regress_runs/sanity_pre_p0` and `core_pre_p0`:
- perif, sbfault, JTAG sweep, boot ROM, SD boot, OpenSBI, xv6;
- the core suites;
- the unit benches, including the VCS seeds if the licence server allows;
- **BL-03 cost check**: OpenSBI and xv6 cycle counts against the baseline (D3.1);
- then OpenSBI → Linux in simulation, and the 115-define bitstream build.

Results go to `PHASE0_RESULTS.md` and `NATIVE_RESULTS.md`. Expected time: about 4-5 hours of regression per configuration (xv6 dominates), run overnight in parallel.

## 8. Decisions requested

1. **BL-01:** option A, B (B1 or B2), C or D? Proposed: B1.
2. **BL-02:** option A, B or C? Proposed: A.
3. **D3.1:** keep head-only for all uncached reads? Proposed: yes.
4. **D3.2:** keep the `NO_UC_RD_*` comparison defines until tape-out freeze? Proposed: yes.
5. **D6.1:** add the one-clock IRQ pulse monitor? Proposed: yes.
6. **BL-06:** option A? Proposed: yes.
7. Commit cadence: one commit per bug on `linux_boot_apb`, starting with BL-03 now? Proposed: yes.
