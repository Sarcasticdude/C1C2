/* c1sd.c - see c1sd.h. The command sequences are those of Concordia-2's
 * stage 1 loader (stage1/stage1.c, SD_NATIVE with DMA_SD), which is proven on
 * the Nexys Video; only the place the registers are reached from differs. */
#include "c1sd.h"

#define DEVWIN      0xE0000000u                 /* application zone 0x2000_0000 */
#define C2_SDC      0x20003000u                 /* as the DMA engine addresses it */
#define SDC(o)      (*(volatile uint32_t *)(DEVWIN + 0x3000u + (o)))
#define SD_DIVR     SDC(0x804)
#define SD_INITR    SDC(0x808)
#define SD_CMDTO    SDC(0x80C)
#define SD_SETTINGS SDC(0x818)
#define SD_ARG      SDC(0x81C)
#define SD_CMDW     SDC(0x820)
#define SD_SEND     SDC(0x824)
#define SD_RESP_LO  SDC(0x834)
#define SD_CMDEVT   SDC(0x838)
#define SD_DATAEVT  SDC(0x83C)
#define SD_BLKLEN   SDC(0x840)
#define SD_BLKCNT   SDC(0x844)
#define SD_RX_LEVEL SDC(0xC08)
#define SD_RX_FLUSH SDC(0xC28)

#define DMA(o)      (*(volatile uint32_t *)(DEVWIN + 0x2000u + (o)))
#define DMA_SRC_LO  DMA(0x10)
#define DMA_SRC_HI  DMA(0x14)
#define DMA_DST_LO  DMA(0x18)
#define DMA_DST_HI  DMA(0x1C)
#define DMA_TOTAL   DMA(0x38)
#define DMA_CHUNK   DMA(0x3C)
#define DMA_WIDTH   DMA(0x40)
#define DMA_CTRL    DMA(0x44)
#define DMA_SCFG    DMA(0x48)
#define DMA_DCFG    DMA(0x4C)
#define DMA_STATUS  DMA(0x50)
#define DMA_GO      0x80000000u
#define DMA_INIT    0x00000100u
#define DMA_ST_DONE 0x02u
#define DMA_ST_ERR  0x08u
#define DMA_ST_CHUNK 0x20u

#define R_NONE   0u
#define R_SHORT  1u
#define R_LONG   2u
#define R_BUSY   3u
#define R_CRC    4u
#define D_READ   (1u << 5)

#ifndef CPU_HZ
#define CPU_HZ 50000000u
#endif
#define SD_DIV_FOR(f) ((((CPU_HZ + (f) - 1u) / (f)) + 1u) & ~1u)
#define SD_CLAMP(d)   ((d) < 2u ? 2u : (d) > 510u ? 510u : (d))
#ifdef C1SD_SIM_FAST_ID
#define SD_DIV_ID 8u                             /* SIMULATION ONLY: a real card needs <= 400 kHz */
#else
#define SD_DIV_ID SD_CLAMP(SD_DIV_FOR(400000u))
#endif
/* data clock. 12.5 MHz by default, as the application core's own loader uses on these boards: at
 * 25 MHz the first block read from the real card on the VC707 (level shifters in the SD path)
 * ended early with a data error, 2026-12-28. */
#ifndef C1SD_DATA_HZ
#define C1SD_DATA_HZ 12500000u
#endif
#define SD_DIV_25 SD_CLAMP(SD_DIV_FOR(C1SD_DATA_HZ))

static uint32_t block_addressing = 1, rca;

static inline uint32_t cycles(void) { uint32_t v; __asm__ volatile ("csrr %0, mcycle" : "=r"(v)); return v; }
static void wait_cycles(uint32_t n) { uint32_t t = cycles(); while (cycles() - t < n) { } }

/* one command; the CMDEVT error bits (0 = ok), 0x100 if the controller never finished */
static uint32_t cmd(uint32_t idx, uint32_t arg, uint32_t flags)
{
    SD_ARG  = arg;
    SD_CMDW = (idx << 8) | flags;
    SD_SEND = 1;
    for (uint32_t g = 0; g < (1u << 22); g++) {
        uint32_t e = SD_CMDEVT;
        if (e & 1u) return e & 0xEu;
    }
    return 0x100u;
}

