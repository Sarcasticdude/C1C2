# Concordia-2 on Nexys Video: Gigabit Ethernet NIC (`nv-eth` branch)

This branch adds a gigabit Ethernet network interface to the Concordia-2 (C2) RV64IMAC SoC on the
Digilent Nexys Video (XC7A200T-1SBG484C, 512 MB DDR3). It builds on `nv-port`, which brought C2 up
on the board (Linux at 50 MHz, 512 MB, `ttyS0` console at 115200).

The NIC wraps Alex Forencich's 1G RGMII MAC and AXI DMA in a ring-buffer design (`c2_eth_nic`).
Frames move between the MAC and DDR3 by DMA; the CPU only touches a 4 KB register window.

## Status

| Gate | Result |
|---|---|
| Simulation (Verilator, RGMII loopback, random AXI stalls) | 13 tests, 256 frames byte-checked, **984.4 Mb/s full duplex** |
| Vivado 2019.1, 50 MHz, ETH_M5 + counters | WNS +0.179 ns, true hold ≈ +0.26 ns, all Ethernet clocks clean |
| Silicon: PHY | RTL8211E, link at 1000M full duplex |
| Silicon: ping | ARP + ICMP echo 5/5 to a PC, 1.6–2.5 ms |
| Silicon: full duplex | **TX 979–981 Mb/s** while receiving everything the PC sends (~800 Mb/s); `drop_fifo 0`, `rx_bad 0`, `axi_err 0`; every lost frame counted |
| Silicon: bus occupancy (measured) | NIC read 30.7 %, NIC write ~25 %, DDR3 waits ~1 % (64-bit @ 50 MHz) |
| Linux driver `c2eth.ko` (NAPI) | `eth0`, link 1000M FD, ping ~6 ms, zero drops/errors |
| NIC interrupt (PLIC source 8) | **works on silicon** (`use_irq=1`) |
| Linux TCP (`c2perf`) | board → PC **5.1 Mb/s**, PC → board **10.1 Mb/s**, CPU 100 % (84 % sys): CPU-bound |

The remaining ~0.2–0.5 % receive drops in `nictest duplex` come from the userspace test loop being
preempted by Linux (ring not recycled for > ~3.6 ms), not from the hardware.

**ATP-02 (≥ 940 Mb/s TCP) is not met:** the NIC carries line rate, but Linux TCP on the 50 MHz core
runs at ~5–10 Mb/s. Measured core speeds and the analysis are in
[`docs/C2_ETH_LINUX_TCP_20261119.md`](docs/C2_ETH_LINUX_TCP_20261119.md).

## Architecture

```
 RTL8211E ──RGMII── Forencich eth_mac_1g_rgmii_fifo ──AXI-Stream── ring engines ── axi_dma ──AXI4──┐
 PHY        125 MHz | async FIFOs | 50 MHz core_clk                                                  │
                                                                                                     ▼
 CPU IFU ── master 0 ┐                                                                   slave 1: DDR3 (MIG)
 CPU LSU ── master 1 ├── PULP axi_xbar (64-bit, core_clk) ──────────────────────────────  slave 9: NIC registers
 CPU sb  ── master 2 │                                                                   (+ ROM, UART, SPI, PLIC, …)
 SoC DMA ── master 3 │
 NIC DMA ── master 4 ┘   (ETH_M5; in plain ETH_NV it shares master 2 through an axi_mux)

 NIC interrupt (level) ── PLIC source 8 ── CPU
```

- **Rings:** up to 256 slots of 2 KB per direction in DDR3. Slot *k* is at `BASE + k × 2048`.
  `TAIL` is written only by the CPU, `HEAD` only by the NIC. Frame lengths live in register tables.
- **Coherence:** C2 has no cache-maintenance instructions, so the 32 MB buffer window at
  `0x8400_0000` is uncached in the PMA (`adrdecs.sv`) and reserved `no-map` in the device tree.
