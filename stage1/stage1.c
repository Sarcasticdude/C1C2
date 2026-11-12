// =============================================================================
// stage1.c -- Concordia-2 second-stage bootloader.
//
// Loaded to 0x80100000 by rom_stage0.S (which reads a fixed 32 KB from LBA 64)
// and entered with the SD card ALREADY INITIALISED: stage 0 has completed
// CMD0/CMD8/ACMD41/CMD58 and left SPCR at /2 (5.08 MHz). We only re-assert CS
// and issue fresh commands. The card is not power-cycled between stages.
//
// Job: find the payload via GPT, copy OpenSBI + kernel + DTB into DRAM, hand off.
//
// Unlike stage 0 this is ordinary C -- .rodata, tables and strings all work,
// because it runs from DRAM rather than the instruction-fetch-only boot ROM.
// =============================================================================

#include <stdint.h>

// ---- memory map (see docs/SD_BOOT_PLAN.md) ----------------------------------
#define SPI_BASE    0x20000280u
#define SPCR        (*(volatile uint32_t *)(SPI_BASE + 0x00))
#define SPSR        (*(volatile uint32_t *)(SPI_BASE + 0x04))
#define SPDR        (*(volatile uint32_t *)(SPI_BASE + 0x08))
#define SPSS        (*(volatile uint32_t *)(SPI_BASE + 0x10))

// Hardware burst register (spi2_axi.sv). One 64-bit read clocks EIGHT SPI bytes
// inside the FSM, so the cost is one AXI access per 8 bytes instead of 24.
// MEASURED on silicon: the byte-at-a-time path runs at 580 core cycles/byte
// against 16 cycles of wire time, making the 40.5 MB copy ~40 min -- no better
// than the JTAG load it was meant to replace.
#define SPI_BURST_REG (*(volatile uint64_t *)(uintptr_t)(SPI_BASE + 0x20))

// DMA_SD=1 (make DMA_SD=1; needs a DMA_EN bitstream): the 512 data bytes of each block of the
// three payload copies are moved by the DMA (docs/DMA_INTEGRATION_PLAN.md section 4). The CPU
// keeps the SD protocol: CMD18, the 0xFE token, the CRC bytes and the CRC check, unchanged.
// Only the payload copies use it: each destination is written once and never cached before.
// The GPT / metadata reads stay on the CPU path (they reuse one buffer, and the D$ has no
// invalidate), and so does every retry after a CRC mismatch.
#ifndef DMA_SD
#define DMA_SD 0
#endif

// SD_NATIVE=1 (make SD_NATIVE=1; needs an SDCARD_NATIVE bitstream): the SD card is driven by
// the LiteSDCard controller in native 4-bit mode (sdcard_wrap, 0x20003000) instead of SPI2.
// Same interface to the rest of this file (sd_init / sd_read / spi_reset / cs_release); the
// SPI layer below is compiled out. With DMA_SD=1 the payload blocks are moved by the DMA from
// RX_DATA (fixed source) to DRAM, one GO per block.
#ifndef SD_NATIVE
#define SD_NATIVE 0
#endif
// SD_HS=1 (native only): switch the card to high speed (CMD6) and run the bus at <= 50 MHz;
// falls back to <= 25 MHz if the card does not accept the switch.
#ifndef SD_HS
#define SD_HS 1
#endif
#if DMA_SD
#define DMA_BASE    0x20002000u
#define DMA_REG(o)  (*(volatile uint32_t *)(uintptr_t)(DMA_BASE + (o)))
#define DMA_SRC_LO  DMA_REG(0x10)
#define DMA_SRC_HI  DMA_REG(0x14)
#define DMA_DST_LO  DMA_REG(0x18)
#define DMA_DST_HI  DMA_REG(0x1C)
#define DMA_TOTAL   DMA_REG(0x38)
#define DMA_CHUNK   DMA_REG(0x3C)
#define DMA_WIDTH   DMA_REG(0x40)
#define DMA_CTRL    DMA_REG(0x44)
#define DMA_SCFG    DMA_REG(0x48)
#define DMA_DCFG    DMA_REG(0x4C)
#define DMA_STATUS  DMA_REG(0x50)
#define DMA_ERR     DMA_REG(0x54)
#define DMA_GO      0x80000000u
#define DMA_INIT    0x00000100u
#define DMA_ST_DONE 0x02u
#define DMA_ST_ERR  0x08u
#define DMA_ST_CHUNK 0x20u
#endif

// SPI_BURST 1 uses it. Set to 0 to fall back to the byte loop WITHOUT a new
// bitstream -- the five original registers are untouched by the burst change,
// so this is a 5 second card write. Keep that property.
#define SPI_BURST   1

// 1 = stop before jumping to OpenSBI, leaving the handoff machine state frozen
// for a JTAG dump. Set back to 0 for a normal boot.
#define STAGE1_HALT_BEFORE_JUMP 0

// UART registers are at a 4-byte stride: soc_top.sv wires wb_adr_i(adr[4:2]).
#define UART_BASE   0x20000000u
// BYTE-WIDE, not 32-bit. my-soc-custom.dtb declares this device as
//     serial@20000000 { compatible = "ns16550a"; reg-shift = <2>;
//                       reg-io-width = <1>; status = "disabled"; }
// so the hardware contract is 8-bit accesses, and CVA6's bootrom uses
// write_reg_u8 throughout. soc_top.sv:1757 wires only .wb_dat_i(dat[7:0]), so
// what reaches the UART depends on which byte lane the store lands in.
// Stage 1's earlier 32-bit stores did not take: LCR read back 0x00 after
// writing 0x83, while LSR read 0x60 correctly (reads are deswizzled and
// realigned, writes are not). uart_init() below measures BOTH widths so this
// is settled by the trace rather than by inference.
//
// `status = "disabled"` also explains the long-standing puzzle of how the Linux
// shell worked at all: it does not use this UART. bootargs are
// "earlycon=sbi console=hvc0", so Linux goes through SBI and OpenSBI owns the
// hardware -- which is why direct register writes can be broken while the
// shell is fine.
#define UART_THR    (*(volatile uint8_t *)(UART_BASE + 0x00))    // also DLL when DLAB=1
#define UART_IER    (*(volatile uint8_t *)(UART_BASE + 0x04))    // also DLM when DLAB=1
#define UART_FCR    (*(volatile uint8_t *)(UART_BASE + 0x08))
#define UART_LCR    (*(volatile uint8_t *)(UART_BASE + 0x0Cu))
#define UART_LSR    (*(volatile uint8_t *)(UART_BASE + 0x14u))
#define UART_LCR32  (*(volatile uint32_t *)(UART_BASE + 0x0Cu))  // probe only
#define LSR_THRE    0x20u                  // transmit holding register empty

// Baud divisor. uart_regs.v:622 is
//     assign lsr5 = (tf_count==5'b0 && thre_set_en);
// so THRE needs the FIFO empty AND thre_set_en, which is driven by the baud
// character timer. With the divisor at its reset value that timer never ticks,
// THRE NEVER ASSERTS, and any putc() spins forever. Nothing else initialises
// this UART before us -- OpenSBI would, but it has not run yet. (tb_mig_top.sv
// carries a pre-init hack for the same reason on STATE_RESTORE replays.)
//
// core_clk = 81.25 MHz / 8 = 10.15625 MHz; 16550 divisor = clk / (16 * baud).
// 57600 baud (BOOT_LINUX_RUNBOOK.md) -> 10156250 / 921600 = 11.02 -> 11,
// giving 57706 baud, 0.18% error.
#ifdef CORE_HZ
// Non-production core clock (`make CORE_HZ=<Hz>`; CORE46=1 means 46428571). Same rounding as
// OpenSBI's uart8250 on the FDT clock-frequency: (clk + 8*baud) / (16*baud). 46.43 MHz -> 50,
// 72.22 MHz -> 78 (57870 baud, +0.47%).
#ifndef UART_BAUD
#define UART_BAUD   57600u              // console baud; must match the DTB current-speed
#endif
#define UART_DIV    ((CORE_HZ + 8u * UART_BAUD) / (16u * UART_BAUD))
#else
#define UART_DIV    11u
#endif

#define GPIO_OUT    (*(volatile uint32_t *)0x20000104u)

#define DST_OPENSBI 0x80000000u
#define DST_KERNEL  0x80200000u
#define DST_DTB     0x87F00000u
#define HANDOFF_DTB 0x87F00000u

// Fixed offsets within the boot partition, in 512-byte blocks. This is a
// CONTRACT WITH THE dd RECIPE in SD_BOOT_PLAN.md section 8 -- change both together.
#ifdef SIM_SMALL
// Simulation build. A real 41 MB payload cannot be simulated -- 32 KB already
// costs ~500 s of wall time -- so the sizes shrink while the STRUCTURE (GPT,
// three artifacts at fixed offsets) stays identical. MUST match the SIM dict in
// stage1/mkdisk.py, which builds the image the SD model serves.
#define OFF_OPENSBI   0u
#define CNT_OPENSBI   2u
#define OFF_KERNEL    2u
#define CNT_KERNEL    2u
#define OFF_DTB       4u
#define CNT_DTB       1u
#else
#define OFF_OPENSBI   0u
#define CNT_OPENSBI   1024u               // 512 KB slot
#define OFF_KERNEL    1024u
#define CNT_KERNEL    81920u              // 40 MB slot
#define OFF_DTB       82944u
#define CNT_DTB       64u                 // 32 KB slot
#endif

