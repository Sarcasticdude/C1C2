# Booting Linux from the SD card — Concordia-2

Everything you need, in order. Takes ~5 min of work plus ~25 min of boot.

---

## 1. What you need

| | |
|---|---|
| Board | Nexys A7-100T, serial `210292BFA3E3` |
| Console | `/dev/ttyUSB1` @ 57600 8N1 |
| Bitstream | `src/out_bootrom/soc_top_synth_wrapper_y2.bit` (`96cbb1ad…`) |
| Card | any ≥256 MB SD card, already GPT-partitioned (see §6 if not) |

---

## 2. Write the card

Put the card in the **host** reader, then:

```bash
cd /home/ali/yocto_ACT/Concordia-2
sudo tools/write_sd_full.sh
```

That writes all four slots and verifies each one. Put the card back in the board.

**Want a shell in ~8 min instead of a full boot in ~25?** Write this one extra slot —
it skips every init script (no udev, no SSH key generation):

```bash
sudo tools/write_slot.sh opensbi /home/ali/yocto-riscv/concordia-boot/img/fw_jump-shell.bin
```

To go back to the full boot, write `fw_jump.bin` to the same slot.

---

## 3. Boot

```bash
./boot_sd.sh
```

It programs the FPGA and starts capturing the console. Stage 0 runs straight after.

---

## 4. Watch it

```bash
tail -f "$(ls -dt sdboot_*/uart.log | head -1)"
```

Use that exact command — `tail -f sdboot_*/uart.log` tails every historical log at once.

Expected milestones:

```
=== Concordia-2 stage 1 ===
OpenSBI -> 80000000 . ok
kernel  -> 80200000 ....(80 dots).... ok      ~4 min
dtb     -> 87f00000 . ok
OpenSBI v1.4                                   ~5 min
Linux version 6.6.123-yocto-standard           ~6 min
cpu0: Ratio of byte access time ...            ~7 min   <- timer/CLINT healthy
Run /sbin/init as init process                 ~13 min
INIT: Entering runlevel: 5                     ~14 min
  generating ssh RSA host key...               ~12 min of silence, NORMAL
my-soc login:                                  ~25 min
```

---

## 5. Log in

```bash
screen /dev/ttyUSB1 57600
```

Press Enter, then:

* user `root`
* password **empty** — just press Enter

Detach without killing it: `Ctrl-A` then `d`. Reattach: `screen -r`.

> The rootfs is an initramfs in **RAM**. Nothing you change survives a reboot, and
> there is no network interface, so the serial console is the only way in or out.

---

## 6. If the card has never been prepared

`write_sd_full.sh` refreshes an existing layout; it does not create the GPT.
For a blank card, this repartitions it **destructively**, then write as in §2:

```bash
sudo ./prepare_sd_card.sh /dev/sdX     # replace sdX with the real device
```

Find the device first and check it is the card, not a disk:

```bash
lsblk -o NAME,RM,SIZE,TYPE,MOUNTPOINT
```

---

## 7. Troubleshooting

**`stty: /dev/ttyUSB1: Device or resource busy`**
Something owns the console. Usually a `screen` session or a leftover `cat`:

```bash
screen -ls                      # if a session is listed:
screen -S <pid>.<tty> -X quit
fuser -k /dev/ttyUSB1           # or kill whatever holds it
```

**Programming fails / board keeps the old image**
`openocd` or `gdb` holding the FTDI blocks Vivado, and the failure is easy to miss.
Always clear them first:

```bash
pkill -x openocd; pkill -x gdb; pkill -x hw_server; sleep 8
```

**Console silent after programming**
Confirm the board, not the console, is the problem — write a byte straight to the
UART over JTAG and see if it reaches the host. If `Z` appears, the console is fine.

**A write "verified" but the card did not change**
Never verify a block write with a plain `dd | md5sum`: the read comes back out of
the buffer cache and matches even if the card rejected the write. `write_slot.sh`
already uses `iflag=direct` on both sides and compares against a before-sample.

**Boot stops partway with no output**
Check whether the core is actually executing, not just quiet:

```bash
tools/dump_state.sh probe       # mcycle must advance between samples
```

`mcycle` frozen at the same value means the core is stalled, not slow.

---

## 8. Card layout (reference)

| Slot | LBA | Size | Contents |
|---|---|---|---|
| stage 1 | 64 (absolute) | 64 sec | `stage1/stage1.bin` — read by `rom_stage0.S` |
| OpenSBI | part1 + 0 | 1024 sec | `fw_jump.bin` → `0x80000000` |
| kernel | part1 + 1024 | 81920 sec | `Image-console.bin` → `0x80200000` |
| dtb | part1 + 82944 | 64 sec | `my-soc-custom.dtb` → `0x87F00000` |

Partition 1 starts at LBA 2048.

> **The kernel command line does NOT come from the card's dtb slot.** `fw_jump.bin`
> has its own device tree compiled in (FDT magic at offset 155648) and hands that
> to Linux, overriding whatever stage 1 loaded. To change `bootargs`, patch the FDT
> inside `fw_jump.bin` and write the **opensbi** slot — editing the dtb slot has no
> effect. This is why `fw_jump-shell.bin` exists.
