# JTAG / RISC-V Debug — Verification Coverage Report

Two complementary testbenches:

| Test | TB | Run | DUT scope | Status |
|---|---|---|---|---|
| **Unit** (debug stack) | `src/tb/jtag_tb.sv` | `make -f verilator.mk jtag` | `debug_top` + `core_dbg_fsm` + TB responders | **23/23 PASS** |
| **SoC-level** (integration) | `src/tb/tb_mig_top.sv` (`+define+JTAG_TEST`) | `make -f verilator.mk jtag_soc` | **real `soc_top`** (core, caches, peripherals, BEHAVIORAL_DDR) | **14/14 PASS** |

The unit test gives broad debug-feature coverage fast; the SoC-level test proves
the **top-level wiring works end-to-end** — the directed driver bit-bangs the
real `soc_top` JTAG pads and **halts/resumes the real rv64imac core**. See the
"SoC-level integration test" section below.

(Verilator 5.028; unit ~0.04 s sim / ~12 s build, SoC ~0.2 s sim / ~25 s build.)

## What this test is

A self-contained, directed **JTAG TAP-driver** testbench. It bit-bangs
`tck/tms/tdi` through the JTAG TAP exactly as OpenOCD's `remote_bitbang` driver
would, and checks `tdo` — **no OpenOCD, no DPI, no GDB, no sockets**. Fully
automated PASS/FAIL, runs fast under Verilator.

## DUT under test

The real debug stack, compiled from the production RTL:

```
dtm.sv  (TAP FSM + IDCODE/DTMCS/DMI scan regs)
  └─ dmi_to_dm_sync   (tck→clk DMI pulse synchronizer, in debug_top.sv)
       └─ dm.sv       (DM registers + abstract-command FSM)
            ├─ ar_*   abstract register port  → real core_dbg_fsm.sv (dcsr/dpc)
            │                                  + TB regfile model (GPR/CSR)
            └─ am_*   abstract memory port     → TB memory model
```

`core_dbg_fsm.sv` is the **real** core-side halt/resume FSM. The
register-file and memory **responders are TB models**, wired the way
`soc_top.sv` connects them (notably `am_done` gated on `core_halted`, with a
single-cycle WB-style ack). This isolates the debug interface from the full
core/MIG so the test stays fast and deterministic.

---

## Coverage matrix

### Layer 1 — TAP / DTM  ✅ covered

| Capability | Status | Check(s) |
|---|---|---|
| TAP FSM full traversal (Reset→RTI→Select/Capture/Shift/Exit1/Update, IR & DR) | ✅ | exercised by every `ir_scan`/`dr_scan` |
| Async TAP reset via `trstn` + 5×TMS Test-Logic-Reset | ✅ | `tap_reset()` |
| IR scan, IR length = 5 | ✅ | all IR scans |
| IDCODE read (reset default) | ✅ | `IDCODE (reset default) = 0x10e31913` |
| IDCODE read (explicit IR) | ✅ | `IDCODE (explicit IR)` |
| DTMCS read — version field | ✅ | `DTMCS version = 1` |
| DTMCS read — abits field | ✅ | `DTMCS abits = 7` |
| BYPASS register (1-bit, captures 0) | ✅ | `BYPASS shifts` |
| DMI scan register (41-bit: addr/data/op), LSB-first | ✅ | all `dmi_*` ops |
| tck→clk DMI pulse synchronizer (`dmi_to_dm_sync`) | ✅ | implicit in every DMI op |

### Layer 2 — Debug Module core  ✅ covered

