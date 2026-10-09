# Boot Linux from the SD card (AXKU5)

Run everything from the repo root. About 22 min to login (10 MHz, no-RSA kernel).

## 1. Write the card

Card in the PC's reader (`write_slot.sh` finds it: the only removable disk). Each command
ends with `VERIFIED` (or "slot already held this content"). Then put the card in the board.

**Match the images to the bitstream's core clock.** A 10 MHz bitstream with 46 MHz images
(or the reverse) prints garbage or nothing after stage 0.

| Bitstream | Core clock |
|---|---|
| `src/out_axku5` (default `wrap_axku5.tcl`: load + store queues, LSUDQ; board-tested as `4f422eb1`) | 10.16 MHz |
| `src/out_axku5_lsudq_amoq` (`wrap_axku5_lsudq_amoq.tcl`: + forwarding + queued AMOs; board-tested as `d8f34d81`) | 10.16 MHz |
| `src/out_axku5_queueless` (`wrap_axku5_queueless.tcl`, as the `d3abb18f` board baseline) | 10.16 MHz |
| `src/out_axku5_{lsulq,lsudq_fwd}` (other LSU stages, for A/B) | 10.16 MHz |
| `../Concordia-2-axku5-cut3/src/out_axku5_cut3_c28*` (`AXKU5_CORE_CDIV 28`) | 46.43 MHz |

**10 MHz images** (the proven set):

```bash
sudo tools/write_slot.sh stage1  /home/ali/yocto_ACT/Concordia-2/stage1/stage1.bin
sudo tools/write_slot.sh opensbi /home/ali/yocto-riscv/concordia-boot/img/fw_jump.bin
sudo tools/write_slot.sh dtb     /home/ali/yocto-riscv/concordia-boot/img/my-soc-custom.dtb
```

**46 MHz images:**

```bash
C3=/home/ali/yocto_ACT/Concordia-2-axku5-cut3
sudo tools/write_slot.sh stage1  $C3/stage1/stage1-46m.bin
sudo tools/write_slot.sh opensbi $C3/linux/fw_jump-46m.bin
sudo tools/write_slot.sh dtb     $C3/linux/my-soc-46m.dtb
```

**Kernel** (same for both clocks; pick one):

| Kernel | Login | Command |
|---|---|---|
| No RSA host key (default) | ~22 min | `sudo tools/write_slot.sh kernel linux/Image-console-noRSA.bin` |
| Original (RSA key, 14–67 min extra) | 36–90 min | `sudo tools/write_slot.sh kernel linux/Image-console.bin` |
| RVC-compiled (not timed on AXKU5) | | `sudo tools/write_slot.sh kernel linux/Image-rvc-console.bin` |
| No RSA + lmbench (`lmb` command; [results](LMBENCH_RESULTS.md)) | ~22 min | `sudo tools/write_slot.sh kernel linux/Image-console-noRSA-lmb.bin` |

`linux/Image-console-noRSA.bin` is not in git; make it with
`linux/make_image_norsa.py linux/Image-console.bin linux/Image-console-noRSA.bin`. The lmbench
image is made from it with `linux/make_image_lmbench.py` (see [LMBENCH_RESULTS.md](LMBENCH_RESULTS.md)).

**Shell only** (no init scripts, ~8 min, Nexys-tested): write
`/home/ali/yocto-riscv/concordia-boot/img/fw_jump-shell.bin` to the `opensbi` slot instead
(10 MHz only).

| Image | md5 |
|---|---|
| `stage1.bin` (10 MHz) | `4e6fb13f…` |
| `fw_jump.bin` (10 MHz) | `f6387a9d…` |
| `my-soc-custom.dtb` (10 MHz) | `5232d515…` |
| `stage1-46m.bin` / `fw_jump-46m.bin` / `my-soc-46m.dtb` | `0095a020…` / `c4b4d86e…` / `f5444694…` |
| `Image-console.bin` / `Image-console-noRSA.bin` / `Image-rvc-console.bin` | `0ba0a41d…` / `a2d75a12…` / `48dbdefd…` |
| `Image-console-noRSA-lmb.bin` | `379df2da…` |

## 2. Boot

```bash
WAIT_LOGIN=1 scripts/boot_sd.sh       # LOGIN=1 also logs in as root
```

## 3. Watch

```bash
tail -f "$(ls -dt sdboot_axku5_*/console.log | head -1)"
```

| Minute | Line |
|---|---|
| 0.4 | `=== Concordia-2 stage 1 ===` |
| 4.6 | `OpenSBI v1.4` |
| 7.7 | `Run /sbin/init as init process` |
| 19.6 | `INIT: Entering runlevel: 5` |
| ~20.5 | `generating ssh ECDSA host key...` |
| ~22.4 | `my-soc login:` |

Gaps of a few minutes with no output are normal.

## 4. Log in

User `root`, empty password. Type with `board/axku5/slowtype.sh` (the console drops fast input):

```bash
board/axku5/slowtype.sh root
board/axku5/slowtype.sh "uname -a"
```

Or use `screen` (stop the capture first, it holds the console):

```bash
fuser -k /dev/serial/by-id/usb-Silicon_Labs_CP2102N_*
screen /dev/serial/by-id/usb-Silicon_Labs_CP2102N_* 57600
```

Press Enter, log in, and type slowly. `Ctrl-A d` detaches, `screen -r` reattaches.

## 5. Release the UART and reboot

A `screen` on the console blocks it even when detached, and `fuser` cannot see it (screen
is setgid), so `boot_sd.sh` cannot free it: the capture dies with `Device or resource busy`.
Quit it by name, then stop the capture:

```bash
screen -ls                                              # e.g. 1751512.pts-2.localhost (Detached)
screen -S 1751512 -X quit                               # use the number from screen -ls
fuser -k /dev/serial/by-id/usb-Silicon_Labs_CP2102N_*   # stop the capture
```

Then reboot with step 2. `boot_sd.sh` reprograms the FPGA, which restarts the board.

## Other options

| Want | Command |
|---|---|
| Rewrite all slots (10 MHz, original kernel) | `sudo tools/write_sd_full.sh`, then the kernel line of step 1 |
| Blank card | `sudo scripts/prepare_sd_card.sh /dev/sdc` (**erases**; check `lsblk` shows the card as `sdc`) then step 1 |
| Nexys A7 | `BOARD=nexys scripts/boot_sd.sh` |

## Troubleshooting

- **Long silence:** wait at least 1 hour before calling it a hang.
- **Don't use JTAG to check a hang:** an OpenOCD halt can freeze a healthy core by itself.
- **Programming fails:** `pkill -x openocd; pkill -x hw_server; sleep 8`
- **`read-only`:** turn off the SD card's write-protect switch.
## Why noRSA

The rootfs is in RAM, so sshd makes new host keys every boot. The RSA key is a random
prime search: 14–67 min at 10 MHz. `Image-console-noRSA.bin` (built by
`linux/make_image_norsa.py`) only makes the ECDSA and Ed25519 keys (~0.7 min). Nothing else
changes.
