.data



.word 0x2957401A, 0xC3142202, 0x502099D7, 0x5FF6B33A
.word 0x544f4e20, 0x776e6954, 0x6f656e77, 0x2020656f
.word 0x544f4e20, 0x776e6954, 0x6f656e77, 0x2020656f
.word 0x544f4e20, 0x776e6954, 0x6f656e77, 0x2020656f

# AES Key (Round 0 to Round 10 – 11 × 4 = 44 words)
.word 0x54732067, 0x68204B20, 0x616D7546, 0x74796E75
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

# Final 1 block repetition again (optional)

.word 0x54732067, 0x68204B20, 0x616D7546, 0x74796E75


.text 
addi s3, x0, 0        
addi s4, x0, 4        
addi s7, x0, 0     
blocks_loop_decrypt:
    # --- Initial word (Round 0) ---
    lw t1, 0(s3)
    lw t4, 4(s3)
    lw t5, 8(s3)
    lw t6, 12(s3)

    addi s5, x0, 224 
    lw t2, 0(s5)
    lw t3, 4(s5)
    lw a0, 8(s5)
    lw a1, 12(s5)

    xor t1, t1, t2
    xor t4, t4, t3
    xor t5, t5, a0
    xor t6, t6, a1

    sw t1, 64(s7)
    sw t4, 68(s7)
    sw t5, 72(s7)
    sw t6, 76(s7)
    
    # --- Main Rounds Loop (Rounds 1 to 9) ---
    addi s0, x0, 1
    addi s1, x0, 0
    
    main_rounds_loop_decrypt:
    lw t1, 64(s7)
    lw t4, 68(s7)
    lw t5, 72(s7)
    lw t6, 76(s7)
    
    lw t2, 240(s1)
    lw t3, 244(s1)
    lw a0, 248(s1)
    lw a1, 252(s1)

    aes32dsmi t2, t1, t2, 0
    aes32dsmi t2, t4, t2, 1
    aes32dsmi t2, t5, t2, 2
    aes32dsmi t2, t6, t2, 3

    aes32dsmi t3, t1, t3, 0
    aes32dsmi t3, t4, t3, 1
    aes32dsmi t3, t5, t3, 2
    aes32dsmi t3, t6, t3, 3

    aes32dsmi a0, t1, a0, 0
    aes32dsmi a0, t4, a0, 1
    aes32dsmi a0, t5, a0, 2
    aes32dsmi a0, t6, a0, 3

    aes32dsmi a1, t1, a1, 0
    aes32dsmi a1, t4, a1, 1
    aes32dsmi a1, t5, a1, 2
    aes32dsmi a1, t6, a1, 3

    sw t2, 64(s7)
    sw t3, 68(s7)
    sw a0, 72(s7)
    sw a1, 76(s7)

    addi s0, s0, 1
    addi s1, s1, 16

    li t0, 10
    bne s0, t0, main_rounds_loop_decrypt

    # --- Final Round (Round 10) ---
    lw t1, 64(s7)
    lw t4, 68(s7)
    lw t5, 72(s7)
    lw t6, 76(s7)
    
    lw t2, 240(s1)
    lw t3, 244(s1)
    lw a0, 248(s1)
    lw a1, 252(s1)

    aes32dsi t2, t1, t2, 0
    aes32dsi t3, t4, t3, 1
    aes32dsi a0, t5, a0, 2
    aes32dsi a1, t6, a1, 3

    # Store final plaintext at address starting from 460
    sw t2, 64(s7)
    sw t3, 68(s7)
    sw a0, 72(s7)
    sw a1, 76(s7)

    # Move to next block
    addi s3, s3, 16    # ciphertext pointer
    addi s7, s7, 16    # plaintext storage pointer

    # Decrement block counter
    addi s4, s4, -1
    bnez s4, blocks_loop_decrypt

done:
    j done