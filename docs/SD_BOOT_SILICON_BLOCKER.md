# SD boot blocked on silicon: SPI2 register writes do not take effect

**Date:** 2026-10-01
**Bitstream:** `src/out_bootrom/soc_top_synth_wrapper_y2.bit`, md5 `a722516ba7d6dbf5119f50247a6537ec`
**Status:** stage 0 hangs on the board. Reproducible. **Pre-existing defect, not caused by the SD work.**

## Symptom

Stage 0 hangs in `xwait`, the SPSR poll inside `spi_xfer`:

```
pc        = 0xfffff1e4      <- xwait  (spi_xfer at 0x1dc, xwait at 0x1e0)
mcause    = 0               <- NO TRAP
RGPIO_OUT = 0x00000000      <- progress code never written
SPCR      = 0x10            <- SPE off; this is simple_spi's RESET value
SPSR      = 0x05            <- RFEMPTY|WFEMPTY, idle, consistent with SPE off
```

Stage 0 **is** executing from the ROM: the PC is inside `xwait`, which can only be reached after
the SPCR/SPER/GPIO/SS stores and a call into `spi_xfer`. It wrote SPDR and is waiting for a byte
that can never arrive, because SPE was never set. Same PC after a fresh reprogram.

## Measured scope

| Access | Result |
|---|---|
| DRAM write (AXI -> MIG), `0x80300000` | **works** -- `0xdeadbeef` read back |
| Peripheral **reads** (UART LSR `0x60`, SPCR `0x10`, LCR `0x03`) | **work** |
| Peripheral **writes** -- SPI2 SPCR/SPER/SPSS, GPIO RGPIO_OUT, UART LCR | **fail** |
| ...32-bit `sw` | fail |
| ...byte-width | fail |
| ...from the core | fail |
| ...from the debug module | fail |

So the Wishbone **read** path works and DRAM works; only peripheral **writes** fail. Not a
byte-lane problem (byte writes fail identically) and not a define mismatch (see below).

## Ruled out

- **The cleanup.** `diff` of `soc_top.sv` against `soc_top.sv.bak_cleanup` shows only the dead
  imem chain and two declarations removed. The hw071 bridge block is byte-identical.
- **Define mismatch between sim and FPGA.** Only 5 of 115 differ, all clock/JTAG:
  `BSCAN_UPDATE_FIX`, `CORE_CLK_MMCM`, `CORE_CLK_MMCM_FBBUF_OFF`, `GIVEUP_DETECT`,
  `USE_FPGA_JTAG`. None touches the datapath.
- **An `ifdef` bypassing the fix.** There is exactly one assignment to `wb_m2s_io_stb`/`_dat`/`_adr`
  and it uses the held (`bridge_wb_*_eff`) signals. No alternate path.
- **Wrong ROM contents.** The PC matches the assembled `xwait` offset exactly.

## Strong lead: the hw071 fix may be sim-only

`soc_top.sv` (around the `bridge_wb_stb_held_q` block) documents **exactly this symptom**:

> ROOT CAUSE: the axi2wb bridge (aximwr2wbsp / aximrd2wbsp) is a *pipelined* WISHBONE master.
> With `i_wb_stall` tied to 0 it asserts STB for exactly ONE cycle (T1), then drops STB on T2
> while holding CYC until the slave ACKs; it also overwrites `o_wb_data` with 0 on T2. The
> OpenCores `i2c_master_top` and `simple_spi` are *classic* WB slaves that assert ACK one cycle
> AFTER they see STB and COMMIT the access ON that ACK cycle (T2) ... By T2 the bridge has
> dropped STB and zeroed the data, so the i2c write latches 0x00 and **the spi FIFO-load enable
> never fires (TX byte lost, SPSR.SPIF never sets, the driver's poll hangs)**. uart16550 is
> immune ... which is exactly why UART/GPIO/PTC/CLINT pass while I2C/SPI fail.

Every observed symptom matches, including the hang location. The fix is present in the RTL, but
its validation claim is **"Verilator-proven: perif_i2c_cfg and perif_spi_tx_test both PASS"** --
it does **not** claim silicon validation.

**Hypothesis: hw071 works in simulation but not on silicon.** That would make SPI2 writes broken
on hardware for as long as the fix has existed. Nothing would have noticed, because the Linux
boot flow never touches SPI2 -- it is reached for the first time by this SD work.

Two observations that do not fit cleanly and need explaining:
- The note says **GPIO passes**, but `RGPIO_OUT` writes also failed here. If GPIO genuinely fails
  too, the problem is broader than hw071's classic-WB scope.
- `UART LCR` went `0x03 -> 0x00` on a write of `0x83`: the transaction landed but the data was
  zero. That is precisely the "bridge zeroes `o_wb_data` on T2" signature, and the note claims
  UART is immune to it.

So hw071 is the best lead but not yet a complete explanation.

## Why simulation missed it

Verilator says all of this works -- the PMA regression wrote GPIO and read back `0x200`, and the
full SD chain (stage 0 + stage 1 + card model) passed end to end. This is a genuine
**sim/silicon divergence**, the category the board test exists to catch.

Note also that the earlier gate-1 silicon pass does **not** contradict this: that program did
`sw` to RGPIO_OUT, but only the marker registers were verified afterwards, never RGPIO_OUT
itself. MMIO writes were never actually confirmed on silicon.

## Suggested next steps

1. **Confirm the scope on hardware with the last known-good bitstream** (`out_c2fix12`, which
   boots Linux). If SPI2/GPIO writes fail there too, the defect long predates this work and the
   SD effort simply exposed it first.
2. **Scope/ILA the Wishbone bus** during a single SPI2 register write: capture
   `wb_m2s_io_{cyc,stb,we,adr,dat,sel}` and `wb_s2m_io_ack`. The note's T1/T2 story predicts STB
   high for one cycle with correct data, then data zeroed. An ILA settles it in one run.
3. **Re-examine the STB-hold adapter for a silicon-only failure mode** -- a timing or
   reset-domain issue that zero-delay simulation cannot show.
4. If it proves intractable, a **bit-banged SPI over GPIO** would sidestep `simple_spi` entirely:
   GPIO writes would still need to work, so step 1 must come first.

Stage 0 and stage 1 are themselves fully verified in simulation and are not implicated.
