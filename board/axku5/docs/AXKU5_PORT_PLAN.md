# Concordia-2 → Alinx AXKU5 V1.1 port plan

## Status (2026-10-06)
| Step | State |
|---|---|
| udev rules (52-xilinx-digilent-usb + 99-ftdi-jtag-6014) | **installed by user**; node 0666 |
| JTAG identity on silicon | **xcku5p, IDCODE 0x04A62093, IR 6**, single device, cable 210512180081 |
| Stage 1 smoke test (`smoke/`) | **PASS on board**: JTAG program, 200 MHz K22/K23 clock, UART 115200 both directions (`hello axku5` → `HELLO AXKU5`), LVCMOS33 on bank 84/87 |
| Board file (`board_files/`, `alinx.com:axku5:part0:1.1`) | generated, loads in 2018.2, drives the DDR4 IP; registered via `~/.Xilinx/Vivado/Vivado_init.tcl` |
| Stage 2 DDR4 example (`ddr4/`) | **PASS on board** (bit 7356556d): UART `cal=1 boot=1 err=0` under continuous PRBS traffic; JTAG `report_hw_mig`: **CAL PASS**, all 11 applicable stages PASS (`runs/read_mig.log`). Timing WNS +1.339 / WHS +0.010. DDR4 ui clock name = `mmcm_clkout0` (200 MHz) |
| **Baseline (stage 3)** | SD-proven **a29dfce2** = commit **8f25d1f**, proven by rebuild (defines, files, opt_design checksums identical). Port branch `axku5-port` in worktree `/home/ali/yocto_ACT/Concordia-2-axku5`; baseline bit/logs backed up in `baseline_a29dfce2/` |
| Stage 3 SoC port (worktree `axku5-port`) | RTL+flow written behind `::BOARD_AXKU5` / `DDR4_AXKU5`: `src/axku5/{soc_top_synth_wrapper_axku5.sv, axku5_pins.xdc, create_ddr4_ip.tcl}`, DDR4 IP alternative in `soc_top.sv`, gated edits in `run_synthesis_y2.tcl` + `run_synth_then_impl_y2.tcl`, `wrap_axku5.tcl`, `scripts/build_axku5.sh`. core_clk = MMCME4 200x6.5/128 = 10.15625 MHz (unchanged). SoC DDR4 IP == proven example IP except Debug_Signal (125-param diff). **Regression: with BOARD_AXKU5 off the edited tree reproduces the a29dfce2 netlist (116 defines, files, all 7 opt checksums identical).** Building |
| OpenOCD | `openocd/axku5_ftdi.cfg` (FT232H, layout 0x00e8/0x60eb) + `debug_bscan_ku5p.cfg` (expected-id 0x04a62093): TAP scan reads 0x04a62093 IR 6 |
| **Stage 3 SD boot freeze** | **FIXED** by `LSU_QL_TRAPSAFE` (lsu_ql.sv). Root cause: a trap on a store's start edge (or while T_BUSY) clears MEM; the T_BUSY request took strobe/data from the empty MEM stage -> no D$ request, no ack, `txn_q` stuck, pipeline frozen. Evidence, per bitstream: **unfixed (RED-ILA, no JTAG)** froze 1/1 in RSA keygen, ILA snapshot = ghost store (`baseline_a29dfce2/RED_unfixed_ghost_store_snapshot.csv`); **d3abb18f (production fix)** 4/4 boots to login, RSA-2048x3 stress 2/2 clean (a 3rd stress froze only after an OpenOCD halt/resume - see JTAG row); **ilafix (fix+ILA)** 1/1 boot + stress. Sim: directed RED/GREEN; ACT 310 pass/2 fail identical with and without the fix. Flag-off regression = a29dfce2 netlist (7/7 checksums); `wrap_axku5.tcl` = d3abb18f netlist (7/7) |
| Production build | `wrap_axku5.tcl` now sets `LSU_QL_TRAPSAFE 1` and `HOLD_CLEAN_GATE 0` (same flags as tested d3abb18f); `scripts/build_axku5.sh` checks it as a critical define |
| Known (pre-existing, not fixed) | JTAG halt/resume can wedge a running core (ILA after one OpenOCD halt/resume: LSU idle, MEM empty, no traffic - a debug-path wedge, NOT the ghost store; likely core_dbg_fsm resume at cinst_pc/next_pc_if1) - don't use JTAG as a liveness check during a run; 2 ACT interrupt tests fail with/without the fix; rob.sv:563 assertion fires in exception-heavy sim tests; console input is lossy (hvc0 polled) - type slowly (`slowtype.sh`); stores issue before older exceptions commit (A=B in sim) |
| fmax | 50 MHz probe: routed core_clk WNS -5.66 ns -> ~39 MHz (needs DTB/OpenSBI/stage1/ROM divider changes to use) |
| CFGBVS | **N/A**: the KU5P package has no CFGBVS pin |
| QSPI flash | **dropped** ("burn" = JTAG programming + debug/UART access) |
| Cross-check | all 44 DDR4 data-lane pins + CK/ODT/ACT_N/RESET_N match the Xilinx KCU116 (same package) by function; only 8 addr/cmd pins are board-specific (from the Alinx manual) |

