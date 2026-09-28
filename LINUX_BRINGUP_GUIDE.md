# Concordia-2 — Linux bring-up from scratch

Self-contained guide. Everything referenced here is **in this repository**; nothing needs to be
downloaded. Following it end to end gives an interactive root shell on the FPGA.

Executed and verified on 2026-09-26: full init, **zero kernel faults**, `root` login, `uname -a`
returning `Linux my-soc 6.6.123-yocto-standard … riscv64 GNU/Linux`.

---

## 1. What you need

### Hardware
* **Digilent Nexys A7-100T** (Xilinx XC7A100T) with DDR2.
* A single USB cable to the board's onboard FT2232H. It provides **both** JTAG and the UART.
* This guide is pinned to FTDI serial **`210292BFA3E3`**. For a different board, change
  `ftdi serial` in [`board/linux/cfg/onboard_ftdi_board2.cfg`](board/linux/cfg/onboard_ftdi_board2.cfg).

### Host software
| tool | version used | purpose |
|---|---|---|
| Vivado | 2018.2 | programs the bitstream (`vivado -mode batch`) |
| OpenOCD | 0.12.0+dev (RISC-V) | JTAG debug module, loads images into DRAM |
| riscv64 GDB | any recent | drives OpenOCD's `restore`/`reg`/`resume` |
| `screen` or `minicom` | any | serial console at 57600 |

OpenOCD must be a **RISC-V-capable** build (it needs `riscv` target commands such as
`expose_csrs`). A stock distro OpenOCD generally is not.

### Files in this repo
```
bitstream/concordia2_linux_130b5ddb.bit   FPGA bitstream (md5 130b5ddb…)
linux/fw_jump.bin                         OpenSBI v1.4          -> 0x80000000
linux/Image-console.bin                   kernel + initramfs    -> 0x80200000
linux/my-soc-custom.dtb                   device tree           -> 0x87F00000
linux/make_image_console.py               regenerates the kernel image (see §7)
board/linux/*.sh, board/linux/cfg/*       the scripts and OpenOCD configs used below
```
Verify integrity first:
```bash
cd linux     && md5sum -c MANIFEST.md5
cd ../bitstream && md5sum -c MANIFEST.md5
```

---

## 2. The SoC in one table

| property | value |
|---|---|
| Core | Concordia-2, RV64IMAC, out-of-order, 32-entry ROB |
| `misa` | `0x8000_0000_0014_1105` — I, M, A, **C**, S, U |
| MMU | Sv39 |
| DRAM | **128 MB, `0x80000000` – `0x87FFFFFF`** (the only range the AXI fabric decodes) |
| UART | 16550 at `0x20000000`, **57600** 8N1 |
| Core clock | MIG `ui_clk`/8 ≈ 10.156 MHz (UART divisor 11) |
| Kernel console | `hvc0` (SBI console), i.e. `console=hvc0` on the cmdline |

Anything outside DRAM is routed to the IO/wishbone port and answers with a bus error — relevant
if you ever see spurious instruction access faults.

---

## 3. Quick start

```bash
cd <repo>/board/linux
TTY=/dev/ttyUSB0 KERN_IMG=Image-console.bin \
  ./boot_linux_c2fix8.sh ../../bitstream/concordia2_linux_130b5ddb.bit
```

> The script reads images from `/home/ali/yocto-riscv/concordia-boot/img/`. To use this repo's
> `linux/` folder instead, point `IMG` in
> [`chunked_load_board2.sh`](board/linux/chunked_load_board2.sh) at it, or symlink:
> `ln -s <repo>/linux /home/ali/yocto-riscv/concordia-boot/img`

**~35–40 minutes**, almost all of it the 39 MB JTAG transfer. Then go to §6 to log in.

Sections 4–5 do the same thing manually, which is what you want when something misbehaves.

---

## 4. Step by step

### 4.0 Pre-flight (prevents the two most common failures)

```bash
# (a) Find the console. The FT2232H exposes TWO interfaces:
#       :1.0 = channel A = JTAG   (no tty; OpenOCD claims it via libusb)
#       :1.1 = channel B = UART   (this is your console)
for i in /sys/bus/usb/devices/*:1.1; do ls $i | grep -o 'ttyUSB[0-9]*'; done
```
It renumbers between `ttyUSB0` and `ttyUSB1` across re-enumerations, and every frozen script
hardcodes one of them. **Always resolve it; never assume.**

```bash
# (b) Release stale holders — a leftover `cat` will silently eat your console bytes.
for p in $(fuser /dev/ttyUSB0 2>/dev/null); do kill $p; done
pkill -9 -x openocd; pkill -9 -x hw_server
```

### 4.1 Program the bitstream

```bash
source /opt/Xilinx/2018.2/VIV/Vivado/2018.2/settings64.sh
vivado -mode batch -nojournal -nolog -notrace \
       -source board/linux/program_fpga_board2.tcl \
       -tclargs $PWD/bitstream/concordia2_linux_130b5ddb.bit
```
Success looks like:
```
INFO: selected 100T hw_target = localhost:3121/xilinx_tcf/Digilent/210292BFA3E3A
INFO: [Labtools 27-3164] End of startup status: HIGH
INFO: bitstream load complete
```
`End of startup status: HIGH` is the one that matters. Then **kill `hw_server`** — it holds the
JTAG adapter and OpenOCD cannot attach while it runs:
```bash
pkill -9 -x hw_server; sleep 4
```

