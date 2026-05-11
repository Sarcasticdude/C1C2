# RTL Changes Required — Concordia-2 Retarget to 20 MHz Core Clock

**Date:** 2026-05-08
**Prepared by:** OS Integration Team
**Kernel version:** Linux 6.6.123-yocto-standard (Scarthgap)
**OS image:** `tmp-glibc/deploy/images/my-soc/` (DTS retuned 50 MHz → 20 MHz, DTB regenerated, Renode boot verified to login prompt)
**Companion:** see the original `RTL_CHANGES_REQUIRED.md` (Issues 1–9, all CRITICAL/HIGH items already merged into `Concordia-2-imac_main`).

This document covers **only the deltas** introduced by retargeting the SoC to a 20 MHz core/peripheral clock. The OS-side image has already been built and boot-verified in Renode (Renode is timing-agnostic and does not exercise the issues below). The items here are real-FPGA blockers that surface only on the FPGA bring-up path.

---

## Issue A — CLINT mtime Prescaler Hardcoded for 50 MHz Core (HIGH)

### Affected file
`src/soc/uncore/clint/clint_wb.sv`, lines 41–49

### What the OS expects
The DTS advertises:
```dts
cpus {
    timebase-frequency = <10000000>;   // 10 MHz
};
```
OpenSBI and the Linux RISC-V timer driver derive every absolute deadline (`mtimecmp = mtime + N`) and every wall-clock conversion from this property. The `mtime` counter at MMIO `0x2001BFF8` **must** therefore tick at exactly 10 MHz.

### What the RTL currently does
```verilog
// clint_wb.sv:41–49 — current code
// ÷5 prescaler: core clock is 50 MHz; mtime must tick at 10 MHz to match
// the DTS timebase-frequency = 10000000 advertised to OpenSBI/Linux.
reg [2:0] tick_div;
always @(posedge clk_i or posedge rst_i) begin
    if (rst_i)                 tick_div <= 3'd0;
    else if (tick_div == 3'd4) tick_div <= 3'd0;
    else                       tick_div <= tick_div + 3'd1;
end
assign mtime_tick = (tick_div == 3'd4);
```
Companion comment in `src/soc/uncore/clint/clint_top.sv:2`:
```verilog
input  wire        clk_i,    // 50 MHz system clock
```

The `÷5` divisor was sized for the 50 MHz core. With a 20 MHz core clock, `mtime` ticks at `20 MHz / 5 = 4 MHz` while the OS still believes the rate is 10 MHz — a **2.5× discrepancy**.

### Observable impact on the FPGA
- `sleep(1)` takes ~2.5 s of wall-clock.
- Scheduler tick (CONFIG_HZ=100 → 10 ms requested) actually fires every 25 ms; CPU time accounting and timeslice budgets are uniformly wrong.
- `gettimeofday()` and `CLOCK_MONOTONIC` drift by 2.5× against any external reference.
- Console latency (interactive feel), TCP retransmit timers, watchdog timeouts — all 2.5× too long.

The system still **boots** (the timer interrupt path works, just at the wrong rate), so this is HIGH not CRITICAL.

### Required fix — Option A (recommended)
Change the prescaler to `÷2` so the 20 MHz core produces a 10 MHz `mtime` and the existing DTS stays correct:

```verilog
// clint_wb.sv:41–49 — replace with:
// ÷2 prescaler: core clock is 20 MHz; mtime ticks at 10 MHz to match
// the DTS timebase-frequency = 10000000 advertised to OpenSBI/Linux.
reg tick_div;
always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) tick_div <= 1'b0;
    else       tick_div <= ~tick_div;
end
assign mtime_tick = tick_div;
```

Also update the comment on `clint_top.sv:2`:
```verilog
input  wire        clk_i,    // 20 MHz system clock
```

### Required fix — Option B (parameterise; preferred long-term)
Make the divisor a synthesis-time parameter so future re-targets do not require source edits:

