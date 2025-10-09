#include <stdint.h>
#include "sha2_inline.h"

#define DMEM_BASE 0x80040000
#define WRITE_WORD(offset, val) (*((volatile uint32_t *)(DMEM_BASE + (offset))) = (val))

extern void sha256_transform_rvk32(uint32_t state[8], const uint32_t block[16]);

int main() {
    uint32_t block[16] = {
        0x61626380, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0x00000018
    };

    uint32_t state[8] = {
        0x6A09E667, 0xBB67AE85,
        0x3C6EF372, 0xA54FF53A,
        0x510E527F, 0x9B05688C,
        0x1F83D9AB, 0x5BE0CD19
    };

    uint32_t expected[8] = {
        0xBA7816BF, 0x8F01CFEA,
        0x414140DE, 0x5DAE2223,
        0xB00361A3, 0x96177A9C,
        0xB410FF61, 0xF20015AD
    };

    sha256_transform_rvk32(state, block);

    int pass = 1;
    for (int i = 0; i < 8; i++) {
        WRITE_WORD(0x00 + i * 4, state[i]);
        WRITE_WORD(0x40 + i * 4, expected[i]);
        if (state[i] != expected[i])
            pass = 0;
    }

    WRITE_WORD(0x80, pass);
    return 0;
}