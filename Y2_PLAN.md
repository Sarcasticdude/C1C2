# Y2 Architecture — Implementation Plan

Two-clock-domain refactor for the Concordia-2 SoC on Nexys A7-100T to escape the MIG ui_clk floor (≈43 MHz) when the core's post-route Fmax sits below it.

**Status:** all Y2 changes gated behind `Y2_DUAL_CLOCK` so the default Verilator regression and the 50 MHz FPGA build are unaffected until the define is set in the synthesis script.

## Executive summary

Two clock domains:
- **`mig_clk`** — MIG ui_clk, free-running at its natural rate (~81.25 MHz). Anything that MUST live in this domain: `mig_7series_0` slave-AXI ports, `axi_mig_id_adapter`, the `aresetn_r` flop, MIG-side end of the CDC.
- **`core_clk`** — Soft `/3` fabric divider of `mig_clk` → ~27 MHz. Hosts the core pipeline, ROB, LSU, L2, `axi_xbar`, `axi2wb_bridge`, `wb_intercon`, all peripherals (CLINT/PLIC/UART/SPI/I2C/GPIO/PTC), DM/DTM.

The two domains meet at **one PULP `axi_cdc` instance** inserted between the AXI crossbar's `ram` slave port and the `o_ram_*` port of `axi_intercon` (which feeds `axi_mig_id_adapter`). One CDC, not three; crossbar default-master routing (Issue #16) preserved.

## Design decisions

### 1. AXI CDC boundary — option (b), inside `axi_intercon.sv`

Place the CDC inside `axi_intercon.sv` between `slaves_req[1]/slaves_resp[1]` (xbar output, core_clk) and the `o_ram_*` output ports (mig_clk).

**Why option (b) over option (a) (per-master CDCs):**
- One CDC vs three.
- Crossbar's `en_default_mst_port_i=3'b111`, `default_mst_port_i='0`, IO-port tie-off removal — all preserved unchanged (Issue #16).
- MMIO + peripherals stay simple — entire xbar + IO slave path is in core_clk.
- Critical-path benefit goes where it's needed: LSU/HPTW/TLB/ROB is in core_clk.
- `axi_mig_id_adapter` keeps existing `clk = ui_clk` wiring (zero edits).
- LUT cost: ~1600 flops for 5 channels × LogDepth=2 (depth 4) FIFOs. <1% of XC7A100T.

### 2. Clock generation — soft `/3` divider + BUFG

`pll_clk3_out` (MIG PLLE2) free-runs at its natural rate (~81.25 MHz). In `soc_top_synth_wrapper.sv`, a Johnson-style 3-state /3 divider drives a BUFG to put `core_clk` on a global clock network.

- `mig_clk = ui_clk_w` ≈ 81.25 MHz
- `core_clk = mig_clk / 3` ≈ 27.08 MHz (well below 38 MHz post-Plan-A Fmax)
- True 50% duty (positive-edge counter + negative-edge re-time)
- BUFG output is `core_clk_w` → `soc_inst.clk`