// Which GPT entry holds the payload. NOT matched by type GUID: sgdisk typecode
// 3000 maps to a GUID this code cannot verify offline, and guessing it would
// fail closed in a way that looks like a card fault. Instead we validate the
// header signature and the entry's bounds, and print every entry so a wrong
// layout is visible rather than silent. CVA6's loader does neither.
#define BOOT_PART_INDEX 0

// =============================================================================
// DRAM TRACE LOG -- the only observation channel that is known to work.
//
// On silicon the UART is dead (its LCR writes do not land, and writing THR with
// DLAB unset permanently wedges THRE) and GPIO sits behind the same Wishbone
// bridge. DRAM writes, by contrast, are PROVEN: the two-store probe read back
// correctly and stage 0 copied 32 KB through them. So stage 1 logs here and JTAG
// reads it, which removes the UART from the critical path for debugging.
//
// PLACEMENT. 0x80400000 was WRONG and cost a board run: the kernel slot is
// CNT_KERNEL=81920 blocks = 40 MB from 0x80200000, i.e. 0x80200000..0x82A00000,
// so the log sat 2 MB inside it and the copy overwrote its own trace. The magic
// read back as kernel payload (0x23cc2703) and looked exactly like stage 1
// never starting. I had checked the kernel's START address and not its SIZE.
//
// 0x87E00000 is in the 85 MB gap between the kernel's end (0x82A00000) and the
// DTB (0x87F00000), 1 MB clear of the DTB. The _Static_asserts below now make
// any overlap a BUILD failure instead of a wasted board run.
//
//   [0] magic 0xC0DE0001   written first, so a blank log is unmistakable
//   [1] step counter       increments at each milestone
//   [2..] TRIPLES: tag, value, timestamp
//
// The timestamp is mcycle >> 8 (25 us granularity at 10.15625 MHz, wrapping
// after ~1.8 h). Added because every throughput figure so far was extrapolated
// and wrong, and the obvious alternative -- polling the trace over JTAG -- is
// self-defeating: each read halts the core, so the measurement perturbs the
// thing being measured. With timestamps, ONE read at the end gives exact
// per-milestone timings with zero interference.
// =============================================================================
#define TRACE_BASE  0x87E00000u
#define TRACE_ENTRIES 250u                 // pairs
#define TRACE_BYTES (8u + TRACE_ENTRIES * 12u)

// Compile-time overlap guard against every destination this loader writes.
#define NO_OVERLAP(nm, base, len) \
    _Static_assert(TRACE_BASE + TRACE_BYTES <= (base) || \
                   TRACE_BASE >= (uint64_t)(base) + (len), \
                   "trace log overlaps " nm)
NO_OVERLAP("OpenSBI",  DST_OPENSBI, (uint64_t)CNT_OPENSBI * 512);
NO_OVERLAP("kernel",   DST_KERNEL,  (uint64_t)CNT_KERNEL  * 512);
NO_OVERLAP("DTB",      DST_DTB,     (uint64_t)CNT_DTB     * 512);
NO_OVERLAP("stage1",   0x80100000u, 32768u);
_Static_assert(TRACE_BASE >= 0x80000000u && TRACE_BASE + TRACE_BYTES <= 0x88000000u,
               "trace log is outside the 128 MB DRAM window");
#define TRACE_MAGIC 0xC0DE0002u   // v2 = triples; 0xC0DE0001 was pairs

static volatile uint32_t *const trace = (volatile uint32_t *)(uintptr_t)TRACE_BASE;

static void trace_flush(void);

static void trace_init(void)
{
    trace[0] = TRACE_MAGIC;
    trace[1] = 0;
    trace_flush();
}

// MEASURED 2026-10-01: without the flush below the trace is INVISIBLE to JTAG.
// Stage 1 reached its "no usable boot partition" halt loop -- so trace_init and
// a dozen trace_log calls had certainly run -- yet 0x80400000 still read as
// uninitialised DRAM. The stores were sitting dirty in the write-back D-cache,
// which only holds 2 lines of trace and so never self-evicts.
//
// Nothing on the debug side can fix this. OpenOCD reports for this target:
//     datacount=4 progbufsize=0
//     We won't be able to execute fence instructions on this target.
//     Memory may not always appear consistent. (progbufsize=0, impebreak=0)
// With no program buffer the DM cannot run a load through the core either, so
// every JTAG read goes straight to DRAM and misses the cache. The flush has to
// come from the code being observed.
//
// fence rw,rw + fence.i is the pair stage 0 uses before jumping, and stage 0's
// 32 KB IS visible over JTAG -- so this exact sequence is proven on this
// silicon. fence.i also invalidates the I-cache, which costs a few refetches
// from DRAM; at ~25 calls for a whole boot that is not worth avoiding.
static void trace_flush(void)
{
    __asm__ volatile("fence rw, rw" ::: "memory");
    __asm__ volatile("fence.i" ::: "memory");
}

static inline uint64_t rd_mcycle(void)
{
    uint64_t c;
    __asm__ volatile("csrr %0, mcycle" : "=r"(c));
    return c;
}

static void trace_log(uint32_t tag, uint32_t val)
{
    uint32_t n = trace[1];
    if (n < TRACE_ENTRIES) {
        trace[2 + n * 3] = tag;
        trace[3 + n * 3] = val;
        trace[4 + n * 3] = (uint32_t)(rd_mcycle() >> 8);
        trace[1] = n + 1;
        trace_flush();                     // or JTAG never sees any of it
    }
}