```verilog
module clint_wb #(
    parameter int CORE_CLK_HZ      = 20_000_000,
    parameter int MTIME_TICK_HZ    = 10_000_000,
    parameter int TICK_DIV         = CORE_CLK_HZ / MTIME_TICK_HZ,   // = 2 here
    parameter int TICK_DIV_W       = $clog2(TICK_DIV),
    // ACLINT layout (unchanged) …
) ( … );

    reg [TICK_DIV_W-1:0] tick_div;
    always @(posedge clk_i or posedge rst_i) begin
        if (rst_i)                              tick_div <= '0;
        else if (tick_div == TICK_DIV_W'(TICK_DIV-1)) tick_div <= '0;
        else                                    tick_div <= tick_div + 1'b1;
    end
    assign mtime_tick = (tick_div == TICK_DIV_W'(TICK_DIV-1));
```

Then propagate `CORE_CLK_HZ` from the top-level (`soc_top.sv` / `nexys_a7_fpga_top.sv`) so a one-line change at the top retunes every peripheral.

### Validation
Re-run Plan F A1 (`mideleg5_timer_smode_test.S`) and the `clint_mtime_test.S` / `clint_mtimecmp_test.S` from Plan E. Both currently pass at the 50 MHz divisor; they should continue to pass at the 20 MHz divisor with the new prescaler. On the FPGA, run `dmesg | grep timekeeping` after boot and confirm the calibration matches `timebase-frequency`.

### Alternative (OS-side, no RTL change)
Set `timebase-frequency = <4000000>` in `meta-my-soc/recipes-kernel/linux/{linux-yocto,files}/my-soc.dts` and rebuild the DTB. This **does** make the system functionally correct, but it bakes the fact that `mtime` runs at one-fifth of `CORE_CLK_HZ` into the OS — an unusual ratio that surprises every reader. Prefer the RTL fix.

---

## Issue B — FPGA Synthesis/Implementation Scripts Hardcoded for 50 MHz Target (HIGH for FPGA bring-up; N/A for sim)

### Affected files
- `retime_50mhz.tcl`, lines 38–41
- `run_impl_50mhz.tcl`, lines 61–71
- `run_synth_then_impl_50mhz.tcl`, lines 22–27

### What the scripts currently do
All three scripts override the MIG-generated `pll_clk3_out` to 50 MHz with:
```tcl
# Override pll_clk3_out: master = sys_clk_p (325 MHz), multiply 2 divide 13 → 50 MHz / 20 ns
create_generated_clock -name pll_clk3_out \
    -source [get_pins $PLLE2_CLKIN1] \
    -multiply_by 2 -divide_by 13 \
    [get_pins $PLLE2_CLKOUT3]
```
Source rate is the MIG's internal `sys_clk_p` PLL leg at 325 MHz. The ratio `2/13` lands at exactly 50 MHz (20 ns period).

### What needs to change
For a 20 MHz core (50 ns period), the ratio must give `325 MHz × M/D = 20 MHz`. PLLE2 constraints (Artix-7 7-series): VCO must fall in `[800, 1600] MHz`, integer `M ∈ [2, 64]`, integer `D ∈ [1, 56]`.

A safe choice: **`multiply_by = 4, divide_by = 65`** → `325 × 4 / 65 = 20 MHz` exactly. VCO = `325 × 4 = 1300 MHz` ✓ inside `[800, 1600] MHz`.

### Required fix
Add three new scripts mirroring the existing 50 MHz set, named `*_20mhz.tcl`. Suggested contents for `retime_20mhz.tcl` (apply the same delta to the other two):
```tcl
# Override pll_clk3_out: master = sys_clk_p (325 MHz), multiply 4 divide 65 → 20 MHz / 50 ns
create_generated_clock -name pll_clk3_out \
    -source [get_pins $PLLE2_CLKIN1] \
    -multiply_by 4 -divide_by 65 \
    [get_pins $PLLE2_CLKOUT3]

puts "INFO: pll_clk3_out overridden to mult=4 div=65 from sys_clk_p (target 20 MHz, 50 ns)"

report_clocks            -file $OUT_DIR/clocks_20mhz.rpt
report_timing_summary    -file $OUT_DIR/timing_summary_synth_20mhz.rpt
report_timing -nworst 5 -setup -file $OUT_DIR/timing_worst_setup_20mhz.rpt
report_utilization       -file $OUT_DIR/utilization_synth_20mhz.rpt
```

Keep the existing `*_50mhz.tcl` scripts in place — they remain useful for the high-clock variant and for regression of the legacy bitstream.