### 4.2 Start the console capture (before loading, so you catch early output)

```bash
stty -F /dev/ttyUSB0 57600 cs8 -cstopb -parenb raw -echo
cat /dev/ttyUSB0 | tee boot.log &
```

### 4.3 Start OpenOCD

```bash
openocd -f board/linux/cfg/onboard_ftdi_board2.cfg \
        -f board/linux/cfg/debug_bscan.cfg &
# wait for:  Listening on port 3334 for gdb connections
```

Key settings in those configs:

| setting | value | note |
|---|---|---|
| `adapter driver` | `ftdi` | |
| `ftdi vid_pid` | `0x0403 0x6010` | FT2232H |
| `ftdi serial` | `210292BFA3E3` | change for another board |
| `ftdi channel` | `0` | channel A = JTAG |
| `adapter speed` | `4000` (kHz) | raising it makes the 39 MB load faster but less reliable |
| `gdb_port` | **3334** | not the default 3333 |
| `riscv expose_csrs` | `3528,3529,3532-3534,3552-3555,4032-4036` | custom CSRs; GDB cannot see non-standard CSRs otherwise |

### 4.4 Load the three images

**Load in chunks.** A single 39 MB `restore` desynchronises the debug module. The supplied script
splits it into 16 pieces, each its own GDB invocation, and restarts OpenOCD and retries just that
chunk on failure:

```bash
NCHUNK=16 IMG=$PWD/linux bash board/linux/chunked_load_board2.sh
```

Equivalent by hand:
```gdb
target extended-remote :3334
monitor halt
restore linux/fw_jump.bin        binary 0x80000000
restore linux/my-soc-custom.dtb  binary 0x87F00000
restore linux/Image-console.bin  binary 0x80200000     # do this one in chunks
```

**Always verify by read-back** before resuming — a silently truncated load looks exactly like a
core bug:
```gdb
dump binary memory readback.bin 0x80000000 0x80041F20
```
```bash
cmp linux/fw_jump.bin readback.bin && echo "load VERIFIED"
```

### 4.5 Resume

```gdb
target extended-remote :3334
monitor halt
monitor riscv set_ebreakm off
monitor riscv set_ebreaks off
monitor reg pc 0x80000000
monitor reg a0 0
monitor reg a1 0x87F00000      # a1 = DTB physical address (the SBI/Linux boot protocol)
monitor resume
detach
```

Then **stop OpenOCD**:
```bash
pkill -9 -x openocd
```

> **Do not leave a debugger attached, and do not halt/resume during the boot.** Repeated
> halt/resume perturbs the core and makes a healthy boot look wedged. This cost real debugging
> time — see §8.

---

## 5. Watching the boot

```bash
tail -f boot.log
```

Expected sequence (~15 minutes after resume):
```
OpenSBI v1.4
Linux version 6.6.123-yocto-standard …
Machine model: My Custom RV64IMAC SoC
Freeing unused kernel image (initmem) memory: 20408K
Run /sbin/init as init process
INIT: version 3.04 booting
Starting udev …  random: crng init done
INIT: Entering runlevel: 5
Starting OpenBSD Secure Shell server: sshd
  generating ssh RSA host key... ECDSA... ED25519... done.
Starting syslogd/klogd: done
OpenEmbedded nodistro.0 my-soc /dev/console
my-soc login:
```

**Host-key generation is silent for several minutes.** It is RSA primality testing on a ~10 MHz
core. Do not mistake it for a hang, and do **not** attach JTAG to check.

**Liveness without a debugger:** init reprints periodic messages on a fixed schedule (for example
a getty respawn notice every 5 minutes). A second copy of any periodic message proves the kernel
is scheduling. Prefer this over halting the core.

Health check at any time:
```bash
grep -cE 'Oops|Kernel panic' boot.log     # must be 0
```
The kernel runs with `panic_on_warn=1`, so reaching a login prompt means **no kernel warning
occurred at all**.

---

## 6. Logging in

The capture process is read-only and will eat your keystrokes. Replace it with a terminal:

```bash
for p in $(fuser /dev/ttyUSB0 2>/dev/null); do kill $p; done
screen -dmS concordia -L -Logfile console.log /dev/ttyUSB0 57600
screen -r concordia
```

```
my-soc login: root
Password:              <-- empty. Just press Enter.
root@my-soc:~#
```

`screen` keys: `Ctrl-A` `D` detach · `screen -r concordia` reattach · `Ctrl-A` `a` send a literal
`Ctrl-A`. `minicom -b 57600 -D /dev/ttyUSB0` works equally well.

Try:
```sh
uname -a
cat /proc/cpuinfo          # ISA the kernel decoded from the DTB
cat /proc/interrupts       # run twice: timer counts must increase
free                       # ~128 MB
ls /
```