// tags -- keep in sync with the decoder in tools/read_trace.sh
#define T_START    0x0001u
#define T_LSR0     0x0002u   // LSR as found, BEFORE touching the UART
#define T_LCR_WR   0x0003u   // LCR read back after writing 0x83
#define T_UARTLIVE 0x0004u
#define T_LCR_W32  0x000Cu   // LCR read back after a 32-BIT write (width probe)
#define T_CCS      0x0005u
// Re-init steps (2026-10-01). Modelled on CVA6 corev_apu/fpga/src/bootrom/src/
// sd.c: its gpt_find_boot_partition() calls init_sd() -- a FULL CMD0/CMD8/
// ACMD41 -- before reading LBA1. It never inherits an initialised card.
#define T_SPCR     0x0020u   // SPCR read back after the reset+divider write
#define T_CMD0_N   0x0021u   // CMD0 attempts needed (0 = failed)
#define T_CMD8_R1  0x0022u
#define T_CMD8_V   0x0023u   // R7 voltage/check-pattern bytes
#define T_A41_N    0x0024u   // CMD55+ACMD41 attempts (0 = failed)
#define T_CMD58_R1 0x0025u
#define T_OCR      0x0026u   // full 32-bit OCR
#define T_INIT_RC  0x0027u   // 0 = card re-initialised OK
// CRC-16 forensics (2026-10-01 run 2). The LBA-1 read returned -3 (CRC
// mismatch) while blk[0..3] held "EFI " -- so the data arrived but the check
// failed. crc16_up is verified correct against CVA6 and the CRC-16/XMODEM
// reference vector (0x31c3), and stage 0 reads 32 KB at 4x this clock
// byte-perfect, so neither the algorithm nor raw link quality explains it.
// These narrow it to: corrupt payload mid-block, corrupt CRC bytes, or a
// dropped/duplicated byte shifting the stream after offset 0.
#define T_CRC_GOT  0x0030u   // CRC we computed
#define T_CRC_EXP  0x0031u   // CRC the card sent
#define T_RETRY    0x0032u   // (lba<<4)|attempt that finally succeeded
#define T_REV      0x0033u   // GPT revision, want 00010000
#define T_HDRSZ    0x0034u   // GPT header_size, want 0000005c (92)
#define T_NENT     0x0035u   // GPT nr_partition_entries
#define T_ENTSZ    0x0036u   // GPT size_partition_entry, want 128
#define T_TAILOR   0x0037u   // OR of blk[92..511] -- MUST be 0; nonzero = stream shifted
#define T_FOLD1    0x0038u   // 32-bit fold of read #1 of LBA 1
#define T_FOLD2    0x0039u   // same for read #2; equal => deterministic, not noise
#define T_GPT_FORCE 0x003Au  // 1 = accepted the header on structure despite CRC
#define T_CRC_OFF  0x003Bu   // card sends 0x0000 for the data CRC -- checking disabled
// MMIO cost probe. 730 cycles/access was DERIVED from wall-clock throughput, not
// measured, and every throughput figure derived that way today has been wrong.
// This times identical loops with mcycle so the number is observed, and splits
// uncached read / uncached write / cached DRAM read so the gap is attributable.
// (Tried running this over JTAG instead: `set $pc` does not stick on this debug
// module and hardware breakpoints return "Remote failure reply: 0E", so it has
// to ride in stage 1.)
#define T_T_MMIORD 0x0050u   // cycles for N uncached MMIO reads
#define T_T_MMIOWR 0x0051u   // cycles for N uncached MMIO writes
#define T_T_DRAMRD 0x0052u   // cycles for N cached DRAM reads (control)
#define T_T_N      0x0053u   // N
// Per-block breakdown. MMIO measured at 3 cycles/access, so the host is NOT the
// bottleneck -- yet the kernel copy ran at 2189 cycles/byte against a 25
// cycles/byte floor. These split a block into its three phases so the missing
// 99% is attributed by measurement instead of another guess.
#define T_B_TOKEN  0x0054u   // cycles waiting for the 0xFE data token (card latency)
#define T_B_DATA   0x0055u   // cycles clocking the 512 bytes  (wire + host)
#define T_B_CRC    0x0056u   // cycles computing CRC-16        (pure host)
#define T_B_BLKS   0x0057u   // blocks covered by the three figures above
// Wishbone write probe. Linux hangs between kfence_init() and console_init(),
// i.e. right at local_irq_enable(). The PLIC (0x21000000) is NOT claimed by any
// AXI address rule, so it sits behind the axi2wb bridge -- the same bridge whose
// bridge_wb_data_eff synthesises multi-driven with GND winning. If its writes
// carry zero data the kernel cannot claim/complete an interrupt and hangs
// exactly there. This tests that directly instead of trusting the warning.
// PLIC priority registers are plain read/write and harmless before Linux runs.
#define T_PLIC_W   0x0058u   // PLIC prio[1] read back after writing 0x7
#define T_GPIO_W   0x0059u   // GPIO RGPIO_OUT read back after writing 0x5A
#define T_HS       0x005Au   // native SD: 1 = card switched to high speed (CMD6)
#define T_DATAEVT  0x005Bu   // native SD: DATAEVT of a failed read (error/timeout/crc bits)
// Copy progress, one entry per PROGRESS_BLOCKS. Added because the 41 MB copy is
// a ~20 minute blind wait: with the UART dead and the core only observable by
// halting it, there was no way to tell "still copying" from "wedged", and my
// 145 cycles/byte estimate (measured on stage 0's ASSEMBLY loop) proved far too
// optimistic for this C one. Each entry costs a fence pair per 1 MB -- nothing.
#define T_PROG     0x003Cu   // blocks copied so far, within the current artifact
// UART byte-lane probe (2026-10-01). The interactive Linux shell proves UART1
// works BOTH ways when OpenSBI drives it (pin D4 -> o_uart1_tx, pin C4 ->
// i_uart1_rx, both uart16550_0), so the hardware is fine and stage 1's access
// is what differs. uart_regs.v:484 is `lcr <= wb_dat_i` with wb_dat_i =
// wb_m2s_uart1_dat[7:0], so a write that decodes correctly but delivers 0x00 in
// lane [7:0] leaves LCR = 0x00 -- exactly what we read back.
//
// Registers are at a 4-byte stride, so addr[2] alternates per index and selects
// the 32-bit half that soc_top swizzles:
//   idx 0 THR 0x00  a2=0 | idx 1 IER 0x04  a2=1 | idx 2 FCR 0x08 a2=0
//   idx 3 LCR 0x0C  a2=1 | idx 4 MCR 0x10  a2=0 | idx 5 LSR 0x14 a2=1
//   idx 6 MSR 0x18  a2=0 | idx 7 SCR 0x1C  a2=1
// SCR is a pure scratch register and MCR is harmless below bit 4 (bit 4 is
// loopback -- never set it). Writing both and reading back isolates addr[2].
#define T_UDUMP0   0x0040u   // regs 0..3 packed, one byte each (reg0 in bits[7:0])
#define T_UDUMP1   0x0041u   // regs 4..7
#define T_USCR     0x0042u   // SCR  read back after writing A5  (addr[2]=1)
#define T_UMCR     0x0043u   // MCR  read back after writing 0A  (addr[2]=0)
#define PROGRESS_BLOCKS 2048u              // 1 MB
#define T_GPT_RC   0x0006u   // sd_read return code for LBA1
#define T_GPT_SIG  0x0007u   // first 4 bytes of LBA1 -- should be "EFI "
#define T_ENT_LBA  0x0008u
#define T_PART0_F  0x0009u
#define T_PART0_L  0x000Au
#define T_BASE     0x000Bu
#define T_COPY_RC  0x0010u
#define T_DONE     0x00FFu

// SD_RESET is GPIO[9] and must stay LOW to keep the card powered (Nexys A7
// Reference Manual, section 11). Never set bit 9 in GPIO_OUT.
#define PROGRESS(x)  do { GPIO_OUT = (x); } while (0)

// ---- UART -------------------------------------------------------------------
// Set to 0 once the UART is found dead, so we stop paying the timeout per
// character. MEASURED on silicon 2026-10-01: the THRE poll body contains an
// MMIO load, which costs ~40 cycles through the bus, so a 1<<16 guard burned
// ~260 ms PER DROPPED CHARACTER. Stage 1 prints ~200 characters before it
// starts copying, so the boot spent a minute inside putc_ and looked hung.
// stage 1's UART sits behind the Wishbone bridge, which is still broken (only
// SPI2 was moved to AXI), so a dead UART is the EXPECTED case right now.
// Starts at 0, i.e. ASSUMED DEAD. uart_init() now runs AFTER the SD and GPT
// work (see stage1_main), so every puts_ before that point must be a silent
// no-op rather than an MMIO access. That matters because a Wishbone store that
// never ACKs does not fault -- it HANGS THE CORE at that instruction, which no
// bounded poll loop inside putc_ can guard against. Keeping the UART strictly
// downstream of the SD path means a dead UART can no longer mask an SD result.
static int uart_live = 0;

// 1<<12 is ample for a working UART: one character at 57600 baud is 174 us,
// about 1770 core cycles at 10.16 MHz, and 4096 iterations covers ~160k cycles.
#define UART_GUARD (1 << 12)

#define UART_R(i)   (*(volatile uint8_t *)(uintptr_t)(UART_BASE + (uint32_t)(i) * 4u))

static uint32_t uart_pack(int base)
{
    uint32_t v = 0;
    for (int i = 0; i < 4; i++)
        v |= (uint32_t)(UART_R(base + i) & 0xff) << (i * 8);
    return v;
}

// Reads all eight registers, then writes the two side-effect-free ones and
// reads them back. Expected reset values: idx2 IIR=01, idx3 LCR=03, idx5
// LSR=60, the rest 00. If MCR (addr[2]=0) takes 0x0A while SCR (addr[2]=1)
// stays 00, the fault is the addr[2]=1 write half and nothing else.
#define MMIO_N 2000u

static uint64_t rd_cycle(void) { return rd_mcycle(); }

// Three identical loops, differing only in the target.
static void mmio_cost_probe(void)
{
    volatile uint32_t *mmio = (volatile uint32_t *)(uintptr_t)(SPI_BASE + 0x04); // SPSR, read-only
    volatile uint32_t *mwr  = (volatile uint32_t *)(uintptr_t)(SPI_BASE + 0x0C); // SPER, reset value 0
    static volatile uint32_t dram_scratch;
    uint64_t t0;
    uint32_t junk = 0;

    t0 = rd_cycle();
    for (unsigned i = 0; i < MMIO_N; i++) junk += *mmio;
    trace_log(T_T_MMIORD, (uint32_t)(rd_cycle() - t0));

    t0 = rd_cycle();
    for (unsigned i = 0; i < MMIO_N; i++) *mwr = 0;
    trace_log(T_T_MMIOWR, (uint32_t)(rd_cycle() - t0));

    t0 = rd_cycle();
    for (unsigned i = 0; i < MMIO_N; i++) junk += dram_scratch;
    trace_log(T_T_DRAMRD, (uint32_t)(rd_cycle() - t0));

    trace_log(T_T_N, MMIO_N);
    dram_scratch = junk;                   // keep the loads from being optimised away
}

// Both targets are behind the Wishbone bridge. a5/7 read back => writes land;
// 0 => the bridge delivers zero data, as measured on the UART before it moved
// to AXI.
static void wb_write_probe(void)
{
    volatile uint32_t *plic_prio1 = (volatile uint32_t *)(uintptr_t)0x21000004u;
    volatile uint32_t *gpio_out   = (volatile uint32_t *)(uintptr_t)0x20000104u;

    *plic_prio1 = 0x7u;
    trace_log(T_PLIC_W, *plic_prio1 & 0xffu);

    // GPIO bit 9 is SD_RESET and must stay LOW or the card loses power.
    *gpio_out = 0x5Au;
    trace_log(T_GPIO_W, *gpio_out & 0xffu);
    *gpio_out = 0x00u;
}

static void uart_probe(void)
{
    trace_log(T_UDUMP0, uart_pack(0));
    trace_log(T_UDUMP1, uart_pack(4));

    UART_R(7) = 0xA5;                      // SCR  -- scratch, no side effects
    UART_R(4) = 0x0A;                      // MCR  -- OUT1|OUT2, bit4 loopback left clear
    trace_log(T_USCR, UART_R(7) & 0xff);
    trace_log(T_UMCR, UART_R(4) & 0xff);
    UART_R(4) = 0x00;
}