### Why this is much easier than 50 MHz closure was
The post-route critical path on the 50 MHz target was 38.2 ns (45 logic levels) — fmax ~26 MHz. At 50 ns / 20 MHz, that path has 11.8 ns of slack head-room: WNS will be strongly positive without any of the LSU→HPTW pipelining work the 50 MHz target was driving toward. Synthesis directive `default -retiming` plus PMP_ENTRIES=16 + LOAD/STORE_QUEUE_DEPTH=4 (already on the active branch) is more than sufficient.

### Validation
1. `vivado -mode batch -source run_synth_then_impl_20mhz.tcl` should produce a routed DCP with WNS > 0 on the first attempt.
2. Confirm `report_clocks` shows `pll_clk3_out` at 50 ns period.
3. Bitstream-load the FPGA, jumper `boot.resc`'s 3-binary load (fw_jump @ 0x80000000, kernel @ 0x80200000, dtb @ 0x87F00000) into DDR2 via the JTAG/U-Boot path of your choice, set `a0=0`, `a1=0x87F00000`, release reset, and tail UART1 at 115,200 baud (divisor 11 from a 20 MHz UART clock — within UART tolerance, no driver change needed).

---

## Out of Scope (no change required for 20 MHz retarget)

| Item | File | Why no change |
|---|---|---|
| UART NS16550 register layout | `src/soc/uncore/uart/uart_regs.v`, `uart_wb.v` | The 8250 driver computes the divisor at runtime from the DTS `clock-frequency` (now 20 MHz). RTL is clock-rate agnostic. |
| UART baud accuracy at 115,200 | DTS `clock-frequency = <20000000>` | divisor = round(20e6 / (16 × 115200)) = 11 → 113,636 baud, 1.36% low. Within ±3% NS16550 tolerance. |
| SPI / PWM / I2C `clock-frequency` | DTS only | All four DTS values updated to 20 MHz already. RTL peripherals have no compile-time clock constants. |
| CLINT MMIO layout | `clint_wb.sv:7–11` | ACLINT-correct from the previous fix sprint. Unaffected by clock change. |
| PLIC contexts / wiring | `plic_pkg.sv`, `soc_top.sv:1629–1651` | Already fixed (NUM_CONTEXTS=2, `m_external_irq`/`s_external_irq` plumbed). Unaffected by clock change. |
| SATP WARL clamp | `csr_file.sv` SATP write block | Already fixed. Independent of clock. |

---

## Summary Table

| # | Severity | File | Issue | Fix Complexity |
|---|----------|------|-------|---------------|
| A | **HIGH** | `src/soc/uncore/clint/clint_wb.sv:41–49` | mtime prescaler hardcoded `÷5` (assumes 50 MHz); at 20 MHz core mtime ticks at 4 MHz, OS expects 10 MHz | Low — change to `÷2`, or parameterise |
| B | **HIGH** (FPGA only) | `retime_50mhz.tcl`, `run_impl_50mhz.tcl`, `run_synth_then_impl_50mhz.tcl` | PLL ratio fixed at `2/13` (50 MHz from 325 MHz) | Low — add `*_20mhz.tcl` with `4/65` |

Both fixes are independent and can land in any order. Issue A is the only one that affects the OS image's correctness on real hardware; Issue B is purely a build-flow change.

---

## Deploy Artifacts (current 20 MHz OS image)

All in `tmp-glibc/deploy/images/my-soc/` — see `CLAUDE.md` "Deploy Artifacts" for the full table. Quick reference:

| File | Load address | Status |
|---|---|---|
| `fw_jump.bin` | `0x80000000` | unchanged from 50 MHz build |
| `Image-initramfs-my-soc.bin` | `0x80200000` | unchanged from 50 MHz build |
| `my-soc-custom.dtb` | `0x87F00000` | **regenerated** for 20 MHz UART/SPI/I2C/PWM |
| `fw_jump.mem` / `linux_payload.mem` / `my-soc_dtb.mem` | same as above | DTB `.mem` regenerated; firmware/kernel `.mem` unchanged |

CPU reset state: `PC = 0x80000000`, `a0 = 0`, `a1 = 0x87F00000`.
