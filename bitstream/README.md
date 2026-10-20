# bitstream/ — FPGA images that boot Linux

## `concordia2_axku5_m150_m2c_58132b50.bit` — AXKU5, 150.000 MHz: 2-cycle D-MMU + PMP_PREDECODE + EXE->ID forward + load-hit fixes

| | |
|---|---|
| md5 | `58132b50` (full hash in `MANIFEST.md5`) |
| Built from | `wrap_axku5_m2cint_a.tcl` on branch `m2c-int-flagged` at 1abe0e7: yocto-act-d3's `mmu-2cycle` 7bf184c + PMP_PREDECODE + LD_ROB_BYP/LQ_PUSH_ISSUE + the LQ_PUSH_ISSUE fix. That tree with its 66 defines preprocesses identically (sim, boot-ROM sim and synthesis read list) to this branch, `flagless-m2c` 4cd6c56, with none, so this is this branch's bitstream. Placed and routed at 152.94 MHz (CDIV 8.5): routed WNS +0.002. Core MMCM then retargeted to 6.0/8.0 = 150.000 MHz (`scripts/signoff150.tcl`); no post-route pass was needed. |
| Features | Everything in `adc21594` (flag-free RTL + EXE->ID forward), plus `DMMU_2CYCLE` (CVA6-style two-cycle D-MMU, +1 cycle per paged load/store), `DMA_REMAIN_Q`, `PMP_PREDECODE`, `LD_ROB_BYP` and `LQ_PUSH_ISSUE` (D$ load-hit latency 7 -> 5 cycles). |
| Timing | WNS **+0.129 ns** setup at 150.000 MHz; true hold **+0.011 ns** (inside the DDR4 IP); 0 combinational loops; 138,499/138,499 nets routed; same DRC warnings as `e97e02a8`. The worst path is I$ tag RAM -> `ifu_inst/fva_reg` CE (11 levels). |
| Verification | Full regression `regress_scratch/flagless_m2c`: 552 tests, the same results as m150d11 (act 310/312, rvtests 109, dv 13/13, dtest2 9 PASS, lsuq 18/18, dma, sdcard 3/3, 11 boot tests, trapsafe 10/10), with only the baseline assertion types. −1.30% cycles over the suite against the flag-free m150d11 design. |
| Boot | The same 150 MHz images as `e97e02a8`: `sudo bash scripts/card_150m_sdnative.sh`. **Not yet booted on silicon.** |
| Fallback | `m2c-int-flagged` `src/out_axku5_m2cint_b_150m` (`14f24c1b`) is the same design without LD_ROB_BYP, at +0.128. It is not needed. |

## `concordia2_axku5_m145_flagless_adc21594.bit` — AXKU5, 145.000 MHz, flag-free RTL + EXE->ID forward

| | |
|---|---|
| md5 | `adc21594` (full hash in `MANIFEST.md5`) |
| Built from | Branch `sdcard-150mhz-flagless` at 37ca7b0, using `wrap_axku5_m150_flagless.tcl`. That wrap sets board options only: every design flag and `EXE_ID_FWD` is built into the RTL, and synthesis passes 5 board defines. Flow: placed and routed at 152.94 MHz (routed −0.588, in-flow phys_opt −0.354); `scripts/postroute_opt.tcl` (−0.325); then the core MMCM retargeted with `scripts/signoff_retarget.tcl ... 7.25 10.0 29 40`, VCO 1450 MHz, core 145.000 MHz. Output in `src/out_axku5_m150_flagless_145m`. |
| Features | Everything in `e97e02a8` (LSUDQ+CQ, AXI bursts, ifu_v2b, branch predictor, DMA, native SD, DIV_PIPE, the 150 MHz cuts and fixes), plus the EXE->ID ALU forward (aa07141). In simulation at 100 MHz the forward cut cycles by 6.6% on CoreMark and 7.1% on Dhrystone. |
| Timing | WNS **+0.035 ns** setup at 145.000 MHz; true hold **+0.010 ns** (inside the DDR4 IP); 0 combinational loops; 137,550/137,550 nets routed; same DRC warnings as `e97e02a8`. At 150.000 MHz the same routing gives −0.198, so it does not close there. The worst path is `lsu busy_q` → `uc_wdata_q` CE (placement), not the forward. |
| Verification | Regression `regress_scratch/flagless_fwd`: 552 tests, the same results as m150d11 (act 310/312, rvtests 109, dv 13/13, dtest2 9 PASS, lsuq 18/18, dma, sdcard 3/3, 11 boot tests, trapsafe 10/10), with only the baseline assertion types. Without the forward, the flag-free RTL is cycle-identical to m150d11 (docs/FLAG_EMBED_2026-10-19.md). |
| Boot | `sudo bash scripts/card_145m_flagless.sh`. Images: `stage1/stage1-145m-flagless.bin` (UART 57,722 baud, SD ID 398 kHz, 25 MHz, high speed 36.25 MHz), `linux/fw_jump-145m.bin` and `linux/my-soc-145m.dtb` (timebase 48,333,333 Hz, clock-frequency 145 MHz), kernel `Image-console-fast.bin`. The boot ROM is the tracked 150 MHz `rom_native.mem` (SD ID divider 380, run divider 6), which gives 382 kHz and 24.2 MHz at 145 MHz. **Not yet booted on silicon.** |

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
