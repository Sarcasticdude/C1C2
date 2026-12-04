# APB4 Phase 0 and Bug Fixes: Final Results

Date: 2026-12-04 · Branch `linux_boot_apb` · Plan: [PHASE0_PREP_PLAN.md](PHASE0_PREP_PLAN.md), [BUG_FIX_PLAN.md](BUG_FIX_PLAN.md) · Log: [BUG_LOG.md](BUG_LOG.md).
Regression numbers for both bus configurations: [NATIVE_RESULTS.md](NATIVE_RESULTS.md) §2-§6 (one regression covers both documents).

## 1. Phase 0: error responses

Every APB slot has an `apb_slot_port` applying the rules of `apb_err_pkg.sv` in enforce mode (`CX_APB_ERR_MODE = 2`): an illegal access never reaches the device and is answered with PSLVERR → AXI SLVERR.

| Class | Rule | Test |
|---|---|---|
| C1 | undefined offset (aliases, holes inside a slot) | `apb_err_rules` |
| C2 | write to a read-only register | `apb_err_rules` |
| C4 | partial write to a full-width-only register (PTC) | `apb_err_rules` (and the LRC-unchanged check) |
| C7 | unprivileged access, only with `CX_APB_PROT_CHECK` | `apb_err_rules` under the `enf_prot` build |

What software sees: loads take a precise load access fault (F12); stores are blocked without a trap and are now recorded by the error-capture registers (BL-01); addresses outside every slot fault precisely in the core's PMA, loads and stores alike.

## 2. Fixes, each with a test that failed first

| ID | Commit | Fix | Test (before → after) |
|---|---|---|---|
| F10 | `f57d40f` | GPIO IS clear qualified with a write | `apb_gpio_is_parked(_plic)` |
| F11 | `f57d40f` | no interrupt replay of uncached reads (`UC_RD_INT_GUARD`) | `q8_uart_csr_replay`, `q8_plic_csr_replay` |
| F12 | `f57d40f` | uncached read bus errors → load access fault | `apb_err_read_fault`, `apb_err_rules` |
| BL-05 | `f87361e` | ROB assertion exempts trap-flush cycles (RTL was correct) | assertion hits 17/2 → 0; a ROB mutant still fires it |
| BL-03 | `e49db1e` | uncached reads launch only at the ROB head (`UC_RD_HEAD_ONLY`) | `q8_exc_replay` 8/8 bytes lost per case → 0; `q8_exc_plic_replay` 1/8 claims lost → 0 |
| BL-04 | `56ece1b` | PLIC read-back pad / claim-ID widths (lint only) | lint clean; `apb_plic_bits` passes before and after |
| BL-06 | `1eb98a4` | SPI interrupt gated with SPE | `apb_spi_irq_glitch` gp=3 → pass; `irq_pulse_mon`: 0 one-clock pulses in 169 runs |
| BL-02 | `7ba3328` | I2C resets on the debug-module reset | `apb_i2c_ndmreset` PRER 0x1234 → 0xFFFF after ndmreset, both configurations |
| BL-01 | `12e7272` | APB error-capture registers at `0x2000_0700` (option B1) | `apb_err_cap` gp=0xBAD → pass; unit bench `tb_apb_err_cap` |

Decisions taken (BUG_FIX_PLAN.md §8, accepted 2026-12-04): BL-01 B1, BL-02 A, BL-06 A + pulse monitor, D3.1 head-only for all uncached reads, D3.2 keep `NO_UC_RD_HEAD_ONLY` / `NO_UC_RD_INT_GUARD` until tape-out freeze (listed in `BITSTREAM_DEFINES.md`, `7f7c8f1`).

## 3. Verification

* Per fix: its test, `scripts/scan.sh` S1-S6 (last full scan `regress_runs/bl01`: all pass, S5 31/31), the A/B benches where a bench covers the block.
* Final, both configurations: see NATIVE_RESULTS.md §2. No test changed status against `sanity_pre_p0` / `core_pre_p0`.
* **D3.1 cost check (BL-03):** simulated time at every 100 k-instruction checkpoint of the OpenSBI and xv6 boots is **identical** to the pre-BL-03 run in the Wishbone configuration (111 checkpoints). No measurable cost; no PMA "side-effect" attribute needed.
* OpenSBI → Linux banner in simulation, both configurations: reached; the WB configuration's timing matches `p3_boot` within 0.001 % (NATIVE_RESULTS.md §4).
* 115 bitstream defines: S5 31/31 on both configurations (simulator build).

## 4. Found on the way

* Core accesses to APB holes never produce DECERR: the PMA (`adrdecs.sv`) has no region there and faults first, so **stores to holes are precise**. DECERR in the capture block is reachable only by other bus masters (covered by the unit bench).
* Adding an APB slot also needs a PMA region in the core (`ERRCAP_*` in `config.vh`); otherwise the core faults the new window as a hole.
