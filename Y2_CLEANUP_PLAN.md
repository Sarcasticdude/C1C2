# Y2 Cleanup Plan — Make the build PRODUCTION-clean

Companion to `Y2_PLAN.md`. Y2 architecture is implemented and **functionally proven**:
- Verilator: 70/70 PASS @ ITER=10 (Y2-off path; Y2-on builds clean).
- Vivado (Y2-on): WNS = +0.017 ns, WHS = +0.018 ns, core_clk = 27.083 MHz, mig_clk = 81.25 MHz.

This plan addresses the four remaining issues to take the build from "works" to "ships clean."

## Context — read this first before doing anything

This worktree is at `/mnt/storage/hammad/Concordia-2_imac_cdc`, branch `imac_cdc`.

**The working tree is NOT at HEAD of `imac_cdc` (commit `4270e46`).** After a regression bisect identified `cf77146` ("revert D-2 + ROB_DEPTH 32→16") as the commit that broke the Verilator regression (despite its commit message claiming 70/70 PASS), the source tree was reset to `97e0e67` ("PMP_ENTRIES 16→8 + Cut D-2") and the Y2 edits were re-applied on top. So:

- Working tree = `97e0e67` src + Y2 edits + filelist additions + `Y2_CLEANUP_PLAN.md` + `Y2_PLAN.md` + three `run_*_y2.tcl` scripts.
- The FPGA cuts after `97e0e67` (ROB_DEPTH=16, MEM2 cut, I-cache redesign with `inst_if = inst_if_hold` always-registered, DMMU output cut, hptw_vaddr_stable unconditional load) are **deliberately not in the working tree** — Y2 doesn't need them since core runs at ~27 MHz where the original RTL closes timing easily.
- `git diff HEAD` will show large diffs because HEAD has those FPGA cuts; the working tree does not.
- `git status` is in a mid-checkout state. Treat with care.

**Verilator regression also required a tooling fix:** `riscv-dv/.venv` was missing `pyyaml`. Without it, the trace conversion scripts (`core_log_to_trace_csv.py`, `spike_log_to_trace_csv.py`) fail silently and every test shows UNKNOWN. This is fixed (`pyyaml` is installed in `riscv-dv/.venv`), but if a fresh worktree shows UNKNOWN-everywhere, this is the first thing to check.

## State of Y2 RTL edits (all `\`ifdef Y2_DUAL_CLOCK` gated)

| File | Change |
|---|---|
| `src/soc_top_synth_wrapper.sv` | Johnson `/3` divider + BUFG → `core_clk`, 4-stage ASYNC_REG reset sync |
| `src/soc/AxiInterconnect/axi_intercon.sv` | `dst_clk_i`/`dst_rst_ni` ports + `axi_cdc` instance (LogDepth=2) |
| `src/soc/AxiInterconnect/axi_intercon.vh` | `.dst_clk_i`/`.dst_rst_ni` connections (mig_clk_for_xbar/mig_aresetn_for_xbar under Y2, clk/reset_n under Y2-off) |
| `src/soc/soc_top.sv` | Forward-declare `mig_clk_for_xbar` + drive from `ui_clk`/`aresetn_r` |
| `src/soc/uncore/clint/clint_wb.sv` | Mod-3 single-cycle pulse generator under Y2 (else original ÷2 toggle) |
| `src/verilator.f`, `src/filelist.f` | Add `axi_cdc.sv`, `cdc_fifo_gray.sv`, `sync.sv`, `binary_to_gray.sv`, `gray_to_binary.sv` |

Build scripts at repo root:
- `run_synthesis_y2.tcl` — synth-only; `+define+Y2_DUAL_CLOCK`, no `pll_clk3_out` override (let MIG run at native ~81 MHz).
- `run_impl_y2.tcl` — open synth dcp, declare `core_clk` generated from `u_core_clk_bufg`, add CDC max-delay constraints, opt → place → phys_opt → route → post-route phys_opt.
- `run_synth_then_impl_y2.tcl` — combined flow.

The Y2-off path is **byte-identical to `97e0e67` baseline RTL** (verified by stashing/re-applying), so 70/70 PASS holds.

