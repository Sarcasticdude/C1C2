# C2 Ethernet under Linux: driver, timer fix, first TCP numbers (2026-11-18/19)

Board: Nexys Video, bitstream `src/out_nexys200t_m50_512_eth_m5_perf/` (ETH_NV + ETH_M5 + perf), 50 MHz core,
kernel 6.6.123-yocto-standard. Peer: Ubuntu VM on the bridged Realtek port (`enp0s3`, 192.168.77.10).

## 1. Linux network driver (sw/linux/c2eth)

* Out-of-tree module against plain kernel.org 6.6.123 with the board's own config (`extract-ikconfig` from the
  Image) and `select SPARSE_IRQ` removed from `arch/riscv/Kconfig` (the board kernel has it off).
  `CONFIG_MODVERSIONS` and module signing are off, so vermagic `6.6.123-yocto-standard mod_unload riscv` is the
  only check. Modules go in the initramfs under `usr/bin/` (`/root` does not exist).
* No DT node: registers 0x2000_4000, rings 256 x 2 KB at 0x8400_0000 (RX) / 0x8410_0000 (TX), PLIC source 8
  mapped through the PLIC domain with `irq_create_fwspec_mapping`.
* One copy per frame between skb and ring slot (slots are uncached; no cache maintenance on C2).
* Params: `use_irq=1` (PLIC, recommended), `poll_us`, `wide=1` (64-bit window accesses: works), `mac`, `ring_log2`.
* **First silicon test of the NIC interrupt: works** (PLIC 8 -> Linux irq 4). Link 1000 Mb/s FD, ping ~6 ms,
  zero drops/errors in every run.

## 2. Timer fault: root cause and fix

Symptom: ~1 timer interrupt per second instead of HZ=250 (ping 1000 ms, TCP ~2 Mb/s).

Isolation, all on silicon:

| Test | Result | Rules out |
|---|---|---|
| busy loop (no `wfi`) | still ~1/s | idle / WFI wake |
| `c2tmr.ko`: hrtimers of 1 ms .. 700 ms | each fires 1.0006 s after the previous | broken compare on 2^24 boundary |
| `c2sbi.ko`: `sbi_ecall(TIME, SET_TIMER)` with irqs off, poll `sip.STIP` | exactly 1.000 s after the call for 1 ms/10 ms/100 ms/500 ms | Linux |
| + `fence iorw` / uncached read after the ecall | unchanged | posted store stuck in the LSU |
| deadlines -100 ms, 0, 1 ms, 2 s, 3 s | first three at 1.000 s, 2 s and 3 s exact | CLINT compare / write path |

=> a software clamp `next >= now + 1 s` between Linux and the CLINT, i.e. in OpenSBI. Every `linux/fw_jump*.bin`
shares the same OpenSBI code (code-part md5 `7322cfbf61`); it is not the stock build (cf. DEFECT_LOG #25: the live
image was once the diag OpenSBI).

Fix (firmware only, no RTL): stock OpenSBI v1.4 rebuilt with the old image's embedded FDT:

    make PLATFORM=generic CROSS_COMPILE=.../riscv64-unknown-linux-gnu- \
         PLATFORM_RISCV_ISA=rv64imac_zicsr_zifencei PLATFORM_RISCV_ABI=lp64 \
         FW_TEXT_START=0x80000000 FW_JUMP_ADDR=0x80200000 FW_JUMP_FDT_ADDR=0x87F00000 \
         FW_FDT_PATH=<FDT extracted from the old fw_jump at offset 0x26000>

After: deadlines exact (past/0 fire immediately, 1 ms at 1 ms), ~260 timer irq/s. Installed as
`linux/fw_jump-50m-512m-ttys.bin`. **The other `fw_jump-*.bin` still carry the bad OpenSBI** and need the same
rebuild with their own FDT.

Also confirmed: OpenSBI's PMP makes the CLINT (0x2001_0000) M-mode only, so S/U-mode cannot read mtimecmp.

## 3. TCP throughput (sw/nictest/c2perf.c, libc-free)

busybox `nc` has no listen mode and iperf3 needs an lp64 libc, so `c2perf` (send/receive meter) is used.

| Direction | wide=0 | wide=1 | CPU while sending |
|---|---|---|---|
| board -> VM | 4.9 Mb/s | 5.1 Mb/s | 0 % idle: 82-84 % sys, 13-15 % sirq, 2 % usr |
| VM -> board | 10.1 Mb/s | -- | -- |

~440 full segments/s when sending = **~113,000 cycles per 1448-byte segment** (~80 cycles/byte).
64-bit window copies barely help, so the ring-slot copy is not the bottleneck.

## 4. Core speeds (c2perf -m, 50 MHz)

| Measurement | MB/s | cycles/byte |
|---|---|---|
| copy 4 KB cache-resident, 8 B words | 20.7 | 2.40 (~19 cycles per ld+sd pair) |
| copy 4 KB cache-resident, bytes | 25.0 | 1.99 |
| copy 2 MB DRAM, 8 B words | 9.6 | 5.17 |
| sum32 4 KB cache-resident | 19.8 | 2.51 (~10 cycles per 32-bit load) |
| sum32 4 MB DRAM | 9.6 | 5.16 |
| syscall round trip (getppid) | -- | 969 cycles |

Memory operations cost ~10 cycles each even on cache hits, and word copies are no faster than byte copies.
Per-byte work in the TCP send path (copy from user, checksum, slot copy) accounts for only ~10-15 of the 80
cycles/byte; the rest is per-packet kernel work running at low IPC on this core.

## 5. ATP-02 status

ATP-02 (>= 940 Mb/s TCP) is at ~0.5-1 %. The NIC is proven at line rate (984 Mb/s duplex, nictest);
the limit is the 50 MHz in-order core running the Linux TCP/IP stack. See the ATP-02 plan for options.
