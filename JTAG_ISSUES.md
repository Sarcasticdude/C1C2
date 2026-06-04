# JTAG Verification — Issues Log

Issues found while bringing up the directed JTAG TAP-driver testbench
(`src/tb/jtag_tb.sv`, run via `make -f verilator.mk jtag`). Each is logged with
symptom → root cause → fix, and resolved one by one.

Status legend: ✅ fixed · ⚠️ observation/risk (no fix needed) · ❌ open

---

## #1 — Verilator metacomment false-trigger (build) ✅

**Symptom:** Verilation failed immediately:
```
%Error: tb/jtag_tb.sv:18:1: Unknown verilator comment:
        '/*verilator (--timing --binary).*/'
```

**Root cause:** A `//` header comment line *began* with the word `Verilator`.
Verilator treats a comment whose first token is `verilator` (case-insensitive)
as a metacomment directive and tried to parse `(--timing --binary)` as one.

**Fix:** Reworded the comment so no comment line starts with "Verilator".
(Class of gotcha worth remembering for any TB comments.)

---

## #2 — TDO sampled one bit early (testbench) ✅

**Symptom:** Every value shifted out of the TAP was the expected value shifted
left by exactly one bit:
`IDCODE 0x10e31913 → 0x21c63226`, `0xdeadbeef → 0xbd5b7dde`,
`DMSTATUS version 2 → 4`, `datacount 1 → 2`, etc. All 13 read-based checks
failed identically; all write-based checks (probed via `core_halted`,
`ndmreset`) passed — proving the defect was read-side only.

**Root cause:** `dtm.sv` launches `tdo_o` on the **falling edge** of `tck`
(`always_ff @(negedge tck_i ...)`). The bit-bang task set `tck=0` (scheduling
the falling-edge NBA) and then the *next* task call read `tdo` in the active
region of the **same** timestep — before the NBA committed — so it captured the
pre-edge bit. Classic delta-cycle read-after-NBA race.

**Fix:** In `jtag_clk`, insert a 1 ns settle after driving `tms/tdi` and before
sampling `tdo`, so the prior falling-edge update has committed:
```systemverilog
#1 tdo_v = tdo;            // settle past the falling-edge NBA
#(TCK_HALF-1) tck = 1'b1;  // rising edge
#(TCK_HALF)   tck = 1'b0;  // falling edge
```
TCK period unchanged. Result: all DTM/DMI reads correct.

---

## #3 — Abstract-memory `am_done` modeled as multi-cycle (testbench) ✅

**Symptom:** All abstract **memory** reads returned `0x0` even though the TB
memory model clearly presented the correct data on `am_di`
(`MEMRD ... di=0xcafef00d`). Register access (which uses the same `data0`
read-back path) worked, so `dmi_read(DATA0)` itself was fine.

**Root cause:** The DM holds `am_en_o` high for **two** clock cycles while in
its `DECODE` state (it waits one cycle for `am_done_i`). The first memory model
drove `am_done` from a registered copy of `am_en`, so `am_done` was high for two
cycles (`DECODE` *and* the following `POST`). `dm.sv`'s `data0` capture
(`else if (am_done_i) data0 <= am_di_i`) has **no state guard**, so on the
second `am_done` cycle — when the FSM is in `POST` and drives `am_ad = 0` —
`data0` was re-captured from `mem[0] = 0`, clobbering the correct value latched
the cycle before.

**Fix:** Model `am_done` as a **single-cycle** ack one-shot, exactly like the
real `wb_s2m_io_ack` pulse that `soc_top.sv` feeds into `dbg_am_done`:
```systemverilog
// assert am_done for exactly 1 cycle per access; re-arm when am_en drops
if ((am_en==TRUE) && core_halted && !am_inflight) begin
  am_inflight <= 1; am_done_q <= 1;
  if (am_wr==TRUE) mem_model[mem_idx] <= am_do;
end else if (!(am_en==TRUE) || !core_halted) am_inflight <= 0;
```
Result: memory word write/read and the 8-word image-load both pass.

---

