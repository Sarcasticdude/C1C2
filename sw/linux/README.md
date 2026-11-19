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
