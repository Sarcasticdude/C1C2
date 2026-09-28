# linux/ — everything needed to boot Linux on Concordia-2

Load addresses (the AXI fabric decodes **only** `0x80000000`–`0x87FFFFFF`, 128 MB):

| file | load address | what it is |
|---|---|---|
| `fw_jump.bin` | `0x80000000` | OpenSBI v1.4 (M-mode firmware) |
| `Image-console.bin` | `0x80200000` | Linux 6.6.123 + built-in initramfs rootfs |
| `my-soc-custom.dtb` | `0x87F00000` | device tree; passed to the kernel in `a1` |

Resume at `pc=0x80000000`, `a0=0`, `a1=0x87F00000`.

Verify before use: `md5sum -c MANIFEST.md5`

**`Image-console.bin` vs the stock Yocto image:** one line of `/etc/inittab` differs, so getty
runs on `/dev/console` instead of `ttyS0`. The stock image boots perfectly but never shows a
login prompt, because this kernel's console is `hvc0` and no `ttyS0` is ever registered.
`make_image_console.py` regenerates this file from a stock image and documents why the patch is
applied in place at identical byte count.

Login: user `root`, **empty password**.

Full instructions: [`../LINUX_BRINGUP_GUIDE.md`](../LINUX_BRINGUP_GUIDE.md)
