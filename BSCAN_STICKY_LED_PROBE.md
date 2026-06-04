# Sticky-LED Probe — silicon-truth debug build for the USER3 DMI request

**Purpose:** make the invisible, one-cycle internal DMI-request signals readable as
**onboard LEDs**, so we can see on real silicon how far a DMI request propagates
before it dies — without sim (which has false-passed 3×) and without the
OpenOCD/Vivado cable conflict.

This is a **throwaway debug build**, gated behind a define so it can't affect
normal builds. Strip it once the request path is fixed.

Context: `BSCAN_ONBOARD_JTAG_FINDINGS.md`. Three capture-clock variants gave
byte-identical silicon failure (`dmcontrol=0x0`), proving the `dtmcs_r` clock
edge is **not** the bug. This probe localizes the real break point in one build.

---

## How it works

A **sticky flag** is a set-only flip-flop: once its event fires even for a single
cycle, the bit latches to `1` and stays there, so a fleeting ~37 ns pulse becomes
a steady LED. Run OpenOCD once (it issues the DMI writes/reads), then read the
board: **lit = that event fired on real silicon; dark = it never did.**

---

## 1. Reusable sticky module

```verilog
// Set-only latch: flag goes 1 on first `ev`, holds until `clr`.
module sticky_flag (
    input  wire clk,    // sample in the SOURCE signal's own clock domain
    input  wire clr,    // active-high clear / re-arm
    input  wire ev,     // event (level or pulse >= 1 clk wide)
    output reg  flag
);
    always @(posedge clk) begin
        if (clr)     flag <= 1'b0;
        else if (ev) flag <= 1'b1;
    end
endmodule
```

## 2. Probe points (one LED each) — follow the request downstream

Instantiate one `sticky_flag` per row, **clocked in that signal's native domain**,
then drive the LED from its `flag`.

| LED | Sticky event | Clock domain | Lit means |
|---|---|---|---|
| LD0 | `dtmcs_r` loaded with a non-nop op (`op != 2'b00`) | JTAG/UPDATE | UPDATE capture latched a real request |
| LD1 | `wr_en \| rd_en` | JTAG | request decoded in the JTAG domain |
| LD2 | `req_tgl` changed (XOR vs its delayed copy) | JTAG | CDC handoff was initiated |
| LD3 | `dmi_reg_en` | core_clk | core_clk side received the enable |
| LD4 | DM `dmi_req`/`valid` asserted | core_clk | the DM actually saw the request |

> CDC note: each `sticky_flag` samples in its source's own domain — correct by
> construction. The `flag` outputs are static levels after they set, so driving
> LEDs from them across domains needs no synchronizer (an LED can't see
> metastability). If you prefer, drop a 2-FF sync on each `flag` into whatever
> clock drives the LED port; not required.

For LD2 (a toggle, not a pulse), detect change:
```verilog
reg req_tgl_d;
always @(posedge jtag_clk) req_tgl_d <= req_tgl;
wire req_tgl_evt = req_tgl ^ req_tgl_d;
```

## 3. Top-level wiring (gated behind a define)

```verilog
`ifdef BSCAN_LED_DEBUG
    wire [4:0] dbg;
    sticky_flag u_p0 (.clk(jtag_clk), .clr(dbg_clr), .ev(dtmcs_r[1:0] != 2'b00), .flag(dbg[0]));
    sticky_flag u_p1 (.clk(jtag_clk), .clr(dbg_clr), .ev(wr_en | rd_en),          .flag(dbg[1]));
    sticky_flag u_p2 (.clk(jtag_clk), .clr(dbg_clr), .ev(req_tgl_evt),            .flag(dbg[2]));
    sticky_flag u_p3 (.clk(core_clk), .clr(dbg_clr), .ev(dmi_reg_en),             .flag(dbg[3]));
    sticky_flag u_p4 (.clk(core_clk), .clr(dbg_clr), .ev(dm_dmi_req),             .flag(dbg[4]));
    assign LED[4:0] = dbg;          // override normal LED driver in this build only
`endif
```

- `jtag_clk` = whatever clock the bscan_tap shift/update logic already uses
  (DRCK-derived / TCK). If a signal has no convenient free-running clock in that
  domain, sample it in `core_clk` instead — the JTAG pulse (≥66 ns at 15 MHz) is
  wider than a `core_clk` period (~37 ns), so it won't be missed.
- If `LED[15:0]` is already driven by a peripheral (GPIO), **override it only
  under `BSCAN_LED_DEBUG`** as shown; leave the normal path for production builds.
- `dbg_clr` = re-arm. Tie to the existing reset button, e.g. the Nexys A7
  `CPU_RESETN` (pin **C12**, active-low → `dbg_clr = ~CPU_RESETN`). Reprogramming
  also clears everything, so a fresh program + scan always starts clean.

## 4. LED pin constraints (Nexys A7-100T — already in the Digilent master XDC)

If not already present, add (LVCMOS33):
```tcl
set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS33} [get_ports {LED[0]}]
set_property -dict {PACKAGE_PIN K15 IOSTANDARD LVCMOS33} [get_ports {LED[1]}]
set_property -dict {PACKAGE_PIN J13 IOSTANDARD LVCMOS33} [get_ports {LED[2]}]
set_property -dict {PACKAGE_PIN N14 IOSTANDARD LVCMOS33} [get_ports {LED[3]}]
set_property -dict {PACKAGE_PIN R18 IOSTANDARD LVCMOS33} [get_ports {LED[4]}]
```
(LD0=H17, LD1=K15, LD2=J13, LD3=N14, LD4=R18. Full set LD5..LD15:
V17 U17 U16 V16 T15 U14 T16 V15 V14 V12 V11.)

---

## 5. Run / read / interpret (on the bring-up PC)

```bash
# program the LED-probe build, release cable, poke DMI:
#   (Vivado batch program → pkill -9 -x hw_server →)
openocd -f cfg/onboard_ftdi.cfg -f cfg/debug_bscan.cfg -c "init; scan_chain; halt; exit"
# OpenOCD will still report dmcontrol=0x0 — that's fine; we're reading LEDs now.
```

Then **look at the board.** The **last lit LED is where the request dies:**

| LED pattern | Diagnosis |
|---|---|
| LD0 dark | UPDATE capture never latches a real op → bit-field slice / op-decode bug in the shift→update register. (Capture-clock already ruled out.) |
| LD0 lit, LD1 dark | op latched but `wr_en`/`rd_en` decode wrong. |
| LD1 lit, LD2 dark | request decoded but `req_tgl` never toggles → toggle-generator bug. |
| LD2 lit, LD3 dark | CDC handoff broken → `req_tgl` → core_clk edge-detect (`dmi_reg_en`) not firing. |
| LD3 lit, LD4 dark | enable reaches core_clk but never asserted to the DM → wiring to DM `dmi_req`. |
| LD4 lit, `dmcontrol` still 0 | DM sees the request but the write doesn't stick → DM-side / addr-data / `dmactive` logic. |

One build collapses the entire remaining suspect list to a single stage — that's
the point. Once located and fixed, drop `BSCAN_LED_DEBUG` and restore the normal
LED driver.

## Notes

- Signal names (`dtmcs_r`, `wr_en`, `rd_en`, `req_tgl`, `dmi_reg_en`,
  `dm_dmi_req`) are from the findings doc / your earlier netlist confirmation —
  map to the exact nets in `bscan_tap.sv` / `debug_top.sv`.
- Keep it behind `BSCAN_LED_DEBUG` and out of the production fileset.
- The bring-up loop is unchanged: send the `.bit`, it gets programmed and the
  scan run, and the LED pattern is read back here.