Scripts: `program_axku5.tcl <bit> [ltx]`, `run_on_board.sh <bit> [secs] [baud] [send]` (console by-id, `LTX=` for DDR4 calibration report).

## 1. What is connected (measured)
| Item | Value |
|---|---|
| Board | Alinx **AXKU5 V1.1** = ACKU5 SoM + carrier. FPGA **xcku5p-ffvb676-2-i** (from the docs; silicon IDCODE not yet read, see §2) |
| JTAG cable | FT232H `0403:6014`, "Digilent USB Device", serial **210512180081**, USB 2-5, kernel `ftdi_sio` gives it `/dev/ttyUSB1` |
| Console UART | CP2102N `10c4:ea60`, USB 2-11, **`/dev/ttyUSB0`** = `/dev/serial/by-id/usb-Silicon_Labs_CP2102N_USB_to_UART_Bridge_Controller_78b5d5f3008ced11898bfef5b86ce6f8-if00-port0`. Opens fine; silent (nothing configured) |
| Vivado | Only 2018.2. **xcku5p synthesizes under the free license** (tested in scratch). `ddr4_v2_2` IP present |
| KU5P BSDL | IR length 6, IDCODE `0x?4A62093`, USER3=0x22, USER4=0x23 → **same opcodes as Artix-7**, so the BSCANE2 debug path ports unchanged |
| Docs | `scratchpad/web_manual/AXKU5_1.1_User_Manual.pdf`, `ACKU5_1.1_User_Manual.pdf` (GitHub mirror fpgauk/pdf). Alinx publishes **no Vivado board file** publicly |

Trap: the console is **ttyUSB0** and ttyUSB1 is now the **JTAG cable**. Old scripts default to ttyUSB1, hard-code the Nexys serial 210292BFA3E3, and `boot_sd.sh` resolves the console from an FTDI `:1.1` interface, which doesn't exist here.

