# BSCAN Onboard JTAG — On-Hardware Bring-Up Findings

**Date:** 2026-06-03
**Board:** Nexys A7-100T, Concordia-2 Y2 SoC
**Bitstream:** `soc_top_synth_wrapper_y2.bit` (BSCANE2 build, 3,825,906 bytes, programmed via Vivado 2018.2 HW server — `End of startup status: HIGH`)
**Adapter:** onboard FT2232H (Digilent `0403:6010`), MPSSE @ 15 MHz
**Configs:** `cfg/onboard_ftdi.cfg` + `cfg/debug_bscan.cfg`
**Tooling:** riscv-openocd 0.12.0 (riscv + ftdi)

> Companion to `BSCAN_ONBOARD_JTAG_PLAN.md`. This records the result of the
> first on-silicon scan of the onboard BSCANE2 JTAG path.

---

## Summary

The onboard JTAG path is **half-up**. JTAG transport, the Xilinx config TAP, the
BSCANE2 bridge, and the **DTMCS** register (USER4) all work correctly. The
**DMI** register path (USER3) does not exchange data with the Debug Module, so
the DM never activates. The failure is **structural** (clock-rate independent),
isolated to the DMI→DM side. No OpenOCD config change can fix it; it is an RTL
connectivity bug.

This supersedes the earlier external FT232R path, which was abandoned: every
FT232R module on hand was a counterfeit (`EFTDI`-marked, shared serial
`A5069RR4`, latency-timer `EPIPE`) that cannot do bitbang JTAG. The onboard
FT2232H is genuine and works cleanly.

---

## ✅ Confirmed working

| Layer | Evidence |
|---|---|
| FT2232H MPSSE transport @ 15 MHz | clean, no `LIBUSB_ERROR_PIPE`, no garbage |
| Xilinx config TAP | `tap/device found: 0x13631093` (mfg Xilinx), irlen 6, validated by `-expected-id` |
| BSCANE2 bridge + USER4 (`dtmcs` = 0x23) | `DTMCS: 0x0 -> 0x71` → `version=1, abits=7, dmistat=0, idle=0` |
| `dmi`/`dtmcs` IR mapping in cfg | proven correct by the valid DTMCS read; do **not** swap |

Because DTMCS reads back a textbook value (`0x71`), the entire JTAG-domain half
of the design is good: Xilinx TAP, BSCANE2 USER-chain decode, the 41-bit DMI
shift framing, and the OpenOCD config.

---

## ❌ The fault — DMI path (USER3 = `0x22`) only

Verbose (`-d3`) trace of `init`:

```
DTMCS: 0x0 -> 0x71
  abits=7  version=1  dmistat=0  idle=0
41b w 00000000 @10 -> + 00000000 @00; 0i
41b w 00000001 @10 -> + 00000000 @00; 0i     ; write dmactive=1 to dmcontrol(0x10)
41b w 07ffffc1 @10 -> + 00000000 @00; 0i     ; dmactive + hartsel probe
41b r          @10 -> + 00000000 @00; 0i     ; readback dmcontrol → 0
Error: Debug Module did not become active. dmcontrol=0x0
```

- DMI shift length correct: **41 bits** = abits(7) + data(32) + op(2).
- Bridge reports op status = **success** (`+`) but **data is always `0`**.
- `dmcontrol.dmactive` write never sticks → readback `0`.

### Clock-rate independence (rules out CDC metastability)

| Adapter speed | Result |
|---|---|
| 15000 kHz | TAP found; `dmcontrol=0x0` |
| 3000 kHz | TAP found; `dmcontrol=0x0` |
| 1000 kHz | TAP found; `dmcontrol=0x0` |
| 100 kHz | TAP found; `dmcontrol=0x0` |

Identical at every speed → **not** a DRCK-domain timing / metastability bug.
The fault is structural.

### Follow-up: explicit 1 MHz clock-drop test (RTL-requested)

The RTL side predicted that lowering `adapter speed 15000 → 1000` in
`onboard_ftdi.cfg` would make DMI respond (their "CDC, just slow the clock"
hypothesis). Tested by editing the cfg directly, with the applied clock
confirmed in the log:

```
Info : clock speed 1000 kHz
Info : JTAG tap: xc7.tap tap/device found: 0x13631093 ...
Error: Debug Module did not become active. dmcontrol=0x0
```

**Negative.** Still `dmcontrol=0x0` at 1 MHz, and the prior sweep already failed
at 100 kHz (150× slower than 15 MHz). Metastability / insufficient synchronizer
depth would clear long before 100 kHz. The clock-drop experiment is therefore
**falsified** — slowing TCK does not unblock DMI. cfg reverted to
`adapter speed 15000` (the validated transport speed; TAP + DTMCS are flawless
there and the DMI bug is speed-independent).