| Capability | Status | Check(s) |
|---|---|---|
| DMI write→read round-trip | ✅ | `DMI r/w DMCONTROL.dmactive` |
| `dmcontrol.dmactive` | ✅ | same |
| `dmstatus.version` (=2) | ✅ | `DMSTATUS version=2` |
| `dmstatus.authenticated` | ✅ | `DMSTATUS authenticated` |
| `dmstatus.allrunning/anyrunning` | ✅ | pre-halt + post-resume |
| `dmstatus.allhalted/anyhalted` | ✅ | `DMSTATUS allhalted/anyhalted` |
| Halt request (`haltreq`) + poll-to-halted | ✅ | `dm_halt()` + `core_halted` probe |
| Resume request (`resumereq`) + resumeack + poll-to-running | ✅ | `dm_resume()` + `core_running` probe |
| `ndmreset` assert / deassert | ✅ | `ndmreset asserted` / `cleared` |
| Real core halt/resume FSM (`core_dbg_fsm`) | ✅ | drives the probes above |

### Layer 3 — Abstract command: register access  ✅ covered

| Capability | Status | Check(s) |
|---|---|---|
| Abstract command type 0 (access register) | ✅ | GPR/CSR tests |
| GPR write then read-back (x5, x10) | ✅ | `GPR x5`, `GPR x10` |
| CSR write then read-back (dpc 0x7b1, via real `core_dbg_fsm`) | ✅ | `CSR dpc` |
| `data0` as transfer register | ✅ | all of the above |
| `abstractcs.cmderr` clean after success | ✅ | `ABSTRACTCS cmderr==0` |
| `abstractcs.datacount` (=1) | ✅ | `ABSTRACTCS datacount==1` |

### Layer 4 — Abstract command: memory access / image load  ✅ covered