`/home/root` is **empty**, so a bare `ls` printing nothing is correct, not a failure. Use
`ls -la`, or append `; echo rc=$?` to distinguish empty output from an error.

**Not available:** no Ethernet (`ip`/`ping`/`ssh` have no device), no RTC (`hwclock` fails), no
persistent storage — the rootfs is an initramfs in RAM, so changes are lost on reboot.
`reboot`/`halt` cost you another full JTAG reload.

**Do not paste long multi-line blocks.** At 57600 with no flow control a fast burst drops its
first and last characters. Type one command at a time.

---

## 7. Rebuilding the kernel image

`Image-console.bin` is the stock Yocto image with **one line of `/etc/inittab` changed**. The
stock image runs getty on `ttyS0`, which this kernel never registers (its console is `hvc0`), so
init loops with `Id "S0" respawning too fast` and you never get a prompt.

```bash
./linux/make_image_console.py Image.stock linux/Image-console.bin
```

Three things that script gets right, and that a naive rebuild gets wrong:

1. **Patch in place at identical byte count.** Re-archiving the initramfs as a non-root user
   loses the `/dev` device nodes, and only **400 bytes** of zero padding remain after the cpio
   `TRAILER` — far too little to append a second concatenated archive (~1650 needed). So the
   line is overwritten at exactly the same length, padded with a `#` comment, leaving every cpio
   header, offset and length untouched.
2. **getty on `/dev/console`, not `hvc0`.** `/etc/securetty` lists `console` but **not** `hvc0`,
   and `login` refuses root on a non-secure tty. `/dev/console` is the same UART and is allowed.
3. **Integrity assertion.** Any spliced image must satisfy:
   ```bash
   od -An -tu8 -j 33465360 -N8 linux/Image-console.bin     # must print 18721280
   ```
   That offset holds `__initramfs_size`. A `0` means the splice ran past the region and
   overwrote live kernel code — the kernel then dies before its first `printk`, with OpenSBI's
   banner printing normally first. Derive the region from `__initramfs_start`/`__initramfs_size`
   in the matching `vmlinux`, never by searching for cpio `TRAILER` markers (they also occur
   *outside* the initramfs).

---

## 8. Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| OpenOCD cannot claim the adapter | `hw_server` still running from Vivado | `pkill -9 -x hw_server` |
| `Listening on port 3334` never appears | wrong FTDI serial, or adapter busy | check `ftdi serial` in the cfg; `lsusb` for `0403:6010` |
| No UART output at all | wrong tty | resolve interface `:1.1` (§4.0) |
| Output garbled / characters lost | two readers on the port, or a pasted burst | one reader only; type interactively |
| Load fails midway | debug module desync on a long transfer | use the chunked loader; it retries the failed chunk |
| Boot dies before `/sbin/init` | bad/partial image load | read-back verify (§4.4) |
| `INIT: Id "S0" respawning too fast` | getty on a nonexistent device | use `Image-console.bin`, not the stock image |
| `login:` shown but root refused | tty not in `/etc/securetty` | use `/dev/console`, not `hvc0` |
| Looks hung at host-key generation | normally fine | wait 10+ min; confirm via a repeated periodic message; do **not** attach JTAG |
| Boot looks wedged right after you checked it with GDB | **your own halt/resume** | never attach during boot; re-run clean |
| `Kernel panic … Fatal exception in interrupt` | genuine core issue | confirm the bitstream md5 is `130b5ddb…`; earlier bitstreams fault here |

Harmless and expected: `ip: SIOCGIFFLAGS: No such device` (no Ethernet),
`hwclock: can't open '/dev/misc/rtc'` (no RTC), `hrtimer: interrupt took … ns` (slow core).

---

## 9. Reading custom CSRs over JTAG

The design exposes read-only diagnostic CSRs. GDB cannot see non-standard CSRs unless OpenOCD is
told to expose them — already configured in `debug_bscan.cfg` as
`riscv expose_csrs 3528,3529,3532-3534,3552-3555,4032-4036`.

| CSR | GDB name | contents |
|---|---|---|
| `0xFC0` | `$csr4032` | `[7:4]` D max-retry, `[2]` D watchdog fired, `[1]` **I bus-error ever**, `[0]` D bus-error ever |
| `0xFC1` | `$csr4033` | `{charged_pc[31:0], erroring_line[31:0]}` of the first fault charged to a DRAM PC |
| `0xFC2` | `$csr4034` | `{blocked_cnt, delivered_cnt}` of I$ bus errors |
| `0xFC3` | `$csr4035` | `{low_addr_err_cnt, dram_addr_err_cnt}` |
| `0xFC4` | `$csr4036` | term attribution: `[2]` HPTW, `[1]` bus error, `[0]` PMA/PMP |

```gdb
monitor halt
printf "FC0=%lx FC2=%lx\n", $csr4032, $csr4034
monitor resume
```
An **absent** CSR makes GDB error ("Value can't be converted to integer") rather than read 0 — so
"not implemented" can never be mistaken for "zero". Sanity-check the mechanism with
`$csr768`, which must equal `$mstatus`.

Remember that halting perturbs a running boot; read these **after** a failure, not during a boot.