static void uart_init(void)
{
    // THRE is SET at reset in this UART (uart_regs.v: `if (wb_rst_i) lsr5r <= 1`).
    // Record it BEFORE touching anything -- it tells us whether the UART was alive
    // to begin with, independent of whether our writes land.
    trace_log(T_LSR0, UART_LSR & 0xff);

    // LCR = 0x83 sets DLAB so offsets 0/4 become DLL/DLM. VERIFY IT TOOK:
    // writing THR with DLAB unset transmits instead of setting the divisor, which
    // clears THRE, and with the divisor still zero the character never drains --
    // THRE is then stuck low forever. That is self-inflicted and unrecoverable,
    // and it is exactly what happened on the first silicon run.
    // Width probe. 8-bit first (the DT contract), 32-bit only as a fallback, so
    // one board run says which width this UART actually accepts.
    UART_LCR = 0x83;
    uint32_t lcr = UART_LCR & 0xff;
    trace_log(T_LCR_WR, lcr);              // 83 => byte writes work

    if (lcr != 0x83) {
        UART_LCR32 = 0x83;
        lcr = UART_LCR & 0xff;
        trace_log(T_LCR_W32, lcr);         // 83 => it wanted 32-bit after all
    }
    if (lcr != 0x83) {
        uart_live = 0;                     // DLAB did not take: do NOT touch THR
        trace_log(T_UARTLIVE, 0);
        return;
    }

    UART_THR = UART_DIV & 0xff;            // DLL -- safe now, DLAB confirmed
    UART_IER = (UART_DIV >> 8) & 0xff;     // DLM
    UART_LCR = 0x03;                       // DLAB=0, 8N1
    UART_FCR = 0x07;                       // enable + clear both FIFOs
    UART_IER = 0x00;                       // no interrupts; we poll

    uart_live = 0;
    for (int guard = 0; guard < UART_GUARD; guard++) {
        if (UART_LSR & LSR_THRE) { uart_live = 1; break; }
    }
    trace_log(T_UARTLIVE, (uint32_t)uart_live);
}

// Print the trace log. The UART comes up only after the SD work, so this is how
// a live UART reports it -- and it cannot drift out of sync with what JTAG reads,
// because it IS what JTAG reads.
static void trace_dump(void);

static void putc_(char c)
{
    if (!uart_live)
        return;                            // dead UART: drop instantly, keep booting
    for (int guard = 0; guard < UART_GUARD; guard++) {
        if (UART_LSR & LSR_THRE) {
            UART_THR = (uint32_t)(uint8_t)c;
            return;
        }
    }
    uart_live = 0;                         // first timeout: stop trying altogether
}

static void puts_(const char *s)
{
    while (*s) {
        if (*s == '\n')
            putc_('\r');
        putc_(*s++);
    }
}

static void puthex(uint64_t v, int digits)
{
    for (int i = digits - 1; i >= 0; i--)
        putc_("0123456789abcdef"[(v >> (i * 4)) & 0xf]);
}

static void trace_dump(void)
{
    if (!uart_live)
        return;
    uint32_t n = trace[1];
    puts_("trace ");
    puthex(n, 2);
    puts_(" entries\n");
    for (uint32_t i = 0; i < n && i < 60; i++) {
        puts_("  ");
        puthex(trace[2 + i * 3], 4);
        puts_(" ");
        puthex(trace[3 + i * 3], 8);
        puts_(" @");
        puthex(trace[4 + i * 3], 8);
        puts_("\n");
    }
}

#if !SD_NATIVE
// ---- SPI --------------------------------------------------------------------
// Single-byte exchange. Poll RFEMPTY (SPSR bit 0), never SPIF: SPIF is
// write-1-to-clear and a driver that polls it without clearing sees every byte
// after the first complete instantly. Reading SPDR re-arms RFEMPTY by itself.
static uint8_t xfer(uint8_t b)
{
    SPDR = b;
    while (SPSR & 1u)
        ;
    return (uint8_t)SPDR;
}

// BATCHED exchange -- the whole reason stage 1 is not just stage 0 in C.
//
// One byte at a time leaves the SPI shifter IDLE between bytes while software
// does its poll/branch: measured 145 core cycles/byte in stage 0, about 9x the
// 1.57 us wire time at 5.08 MHz. Queueing the TX FIFO first keeps the shifter
// running back-to-back, so one poll sequence covers N bytes instead of one.
//
// N is capped at 4 by simple_spi's fifo4 (reg [dw:1] mem[0:3]). CVA6 batches 64
// because its Xilinx core has a 256-deep FIFO; we get 4.
//
// SPI_BATCH 0 DISABLES batching (2026-10-01). On silicon, stage 1's FIRST read
// came back wrong -- the GPT signature check failed -- while stage 0's
// single-byte loop had just read 32 KB from the same card correctly moments
// earlier. Batching is the ONLY difference between the two paths, and it passes
// in simulation, so it is a timing-dependent race a zero-delay model cannot
// show. Correctness first: match stage 0's proven loop, then reintroduce
// batching as a MEASURED optimisation rather than an assumed one.
// Cost of leaving it off: ~145 core cycles/byte, about 10 min for the 41 MB
// payload (measured), versus 35-40 min for the JTAG load it replaces.
#define SPI_BATCH      0
#define SPI_FIFO_DEPTH 4

// SPCR values. simple_spi.sv:253-270 reloads clkcnt from a table indexed by
// espr = {sper[1:0], spcr[1:0]}, and one SCK period is 2*(clkcnt+1) core
// clocks. The table's inline comments are the scrambled stock OpenCores labels
// and DISAGREE with their own values -- trust the arithmetic. SPI clock is
// core_clk = 10.15625 MHz. Bit6 = SPE, bits[3:2] = 0 -> mode 0.
//   espr 0b0011 -> clkcnt 0x0f -> /32 = 317 kHz   (SD spec: init must be <=400 kHz)
//   espr 0b0010 -> clkcnt 0x03 -> /8  = 1.27 MHz
//   espr 0b0000 -> clkcnt 0x00 -> /2  = 5.08 MHz  (measured on silicon)
#ifdef CORE_HZ
// Bits [9:8] carry SPER (spi_reset writes it); stage 0 leaves SPER=1. SD init must be <= 400 kHz.
//   init: SPER=1 espr 0110 /128 up to 51.2 MHz (46.43 MHz -> 363 kHz), else espr 0111 /256
//         (72.22 MHz -> 282 kHz)
//   GPT:  SPER=0 espr 0010 /8   (46.43 -> 5.80 MHz, 72.22 -> 9.03 MHz)
//   bulk: SPER=0 espr 0001 /4 while that is <= 20 MHz (46.43 -> 11.6, 72.22 -> 18.1 MHz), else /8.
//         Margin under the 25 MHz SD limit: CRC checking switches itself off on a 0x0000 CRC.
#if CORE_HZ <= 51200000u
#define SPCR_DIV32 0x142u
#elif CORE_HZ <= 102400000u
#define SPCR_DIV32 0x143u
#else
#define SPCR_DIV32 0x240u   // SPER=2 espr 1000 -> clkcnt 0xff -> /512 (152.9 MHz -> 299 kHz)
#endif
#define SPCR_DIV8  0x042u
#if (CORE_HZ / 4u) <= 20000000u
#define SPCR_DIV2  0x041u
#else
#define SPCR_DIV2  0x042u
#endif
#else
#define SPCR_DIV32 0x43u
#define SPCR_DIV8  0x42u
#define SPCR_DIV2  0x40u
#endif

#if SPI_BATCH
static void xfer_n(const uint8_t *tx, uint8_t *rx, unsigned n)
{
    for (unsigned i = 0; i < n; i++)
        SPDR = tx[i];                      // fill TX FIFO; shifting starts immediately
    for (unsigned i = 0; i < n; i++) {
        while (SPSR & 1u)                  // wait for each byte to land in RX
            ;
        rx[i] = (uint8_t)SPDR;
    }
}
#endif  /* SPI_BATCH -- kept for when batching is reintroduced with measurement */

// Read n bytes by clocking 0xFF.
static void read_bytes(uint8_t *dst, unsigned n)
{
#if SPI_BURST
    // Drain any byte left in the RX FIFO first. The burst FSM's first act is to
    // wait for RFEMPTY=1, so a stale byte would make it spin until its watchdog
    // fired and return 0xFF..FF. Software always pops what it pushes, so this is
    // belt-and-braces -- but it is two instructions.
    while ((SPSR & 1u) == 0u)
        (void)SPDR;

    while (n >= 8u) {
        uint64_t v = SPI_BURST_REG;        // 8 SPI bytes, first in bits [7:0]
        for (int i = 0; i < 8; i++)
            dst[i] = (uint8_t)(v >> (i * 8));
        dst += 8;
        n   -= 8u;
    }
#endif
#if SPI_BATCH
    static const uint8_t ff[SPI_FIFO_DEPTH] = { 0xFF, 0xFF, 0xFF, 0xFF };
    while (n >= SPI_FIFO_DEPTH) {
        xfer_n(ff, dst, SPI_FIFO_DEPTH);
        dst += SPI_FIFO_DEPTH;
        n   -= SPI_FIFO_DEPTH;
    }
#endif
    while (n--)
        *dst++ = xfer(0xFF);       // identical to rom_stage0.S's spi_xfer loop
}

// ---- SD ---------------------------------------------------------------------
static void cs_assert(void)   { SPSS = 1; }   // ss_o = ~ss_r, so 1 asserts
static void cs_release(void)  { SPSS = 0; xfer(0xFF); }

