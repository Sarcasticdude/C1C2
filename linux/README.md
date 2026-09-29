# linux/ — everything needed to boot Linux on Concordia-2

Load addresses (the AXI fabric decodes **only** `0x80000000`–`0x87FFFFFF`, 128 MB):

| file | load address | what it is |
|---|---|---|
| `fw_jump.bin` | `0x80000000` | OpenSBI v1.4 (M-mode firmware) |
| `Image-console.bin` | `0x80200000` | Linux 6.6.123 + built-in initramfs rootfs |
| `my-soc-custom.dtb` | `0x87F00000` | device tree; passed to the kernel in `a1` |
| `Image-rvc-console.bin` | `0x80200000` | **alternative kernel, C extension enabled** (see below) |

Resume at `pc=0x80000000`, `a0=0`, `a1=0x87F00000`.

Verify before use: `md5sum -c MANIFEST.md5`

**`Image-console.bin` vs the stock Yocto image:** one line of `/etc/inittab` differs, so getty
runs on `/dev/console` instead of `ttyS0`. The stock image boots perfectly but never shows a
login prompt, because this kernel's console is `hvc0` and no `ttyS0` is ever registered.
`make_image_console.py` regenerates this file from a stock image and documents why the patch is
applied in place at identical byte count.

Login: user `root`, **empty password**.

## `Image-rvc-console.bin` — the C-extension (RVC) kernel

Same kernel version and rootfs, rebuilt with `CONFIG_RISCV_ISA_C=y`. Use it in place of
`Image-console.bin` at the same load address; nothing else changes.

It is genuinely RVC-compiled, verified four ways rather than assumed:

| check | result |
|---|---|
| `config-rvc` declares | `CONFIG_RISCV_ISA_C=y` |
| config embedded in the built vmlinux (IKCFG) | `CONFIG_RISCV_ISA_C=y` |
| 16-bit parcels in the image | ~60% (a non-RVC kernel is ~0%) |
| booted on silicon | `uname -r` -> `6.6.123-yocto-standard-rvc`, root shell |

The embedded-config check matters: the *shipped* `Image-console.bin` is **not** RVC-compiled
(`# CONFIG_RISCV_ISA_C is not set`), which is only visible from the config inside the binary,
not from the file name or size. Check the binary, not the label.

Size: 26.9 MB vs 38.9 MB for the non-RVC image -- the code is ~30% smaller.

`build-rvc-kernel.sh` rebuilds it; `config-rvc` is the exact config used.

The core implements C (`misa` bit 2 set, `IALIGN=16`), so both kernels run. Note that RVC
exercises 2-mod-4 instruction addresses, which non-RVC workloads never generate.

Full instructions: [`../LINUX_BRINGUP_GUIDE.md`](../LINUX_BRINGUP_GUIDE.md)
