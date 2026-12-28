/* c2boot - second stage of the C1C2 secure boot: what the application core
 * (Concordia-2) will run is loaded and checked by the secure core, while the
 * application core is still in reset.
 *
 * The SD card carries a signed manifest (a cx_boot image of type
 * CXB_TYPE_C2_MANIFEST at block C2MF_LBA) that names every piece: where it is
 * on the card, how long it is, where it goes in DDR and its SHA-256.
 *
 *   1 read the manifest into DDR, verify it there (format, key, security
 *     version >= C2_MIN_SECVER, ML-DSA-44 signature, payload digest)
 *   2 for each piece: the application zone's DMA engine moves the blocks from
 *     the card to the load address; the rest of the last block is zeroed; the
 *     secure core reads the DDR copy back and compares its SHA-256
 *   3 only if every piece matches, the caller sets APP_LOCK | C2_RELEASE
 *
 * The application core's own boot ROM must then be the jump ROM
 * (C1C2_JUMP_ROM: a0 = 0, a1 = C2_DTB_ADDR, jump to C2_ENTRY), so nothing is
 * read from the card a second time. The manifest states the entry and device
 * tree addresses it was made for; they must be those two.
 *
 * Nothing can change DDR between the check and the release: the application
 * core is in reset, its DMA engine is idle, and this core is the only other
 * master. */
#ifndef C2BOOT_H
#define C2BOOT_H
#include <stdint.h>

#define CXB_TYPE_C2_MANIFEST 3
#define C2MF_MAGIC   0x464D3243u         /* "C2MF" */
#define C2MF_MAX     6u
#define C2MF_LBA     384u                /* the FSBL has blocks 128 .. 383 */
#define C2_ENTRY     0x80000000u
#define C2_DTB_ADDR  0x87F00000u

typedef struct {
    uint32_t lba;                        /* first 512-byte block on the card */
    uint32_t len;                        /* bytes */
    uint32_t load_addr;                  /* DDR address, a multiple of 512 */
    uint32_t reserved;                   /* 0 */
    uint8_t  sha256[32];
} c2mf_entry_t;

typedef struct {
    uint32_t magic;                      /* C2MF_MAGIC */
    uint32_t count;                      /* 1 .. C2MF_MAX */
    uint32_t entry;                      /* C2_ENTRY */
    uint32_t dtb;                        /* C2_DTB_ADDR */
    c2mf_entry_t e[C2MF_MAX];            /* `count` of them are in the image */
} c2mf_t;

/* 0 when every piece is in DDR and verified; negative otherwise (the reason
 * is on the console). pk: the pinned ML-DSA-44 boot key. */
int c2_boot(const uint8_t pk[1312], uint32_t min_secver);
#endif