static uint8_t sd_cmd(uint8_t idx, uint32_t arg, uint8_t crc)
{
    xfer(0xFF);
    xfer((uint8_t)(0x40u | idx));
    xfer((uint8_t)(arg >> 24));
    xfer((uint8_t)(arg >> 16));
    xfer((uint8_t)(arg >> 8));
    xfer((uint8_t)arg);
    xfer(crc);
    for (int i = 0; i < 64; i++) {         // R1 always has bit7 clear
        uint8_t r = xfer(0xFF);
        if (!(r & 0x80))
            return r;
    }
    return 0xFF;                           // timed out
}

// CRC-16/CCITT, polynomial 0x1021, byte-at-a-time. The card appends two of these
// after every 512-byte data block. Stage 0 discards them (no room for this in the
// boot ROM); stage 1 checks them, so a marginal card or too-fast clock shows up
// here instead of as a mystery kernel crash later.
static uint16_t crc16_up(uint16_t crc, uint8_t d)
{
    crc = (uint16_t)((crc >> 8) | (crc << 8));
    crc ^= d;
    crc ^= (uint16_t)((crc & 0xff) >> 4);
    crc ^= (uint16_t)(crc << 12);
    crc ^= (uint16_t)((crc & 0xff) << 5);
    return crc;
}

// CCS: set by stage 0's CMD58 check. 1 = block addressing (SDHC/SDXC),
// 0 = byte addressing (SDSC). Re-read here rather than trusting a register
// stage 0 may have clobbered.
static int ccs_block_addressing = 1;

// MEASURED on silicon 2026-10-01 (run 3): this card appends 0x0000 instead of a
// CRC-16 to every data block. That is legal -- in SPI mode CRC is OFF BY DEFAULT
// (SD Physical Layer spec, SPI protocol) -- and the data was provably intact:
// blk[92..511] ORed to 0, revision 00010000, header_size 92, nr_entries 128,
// entry_size 128, and two independent reads folded identically (563ce0dd). Six
// retries across two different LBAs all saw 0x0000 against computed 911d/d693.
// It is also exactly why stage 0, which never checks the CRC, has always worked.
//
// NOT fixed with CMD59(CRC_ON_OFF, 1): turning CRC checking on makes the card
// REQUIRE a valid CRC7 on every subsequent command, and this loader sends 0x01
// dummies (as does CVA6's). That would break CMD18 and CMD12 to fix a check we
// only wanted as a diagnostic.
//
// So: the FIRST data block decides. If its CRC field is 0x0000 while ours is
// not, the card is not providing one and we stop checking -- once, loudly, not
// per block, so a card that DOES provide CRCs keeps full protection.
static int sd_crc_provided = 1;   // until a block proves otherwise

// Reset the SPI core and set a divider. simple_spi.sv wires BOTH fifo4s'
// .clr to ~spe (lines 227/238) and resets the shift state machine on ~spe
// (191/200/285/346), so dropping SPE is a real flush: it is this core's
// equivalent of the FIFO clear CVA6's spi_init() does via CONTROL=0x166.
// Without it stage 1 would inherit whatever stage 0 left in the shifter.
static void spi_reset(uint32_t spcr)
{
    SPCR = 0x00;                           // SPE low: clears TX+RX FIFOs, resets FSM
#ifdef CORE_HZ
    *(volatile uint32_t *)(uintptr_t)(SPI_BASE + 0x0C) = (spcr >> 8) & 3u;  // SPER
    SPCR = spcr & 0xffu;
#else
    SPCR = spcr;
#endif
}

// Full card re-initialisation -- the fix for the silicon GPT failure.
//
// Stage 1 used to inherit stage 0's card state. That is the one structural
// difference from CVA6, whose gpt_find_boot_partition() calls init_sd() every
// time. Inheriting is fragile here for a specific reason: stage 0 ends with
// CMD12 followed by exactly ONE idle byte (rom_stage0.S), and a card may hold
// DO low far longer than that after STOP_TRANSMISSION. Stage 1 then asserted CS
// and issued CMD58 into a still-busy card, and every byte after that was
// shifted by one command.
//
// Re-initialising subsumes that: CMD0 retries until R1 == 0x01, which rides out
// any residual busy, and leaves the card at a known command boundary. It is
// also stage-1-only -- fixing stage 0 instead would mean a new bitstream.
//
// MUST run at <=400 kHz: the SD spec's initialisation clock limit. Stage 0 left
// the divider at /2 = 5.08 MHz, so the first thing we do is slow down.
//
// Returns 0 on success, negative at the step that failed.
static int sd_init(void)
{
    spi_reset(SPCR_DIV32);
    trace_log(T_SPCR, SPCR & 0xff);

    // >=74 clocks with CS HIGH: the SD power-up requirement.
    SPSS = 0;                              // CS high
    for (int i = 0; i < 10; i++)
        xfer(0xFF);
    cs_assert();

    // CMD0: GO_IDLE_STATE. Bounded, unlike stage 0's unbounded retry -- stage 0
    // has to ride out the board's post-configuration power cycle, stage 1 does not.
    int n = 0;
    for (n = 1; n <= 1000; n++) {
        if (sd_cmd(0, 0, 0x95) == 0x01)
            break;
    }
    if (n > 1000) {
        trace_log(T_CMD0_N, 0);
        trace_log(T_INIT_RC, (uint32_t)-1);
        return -1;
    }
    trace_log(T_CMD0_N, (uint32_t)n);

    // CMD8: SEND_IF_COND. R7 = R1 + 4 trailing bytes. DRAIN THEM UNCONDITIONALLY.
    // Draining only on success is the bug that was in probe_ccs: a card that
    // answers anything else still sends its trailer, the next command's leading
    // 0xFF eats one byte of it, and the whole stream desynchronises SILENTLY --
    // ccs_block_addressing keeps its default, so addressing stays right while
    // every response is off by four bytes. CVA6's sd_cmd8() drains all five
    // regardless of r1, plus one extra.
    uint8_t r1 = sd_cmd(8, 0x1AA, 0x87);
    uint8_t r7[4];
    read_bytes(r7, 4);
    xfer(0xFF);
    trace_log(T_CMD8_R1, r1);
    trace_log(T_CMD8_V, ((uint32_t)r7[2] << 8) | r7[3]);   // voltage | check pattern
    // Not fatal: stage 0 does not check CMD8 either and boots this card. A v1.x
    // card answers 0x05 (illegal command) and still works through ACMD41.

    // CMD55 + ACMD41(HCS=1) until the card leaves idle.
    for (n = 1; n <= 10000; n++) {
        sd_cmd(55, 0, 0x65);
        if (sd_cmd(41, 0x40000000u, 0x77) == 0x00)
            break;
    }
    if (n > 10000) {
        trace_log(T_A41_N, 0);
        trace_log(T_INIT_RC, (uint32_t)-3);
        return -3;
    }
    trace_log(T_A41_N, (uint32_t)n);

    // CMD58: READ_OCR. Bit 30 (CCS) decides whether CMD18's argument is a block
    // number or a byte address. Trailer drained unconditionally, as above.
    r1 = sd_cmd(58, 0, 0x01);
    uint8_t ocr[4];
    read_bytes(ocr, 4);
    trace_log(T_CMD58_R1, r1);
    trace_log(T_OCR, ((uint32_t)ocr[0] << 24) | ((uint32_t)ocr[1] << 16) |
                     ((uint32_t)ocr[2] << 8)  | ocr[3]);
    if (r1 == 0x00)
        ccs_block_addressing = (ocr[0] & 0x40) ? 1 : 0;
    trace_log(T_CCS, (uint32_t)ccs_block_addressing);

    // Step up to /8 for the GPT probe. NOT straight to /2: if the card reads
    // back wrong at 5.08 MHz on these flying leads, a CRC16 mismatch and a
    // command desync look identical from the outside. The payload copy raises
    // it to /2 only after the GPT has parsed cleanly.
    spi_reset(SPCR_DIV8);
    trace_log(T_SPCR, SPCR & 0xff);

    trace_log(T_INIT_RC, 0);
    return 0;
}

static uint32_t lba_to_arg(uint32_t lba)
{
    return ccs_block_addressing ? lba : (lba << 9);
}

