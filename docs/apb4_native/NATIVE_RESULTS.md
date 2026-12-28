# APB4 Native Front Ends: Final Results

Date: 2026-12-04 · Branch `linux_boot_apb` @ `12e7272` (+ docs) · Plan: [APB4_NATIVE_PLAN.md](APB4_NATIVE_PLAN.md) §0.4, [BUG_FIX_PLAN.md](BUG_FIX_PLAN.md) §7.
Companion: [PHASE0_RESULTS.md](PHASE0_RESULTS.md) (error responses and core fixes).

## 1. What was built

UART ×2, GPIO, SPI-flash, SPI2 (with burst), I2C and PLIC are native APB4 completers (`src/soc/apb/periph/`). PREADY = 1, so every access is SETUP + ACCESS = 2 PCLK (the Wishbone path took 3-4). The PTC stays on `apb2wb_classic` (N7). Native is the default; `CX_PERIPH_BUS_WB` puts every peripheral back on the Wishbone path, `CX_<P>_BUS_WB` one of them.

## 2. Regression, both configurations

Runs: `regress_runs/final_{native,wb}_{sanity,core}` (default define `LSU_QL_TRAPSAFE=1`, as the baselines).

| Suite | Baseline (`sanity_pre_p0` / `core_pre_p0`) | Native | `CX_PERIPH_BUS_WB` |
|---|---|---|---|
| perif | 114 + 1 XFAIL / 115 | 127 + 1 XFAIL / 128 | 127 + 1 XFAIL / 128 |
| sbfault | 14/14 | 14/14 | 14/14 |
| jtag (DM APB sweep) | 1/1 | 1/1 | 1/1 |
| bootrom | 1/1 | 1/1 | 1/1 |
| sdboot | 1/1 | 1/1 | 1/1 |
| opensbi (to "Platform Name") | 1/1 | 1/1 | 1/1 |
| xv6 (to shell) | not in baseline (`sanity_post_p0`: pass) | 1/1 | 1/1 |
| act | 310 + 2 XFAIL | 310 + 2 XFAIL | 310 + 2 XFAIL |
| rvtests | 109 + 5 XFAIL | 109 + 5 XFAIL | 109 + 5 XFAIL |
| dv | 13/13 | 13/13 | 13/13 |
| dtest2 | 8 + 61 NOCHECK | 8 + 61 NOCHECK | 8 + 61 NOCHECK |
| trapsafe | 10/10 | 10/10 | 10/10 |
| dhrystone | 1/1 | 1/1 | 1/1 |

Per-test comparison with the baselines (666 tests per configuration): **no test changed status, none disappeared**. The XFAILs are the same waived set (F7 GPIO input interrupts; Sail without PLIC; no Sdtrig, Zacas; misaligned traps). New tests (14): `apb_err_cap apb_err_read_fault apb_err_rules apb_gpio_is_parked apb_gpio_is_parked_plic apb_i2c_ndmreset apb_plic_bits apb_spi_irq_glitch apb_uart_b2b q8_exc_plic_replay q8_exc_replay q8_plic_csr_replay q8_uart_csr_replay`, and `xv6_boot_to_shell` in this suite set.

## 3. Boot timing (simulated time, not wall clock)

Measured at every 100 000-instruction checkpoint up to the milestone, against `sanity_post_p0` (before BL-03 and the native front ends):

| Boot | Checkpoints | `CX_PERIPH_BUS_WB` vs baseline | Native vs baseline |
|---|---|---|---|
| OpenSBI to "Platform Name" (4.6 M instr.) | 47 | identical at every checkpoint | -0.04 % at the end (up to -0.28 % on the way) |
| xv6 to shell (6.3 M instr.) | 64 | identical at every checkpoint | -0.009 % at the end (up to -0.18 %) |

* The WB configuration contains every fix (BL-01..06, BL-03's head-only uncached reads), yet matches the pre-fix timing to the picosecond: **BL-03 costs nothing on these boots** (BUG_FIX_PLAN D3.1 threshold: 1 %).
* Native is never slower; the gain is small because the boots are dominated by DDR and console polling at the baud rate, not by register-access latency.

## 4. OpenSBI → Linux (simulation)

Runs: `regress_runs/final_linux_{native,wb}` (fw_jump OpenSBI + Linux 6.6 initramfs image, the `final_*_sanity` simulators), stopped at `[UART] Linux version`. Both configurations **reach the kernel banner** (OpenSBI → S-mode handoff → kernel start). Baselines: `p3_boot` (before the bug fixes and the native front ends) and `p0_boot`.

| Configuration | Banner | Time at 5.5 M instr. | vs `p3_boot` (56 checkpoints of 100 k) |
|---|---|---|---|
| `p3_boot` (baseline) | yes | 23.821339 ms | - |
| `CX_PERIPH_BUS_WB` | yes | 23.821357 ms | +0.0001 % at the end, never more than ±0.001 % |
| Native | yes | 23.760564 ms | -0.26 % at the end, up to -2.8 % on the way; never slower |

The banner line carries no timestamp, so the comparison uses the checkpoints. In the log the banner appears between 5.5 M and 5.6 M instructions in WB and after 5.6 M in native; that is not a slowdown: native reaches 5.6 M at 24.349 ms against 24.449 ms for WB, and the extra instructions are console polling while the UART drains at the baud rate. Wall clock: 72 min (native) and 75 min (WB).

## 5. Bitstream define set

Verilator builds with the 115 Linux-bitstream defines (`docs/BITSTREAM_DEFINES.md`, minus the three board-only clock/JTAG defines), native and `CX_PERIPH_BUS_WB`: both elaborate with no errors, and scan S5 passes **31/31** on each (`regress_runs/final_bit_{native,wb}`). This is the simulator check of the define set; the Vivado bitstream build (`scripts/build_fix3bit.sh`) is tied to another checkout and was not run here.

## 6. Unit benches

| Bench | Result |
|---|---|
| `tests/unit/apb/run.sh` (bridge + decoder + checker, Verilator) | 40/40 seeds (20 × plain, 20 × PREADY watchdog), -Wall lint of all APB blocks clean |
| `tb_apb_err_cap` (BL-01) | pass; a first-error-capture mutant fails 3 checks |
| A/B equivalence `run_ab.sh` (Wishbone vs native, per transaction) | GPIO, I2C, PLIC, SPI-flash, SPI2 burst, UART: 10 seeds each, 0 mismatches; every mutant detected (719 to 5866 mismatches) |
| `tests/unit/periph_vip/run.sh` (incl. `irq_pulse_mon`) | all pass |
| VCS seeds | **not run**: licence server refused (`Failed to obtain license`), the known blocker |

## 7. Open items

* Vivado bitstream with the native default, then the FPGA gates (APB4_NATIVE_PLAN.md U-8, Linux on the board).
* CSP PDD: a memory-map entry for the APB error-capture block (IPS-007 note).
* BL-01 option C (interrupt) when a Linux driver or OpenSBI hook is planned.
* VCS seeds once a licence is available.
