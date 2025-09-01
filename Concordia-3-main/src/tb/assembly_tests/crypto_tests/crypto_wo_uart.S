.globl uartInit
.globl uartGetByte
.globl uartSendByte

.data

#define DMEM_BASE 0x80040000  

plaintext_and_keys:

.word 0x544F4E20, 0x776E6954, 0x6F656E77, 0x2020656F  # Plaintext: "Two One Nine Two"
.word 0x54732067, 0x68204B20, 0x616D7546, 0x74796E75  # Key: "Thats my Kung Fu"

# Round keys (44 words)
.word 0xE291B1D6, 0x32125979, 0xFC91E4A2, 0xF188E693
.word 0x56C776A0, 0x081A433A, 0x20B155F7, 0x078F69FA
.word 0xD21563C3, 0x607A3903, 0x0DBCE91E, 0xE76801FB
.word 0xA1B4D714, 0x12685152, 0x02BE5749, 0xC9A1A05B
.word 0xB105D2C6, 0x29411042, 0x3B85D29B, 0x33923269
.word 0xBDB86AAC, 0x3D7C6C2E, 0xC247950E, 0x8715274E
.word 0xCC741EB2, 0x96EA86A8, 0xEDAA3F31, 0x1603246A
.word 0x8EFAE456, 0x51BB3D95, 0xEF457A4B, 0x2122066C
.word 0xBF45A1F7, 0xE25964F1, 0xBFFA80CB, 0x90B2B4D8
.word 0x286DCC3B, 0xFDA4C031, 0xDE24A46F, 0xF84AFE26
.word 0xCA758CB6, 0x4447E29C, 0x2E6254A0, 0xD204CB9F
.word 0x2DBFF93A, 0x7403A57E, 0x6E4C36F4, 0x26D6CF54
.word 0x229246C3, 0x8877A6DB, 0x5A227AC2, 0x51F0199B
.word 0xF6B0D485, 0xB1FFD17D, 0x187858B8, 0x9AA1E982
.word 0xF8466451, 0x194E2EAC, 0x496020E0, 0x383B486B
.word 0xF3BE2235, 0xE6576082, 0xA02940C0, 0xCD037323
.word 0x524D9C17, 0x3EB137E2, 0x3D896980, 0x09CE7050
.word 0xB51FD18B, 0xF88F86D5, 0x31B4E0E9, 0x05C7BE20
.word 0x4EAACE5A, 0xFB770953, 0xF1855409, 0x99C2799E
.word 0x54732067, 0x68204B20, 0x616D7546, 0x74796E75

.text

main:
    li s2, DMEM_BASE

    # Load state into t0–t3, round key 0 into a0–a3
    lw t0, 0(s2)
    lw t1, 4(s2)
    lw t2, 8(s2)
    lw t3, 12(s2)

    lw a0, 16(s2)
    lw a1, 20(s2)
    lw a2, 24(s2)
    lw a3, 28(s2)

    # AddRoundKey
    xor t0, t0, a0
    xor t1, t1, a1
    xor t2, t2, a2
    xor t3, t3, a3

    # --- Main Rounds (Rounds 1 to 9) ---
    li s0, 1             # round counter
    li s1, DMEM_BASE + 32
main_rounds_loop:
    lw a0, 0(s1)
    lw a1, 4(s1)
    lw a2, 8(s1)
    lw a3, 12(s1)

    aes32esmi a0, a0, t0, 0
    aes32esmi a0, a0, t1, 1
    aes32esmi a0, a0, t2, 2
    aes32esmi a0, a0, t3, 3

    aes32esmi a1, a1, t1, 0
    aes32esmi a1, a1, t2, 1
    aes32esmi a1, a1, t3, 2
    aes32esmi a1, a1, t0, 3

    aes32esmi a2, a2, t2, 0
    aes32esmi a2, a2, t3, 1
    aes32esmi a2, a2, t0, 2
    aes32esmi a2, a2, t1, 3

    aes32esmi a3, a3, t3, 0
    aes32esmi a3, a3, t0, 1
    aes32esmi a3, a3, t1, 2
    aes32esmi a3, a3, t2, 3

    mv t0, a0
    mv t1, a1
    mv t2, a2
    mv t3, a3

    addi s0, s0, 1
    addi s1, s1, 16

    li t6, 10
    bne s0, t6, main_rounds_loop

    # --- Final Round (Round 10) ---
    lw a0, 0(s1)
    lw a1, 4(s1)
    lw a2, 8(s1)
    lw a3, 12(s1)

    aes32esi a0, a0, t0, 0
    aes32esi a0, a0, t1, 1
    aes32esi a0, a0, t2, 2
    aes32esi a0, a0, t3, 3

    aes32esi a1, a1, t1, 0
    aes32esi a1, a1, t2, 1
    aes32esi a1, a1, t3, 2
    aes32esi a1, a1, t0, 3

    aes32esi a2, a2, t2, 0
    aes32esi a2, a2, t3, 1
    aes32esi a2, a2, t0, 2
    aes32esi a2, a2, t1, 3

    aes32esi a3, a3, t3, 0
    aes32esi a3, a3, t0, 1
    aes32esi a3, a3, t1, 2
    aes32esi a3, a3, t2, 3

    # Write ciphertext back to memory
    sw a0, 0(s2)
    sw a1, 4(s2)
    sw a2, 8(s2)
    sw a3, 12(s2)

exit:
    li gp, 0 
    la t0, tohost 
    sw gp, 0(t0)

halt:
    j halt

.section .tohost, "aw", @progbits
.align 6 
.global tohost 

tohost:
    .dword 0 
    .section .text
