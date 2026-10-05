# Concordia-2 — Boot Linux on the Nexys A7 and log in

Operator runbook. Everything here was executed end to end on 2026-09-26 and produced an
interactive root shell with **zero kernel faults**.

| | |
|---|---|
| Board | Digilent Nexys A7-100T, serial **210292BFA3E3** |
| Bitstream | `/home/ali/yocto_ACT/Concordia-2/src/out_c2fix12/soc_top_synth_wrapper_y2.bit` (md5 `130b5ddb…`, 3 825 906 B) |
| Boot kit | `/home/ali/yocto-riscv/concordia-boot/` |
| Console | `/dev/ttyUSB0` @ **57600** 8N1 |
| Login | user `root`, **empty password** |

---

## TL;DR — one command

```bash
cd /home/ali/yocto-riscv/concordia-boot
TTY=/dev/ttyUSB0 KERN_IMG=Image-console.bin \
  ./boot_linux_c2fix8.sh /home/ali/yocto_ACT/Concordia-2/src/out_c2fix12/soc_top_synth_wrapper_y2.bit
```

This programs the FPGA, loads OpenSBI + kernel + DTB over JTAG, and resumes the core.
**Takes ~35–40 minutes** — almost all of it the 41 MB JTAG transfer.

Then hand the port to a terminal (see [Step 4](#step-4--log-in)) and log in as `root`.

---

## Step 0 — Pre-flight (30 seconds, prevents the two most common failures)

```bash
cd /home/ali/yocto-riscv/concordia-boot

# 1. The live OpenSBI slot must be the STOCK build, not the diag one.
md5sum img/fw_jump.bin img/fw_jump.bin.stock
#    They must MATCH (f6387a9d82c4b00d0d27feee93d19ab9).
#    If not:  cp img/fw_jump.bin.stock img/fw_jump.bin

# 2. Find the console tty. Interface :1.1 is the console; :1.0 is JTAG.
for i in /sys/bus/usb/devices/2-5:1.*; do
  echo "$(basename $i) -> $(ls $i | grep -o 'ttyUSB[0-9]*')"
done
#    Expect  2-5:1.1 -> ttyUSB0 .  If it says ttyUSB1, pass TTY=/dev/ttyUSB1 below.

# 3. Release anything holding the console or the JTAG adapter.
for p in $(fuser /dev/ttyUSB0 2>/dev/null); do kill $p; done
pkill -9 -x openocd; pkill -9 -x hw_server
```

Both checks exist because both have silently wasted board runs: the live `fw_jump.bin` was once
byte-identical to `fw_jump-diag.bin`, and the FT2232H console has renumbered from `ttyUSB1` to
`ttyUSB0` across re-enumerations while every frozen script hardcodes `ttyUSB1`.

---

## Step 1 — What gets loaded where

`chunked_load_board2.sh` places three files in DRAM. Loading is chunked because a single 41 MB
`restore` desynchronises the OpenOCD debug module.

| file | md5 | load address |
|---|---|---|
| `img/fw_jump.bin` (OpenSBI v1.4) | `f6387a9d…` | `0x80000000` |
| `img/Image-console.bin` (kernel + initramfs) | `0ba0a41d…` | `0x80200000` |
| `img/my-soc-custom.dtb` | `5232d515…` | `0x87F00000` |

The core is then resumed at `pc=0x80000000`, `a0=0`, `a1=0x87F00000`.

DRAM is **128 MB, `0x80000000`–`0x87FFFFFF`** — the only range the AXI fabric decodes.

### Which kernel image?

`KERN_IMG` selects it; the loader defaults to `Image-initramfs-my-soc.bin`, which is **not** what
you want for a login.

| image | use |
|---|---|
| **`Image-console.bin`** | **This one.** getty + login on `/dev/console` → root login works. |
| `Image.stock` | Boots fine, but getty is configured for `ttyS0`, which this kernel never registers → no prompt, just `INIT: Id "S0" respawning too fast`. |
| `Image-hvc0.bin` | getty on `hvc0`. Prompt appears, but `hvc0` is **not** in `/etc/securetty`, so root login may be refused. |

---

## Step 2 — Run the boot

```bash
cd /home/ali/yocto-riscv/concordia-boot
TTY=/dev/ttyUSB0 KERN_IMG=Image-console.bin \
  ./boot_linux_c2fix8.sh /home/ali/yocto_ACT/Concordia-2/src/out_c2fix12/soc_top_synth_wrapper_y2.bit
```

Stages you will see:

1. `STAGE1: program …` — Vivado programs the FPGA. Look for `End of startup status: HIGH`.
2. `STAGE2: UART capture` — starts logging to `RUN_<timestamp>.uart.log`.
3. `STAGE3: chunked load` — the long part, ~20 minutes.
4. `STAGE4: resume` — sets `pc`/`a0`/`a1` and releases the core.

**Do not attach a debugger after resume.** Repeated OpenOCD halt/resume perturbs the core and
makes a healthy boot look wedged.

---

## Step 3 — Watch it boot (~15 min after resume)

```bash
U=$(ls -t RUN_*.uart.log | head -1)
tail -f "$U"
```

A healthy boot, in order:

```
OpenSBI v1.4
Linux version 6.6.123-yocto-standard …
Freeing unused kernel image (initmem) memory: 20408K
Run /sbin/init as init process
INIT: version 3.04 booting
Starting udev …  random: crng init done
INIT: Entering runlevel: 5
Starting OpenBSD Secure Shell server: sshd
  generating ssh RSA host key... ECDSA... ED25519... done.     ← slow, several minutes, silent
Starting syslogd/klogd: done
OpenEmbedded nodistro.0 my-soc /dev/console
my-soc login:
```

**The silence during host-key generation is normal** — it is minutes of RSA primality testing
with no output. Do not interpret it as a hang. If you need to know whether the core is alive
without touching JTAG: init reprints `Id "S0" respawning too fast` every 5 minutes, so a second
copy of any periodic message proves it is scheduling.

Check for faults at any time:

```bash
grep -cE 'Oops|Kernel panic' "$U"      # expect 0
```

---

## Step 4 — Log in

The boot script leaves a **read-only** `cat` on the port. It will eat your keystrokes, so replace
it with a terminal:

```bash
for p in $(fuser /dev/ttyUSB0 2>/dev/null); do kill $p; done
screen -dmS concordia -L -Logfile ~/concordia_session.log /dev/ttyUSB0 57600
screen -r concordia
```

At the prompt:

```
my-soc login: root
Password:                ← empty. Just press Enter.
root@my-soc:~#
```

Screen keys: **`Ctrl-A` `D`** detaches, `screen -r concordia` reattaches, **`Ctrl-A` `a`** sends a
literal `Ctrl-A` to the shell.

`minicom -b 57600 -D /dev/ttyUSB0` works equally well.

### Sanity check

```sh
uname -a
# Linux my-soc 6.6.123-yocto-standard #1 … riscv64 GNU/Linux
```

---

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| No UART output at all | Wrong tty | Re-run the Step 0 check; interface `:1.1` is the console |
| Output garbled / characters missing | Two readers on one port, or a fast programmatic burst | Kill the `cat`; type interactively rather than pasting bursts. 57600 with no flow control drops the first/last char of a burst |
| `INIT: Id "S0" respawning too fast` | getty on a device that does not exist | You booted `Image.stock`. Use `KERN_IMG=Image-console.bin` |
| `login:` appears but root is refused | tty not in `/etc/securetty` | You booted `Image-hvc0.bin`. Use `Image-console.bin` (`/dev/console` is listed) |
| Boot dies before `/sbin/init` | Stale/diag OpenSBI, or a bad JTAG load | Step 0 check 1; the loader verifies by read-back — look for `readback VERIFIED` |
| Looks hung at host-key generation | Usually normal | Wait 10+ min. Confirm liveness from a repeated periodic message; do **not** attach JTAG |
| `Kernel panic … Fatal exception in interrupt` | Genuine core regression | Confirm the bitstream is `130b5ddb…`; earlier bitstreams fault here |

---

## Notes

* `ip: SIOCGIFFLAGS: No such device` and `hwclock: can't open '/dev/misc/rtc'` are expected —
  this SoC has no Ethernet or RTC. Harmless.
* `hrtimer: interrupt took … ns` is expected on a ~10 MHz soft core. Harmless.
* The kernel runs with `panic_on_warn=1`, so **any** kernel warning halts the boot. A clean run
  to a login prompt therefore means no warnings occurred.
* Rebuilding `Image-console.bin` from `Image.stock`: patch `/etc/inittab` **in place** inside the
  cpio at identical byte count. Do not re-archive — extracting as non-root loses `/dev` nodes,
  and only 400 bytes of padding remain after the TRAILER (too few to append an archive).
  Integrity check on any spliced image, which must print `18721280`:

  ```bash
  od -An -tu8 -j 33465360 -N8 img/Image-console.bin
  ```
