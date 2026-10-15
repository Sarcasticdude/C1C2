# bitstream/ — FPGA images that boot Linux

## `concordia2_axku5_m100_dma_882d5bdb.bit` — Alinx AXKU5 (xcku5p), 100 MHz, with the DMA

| | |
|---|---|
| md5 | `882d5bdb13906df24b73b3fd55a3d433` |
| Built from | `wrap_axku5_m100_bp_dma.tcl` (branch `dma-integration`) |
| Timing | WNS **+0.002 ns** setup at 100 MHz; hold −0.244 ns reported, which includes 0.30 ns injected uncertainty |
| Boot | 100 MHz card images (`../README.md`, Booting) with `stage1/stage1-100m-dma.bin`; login 85.6 s after stage 1 |

## Nexys A7 Linux image

`concordia2_linux_130b5ddb.bit` — Nexys A7-100T (XC7A100T).

| | |
|---|---|
| md5 | `130b5ddbd72180bda1ab65708df76e48` |
| Built from | `wrap_c2fix12.tcl` → `build_c2fix12.sh` |
| Timing | WNS **+1.316 ns** setup; hold −0.041 ns reported, which includes 0.30 ns injected uncertainty, so true slack is **+0.259 ns** |
| Core | RV64IMAC, `misa = 0x8000_0000_0014_1105`, Sv39 |

Verified on this bitstream: Linux boots to a root login with **zero** kernel faults
(`panic_on_warn=1` armed); ACT 310/312 PASS / 0 TIMEOUT; riscv-tests 109/114 (5 N/A);
riscv-dv 13/13 MATCH; CoreMark 3/3 reference CRCs; Dhrystone 18/18; xv6 to shell.

The two failing ACT tests are `InterruptsS` / `InterruptsSSm`, which cannot pass here: the Sail
reference injects no external interrupt on this platform.

Rebuild: `./build_c2fix12.sh` (Vivado 2018.2, ~75 min). The build script cross-checks every
`set ::FLAG` in the wrap against Vivado's resolved `verilog_define` list and **fails** if a
critical define did not reach the netlist — a define without a matching `lappend` line in
`run_synthesis_y2.tcl` is otherwise dropped silently.

Programming and boot: [`../LINUX_BRINGUP_GUIDE.md`](../LINUX_BRINGUP_GUIDE.md)
