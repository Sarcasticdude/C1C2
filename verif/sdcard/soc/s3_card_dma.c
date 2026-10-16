// S3 (P16): card -> DRAM through the whole SoC. Needs SDCARD_EN and the simulation card model
// that soc_top attaches to the controller's pads (verif/sdcard/model: every block holds the
// 32-bit words 0..127, most significant byte first).
//   1. The CPU brings the card up to 4-bit mode (liblitesdcard/sdcard.c sequence).
//   2. CMD18 reads 4 blocks. For each block the CPU waits for RX_LEVEL >= 512, then gives the
//      SoC DMA (xbar master 3) a GO: it copies 512 bytes from RX_DATA (fixed address, 8-byte
//      reads) to DRAM. Same job layout as stage 1 (one job, 512-byte chunks, GO per block).
//   3. CMD12, then the CPU checks every DRAM byte, the data_event, and that the FIFO is empty.
//   4. One more block (CMD17) read by the CPU itself: 64 x 64-bit ld of RX_DATA, each
//      after RX_LEVEL shows 8 bytes (the slave treats every master alike).
// Result: a0 = 0x600D600D and s4 (x20) = number of failures at the ecall.
#include <stdint.h>

#define REG(a)      (*(volatile uint32_t *)(uintptr_t)(a))
#define SDC         0x20003000u
#define SD_DIV      REG(SDC + 0x804)
#define SD_INIT     REG(SDC + 0x808)
#define SD_SETTINGS REG(SDC + 0x818)
#define SD_ARG      REG(SDC + 0x81C)
#define SD_CMD      REG(SDC + 0x820)
#define SD_SEND     REG(SDC + 0x824)
#define SD_RESP_LO  REG(SDC + 0x834)
#define SD_CMDEVT   REG(SDC + 0x838)
#define SD_DATAEVT  REG(SDC + 0x83C)
#define SD_BLKLEN   REG(SDC + 0x840)
#define SD_BLKCNT   REG(SDC + 0x844)
#define RX_DATA     (SDC + 0xC00)
#define RX_LEVEL    REG(SDC + 0xC08)
#define RX_STATUS   REG(SDC + 0xC10)

#define DMA         0x20002000u
#define DMA_SRC_LO  REG(DMA + 0x10)
#define DMA_SRC_HI  REG(DMA + 0x14)
#define DMA_DST_LO  REG(DMA + 0x18)
#define DMA_DST_HI  REG(DMA + 0x1C)
#define DMA_TOTAL   REG(DMA + 0x38)
#define DMA_CHUNK   REG(DMA + 0x3C)
#define DMA_WIDTH   REG(DMA + 0x40)
#define DMA_CTRL    REG(DMA + 0x44)
#define DMA_SCFG    REG(DMA + 0x48)
#define DMA_DCFG    REG(DMA + 0x4C)
#define DMA_STATUS  REG(DMA + 0x50)
#define DMA_GO      0x80000000u
#define DMA_INIT    0x00000100u
#define ST_DONE     0x02u
#define ST_ERR      0x08u
#define ST_CHUNK    0x20u

#define R_NONE 0
#define R_SHORT 1
#define R_LONG 2
#define R_BUSY 3
#define CRC 4
#define RD (1 << 5)

#define BLOCKS 4
#define DST    0x80400000u      // fresh DRAM, never touched by the CPU before the copy

static int fails;

static uint32_t cmd(uint32_t arg, uint32_t c, uint32_t rsp) {
    SD_ARG = arg;
    SD_CMD = (c << 8) | rsp;
    SD_SEND = 1;
    uint32_t e, guard = 1u << 20;
    do e = SD_CMDEVT; while (!(e & 1u) && --guard);
    if (!guard || (e & 0xEu)) fails++;
    return e;
}

