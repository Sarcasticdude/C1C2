.globl uartInit
.globl uartGetByte
.globl uartSendByte

.data

#define GPIO_BASE 0x20000100
#define DMEM_BASE 0  
#define UART_BASE 0x20000000

ciphertext_and_keys:
# .word 0x544f4e20, 0x776e6954, 0x6f656e77, 0x2020656f
.word 0x2957401A, 0xC3142202, 0x502099D7, 0x5FF6B33A   # Ciphertext block
.word 0x54732067, 0x68204B20, 0x616D7546, 0x74796E75
.word 0x4EAACE5A, 0xFB770953, 0xF1855409, 0x99C2799E
.word 0xB51FD18B, 0xF88F86D5, 0x31B4E0E9, 0x05C7BE20
.word 0x09CE7050, 0x3D896980, 0x3EB137E2, 0x524D9C17
.word 0xCD037323, 0xA02940C0, 0xE6576082, 0xF3BE2235
.word 0x383B486B, 0x496020E0, 0x194E2EAC, 0xF8466451
.word 0x9AA1E982, 0x187858B8, 0xB1FFD17D, 0xF6B0D485
.word 0x51F0199B, 0x5A227AC2, 0x8877A6DB, 0x229246C3
.word 0x26D6CF54, 0x6E4C36F4, 0x7403A57E, 0x2DBFF93A
.word 0xD204CB9F, 0x2E6254A0, 0x4447E29C, 0xCA758CB6
.word 0xF84AFE26, 0xDE24A46F, 0xFDA4C031, 0x286DCC3B
.word 0x90B2B4D8, 0xBFFA80CB, 0xE25964F1, 0xBF45A1F7
.word 0x2122066C, 0xEF457A4B, 0x51BB3D95, 0x8EFAE456
.word 0x1603246A, 0xEDAA3F31, 0x96EA86A8, 0xCC741EB2
.word 0x8715274E, 0xC247950E, 0x3D7C6C2E, 0xBDB86AAC
.word 0x33923269, 0x3B85D29B, 0x29411042, 0xB105D2C6
.word 0xC9A1A05B, 0x02BE5749, 0x12685152, 0xA1B4D714
.word 0xE76801FB, 0x0DBCE91E, 0x607A3903, 0xD21563C3
.word 0x078F69FA, 0x20B155F7, 0x081A433A, 0x56C776A0
.word 0xF188E693, 0xFC91E4A2, 0x32125979, 0xE291B1D6
.word 0x54732067, 0x68204B20, 0x616D7546, 0x74796E75

.text

main:
    # Copy ciphertext and keys to DMEM
    la t0, ciphertext_and_keys
    li s2, DMEM_BASE
    li t1, 0
    li t2, 48           # 48 words
copy_loop:
    lw t3, 0(t0)
    sw t3, 0(s2)
    addi t0, t0, 4
    addi s2, s2, 4
    addi t1, t1, 1
    blt t1, t2, copy_loop

    li s2, DMEM_BASE

    # --- Add round key (Round 10) ---
    lw a0, 0(s2)
    lw a1, 4(s2)
    lw a2, 8(s2)
    lw a3, 12(s2)

    lw t2, 16(s2)
    lw t3, 20(s2)
    lw t4, 24(s2)
    lw t5, 28(s2)

    xor a0, a0, t2
    xor a1, a1, t3
    xor a2, a2, t4
    xor a3, a3, t5

    sw a0, 0(s2)
    sw a1, 4(s2)
    sw a2, 8(s2)
    sw a3, 12(s2)

    # --- Main Rounds (Rounds 9 to 1) ---
    li s0, 1            # round counter (1 to 9)
    li s1, DMEM_BASE + 32

main_rounds_loop:
    lw a0, 0(s2)
    lw a1, 4(s2)
    lw a2, 8(s2)
    lw a3, 12(s2)

    lw t2, 0(s1)
    lw t3, 4(s1)
    lw t4, 8(s1)
    lw t5, 12(s1)

    # Apply inverse mix and inverse sub rounds
    aes32dsmi t2, a0, t2, 0
    aes32dsmi t2, a1, t2, 1
    aes32dsmi t2, a2, t2, 2
    aes32dsmi t2, a3, t2, 3

    aes32dsmi t3, a0, t3, 0
    aes32dsmi t3, a1, t3, 1
    aes32dsmi t3, a2, t3, 2
    aes32dsmi t3, a3, t3, 3

    aes32dsmi t4, a0, t4, 0
    aes32dsmi t4, a1, t4, 1
    aes32dsmi t4, a2, t4, 2
    aes32dsmi t4, a3, t4, 3

    aes32dsmi t5, a0, t5, 0
    aes32dsmi t5, a1, t5, 1
    aes32dsmi t5, a2, t5, 2
    aes32dsmi t5, a3, t5, 3

    sw t2, 0(s2)
    sw t3, 4(s2)
    sw t4, 8(s2)
    sw t5, 12(s2)

    addi s0, s0, 1
    addi s1, s1, 16

    li t0, 10
    bne s0, t0, main_rounds_loop

    # --- Final Round 0 (no inverse mix col) ---
    lw a0, 0(s2)
    lw a1, 4(s2)
    lw a2, 8(s2)
    lw a3, 12(s2)

    lw t2, 0(s1)
    lw t3, 4(s1)
    lw t4, 8(s1)
    lw t5, 12(s1)

    aes32dsi t2, a0, t2, 0
    aes32dsi t3, a1, t3, 1
    aes32dsi t4, a2, t4, 2
    aes32dsi t5, a3, t5, 3

    sw t2, 0(s2)
    sw t3, 4(s2)
    sw t4, 8(s2)
    sw t5, 12(s2)


exit:
    j exit
