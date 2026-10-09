# L10: store->load and store->AMO-read forwarding (LSUDQ_FWD). Also a plain correctness test on
# any LSU. M-mode, satp=Bare. a0 = PASS_MAGIC, s4 (x20) = mismatches, s2 (x18) = traps (1).
#include "common.h"
.macro CHECK reg, val
    li   t5, \val
    beq  \reg, t5, 1f
    addi s4, s4, 1
1:
.endm
# SLOW: an older long-latency divide keeps the next store from being the ROB head, so it is
# still queued when the following load/AMO arrives -> forwarding is actually exercised.
.macro SLOW
    li   s6, 1000003
    li   s3, 7
    divu s7, s6, s3
.endm
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s2, 0
    li   s4, 0
    li   s5, BUF
    # 1. dword store -> loads of every width/offset (full cover -> forward)
    li   t0, 0x8877665544332211
    SLOW
    sd   t0, 0(s5)
    ld   a0, 0(s5)
    lb   a1, 7(s5)
    lbu  a2, 6(s5)
    lh   a3, 4(s5)
    lhu  a4, 2(s5)
    lw   a5, 4(s5)
    lwu  a6, 0(s5)
    CHECK a0, 0x8877665544332211
    CHECK a1, 0xFFFFFFFFFFFFFF88
    CHECK a2, 0x77
    CHECK a3, 0x6655
    CHECK a4, 0x4433
    CHECK a5, 0xFFFFFFFF88776655
    CHECK a6, 0x44332211
    # 2. two stores, the youngest wins
    li   t0, 0x1111
    li   t1, 0x2222
    SLOW
    sd   t0, 8(s5)
    sd   t1, 8(s5)
    ld   a0, 8(s5)
    CHECK a0, 0x2222
    # 3. partial cover: older sd, younger sw on the upper half, then ld -> must wait and merge
    li   t0, 0x0102030405060708
    li   t1, 0x0A0B0C0D
    SLOW
    sd   t0, 16(s5)
    sw   t1, 20(s5)
    ld   a0, 16(s5)
    CHECK a0, 0x0A0B0C0D05060708
    # 4. byte -> byte, half inside a dword store, ALU data straight into the store
    li   t0, 0x5A
    SLOW
    sb   t0, 24(s5)
    lbu  a0, 24(s5)
    CHECK a0, 0x5A
    li   t0, 100
    addi t0, t0, 23
    sd   t0, 32(s5)
    lhu  a1, 32(s5)
    CHECK a1, 123
    # 5. forwarding right before an exception (misaligned ld): handler sees the store done
    li   t0, 0xFEED
    SLOW
    sd   t0, 40(s5)
    ld   a0, 40(s5)
exc:ld   a1, 1(s5)
    CHECK a0, 0xFEED
    CHECK s2, 1
    # 6. AMO read forwarded from a queued store; write ordered after it
    li   t0, 5
    SLOW
    sd   t0, 48(s5)
    addi t1, s5, 48
    li   t2, 3
    amoadd.d a0, t2, (t1)
    ld   a1, 48(s5)
    CHECK a0, 5
    CHECK a1, 8
    # 7. word AMO, sign extension of the forwarded old value
    li   t0, 0x80000007
    SLOW
    sw   t0, 56(s5)
    addi t1, s5, 56
    li   t2, 9
    amoswap.w a0, t2, (t1)
    lwu  a1, 56(s5)
    CHECK a0, 0xFFFFFFFF80000007
    CHECK a1, 9
    # 8. LR forwards, SC succeeds and writes
    li   t0, 0x10
    SLOW
    sd   t0, 64(s5)
    addi t1, s5, 64
    lr.d a0, (t1)
    li   t2, 0x20
    sc.d a1, t2, (t1)
    ld   a2, 64(s5)
    CHECK a0, 0x10
    CHECK a1, 0
    CHECK a2, 0x20
    # 9. partial-overlap AMO: an older byte store covers only part of the dword
    li   t0, 0x100
    SLOW
    sd   t0, 72(s5)
    li   t0, 0x7F
    sb   t0, 72(s5)
    addi t1, s5, 72
    li   t2, 1
    amoadd.d a0, t2, (t1)
    ld   a1, 72(s5)
    CHECK a0, 0x17F
    CHECK a1, 0x180
    # 10. AMO to other memory while an older store is still queued; both land
    li   t0, 0x33
    SLOW
    sd   t0, 80(s5)
    li   t0, 0x40
    sd   t0, 88(s5)
    addi t1, s5, 88
    li   t2, 0x4
    amoor.d a0, t2, (t1)
    li   t0, 0x99
    sd   t0, 96(s5)                    # store queued, then an AMO to a different word
    addi t1, s5, 104
    sd   zero, 0(t1)
    li   t2, 7
    amoadd.d a3, t2, (t1)
    ld   a1, 88(s5)
    ld   a2, 96(s5)
    ld   a4, 104(s5)
    CHECK a0, 0x40
    CHECK a1, 0x44
    CHECK a2, 0x99
    CHECK a3, 0
    CHECK a4, 7
    PASS_EXIT

    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 4
    beq  t3, t4, 1f
    li   a0, 0xBAD7
    ecall
1:  addi s2, s2, 1
    ld   t3, 40(s5)
    li   t4, 0xFEED
    beq  t3, t4, 2f
    addi s4, s4, 1
2:  csrr t3, mepc
    la   t4, exc
    beq  t3, t4, 3f
    addi s4, s4, 1
3:  addi t3, t3, 4
    csrw mepc, t3
    mret
