# Enabling onboard FT2232H JTAG via the existing BSCAN bridge

**Goal:** reach the RISC-V Debug Module over the Nexys A7's **onboard FT2232H**
(Xilinx config TAP, IDCODE `0x13631093`, irlen 6) instead of the external FT232R
on the Pmod pins. At 15 MHz MPSSE this is ~50× faster than FT232R bitbang, so
the 36 MB Linux image load drops from 20–60 min to a few minutes.

> **This plan supersedes the bitstream-only "BSCAN tunnel" handoff.** That spec
> was written without RTL access and is wrong in its central recommendation.
> This document is grounded in the actual RTL (`src/soc/debug/bscan_tap.sv`,
> `debug_top.sv`, `soc_top.sv`, `soc_top_synth_wrapper.sv`, `pin-assignment.xdc`,
> `run_synthesis_y2.tcl`). Corrections vs. that spec are called out at the end.

---

## 0. The key fact: the bridge already exists

`src/soc/debug/bscan_tap.sv` (Western-Digital/SweRV style) is **already written**
and **already instantiated** in `debug_top.sv` under `` `ifdef USE_FPGA_JTAG ``.
We do **not** need to port SiFive's `fpga-shells` tunnel, and we must **not**
drive it with `riscv use_bscan_tunnel` — that is a different, incompatible
protocol.

`bscan_tap.sv` is **direct USER-register mapping**: it instantiates three
`BSCANE2` primitives and exposes IDCODE / DMI / DTMCS as separate BSCAN
user data registers on the Xilinx config TAP.

| `BSCANE2 JTAG_CHAIN` | 7-series USER instr | IR opcode (irlen 6) | Function |
|---|---|---|---|
| `JTAG_CHAIN(2)` | USER2 | **0x03** | IDCODE — returns `{jtag_id, 1'b1}`; `jtag_id` is tied `0` → reads `0x00000001` |
| `JTAG_CHAIN(3)` | USER3 | **0x22** | **DMI** — 41-bit `{addr[6:0], wdata[31:0], wr_en, rd_en}`; capture returns `{rdata[31:0], rd_status[1:0]}` |
| `JTAG_CHAIN(4)` | USER4 | **0x23** | **DTMCS** — `version=1`, `abits=AWIDTH=7`, dmihardreset at bit 17 |

Verified properties (read from the RTL):

- **DMI op encoding matches the RISC-V Debug Spec.** The register's two LSBs are
  `{wr_en, rd_en}`; OpenOCD sends op `10`=write → `wr_en=1`, op `01`=read →
  `rd_en=1`. No remap needed.
- **DTMCS reports version 1, abits 7** (`debug_top` ties `.version(4'd1)`,
  `AWIDTH=7`) — a stock RISC-V DTM as far as OpenOCD is concerned.
- **The CDC is inside `bscan_tap.sv`**, not the Y2 `axi_cdc`. The `rden/wren`
  3-FF synchronizer + edge-detect crosses the BSCAN-TCK enable into the DM
  clock domain; the `dtmcs_r` address/data bus crosses as stable data captured
  on BSCAN `UPDATE`.
- **Clock domain:** `debug_top.clk_i` ← `soc_top.clk` ← wrapper `core_clk`
  (~27.083 MHz). So the JTAG CDC is **BSCANE2 DRCK/TCK (≤15 MHz) ↔ core_clk**.

Under `USE_FPGA_JTAG`, `debug_top` selects `bscan_tap` and **drops** the soft
`dtm` and the Pmod ports. One DTM into one DMI — no mux, no two-DTM hazard.
The external FT232R path is abandoned (that's the intent).

---

## 1. RTL / XDC / synth changes

All changes are gated by `` `define USE_FPGA_JTAG `` so the simulation and
soft-DTM/Pmod flows are untouched (see §3 for why sim must stay on the soft DTM).

### 1.1 Add `bscan_tap.sv` to the synth source list  — **required, currently missing**

`bscan_tap.sv` is **not** read by `run_synthesis_y2.tcl` today. Add it next to
the other debug reads (around line 242–244):

```tcl
read_verilog -sv $SOC_DIR/debug/debug_pkg.sv     ;# already present
...
read_verilog -sv $SOC_DIR/debug/dtm.sv           ;# already present
read_verilog -sv $SOC_DIR/debug/dm.sv            ;# already present
read_verilog -sv $SOC_DIR/debug/debug_top.sv     ;# already present
read_verilog -sv $SOC_DIR/debug/bscan_tap.sv     ;# <-- ADD THIS
```

Pass the define to synth (in `run_synthesis_y2.tcl`'s `synth_design`/`read`
defines, however the script threads Verilog defines — e.g. a
`-verilog_define USE_FPGA_JTAG` on `synth_design`, or add it to the `read_verilog`
`-d` list). BSCANE2 is a Xilinx `unisim` primitive — Vivado synth resolves it
automatically; no extra library include is needed.

### 1.2 Gate the dead Pmod ports — **the bitstream-only spec missed this; it will not build without it**

`soc_top.sv` already removes `tck_i/tms_i/tdi_i/tdo_o` under
`` `ifndef USE_FPGA_JTAG `` (port decls at lines ~35–40; `debug_top`
instantiation connects them under the same guard). But the wrapper still
declares and wires them, so `USE_FPGA_JTAG` builds break with
"port does not exist on `soc_top`".

In **`src/soc_top_synth_wrapper.sv`**, wrap both the port declarations
(lines ~22–25) **and** the `soc_top` instantiation connections (lines ~164–167)
in the same guard:

```systemverilog
module soc_top_synth_wrapper (
    ...
`ifndef USE_FPGA_JTAG
    input  logic tck_i,
    input  logic tdi_i,
    input  logic tms_i,
    output logic tdo_o,
`endif
    ...
);
    ...
    soc_top ... (
        ...
`ifndef USE_FPGA_JTAG
        .tck_i (tck_i),
        .tdi_i (tdi_i),
        .tms_i (tms_i),
        .tdo_o (tdo_o),
`endif
        ...
    );
```

### 1.3 Remove the Pmod JTAG lines from `pin-assignment.xdc` for the BSCAN build

XDC cannot be `` `ifdef ``'d. Under `USE_FPGA_JTAG` the ports `tck_i/tms_i/tdi_i/
tdo_o` no longer exist, so the constraints referencing them error out. Maintain
a **BSCAN variant of the XDC** (or comment these lines) that drops:

- `set_property PACKAGE_PIN F16 ... tck_i` (and its `create_clock -name
  tck_clk_pin` + `set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets tck_i_IBUF]`)
- `set_property PACKAGE_PIN C17 ... tdi_i`
- `set_property PACKAGE_PIN E18 ... tms_i`
- `set_property PACKAGE_PIN G17 ... tdo_o`

Cleanest: keep `pin-assignment.xdc` for the Pmod build and add
`pin-assignment-bscan.xdc` (identical minus the JTAG block) selected by the
synth script when `USE_FPGA_JTAG` is set. BSCANE2 itself needs **no** pin
constraints — it attaches to the dedicated config TAP automatically.

### 1.4 Add the BSCAN ↔ core_clk CDC timing constraints  — **required**

The Y2 `axi_cdc` constraints do **not** cover this path. Add to the BSCAN XDC
(or the impl script after `link_design`):

```tcl
# BSCANE2 generates its own DRCK/TCK clock objects automatically. Treat the
# BSCAN JTAG clock domain as asynchronous to core_clk (the DM clock).
set_clock_groups -asynchronous \
    -group [get_clocks -include_generated_clocks core_clk] \
    -group [get_clocks -of_objects [get_pins -hier -filter {NAME =~ *BSCANE2*/DRCK}]]

# Stable-data crossing: bscan_tap captures addr/wdata into *_r on BSCAN UPDATE
# (TCK domain) and the DM reads it in core_clk after the synchronized enable.
# Bound it so it isn't timed as a synchronous path.
set_max_delay -datapath_only \
    -from [get_cells -hier -filter {NAME =~ *debug_top_inst*tap_u*dtmcs_r*}] \
    -to   [get_clocks -include_generated_clocks core_clk] \
    [expr {1000.0/27.083}]   ;# ~36.9 ns (one core_clk period)
```

Adjust the cell-name globs to the post-synth hierarchy
(`soc_inst/debug_top_inst/tap_u/...`). Verify with
`report_clock_interaction` that the BSCAN↔core_clk pair is marked async after
constraints are applied.

### 1.5 Preserve the existing invariants (unaffected, but must survive the rebuild)

- DTB `timebase-frequency = 9027778`, `clock-frequency = 27083333`
- `no4lvl` / Sv39 boot args
- Y2 clock topology, MIG IDELAYCTRL refclk PLLE2, CLINT mod-3 prescaler

None of these interact with JTAG; just don't regress them when regenerating the
bitstream.

---

## 2. OpenOCD configuration

The adapter file `src/tb/config_files/onboard_ftdi.cfg` is **already correct**
for the FT2232H (driver `ftdi`, `0403:6010`, `channel 0`, `layout_init`,
`tdo_sample_edge falling`, 15 MHz). Its header comment ("NOT USABLE WITH THE
CURRENT BITSTREAM") becomes stale once the `USE_FPGA_JTAG` bitstream is loaded —
update that comment.

Create **`cfg/debug_bscan.cfg`** (replaces `debug.cfg` for the onboard path):

```tcl
# Onboard FT2232H -> Xilinx config TAP -> bscan_tap.sv -> RISC-V DM.
# Pair with onboard_ftdi.cfg:  openocd -f onboard_ftdi.cfg -f debug_bscan.cfg

set _CHIPNAME xc7
jtag newtap $_CHIPNAME tap -irlen 6 -expected-id 0x13631093
target create $_CHIPNAME.cpu riscv -chain-position $_CHIPNAME.tap

# Direct BSCAN USER-register mapping — matches bscan_tap.sv JTAG_CHAIN 3/4.
# (NOT a tunnel: do NOT call `riscv use_bscan_tunnel`.)
riscv set_ir dmi   0x22      ;# USER3  -> DMI   (addr+wdata+op)
riscv set_ir dtmcs 0x23      ;# USER4  -> DTMCS (version/abits)
# Do NOT override `riscv set_ir idcode`: bscan_tap's USER2 idcode reads
# 0x00000001 (jtag_id tied 0); the real TAP IDCODE 0x13631093 is read
# natively by the Xilinx config TAP and validated by -expected-id above.

riscv set_mem_access abstract
riscv set_command_timeout_sec 100
riscv set_reset_timeout_sec 100
```

Run:

```bash
# Close Vivado Hardware Manager first — it shares the same FT2232H.
openocd -f cfg/onboard_ftdi.cfg -f cfg/debug_bscan.cfg
```

**Matched-pair rule:** the OpenOCD `set_ir dmi/dtmcs` opcodes (0x22/0x23) must
match the `BSCANE2 JTAG_CHAIN` values in `bscan_tap.sv` (3/4). If they disagree
you get `Unsupported DTM version`. These are fixed 7-series USER opcodes:
USER1=0x02, USER2=0x03, USER3=0x22, USER4=0x23.

---

## 3. Verification

**Verilator cannot elaborate `BSCANE2`** (it's a Xilinx unisim primitive). So:

- Keep `USE_FPGA_JTAG` **undefined in simulation.** The Verilator SoC-level JTAG
  test (`make -f verilator.mk jtag_soc`) and the unit test (`make -f
  verilator.mk jtag`) continue to exercise the **soft `dtm`** path. The DM and
  DMI logic downstream of the TAP are identical between the two front-ends, so
  this still covers everything except the BSCANE2 front-end itself.
- Verify the BSCAN front-end either in **Vivado `xsim`** (with `unisims`
  compiled, driving the config TAP), or **on hardware**.

### On-hardware success criteria

```bash
openocd -f cfg/onboard_ftdi.cfg -f cfg/debug_bscan.cfg \
        -c "init; scan_chain; halt; exit"
```

- `scan_chain` shows `tap/device found: 0x13631093`, irlen 6 (the Xilinx TAP).
- OpenOCD prints `Examined RISC-V core; XLEN=64; hart 0; misa=...`.
- `datacount`/`progbufsize`: expect `datacount=2`, **`progbufsize=0`** — note
  `dm.sv` implements abstract reg/mem access only, **no program buffer**, so
  this differs from generic SiFive sample output. Memory access uses
  `riscv set_mem_access abstract` (already set).
- The existing `boot_load.gdb` flow then works over the onboard cable at ~15 MHz.

---

## 4. Step-by-step checklist

1. [ ] `run_synthesis_y2.tcl`: add `read_verilog -sv $SOC_DIR/debug/bscan_tap.sv`.
2. [ ] `run_synthesis_y2.tcl`: pass `USE_FPGA_JTAG` Verilog define to synth.
3. [ ] `soc_top_synth_wrapper.sv`: gate the 4 Pmod port decls + 4 connections under `` `ifndef USE_FPGA_JTAG ``.
4. [ ] Create `pin-assignment-bscan.xdc` (= `pin-assignment.xdc` minus the JTAG pin block + tck create_clock/CDR lines); have the synth script read it under `USE_FPGA_JTAG`.
5. [ ] Add BSCAN↔core_clk `set_clock_groups -asynchronous` + `set_max_delay` (§1.4).
6. [ ] Regenerate the bitstream (synth → impl → write_bitstream). Confirm no JTAG-port DRC, BSCAN clock created, async clock group present.
7. [ ] Create `cfg/debug_bscan.cfg` (§2); update `onboard_ftdi.cfg` stale comment.
8. [ ] Load bitstream; `openocd -f onboard_ftdi.cfg -f debug_bscan.cfg -c "init; scan_chain; halt; exit"`; confirm §3 criteria.
9. [ ] Run `boot_load.gdb` over onboard cable; confirm OpenSBI banner + fast load.
10. [ ] (Optional) Keep the soft-DTM Pmod build available by simply not defining `USE_FPGA_JTAG` — both flows coexist via the `ifdef`.

---

## 5. Corrections vs. the bitstream-only handoff spec

| Their claim | Verdict | Correction |
|---|---|---|
| "Port SiFive `fpga-shells` tunnel into the RTL" | ❌ wrong | `bscan_tap.sv` already exists; it's direct-mapping, not a tunnel. Don't add a tunnel. |
| "`riscv use_bscan_tunnel 5 1`" | ❌ wrong | Use `riscv set_ir dmi 0x22 / dtmcs 0x23`. No tunnel command. |
| "§11.7 alt: `set_ir idcode 0x09, dtmcs 0x22, dmi 0x23`" | ⚠️ right approach, wrong opcodes | Correct = `dmi 0x22`, `dtmcs 0x23`; no `idcode` override. |
| "CDC handled by existing `_imac_cdc` infra" | ⚠️ misattributed | JTAG CDC is **inside `bscan_tap.sv`**; target the **BSCAN↔core_clk** crossing with new constraints. |
| "BSCANE2 needs no pin constraints; Vivado auto-creates its clock" | ✅ correct | — |
| "Drop Pmod path; one DTM into one DMI; don't run two DTMs" | ✅ correct | The `` `ifdef `` already enforces this automatically. |
| "Preserve DTB/clock invariants" | ✅ correct | — |
| (not mentioned) add `bscan_tap.sv` to synth reads | ➕ missed | Required — it's absent from `run_synthesis_y2.tcl`. |
| (not mentioned) gate wrapper Pmod ports + XDC | ➕ missed | Required — build fails otherwise. |
| (not mentioned) Verilator can't sim BSCANE2 | ➕ missed | Keep sim on the soft DTM; verify BSCAN in xsim/HW. |

---

## 6. Source-of-truth references

- `src/soc/debug/bscan_tap.sv` — the 3× `BSCANE2` bridge (JTAG_CHAIN 2/3/4).
- `src/soc/debug/debug_top.sv` — `` `ifdef USE_FPGA_JTAG `` selects `bscan_tap`,
  `` `ifndef `` selects soft `dtm` + Pmod ports.
- `src/soc/debug/dm.sv` — Debug Module (abstract reg/mem access; no progbuf).
- `src/soc/soc_top.sv` — JTAG ports gated `` `ifndef USE_FPGA_JTAG `` (~lines 35–40);
  `debug_top` on `clk` = `core_clk`.
- `src/soc_top_synth_wrapper.sv` — `core_clk` generation (BUFG ÷3); `soc_top`
  `.clk(core_clk)`; ungated Pmod ports/connections that must be gated.
- `src/soc/pin-assignment.xdc` — JTAG pin block (TCK=F16/JB2, TMS=E18/JA3,
  TDI=C17/JA1, TDO=G17/JA4) to drop for the BSCAN build.
- `run_synthesis_y2.tcl` — synth source reads (add `bscan_tap.sv` + the define).
- `FPGA_BOOT_GUIDE.md` §11.7 — original (RTL-blind) BSCAN sketch this supersedes.
