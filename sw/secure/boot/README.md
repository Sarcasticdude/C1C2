# C1C2 two-stage secure boot

Nothing runs on either core that the secure core has not verified first.

```
power-on            secure core (C1)                              application core (C2)
   |   boot ROM (block RAM, in the bitstream, cannot be written)        in reset
   |     reads the FSBL image from the SD card (or the console)            |
   |     ML-DSA-44 signature + SHA-256, pinned key, version floor          |
   |   FSBL = PKCS#11 token + loader, runs from the ITCM                   |
   |     token start-up (TRNG, DRBG, device identity)                      |
   |     reads the signed manifest; loads OpenSBI, kernel, device tree     |
   |     into DDR; SHA-256 of each copy against the manifest               |
   |     APP_LOCK | C2_RELEASE ------------------------------------------> jump ROM: a0 = 0,
   |   token serves the mailbox                                            a1 = dtb, OpenSBI, Linux
```

Both signatures use one key here (`upstream/boot/cx_boot_pk.h`: the public **development**
key; a real device pins its own). Rollback floors are compile-time constants
(`ROM_MIN_SECVER`, `C2_MIN_SECVER`): these boards have no storage the secure core alone can
write. A failure at either stage leaves the application core in reset and says why on the
secure console.

The secure core cannot read the card's data itself (the controller hands out 8 bytes per
read); the application zone's DMA engine moves every block into DDR and the secure core reads
DDR. The check is always made on the copy that will be used, after it was loaded, with the
application core in reset and the DMA engine idle, so nothing can change it afterwards. The
application core's boot ROM must be the jump ROM (`C1C2_JUMP_ROM`, `src/soc/core/rom_jump.S`):
with the ordinary SD boot ROM that core would load the card again by itself, unchecked.

## Files

| file | what |
|---|---|
| `rom_main.c`, `rom.ld` | boot ROM (14 KB of the 32 KB ROM) |
| `c1sd.c` | SD card through the application zone's controller and DMA engine |
| `c2boot.c`, `c2boot.h` | second stage: manifest and images (linked into the FSBL) |
| `mkc1c2sd.py` | signs the manifest; makes the 133 KB boot area or a whole small card |
| `c1load.py` | sends an image to the boot ROM over the console |
| `../token` | `make fsbl`: the FSBL image; `make image`: development image without the second stage |

## Card layout

| blocks | content |
|---|---|
| 0 .. 33 | partition table (untouched) |
| 64 .. 127 | Concordia-2 stage 1 (only used by the ordinary SD boot) |
| 128 .. 383 | FSBL image: header 128 B, signature 2420 B, payload |
| 384 .. 391 | manifest image: count, entry point, per image: block, length, load address, SHA-256 |
| 2048 .. | first partition: OpenSBI at +0, kernel at +1024, device tree at +82944 |

```
make -C sw/secure/token fsbl OUT=$B                      # $B/fsbl.cxb and $B/cx_bootsign
sw/secure/boot/mkc1c2sd.py --fsbl $B/fsbl.cxb --bootsign $B/cx_bootsign \
    --image linux/fw_jump-50m-512m-115k.bin:2048:0x80000000 \
    --image linux/Image-rvc-console.bin:3072:0x80200000 \
    --image linux/my-soc-50m-512m-115k.dtb:84992:0x87F00000 --boot $B/boot.img
dd if=$B/boot.img of=/dev/sdX bs=512 seek=128 conv=notrunc
```

The three images must be on the card byte for byte as they were hashed.

## Bitstreams

```
FW=rom JUMP_ROM=1 scripts/build_c1c2_vc707.sh        # the secure boot as designed
FW=rom            scripts/build_c1c2_vc707.sh        # development: C2 keeps its own SD boot ROM
```

With `ROM_UART_BOOT=1` (default for now) the ROM first offers the console for about a second:
`c1load.py fsbl.cxb`, started before the board leaves reset, sends the image. It is verified
like one from the card, so this opens nothing; it is there because the card of a remote board
cannot always be rewritten. Set `ROM_UART_BOOT=0` for a ROM that only reads the card.

## Simulation

| run | what it shows |
|---|---|
| `verif/c1c2/run_soc.sh m4_secboot` | whole chain on the SoC with the card model: ROM, FSBL, manifest, two images, the application core runs the verified program and reaches the token (hours: about 2000 secure-core cycles a second) |
| `SECBOOT_FLIP=<byte> verif/c1c2/run_soc.sh m4_secboot` | one bit of the card changed: must end without the application core ever running |
| secure-zone bench, `+UART_BIN=` | ROM console path: good image, image with a changed bit, resend |
