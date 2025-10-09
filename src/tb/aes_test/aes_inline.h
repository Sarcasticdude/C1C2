#ifndef AES_INLINE_H
#define AES_INLINE_H

#include <stdint.h>

static inline uint32_t aes32esmi(uint32_t rs1, uint32_t rs2, int bs) {
    switch (bs) {
        case 0: asm volatile("aes32esmi %0, %1, %2, 0" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 1: asm volatile("aes32esmi %0, %1, %2, 1" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 2: asm volatile("aes32esmi %0, %1, %2, 2" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 3: asm volatile("aes32esmi %0, %1, %2, 3" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
    }
    return rs1;
}

static inline uint32_t aes32esi(uint32_t rs1, uint32_t rs2, int bs) {
    switch (bs) {
        case 0: asm volatile("aes32esi %0, %1, %2, 0" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 1: asm volatile("aes32esi %0, %1, %2, 1" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 2: asm volatile("aes32esi %0, %1, %2, 2" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 3: asm volatile("aes32esi %0, %1, %2, 3" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
    }
    return rs1;
}

static inline uint32_t aes32dsmi(uint32_t rs1, uint32_t rs2, int bs) {
    switch (bs) {
        case 0: asm volatile("aes32dsmi %0, %1, %2, 0" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 1: asm volatile("aes32dsmi %0, %1, %2, 1" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 2: asm volatile("aes32dsmi %0, %1, %2, 2" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 3: asm volatile("aes32dsmi %0, %1, %2, 3" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
    }
    return rs1;
}

static inline uint32_t aes32dsi(uint32_t rs1, uint32_t rs2, int bs) {
    switch (bs) {
        case 0: asm volatile("aes32dsi %0, %1, %2, 0" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 1: asm volatile("aes32dsi %0, %1, %2, 1" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 2: asm volatile("aes32dsi %0, %1, %2, 2" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
        case 3: asm volatile("aes32dsi %0, %1, %2, 3" : "=r"(rs1) : "r"(rs1), "r"(rs2)); break;
    }
    return rs1;
}


static inline uint32_t ror_func(uint32_t value, unsigned int shift) {
    shift &= 31;  // only lower 5 bits are valid (0–31)
    return (value >> shift) | (value << ((32 - shift) & 31));
}


#endif // AES_INLINE_H
