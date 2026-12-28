# Phase 0: Prepare the Peripherals for Native APB4

Status: **executed 2026-11-26** (results: [PHASE0_RESULTS.md](PHASE0_RESULTS.md)) · Branch `linux_boot_apb`.

> **Deviations from this plan, as executed**
> - **P0-1 (wrappers):** a per-slot `apb_slot_port` (`src/soc/apb/apb_slot_port.sv`) sits between `apb_decoder` and the existing adapter. The `CX_<P>_BUS_WB` `ifdef`s wrap the adapters in `soc_top.sv`. The cores were **not** moved into `<p>_apb_wrap` modules, because the testbench reads them by hierarchical name (`DUT.uart16550_0.regs`, `DUT.spi1.*`, `DUT.plic_inst.core_i`, `DUT.uart1_wb_*`). Same behaviour, no TB churn.
> - **P0-9 (SPI/I2C front-end split):** deferred to N2/N4. `tb_mig_top.sv:543-556` probes `simple_spi` internals by name, so the split belongs with the native front end, checked by one A/B run.
> - **§4.2 PLIC:** **no C4** (partial-write) rule. `plic_top` takes PSTRB as byte selects, so byte writes are supported. The shadow campaign found the JTAG DM sweep using them.
> - **Store errors are not trapped:** uncached stores reach the bus only after commit, so an illegal store is blocked (no state change) but takes no exception. Loads fault precisely (F12).
> - **Bugs found and fixed:** F10 (GPIO IS, B1), F11 (Q8, core), F12 (uncached read bus errors dropped, B6, core).
Parent plan: [APB4_NATIVE_PLAN.md](APB4_NATIVE_PLAN.md). Phase 0 replaces its step N0 and comes before N1-N6.
Analyses: [UART](UART.md) · [GPIO](GPIO.md) · [SPI](SPI.md) · [I2C](I2C.md) · [PTC](PTC.md) · [PLIC](PLIC.md) · [Q8](Q8_SPECULATIVE_MMIO.md).

## 1. Goal

Before any front end is rewritten, get every peripheral to the point where adding a native APB4 front end is a one-file change. Concretely:

1. **Error responses (PSLVERR).** Each peripheral reports illegal accesses with an error response, which reaches software as an access fault.
2. **The other APB4 signals Wishbone lacked.** PPROT is wired end to end. PSTRB rules are made explicit. Read paths are ready for zero wait states.
3. **One wrapper per peripheral with a bus switch.** The APB-to-Wishbone path stays available by `ifdef` permanently, for debugging.
4. **The defects found in the analyses**, including Q8, are fixed or recorded with the defaults decided below.

Phase 0 changes no software-visible behaviour, except where a row in §8 says so and gives the decision.

## 2. Signals: what APB4 offers that our Wishbone path does not use

A correction first: classic Wishbone (B3/B4) *does* define an optional error signal, `ERR_O`, and a retry signal, `RTY_O`. Our cores simply never drive them. `uart_wb`, `simple_spi` and `i2c_master_top` have no `wb_err_o`. `gpio_top` and the PLIC tie it to 0. Only the PTC has one, and it can never fire with our wiring. On top of that, `soc_top.sv` connects every adapter with `.wb_err(1'b0)` (e.g. `soc_top.sv:1136, 1152, 1160, 1401, 1788`). The error path already exists end to end: `apb2wb_classic` maps `wb_err` → `pslverr` → `apb_decoder` → `axi_apb_bridge` SLVERR → core access fault (`apb_hole_fault.S` proves the last part for decoder holes). Only the sources are missing.