// Read `count` 512-byte blocks starting at `lba` into dst. Returns 0 on success.
static int sd_read(uint8_t *dst, uint32_t lba, uint32_t count, int use_dma)
{
    if (sd_cmd(18, lba_to_arg(lba), 0x01) != 0x00)
        return -1;
#if !DMA_SD
    (void)use_dma;
#else
    if (use_dma) {
        // one job: source = the SPI 8-byte burst register (fixed, wrap), destination
        // increments, 512-byte chunks, one GO per block
        DMA_STATUS = DMA_ST_DONE | 0x04u | DMA_ST_ERR | DMA_ST_CHUNK;   // clear old status
        DMA_SRC_LO = SPI_BASE + 0x20u;  DMA_SRC_HI = 0;
        DMA_DST_LO = (uint32_t)(uintptr_t)dst;  DMA_DST_HI = 0;
        DMA_TOTAL  = count * 512u;
        DMA_CHUNK  = 512u;
        DMA_WIDTH  = 3u;                // 8 bytes
        DMA_SCFG   = 2u;                // no increment, wrap at each chunk
        DMA_DCFG   = 1u;                // increment
    }
#endif

    uint64_t acc_token = 0, acc_data = 0, acc_crc = 0, t_mark;
    uint32_t prof_blks = 0;

    for (uint32_t b = 0; b < count; b++) {
        int guard = 1 << 20;
        t_mark = rd_mcycle();
        while (xfer(0xFF) != 0xFE) {       // wait for the data token
            if (--guard == 0) {
                sd_cmd(12, 0, 0x01);
                return -2;
            }
        }
        acc_token += rd_mcycle() - t_mark;

        t_mark = rd_mcycle();
#if DMA_SD
        if (use_dma) {
            while ((SPSR & 1u) == 0u)          // drain the RX FIFO, as read_bytes does
                (void)SPDR;
            DMA_CTRL = DMA_GO | (b == 0 ? DMA_INIT : 0u);
            uint32_t st = 0;
            int dguard = 1 << 22;
            do {
                st = DMA_STATUS;
            } while (!(st & (DMA_ST_CHUNK | DMA_ST_DONE | DMA_ST_ERR)) && --dguard);
            if (!dguard || (st & DMA_ST_ERR)) {
                puts_("\nDMA error status ");
                puthex(st, 2);
                puts_(" code ");
                puthex(DMA_ERR, 2);
                puts_("\n");
                DMA_STATUS = DMA_ST_ERR;
                sd_cmd(12, 0, 0x01);
                return -4;
            }
            DMA_STATUS = DMA_ST_CHUNK;          // W1C; DONE stays until the next job clears it
        } else
#endif
        read_bytes(dst, 512);
        acc_data += rd_mcycle() - t_mark;

        t_mark = rd_mcycle();
        uint16_t crc = 0;
        if (sd_crc_provided)
            for (int i = 0; i < 512; i++)
                crc = crc16_up(crc, dst[i]);
        acc_crc += rd_mcycle() - t_mark;
        prof_blks++;

        // Report once, after 64 blocks -- enough to characterise, and it costs
        // four trace entries rather than one per block.
        if (prof_blks == 64u) {
            trace_log(T_B_TOKEN, (uint32_t)acc_token);
            trace_log(T_B_DATA,  (uint32_t)acc_data);
            trace_log(T_B_CRC,   (uint32_t)acc_crc);
            trace_log(T_B_BLKS,  prof_blks);
        }

        uint8_t c[2];
        read_bytes(c, 2);
        uint16_t want = (uint16_t)((c[0] << 8) | c[1]);
        if (sd_crc_provided && want == 0x0000u && crc != 0x0000u) {
            sd_crc_provided = 0;
            trace_log(T_CRC_OFF, crc);
        }
        if (sd_crc_provided && crc != want) {
            // Log the PAIR, not just the verdict: equal-but-shifted, random
            // noise and a constant offset all look identical from a bare -3.
            trace_log(T_CRC_GOT, crc);
            trace_log(T_CRC_EXP, want);
            sd_cmd(12, 0, 0x01);
            puts_("\nCRC16 mismatch at lba ");
            puthex(lba + b, 8);
            puts_(" got ");
            puthex(crc, 4);
            puts_(" want ");
            puthex(want, 4);
            puts_("\n");
            return -3;
        }

        dst += 512;
        if ((b % PROGRESS_BLOCKS) == 0)
            trace_log(T_PROG, b);          // 1 MB granularity; JTAG can watch it move
        if ((b & 0x3ff) == 0)              // a dot per 512 KB
            putc_('.');
    }
    sd_cmd(12, 0, 0x01);
    return 0;
}

#else  /* SD_NATIVE */
// ---- SD, native 4-bit (SD_NATIVE) ---------------------------------------------
// LiteSDCard controller behind sdcard_wrap (xbar slave 8). Register map:
// src/soc/sdcard/litesdcard_csr.csv (core, +0x000-0xBFF) and sdcard_wrap.sv (RX block).
// The controller checks every data CRC-16 itself and reports it in DATAEVT, so there is no
// software CRC here; a bad block makes sd_read() fail and sd_read_retry() read it again.
#define SDC_BASE    0x20003000u
#define SDC(o)      (*(volatile uint32_t *)(uintptr_t)(SDC_BASE + (o)))
#define SD_DIVR     SDC(0x804)            // SD clock = core clock / divider
#define SD_INITR    SDC(0x808)            // write 1: 80 initialisation clocks
#define SD_CMDTO    SDC(0x80C)            // command timeout, core cycles
#define SD_SETTINGS SDC(0x818)            // 0 = 1-bit bus, 1 = 4-bit
#define SD_ARG      SDC(0x81C)
#define SD_CMDW     SDC(0x820)            // cmd<<8 | data<<5 | crc<<2 | response
#define SD_SEND     SDC(0x824)
#define SD_RESP_LO  SDC(0x834)            // response bits [31:0]
#define SD_CMDEVT   SDC(0x838)            // [0] done [1] error [2] timeout [3] crc
#define SD_DATAEVT  SDC(0x83C)
#define SD_BLKLEN   SDC(0x840)
#define SD_BLKCNT   SDC(0x844)
#define SD_RX_ADDR  (SDC_BASE + 0xC00u)   // 64-bit; a read takes the next 8 bytes
#define SD_RX_DATA  (*(volatile uint64_t *)(uintptr_t)SD_RX_ADDR)
#define SD_RX_LEVEL SDC(0xC08)            // bytes waiting (read RX_DATA only when >= 8)
#define SD_RX_FLUSH SDC(0xC28)

#define R_NONE   0u
#define R_SHORT  1u
#define R_LONG   2u
#define R_BUSY   3u
#define R_CRC    4u
#define D_READ   (1u << 5)

// SD clock dividers from the core clock (effective divider is even, 2..510).
#if defined(SD_CORE_HZ)
#define SD_HZ SD_CORE_HZ                  // SD dividers only (simulation: real SD clocks, fast UART)
#elif defined(CORE_HZ)
#define SD_HZ CORE_HZ
#else
#define SD_HZ 10156250u
#endif
#define SD_DIV_FOR(f) (((((SD_HZ) + (f) - 1u) / (f)) + 1u) & ~1u)
#define SD_CLAMP(d)   ((d) < 2u ? 2u : (d) > 510u ? 510u : (d))
#if SIM_SMALL && !SIM_REAL_ID
#define SD_DIV_ID 8u    // SIMULATION ONLY: fast identification (a real card needs <= 400 kHz)
#else
#define SD_DIV_ID SD_CLAMP(SD_DIV_FOR(400000u))
#endif
#define SD_DIV_25 SD_CLAMP(SD_DIV_FOR(25000000u))
#define SD_DIV_50 SD_CLAMP(SD_DIV_FOR(50000000u))

// main() traces "SPCR" after spi_reset(SPCR_DIV2): in native mode that is the SD divider.
#undef  SPCR
#define SPCR       SD_DIVR
#define SPCR_DIV2  0u

static int ccs_block_addressing = 1;
static uint32_t sd_rca;
static int sd_hs_on = 0;

static void sd_wait_cycles(uint64_t n)
{
    uint64_t t = rd_mcycle();
    while (rd_mcycle() - t < n)
        ;
}

// Send one command, wait for it. Returns the CMDEVT error bits (0 = OK), 0x100 if the
// controller never reported done.
static uint32_t sd_cmdn(uint32_t idx, uint32_t arg, uint32_t flags)
{
    SD_ARG  = arg;
    SD_CMDW = (idx << 8) | flags;
    SD_SEND = 1;
    for (uint32_t g = 0; g < (1u << 24); g++) {
        uint32_t e = SD_CMDEVT;
        if (e & 1u)
            return e & 0xEu;
    }
    return 0x100u;
}

static void cs_release(void) { }