## Open issues to fix in this plan

1. **DTB `timebase-frequency`** — currently 10000000 (10 MHz). Y2 needs 9027778 (9.028 MHz).
2. **WPWS = −4.736 ns** on `IDELAYCTRL/REFCLK` — MIG IP wants 200 MHz refclk, getting 100 MHz from sys_clk_i.
3. **CLOCK_DEDICATED_ROUTE warning** — JTAG TCK (`tck_i` on pin F16) routed via fabric due to override at `src/soc/pin-assignment.xdc:108`. Cosmetic but suppressed via `CLOCK_DEDICATED_ROUTE FALSE`, prints scary "this is normally an ERROR" message in synth log.
4. **DRC: CFGBVS-1** — `set_property CFGBVS VCCO` + `CONFIG_VOLTAGE 3.3` missing from impl XDC.
5. **DRC: REQP-1839/-1840** — 40 BRAMs (l2_cache + tlb + reg_file) use async reset. Cosmetic; document for later refactor.
6. **DRC: DPIP-1/DPOP-2** — `mul_unit` DSP48 cells not fully pipelined. Optional performance opt; document for later.

---

# Plan

## Phase 1 — DTB rebuild (effort: 15 min)

The mtime tick rate under Y2:
- `core_clk = ui_clk / 3 = 81.25 / 3 = 27.0833 MHz`
- CLINT mod-3 pulse: `mtime_tick` fires 1 cycle in 3 → mtime increments at `core_clk / 3 = 9.02778 MHz`
- Integer Hz: **`9027778`**

### Step 1.1 — Locate DTS source
Search for DTS files:
```bash
find / -name "*.dts" 2>/dev/null | grep -iE "concordia|riscv|nexys" | head
find /mnt -name "*.dts" 2>/dev/null | head
find ~ -name "*.dts" 2>/dev/null | head
```
Also check Yocto build tree (per CLAUDE.md Phase 1+2 work). The DTS likely lives in the OpenSBI/Linux build that produces `boot_image_dir` (referenced by `tb_mig_top.sv` `+boot_image_dir=<path>` plusarg).

If no DTS source is in this worktree, this is a Yocto-tree edit outside the SoC repo. Document the required value (`9027778`) and stop Phase 1 there.

### Step 1.2 — Edit DTS
In the DTS root `cpus` node:
```dts
cpus {
    #address-cells = <1>;
    #size-cells = <0>;
    timebase-frequency = <9027778>;   // was <10000000>
    ...
};
```

### Step 1.3 — Recompile DTB
```bash
dtc -I dts -O dtb -o <name>.dtb <name>.dts
```

### Step 1.4 — Re-bake into boot image
Replace the `.dtb` inside the OpenSBI fw_jump payload (or whatever points the boot to it). For Plan F C2 behavioral-DDR boot smoke under VCS, the plusarg `+boot_image_dir=<path>` loads the dtb at `0x87F00000`.

### Verification gate
- `dtc -I dtb -O dts <name>.dtb | grep timebase-frequency` shows `<0x89bdc2>` (= 9027778 in hex).
- Boot smoke under VCS / Verilator+BEHAVIORAL_DDR shows OpenSBI mtime ticking at correct cadence (no RCU stalls, no clock-drift hangs).

---

## Phase 2 — XDC + RTL cleanup (effort: 30 min, no Vivado run)

### Step 2a — JTAG CLOCK_DEDICATED_ROUTE warning

**Background:** `src/soc/pin-assignment.xdc:108` has `set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets tck_i_IBUF]`. This override was added because Vivado wanted to ERROR on the `tck_i_IBUF → tck_i_IBUF_BUFG_inst` path (IBUF on pin F16 → BUFG on `BUFGCTRL_X0Y2`, different clock regions). F16 IS an SRCC pin (single-region clock-capable) in bank 15, but the BUFG was placed in a region that doesn't match.

**Clean fix attempts, in order:**