| Signal | Spec | Wishbone counterpart | Status today | Phase 0 action |
|---|---|---|---|---|
| **PSLVERR** | APB3+, optional for the completer, recommended | `ERR_O` (optional) | Only `apb_decoder` raises it, for slot holes (`apb_decoder.sv:44-45`). No peripheral does | **Add** per-peripheral error rules (§4). Rollout off → shadow → enforce |
| **PREADY** | APB3+ | `ACK_O` | Driven by the adapters from the WB ACK (1-2 wait states) | Prepare zero-wait read paths (§5.3). The switch to `pready=1` happens in N1-N5 |
| **PSTRB** | APB4 | `SEL_O` | Bridge drives it from WSTRB. Adapters use it for 8-bit lane pick; **PTC overrides it with `FORCE_SEL=1111`**, so a `sb`/`sh` to the PTC writes a whole word with undefined lanes | Make each block's strobe rule explicit and give PSLVERR for unsupported partial writes (§4, class C4) |
| **PPROT[2:0]** | APB4 | none (WB tags TGA/TGC are user-defined) | Bridge forwards AxPROT (`axi_apb_bridge.sv:210, 219`), but **every AXI master ties AxPROT to 0**, i.e. *unprivileged, secure, data* (`soc_top.sv:439, 466, 491`; `axi_intercon.vh:288, 293`) | Make the core drive real AxPROT (§5.2). Add a PPROT input to every wrapper, with an optional check (class C7, off by default) |
| PWAKEUP | **APB5**, optional | none | — | Not in Phase 0. Recorded for CSP low power (§9) |
| PAUSER / PWUSER / PRUSER / PBUSER | APB5, optional | TG* tags | — | Not needed. A candidate later for passing the hart ID to the mailbox |
| Parity (`PADDRCHK` …) | APB5, optional | none | — | Not on FPGA. CSP secure-zone option (§9) |

Two efficiency practices that are not new signals but are recommended for APB4:

| Practice | Today | Phase 0 action |
|---|---|---|
| `PRDATA = 0` and `PSLVERR = 0` when the slave is not selected, so the decoder can use an AND-OR mux | Each adapter drives `prdata` from its core regardless of `psel` | Every wrapper gates `prdata` and `pslverr` with `psel` (§5.1). Switching `apb_decoder` to AND-OR is optional and gated by a lint check |
| Keep `PSEL` high from ACCESS straight into the next SETUP for consecutive beats to the same slave | The bridge already does this for burst beats and the 64-bit window (SPI.md §5.2) | None |

## 3. Architecture after Phase 0

`soc_top.sv` instantiates one wrapper per peripheral with **APB ports only**. Bus choice, error rules and PPROT handling live inside the wrapper.