## 2. Blocker (needs your sudo): JTAG permissions
`/dev/bus/usb/002/030` is root:root 0664, so hw_server reports "No matching targets". The existing rules only cover the Nexys FT2232H (0403:6010).
```
sudo cp /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/xicom/cable_drivers/lin64/install_script/install_drivers/52-xilinx-digilent-usb.rules /etc/udev/rules.d/
sudo tee /etc/udev/rules.d/99-ftdi-jtag-6014.rules >/dev/null <<'R'
# FT232H JTAG cable (AXKU5): same tuning as the 6010 rule - perms, autosuspend off, ModemManager ignore, 1 ms latency
ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6014", MODE="0666"
ACTION=="add", SUBSYSTEM=="usb-serial", DRIVERS=="ftdi_sio", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6014", ATTR{latency_timer}="1"
SUBSYSTEM=="usb", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6014", ATTR{power/control}="on", ENV{ID_MM_DEVICE_IGNORE}="1"
R
sudo udevadm control --reload-rules
sudo udevadm trigger --action=add --attr-match=idVendor=0403 --attr-match=idProduct=6014
```
(Or unplug and replug the JTAG cable's USB instead of the trigger.) Afterwards I rerun the read-only scan to confirm the IDCODE on silicon.
Diagnostic: if the scan then shows the **target but zero devices**, the board has no 12 V power. That's a separate problem from permissions.

## 3. Pins: all verified against the package in Vivado
Draft XDC: `scratchpad/axku5_draft.xdc`. All 91 pins exist. Every DDR4 byte lane sits in one byte group, with DQS on N6/N7 and DM on N0.
- **DDR4**: 2× MT40A512M16LY-062E, x16, 32-bit, 2 GB. Data on **bank 67**; addr/cmd plus the 200 MHz ref clock **K22/K23** on **bank 66**. ALERT_n/TEN are not routed. PAR is on J25.
- **200 MHz #2**: AC13/AC14 (bank 84 HD).
- **UART**: RXD AE15 (FPGA in), TXD AD15 (FPGA out).
- **KEY1-4**: J14 J15 J13 H13, active low. KEY1 becomes CPU_RESETN.
- **LED1-4**: J12 H14 F13 H12, active high.
- **SD**: CD AD14, CLK Y13, CMD AA13, D0 W13, D1 W12, D2 AF15, D3 AF14.

**Open:** banks 84/86/87 run on the carrier rail `VCCO_84_86_87_ADJ`. The XDC assumes LVCMOS33 (SD with no level shifter implies 3.3 V). The schematic or Alinx demo XDC settles this, along with CFGBVS/CONFIG_VOLTAGE (QSPI is 1.8 V MT25QU256, so presumably GND/1.8) and the QSPI width (x4 or dual x8).

## 4. DDR4 IP settings (replaces the 7-series MIG)
- `ddr4_v2_2`, Components, **MT40A512M16HA-075E as stand-in**. LY-062E is not in the 2018.2 part list. Same 8Gb x16 geometry (17 adr / 16 row / 10 col / 2 BA / 1 BG), and the slower-bin timings are safe.
- **DDR4-1600 (tCK 1250 ps) for bring-up**, so ui_clk = 200 MHz. sys_clk 200 MHz differential on K22/K23 (DIFF_SSTL12).
- **DM_NO_DBI**: DM is wired, and the core does sub-word stores.
- AXI4 slave, **data 64, ID 6, narrow burst off**, to match today's MIG port. Verify at generation that 2018.2 offers a 64-bit AXI width; else add a width converter.
- Generate it as an IP in the flow (`create_ip`/`read_ip` + `synth_ip`). The DDR4 IP has a MicroBlaze calibration core and **cannot be read as raw RTL** the way the MIG is today.

## 5. Keep the clocks and memory map identical in phase 1, so software runs unchanged
- core_clk stays **10.15625 MHz** via an MMCME4 on ui_clk (200 MHz): MULT_F 6.5 → VCO 1300 MHz, DIVIDE_F 128. MMCME4 VCO range is 800-1600, so today's 650 MHz VCO is illegal on US+.
  - DTB timebase/clock-frequency, OpenSBI, stage1 UART divisor 11 (57600), and the SD dividers stay valid.
- DRAM window stays **128 MB at 0x8000_0000**. The existing 27-bit masks clip the 2 GB device.
  - Software should be **the image set that boots this tree on the Nexys**, unchanged (DTB at 0x87F00000).
  - **Baseline caveat:** the current tree (= `out_bootrom`, a29dfce2, 10-05) is newer than the last Linux-proven build (c2fix12, 130b5ddb, 09-26). It adds SD and moves UART1/SPI2/CLINT/PLIC onto AXI. I have no record that a29dfce2 is proven on silicon. Pick the baseline triple (tree + Nexys bitstream md5 + image set) before stage 3 (question 4), so board-port bugs don't mix with new-RTL bugs.
- 2 GB later (phase 4). It needs:
  - the crossbar rule (`axi_intercon.sv:535`),
  - the adapter masks (`axi_mig_id_adapter.sv:162,274`),
  - the PMA masks (`adrdecs.sv:47-48`),
  - **`cvw_icache_wrap.sv:419` `addr[31:27]` test**,
  - the DTB, and an **OpenSBI rebuild** (it embeds the DTB).
  - 0x8000_0000 + 2 GB collides with the boot ROM at 0xFFFF_F000, so cap at about 1.75 GB or widen the fabric.

## 6. Code/flow changes (a separate AXKU5 target; the Nexys build stays intact)
- **New** wrap `wrap_axku5.tcl` plus defines (e.g. `BOARD_AXKU5`, `USE_DDR4`), each with a `lappend DEFINES` in `run_synthesis_y2.tcl` (silent-drop trap).
- `run_synthesis_y2.tcl`: part :25, the MIG RTL reads :1880-1993 and MIG XDC :2003 become the DDR4 IP, board XDC :2008.
- Wrapper: drop PLLE2_BASE (the DDR4 IP needs no IDELAY refclk), MMCME2_BASE becomes MMCME4_BASE, the ports become the AXKU5 set (4 LED, 4 KEY, no SW).
- `soc_top.sv:801-882`: `u_mig` becomes `ddr4_0`. Keep `axi_cdc` + `axi_mig_id_adapter`. Review the DDR2-specific workarounds (AR de-dup, SBEAT_FILL, 4096-cycle settle) later, not now.
- `run_synth_then_impl_y2.tcl`:
  - :25 MMCME2 filter;
  - :51-55 ×8/81.25 MHz;
  - :105 `12.3` → 5.0;
  - `clk_pll_i` → the DDR4 ui_clk name;
  - :233 650 → 1300;
  - :248 PLCK-12;
  - :254-255 CFGBVS.
- OpenOCD:
  - new adapter cfg: vid_pid 0x0403 0x6014, `adapter serial 210512180081`, channel 0, **`ftdi layout_init 0x00e8 0x60eb`** (from the installed `interface/ftdi/digilent-hs2.cfg`).
    - Don't reuse that file's `product_name "Digilent Adept USB Device"`: this cable reports "Digilent USB Device", likely a clone/Alinx cable.
    - Never reuse the Nexys `0x0088 0x008b`.
    - Check: OpenOCD reads the same IDCODE as hw_server;
  - `debug_bscan.cfg` `-expected-id 0x04a62093 -ignore-version`;
  - IR/USER opcodes unchanged.
- Board scripts: new copies with the new cable serial and the console by-id path. The old ones stay unchanged.

## 7. Staging (each stage proves one thing on silicon before the next)
0. You: the udev fix. Me: JTAG scan to confirm the IDCODE.
1. **Smoke bitstream** (scratch): K22/K23 clock → LED blink, KEY→LED, UART echo. Proves programming, the clock, IOSTANDARDs, and UART direction.
2. **DDR4 example design** from the generated IP: calib_complete/error on LEDs. Memory bring-up, separate from the SoC.
3. **Concordia-2 on AXKU5**: phase-1 settings; boot xv6, then Linux with the existing images.
4. Widen DRAM (1.75-2 GB): RTL + DTB + OpenSBI.
5. QSPI flash ("burn" permanently): `write_cfgmem` + program the MT25QU256 pair.
- **Board file (deliverable, parallel to stage 1)**: hand-written Vivado 2018.2 board file (`board.xml`, `part0_pins.xml`, `preset.xml`) covering the 200 MHz clocks, DDR4 (preset for ddr4_v2_2), UART, LEDs and keys.
  - Installed **without sudo** via `set_param board.repoPaths` in `~/.Xilinx/Vivado/Vivado_init.tcl`.
  - Check: `get_board_parts *axku5*` lists it, and a throwaway project created on that board instantiates a DDR4 IP with the board interface.
  - The Tcl build flow doesn't depend on it.

## 8. Questions for you
1. Do you have the Alinx kit download (schematic + demo projects/XDC)? It settles the bank-84/87 voltage, CFGBVS, QSPI width, and an Alinx-validated DDR4 config.
2. "Burn": JTAG programming (volatile, for development) or QSPI flash (persistent), or both?
3. Board file: I'll write one (§7) unless you object.
4. **Baseline**: is the current tree's build (a29dfce2, `out_bootrom`) proven on the Nexys? If not, should the port start from c2fix12 (130b5ddb, the last Linux-proven build)?
