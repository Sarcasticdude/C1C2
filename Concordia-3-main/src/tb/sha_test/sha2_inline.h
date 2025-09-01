#ifndef SHA2_INLINE_H
#define SHA2_INLINE_H

#include <stdint.h>

static inline uint32_t sha256sig0(uint32_t rs1) {
    uint32_t rd;
    asm volatile("sha256sig0 %0, %1" : "=r"(rd) : "r"(rs1));
    return rd;
}

static inline uint32_t sha256sig1(uint32_t rs1) {
    uint32_t rd;
    asm volatile("sha256sig1 %0, %1" : "=r"(rd) : "r"(rs1));
    return rd;
}

static inline uint32_t sha256sum0(uint32_t rs1) {
    uint32_t rd;
    asm volatile("sha256sum0 %0, %1" : "=r"(rd) : "r"(rs1));
    return rd;
}

static inline uint32_t sha256sum1(uint32_t rs1) {
    uint32_t rd;
    asm volatile("sha256sum1 %0, %1" : "=r"(rd) : "r"(rs1));
    return rd;
}

#endif // SHA2_INLINE_H