```
apb_decoder ─psel/penable/pwrite/paddr/pwdata/pstrb/pprot─► <p>_apb_wrap  (new, in-house, src/soc/apb/periph/)
                                                             ├─ apb_err_filter #(<P>_RULES)   always present
                                                             │     legal access → passes PSEL on
                                                             │     illegal → pready=1, pslverr=1 itself; the core never sees it
                                                             ├─ `ifdef CX_<P>_BUS_WB    (Phase 0: the only branch)
                                                             │     apb2wb_classic ─► original WB core   (today's path, unchanged)
                                                             │  `else                   (filled in by N1-N5)
                                                             │     <p>_apb front end ─► same core
                                                             └─ core error input (optional, state-based errors, §4 C5/C6)
```

Bus-selection defines (in `src/soc/apb/periph/periph_cfg.svh`, documented in `docs/BITSTREAM_DEFINES.md`):

| Define | Meaning | Default in Phase 0 | Default after N6 |
|---|---|---|---|
| `CX_PERIPH_BUS_WB` | Build **all** peripherals on the Wishbone path (debug) | defined (no native path exists yet) | undefined |
| `CX_<P>_BUS_WB` (`UART`, `GPIO`, `SPI`, `I2C`, `PLIC`, `PTC`) | One peripheral on Wishbone. Set automatically by `CX_PERIPH_BUS_WB` | from the global | undefined; kept for debug |
| `CX_APB_ERR_MODE` | `0` off, `1` shadow (errors computed and logged, never driven), `2` enforce | `1` until gate P0-G3, then `2` | `2` |
| `CX_APB_PROT_CHECK` | Enable class C7 (PPROT) errors | undefined | undefined on FPGA; CSP decides |

The Wishbone path is **never deleted**. This changes parent plan step N6, which now flips the default and removes nothing. A `CX_<P>_BUS_WB` build must stay in the nightly regression, so it does not rot.

Licence rule: the LGPL files (uart16550, PTC) are not edited. Everything new lives in the in-house wrapper, which instantiates them.

## 4. Error rules (PSLVERR)

### 4.1 Classes

| Class | Error when | Detected in | Default (enforce mode) |
|---|---|---|---|
| C1 | Offset inside the slot but not a defined register (aliases, unused offsets) | `apb_err_filter`, from `paddr` | **on** |
| C2 | Write to a read-only register | filter | **on** |
| C3 | Read of a write-only register (none on this SoC; every write-only register shares an offset with a readable one) | filter | n/a |
| C4 | Partial write (`pstrb` ≠ the register's required strobes) to a register that only supports full-width writes | filter | **on** for PTC |
| C5 | Data-level: FIFO overflow or underflow (UART THR full, SPI SPDR full or empty) | core, state-based | **off**. Linux 8250 reads RBR blindly at startup to clear junk, so a fault there would break boot |
| C6 | Command dropped by core state (I2C CR write while CTR.EN = 0) | core | **off** |
| C7 | PPROT: unprivileged access (`pprot[0]=0`); secure-only blocks: non-secure access (`pprot[1]=1`) | filter | **off** (needs §5.2 first) |

APB rules every error obeys (IHI 0024D §3.4):
- `pslverr` is driven only in the cycle with `psel & penable & pready`, and is 0 otherwise.
- **An errored write does not change any state.** The filter withholds `psel` from the core.
- An errored read returns `prdata = 0`.

### 4.2 Rules per peripheral (offsets from the slot base)

| Block / slot | C1 (undefined offset) | C2 (write to RO) | C4 (partial write) |
|---|---|---|---|
| UART1, UART2 (128 B) | `0x20-0x7F`. CSP UART2: `0x40` (`RS485_CTRL`) is legal | `0x14` LSR, `0x18` MSR | none (8-bit; lowest strobed byte) |
| GPIO (256 B) | `0x18`, `0x1C` (today: read back IO_SEL), `0x20-0xFF` | `0x00` IN | none (byte lanes) |
| SPI-flash (128 B) | `0x14-0x1C`, `0x20-0x7F` | none | none |
| SPI2 (128 B) | `0x14-0x1C` | `0x20-0x7F` (burst window; writes are swallowed today) | none |
| I2C (256 B) | `0x14` (TXR readback), `0x18` (CR readback), `0x1C`, `0x20-0xFF` | none (SR/CR, RXR/TXR share offsets) | none |
| PTC (256 B) | `0x10-0x1C` (read CNTR today), `0x20-0xFF` | none | all registers: `pstrb ≠ 1111` (replaces `FORCE_SEL`) |
| PLIC (16 MB) | `0x0` (priority 0); `0x20-0xFFF`; `0x1004-0x1FFF`; `0x2004-0x207F`; `0x2084-0x1F_FFFF`; contexts ≥ 2 (`0x20_2000` and up); `0x20_0008-0x20_0FFF`; `0x20_1008-…` | `0x1000` pending | none (byte lanes supported; see deviations) |

Every C1/C2 entry changes a response from "OK, ignored" to "access fault". **That is software-visible.** It is therefore enabled only after the shadow-mode gate (P0-G3) proves that no software touches these offsets: boot ROM, stage 0/1, OpenSBI, Linux, xv6 and the directed tests. Any hit is either a software bug to fix or a rule to drop, recorded in §8.

The rules live in one table per block (`<p>_err_rules.svh`: offset, mask, R/W allowed, required strobes, class). The same table generates:
- the filter;
- the TB shadow monitor;
- the register-map section of each IPS.

## 5. Other preparation work

### 5.1 Wrapper hygiene (all blocks)

- `prdata`, `pready` and `pslverr` are gated by `psel` (AND-OR ready).
- **Every state change is qualified by `psel & penable`**, never by `paddr` alone. B1 below is the counter-example.
- Reset: `wb_rst` (`~reset_n | dbg_ndmreset`) for all blocks. The I2C exception stays for now (§8, B4).
- An SVA bind per wrapper checks: at most one side-effect strobe per transfer, and `pslverr` only with `pready`. This is `apb_checker.sv` made bindable per slot.

### 5.2 PPROT end to end

- Core: drive `lsu_ar/awprot = {1'b0 /*data*/, 1'b0 /*secure*/, priv_ge_S}`, `ifu_arprot = {1'b1 /*instr*/, 1'b0, priv_ge_S}`, and the debug SB master `3'b001` (privileged). Today all are `3'b0`.
- Bridge: already forwards PPROT.
- Wrappers: take `pprot` and pass it to the filter (C7, off).
- Test: a `/dev/mem`-style U-mode access in a directed test sees `pprot[0]=0`; M/S-mode accesses see 1.

### 5.3 Zero-wait-ready read paths (no behaviour change)

| Block | Today | Prep |
|---|---|---|
| UART | `uart_regs` read mux is combinational; `uart_wb` registers it | Nothing in the core. The native front end uses the combinational mux |
| GPIO, PTC, PLIC | Combinational | Nothing |
| SPI, I2C | Read mux registered from the address every clock | Show by test that the mux output is valid in ACCESS when loaded from `paddr` in SETUP. Factor the front end out of `simple_spi.sv` into `simple_spi_core` + WB front end, with no logic change (SPI.md §7); I2C likewise as a copied file (BSD-style licence) |

### 5.4 Defects found in the analyses (defaults applied)

| # | Defect | Default decision | Phase 0 work |
|---|---|---|---|
| B1 | GPIO IS clear decoded from the address only (`gpio_top.sv:133`): edges lost after any APB access at offset `0x14`, e.g. UART LSR polling | **Fix** as F10 | Test `sb_gpio_is_parked` first (fails today), then gate with `gpio_write` |
| B2 | SPI empty-pop corrupts the RX FIFO; full-push overwrites | **Keep, document** (`PERIPHERAL_AS_BUILT.md`) | Error class C5 is available but off |
| B3 | SPI2 burst watchdog covers the whole burst: fails at divider ≥ /1024 | **Document** the /512 limit | — |
| B4 | I2C `wb_rst_i` tied to 0: not reset by `ndmreset` | **Leave as is**, open item | — |
| B5 | PLIC claim is single-shot only because `pready=1` in the first ACCESS cycle | Handled in N3 | SVA in the wrapper now |
| Q8 | **An interrupt replays an uncached load whose read already reached the bus** ([Q8_SPECULATIVE_MMIO.md](Q8_SPECULATIVE_MMIO.md)). Lost PLIC claims, UART bytes, SPI bytes | **Reproduced and fixed (F11)** | P0-2 |
| B6 | Uncached read bus errors (SLVERR/DECERR) captured in `uc_error_q` and dropped | **Fixed (F12)** for loads; stores cannot be precise | found in P0-7 |

## 6. Steps

| Step | Work | Effort | Done when |
|---|---|---|---|
| P0-1 | Wrapper skeletons `<p>_apb_wrap.sv` for UART×2, GPIO, SPI×2, I2C, PTC, PLIC, containing only the `CX_<P>_BUS_WB` branch (today's adapter + core). Move the adapter instances out of `soc_top.sv`. Update TB hierarchical paths in one place (`tb_paths.svh`: UART1 console decoder `uart1_wb_*`, `uart16550_0.regs.*` pokes) | 1 d | Full perif suite and `tests/unit/apb/run.sh` identical before and after; Linux boot transcript identical |
| P0-2 | Q8: write Q8-T1…T4. Report to the core owner. Core fix behind `CORE_MMIO_NONSPEC` (non-idempotent loads only at the ROB head, no replay); separate review | 1 d tests + core work (owner) | T1-T3 fail without the fix and pass with it; full regression and Linux boot pass with it |
| P0-3 | B1 fix (F10) with its test | ½ d | `sb_gpio_is_parked` passes; `sb_gpio_irq_spec` re-evaluated |
| P0-4 | `apb_err_filter.sv` + rule tables + TB shadow monitor `apb_err_mon.sv` that prints `[APB_ERR_SHADOW] slot off rw class pc` | 1 d | Lint `-Wall` clean; a unit TB hits every rule row |
| P0-5 | Connect the filters in every wrapper with `CX_APB_ERR_MODE=1` | ½ d | No behaviour change; shadow log produced |
| P0-6 | **Shadow-mode campaign.** Run the full perif suite, `sdboot`, boot ROM + stage 0/1, OpenSBI + Linux to the shell (with a short `/dev/ttyS*`, GPIO and I2C session), xv6. Collect every shadow hit | 1-2 d (SD boot is multi-hour) | Every hit is resolved as a software fix or a dropped rule (§8) |
| P0-7 | Enforce (`CX_APB_ERR_MODE=2`). New test `apb_err_rules.S`: every rule row gives a load or store access fault with the right `mtval`; every legal row does not | ½ d | Full regression and Linux boot pass in enforce mode |
| P0-8 | PPROT end to end (§5.2), C7 kept off | ½ d core + ½ d test | Directed test sees the right PPROT per mode |
| P0-9 | SPI and I2C front-end factoring (§5.3), no logic change | 1 d | A/B unit TB: old file vs factored, 0 mismatches |
| P0-10 | A/B infrastructure for N1-N5: `tb_periph_ab.sv` template, `Makefile` A/B mode (`CX_<P>_BUS_WB` on/off) | 1 d | Runs (both sides WB in Phase 0, so trivially equal) |
| P0-11 | Docs: `PERIPHERAL_AS_BUILT.md` (F10, B2, B3, error behaviour); IPS-003/004/005/007/023 error sections; `BITSTREAM_DEFINES.md`; cx-docs IPS copies | ½ d | Reviewed |

Order: P0-1 → P0-3 → P0-4/5 → P0-6 → P0-7. P0-2 (core owner), P0-8, P0-9 and P0-10 run in parallel once P0-1 is in.

## 7. Gates

| Gate | Condition |
|---|---|
| P0-G1 | After P0-1: zero behaviour change. Perif suite, unit tests and Linux transcript are identical |
| P0-G2 | After P0-2: Q8 reproduced, fix reviewed and merged, or explicitly deferred by the core owner with the risk recorded |
| P0-G3 | After P0-6: the shadow log is empty for all shipped software, or each remaining hit has a §8 decision |
| P0-G4 | After P0-7: enforce mode passes everything; the `CX_PERIPH_BUS_WB` build is in the nightly list |

Phase 0 is done at P0-G4. N1 (GPIO native) can then start.

## 8. Decisions (defaults applied 2026-11-26)

| # | Question | Decision |
|---|---|---|
| Q1 | B1 GPIO IS fix | Fix as F10 (P0-3) |
| Q2 | B2 SPI empty-pop / full-push | Keep and document. C5 available, off |
| Q3 | B3 burst watchdog | Document the /512 limit |
| Q4 | B4 I2C reset | Leave as is, open item |
| Q5 | PSLVERR on holes | **Changed by request:** add PSLVERR (C1, C2, C4), rolled out off → shadow → enforce |
| Q6 | PTC conversion | Skip native conversion. It still gets the wrapper and error filter (C4 replaces `FORCE_SEL`) |
| Q7 | UART TB probes | Keep the signals, reached through `tb_paths.svh` |
| Q8 | Speculative or replayed MMIO loads | **Yes, for loads** (stores are safe). Core fix needed, P0-2 |
| Q9 | Readbacks that become C1 errors (GPIO `0x18/0x1C`, I2C `0x14/0x18`, PTC `0x10-0x1C`) | Error in enforce mode, unless P0-6 finds a user |

## 9. Deferred to CSP (not Phase 0)

- **PWAKEUP (APB5):** lets the APB subsystem gate PCLK to idle completers. The UART, I2C and GPIO cores must keep running for RX and edge detection, so only the bus-interface clocks could be gated. Evaluate with the CSP power plan.
- **PPROT checking (C7)** for secure-zone completers: mailbox, OTP, key manager. Non-secure accesses get PSLVERR.
- **APB5 parity** on the secure-zone APB only.
