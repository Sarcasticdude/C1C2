#define DIV_HOT_BURST \
    divu sp, s7, s6 ; \
    sd a0, 0(s5) ; \
    sd a1, 8(s5) ; \
    sd a2, 16(s5) ; \
    sd a3, 24(s5) ; \
    sd a4, 32(s5) ; \
    sd a5, 40(s5) ; \
    sd a6, 48(s5) ; \
    sd a7, 56(s5) ; \
    sd t0, 64(s5) ; \
    sd t1, 72(s5) ; \
    divu sp, s7, s6 ; \
    sd t2, 80(s5) ; \
    sd s8, 88(s5) ; \
    sd s9, 96(s5) ; \
    sd s10, 104(s5) ; \
    sd s11, 112(s5) ; \
    sd a0, 120(s5) ; \
    sd a1, 128(s5) ; \
    sd a2, 136(s5) ; \
    sd a3, 144(s5) ; \
    sd a4, 152(s5) ; \
    divu sp, s7, s6 ; \
    sd a5, 160(s5) ; \
    sd a6, 168(s5) ; \
    sd a7, 176(s5) ; \
    sd t0, 184(s5) ; \
    sd t1, 192(s5) ; \
    sd t2, 200(s5) ; \
    sd s8, 208(s5) ; \
    sd s9, 216(s5) ; \
    sd s10, 224(s5) ; \
    sd s11, 232(s5) ; \
    divu sp, s7, s6 ; \
    sd a0, 240(s5) ; \
    sd a1, 248(s5) ; \
    sd a2, 256(s5) ; \
    sd a3, 264(s5) ; \
    sd a4, 272(s5) ; \
    sd a5, 280(s5) ; \
    sd a6, 288(s5) ; \
    sd a7, 296(s5) ; \
    sd t0, 304(s5) ; \
    sd t1, 312(s5) ; \
    divu sp, s7, s6 ; \
    sd t2, 320(s5) ; \
    sd s8, 328(s5) ; \
    sd s9, 336(s5) ; \
    sd s10, 344(s5) ; \
    sd s11, 352(s5) ; \
    sd a0, 360(s5) ; \
    sd a1, 368(s5) ; \
    sd a2, 376(s5) ; \
    sd a3, 384(s5) ; \
    sd a4, 392(s5) ; \
    divu sp, s7, s6 ; \
    sd a5, 400(s5) ; \
    sd a6, 408(s5) ; \
    sd a7, 416(s5) ; \
    sd t0, 424(s5) ; \
    sd t1, 432(s5) ; \
    sd t2, 440(s5) ; \
    sd s8, 448(s5) ; \
    sd s9, 456(s5) ; \
    sd s10, 464(s5) ; \
    sd s11, 472(s5)
#define DIV_MISS_BURST \
    divu sp, s7, s6 ; \
    sd a0, 0(s1) ; \
    sd a1, 128(s1) ; \
    sd a2, 256(s1) ; \
    sd a3, 384(s1) ; \
    sd a4, 512(s1) ; \
    sd a5, 640(s1) ; \
    sd a6, 768(s1) ; \
    sd a7, 896(s1) ; \
    divu sp, s7, s6 ; \
    sd t0, 1024(s1) ; \
    sd t1, 1152(s1) ; \
    sd t2, 1280(s1) ; \
    sd s8, 1408(s1) ; \
    sd s9, 1536(s1) ; \
    sd s10, 1664(s1) ; \
    sd s11, 1792(s1) ; \
    sd a0, 1920(s1)
