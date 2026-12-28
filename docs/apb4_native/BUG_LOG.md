# APB4 Native Conversion: Bug Log

Rules ([APB4_NATIVE_PLAN.md](APB4_NATIVE_PLAN.md) §0): during implementation, bugs are logged here, not fixed (blockers excepted). After step I6 they are fixed one by one, most severe first, each with a test that fails before and passes after.

Severity:
- **blocker**: wrong data, hang, lost access
- **major**: a protocol or rule violation without data loss
- **minor**: lint, docs, test-only
- **decision**: needs a human decision before any fix

## Open

| ID | Found in | Severity | Symptom | Test / evidence | Suspicion / note | Status |
|---|---|---|---|---|---|---|
| BL-01 | Phase 0 (F12) | decision | see "Fixed" | | | **fixed 2026-12-04** (option B1: error-capture registers; no trap by design) |
| BL-02 | Analysis (B4) | decision | see "Fixed" | | | **fixed 2026-12-04** (option A) |
| BL-03 | Phase 0 (Q8) | major | see "Fixed" | | | **fixed 2026-12-04** (reproduced first; worse than estimated) |
| BL-04 | I3 (PLIC lint) | minor | see "Fixed" | | | **fixed 2026-12-04** (lint only, no behaviour change) |
| BL-05 | I1 scan (F12 path) | major | see "Fixed" | | | **fixed 2026-12-04** (assertion bug, RTL correct) |
| BL-06 | I4 A/B (SPI) | minor | see "Fixed" | | | **fixed 2026-12-04** |

## Test-infrastructure bugs (fixed during implementation)

| ID | Bug | Effect | Fix |
|---|---|---|---|
| TB-01 | The A/B benches' APB master drove PENABLE with a nonblocking assignment right after `@(posedge clk)` and sampled PREADY just after the edge. Against a registered ACK (Wishbone path) the transfer ended one cycle early, so the completing cycle never happened on side A | GPIO and I2C A/B passed only because their Wishbone cores write in both cycles / on `we & ack` with PWRITE still high. SPI (push on ACK) exposed it | Drive `#1` after the edge, sample PREADY/PRDATA at the negedge, end at the next edge (all four benches). GPIO, I2C and PLIC A/B re-run after the fix: 0 mismatches |
| TB-02 | `scripts/scan.sh` S1 listed `plic_pkg` after the files that import it; S6 lacked `--timing` | Lint and alt-config steps failed for script reasons | Order fixed; `--timing` added |

## Fixed (with test)

