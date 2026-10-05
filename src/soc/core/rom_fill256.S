# 256-word worst-case boot ROM fill. Every word is a distinct pattern so Vivado
# cannot constant-fold the storage -- this measures the LUT cost of a FULL ROM,
# which an almost-empty ROM badly understates. x18..x23 are marker registers.
    .option norvc
    .globl _start
_start:
    addi  x18, x0, 0x111        # marker 1: fetched from ROM
    addi  x19, x0, 0x222        # marker 2: sequential fetch
    lui   x20, 0x20000
    addi  x20, x20, 0x104       # RGPIO_OUT
    lui   x21, 0x8              # 1<<15 -> LED15 on silicon
    sw    x21, 0(x20)           # store from ROM-fetched code
    addi  x22, x0, 0x333        # marker 3: survived the store
    addi x1, x4, -1024
    xori x2, x11, -987
    lui  x3, 979810
    slli x4, x31, 3
    ori  x5, x7, -876
    auipc x6, 352373
    srli x7, x27, 6
    andi x8, x3, -765
    addi x9, x10, -728
    xori x10, x17, -691
    lui  x11, 704746
    slli x12, x6, 11
    ori  x13, x13, -580
    auipc x14, 77309
    srli x15, x2, 14
    andi x16, x9, -469
    addi x17, x16, -432
    xori x24, x29, -395
    lui  x25, 429682
    slli x26, x12, 19
    ori  x27, x25, -284
    auipc x28, 850821
    srli x29, x8, 22
    andi x30, x15, -173
    addi x31, x28, -136
    xori x1, x4, -99
    lui  x2, 154618
    slli x3, x24, 27
    ori  x4, x31, 12
    auipc x5, 575757
    srli x6, x14, 30
    andi x7, x27, 123
    addi x8, x3, 160
    xori x9, x10, 197
    lui  x10, 928130
    slli x11, x30, 35
    ori  x12, x6, 308
    auipc x13, 300693
    srli x14, x26, 38
    andi x15, x2, 419
    addi x16, x9, 456
    xori x17, x16, 493
    lui  x24, 653066
    slli x25, x5, 43
    ori  x26, x12, 604
    auipc x27, 25629
    srli x28, x1, 46
    andi x29, x8, 715
    addi x30, x15, 752
    xori x31, x28, 789
    lui  x1, 378002
    slli x2, x11, 51
    ori  x3, x24, 900
    auipc x4, 799141
    srli x5, x7, 54
    andi x6, x14, 1011
    addi x7, x27, -1000
    xori x8, x3, -963
    lui  x9, 102938
    slli x10, x17, 59
    ori  x11, x30, -852
    auipc x12, 524077
    srli x13, x13, 62
    andi x14, x26, -741
    addi x15, x2, -704
    xori x16, x9, -667
    lui  x17, 876450
    slli x24, x29, 3
    ori  x25, x5, -556
    auipc x26, 249013
    srli x27, x25, 6
    andi x28, x1, -445
    addi x29, x8, -408
    xori x30, x15, -371
    lui  x31, 601386
    slli x1, x4, 11
    ori  x2, x11, -260
    auipc x3, 1022525
    srli x4, x31, 14
    andi x5, x7, -149
    addi x6, x14, -112
    xori x7, x27, -75
    lui  x8, 326322
    slli x9, x10, 19
    ori  x10, x17, 36
    auipc x11, 747461
    srli x12, x6, 22
    andi x13, x13, 147
    addi x14, x26, 184
    xori x15, x2, 221
    lui  x16, 51258
    slli x17, x16, 27
    ori  x24, x29, 332
    auipc x25, 472397
    srli x26, x12, 30
    andi x27, x25, 443
    addi x28, x1, 480
    xori x29, x8, 517
    lui  x30, 824770
    slli x31, x28, 35
    ori  x1, x4, 628
    auipc x2, 197333
    srli x3, x24, 38
    andi x4, x31, 739
    addi x5, x7, 776
    xori x6, x14, 813
    lui  x7, 549706
    slli x8, x3, 43
    ori  x9, x10, 924
    auipc x10, 970845
    srli x11, x30, 46
    andi x12, x6, -1013
    addi x13, x13, -976
    xori x14, x26, -939
    lui  x15, 274642
    slli x16, x9, 51
    ori  x17, x16, -828
    auipc x24, 695781
    srli x25, x5, 54
    andi x26, x12, -717
    addi x27, x25, -680
    xori x28, x1, -643
    lui  x29, 1048154
    slli x30, x15, 59
    ori  x31, x28, -532
    auipc x1, 420717
    srli x2, x11, 62
    andi x3, x24, -421
    addi x4, x31, -384
    xori x5, x7, -347
    lui  x6, 773090
    slli x7, x27, 3
    ori  x8, x3, -236
    auipc x9, 145653
    srli x10, x17, 6
    andi x11, x30, -125
    addi x12, x6, -88
    xori x13, x13, -51
    lui  x14, 498026
    slli x15, x2, 11
    ori  x16, x9, 60
    auipc x17, 919165
    srli x24, x29, 14
    andi x25, x5, 171
    addi x26, x12, 208
    xori x27, x25, 245
    lui  x28, 222962
    slli x29, x8, 19
    ori  x30, x15, 356
    auipc x31, 644101
    srli x1, x4, 22
    andi x2, x11, 467
    addi x3, x24, 504
    xori x4, x31, 541
    lui  x5, 996474
    slli x6, x14, 27
    ori  x7, x27, 652
    auipc x8, 369037
    srli x9, x10, 30
    andi x10, x17, 763
    addi x11, x30, 800
    xori x12, x6, 837
    lui  x13, 721410
    slli x14, x26, 35
    ori  x15, x2, 948
    auipc x16, 93973
    srli x17, x16, 38
    andi x24, x29, -989
    addi x25, x5, -952
    xori x26, x12, -915
    lui  x27, 446346
    slli x28, x1, 43
    ori  x29, x8, -804
    auipc x30, 867485
    srli x31, x28, 46
    andi x1, x4, -693
    addi x2, x11, -656
    xori x3, x24, -619
    lui  x4, 171282
    slli x5, x7, 51
    ori  x6, x14, -508
    auipc x7, 592421
    srli x8, x3, 54
    andi x9, x10, -397
    addi x10, x17, -360
    xori x11, x30, -323
    lui  x12, 944794
    slli x13, x13, 59
    ori  x14, x26, -212
    auipc x15, 317357
    srli x16, x9, 62
    andi x17, x16, -101
    addi x24, x29, -64
    xori x25, x5, -27
    lui  x26, 669730
    slli x27, x25, 3
    ori  x28, x1, 84
    auipc x29, 42293
    srli x30, x15, 6
    andi x31, x28, 195
    addi x1, x4, 232
    xori x2, x11, 269
    lui  x3, 394666
    slli x4, x31, 11
    ori  x5, x7, 380
    auipc x6, 815805
    srli x7, x27, 14
    andi x8, x3, 491
    addi x9, x10, 528
    xori x10, x17, 565
    lui  x11, 119602
    slli x12, x6, 19
    ori  x13, x13, 676
    auipc x14, 540741
    srli x15, x2, 22
    andi x16, x9, 787
    addi x17, x16, 824
    xori x24, x29, 861
    lui  x25, 893114
    slli x26, x12, 27
    ori  x27, x25, 972
    auipc x28, 265677
    srli x29, x8, 30
    andi x30, x15, -965
    addi x31, x28, -928
    xori x1, x4, -891
    lui  x2, 618050
    slli x3, x24, 35
    ori  x4, x31, -780
    auipc x5, 1039189
    srli x6, x14, 38
    andi x7, x27, -669
    addi x8, x3, -632
    xori x9, x10, -595
    lui  x10, 342986
    slli x11, x30, 43
    ori  x12, x6, -484
    auipc x13, 764125
    srli x14, x26, 46
    andi x15, x2, -373
    addi x16, x9, -336
    xori x17, x16, -299
    lui  x24, 67922
    slli x25, x5, 51
    ori  x26, x12, -188
    auipc x27, 489061
    srli x28, x1, 54
    addi  x23, x0, 0x7AB        # marker 4: ALL 256 words fetched and retired
    ecall