### Key tell: "success + zero", not "busy"

The `-d3` DMI reads return **op status = success (`+`) with data = `0`** — they do
*not* return busy (`0b11`) or time out. This distinguishes the failure mode:

- A hung **CDC req/ack handshake** would surface as busy → retries → busy-timeout.
- **Success + always-zero** is the signature of a DMI register that shifts
  correctly but never exchanges with the DM: `UPDATE` doesn't drive a DM request
  and/or `CAPTURE` loads a constant `0` instead of the DM's `rdata`, with the
  op-status field likely hardwired to `00`.

### Reconciliation with RTL-side input

- **DM-held-in-reset: ruled out.** RTL reports `debug_top`'s `.clk_i`/`.rst_i`
  are wired identically between the Pmod and BSCAN builds, and the Pmod DM came
  out of reset fine. Demoted from suspect #1.
- **CDC metastability: ruled out** by the speed sweep above.
- **Residue → structural `bscan_tap.sv` ↔ DM DMI wiring bug** on the USER3
  capture/update path. Note the Pmod build exercised the *same* downstream
  DMI/CDC logic successfully, so the regression is most likely in the new USER3
  register front-end, not the shared CDC below it.

### RTL-side confirmation checks

- After the USER3 `UPDATE` for a `dmcontrol` write, does the DM's DMI
  `req`/`valid` assert with the correct addr/data/op?
- On USER3 `CAPTURE`, is the shift register loaded from the DM's
  `dmi_rdata`/`resp`, or from a constant/zero?
- Is the USER3 readback op-status field hardwired to `00` (would explain
  "success" with no real transaction)?

---

## Diagnosis

DTMCS lives on the JTAG/DRCK side and works. The DMI register, which must
exchange request/response with the DM across into `core_clk`, returns
"success + zero" and never drives `dmactive`. Top suspects, in order:

1. **DM held in reset or unclocked.** If the DM's clock or reset/`ndmreset` net
   is not connected (or `core_clk` isn't toggling), `dmactive` can never set and
   all DMI reads are `0` — while DTMCS still works because it is JTAG-side. This
   single root cause explains every symptom. **Check first.**
2. **DMI read-data not captured into the USER3 shift register.** BSCANE2
   `CAPTURE` for chain 3 loads `0` instead of the DM's `dmi_resp`/rdata.
3. **DMI write `UPDATE` not driving a DM request.** The USER3 `UPDATE` event
   isn't latching {addr, data, op} / asserting the DMI request, so writes drop.
4. **Req/ack handshake structurally mis-wired** across JTAG↔`core_clk` (broken,
   not metastable) — every access completes as "success, 0".

## Suggested RTL checks

- Confirm the DM instance's `clock` and `reset`/`ndmreset` nets are connected and
  `core_clk` is toggling. (Cheapest, highest-value check.)
- In sim, drive the **exact USER3 sequence** OpenOCD issues for a `dmcontrol`
  write+read (CAPTURE → SHIFT 41b → UPDATE) and confirm the DM sees the request
  and the bridge captures `dmi_resp` back. `14/14` Verilator likely tested the
  bridge in isolation, not against the live DM's DMI handshake / clock domain.
- Verify `JTAG_CHAIN=3` (USER3) BSCANE2 is bound to the **DMI** register and that
  `CAPTURE` selects DM read-data, not a constant.

## OpenOCD side — no change needed

`cfg/debug_bscan.cfg` is correct: `dmi=0x22`, `dtmcs=0x23`, `irlen 6`,
`expected-id 0x13631093`, `riscv set_mem_access abstract`, no `use_bscan_tunnel`.
Confirmed by the valid DTMCS read. The fix is entirely in RTL.

---

## Reproduce

```bash
# 1. Program bitstream (Vivado batch; openFPGALoader not installed here).
#    Run from a writable dir — ~/concordia-boot/.Xil is root-owned from
#    earlier sudo-vivado runs.
cd /tmp/vivado_prog && /opt/Xilinx/Vivado/2018.2/bin/vivado -mode batch \
    -source ~/concordia-boot/program_fpga.tcl -nojournal -nolog

# 2. Release the onboard cable (Vivado leaves hw_server holding the FT2232H).
pkill -9 -x hw_server

# 3. Scan.
cd ~/concordia-boot
openocd -f cfg/onboard_ftdi.cfg -f cfg/debug_bscan.cfg \
        -c "init; scan_chain; halt; exit"

# Verbose DMI trace:
openocd -d3 -f cfg/onboard_ftdi.cfg -f cfg/debug_bscan.cfg -c "init; exit"
```

## State of the bring-up

- ✅ Counterfeit-FTDI / external-FT232R problem: resolved (abandoned for onboard).
- ✅ Onboard FT2232H JTAG transport + Xilinx TAP + BSCANE2 + DTMCS: working.
- 🔴 DMI→DM connectivity: USER3 request-latch bug, per above. **Blocks boot.**
- ⏸️ Image load / boot (`boot_load.gdb`): unchanged and adapter-agnostic; will
  run over the onboard cable (~50× faster than FT232R) once DMI is fixed.

---

## Fix log (USER3 request-latch bug)

The DMI failure is a series of refinements of the same root cause: the USER3
request register never latches on the real BSCANE2 primitive.

| Build (embedded .bit time) | Capture clock | xsim | Hardware | Notes |
|---|---|---|---|---|
| 15:27 (first BSCAN build) | `posedge TCK & UPDATE` | (stub) pass | ❌ `dmcontrol=0x0` | Verilator stub drove UPDATE across a rising TCK edge — false pass. |
| 18:43 | `negedge TCK & UPDATE` (`FDCE IS_C_INVERTED=1`) | 6/6 pass (real unisim) | ❌ byte-identical fail | Fix confirmed present in routed netlist (`req_tgl`/`tgl_sync`/`ack_tgl`/`ack_sync`, `BSCAN_UPDATE_FIX=1`). Inert: op-status `00` only because no request fires → `dmi_busy` never asserts. |
| 20:25 (v3) | `posedge UPDATE` | 6/6 pass | ❌ byte-identical fail | Canonical Xilinx idiom; netlist confirms `dtmcs_r` posedge-clocked by UPDATE net, 6 BSCAN clocks created + async-grouped, WNS +0.063/WHS +0.026. md5 `4e747c10…`. Still `dmcontrol=0x0`, identical trace. |

### Inference: the `dtmcs_r` capture-clock is NOT the bug

Three distinct capture-clock schemes (`posedge TCK & UPDATE`, `negedge TCK &
UPDATE`, `posedge UPDATE`) produced **byte-identical** silicon traces. Three
different values of one variable → zero output change ⟹ that variable is not the
cause. The fault is **upstream of / independent of** the UPDATE capture edge.

Already proven good: USER3 CAPTURE+SHIFT works (OpenOCD shifts a full 41 bits and
reads the DM `rdata`, legitimately 0). The dead link is **request issue**, not
readback. Re-pointed suspects (all independent of the `dtmcs_r` clock):

1. **Bit-field slicing of `{addr, wdata, op}`** from the shift register — wrong
   positions ⇒ `op` decodes as nop ⇒ `wr_en`/`rd_en` never assert. Top suspect.
2. `wr_en`/`rd_en` → `req_tgl` → core_clk edge-detect (`dmi_reg_en`) not pulsing.
3. SEL gating on the enable term.

### Make the request observable on silicon (sim can't)

xsim cannot validate TAP timing (unisim is a `glbl.JTAG_*` passthrough) — it has
false-passed three times. Get silicon truth instead:

- **Sticky "request fired" LED (do this next):** `if (wr_en|rd_en) fired<=1;` →
  on-board LED / spare Pmod pin. Run OpenOCD, read the board: lit = request fired
  on real silicon, dark = never fired. No cable conflict, binary answer. Mirror
  `req_tgl`/`dmi_reg_en` to more LEDs to localize where it dies.
- **Vivado ILA** on `dtmcs_r/wr_en/rd_en/req_tgl/dmi_reg_en` + DM `dmi_req` for
  full waveforms (caveat: shares the onboard FT2232H with OpenOCD — arm, then
  capture autonomously).

**Recommendation: next build is the sticky-LED probe, not another capture-clock
variant.**

\* **xsim cannot authoritatively validate this.** The unisim `BSCANE2` is a
passthrough of `glbl.JTAG_*`; a testbench only proves the bridge against its
*assumed* TAP timing, never silicon's UPDATE/TCK relationship. Both prior sims
passed and both builds were inert for this reason. **On-hardware retest is the
only authoritative gate.**

**Reset caveat for the `posedge UPDATE` build:** that FF updates only on UPDATE
edges — ensure BSCANE2 `RESET` (Test-Logic-Reset) still clears `dtmcs_r` and the
`req_tgl` bit so a TAP reset can't strand a stale half-toggle.

Reference (failed) build: `md5 277046256770dd41094dff85f824d3fa`, embedded build
`2026/06/03 18:43:12`, part `7a100tcsg324`.
