# Concordia-2 Y2 — FPGA Linux Boot Guide

Self-contained handbook for bringing up Linux on the **Concordia-2 Y2** SoC
(RV64IMAC, Y2 dual-clock, ~27 MHz `core_clk`) running on a **Nexys A7-100T**,
loaded over **OpenOCD + FT232R bitbang JTAG** on Pmod JA/JB.

Use this on the PC physically connected to the FPGA and the FT232R module.
Everything here assumes a fresh Debian / Kali / Ubuntu install.

---

## Table of contents

1. [What you need](#1-what-you-need)
2. [Files to copy from the server](#2-files-to-copy-from-the-server)
3. [Install OpenOCD with RISC-V support](#3-install-openocd-with-risc-v-support)
4. [udev rule for FT232R + dialout group](#4-udev-rule-for-ft232r--dialout-group)
5. [Wire the FT232R to Pmod JA / JB](#5-wire-the-ft232r-to-pmod-ja--jb)
6. [Program the FPGA bitstream](#6-program-the-fpga-bitstream)
7. [Verify the JTAG TAP](#7-verify-the-jtag-tap)
8. [Hook up the UART console](#8-hook-up-the-uart-console)
9. [Load Linux over JTAG (full boot)](#9-load-linux-over-jtag-full-boot)
10. [Sanity-check path (fw_jump only, fast)](#10-sanity-check-path-fw_jump-only-fast)
11. [Troubleshooting](#11-troubleshooting)
12. [Reference: config file contents](#12-reference-config-file-contents)
13. [Reference: memory layout, clocks, core specs, image contents](#13-reference-memory-layout--clocks)

---

## 1. What you need

| Item | Notes |
|---|---|
| Nexys A7-100T board | Xilinx XC7A100T-CSG324-1 |
| Y2 bitstream | `soc_top_synth_wrapper_y2.bit` (2.8 MB) |
| FT232R USB-UART breakout | "FTDI BASIC" style with DTR exposed on the side header |
| Wires + Pmod connector | 5 short jumpers (<10 cm) |
| Two USB cables | one for Nexys's onboard USB (program + console), one for FT232R (JTAG) |
| Debian-family Linux PC | This guide assumes `apt` |

The Y2 bitstream is **slow** (~27 MHz core), so JTAG memory writes via the
FT232R bitbang driver run at ~10–50 KB/s. Concrete loading times:

| File | Size | ETA via FT232R |
|---|---|---|
| `fw_jump.bin` | 265 KB | seconds |
| `my-soc-custom.dtb` | 3 KB | instant |
| `Image-initramfs-my-soc.bin` | 36 MB | **20–60 min** |

If 30+ minutes per load is unacceptable, see [§11 Troubleshooting → "Too slow"](#114-too-slow-options).

---

## 2. Files to copy from the server

Five files, ~36 MB total. From the bring-up PC:

```bash
mkdir -p ~/concordia-boot/{cfg,img} && cd ~/concordia-boot

# Set this to whichever account + host has the repo:
REPO=user@server:/mnt/storage/hammad/Concordia-2_imac_cdc

scp $REPO/src/tb/config_files/ft232r_jtag.cfg              cfg/
scp $REPO/src/tb/config_files/debug.cfg                    cfg/
scp $REPO/my-soc-image/fw_jump.bin                         img/
scp $REPO/my-soc-image/Image-initramfs-my-soc.bin          img/
scp $REPO/my-soc-image/my-soc-custom.dtb                   img/

# Bitstream (only if this PC also runs Vivado Hardware Manager):
scp $REPO/src/vivado_synth_output_a7100t/soc_top_synth_wrapper_y2.bit ./
```

Or the one-shot tarball:
```bash
ssh user@server "cd $REPO && tar czf - \
        src/tb/config_files/ft232r_jtag.cfg \
        src/tb/config_files/debug.cfg \
        my-soc-image/fw_jump.bin \
        my-soc-image/Image-initramfs-my-soc.bin \
        my-soc-image/my-soc-custom.dtb" \
| (cd ~/concordia-boot && tar xzf -)
mv ~/concordia-boot/src/tb/config_files/*.cfg ~/concordia-boot/cfg/
mv ~/concordia-boot/my-soc-image/*           ~/concordia-boot/img/
rm -rf ~/concordia-boot/src ~/concordia-boot/my-soc-image
```

Final layout:
```
~/concordia-boot/
├── cfg/
│   ├── ft232r_jtag.cfg     # FT232R bitbang adapter, DTR-as-TDO
│   └── debug.cfg           # JTAG TAP + RISC-V target setup
├── img/
│   ├── fw_jump.bin         # OpenSBI @ 0x80000000
│   ├── Image-initramfs-my-soc.bin   # Linux + initramfs @ 0x80200000
│   └── my-soc-custom.dtb   # Device tree @ 0x87F00000
└── soc_top_synth_wrapper_y2.bit     # (optional, for Vivado HW Manager)
```

Reference contents of the cfg files are in [§12](#12-reference-config-file-contents)
in case you need to recreate them by hand.

---

## 3. Install OpenOCD with RISC-V support

Stock distro OpenOCD lacks the `riscv` command group and the FT232R driver
this DTM needs. Build the SiFive/riscv-collab fork.

```bash
sudo apt update
sudo apt install -y build-essential libtool autoconf automake \
                    libusb-1.0-0-dev libftdi1-dev pkg-config \
                    texinfo git libjim-dev

cd ~
git clone https://github.com/riscv-collab/riscv-openocd.git
cd riscv-openocd
./bootstrap
./configure --enable-ftdi --enable-ft232r --prefix=$HOME/local
make -j$(nproc)
make install

export PATH=$HOME/local/bin:$PATH    # add to ~/.bashrc to persist
openocd --version                     # expect: Open On-Chip Debugger 0.12.0+dev (riscv)
```

**If `./configure` complains "jimtcl is required but not found":**
either `sudo apt install libjim-dev` (covered above), or vendor the
submodule:
```bash
cd ~/riscv-openocd
git submodule update --init --recursive
./bootstrap && ./configure --enable-ftdi --enable-ft232r --prefix=$HOME/local
```

Also install the RISC-V GDB (it's not part of OpenOCD):
```bash
sudo apt install -y gdb-multiarch picocom
```

`gdb-multiarch` handles RV64 fine. The fuller `riscv64-unknown-linux-gnu-gdb`
from a toolchain works too, but `gdb-multiarch` is one apt away.

---

## 4. udev rule for FT232R + dialout group

### Why this step exists

- **OpenOCD's `ft232r` driver uses raw libusb, not /dev/ttyUSB.**
  Raw USB nodes are owned `root:root` mode `0660` by default — without the
  rule you must `sudo openocd ...` every time.
- **The kernel auto-claims FTDI VID 0x0403 as `ftdi_sio`** within ~1 s of
  plug-in, locking out raw-USB access. `modprobe -r ftdi_sio usbserial`
  detaches it.
- **`dialout` group ≠ libusb access.** Different kernel paths. Dialout lets
  `picocom` open the onboard FT2232H UART (`/dev/ttyUSB1`); the udev rule
  lets OpenOCD open the external FT232R raw USB endpoint. You need **both**.

Skip the rule if you're OK prefixing every OpenOCD command with `sudo` and
running `sudo modprobe -r ftdi_sio usbserial` after each plug-in.

### Commands

```bash
sudo tee /etc/udev/rules.d/99-ftdi.rules <<'EOF'
SUBSYSTEM=="usb", ATTR{idVendor}=="0403", ATTR{idProduct}=="6001", MODE="0666"
SUBSYSTEM=="usb", ATTR{idVendor}=="0403", ATTR{idProduct}=="6010", MODE="0666"
EOF
sudo udevadm control --reload && sudo udevadm trigger

sudo usermod -aG dialout $USER       # for /dev/ttyUSB* (console)
# Log out + log back in for the group change to take effect.

sudo modprobe -r ftdi_sio usbserial  # one-shot detach for the current plug-in
```

---

## 5. Wire the FT232R to Pmod JA / JB

The repo's `ft232r_jtag.cfg` ships with the **DTR-as-TDO** pin map
(`ft232r jtag_nums 0 3 1 4`), so all four JTAG signals come off the
common 6-pin side header of an FTDI-BASIC-style breakout. No soldering
to bottom pads.

| Signal | FT232R side pin | Pmod | FPGA pin |
|---|---|---|---|
| TCK | TX  (TXD, D0) | JB pin 2 | F16 |
| TMS | CTS (D3)      | JA pin 3 | E18 |
| TDI | RX  (RXD, D1) | JA pin 1 | C17 |
| TDO | DTR (D4)      | JA pin 4 | G17 |
| GND | GND           | JA pin 5 or 11 | — |

Pmod 12-pin header layout (top view, latch up, slot facing you):
```
+----+----+----+----+----+----+
| 6  | 5  | 4  | 3  | 2  | 1  |   <- top row, pin 1 is rightmost
|VCC | GND| JA4| JA3| JA2| JA1|
+----+----+----+----+----+----+
|12  |11  |10  | 9  | 8  | 7  |
|VCC | GND|JA10|JA9 |JA8 |JA7 |
+----+----+----+----+----+----+
```

### Quick reference on FTDI pin naming

- **RX = RXD, TX = TXD** — same lines, two label conventions. The trailing
  "D" is legacy RS-232.
- **RTS ≠ DTR.** Both are flow-control outputs, but they're different
  FT232R pins: RTS = D2, DTR = D4. Wiring them interchangeably will
  silently break JTAG.
- **OpenOCD bitbang pin numbering:**
  `0=TXD, 1=RXD, 2=RTS, 3=CTS, 4=DTR, 5=DSR, 6=DCD, 7=RI`

### Do NOT connect VCC

Leave FT232R VCC unconnected. Let the Nexys power itself; just share GND.
Short wires (<10 cm); keep TCK ground-referenced.

### Alternate: RTS-as-TDO

If your breakout exposes RTS but not DTR on the side header, change
`cfg/ft232r_jtag.cfg`'s last line from
`ft232r jtag_nums 0 3 1 4` to `ft232r jtag_nums 0 3 1 2`,
and wire RTS instead of DTR to Pmod JA pin 4.

---

## 6. Program the FPGA bitstream

The FPGA config is volatile. Every power cycle wipes it; the `DONE` LED
(LD17, next to the PROG button) goes dark until you reload.

**Option A — Vivado Hardware Manager (GUI):**
- Open Vivado, Open Hardware Manager → Open Target (Auto Connect).
- Right-click the device → Program Device → browse to
  `soc_top_synth_wrapper_y2.bit`.

**Option B — command line (no Vivado GUI):**
```bash
# Requires Vivado installed on the PC, or:
# sudo apt install -y openfpgaloader   # third-party, ~20 MB
openFPGALoader -b nexysA7100 ~/concordia-boot/soc_top_synth_wrapper_y2.bit
```

**Verify**: `DONE` LED on the board lights up solid green.

> ⚠️ The onboard FT2232H is also the JTAG path Vivado uses. If you run
> Vivado HW Manager on the same PC that's running OpenOCD against the
> onboard channel, close HW Manager first. The external FT232R is on a
> separate USB device, so it doesn't conflict.

---

## 7. Verify the JTAG TAP

### Background: what's between OpenOCD and the CPU

```
  PC                          On-chip
  -----------------           --------------------------------
  OpenOCD on PC
       │
       │ raw JTAG bits over USB (FT232R bitbang)
       ▼
  ┌──────────┐
  │ JTAG TAP │ ◄── physical pins (TCK/TMS/TDI/TDO) on Pmod JA/JB
  └────┬─────┘
       │ IR-selected DR access
       ▼
  ┌──────────┐
  │   DTM    │ ◄── dtm.sv  (Debug Transport Module — TAP states + IR)
  └────┬─────┘
       │ DMI bus (parallel, ~30 wires)
       ▼
  ┌──────────┐
  │    DM    │ ◄── dm.sv   (Debug Module — abstract commands, progbuf)
  └────┬─────┘
       │ halt/resume + CSR access
       ▼
  ┌──────────┐
  │   Core   │ ◄── core_dbg_fsm.sv
  └──────────┘
```

The **DTM** speaks JTAG to OpenOCD and exposes three special data
registers selectable via JTAG IR:
- **IDCODE** — identifies the TAP. Read first; verifies wires are alive.
- **DTMCS** — DTM control/status. Carries the DTM version and DMI width.
  If this comes back as 0xFFFFFFFF, OpenOCD reports
  `Unsupported DTM version: -1` (see §11.2).
- **DMI** — Debug Module Interface. Every read/write to the DM (and
  through it to the core) is a DMI shift.

The Concordia-2 DTM is **standard RISC-V Debug Spec**: IR length 5,
IDCODE register 0x10e31913, IDCODE/DTMCS/DMI IRs at the spec defaults
(0x01/0x10/0x11). No vendor-specific overrides. It is wired **directly**
to top-level Pmod pins, with no `BSCANE2` bridge to the FPGA's onboard
TAP. See §11.7 for why this means the onboard FT2232H cannot reach it.

### Sanity-check the scan chain

With bitstream loaded and FT232R wired, run:

```bash
cd ~/concordia-boot
openocd -f cfg/ft232r_jtag.cfg -f cfg/debug.cfg \
        -c "init; scan_chain; halt; exit"
```

**Expected output (success):**
```
FT232R nums: TCK = 0 TXD, TMS = 3 CTS, TDI = 1 RXD, TDO = 4 DTR
Info : JTAG tap: riscv.cpu tap/device found: 0x10e31913 (mfg: 0x489 ...)
Info : datacount=2 progbufsize=16
Info : [riscv.cpu] Examined RISC-V core; XLEN=64; hart 0; misa=...
```

If you see `Unsupported DTM version: -1` or `JTAG scan chain interrogation
failed`, jump to [§11.2](#112-jtag-scan-fails--unsupported-dtm-version--1).

---

## 8. Hook up the UART console

OpenSBI/Linux print to UART0 (pins C4=RX, D4=TX = onboard FT2232H ch B).
Plug the Nexys's **micro-USB** into the PC.

```bash
# /dev/ttyUSB0 is the JTAG channel of the onboard FT2232H
# /dev/ttyUSB1 is the UART channel (ch B)
picocom -b 115200 /dev/ttyUSB1
```

If `/dev/ttyUSB1` doesn't exist, run `dmesg | tail` after plug-in to see
which `ttyUSB*` channel B enumerated as.

To exit picocom: `Ctrl-A` then `Ctrl-X`.

---

## 9. Load Linux over JTAG (full boot)

Open three terminals.

### T1 — OpenOCD (leave running)

```bash
cd ~/concordia-boot
openocd -f cfg/ft232r_jtag.cfg -f cfg/debug.cfg
```

OpenOCD listens on TCP `:3333` for GDB.

### T2 — Serial console

```bash
picocom -b 115200 /dev/ttyUSB1
```

### T3 — GDB load

Create `~/concordia-boot/boot_load.gdb`:

```gdb
set arch riscv:rv64
target extended-remote :3333
monitor reset halt

# Load OpenSBI fw_jump at DRAM base
restore img/fw_jump.bin binary 0x80000000

# Load Linux Image+initramfs at +2 MB
restore img/Image-initramfs-my-soc.bin binary 0x80200000

# Load device tree at +127 MB
restore img/my-soc-custom.dtb binary 0x87F00000

# fw_jump ABI handoff: a0=hartid, a1=DTB phys addr, pc=DRAM base
set $a0 = 0
set $a1 = 0x87F00000
set $pc = 0x80000000

info registers a0 a1 pc

continue
```

Run it:
```bash
cd ~/concordia-boot
gdb-multiarch -x boot_load.gdb
```

GDB will appear to hang during the `restore img/Image-initramfs-my-soc.bin`
step — it's actually transferring ~36 MB over a ~50 KB/s pipe (20–60 min).
OpenOCD's verbose log shows TX byte counts if you want a progress indicator.

When loading finishes and `continue` runs, the OpenSBI banner appears in
the picocom window, followed by the Linux boot log, ending at a login
prompt (login: `root`, no password).

---

## 10. Sanity-check path (fw_jump only, fast)

Before committing to a 30+ minute Linux load, prove the JTAG + DM + MIG +
DTB path with just the firmware and DTB (~15 s total transfer):

```gdb
set arch riscv:rv64
target extended-remote :3333
monitor reset halt
restore img/fw_jump.bin binary 0x80000000
restore img/my-soc-custom.dtb binary 0x87F00000
set $a0 = 0
set $a1 = 0x87F00000
set $pc = 0x80000000
continue
```

Expected behavior:
- OpenSBI banner appears in picocom.
- OpenSBI tries to jump to the kernel at `0x80200000`.
- It finds zeros (because we didn't load the Image) and panics
  ("Unhandled trap" / "Invalid instruction" / similar).

Seeing the OpenSBI banner is proof that **JTAG, the Debug Module,
abstract-command memory access, the AXI↔MIG bridge, and the DTB are all
functional**. Only then commit to loading the full Image.

---

## 11. Troubleshooting

### 11.1 `./configure: jimtcl is required`

The OpenOCD HEAD removed bundled jimtcl. Fix:
```bash
sudo apt install -y libjim-dev
./configure --enable-ftdi --enable-ft232r --prefix=$HOME/local
```
Note: on Debian/Kali, the runtime interpreter is the `jim` package
(not `jimtcl`). For building OpenOCD only `libjim-dev` is needed.

Fallback if `libjim-dev` is too old:
```bash
cd ~/riscv-openocd
git submodule update --init --recursive
./bootstrap && ./configure ...
```

### 11.2 JTAG scan fails / `Unsupported DTM version: -1`

OpenOCD shifted out the DTMCS read but TDO came back all-ones (0xFFFFFFFF
= -1). The chip isn't driving TDO, or the FT232R isn't reading it. Check
in order:

1. **Is the bitstream actually loaded?** Check the `DONE` LED (LD17).
   FPGA config is volatile — every power-cycle wipes it.
2. **Drop the JTAG clock.** FT232R bitbang TDO sample timing is loose; try:
   ```bash
   openocd -f cfg/ft232r_jtag.cfg -f cfg/debug.cfg \
           -c "adapter speed 100; init; scan_chain; halt; exit"
   ```
3. **Continuity-test the wires** (multimeter, board powered off):
   - FT232R DTR → JA pin 4
   - FT232R RX  → JA pin 1
   - FT232R CTS → JA pin 3
   - FT232R TX  → JB pin 2
   - FT232R GND → JA pin 5 or 11
4. **Verify DTR is actually DTR on your breakout.** With OpenOCD idle,
   the DTR pad should sit at ~0 V. If it floats at 3.3 V or VBUS, the
   silk label is lying and you've wired the wrong pin to TDO. Swap your
   `jtag_nums` to use whatever pin actually behaves as DTR, or wire the
   real DTR pad.

If 1–4 check out and the error persists, run verbose:
```bash
openocd -d3 -f cfg/ft232r_jtag.cfg -f cfg/debug.cfg \
        -c "adapter speed 100; init"
```
Look at the IDCODE scan and the first DTMCS read.

### 11.3 `DEPRECATED! use 'ft232r vid_pid'…` or `invalid command name "ftdi"`

OpenOCD HEAD renamed the underscored commands. The repo cfgs use the new
syntax (`ft232r vid_pid`, `ft232r jtag_nums`, `ftdi vid_pid`). If you see
deprecation warnings or `invalid command name`, you're using an older
copy of the cfgs. Re-pull from the repo (`scp`) and they'll match.

Also: `debug.cfg` must **not** declare an adapter (no `adapter driver`,
no `ftdi_*` lines, no `transport select`). The adapter is owned by
`ft232r_jtag.cfg` or `onboard_ftdi.cfg`. The repo `debug.cfg` is correctly
split — verify your local copy matches [§12.2](#122-debugcfg).

### 11.4 Too slow — options to speed up Linux load

The onboard FT2232H is **NOT** a viable alternative on this bitstream —
the DTM is only wired to the Pmod pins, with no BSCANE2 bridge from the
FPGA's Xilinx config TAP (see §11.7). Options in increasing effort:

1. **FT232H or FT2232H breakout wired to Pmod.** Same MPSSE 15-MHz JTAG,
   ~50× faster than FT232R bitbang. Plugs into the same Pmod pins as the
   FT232R; just rewrite `cfg/ft232r_jtag.cfg` to use the `ftdi` driver
   with MPSSE pinout.
2. **Add a BSCANE2 bridge to the RTL** so the onboard FT2232H can reach
   the DTM. Requires a `BSCANE2` Xilinx primitive instance with USER3
   wired to DMI and USER4 to DTMCS, plus matching cfg (irlen=6, IDCODE
   0x13631093, `riscv set_ir` overrides at 0x09/0x22/0x23). Significant
   RTL change, see §11.7 for context.

### 11.5 `dialout` not effective

If `picocom: cannot open /dev/ttyUSB1: Permission denied` persists after
`sudo usermod -aG dialout $USER`, you forgot to log out and log back in.
Group membership is established at session start. `id` should list
`dialout` after re-login.

### 11.6 OpenSBI banner appears but Linux hangs / RCU stall

Wrong `timebase-frequency` in the DTB. Y2 needs `9027778`
(core_clk / 3 mod-3 prescaler = 9.0278 MHz). The shipped
`my-soc-custom.dtb` is correct for Y2. If you regenerated the DTB from
a single-clock baseline DTS, you'll see RCU stalls and drifting
`clock_gettime`.

### 11.7 Why the onboard FT2232H can't be used as JTAG

The Nexys's onboard FT2232H drives the **Xilinx FPGA's config TAP** —
the TAP that Vivado uses to program the bitstream. That TAP has its own
fixed IDCODE (0x13631093 on an XC7A100T), irlen=6, and a fixed set of
public/private IRs. User logic can hook into it through Xilinx's
`BSCANE2` primitive, which exposes USER1–USER4 IR opcodes that the
fabric can decode.

This bitstream's RISC-V Debug Module (`src/soc/debug/dtm.sv`) is a soft
JTAG TAP entirely separate from the Xilinx one. Its pins
(`tck_i, tms_i, tdi_i, tdo_o`) are routed to top-level ports on
`soc_top_synth_wrapper.sv`, which the XDC binds to Pmod JA (TDI/TMS/TDO)
and Pmod JB (TCK). **There is no `BSCANE2` instance bridging the two
TAPs.** Consequence:

- **Onboard FT2232H** sees only the Xilinx config TAP. Scan returns
  IDCODE 0x13631093, irlen=6, but no IR opcode reaches the DTM. Any
  attempt to read DTMCS via USER3/USER4 returns 0xFFFFFFFF, which
  OpenOCD reports as `Unsupported DTM version: -1`.
- **External FT232R on Pmod** drives the soft DTM directly. Scan
  returns the DTM's hardcoded IDCODE 0x10e31913, irlen=5, with DTMCS
  at IR=0x10 and DMI at IR=0x11 per the RISC-V Debug Spec. This is
  what the shipped `cfg/debug.cfg` matches.

To enable onboard JTAG, the RTL would need a `BSCANE2 USER 3` instance
multiplexed into the DTM's TCK/TMS/TDI/TDO inputs, with the cfg switched
to irlen=6, IDCODE 0x13631093, and `riscv set_ir` overrides at the
USER3/USER4 codes (0x22/0x23 in Xilinx's IR space, modulo the irlen=6
encoding). Not a small change.

---

## 12. Reference: config file contents

If your local copies disappear, recreate them with the contents below.

### 12.1 `cfg/ft232r_jtag.cfg`

```tcl
# FT232R bitbang JTAG adapter for the Concordia-2 Y2 build.
#
# Pin map (FT232R internal bit -> JTAG signal):
#   TCK = TXD (bit 0)
#   TMS = CTS (bit 3)
#   TDI = RXD (bit 1)
#   TDO = DTR (bit 4)

adapter driver ft232r
ft232r vid_pid 0x0403 0x6001
adapter speed 1000
transport select jtag

# TCK, TMS, TDI, TDO bit positions
# (0=TXD, 1=RXD, 2=RTS, 3=CTS, 4=DTR, 5=DSR, 6=DCD, 7=RI)
ft232r jtag_nums 0 3 1 4
```

### 12.2 `cfg/debug.cfg`

```tcl
# JTAG TAP + RISC-V target setup. Pair with cfg/ft232r_jtag.cfg.

# ---- JTAG TAP ----
# Standard RISC-V Debug Spec: 5-bit IR, IDCODE 0x10e31913, standard IR
# positions (IDCODE=0x01, DTMCS=0x10, DMI=0x11) so no `riscv set_ir`
# overrides are needed.
set _CHIPNAME riscv
jtag newtap $_CHIPNAME cpu -irlen 5 -expected-id 0x10e31913

set _TARGETNAME $_CHIPNAME.cpu
target create $_TARGETNAME riscv -chain-position $_TARGETNAME

# ---- Debug access settings ----
riscv set_mem_access abstract
riscv set_command_timeout_sec 100
riscv set_reset_timeout_sec 100
```

### 12.3 `cfg/onboard_ftdi.cfg` — NOT functional with this bitstream

The onboard FT2232H reaches only the Xilinx FPGA's config TAP. There is
no BSCANE2 bridge in the current bitstream between that TAP and the soft
DTM, so onboard JTAG cannot reach the DTM. The cfg below is kept only
as a stub for the future case where a BSCANE2 bridge is added to RTL
(see §11.7).

```tcl
adapter driver ftdi
ftdi device_desc "Digilent USB Device"
ftdi vid_pid 0x0403 0x6010
ftdi channel 0
ftdi layout_init 0x0088 0x008b
ftdi tdo_sample_edge falling
adapter speed 15000

transport select jtag
```

### 12.4 `boot_load.gdb`

See [§9](#9-load-linux-over-jtag-full-boot).

---

## 13. Reference: memory layout & clocks

### 13.1 Memory map at fw_jump handoff

| Region | Address | Source file |
|---|---|---|
| OpenSBI fw_jump | `0x80000000` | `img/fw_jump.bin` |
| Linux Image + initramfs | `0x80200000` | `img/Image-initramfs-my-soc.bin` |
| Device tree blob | `0x87F00000` | `img/my-soc-custom.dtb` |
| `a0` at handoff | `0` (hartid) | — |
| `a1` at handoff | `0x87F00000` | — |
| `pc` at handoff | `0x80000000` | — |

### 13.2 Y2 clock topology

| Clock | Frequency | Source |
|---|---|---|
| `sys_clk_i` (input) | 100 MHz | Nexys onboard |
| `mig_clk` (ui_clk) | 81.25 MHz | MIG MMCM |
| `core_clk` | ~27.083 MHz | ui_clk ÷ 3 (Johnson divider + BUFG) |
| mtime tick | 9.0278 MHz | core_clk ÷ 3 (mod-3 pulse) |
| `clk_ref` (IDELAYCTRL) | 200 MHz | wrapper PLLE2 (×10 ÷ 5) |

`timebase-frequency` in the DTB must be `<9027778>` (decimal) to match
the Y2 mtime tick. The shipped `my-soc-custom.dtb` already has this.

### 13.3 FPGA Pmod / IO pin reference

| Function | FPGA pin | Pmod |
|---|---|---|
| JTAG TCK (input from FT232R TX) | F16 | JB pin 2 |
| JTAG TMS (input from FT232R CTS) | E18 | JA pin 3 |
| JTAG TDI (input from FT232R RX) | C17 | JA pin 1 |
| JTAG TDO (output to FT232R DTR) | G17 | JA pin 4 |
| UART0 RX (from PC TX, onboard ch B) | C4 | — |
| UART0 TX (to PC RX, onboard ch B) | D4 | — |

### 13.4 Core specs (this bitstream)

| Item | Value |
|---|---|
| ISA string | `rv64imac_zicsr_zifencei` |
| XLEN | 64 |
| Privilege modes | M, S, U |
| Virtual memory | Sv39 (Sv48 not supported — kernel boots with `no4lvl`) |
| Pipeline | 5 stages: IF → ID → EXE → MEM → WB |
| Issue/commit policy | Out-of-order complete, in-order commit |
| ROB depth | 32 entries (FPGA-tuned; default RTL is 64) |
| LSU load queue | 4 entries |
| LSU store queue | 4 entries |
| L2 cache | 2-way set-associative, 128 lines × 32 B = **8 KB** |
| ITLB / DTLB | 32 / 32 entries each (LRU replacement) |
| PMP entries | 8 |
| HPM counters | 4 (Zihpm disabled) |
| Mul/div | multi-cycle pipelined mul, iterative div |
| Atomics | RV64A: LR/SC + AMO ALU (4-state AMO FSM) |
| Crypto / PQC | **disabled** in this bitstream |
| Debug Module | RISC-V Debug Spec; abstract-command mem access only |
| JTAG TAP | Standard RISC-V Debug Spec: irlen=5, IDCODE 0x10e31913, standard IRs (idcode=0x01, dtmcs=0x10, dmi=0x11). Soft TAP on Pmod pins; NO BSCANE2 bridge to the FPGA's Xilinx config TAP. |

CLAUDE.md is the authoritative source for the full module-level wiring;
this table is the spec-sheet view a Linux dev cares about.

### 13.5 SoC peripheral map (per DTS)

All peripherals run in `core_clk` (~27.083 MHz). DTB shipped already has
`clock-frequency = 27083333` everywhere it matters.

| Peripheral | Base address | Size | Driver / compatible | DTS status |
|---|---|---|---|---|
| UART0 (NS16550A, `ttyS0`) | `0x20000000` | 128 B | `ns16550a` | **okay** (console) |
| UART1 (NS16550A) | `0x20000080` | 128 B | `ns16550a` | disabled |
| GPIO | `0x20000100` | 256 B | `concordia,gpio` (OpenCores fork) | okay |
| SPI0 (simple_spi) | `0x20000200` | 128 B | `concordia,simple-spi` | okay |
| SPI1 (simple_spi) | `0x20000280` | 128 B | `concordia,simple-spi` | disabled |
| I2C (OpenCores I²C) | `0x20000300` | 256 B | `opencores,i2c-ocores`, 100 kHz | okay |
| PTC (PWM/timer) | `0x20000400` | 256 B | `concordia,ptc-pwm` | okay |
| CLINT (ACLINT subset) | `0x20010000` | 64 KB | `riscv,clint0` | okay |
| PLIC | `0x21000000` | 64 MB | `sifive,plic-1.0.0` / `riscv,plic0`, 7 sources | okay |
| DRAM (DDR2 via MIG) | `0x80000000` | **128 MB** | `memory` | okay |

PLIC interrupt-source numbering (from DTS `interrupts` lines):
1 = PTC, 2 = I²C, 3 = GPIO, 4 = SPI1, 5 = SPI0, 6 = UART0, 7 = UART1.

Notes:
- UART1 / SPI1 are wired in HW but DTS-disabled. Enable in DTS if you
  intend to use them; both share the same Concordia drivers as ch0.
- The mtime tick (`9027778` Hz) is baked into CLINT by a mod-3 single-cycle
  pulse generator (`clint_wb.sv`), driven from `core_clk`. Re-deriving
  this in the DTB without changing the RTL will break time-keeping —
  see §11.6.
- All ns16550a-style registers are `reg-shift=0` / `reg-io-width=1` in
  the DTS, but at the bus level the SoC ties `wb_adr[4:2]` for the
  4-byte stride. Linux only ever does word-aligned access, so this is
  invisible above the kernel driver.

### 13.6 Linux image contents

Built from Yocto, target machine name `my-soc`, image recipe
`core-image-minimal-my-soc`. The exact build is timestamped
`20260502150601`.

| Component | Version |
|---|---|
| Linux kernel | 6.6.123 (commit `17375dce17_af240d7d57`) |
| Firmware (M-mode) | OpenSBI `fw_jump` (built alongside kernel) |
| C library | glibc 2.39 (`libc6` riscv64) |
| Init system | sysvinit 3.04 + initscripts |
| Shell / coreutils | BusyBox 1.36.1 |
| SSH server | OpenSSH 9.6p1 (sshd + scp + sftp-server) |
| Crypto library | OpenSSL 3.5.5 |
| Device manager | eudev 3.2.14 |
| Module loader | kmod 31 |
| Package manager | opkg (update-alternatives) |
| Compression | xz / lzma 5.4.7, zlib 1.3.1 |

Rootfs is an **initramfs embedded inside the kernel Image** — that's
why `Image-initramfs-my-soc.bin` is ~36 MB instead of the bare-kernel
~10 MB. There is no separate `initrd` to load; one `restore` does it all.

Full package manifest is in
`my-soc-image/core-image-minimal-my-soc.rootfs.manifest`.

### 13.7 Boot arguments (from DTB `chosen` node)

```text
console=ttyS0,115200
earlycon=uart8250,mmio,0x20000000,115200n8
rdinit=/sbin/init
initcall_debug
loglevel=8
no4lvl
```

Key flags:
- `no4lvl` — forces Sv39 paging (this core does NOT implement Sv48).
  Removing it will cause Linux to attempt a 4-level walk and trap.
- `rdinit=/sbin/init` — uses the embedded initramfs (no rootfs= search).
- `initcall_debug` + `loglevel=8` — verbose boot; turn down for prod.
- `earlycon=uart8250,mmio,0x20000000,115200n8` — early UART before
  full driver init; matches UART0's MMIO address.

To change these, edit `my-soc-custom.dts`'s `chosen` node, regenerate
the DTB (`dtc -I dts -O dtb -o my-soc-custom.dtb my-soc-custom.dts`),
and re-`scp` to `~/concordia-boot/img/`.

### 13.8 Login

Out-of-the-box rootfs has:
- User: `root`, no password (sysvinit + shadow-securetty allow login on `ttyS0`)
- No network configured by default (`init-ifupdown` package is staged
  but the rootfs has no `/etc/network/interfaces` entries beyond loopback)
- `sshd` is installed but **not enabled** at boot

To enable sshd persistently, the easy path is to drop a startup script
into the Yocto recipe layer and rebuild the image. Quick-and-dirty
in-session: `/usr/sbin/sshd -D &` after login, then SSH in (requires
networking — N/A on this board unless you wire up the Ethernet PHY).

---

## Quick command summary

Once everything is set up, the bring-up cycle is just:

```bash
# 1. Reload the FPGA if it was power-cycled:
openFPGALoader -b nexysA7100 ~/concordia-boot/soc_top_synth_wrapper_y2.bit

# 2. T1: OpenOCD (one terminal)
cd ~/concordia-boot && openocd -f cfg/ft232r_jtag.cfg -f cfg/debug.cfg

# 3. T2: serial console (another terminal)
picocom -b 115200 /dev/ttyUSB1

# 4. T3: GDB load (third terminal)
cd ~/concordia-boot && gdb-multiarch -x boot_load.gdb
```

Sanity-check (fast) variant: replace step 4's gdb script with the
fw_jump-only version from [§10](#10-sanity-check-path-fw_jump-only-fast).