// Full card (re-)initialisation, as in rom_stage0_native.S but bounded. Returns 0 or the
// negative step that failed.
static int sd_init(void)
{
    SD_DIVR     = SD_DIV_ID;
    SD_SETTINGS = 0;
    // Nexys Video 10 MHz: never less than the boot ROM's 0x40000 cycles (26 ms here,
    // 1.7 ms at 150 MHz); 2 ms alone made every ACMD41 time out on this board.
    SD_CMDTO    = (SD_HZ / 500u) < 0x40000u ? 0x40000u : SD_HZ / 500u;
    SD_RX_FLUSH = 1;
    trace_log(T_SPCR, SD_DIV_ID);

    int n;
    for (n = 1; n <= 100; n++) {           // CMD0 + CMD8 until the card answers
        SD_INITR = 1;
        sd_wait_cycles(160u * SD_DIV_ID);
        (void)sd_cmdn(0, 0, R_NONE);
        if (sd_cmdn(8, 0x1AAu, R_SHORT | R_CRC) == 0)
            break;
    }
    trace_log(T_CMD0_N, (uint32_t)(n > 100 ? 0 : n));
    if (n > 100) {
        trace_log(T_INIT_RC, (uint32_t)-1);
        return -1;
    }
    trace_log(T_CMD8_V, SD_RESP_LO & 0xFFFu);

    uint32_t ocr = 0;
    for (n = 1; n <= 10000; n++) {         // CMD55 + ACMD41(HCS, 2.7-3.6 V) until powered up
        uint32_t e55 = sd_cmdn(55, 0, R_SHORT | R_CRC);
        uint32_t e41 = sd_cmdn(41, 0x40FF8000u, R_SHORT);
        if (n <= 3) trace_log(0x00A1u, (e55 << 16) | e41);   // first attempts: CMDEVT error bits
        ocr = SD_RESP_LO;
        if (ocr & 0x80000000u)
            break;
    }
    trace_log(T_A41_N, (uint32_t)(n > 10000 ? 0 : n));
    trace_log(T_OCR, ocr);
    if (n > 10000) {
        trace_log(T_INIT_RC, (uint32_t)-3);
        return -3;
    }
    ccs_block_addressing = (ocr >> 30) & 1u;
    trace_log(T_CCS, (uint32_t)ccs_block_addressing);

    if (sd_cmdn(2, 0, R_LONG | R_CRC) || sd_cmdn(3, 0, R_SHORT | R_CRC)) {
        trace_log(T_INIT_RC, (uint32_t)-4);
        return -4;
    }
    sd_rca = SD_RESP_LO >> 16;
    SD_DIVR = SD_DIV_25;                   // identification done
    if (sd_cmdn(7, sd_rca << 16, R_BUSY | R_CRC) ||
        sd_cmdn(55, sd_rca << 16, R_SHORT | R_CRC) ||
        sd_cmdn(6, 2u, R_SHORT | R_CRC)) {             // ACMD6: 4-bit bus
        trace_log(T_INIT_RC, (uint32_t)-5);
        return -5;
    }
    SD_SETTINGS = 1;
    if (sd_cmdn(16, 512u, R_SHORT | R_CRC)) {
        trace_log(T_INIT_RC, (uint32_t)-6);
        return -6;
    }
    trace_log(T_INIT_RC, 0);
    return 0;
}

// Take n bytes from the RX FIFO into dst. Returns 0, or -2 if the transfer ended early.
static int sd_rx_copy(uint8_t *dst, uint32_t n)
{
    for (uint32_t i = 0; i < n; i += 8) {
        uint32_t g = 0;
        while (SD_RX_LEVEL < 8u) {
            if ((SD_DATAEVT & 1u) && SD_RX_LEVEL < 8u)
                return -2;                 // done (error) with nothing left to read
            if (++g == (1u << 26))
                return -2;
        }
        uint64_t v = SD_RX_DATA;
        if (((uintptr_t)dst & 7u) == 0) {
            *(uint64_t *)(void *)dst = v;
        } else {
            for (int b = 0; b < 8; b++)
                dst[b] = (uint8_t)(v >> (8 * b));
        }
        dst += 8;
    }
    return 0;
}

// Switch to high speed (CMD6, function group 1 = 1), then <= 50 MHz. The 64-byte switch
// status arrives through the RX FIFO. Falls back to 25 MHz if the card refuses.
// Called as spi_reset(SPCR_DIV2) by main() before the payload copies.
static void spi_reset(uint32_t unused)
{
    (void)unused;
#if SD_HS
    static uint8_t st[64];
    SD_RX_FLUSH = 1;
    SD_BLKLEN = 64;
    SD_BLKCNT = 1;
    int ok = sd_cmdn(6, 0x80FFFFF1u, R_SHORT | R_CRC | D_READ) == 0 && sd_rx_copy(st, 64) == 0;
    while (!(SD_DATAEVT & 1u))
        ;
    ok = ok && !(SD_DATAEVT & 0xEu) && (st[16] & 0x0Fu) == 1u;
    SD_BLKLEN = 512;
    SD_RX_FLUSH = 1;
    if (ok) {
        sd_wait_cycles(64u * SD_DIV_25);   // >= 8 SD clocks before the faster clock
        SD_DIVR = SD_DIV_50;
        sd_hs_on = 1;
    }
    trace_log(T_HS, (uint32_t)sd_hs_on);
#endif
    puts_(sd_hs_on ? "sd: native 4-bit, high speed, divider " : "sd: native 4-bit, default speed, divider ");
    puthex(SD_DIVR, 3);
    puts_("\n");
}

static uint32_t lba_to_arg(uint32_t lba)
{
    return ccs_block_addressing ? lba : (lba << 9);
}

// Read `count` 512-byte blocks starting at `lba` into dst. Returns 0 on success, negative
// on a command error (-1), early end (-2), data error/CRC/timeout (-3), DMA error (-4) or
// a stall (-6).
static int sd_read(uint8_t *dst, uint32_t lba, uint32_t count, int use_dma)
{
    int rc = 0;
    SD_RX_FLUSH = 1;
    SD_BLKLEN = 512;
    SD_BLKCNT = count;
    if (sd_cmdn(18, lba_to_arg(lba), R_SHORT | R_CRC | D_READ) != 0) {
        (void)sd_cmdn(12, 0, R_BUSY | R_CRC);
        return -1;
    }
#if !DMA_SD
    (void)use_dma;
#else
    if (use_dma) {
        // one job: source = RX_DATA (fixed, wrap), destination increments, 512-byte chunks,
        // one GO per block once the whole block is in the FIFO
        DMA_STATUS = DMA_ST_DONE | 0x04u | DMA_ST_ERR | DMA_ST_CHUNK;
        DMA_SRC_LO = SD_RX_ADDR;   DMA_SRC_HI = 0;
        DMA_DST_LO = (uint32_t)(uintptr_t)dst;  DMA_DST_HI = 0;
        DMA_TOTAL  = count * 512u;
        DMA_CHUNK  = 512u;
        DMA_WIDTH  = 3u;                   // 8 bytes
        DMA_SCFG   = 2u;                   // no increment, wrap at each chunk
        DMA_DCFG   = 1u;                   // increment
        for (uint32_t b = 0; b < count && rc == 0; b++) {
            uint32_t g = 0;
            while (SD_RX_LEVEL < 512u) {
                if ((SD_DATAEVT & 1u) && SD_RX_LEVEL < 512u) { rc = -2; break; }
                if (++g == (1u << 26)) { rc = -6; break; }
            }
            if (rc)
                break;
            DMA_CTRL = DMA_GO | (b == 0 ? DMA_INIT : 0u);
            uint32_t st = 0;
            g = 0;
            do {
                st = DMA_STATUS;
            } while (!(st & (DMA_ST_CHUNK | DMA_ST_DONE | DMA_ST_ERR)) && ++g < (1u << 22));
            if (g == (1u << 22) || (st & DMA_ST_ERR)) {
                puts_("\nDMA error status ");
                puthex(st, 2);
                puts_("\n");
                DMA_STATUS = DMA_ST_ERR;
                rc = -4;
                break;
            }
            DMA_STATUS = DMA_ST_CHUNK;
        }
    } else
#endif
    rc = sd_rx_copy(dst, count * 512u);

    uint32_t e = 0, g = 0;
    while (!((e = SD_DATAEVT) & 1u) && ++g < (1u << 26))
        ;
    (void)sd_cmdn(12, 0, R_BUSY | R_CRC);  // STOP_TRANSMISSION
    if (rc == 0 && (e & 0xEu)) {
        trace_log(T_DATAEVT, e);
        rc = -3;
    }
    if (rc)
        SD_RX_FLUSH = 1;
    return rc;
}
#endif /* SD_NATIVE */

// Retry wrapper. A CRC-16 mismatch aborts the whole CMD18 stream, so a retry
// has to reissue the command from the start -- which is also why this sits
// outside sd_read rather than inside its block loop. CVA6 gives up on the first
// mismatch (SD_COPY_ERROR_CMD18_CRC); retrying is strictly better and tells us
// whether the fault is transient.
#define SD_TRIES 3

static int sd_read_retry(uint8_t *dst, uint32_t lba, uint32_t count, int use_dma)
{
    int rc = -1;
    for (int t = 1; t <= SD_TRIES; t++) {
        rc = sd_read(dst, lba, count, use_dma && t == 1);   // retries: CPU path
        if (rc == 0) {
            if (t > 1)
                trace_log(T_RETRY, (lba << 4) | (uint32_t)t);
            return 0;
        }
    }
    trace_log(T_RETRY, (lba << 4) | 0xFu);     // 0xF = exhausted
    return rc;
}

// ---- GPT --------------------------------------------------------------------
// Only the two fields we need, read by byte offset so no packing assumptions.
static uint64_t le64(const uint8_t *p)
{
    uint64_t v = 0;
    for (int i = 7; i >= 0; i--)
        v = (v << 8) | p[i];
    return v;
}

static uint32_t le32(const uint8_t *p)
{
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) |
           ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

static uint8_t blk[512];

// Returns the boot partition's first LBA, or 0 on failure.
static uint8_t blk2[512];

// Order-sensitive fold: a dropped or duplicated byte changes it even when the
// multiset of bytes does not. A plain sum would not.
static uint32_t fold(const uint8_t *p, unsigned n)
{
    uint32_t h = 0x811C9DC5u;
    for (unsigned i = 0; i < n; i++)
        h = (h ^ p[i]) * 0x01000193u;
    return h;
}

