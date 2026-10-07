// auipc_wb.S — reproduce the LOST `addi` WRITEBACK after `auipc`, derived from the
// silicon signature (not from a symptom, not from a comment).
//
// ld.so 0x1660c (elf_machine_load_address), the value that corrupts l_addr:
//     1660c: auipc s11,0xfffea      // s11 = B + 0x60C
//     16610: addi  s11,s11,-1548    // s11 = B            <-- RESULT LOST on silicon
//     16614: sb    a3,-538(s6)      // unrelated store between producer and consumer
//     16618: sd    s11,-1360(s6)    // consumer stores the STALE (pre-addi) s11
// Measured l_addr = B + 0x60C  ==  exactly the auipc intermediate.
//
// DETECTION: compute the SAME address two ways and compare.
//   pc-relative : auipc x27 + addi x27      <-- under test (same pair, same reg as ld.so)
//   pc-relative : auipc x28 + addi x28 at a DIFFERENT PC  <-- independent reference
// A lost addi writeback leaves x27 == auipc-intermediate != x28.
// The real-world tell is the low 12 bits being nonzero, so we record those too.
//
// x18 stage  x19 iterations  x20 mismatches  x21 first bad x27  x22 expected  x23 low12
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        la      x6,  scratch            // store target (plays the role of s6)
        li      x24, 20000              // iterations
        li      x18, 2

loop:
        // ---- the pair under test: identical shape to ld.so 0x1660c ----
1:      auipc   x27, %pcrel_hi(target)
        addi    x27, x27, %pcrel_lo(1b)
        sb      x13, 0(x6)              // unrelated byte store, as at 16614
        sd      x27, 8(x6)              // consumer, as at 16618
        ld      x27, 8(x6)              // read back what was actually stored

        // ---- independent second computation (different PC) ----
2:      auipc   x28, %pcrel_hi(target)
        addi    x28, x28, %pcrel_lo(2b)

        bne     x27, x28, bad
next:
        addi    x19, x19, 1
        blt     x19, x24, loop
        j       done

bad:
        addi    x20, x20, 1
        bnez    x21, skip_capture
        mv      x21, x27                // first bad value
        mv      x22, x28                // expected
        li      x25, 0xFFF
        and     x23, x27, x25           // low 12 bits (0x60C on silicon)
skip_capture:
        j       next

done:
        li      x18, 3
        ecall                           // TB watches ecall_mem -> clean finish + reg dump

        .section .data
        .align  6
scratch:
        .dword  0
        .dword  0
target:
        .dword  0xDEADBEEF
