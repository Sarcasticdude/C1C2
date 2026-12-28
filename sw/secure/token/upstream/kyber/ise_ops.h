/* ise_ops.h - ChipXPRT Kyber NTT custom instructions (custom-0 opcode).
 *
 * The SoC implements three R-type custom instructions (opcode 0x0B, funct3=0):
 *   fqmul_k     funct7=0x0F  rd = montgomery_reduce((int16)rs1 * (int16)rs2)
 *   barret_red  funct7=0x07  rd = barrett_reduce((int16)rs1)          (rs2 unused)
 *   butterfly_k funct7=0x00  rd = ((rs1 - rs2) << 16) | ((rs1 + rs2) & 0xFFFF)
 *
 * Encodings were read back from the demo firmware actually running on the
 * boards (CX--Crypto-Project FPGA1/f1_6mb.elf), so we can emit them with the
 * standard assembler's ".insn" directive -> any stock riscv gcc builds the
 * firmware; the team's patched binutils is no longer required.
 *
 * Build with -DKYBER_NO_ISE to get the bit-equivalent reference C versions
 * (used for QEMU / host testing where the custom opcodes do not exist).
 */
#ifndef ISE_OPS_H
#define ISE_OPS_H
#include <stdint.h>

#ifndef KYBER_NO_ISE
static inline uint32_t fqmul(uint32_t rs1, uint32_t rs2) {
    uint32_t rd;
    __asm__ volatile (".insn r 0x0B, 0, 0x0F, %0, %1, %2" : "=r"(rd) : "r"(rs1), "r"(rs2));
    return rd;
}
static inline int16_t acc_barrett_reduce(int32_t a) {
    int32_t rd;
    __asm__ volatile (".insn r 0x0B, 0, 0x07, %0, %1, %2" : "=r"(rd) : "r"(a), "r"(0));
    return (int16_t)rd;
}
static inline int32_t butterfly_k(int32_t rs1, int32_t rs2) {
    int32_t rd;
    __asm__ volatile (".insn r 0x0B, 0, 0x00, %0, %1, %2" : "=r"(rd) : "r"(rs1), "r"(rs2));
    return rd;
}
#else
/* Reference-C equivalents (Kyber ref montgomery_reduce / barrett_reduce). */
static inline uint32_t fqmul(uint32_t rs1, uint32_t rs2) {
    int32_t p = (int32_t)(int16_t)rs1 * (int16_t)rs2;
    int16_t t = (int16_t)((int16_t)p * (int16_t)-3327);          /* QINV */
    return (uint32_t)(int32_t)(int16_t)((p - (int32_t)t * 3329) >> 16);
}
static inline int16_t acc_barrett_reduce(int32_t a) {
    int16_t x = (int16_t)a;
    int16_t t = (int16_t)(((int32_t)20159 * x + (1 << 25)) >> 26);
    return (int16_t)(x - t * 3329);
}
static inline int32_t butterfly_k(int32_t rs1, int32_t rs2) {
    return (int32_t)(((uint32_t)(uint16_t)(rs1 - rs2) << 16) | (uint16_t)(rs1 + rs2));
}
#endif
#endif