static uint32_t gpt_boot_lba(void)
{
    int rc1 = sd_read_retry(blk, 1, 1, 0);
    trace_log(T_GPT_RC, (uint32_t)rc1);
    trace_log(T_GPT_SIG, ((uint32_t)blk[0]) | ((uint32_t)blk[1] << 8) |
                         ((uint32_t)blk[2] << 16) | ((uint32_t)blk[3] << 24));

    // Read LBA 1 a SECOND time. Equal folds mean the read is deterministic --
    // a repeatable protocol fault, not line noise -- which is the single most
    // useful bit here and costs one extra block.
    (void)sd_read_retry(blk2, 1, 1, 0);   // rc ignored on purpose: we want the BYTES
    trace_log(T_FOLD1, fold(blk, 512));
    trace_log(T_FOLD2, fold(blk2, 512));

    // Structural checks, logged whatever the CRC said. The GPT header is only
    // 92 bytes and the rest of LBA 1 is defined to be zero, so a nonzero tail
    // means the byte stream shifted -- which an "EFI " at offset 0 cannot show.
    trace_log(T_REV,   le32(&blk[8]));      // want 00010000
    trace_log(T_HDRSZ, le32(&blk[12]));     // want 0000005c
    trace_log(T_NENT,  le32(&blk[80]));
    trace_log(T_ENTSZ, le32(&blk[84]));
    uint32_t tail = 0;
    for (int i = 92; i < 512; i++)
        tail |= blk[i];
    trace_log(T_TAILOR, tail);              // MUST be 0

    // "EFI PART"
    static const char sig[8] = { 'E','F','I',' ','P','A','R','T' };
    int sig_ok = 1;
    for (int i = 0; i < 8; i++)
        if (blk[i] != (uint8_t)sig[i])
            sig_ok = 0;

    // The header is self-describing, so signature + revision + header_size +
    // a zero tail is a stronger statement about THIS block than the CRC-16 is.
    // If they all hold we proceed and record that we overrode the CRC, rather
    // than halting on a check that the structure contradicts. The payload copy
    // keeps its CRC fatal -- there is no equivalent structural check there.
    int struct_ok = sig_ok && le32(&blk[8]) == 0x00010000u &&
                    le32(&blk[12]) == 92u && tail == 0u;

    if (rc1 != 0) {
        if (!struct_ok) {
            puts_("GPT: cannot read LBA1\n");
            return 0;
        }
        trace_log(T_GPT_FORCE, 1);
    }
    if (!sig_ok) {
        puts_("GPT: bad signature -- is the card partitioned?\n");
        return 0;
    }
    uint64_t ent_lba = le64(&blk[72]);
    trace_log(T_ENT_LBA, (uint32_t)ent_lba);
    uint32_t n_ent   = le32(&blk[80]);
    uint32_t ent_sz  = le32(&blk[84]);
    puts_("GPT ok, entries at lba ");
    puthex(ent_lba, 8);
    puts_(", n=");
    puthex(n_ent, 4);
    puts_("\n");

    if (ent_sz != 128 || n_ent == 0)
        return 0;

    if (sd_read_retry(blk, (uint32_t)ent_lba, 1, 0) != 0)
        return 0;

    uint32_t chosen = 0;
    for (unsigned i = 0; i < 4 && i < n_ent; i++) {
        const uint8_t *e = &blk[i * 128];
        uint64_t first = le64(&e[32]);
        uint64_t last  = le64(&e[40]);
        puts_("  part ");
        putc_((char)('0' + i));
        puts_(": first=");
        puthex(first, 8);
        puts_(" last=");
        puthex(last, 8);
        puts_("\n");
        if (i == BOOT_PART_INDEX) {
            trace_log(T_PART0_F, (uint32_t)first);
            trace_log(T_PART0_L, (uint32_t)last);
            // Sanity: must be non-empty and large enough for the whole payload.
            if (first == 0 || last <= first)
                continue;
            if ((last - first + 1) < (OFF_DTB + CNT_DTB)) {
                puts_("  ** boot partition too small for the payload **\n");
                continue;
            }
            chosen = (uint32_t)first;
        }
    }
    return chosen;
}

// ---- main -------------------------------------------------------------------
void stage1_main(void)
{
    trace_init();
    trace_log(T_START, 0x5747u);           // 'SG' -- stage 1 entered
    PROGRESS(0x0100);                      // GPIO may be dead too; trace is primary

    // SD FIRST, UART SECOND. Deliberate ordering: the UART is behind the broken
    // Wishbone bridge, and a store that never ACKs hangs the core outright
    // rather than returning an error. Doing the SD work first means a dead UART
    // can no longer swallow the SD result -- the trace has it either way.
    int irc = sd_init();
    PROGRESS(0x0200);

    uint32_t base = (irc == 0) ? gpt_boot_lba() : 0;
    trace_log(T_BASE, base);

    // Now it is safe to try the UART: everything worth reporting is already in
    // DRAM, so if this hangs, JTAG still gets the full story.
    mmio_cost_probe();
    wb_write_probe();
    uart_probe();
    uart_init();
    puts_("\n=== Concordia-2 stage 1 ===\n");
    trace_dump();

    if (!base) {
        puts_("stage1: no usable boot partition, halting\n");
        for (;;)
            ;
    }
    PROGRESS(0x0400);

    // The GPT parsed, so the link is good at /8. Go to /2 for the 41 MB payload.
    spi_reset(SPCR_DIV2);
    trace_log(T_SPCR, SPCR & 0xff);

    // static const: a local aggregate initializer makes GCC emit a memcpy call,
    // and there is no libc in a freestanding build. In .rodata it is just read.
    static const struct { const char *name; uint32_t off, cnt; uint32_t dst; } parts[3] = {
        { "OpenSBI", OFF_OPENSBI, CNT_OPENSBI, DST_OPENSBI },
        { "kernel ", OFF_KERNEL,  CNT_KERNEL,  DST_KERNEL  },
        { "dtb    ", OFF_DTB,     CNT_DTB,     DST_DTB     },
    };

    for (int i = 0; i < 3; i++) {
        puts_(parts[i].name);
        puts_(" -> ");
        puthex(parts[i].dst, 8);
        puts_(" ");
#if SIM_SMALL
        uint64_t t_copy = rd_mcycle();
#endif
        int rc = sd_read_retry((uint8_t *)(uintptr_t)parts[i].dst,
                               base + parts[i].off, parts[i].cnt, DMA_SD);
#if SIM_SMALL
        // simulation measurement (CPU loop vs DMA): mcycle for the whole copy
        puts_(" cyc=");
        puthex(rd_mcycle() - t_copy, 8);
#if SD_NATIVE
        // FNV-1a of the copied bytes, checked against the disk image by the sdboot test
        if (rc == 0) {
            puts_(" fnv=");
            puthex(fold((const uint8_t *)(uintptr_t)parts[i].dst, parts[i].cnt * 512u), 8);
        }
#endif
#endif
        trace_log(T_COPY_RC + (uint32_t)i, (uint32_t)rc);
        if (rc != 0) {
            puts_(" FAILED rc=");
            puthex((uint64_t)(int64_t)rc, 2);
            puts_("\nstage1: halting\n");
            for (;;)
                ;
        }
        puts_(" ok\n");
        PROGRESS(0x0800u << i);
    }

    trace_log(T_DONE, 0xA11DECAFu);        // all three artifacts copied
    cs_release();

    // MANDATORY before jumping to code we just wrote. The artifacts were stored
    // through the D-cache; instruction fetch goes through the I-side and does not
    // see those stores on its own. Without this, the jump executes whatever was in
    // memory beforehand -- observed exactly that in simulation: stage 1 landed on
    // the testbench's preloaded program instead of the OpenSBI image, with no
    // fault to indicate anything was wrong.
    //   fence rw,rw  -- make the stores globally visible
    //   fence.i      -- invalidate the I-cache so the fetch re-reads memory
    // The design implements this (FENCEI_DCACHE_DRAIN / FENCEI_ICACHE_INVAL /
    // FENCEI_ICACHE_POSTDRAIN / FENCEI_L1_DRAIN are all in the define set).
    __asm__ volatile("fence rw, rw" ::: "memory");
    __asm__ volatile("fence.i"      ::: "memory");

    puts_("stage1: jumping to OpenSBI\n");
    PROGRESS(0x4000);

#if STAGE1_HALT_BEFORE_JUMP
    // Freeze with the handoff state intact, for register/CSR comparison against
    // the JTAG path. Everything is copied and fenced; only the jump is withheld.
    puts_("stage1: HALT_BEFORE_JUMP -- spinning with handoff state intact\n");
    trace_log(T_DONE, 0x5701u);            // distinguishable from a real handoff
    for (;;)
        ;
#endif

    // Handoff: a0 = hartid (0), a1 = DTB address. Matches what
    // chunked_load_board2.sh sets before resuming, per BOOT_LINUX_RUNBOOK.md.
    //
    // a0/a1 are in the clobber list so the compiler cannot place the inputs
    // there and have them overwritten before the jump.
    __asm__ volatile(
        "mv  a1, %1\n"
        "li  a0, 0\n"
        "jr  %0\n"
        :
        : "r"((uint64_t)DST_OPENSBI), "r"((uint64_t)HANDOFF_DTB)
        : "a0", "a1");
    __builtin_unreachable();
}