## #4 — `dm.sv` `data0` capture has no state/`write` guard (RTL observation) ⚠️

Not a bug for the current SoC wiring, but a fragility worth recording.

`dm.sv` `data0_reg`:
```systemverilog
else if (ar_done_i) data0 <= ar_di_i;   // unconditional on ar_done
else if (am_done_i) data0 <= am_di_i;   // unconditional on am_done
```
- `data0` is overwritten on `ar_done`/`am_done` **regardless of whether the
  command was a write** (it captures the responder's read data even for writes).
- The abstract-register FSM path (`DECODE → POST` in one cycle) **assumes**
  register access completes in a single cycle (the RTL comment says so). It does
  **not** actually wait on `ar_done_i` for the state transition — only `data0`
  capture keys off `ar_done_i`.
- The memory path **does** wait on `am_done_i`, and (per Issue #3) requires
  `am_done_i` to be a single-cycle pulse. If a future memory/WB slave ever holds
  its ack for >1 cycle, or if `am_ad` is not held stable through the access,
  `data0` would capture wrong data. The current WB IO path gives a 1-cycle ack,
  so this works today.

**Recommendation (optional hardening, not required):** gate the `data0` capture
with the FSM state (e.g. only capture in `DECODE`/on the `DECODE→POST` edge) and
ignore captures on a `write` transfer. Low priority — current behavior is
correct under the existing `soc_top` wiring.

---

## #5 — JTAG unwired at the simulation top level (integration) ✅

**Symptom (user-reported):** JTAG "worked in the previous SoC" but not now;
"JTAG support is available, only the difference is that it is unwired."

**Root cause:** The RTL JTAG chain is in fact fully wired all the way up —
`soc_top_synth_wrapper.sv` (pins) → `soc_top.sv` → `debug_top` → `dtm`/`dm` →
`rv64imac` core (verified: synth wrapper lines 164-167, soc_top lines 36-39 /
1696-1731, core via `.*`). The **only** break is the **simulation top**
`tb/tb_mig_top.sv`, which hard-drives the JTAG pads to `0`
(`I_TCK_PAD/I_TMS_PAD/I_TDI_PAD = 1'b0`) with no driver. The previous SoC's
`tb_top.sv` instantiated `SimJTAG`; the current `tb_mig_top.sv` never did.

**Fix:** Added a directed JTAG TAP driver to `tb_mig_top.sv`, fully gated under
`+define+JTAG_TEST` (default regression build is byte-identical — verified by a
clean rebuild of 209 modules with no `JTAG_TEST`). It bit-bangs the real
`tck/tms/tdi`/`tdo` pads, synchronized to `ui_clk` so the `tck << core_clk`
ratio the DMI synchronizer needs always holds. New target `make -f verilator.mk
jtag_soc`. Result: **14/14 SoC-level checks PASS**, including halting and
resuming the **real rv64imac core**.

---

## #6 — `sim_control` `$finish` ended the run before the JTAG sequence ✅

**Symptom:** Under `JTAG_TEST`, the first 8 DTM/DMI checks passed, then the sim
ended at `tb_mig_top.sv:1361` (the boot/test-end `$finish`) before halt/resume
ran.

**Root cause:** With no boot image the core runs garbage, and the existing
`sim_control` test-end path reached its register-dump `$finish` early — racing
the JTAG driver.

**Fix:** Gated that single `$finish` under `\`ifndef JTAG_TEST` so the JTAG
driver owns end-of-sim when `JTAG_TEST` is defined. No effect on the default
build.

---

## Summary

- **4 testbench/integration defects** found and fixed (#1–#3 unit-level, #5–#6
  SoC-level wiring). The TAP/DTM/DM RTL behaved correctly throughout — **no RTL
  change** was required to reach 23/23 (unit) and 14/14 (SoC) PASS.
- **1 RTL observation** (#4): `data0` capture is unguarded; harmless under the
  current single-cycle WB ack but fragile. Logged, not changed.
- **Key finding:** JTAG was never broken in RTL — it was simply unwired in the
  simulation top (`tb_mig_top.sv`). Now wired (gated) and verified end-to-end.