- **Receive cannot back-pressure the wire:** with no free slot the frame is drained and counted
  (`drop_full`); a MAC FIFO overflow is counted separately (`drop_fifo`).
- **5th master (ETH_M5):** the crossbar's slave IDs become 7 bits; each slave port maps them
  losslessly to the existing 6 bits (58 IDs in use), so no slave module, MIG ID adapter or MIG changed.

## Build options

All Ethernet changes are behind defines; builds without them are unchanged.

| Define | Wrap script | Output folder | What it adds |
|---|---|---|---|
| `ETH_NV` | `wrap_nexys200t_m50_512_eth.tcl` | `src/out_nexys200t_m50_512_eth/` | NIC, NIC DMA shares crossbar master 2 via `axi_mux` |
| `ETH_NV` + `ETH_M5` | `wrap_nexys200t_m50_512_eth_m5.tcl` | `src/out_nexys200t_m50_512_eth_m5*/` | NIC DMA as crossbar master 4, NIC buffer-window check |

The bus-occupancy counters (`scripts/nv_patch_eth_perf.py`) and the PLIC source-8 priority fix are
in the RTL on this branch.

```bash
source <Vivado 2019.1>/settings64.sh
vivado -mode batch -source wrap_nexys200t_m50_512_eth_m5.tcl 2>&1 | tee build_eth_m5.log   # ~80 min
```

Program over JTAG (Vivado 2019.1 uses `open_hw`, not `open_hw_manager`; `boot_sd.sh` is AXKU5-only):

```tcl
# program_nv.tcl  —  vivado -mode batch -source program_nv.tcl -tclargs <file.bit>
set bit [lindex $argv 0]
open_hw; connect_hw_server; open_hw_target
set dev [lindex [get_hw_devices xc7a200t*] 0]
current_hw_device $dev; set_property PROGRAM.FILE $bit $dev; program_hw_devices $dev
close_hw
```

## SD card

`sudo bash scripts/card_50m_512m_eth.sh` writes four slots (checked by md5, verified by O_DIRECT
read-back; `tools/write_slot.sh` uses 1 MB transfers, about 40 s for the whole card):

| Slot | File |
|---|---|
| stage1 | `stage1/stage1-50m-sd12m5-115k.bin` (SD at 12.5 MHz, console 115200) |
| OpenSBI | `linux/fw_jump-50m-512m-ttys.bin` (**stock OpenSBI v1.4, rebuilt 2026-11-19**, see below) |
| DTB | `linux/my-soc-50m-512m-ttys.dtb` (ignored at boot: OpenSBI hands Linux its own embedded FDT) |
| kernel | `linux/Image-console-fast-mod.bin` (not in git: `Image-console-fast.bin` + nictest, c2perf, c2eth.ko, …) |

25 MHz SD reads failed on the ETH bitstream, so the 12.5 MHz stage1 is required. Build it with:

```bash
make -C stage1 CROSS=<toolchain>/bin/riscv64-unknown-linux-gnu- \
     SD_NATIVE=1 DMA_SD=1 SD_HS=0 CORE_HZ=50000000 SD_CORE_HZ=100000000 UART_BAUD=115200
```

## OpenSBI: the 1-second timer clamp (fixed)

Every `linux/fw_jump*.bin` committed before 2026-11-19 carries a non-stock OpenSBI (same code in all of
them) that arms the timer **no sooner than 1 s ahead** whatever `sbi_set_timer` asks. Linux then gets
~1 timer interrupt per second instead of HZ=250: ping 1000 ms, TCP ~2 Mb/s, every timeout late. It still
boots, which is why it went unnoticed. Measured with `sw/linux/c2tmr` and `c2sbi` (deadlines of 2 s / 3 s
were exact; 0, 1 ms and past deadlines all waited 1.000 s).

`fw_jump-50m-512m-ttys.bin` is now stock OpenSBI v1.4 with the old image's embedded FDT
(at offset `0x26000`, 2999 bytes):

