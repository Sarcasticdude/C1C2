#include "sha2_inline.h"

void sha256_transform_rvk32(uint32_t state[8], const uint32_t block[16]) {
    // Very minimal test logic for demonstration
    // Applies sha256sum0/sum1/sig0/sig1 to first few words
    state[0] = sha256sum0(block[0]);
    state[1] = sha256sum1(block[1]);
    state[2] = sha256sig0(block[2]);
    state[3] = sha256sig1(block[3]);
}