1. **First attempt — pin the BUFG to bank-15 region.** Bank 15 on XC7A100T-CSG324 is in clock region X0Y3 or X0Y4. Try:
   ```tcl
   # In run_impl_y2.tcl, BEFORE place_design:
   set_property LOC BUFGCTRL_X0Y3 [get_cells -hier -filter "REF_NAME == BUFG && NAME =~ *tck_i_IBUF_BUFG_inst*"]
   # Drop the CLOCK_DEDICATED_ROUTE FALSE line in pin-assignment.xdc.
   ```
   Try BUFGCTRL_X0Y0..X0Y7 if Y3 doesn't work — find one that puts the BUFG in the same clock region as F16.

2. **Second attempt — move TCK to MRCC pin G16.** G16 = `IO_L13N_T2_MRCC_15` is multi-region clock-capable, so BUFG placement is flexible. Requires physical Pmod cable swap on the user side.

3. **Fallback — keep override + demote PLCK-12 to INFO.** JTAG TCK is fundamentally async + slow (10 MHz typical) + already synchronized in DTM/DM. The override is functionally correct. Add to `run_impl_y2.tcl` BEFORE `opt_design`:
   ```tcl
   # JTAG TCK uses fabric routing because pin F16 (SRCC) is in a different clock
   # region than the BUFG placer wants. The clock is async + 10 MHz + synchronized
   # in DTM/DM, so non-dedicated routing is functionally fine. Demote the cosmetic
   # warning to INFO so the build log is clean.
   set_property SEVERITY {INFO} [get_drc_checks PLCK-12]
   ```
   And add a comment block in `pin-assignment.xdc` above line 108 explaining why the override is intentional, with a cross-reference to CLAUDE.md Issue #28 (which already states DTM/DM has real synchronizers).

**Decision criterion:** if attempt 1 succeeds (build runs without errors, no override needed), use it. Otherwise fallback.

### Step 2b — CFGBVS / CONFIG_VOLTAGE

Add to **both** `run_impl_y2.tcl` AND `run_synth_then_impl_y2.tcl`, AFTER `open_checkpoint` (or AFTER `source run_synthesis_y2.tcl` in the combined script), BEFORE `opt_design`:

```tcl
## Bank 0 configuration voltage. CFGBVS must be VCCO or GND; CONFIG_VOLTAGE
## must match the actual board VCCO. Nexys A7-100T runs bank 0 at 3.3V from
## the on-board 3.3V supply (Digilent reference manual + master XDC).
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
puts "INFO: CFGBVS = VCCO, CONFIG_VOLTAGE = 3.3 V (Nexys A7-100T bank 0)."
```

### Step 2c — Document deferred DRC items in CLAUDE.md