```bash
git clone --depth 1 -b v1.4 https://github.com/riscv-software-src/opensbi.git && cd opensbi
make PLATFORM=generic CROSS_COMPILE=<toolchain>/bin/riscv64-unknown-linux-gnu- \
     PLATFORM_RISCV_ISA=rv64imac_zicsr_zifencei PLATFORM_RISCV_ABI=lp64 \
     FW_TEXT_START=0x80000000 FW_JUMP_ADDR=0x80200000 FW_JUMP_FDT_ADDR=0x87F00000 \
     FW_FDT_PATH=<fdt.dtb>
```

Check: ~250 `riscv-timer` interrupts per second in `/proc/interrupts`. **The other `fw_jump-*.bin`
(10/100/137/144/145/150 MHz, 50m, 50m-512m, 115k) still have the clamp** and need the same rebuild with
their own FDT. OpenSBI's PMP makes the CLINT M-mode only, so it cannot be read from Linux.

## Linux driver (`sw/linux/c2eth`)

Out-of-tree module, built against plain kernel.org 6.6.123 with the board's config
(`scripts/extract-ikconfig` on the Image, and `select SPARSE_IRQ` removed from `arch/riscv/Kconfig`);
see [`sw/linux/README.md`](sw/linux/README.md). No device-tree node is needed.

```sh
insmod /usr/bin/c2eth.ko use_irq=1          # PLIC source 8; use_irq=0 = 250 us hrtimer polling
ip link set eth0 up; ip addr add 192.168.77.50/24 dev eth0
```

