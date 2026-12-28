# Linux modules for C2 (kernel 6.6.123-yocto-standard)

Built out of tree against a plain kernel.org 6.6.123 tree with the board's own config:

    tar xf linux-6.6.123.tar.xz && cd linux-6.6.123
    scripts/extract-ikconfig <Concordia-2>/linux/Image-console-fast-nic.bin > .config
    sed -i '/select SPARSE_IRQ/d' arch/riscv/Kconfig     # the board kernel has SPARSE_IRQ off
    export ARCH=riscv CROSS_COMPILE=/home/roott/Desktop/vex/riscv/bin/riscv64-unknown-linux-gnu-
    make olddefconfig && make kernelrelease              # must print 6.6.123-yocto-standard
    make -j$(nproc) modules_prepare

Then `make` in each folder (KDIR defaults to ~/Desktop/cpu/linux-6.6.123).
Add the .ko files to the initramfs under usr/bin/ (/root does not exist; root's home is /home/root):

    python3 linux/make_image_add.py linux/Image-console-fast-nic.bin linux/Image-console-fast-mod.bin \
      --add usr/bin/c2eth.ko=sw/linux/c2eth/c2eth.ko

## c2eth -- network driver for c2_eth_nic
    insmod /usr/bin/c2eth.ko use_irq=1          # PLIC source 8; use_irq=0 = 250 us hrtimer polling
    ip link set eth0 up; ip addr add 192.168.77.50/24 dev eth0
Params: use_irq, poll_us, wide (64-bit window copies), mac, ring_log2.
Status 2026-11-18: link 1000 Mb/s FD, ping 5 ms, NIC interrupt works on silicon, TCP via nc ~1.9 Mb/s
(limited by the timer fault below, not the NIC).

## c2tmr / c2sbi -- timer diagnostics
Linux gets ~1 timer interrupt per second instead of HZ=250. c2tmr shows every hrtimer fires
~1.0006 s after the previous one whatever delay is asked. c2sbi programs sbi_set_timer directly
with interrupts off and reports when sip.STIP rises, to split OpenSBI/CLINT from Linux/core.
Both print to dmesg and unload themselves (insmod returns EAGAIN on purpose).

## c1mbx_ko -- kernel driver for the C1C2 mailbox to the secure core (/dev/c1mbx)
    KDIR=<built kernel tree> OUT=<build dir> sw/linux/c1mbx_ko/build_ko.sh
    insmod c1mbx.ko
A request to the PKCS#11 token is one ioctl (c1mbx_ioctl.h): the driver copies the parameter
block and data through the shared window, starts the request and sleeps until the mailbox's
interrupt (PLIC source 9; no device-tree node, mapped through the PLIC's domain like the NIC's).
Requests of different programs take turns, and the token sessions of a program that died are
closed for it (the token has two). The library sw/linux/c1p11 uses the driver when /dev/c1mbx
exists and /dev/mem otherwise; programs need no change. While the driver is loaded, /dev/mem
tools on the mailbox (c1mbx below, or C1P11_DEVMEM=1) do not work: the driver takes the answers.
Counters: /sys/module/c1mbx/parameters/{n_req,n_irq,n_stale,n_closed}.
Status 2026-12-29, VC707: token test 32 checks pass; two programs at once correct; three programs
killed in mid-run, sessions closed, token test passes after; p11bench 628/644 kB/s (638-670 with
/dev/mem); relay over Ethernet 422-429 kB/s (442-444 with /dev/mem, same binary).

## c1mbx -- mailbox test tool for the C1C2 secure zone (user space)
A static RV64IMAC program, not a module: `make -C sw/linux/c1mbx` (toolchain with an lp64 soft-float
glibc, default /opt/riscv), then add it to the initramfs like the modules:

    python3 linux/make_image_add.py <in Image> <out Image> --add usr/bin/c1mbx=sw/linux/c1mbx/c1mbx

It maps the mailbox registers (0x2000_6000) and the shared window (0x8500_0000) through /dev/mem and
talks to the secure core's first firmware (verif/secure/fw/tests/c1c2boot). No device-tree change is
needed: the window lies inside the 32 MB the tree already reserves `no-map` for the NIC, whose driver
uses only the first 2 MB (0x8400_0000).

    c1mbx info | probe | copy [len] | kat | bench [len] [n]

`kat` checks AES-256-GCM against a known answer; `bench` prints the throughput of sealing records
through the mailbox and the secure core's own cycle counts.