**Not chosen:**
- Second MMCM IP — extra block, more constraints, more risk.
- Third PLLE2 output — requires editing MIG internals (forbidden by Issues #29/#30).

### 3. Reset distribution

- mig_clk reset: same as today (`CPU_RESETN & mmcm_locked & ~ui_clk_sync_rst`).
- core_clk reset: 4-stage `ASYNC_REG`-attributed shift register synchronizes `init_calib_complete` into core_clk; async-assert from `mig_rst_n`, sync-deassert.

### 4. Async FIFO — PULP `axi_cdc` (already in tree)

`src/soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_cdc.sv` + `dependencies/cdc_fifo_gray.sv`. Already uses gray pointers + multi-stage sync. Module types reuse `axi_intercon.sv`'s existing `aw_chan_slv_t / w_chan_t / b_chan_slv_t / ar_chan_slv_t / r_chan_slv_t / mst_req_t / mst_resp_t` typedefs.

`LogDepth=2` (depth 4) per channel.

### 5. XDC constraints (new file `run_impl_y2.tcl`, cloned from `run_impl_50mhz.tcl`)

- Drop the `create_generated_clock pll_clk3_out -mult 1 -div 2` override (we want native ~81 MHz).
- Add `create_generated_clock -name core_clk -source [get_pins .../u_core_clk_bufg/I] -divide_by 3 [get_pins .../u_core_clk_bufg/O]` (Vivado does NOT auto-infer through fabric dividers).
- Add `set_max_delay -datapath_only $min_period` and `set_false_path -hold` between `i_cdc_fifo_gray_*` async pointer pins (`$min_period = 12.3` ns = mig_clk period).
- Keep JTAG `set_clock_groups -asynchronous {tck_clk_pin} {clk_pll_i core_clk}`.
- Keep LVCMOS33 fix on `sys_clk_i`.

### 6. CLINT prescaler (`clint_wb.sv`)

`Y2_DUAL_CLOCK` define swaps the ÷2 toggle for a mod-3 single-cycle pulse generator. At 27.08 MHz core_clk, mtime ticks at 9.03 MHz. DTS must advertise `timebase-frequency = <9027778>` (DTB rebuild — orthogonal to RTL).

Semantics change: `mtime_tick` was a 50%-duty toggle; under Y2 it's a 1-in-3 single-cycle pulse. `mtime_lo` increment logic already only counts on `mtime_tick & ~halt`, so the rate doubles in the pulse form vs the toggle form. Final tick rate matches above (9.03 MHz).

### 7. Verification

- **Default Verilator regression (no Y2_DUAL_CLOCK)** — single-clock, must remain 70/70 PASS @ ITER=10. This guards against any RTL regression introduced by the ifdef-gated edits.
- **Optional VCS dual-clock smoke** (Step 8) — `+define+Y2_DUAL_CLOCK` in `tb_mig_top.sv` with a fabric /3 of ui_clk into soc_clk. Validates that the CDC actually exchanges packets.

### 8. Latency cost

CDC adds ~3 dst-clk cycles per direction. L2 miss round-trip = +1 core_clk cycle on AR + ~3 core_clk on R = +4 core_clk per miss. At 27 MHz, that's ~148 ns extra per miss. DDR2 row miss is ~308 ns today, so ~+50% miss latency. Assuming 95% L2 hit rate, CPI impact ≈ +1%.

The core-clock drop from 50→27 MHz is ~46% more cycles per IPC unit. Y2 is a ship-it-anyway last-resort path; the alternative is no Fmax-closure FPGA build at all.

### 9. Risk: pll_clk3_out behaviour at native frequency

When the MIG IP was customized, `pll_clk3_out` was the source we pinned at 50 MHz with the `mult 1 div 2` override. Removing the override lets Vivado see ~81 MHz. MIG ui_clk uses this directly; MIG's internal MMCM downstream (Issue #30 quoted as fixed `CLKFBOUT_MULT_F=14`) sets ui_clk = pll_clk3_out / 4 internally? — verify in `report_clocks` post-open_checkpoint. We must NOT drop pll_clk3_out below 43 MHz; ~81 MHz is well within the safe range.

### 10. Do-not-regress entries (new Common Issues #32-#37 for CLAUDE.md once Y2 lands)

- **#32 — Two clock domains.** `clk` into `soc_top` is `core_clk` (≈27 MHz from /3 divider) under Y2. `ui_clk_o` published is mig_clk (≈81 MHz). Do NOT merge them back without re-validating CDC.
- **#33 — `axi_cdc` location.** Sits inside `axi_intercon.sv` between `slaves_req[1]/resp[1]` and `o_ram_*`. Do NOT move or collapse.
- **#34 — `axi_xbar` runs in core_clk** including for the IO slave port. `axi2wb_bridge`, `wb_intercon`, all peripherals are core_clk. No CDC for MMIO.
- **#35 — CLINT prescaler under Y2 is mod-3 pulse**, not ÷2 toggle. DTS `timebase-frequency = <9027778>`. Reverting either without the other corrupts Linux timekeeping.
- **#36 — Soft `/3` divider needs BUFG.** Without it, place_design treats core_clk as a fabric net → hold violations everywhere.
- **#37 — CDC async constraints in `run_impl_y2.tcl` are load-bearing.** `set_max_delay -datapath_only` + `set_false_path -hold` on `i_cdc_fifo_gray_*` pins. Without them, Vivado reports false WNS on the gray pointer crossings.

## Step-by-step implementation

All RTL changes gated by `\`ifdef Y2_DUAL_CLOCK\`` so default behavior unchanged.

### Step 1 — Clone build scripts (effort: 1 h)
- `run_synthesis.tcl` → `run_synthesis_y2.tcl`. Add `+define+Y2_DUAL_CLOCK` to read_verilog `-define` options. Remove STEP 4b `CORE_PERIOD_NS=20.000` override block (we don't constrain ui_clk).
- `run_impl_50mhz.tcl` → `run_impl_y2.tcl`. Remove `pll_clk3_out -mult 1 -div 2` override. Add `core_clk` generated-clock + CDC max-delay constraints (refined later against actual hierarchy).
- `run_synth_then_impl_50mhz.tcl` → `run_synth_then_impl_y2.tcl`.

**Verification gate:** scripts parse cleanly.

### Step 2 — Add `/3` divider + reset sync in synth wrapper (effort: 2 h)
File: `src/soc_top_synth_wrapper.sv`.

Inside `\`ifdef Y2_DUAL_CLOCK\``:
- Johnson-style /3 divider (pos-edge counter, neg-edge re-time) → BUFG → `core_clk_w`.
- 4-stage `ASYNC_REG` shift-register of `init_calib_complete` into core_clk → `core_reset_n`.
- Pass `core_clk_w` and `core_reset_n` to `soc_inst`.

Under `\`else\``: existing single-clock wiring kept.

**Verification gate:** Verilator builds; baseline regression PASS without `Y2_DUAL_CLOCK`.

### Step 3 — Insert `axi_cdc` between xbar and MIG (effort: 4 h)
Files: `src/soc/AxiInterconnect/axi_intercon.sv`, `src/soc/AxiInterconnect/axi_intercon.vh`, `src/soc/soc_top.sv`.

In `axi_intercon.sv`:
- Add `input wire dst_clk_i, input wire dst_rst_ni` to port list.
- Inside `\`ifdef Y2_DUAL_CLOCK\``: rename current `mst_req_t [1:0] slaves_req` → declare `mst_req_t mig_req_dst; mst_resp_t mig_resp_dst;`. Instantiate `axi_cdc` between `slaves_req[1] / slaves_resp[1]` and `mig_req_dst / mig_resp_dst`. Re-point the existing `o_ram_*` unpack block to use `mig_req_dst / mig_resp_dst` instead of `slaves_req[1] / slaves_resp[1]`.
- Else: existing direct wiring.

In `axi_intercon.vh`:
- Add `.dst_clk_i(...) .dst_rst_ni(...)` to the instance. Under Y2 these are `mig_clk_for_xbar` / `mig_aresetn_for_xbar`; else `clk` / `reset_n`.

In `soc_top.sv`:
- Forward-declare `wire mig_clk_for_xbar; wire mig_aresetn_for_xbar;` near the top (before `axi_intercon.vh` include at line 348).
- Under `\`ifdef Y2_DUAL_CLOCK\``: drive them from the MIG `ui_clk` + `aresetn_r` (or pass through new top-level inputs).
- Else: tie them to `clk` / `reset_n` so Y2-off behaves exactly as today.

Filelists: add `axi_cdc.sv`, `cdc_fifo_gray.sv`, `sync.sv`, `binary_to_gray.sv`, `gray_to_binary.sv` to both `filelist.f` and `verilator.f`.

**Verification gate:** Verilator builds; 70/70 PASS @ ITER=10 (Y2-off path verifies the .sv refactor didn't break anything).

### Step 4 — Y2 dual-clock topology (defer; needs Vivado run)
No further RTL changes. Just rebuild with `+define+Y2_DUAL_CLOCK` and the new TCL scripts. ~2 h Vivado runtime.

### Step 5 — CLINT prescaler under Y2 (effort: 1 h)
File: `src/soc/uncore/clint/clint_wb.sv` lines 41-49.

Replace single ÷2 toggle with `\`ifdef Y2_DUAL_CLOCK\`` mod-3 pulse generator (`tick_cnt 0→1→2→0`, `tick_pulse = (tick_cnt == 2)`). Else: keep existing toggle.

Compare semantics: under toggle, `tick_div` is HIGH half the time → mtime ticks every-other-cycle = core_clk/2 ≈ 10 MHz @ 20 MHz core. Under pulse, `tick_pulse` is HIGH 1-of-3 cycles → mtime ticks core_clk/3 ≈ 9.03 MHz @ 27 MHz core.

`mtime_lo` increment is `if (mtime_tick & ~halt) mtime_lo <= mtime_lo + 1` — works equivalently for either signal shape.

**Verification gate:** baseline regression 70/70 PASS @ ITER=10 (Y2-off path).

### Step 6 — Refine XDC constraints (deferred to first Vivado run; effort: 2 h iterative)
After the first impl pass with Y2 RTL in place, refine `set_max_delay`/`set_false_path` pin filters against the actual hierarchy report.

### Step 7 — Update CLAUDE.md with #32–#37 (effort: 30 min)
Add the new do-not-regress entries. Update "Current Status" with the Y2 trajectory row.

### Step 8 — Optional: dual-clock sim smoke (effort: 4 h)
In `src/tb/tb_mig_top.sv`, gate `assign soc_clk = ui_clk;` behind `\`ifndef Y2_DUAL_CLOCK\``. Under Y2, drive `soc_clk` from a fabric /3 of ui_clk. Run `riscv_amo_test` ITER=1 under VCS.

## Critical files for implementation

- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc_top_synth_wrapper.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/soc_top.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/AxiInterconnect/axi_intercon.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/AxiInterconnect/axi_intercon.vh`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/uncore/clint/clint_wb.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/filelist.f`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/verilator.f`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/run_synthesis.tcl` (template for `run_synthesis_y2.tcl`)
- `/mnt/storage/hammad/Concordia-2_imac_cdc/run_impl_50mhz.tcl` (template for `run_impl_y2.tcl`)
- `/mnt/storage/hammad/Concordia-2_imac_cdc/run_synth_then_impl_50mhz.tcl` (template for `run_synth_then_impl_y2.tcl`)

Supporting (read-only):
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/axi_cdc.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/AxiInterconnect/pulp-platform.org__axi_0.25.0/src/dependencies/cdc_fifo_gray.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/src/soc/core/axi_mig_id_adapter.sv`
- `/mnt/storage/hammad/Concordia-2_imac_cdc/CLAUDE.md` (Issues #29, #30, #31)
