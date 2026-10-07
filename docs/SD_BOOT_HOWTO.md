# Boot Linux from the SD card (AXKU5)

Run everything from `/home/ali/yocto_ACT/Concordia-2-axku5`. About 22 min to login.

## 1. Write the card

Card in the PC's reader:

```bash
sudo tools/write_slot.sh kernel linux/Image-console-noRSA.bin
```

Expect `VERIFIED`. Then put the card in the board.

If `linux/Image-console-noRSA.bin` is missing (it is not in git), make it:
`linux/make_image_norsa.py linux/Image-console.bin linux/Image-console-noRSA.bin`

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
| Original kernel (RSA key, 36–90 min boot) | `sudo tools/write_slot.sh kernel linux/Image-console.bin` |
| Rewrite all slots | `sudo tools/write_sd_full.sh` then step 1 |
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