int c1sd_init(void)
{
    SD_DIVR     = SD_DIV_ID;
    SD_SETTINGS = 0;
    SD_CMDTO    = (CPU_HZ / 500u) < 0x40000u ? 0x40000u : CPU_HZ / 500u;
    SD_RX_FLUSH = 1;

    int n;
    for (n = 1; n <= 100; n++) {                 /* CMD0 + CMD8 until the card answers */
        SD_INITR = 1;
        wait_cycles(160u * SD_DIV_ID);
        (void)cmd(0, 0, R_NONE);
        if (cmd(8, 0x1AAu, R_SHORT | R_CRC) == 0) break;
    }
    if (n > 100) return -1;

    uint32_t ocr = 0;
    for (n = 1; n <= 10000; n++) {               /* ACMD41 (HCS, 2.7-3.6 V) until powered up */
        (void)cmd(55, 0, R_SHORT | R_CRC);
        (void)cmd(41, 0x40FF8000u, R_SHORT);
        ocr = SD_RESP_LO;
        if (ocr & 0x80000000u) break;
    }
    if (n > 10000) return -3;
    block_addressing = (ocr >> 30) & 1u;

    if (cmd(2, 0, R_LONG | R_CRC) || cmd(3, 0, R_SHORT | R_CRC)) return -4;
    rca = SD_RESP_LO >> 16;
    SD_DIVR = SD_DIV_25;
    if (cmd(7, rca << 16, R_BUSY | R_CRC) || cmd(55, rca << 16, R_SHORT | R_CRC) ||
        cmd(6, 2u, R_SHORT | R_CRC))             /* ACMD6: 4-bit bus */
        return -5;
    SD_SETTINGS = 1;
    if (cmd(16, 512u, R_SHORT | R_CRC)) return -6;
    return 0;
}

static int read_once(uint32_t ddr_addr, uint32_t lba, uint32_t count)
{
    int rc = 0;
    SD_RX_FLUSH = 1;
    SD_BLKLEN = 512;
    SD_BLKCNT = count;
    if (cmd(18, block_addressing ? lba : lba << 9, R_SHORT | R_CRC | D_READ) != 0) {
        (void)cmd(12, 0, R_BUSY | R_CRC);
        return -1;
    }
    /* one DMA job: source = the receive FIFO (fixed address), destination counts up,
     * one GO per block once the whole block is in the FIFO */
    DMA_STATUS = DMA_ST_DONE | 0x04u | DMA_ST_ERR | DMA_ST_CHUNK;
    DMA_SRC_LO = C2_SDC + 0xC00u;  DMA_SRC_HI = 0;
    DMA_DST_LO = ddr_addr;         DMA_DST_HI = 0;
    DMA_TOTAL  = count * 512u;
    DMA_CHUNK  = 512u;
    DMA_WIDTH  = 3u;
    DMA_SCFG   = 2u;
    DMA_DCFG   = 1u;
    for (uint32_t b = 0; b < count && rc == 0; b++) {
        uint32_t g = 0;
        while (SD_RX_LEVEL < 512u) {
            if ((SD_DATAEVT & 1u) && SD_RX_LEVEL < 512u) { rc = -2; break; }
            if (++g == (1u << 24)) { rc = -6; break; }
        }
        if (rc) break;
        DMA_CTRL = DMA_GO | (b == 0 ? DMA_INIT : 0u);
        uint32_t st;
        g = 0;
        do { st = DMA_STATUS; } while (!(st & (DMA_ST_CHUNK | DMA_ST_DONE | DMA_ST_ERR)) && ++g < (1u << 22));
        if (g == (1u << 22) || (st & DMA_ST_ERR)) { DMA_STATUS = DMA_ST_ERR; rc = -4; break; }
        DMA_STATUS = DMA_ST_CHUNK;
    }
    uint32_t e = 0, g = 0;
    while (!((e = SD_DATAEVT) & 1u) && ++g < (1u << 24)) { }
    (void)cmd(12, 0, R_BUSY | R_CRC);
    if (rc == 0 && (e & 0xEu)) rc = -3;
    if (rc) SD_RX_FLUSH = 1;
    return rc;
}

int c1sd_read(uint32_t ddr_addr, uint32_t lba, uint32_t count)
{
    int rc = 0;
    /* long reads in pieces, so one bad block costs a short retry */
    while (count) {
        uint32_t n = count > 1024u ? 1024u : count;
        for (int attempt = 0; attempt < 3; attempt++) {
            rc = read_once(ddr_addr, lba, n);
            if (rc == 0) break;
        }
        if (rc) return rc;
        ddr_addr += n * 512u; lba += n; count -= n;
    }
    return 0;
}