Parameters: `use_irq`, `poll_us`, `wide` (64-bit buffer-window accesses, works), `mac`, `ring_log2`.
Ring drops show in `/proc/net/dev` (`drop_full` as missed, `drop_fifo` as FIFO). Modules must go under
`usr/bin/` in the initramfs: `/root` does not exist (root's home is `/home/root`).

## c2perf (TCP and core-speed meter)

busybox `nc` has no listen mode and iperf3 needs an lp64 libc, so `sw/nictest/c2perf.c` (same libc-free
build as nictest) measures throughput:

| Command | Does |
|---|---|
| `c2perf -c <ip> [port] [secs]` | send, Mb/s per second (PC: `nc -l 5001 > /dev/null`) |
| `c2perf -s [port]` | receive (PC: `dd if=/dev/zero bs=64k count=400 \| nc -N <board> 5001`) |
| `c2perf -m` | cached / DRAM copy, checksum-style read, syscall cost |

## nictest (board-side test tool)

`sw/nictest/` is a static, libc-free tool (`mini.h` supplies syscalls and `printf`) that drives the
NIC through `/dev/mem`. It goes into the kernel's built-in initramfs with `linux/make_image_add.py`:

```bash
CC=<toolchain>/bin/riscv64-unknown-linux-gnu-gcc
$CC -march=rv64imac_zicsr_zifencei -mabi=lp64 -O2 -static -nostdlib -ffreestanding -fno-builtin \
    -fno-tree-loop-distribute-patterns -fno-stack-protector -mno-relax -fno-pie -no-pie \
    -o sw/nictest/nictest sw/nictest/nictest.c
python3 linux/make_image_add.py linux/Image-console-fast.bin linux/Image-console-fast-nic.bin \
    --add usr/bin/nictest=sw/nictest/nictest
```

Then update the kernel md5 in `scripts/card_50m_512m_eth.sh` and write the card.

| Command | Does |
|---|---|
| `nictest id` | NIC ID (`0xC2E70001`), status, counters |
| `nictest phy` | PHY ID, link and speed over MDIO |
| `nictest tx [n]` / `rx [secs]` | send test frames / list received frames |
| `nictest ping <ip> [myip]` | ARP + ICMP echo |
| `nictest duplex [secs] [dst-mac] [check]` | line-rate full-duplex test, Mb/s + drops (+ bus occupancy) per second |
| `nictest bus [secs]` | bus occupancy per second (perf-counter bitstreams) |

The PC side of the duplex test is `sw/nictest/c2_blast.py` (Windows, Npcap send queue):

```powershell
python c2_blast.py --list                                  # find the adapter cabled to the board
python c2_blast.py --dev 0 --nic "Ethernet" --secs 20      # start a few seconds after nictest duplex
```

## Register map (`0x2000_4000`, 32-bit, uncached)

| Offset | Register | Notes |
|---|---|---|
| 0x000 | ID | `0xC2E70001` |
| 0x004 | CTRL | bit0 rx_en, bit1 tx_en, bit2 soft reset (pulse) |
| 0x008 | STATUS | bit0 rx_run, bit1 tx_run, bit2 axi_err_seen, bit3 base rejected (ETH_M5), bits5:4 speed (2 = 1G) |
| 0x010 / 0x014 | IRQ_EN / IRQ_STATUS | bits: rx_done, tx_done, rx_drop, axi_err; status is write-1-to-clear |
| 0x020–0x02C | RX_BASE, RX_LOG2N, RX_HEAD, RX_TAIL | base 2 KB aligned; log2n 1..8 |
| 0x030–0x03C | TX_BASE, TX_LOG2N, TX_HEAD, TX_TAIL | |
| 0x040–0x054 | counters | rx_frames, drop_full, drop_fifo, rx_bad, tx_frames, axi_err |
| 0x060 | MDIO | bit0 mdc, bit1 o, bit2 oe, bit3 i |
| 0x064 | PHY_CTRL | bit0 = PHY reset |
| 0x068 | MAC_CFG | ifg[7:0] (reset 12), bit8 tx_en, bit9 rx_en |
| 0x070–0x090 | perf counters | cycles, NIC R/W beats, NIC waits, DDR3 R/W beats, DDR3 waits |
| 0x800–0xBFC | RX_LEN[256] | `{bad, length[15:0]}`, read-only |
| 0xC00–0xFFC | TX_LEN[256] | length 1..2048 |

## Files

| Path | What |
|---|---|
| `src/soc/eth/c2_eth_nic.sv` | the NIC: ring engines, registers, counters |
| `src/soc/eth/forencich/` | Forencich MAC, DMA and AXI-Stream FIFOs + their Vivado constraint scripts (MIT) |
| `src/soc/eth/eth_nv.xdc` | RGMII / MDIO / PHY reset pins, clocks, CDC exceptions |
| `src/soc/eth/tb/` | Verilator loopback testbench (`run_nic_tb.sh`) |
| `scripts/nv_patch_eth*.py` | the anchored patch scripts that wired the NIC in (kept for reference) |
| `sw/nictest/` | `nictest.c`, `c2perf.c`, `clintpeek.c`, `mini.h`, `c2_blast.py` |
| `sw/linux/c2eth/` | Linux network driver (out-of-tree module) |
| `sw/linux/c2tmr/` | timer diagnostics `c2tmr.ko`, `c2sbi.ko` |
| `docs/C2_ETH_LINUX_TCP_20261119.md` | driver, timer root cause, TCP and core-speed measurements |
| `linux/make_image_add.py` | add files to the kernel's built-in initramfs |
| `tools/write_slot.sh` | write and verify one SD slot |

## Local change to Forencich RTL

Keep this when re-copying his files. In `eth_mac_1g_rgmii_fifo.v`, the RX FIFO instance has
`.s_axis_tkeep(1'b1)` instead of `.s_axis_tkeep(0)`. At 64-bit AXI-Stream the RX width adapter copies
`tkeep` into every lane, so with 0 the DMA counted the last beat as empty and every received frame
lost its last 1–8 bytes. Found by the testbench on its first run.

## Next

- Rebuild the other `fw_jump-*.bin` with stock OpenSBI.
- ATP-02: TCP is CPU-bound on this core (~10 cycles per memory access even on cache hits, ~113k cycles
  per TCP segment). See the plan in the project docs: hardware offloads, core speed, or a hardware
  TCP/UDP path.
- Inline AES-GCM (OpenTitan cores) between the MAC and the DMA for line-rate MACsec / IPsec.