| Capability | Status | Check(s) |
|---|---|---|
| Abstract command type 2 (access memory) | ✅ | memory tests |
| Single word memory write + read-back | ✅ | `MEM word write/readback` |
| Multi-word **image load** + read-back verify (8 words) | ✅ | `8-word image load + verify` |
| `am_done` single-cycle ack handshake (DECODE wait) | ✅ | implicit (see Issue #3) |
| `data1` as address register, `data0` as memory data | ✅ | implicit |
| Memory access gated on `core_halted` | ✅ | TB model mirrors `soc_top` |
| Word size (`aamsize=2`) | ✅ | all memory ops |

---

## Remaining / NOT covered

These are real JTAG/debug features that this directed unit test does **not yet**
exercise. Grouped by reason.

### Implemented in RTL but untested (good next targets)
- ⬜ **Abstract autoexec** (`abstractauto`) — `dm.sv` has `autoexeccmd` logic;
  re-firing a command on `data0`/`data1` access is untested.
- ⬜ **Post-increment** (`aampostincrement` / `aarpostincrement`) — `dm.sv`
  increments `data1`/`command[15:0]`; image-load here uses explicit per-word
  addressing instead, so the post-inc burst path is untested.
- ⬜ **Sub-word memory sizes** (byte `aamsize=0`, half `=1`) — only word tested.
  Note `dm.sv` post-increment only supports half/word.
- ⬜ **`abstractcs.cmderr` injection + write-1-to-clear** — only the clean path
  is tested; no unsupported-command / busy-error stimulus.
- ⬜ **`dcsr.ebreakm` → ebreak-triggered halt** — `core_dbg_fsm` supports it
  (`ebreak_inst_mem`), tied off here.
- ⬜ **Single-step** (`dcsr.step`) — `core_dbg_fsm` supports it, untested.
- ⬜ **havereset / ackhavereset** handshake (`dmcontrol[28]`, `dmstatus[19:16]`).
- ⬜ **DTMCS dmireset / dmihardreset** and DMI sticky-error (`op==3` busy) flow.
- ⬜ Other DM registers: `hartinfo`, `haltsum*`, `hawindow*`, `nextdm`,
  `confstrptr*`.

### Not implemented in this DM (architectural gaps, not test gaps)
- ⬜ **Program Buffer** (`progbuf0..15`, `postexec`) — `dm.sv` does not implement
  a program buffer; only abstract reg/mem access exists.
- ⬜ **System Bus Access** (`sbcs`/`sbaddress`/`sbdata`) — not implemented.
- ⬜ **Multi-hart** (`hartsel`, `hawindow`) — single-hart only.

### Out of scope for this fast unit test (covered by other flows)
- ⬜ **End-to-end OpenOCD + GDB flow** (`remote_bitbang.cfg`, SimJTAG DPI) — the
  realistic debugger-driven path used on FPGA. Requires OpenOCD (not installed
  on this host) + the VCS `+define+JTAG` build, or wiring SimJTAG into the
  Verilator top. This TB emulates what OpenOCD would shift, but does not run the
  actual OpenOCD process.
- ⬜ **Full-`soc_top` JTAG integration** — here `ar_*`/`am_*` hit TB responder
  models, not the real register file / WB-MIG memory. A whole-SoC JTAG sim
  (real core halted, real RAM) would validate the integration but is far slower.
- ⬜ **`USE_FPGA_JTAG` / `bscan_tap` path** — the FPGA BSCAN primitive path in
  `debug_top.sv` is not compiled here (RTL `dtm` path only).

---

---

## SoC-level integration test (real `soc_top`)  ✅ 14/14 PASS

Driven by `tb/tb_mig_top.sv` under `+define+JTAG_TEST` — the directed TAP driver
bit-bangs the **real** `soc_top` JTAG pads (`tck/tms/tdi/tdo`), exercising the
full path `soc_top → debug_top → dtm/dm → rv64imac core`. Bit-bang is
synchronized to `ui_clk` so the `tck << core_clk` ratio always holds.

| Capability | Status | Check |
|---|---|---|
| IDCODE through real `soc_top` (reset default + explicit IR) | ✅ | `IDCODE …` |
| DTMCS version / abits | ✅ | `DTMCS version/abits` |
| DMI read/write to DMCONTROL | ✅ | `DMI r/w DMCONTROL.dmactive` |
| DMSTATUS version / authenticated / allrunning | ✅ | `DMSTATUS …` |
| **Halt the real rv64imac core** (haltreq → `core_halted`) | ✅ | `DMSTATUS allhalted (real core)` + `core_halted (DUT probe)` |
| **Resume the real core** (resumereq → running) | ✅ | `DMSTATUS allrunning (post-resume)` + `core_running (DUT probe)` |
| `ndmreset` assert / clear (probed at `DUT.dbg_ndmreset`) | ✅ | `ndmreset asserted/cleared` |

This is the test that resolves the reported "JTAG unwired at top level" issue
(see `JTAG_ISSUES.md` #5/#6). It confirms the RTL JTAG chain — which was always
present and correctly wired through `soc_top_synth_wrapper`/`soc_top` for the
FPGA flow — now also works in simulation.

**Not yet exercised at SoC level** (covered at unit level instead): abstract
register/memory access against the real core's register file / WB-IO memory map.
The unit test validates the abstract-command machinery against `core_dbg_fsm` +
modeled responders; driving real-core GPR/CSR/memory access through `soc_top`
(the "load an image over JTAG" flow) depends on the core's debug register-access
implementation and the WB-IO address map — a good next step (see Remaining list).

---

## How to reproduce

```bash
cd src
# Unit test (debug stack)
make -f verilator.mk jtag           # build + run → 23/23
make -f verilator.mk jtag_build     # build only → obj_dir_jtag/Vjtag_tb

# SoC-level test (real soc_top, gated by +define+JTAG_TEST)
make -f verilator.mk jtag_soc       # build + run → 14/14
```

Expected tails:
```
 JTAG TEST SUMMARY: 23 passed, 0 failed       # unit
 RESULT: ALL TESTS PASSED

 SoC JTAG SUMMARY: 14 passed, 0 failed         # SoC-level
 RESULT: ALL TESTS PASSED
```

The default regression build (no `+define+JTAG_TEST`) is byte-identical — all
JTAG-test code is gated. See `JTAG_ISSUES.md` for the defects found and fixed.
