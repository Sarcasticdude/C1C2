# Alinx AXKU5 bring-up kit

Board: Alinx AXKU5 V1.1 (ACKU5 SoM, `xcku5p-ffvb676-2-i`, 2 GB DDR4, CP2102 USB-UART, micro-SD).
JTAG cable on this host: FT232H "Digilent USB Device", serial `210512180081`.
The SoC build itself lives in the repo flow (`wrap_axku5.tcl`, `scripts/build_axku5.sh`,
`scripts/boot_sd.sh`); this directory holds everything used to bring the board up.
Full history and results: `docs/AXKU5_PORT_PLAN.md`.

Board manuals (not in git): `AXKU5_1.1_User_Manual.pdf` / `ACKU5_1.1_User_Manual.pdf` from
https://github.com/fpgauk/pdf (`alinx/axku5`, `alinx/acku5`).

## Host setup (once, needs sudo)
```
sudo cp /opt/Xilinx/2018.2/VIV/Vivado/2018.2/data/xicom/cable_drivers/lin64/install_script/install_drivers/52-xilinx-digilent-usb.rules /etc/udev/rules.d/
# plus a 0403:6014 rule (MODE 0666, latency_timer 1, autosuspend off) -- see docs/AXKU5_PORT_PLAN.md
sudo udevadm control --reload-rules && sudo udevadm trigger --action=add --attr-match=idVendor=0403 --attr-match=idProduct=6014
```
Console = the CP2102N (`/dev/serial/by-id/usb-Silicon_Labs_CP2102N_*`, usually ttyUSB0);
`/dev/ttyUSB1` is the JTAG cable.

## Contents
| Path | What |
|---|---|
| `smoke/` | Stage 1: clock / LED / KEY / UART-echo test (`vivado -mode batch -source build_smoke.tcl`) |
| `ddr4/` | Stage 2: DDR4 IP + example design with a UART status line (`create_ddr4_ip.tcl`, then `build_ddr4_ex.tcl`; applies `example_top_taps.patch`) |
| `board_files/` | Vivado 2018.2 board file `alinx.com:axku5:part0:1.1` (`gen_board_files.py` regenerates it). Register with `set_param board.repoPaths [list <this dir>/board_files]` in `~/.Xilinx/Vivado/Vivado_init.tcl` |
| `openocd/` | `axku5_ftdi.cfg` + `debug_bscan_ku5p.cfg` (RISC-V DM over BSCANE2, IDCODE 0x04a62093) |
| `program_axku5.tcl`, `run_on_board.sh` | JTAG programming; program + UART capture |
| `boot_test.sh` | N x (SD boot to login + RSA-2048 x3 stress), PASS/FAIL summary |
| `tscap.py`, `slowtype.sh` | timestamped console capture; type into the console 1 byte / 250 ms |
| `read_mig.tcl` | DDR4 calibration report over JTAG (example design) |
| `ila_*.tcl` | AXKU5_ILA freeze capture: arm/wait, arm-only, upload, immediate snapshot |
| `evidence/RED_unfixed_ghost_store_snapshot.csv` | ILA snapshot of the unfixed SoC frozen in ssh-keygen (lsu_ql ghost store) |

## Things that cost time
- **SSH host-key generation on first boot is silent for 14-66 min.** Silence is not a hang.
- **Never judge a hang with an OpenOCD halt/resume** (`jtag_alive.sh`): on this core a
  halt/resume can wedge a running core by itself. Use an AXKU5_ILA bitstream
  (`ila_snapshot.tcl` does not halt the core). OpenOCD's TAP reset also disarms an armed ILA.
- **Console input is polled (hvc0)** and drops bytes from fast bursts: use `slowtype.sh`.
- The DDR4 part `MT40A512M16LY-062E` is not in Vivado 2018.2; `MT40A512M16HA-075E` is used.
