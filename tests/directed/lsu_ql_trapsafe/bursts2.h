#define ALT_BURST \
    addi x1, x1, 1 ; \
    sd a0, 0(s5) ; \
    addi x1, x1, 1 ; \
    sd a1, 8(s5) ; \
    addi x1, x1, 1 ; \
    sd a2, 16(s5) ; \
    addi x1, x1, 1 ; \
    sd a3, 24(s5) ; \
    addi x1, x1, 1 ; \
    sd a4, 32(s5) ; \
    addi x1, x1, 1 ; \
    sd a5, 40(s5) ; \
    addi x1, x1, 1 ; \
    sd a6, 48(s5) ; \
    addi x1, x1, 1 ; \
    sd a7, 56(s5) ; \
    addi x1, x1, 1 ; \
    sd t0, 64(s5) ; \
    addi x1, x1, 1 ; \
    sd t1, 72(s5) ; \
    addi x1, x1, 1 ; \
    sd t2, 80(s5) ; \
    addi x1, x1, 1 ; \
    sd s8, 88(s5) ; \
    addi x1, x1, 1 ; \
    sd s9, 96(s5) ; \
    addi x1, x1, 1 ; \
    sd s10, 104(s5) ; \
    addi x1, x1, 1 ; \
    sd s11, 112(s5) ; \
    addi x1, x1, 1 ; \
    sd a0, 120(s5) ; \
    addi x1, x1, 1 ; \
    sd a1, 128(s5) ; \
    addi x1, x1, 1 ; \
    sd a2, 136(s5) ; \
    addi x1, x1, 1 ; \
    sd a3, 144(s5) ; \
    addi x1, x1, 1 ; \
    sd a4, 152(s5)
#define LDST_BURST \
    ld x1, 0(s5) ; \
    sd a0, 0(s5) ; \
    ld x1, 8(s5) ; \
    sd a1, 8(s5) ; \
    ld x1, 16(s5) ; \
    sd a2, 16(s5) ; \
    ld x1, 24(s5) ; \
    sd a3, 24(s5) ; \
    ld x1, 32(s5) ; \
    sd a4, 32(s5) ; \
    ld x1, 40(s5) ; \
    sd a5, 40(s5) ; \
    ld x1, 48(s5) ; \
    sd a6, 48(s5) ; \
    ld x1, 56(s5) ; \
    sd a7, 56(s5) ; \
    ld x1, 64(s5) ; \
    sd t0, 64(s5) ; \
    ld x1, 72(s5) ; \
    sd t1, 72(s5) ; \
    ld x1, 80(s5) ; \
    sd t2, 80(s5) ; \
    ld x1, 88(s5) ; \
    sd s8, 88(s5) ; \
    ld x1, 96(s5) ; \
    sd s9, 96(s5) ; \
    ld x1, 104(s5) ; \
    sd s10, 104(s5) ; \
    ld x1, 112(s5) ; \
    sd s11, 112(s5) ; \
    ld x1, 120(s5) ; \
    sd a0, 120(s5) ; \
    ld x1, 128(s5) ; \
    sd a1, 128(s5) ; \
    ld x1, 136(s5) ; \
    sd a2, 136(s5) ; \
    ld x1, 144(s5) ; \
    sd a3, 144(s5) ; \
    ld x1, 152(s5) ; \
    sd a4, 152(s5)