| ID | Fix | Tests (failed before, pass after) |
|---|---|---|
| F10 | GPIO IS clear qualified with a write (`gpio_top.sv`) | `apb_gpio_is_parked`, `apb_gpio_is_parked_plic` |
| F11 | Interrupt replay of uncached reads (`data_path.sv` `UC_RD_INT_GUARD`) | `q8_uart_csr_replay`, `q8_plic_csr_replay` (also with the 115 bitstream defines) |
| F12 | Uncached read bus errors raised as load access faults (`data_path.sv`) | `apb_err_read_fault`, `apb_err_rules` |
| BL-03 | A younger uncached read could launch while an OLDER instruction had already excepted in MEM but was not yet the ROB head (exceptions are recorded in MEM, taken at commit, and `exception_mem` does not stop younger instructions). The read's side effect happened for a load that never executes architecturally. Not limited to "late faults": any ordinary exception behind a slow older instruction (e.g. `divu`) reaches it. Fix `UC_RD_HEAD_ONLY` (`data_path.sv`): an uncached read launches only when its load is the ROB head (`rob_id_mem == rob_head`); `+define+NO_UC_RD_HEAD_ONLY` restores the old behaviour | `q8_exc_replay` (misaligned load / illegal instruction / PSLVERR fault: 8/8 UART bytes lost per case before, 0 after; control 0/0), `q8_exc_plic_replay` (illegal instruction before a PLIC claim: 1/8 claims lost before, 0/8 after) |
| BL-05 | ROB assertion `fml_completion_never_dropped` fired on loads that take the F12 access fault. Diagnosis (context printed by the assertion): the faulting load is the ROB head and its LSU completion arrives in the very cycle of its own `trap_flush`; the trap-flush arm resets the whole ROB and skips all completions **by design**. The RTL is correct; the assertion lacked the exemption. Fix: `fml_lsu_ok` excludes `trap_flush` cycles (`rob.sv`); the assertion now prints its context when it fails | `apb_err_rules` (17 hits -> 0), `apb_err_read_fault` (2 hits -> 0). Assertion still live: a mutant ROB that drops every 64th LSU completion makes it fire on `apb_reg_sweep` |
| BL-04 | PLIC read-back padding was one bit too wide (`{(32-N){0}}` + the `[N:0]` vector = 33 bits, truncated) and the claim match compared a 3-bit ID with an `int`. Truncation dropped a zero pad bit, so bit *k* already read as source *k*: lint only. Fix (`plic_core.sv`): pad `31-N` bits; `SOURCE_ID_WIDTH'(i)` cast. `verilator --lint-only -Wall` of `plic_core`: no WIDTH warnings (other pre-existing style warnings unchanged) | lint (WIDTHTRUNC/WIDTHEXPAND before, none after). Behaviour guard `apb_plic_bits` (enable read-back 0xFE, only bit 6 pending for a UART1 RX interrupt, claim 6) passes before and after; PLIC A/B bench 0 mismatches; scan S5 28/28 |
| BL-06 | `simple_spi` (upstream, both front ends) computed `irq <= spif & spie`. An SPCR write that set SPIE while clearing SPE, with SPIF set, raised `inta_o` for one clock (SPIF clears one clock after SPE drops); the PLIC gateway latched it, so the SPI showed pending with SPSR clear. Fix (`spi_core.sv`, option A): `irq <= spif & spie & spe`. D6.1: new TB monitor `irq_pulse_mon` (bound in `tb_mig_top`, unit-checked in `tests/unit/periph_vip`) reports any PLIC input high for fewer than 2 clocks | `apb_spi_irq_glitch` (SPI-flash and SPI2; gp = 3, glitch latched, before; pass after). SPI A/B bench (both modes, mutants) 0 mismatches; scan S5 29/29; monitor (D6.1 survey): 0 short pulses over S5 and the perif + sbfault suites (140 runs; real interrupt edges seen on GPIO, UART1/2, I2C and PLIC paths), so no BL-07 |
| BL-02 | The I2C ignored the debug-module reset: `wb_rst_i` / `rst` tied to 0 in both front ends, so DMCONTROL.ndmreset left PRER, CTR and the command state running. Fix (option A, `soc_top.sv`): synchronous reset from `wb_rst = ~reset_n | dbg_ndmreset`, as every other peripheral; `arst_i` stays on `reset_n`. Bus recovery after any reset documented (`PERIPHERAL_AS_BUILT.md` I2C, IPS-005) | `apb_i2c_ndmreset` (`+ndm_pulse_i2c`: TB pulses ndmreset after PRER = 0x1234 and checks PRER): 0x1234 before, 0xFFFF after, on both bus configurations; scan S5 |
| BL-01 | An uncached store that got PSLVERR was blocked but invisible to software (posted after commit, so no precise trap). Fix (option B1): `apb_err_cap.sv`, APB slot 8 at `0x2000_0700`, captures the first erroring APB transfer (VALID/OVERFLOW W1C, ADDR, INFO = write, class C1/C2/DECERR/C4/DEV/C7, PPROT, PSTRB, slot). `apb_slot_port` exports its rule class (`cls_o`). The core needed a PMA region for the new window (`adrdecs.sv` `errcapdec`, `ERRCAP_*` in `config.vh` / `cvw.sv`), otherwise the core faulted it as a hole. Found on the way: holes never produce DECERR from the core, the PMA faults them first, so stores to holes **are** precise | `apb_err_cap` (gp = 0xBAD before: the window was a hole; pass after): C2 store, C4 overflow, W1C, hole store (precise fault, nothing captured), C1 load fault captured as a read, own-slot C2/C1. Unit bench `tb_apb_err_cap` (DECERR, DEV, all classes; a first-error-capture mutant fails 3 checks). Scan S1-S6 |

## Documented behaviour (not bugs; kept by decision)

| ID | Item | Where |
|---|---|---|
| B2 | SPI: reading SPDR with the RX FIFO empty corrupts it; writing it with the TX FIFO full overwrites an entry (upstream) | `PERIPHERAL_AS_BUILT.md` SPI |
| B3 | SPI2 burst fails at divider /1024 or slower | `PERIPHERAL_AS_BUILT.md` SPI |
| F7 | GPIO interrupts only on OE = 1 pins (`sb_gpio_irq_spec` XFAIL) | `PERIPHERAL_AS_BUILT.md` GPIO |