int main(void) {
    // ---- 1. bring-up ----
    SD_SETTINGS = 0;
    SD_DIV = 8;     // identification: a real card needs <= 400 kHz (divider 256 at 100 MHz);
                    // the simulated card accepts this, which keeps the test short
    SD_INIT = 1;
    for (volatile int i = 0; i < 200; i++) ;
    SD_ARG = 0; SD_CMD = (0 << 8) | R_NONE; SD_SEND = 1;            // CMD0, no response
    while (!(SD_CMDEVT & 1u)) ;
    cmd(0x1AA, 8, R_SHORT | CRC);
    for (int t = 0; t < 100; t++) {
        cmd(0, 55, R_SHORT | CRC);
        cmd(0x40FF8000u, 41, R_SHORT);                              // HCS + voltage window
        if (SD_RESP_LO & 0x80000000u) break;
    }
    if (!(SD_RESP_LO & 0x80000000u)) fails++;
    cmd(0, 2, R_LONG | CRC);
    cmd(0, 3, R_SHORT | CRC);
    uint32_t rca = SD_RESP_LO >> 16;
    SD_DIV = 4;                                                     // 25 MHz from here on
    cmd(rca << 16, 7, R_BUSY | CRC);
    cmd(rca << 16, 55, R_SHORT | CRC);
    cmd(2, 6, R_SHORT | CRC);                                       // ACMD6: 4-bit
    SD_SETTINGS = 1;
    cmd(512, 16, R_SHORT | CRC);

    // ---- 2. CMD18 + one DMA GO per block ----
    DMA_STATUS = ST_DONE | 0x04u | ST_ERR | ST_CHUNK;
    DMA_SRC_LO = RX_DATA;  DMA_SRC_HI = 0;
    DMA_DST_LO = DST;      DMA_DST_HI = 0;
    DMA_TOTAL  = BLOCKS * 512u;
    DMA_CHUNK  = 512u;
    DMA_WIDTH  = 3u;                                                // 8-byte reads
    DMA_SCFG   = 2u;                                                // fixed source, wrap per chunk
    DMA_DCFG   = 1u;                                                // increment
    SD_BLKLEN = 512;
    SD_BLKCNT = BLOCKS;
    cmd(0, 18, R_SHORT | CRC | RD);
    for (uint32_t b = 0; b < BLOCKS; b++) {
        uint32_t guard = 1u << 22;
        while (RX_LEVEL < 512u && --guard) ;                        // a whole block is in the FIFO
        if (!guard) { fails++; break; }
        DMA_CTRL = DMA_GO | (b == 0 ? DMA_INIT : 0u);
        uint32_t st;
        guard = 1u << 22;
        do st = DMA_STATUS; while (!(st & (ST_CHUNK | ST_DONE | ST_ERR)) && --guard);
        if (!guard || (st & ST_ERR)) { fails++; break; }
        DMA_STATUS = ST_CHUNK;
    }
    uint32_t e, guard = 1u << 22;
    do e = SD_DATAEVT; while (!(e & 1u) && --guard);
    if (!guard || (e & 0xEu)) fails++;                              // done, no error/timeout/crc
    cmd(0, 12, R_BUSY | CRC);

    // ---- 3. checks ----
    if (RX_LEVEL != 0) fails++;
    if (RX_STATUS & 1u) fails++;                                    // no underflow
    const volatile uint8_t *p = (const volatile uint8_t *)(uintptr_t)DST;
    for (uint32_t k = 0; k < BLOCKS * 512u; k++) {
        uint8_t exp = ((k & 3u) == 3u) ? (uint8_t)((k & 511u) >> 2) : 0u;
        if (p[k] != exp) fails++;
    }

    // ---- 4. a block read by the CPU (64-bit loads) ----
    SD_BLKCNT = 1;
    cmd(0, 17, R_SHORT | CRC | RD);
    for (uint32_t w = 0; w < 64; w++) {
        uint32_t g = 1u << 22;
        while (RX_LEVEL < 8u && --g) ;
        if (!g) { fails++; break; }
        uint64_t v = *(volatile uint64_t *)(uintptr_t)RX_DATA;
        for (uint32_t b = 0; b < 8; b++) {
            uint32_t k = w * 8 + b;
            uint8_t exp = ((k & 3u) == 3u) ? (uint8_t)((k & 511u) >> 2) : 0u;
            if ((uint8_t)(v >> (8 * b)) != exp) fails++;
        }
    }
    guard = 1u << 22;
    do e = SD_DATAEVT; while (!(e & 1u) && --guard);
    if (!guard || (e & 0xEu)) fails++;
    if (RX_LEVEL != 0 || (RX_STATUS & 1u)) fails++;

    register long a0 asm("a0") = fails ? 0xBAD : 0x600D600D;
    register long s4 asm("s4") = fails;
    asm volatile("ecall" :: "r"(a0), "r"(s4));
    for (;;) ;
}
