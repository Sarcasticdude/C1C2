# bitstream/ — FPGA images that boot Linux

## `concordia2_axku5_m150_sdnative_e97e02a8.bit` — AXKU5, 150.000 MHz, full features + DMA + native SD controller

| | |
|---|---|
| md5 | `e97e02a8` (full hash in `MANIFEST.md5`) |
| Built from | `wrap_axku5_m150_d11e.tcl`, branch `axku5-150m` at dcf6835 (RTL as of 8d8d09c, clean tree): placed and routed at 152.94 MHz, `scripts/postroute_opt.tcl` (-0.147 -> -0.091), then the core MMCM retargeted to 6.0/8.0 = 150.000 MHz (`src/out_axku5_m150_d11e_150m`) |
| Features | everything in `ab853263` below, plus the LiteSDCard native 4-bit SD controller (SDCARD_EN, SDCARD_NATIVE; crossbar slave 8; from `sdcard-axi-slave` 0fc16638) and DIV_PIPE |
| Timing | WNS **+0.036 ns** setup at 150.000 MHz; true hold **+0.011 ns** (inside the DDR4 IP); 0 combinational loops; fully routed; DRC identical to the source build |
| Verification | regression `m150d11` (same define set): act 310/312, rvtests 109 (+5 N/A), dv 13/13, dtest2 9 PASS, lsuq 18/18, trapsafe 10/10, dma 1/1, sdcard 3/3, sdboot 9/9 (native SD, CPU and DMA, default and high speed), bootrom, dhrystone; only the baseline assertion hits |
| Cycle cost vs `ab853263` | DIV_PIPE: +1 cycle per DIV/REM (+0.017% over 533 tests, worst +2.9% on a divide stress test) |
| Boot | `sudo bash scripts/card_150m_sdnative.sh`: `stage1/stage1-150m-sdnative.bin` (SD ID 399 kHz, 25 MHz, high speed 37.5 MHz), `linux/fw_jump-150m.bin`, `linux/my-soc-150m.dtb`, kernel `Image-console-fast.bin`. Boot ROM `rom_native.mem` is built for 150 MHz (ID 395 kHz, run 25 MHz). **Not yet booted on silicon.** |

## `concordia2_axku5_m150_dma_ab853263.bit` — Alinx AXKU5 (xcku5p), 150.000 MHz, full features + DMA

| | |
|---|---|
| md5 | `ab853263` (full hash in `MANIFEST.md5`) |
| Built from | `wrap_axku5_m150_d8e.tcl`, branch `axku5-150m` at f56e743 (RTL as of dffa60c; the tree was clean), placed and routed at 152.94 MHz (CDIV 8.5), then the core MMCM retargeted to 6.0/8.0 = 150.000 MHz on the routed checkpoint (`out_axku5_m150_d8e_150m`) |
| Features | LSUDQ + CQ, AXI bursts, ifu_v2b fetch pipeline + PMU, branch predictor (BHT/RAS/BTB/JAL), DMA, `IRQ_DEST_FIX` |
| Timing | WNS **+0.126 ns** setup at 150.000 MHz (0 failing at 152.94 MHz); hold −0.232 ns reported with the 0.30 ns guard, true hold **+0.010 ns**; 0 combinational loops; fully routed; DRC identical to the source build |
| Verification | regression `m150d8` (same define set): act 310/312, rvtests 109 (+5 N/A), dv 13/13, dtest2 9 PASS, lsuq 18/18, trapsafe 10/10, dma, bootrom, sdboot 2/2 (CPU and DMA), dhrystone; only the baseline assertion hits |
| Not in the regression define set | board/top-level only: CORE_CLK_MMCM(_FBBUF_OFF), DDR4_AXKU5, USE_FPGA_JTAG, BSCAN_UPDATE_FIX, ROM_SD_DIV512 (ROM init `rom_512.mem`, SD init /512), GIVEUP_DETECT (observe-only CSR). Every core define is in the sim filelist or the regression set |
| Not yet approved by the user | cycle-costing BP_PREDECODE_Q (+1.76%), ITLB_Q (+0.009%), DC_SETTLED_FSM (fences); GIVEUP_STICKY_ONLY moves a D-side bus give-up fault to the next MEM instruction (no D-side give-up test). Closure without these has not been shown |
| Hold | the +0.010 ns worst true hold is inside the DDR4 IP (`mmcm_clkout0`), unchanged by the core-clock retarget |
| Boot | 150 MHz card images: `stage1/stage1-150m-dma.bin`, `linux/fw_jump-150m.bin`, `linux/my-soc-150m.dtb` (timebase 50 MHz). **Not yet booted on silicon.** |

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