Add the following entries to CLAUDE.md "Common Issues and Gotchas" section (after Issue #31). Don't fix the underlying RTL — just record what to fix later.

**Issue #32 — Y2 architecture: two clock domains.**
The Y2 build (`+define+Y2_DUAL_CLOCK`) splits the design into mig_clk (~81 MHz, MIG ui_clk) and core_clk (~27 MHz, ui_clk/3 via Johnson divider + BUFG). The `axi_cdc` bridge inside `axi_intercon.sv` is the only CDC. Do NOT merge them back without re-validating CDC. core_clk reset is `init_calib_complete` synchronized through a 4-stage ASYNC_REG shift register clocked by core_clk; do NOT drive core_clk reset directly from `ui_clk_sync_rst`.

**Issue #33 — Y2 axi_cdc location is load-bearing.**
The axi_cdc sits inside `axi_intercon.sv` between `slaves_req[1]/resp[1]` (xbar RAM-slave output, core_clk) and the `o_ram_*` / `i_ram_*` ports (mig_clk → `axi_mig_id_adapter` → MIG). Do NOT move or collapse. axi_xbar default-master routing (Issue #16) is preserved because the xbar runs entirely in core_clk.

**Issue #34 — Y2 xbar + peripherals all in core_clk.**
`axi_xbar`, `axi2wb_bridge`, `wb_intercon`, CLINT, PLIC, UART, SPI, I2C, GPIO, PTC, DM, DTM — all run in core_clk (~27 MHz). No CDC for MMIO. The IO slave port → axi2wb_bridge → wb_intercon chain is single-domain.

**Issue #35 — Y2 CLINT prescaler is mod-3 single-cycle pulse, not ÷2 toggle.**
Under `+define+Y2_DUAL_CLOCK`, `clint_wb.sv:41-49` produces a `mtime_tick` pulse 1 cycle in 3 instead of toggling every cycle. mtime increments at `core_clk / 3 = 9.028 MHz`. DTS must advertise `timebase-frequency = <9027778>`. Reverting either without the other corrupts Linux timekeeping (RCU stalls, drifting clock_gettime).

**Issue #36 — Y2 core_clk needs BUFG.**
`soc_top_synth_wrapper.sv` `u_core_clk_bufg` is mandatory under Y2. Without the BUFG, place_design treats core_clk as a fabric net → hold violations everywhere. Johnson-style 3-state divider (positive-edge counter 0→1→2→0 plus negative-edge re-time, OR'd) before the BUFG to give a balanced 50%-duty /3 output.

**Issue #37 — Y2 CDC constraints in `run_impl_y2.tcl` are load-bearing.**
`set_max_delay -datapath_only 12.3` and `set_false_path -hold` on the `cdc_fifo_gray` async pointer/data crossings. Without them, Vivado tries to time the gray-pointer hops as synchronous paths and reports enormous false-WNS that hides real violations. The constraints target the specific cells: `wptr_q_reg* → wptr_synced_q_reg*`, `rptr_q_reg* → rptr_synced_q_reg*`, and `async_data_q_reg* → i_cdc_fifo_gray_dst/*`.

**Issue #38 — DRC REQP-1839 / REQP-1840: RAMB async control on BRAMs.**
40 BRAMs (RAMB36 × 20 + RAMB18 × 20) in `l2_cache_data_ram.sv`, `l2_cache_tag_ram.sv`, `tlb/tlbram.sv`, and `reg_file.sv` use async reset (`always_ff @(posedge clk or negedge reset_n)`). Vivado prefers sync reset for inferred BRAMs. Cosmetic DRC warning — functional behavior is identical because the reset is glitch-free (driven by `aresetn_r` which is registered in ui_clk). To clean up: refactor the always_ff blocks to use sync reset semantics. ~2-4 hour refactor. Not blocking deployment.

**Issue #39 — DRC DPIP-1 / DPOP-2: DSP48 input/output not pipelined.**
`src/soc/core/mul_unit.sv` instantiates DSP48E1 cells without the AREG/BREG (input) and MREG/PREG (output) pipeline registers. Cosmetic; would gain ~3 ns of timing margin if the DSP cells were fully pipelined. Add `(* USE_DSP = "yes" *)` attributes and register the multiplier inputs/outputs. Not blocking — multiplier already has multi-cycle pipeline in `mul_unit.sv`, the missing DSP-internal regs only matter for sub-ns critical paths. Address when targeting > 50 MHz or for a clean DRC log.

**Issue #40 — DTS `timebase-frequency` must match CLINT prescaler.**
On the single-clock baseline (20 MHz core, ÷2 toggle): `timebase-frequency = <10000000>` (10 MHz).
On Y2 (27.083 MHz core, mod-3 pulse): `timebase-frequency = <9027778>` (9.028 MHz).
Wrong value → Linux RCU thinks time is moving wrong rate → soft lockup warnings, drifting clock_gettime. The DTB lives in the Yocto/OpenSBI fw_jump build tree, not in this SoC repo.

---

## Phase 3 — MIG IDELAYCTRL refclk fix (effort: 60 min including regen)

### Step 3a — Edit `mig.prj`

File: `src/soc/mig_7series_0/mig_7series_0/mig.prj`. Current state:
```xml
<ReferenceClock>Use System Clock</ReferenceClock>
```

Change to:
```xml
<ReferenceClock>No Buffer</ReferenceClock>
```

Rationale: with "Use System Clock", MIG ties `clk_ref_i` to `sys_clk_i` (100 MHz). But MIG IP was generated with `REFCLK_FREQ=200` (an IDELAYE2 parameter, hardcoded by the DDR2 PHY at IP generation). The mismatch → WPWS = −4.736 ns and degraded IODELAY tap resolution. "No Buffer" mode means the SoC supplies the 200 MHz `clk_ref_i` externally.

Also verify:
- `<SystemClock>Single-Ended</SystemClock>` — keep (board has 100 MHz CLK100MHZ single-ended on E3).
- `<InputClkFreq>99.997</InputClkFreq>` — keep (matches sys_clk_i actual rate).
- `<UIExtraClocks>0</UIExtraClocks>` — keep (Issue #30, MIG infrastructure doesn't need extra clocks for our path).

### Step 3b — Backup + regenerate MIG IP

```bash
cd /mnt/storage/hammad/Concordia-2_imac_cdc
cp -r src/soc/mig_7series_0 src/soc/mig_7series_0.before_refclk_fix.bak
vivado -mode batch -source regen_mig_a7_100t_board.tcl
```

Verify regen output:
```bash
# REFCLK_TYPE in the generated MIG infrastructure should be "NO_BUFFER":
grep "REFCLK_TYPE" src/soc/mig_7series_0/mig_7series_0/user_design/rtl/clocking/mig_7series_v4_1_iodelay_ctrl.v | head
grep "REFCLK_TYPE\s*=" src/soc/mig_7series_0/mig_7series_0/user_design/rtl/mig_7series_0_mig.v | head

# X_CORE_INFO comment should show REFCLK_TYPE=NO_BUFFER:
grep "X_CORE_INFO" src/soc/mig_7series_0/mig_7series_0/user_design/rtl/ip_top/mig_7series_v4_1_memc_ui_top_axi.v | grep -o "REFCLK_TYPE=[A-Z_]*"
```
Expected: `NO_BUFFER` (previously was `USE_SYSTEM_CLOCK`).

If regen produces a tree without the change, the regen script may be force-overwriting `mig.prj` from some preset. Inspect `regen_mig_a7_100t_board.tcl` to ensure it uses the *edited* prj, not a default.

**Risk note (CLAUDE.md Issue #29):** The MIG regen has historically had pinout conflicts with UART/SW/SD pins. Verify after regen that the pin assignments still match the stock board preset — check `mig_7series_0_pkg.xdc` for `i_uart_rx`-like collisions. If it breaks, restore from the `.before_refclk_fix.bak/` backup and try a different approach (e.g., manually patch `mig_7series_v4_1_iodelay_ctrl.v` parameter, though this violates "do not edit MIG internals").

### Step 3c — Add 200 MHz PLLE2 + wire to MIG `clk_ref_i`

The MIG now expects an external 200 MHz `clk_ref_i`. Generate it in `soc_top_synth_wrapper.sv` from the 100 MHz `sys_clk_i`.

PLLE2 math:
- Input: 100 MHz (period 10 ns)
- CLKFBOUT_MULT_F = 10 → VCO = 1000 MHz (inside [800, 1600] valid range; no PDRC-34)
- DIVCLK_DIVIDE = 1
- CLKOUT0_DIVIDE = 5 → 200 MHz output

Add to `soc_top_synth_wrapper.sv` (after MIG outputs declaration, around line 60):

```sv
    // 200 MHz refclk for MIG IDELAYCTRL. MIG IP is regenerated with
    // <ReferenceClock>No Buffer</ReferenceClock> so it consumes clk_ref_i
    // directly from this PLLE2. See CLAUDE.md Common Issue #41.
    wire clk_ref_200_pre;
    wire clk_ref_200;
    wire clk_ref_pll_locked;
    wire sys_clk_ibuf;

    IBUF u_sys_clk_ibuf_for_refclkpll (.I(sys_clk_i), .O(sys_clk_ibuf));

    PLLE2_BASE #(
        .BANDWIDTH         ("OPTIMIZED"),
        .CLKFBOUT_MULT     (10),
        .CLKFBOUT_PHASE    (0.0),
        .CLKIN1_PERIOD     (10.0),
        .CLKOUT0_DIVIDE    (5),
        .CLKOUT0_DUTY_CYCLE(0.5),
        .CLKOUT0_PHASE     (0.0),
        .DIVCLK_DIVIDE     (1),
        .REF_JITTER1       (0.010),
        .STARTUP_WAIT      ("FALSE")
    ) u_refclk_pll (
        .CLKOUT0  (clk_ref_200_pre),
        .CLKOUT1  (), .CLKOUT2(), .CLKOUT3(), .CLKOUT4(), .CLKOUT5(),
        .CLKFBOUT (refclk_pll_fb),
        .LOCKED   (clk_ref_pll_locked),
        .CLKIN1   (sys_clk_ibuf),
        .PWRDWN   (1'b0),
        .RST      (~CPU_RESETN),
        .CLKFBIN  (refclk_pll_fb)
    );
    wire refclk_pll_fb;

    BUFG u_clk_ref_200_bufg (.I(clk_ref_200_pre), .O(clk_ref_200));
```

**Important — IBUF sharing:** the MIG also IBUFs `sys_clk_i` internally. Two IBUFs on the same input pin will fail synthesis. Workaround: either (a) pass `sys_clk_ibuf` *through* to MIG using `<SystemClock>No Buffer</SystemClock>` in mig.prj, or (b) have the refclk PLLE2 pull from MIG's pre-IBUF tap. Option (a) is the simpler change. Verify both `<SystemClock>` and `<ReferenceClock>` in mig.prj say `No Buffer`, and connect both `sys_clk_i` MIG port and the refclk PLLE2 from a single shared IBUF.

Then update `soc_top_synth_wrapper.sv` MIG instance connection:
```sv
soc_top #(...) soc_inst (
    ...
    .sys_clk_i              (sys_clk_ibuf),     // now from shared IBUF
    .clk_ref_i              (clk_ref_200),      // NEW Y2-refclk input
    ...
);
```

And in `soc_top.sv` MIG instance:
```sv
mig_7series_0 u_mig (
    ...
    .sys_clk_i              (sys_clk_i),
    .clk_ref_i              (clk_ref_i),        // NEW port — wire to top
    ...
);
```

Add `clk_ref_i` to soc_top's port list (input wire).

**Verification:**
- Synth log should NOT show the `[Timing 38-469] IDELAYCTRL REFCLK pin... 100.000 Mhz... REFCLK_FREQUENCY of 200.000 Mhz` critical warning.
- Routed `timing_summary_routed_y2.rpt` should show WPWS = 0 (or positive).

---

## Phase 4 — Rebuild + verify (effort: 90 min)

### Step 4a — Verilator regression

Rebuild Verilator with the changes from Phases 1-3 (Y2-off path; new PLLE2 is FPGA-only).

```bash
cd /mnt/storage/hammad/Concordia-2_imac_cdc/src
rm -rf obj_dir
make -f verilator.mk build_verilator_sim
cd ../riscv-dv
rm -rf out_y2_clean
make all VERILATOR=1 ITER=10 OUT_DIR=$(pwd)/out_y2_clean
```

**Verification gate:** 70/70 PASS @ ITER=10.

The new PLLE2 in `soc_top_synth_wrapper.sv` is FPGA-only (Verilator uses `tb_mig_top` → `soc_top` directly, not the synth wrapper). The MIG IP changes (refclk_type=NO_BUFFER) might affect VCS but not Verilator+BEHAVIORAL_DDR. If Verilator regression breaks, the MIG regen likely changed an input port the BEHAVIORAL_DDR path was relying on — diagnose with `make -f verilator.mk` errors.

### Step 4b — Vivado full flow

```bash
cd /mnt/storage/hammad/Concordia-2_imac_cdc
vivado -mode batch -source run_synth_then_impl_y2.tcl
```

**Verification gates (in priority order):**

1. **Timing summary:**
   ```bash
   grep -A 3 "Design Timing Summary" src/vivado_synth_output_a7100t/timing_summary_routed_y2.rpt | head -6
   ```
   Expected: WNS ≥ +0.017 ns, WHS ≥ +0.018 ns, **WPWS = 0** (was −4.736 ns).

2. **DRC:**
   ```bash
   grep "CFGBVS-1\|PLCK-12\|REQP-1709" src/vivado_synth_output_a7100t/drc_routed_y2.rpt | head
   ```
   Expected: `CFGBVS-1` absent (or "0 violations"), `PLCK-12` absent or demoted to INFO.

3. **CDC integrity:**
   ```bash
   grep -E "core_clk\s+clk_pll_i|clk_pll_i\s+core_clk" src/vivado_synth_output_a7100t/clock_interaction_routed_y2.rpt
   ```
   Expected: both directions "Clean Timed" with WNS > 1 ns (or "Max Delay Datapath Only" if false_path was used).

4. **Resources:** LUT util ≤ 80%.

### Step 4c — Update CLAUDE.md and commit

After all gates pass:
1. Update CLAUDE.md "Current Status" section to record the Y2-clean run.
2. Add a "Y2 trajectory" row to the run table (similar to existing Run 11/13 rows).
3. Commit working tree as a new branch or update `imac_cdc` with `--force` (user decides).
4. The four backup directories can be cleaned:
   - `src/soc/mig_7series_0.before_refclk_fix.bak/` (after Vivado WPWS=0 verified)
   - `src/soc/mig_7series_0.custom_pinout.bak/` (per CLAUDE.md Issue #30 — keep until 50 MHz / Y2 stable, so KEEP)

---

## Risk mitigation

- **MIG regen footgun (Issue #29):** Back up `src/soc/mig_7series_0/` to `.before_refclk_fix.bak/` before Phase 3b. If regen produces broken pinouts, restore.
- **PLLE2 sharing of sys_clk_i IBUF:** if synth fails with "double driver on sys_clk_i", switch mig.prj `<SystemClock>` to `No Buffer` and feed both MIG and the new PLLE2 from a single explicit IBUF.
- **Verilator regression sensitivity:** the BEHAVIORAL_DDR path bypasses MIG IP, so MIG regen shouldn't affect it. But `axi_behavioral_mem` checks the clock period (Issue #31). Since this fix doesn't change `sys_clk_i` (still 100 MHz @ 10000 ps), no change needed there.
- **JTAG fix risk:** if attempt 1 (BUFG LOC) fails for all bank-15 region BUFGCTRL_X0Y* values, the fallback (demote PLCK-12 to INFO) is harmless — the JTAG synchronizers in DTM/DM already handle any timing variation.

## Quick-resume checklist for the next session

When resuming:

1. **Confirm working tree state:** `pwd` should be `/mnt/storage/hammad/Concordia-2_imac_cdc`. `grep -c Y2_DUAL_CLOCK src/soc_top_synth_wrapper.sv src/soc/AxiInterconnect/axi_intercon.sv src/soc/uncore/clint/clint_wb.sv src/soc/AxiInterconnect/axi_intercon.vh src/soc/soc_top.sv` should each show ≥ 1.
2. **Confirm Verilator baseline:** `ls src/obj_dir/Vtb_mig_top` exists. Quick smoke: `cd riscv-dv && timeout 90 make all VERILATOR=1 ITER=1 TEST_LIST=riscv_arithmetic_basic_test OUT_DIR=$(pwd)/out_resume_check`. Expect PASSED.
3. **Confirm Y2 Vivado dcp:** `ls src/vivado_synth_output_a7100t/soc_top_synth_wrapper_routed_y2.dcp` exists.
4. **Read this file top-to-bottom**, then start at Phase 1.
5. **Skim `Y2_PLAN.md`** for the design rationale of the Y2 architecture itself.

## Reference files

- `Y2_PLAN.md` — original Y2 architecture design + decision log.
- `run_synthesis_y2.tcl`, `run_impl_y2.tcl`, `run_synth_then_impl_y2.tcl` — build scripts.
- `src/vivado_synth_output_a7100t/timing_summary_routed_y2.rpt` — current baseline timing (WNS=+0.017, WPWS=−4.736).
- `riscv-dv/out_y2_final2/regression_summary.csv` — 70/70 PASS baseline.
- `CLAUDE.md` — project guidance (Common Issues #29, #30, #31 are directly relevant to Phase 3).
