# dram_unaligned — sub-word + unaligned load/store through the dcache at DRAM.
# Store a known 64-bit value with sd, read it back via lb/lbu/lh/lhu/lw/lwu at
# byte offsets (sign vs zero extension), then sb/sh/sw at unaligned offsets and
# confirm via ld. PASS = reach 'li gp,1' with no trap; any mismatch -> j done (gp=0).

.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   t0, 0x1800
    csrw mstatus, t0
    la   t0, main
    csrw mepc, t0
    mret

main:
    # ---- TEST BODY ----
    li   t0, 0x80100000             # DRAM test base (safely above .text/.data)

    # Known 64-bit value: bytes (LE) [00]=88 [01]=97 [02]=A6 [03]=B5
    #                                [04]=C4 [05]=D3 [06]=E2 [07]=F1
    li   t1, 0xF1E2D3C4B5A69788
    sd   t1, 0(t0)                  # one aligned 8-byte store

    # ---- byte reads (signed lb vs unsigned lbu) ----
    # offset 0 byte = 0x88 -> lbu = 0x0000000000000088 ; lb (sign) = 0xFFFFFFFFFFFFFF88
    lbu  a0, 0(t0)
    li   a1, 0x0000000000000088
    bne  a1, a0, done
    lb   a0, 0(t0)
    li   a1, 0xFFFFFFFFFFFFFF88
    bne  a1, a0, done

    # offset 1 byte = 0x97 -> lbu = 0x97 ; lb = 0xFFFFFFFFFFFFFF97
    lbu  a0, 1(t0)
    li   a1, 0x0000000000000097
    bne  a1, a0, done
    lb   a0, 1(t0)
    li   a1, 0xFFFFFFFFFFFFFF97
    bne  a1, a0, done

    # offset 3 byte = 0xB5 -> lbu = 0xB5 ; lb = 0xFFFFFFFFFFFFFFB5
    lbu  a0, 3(t0)
    li   a1, 0x00000000000000B5
    bne  a1, a0, done
    lb   a0, 3(t0)
    li   a1, 0xFFFFFFFFFFFFFFB5
    bne  a1, a0, done

    # offset 7 byte = 0xF1 -> lbu = 0xF1 ; lb = 0xFFFFFFFFFFFFFFF1
    lbu  a0, 7(t0)
    li   a1, 0x00000000000000F1
    bne  a1, a0, done
    lb   a0, 7(t0)
    li   a1, 0xFFFFFFFFFFFFFFF1
    bne  a1, a0, done

    # ---- half reads (signed lh vs unsigned lhu) ----
    # offset 0 half = bytes[1:0] = 0x9788 -> lhu = 0x9788 ; lh (sign, bit15=1) = 0xFFFFFFFFFFFF9788
    lhu  a0, 0(t0)
    li   a1, 0x0000000000009788
    bne  a1, a0, done
    lh   a0, 0(t0)
    li   a1, 0xFFFFFFFFFFFF9788
    bne  a1, a0, done

    # offset 2 half = bytes[3:2] = 0xB5A6 -> lhu = 0xB5A6 ; lh = 0xFFFFFFFFFFFFB5A6
    lhu  a0, 2(t0)
    li   a1, 0x000000000000B5A6
    bne  a1, a0, done
    lh   a0, 2(t0)
    li   a1, 0xFFFFFFFFFFFFB5A6
    bne  a1, a0, done

    # offset 4 half = bytes[5:4] = 0xD3C4 -> lhu = 0xD3C4 ; lh = 0xFFFFFFFFFFFFD3C4
    lhu  a0, 4(t0)
    li   a1, 0x000000000000D3C4
    bne  a1, a0, done
    lh   a0, 4(t0)
    li   a1, 0xFFFFFFFFFFFFD3C4
    bne  a1, a0, done

    # ---- word reads (signed lw vs unsigned lwu) ----
    # offset 0 word = bytes[3:0] = 0xB5A69788 -> lwu = 0x00000000B5A69788
    #                                            lw (sign, bit31=1) = 0xFFFFFFFFB5A69788
    lwu  a0, 0(t0)
    li   a1, 0x00000000B5A69788
    bne  a1, a0, done
    lw   a0, 0(t0)
    li   a1, 0xFFFFFFFFB5A69788
    bne  a1, a0, done

    # offset 4 word = bytes[7:4] = 0xF1E2D3C4 -> lwu = 0x00000000F1E2D3C4
    #                                            lw = 0xFFFFFFFFF1E2D3C4
    lwu  a0, 4(t0)
    li   a1, 0x00000000F1E2D3C4
    bne  a1, a0, done
    lw   a0, 4(t0)
    li   a1, 0xFFFFFFFFF1E2D3C4
    bne  a1, a0, done

    # ---- unaligned sub-word stores, verify via aligned ld ----
    # Re-init dword to 0x0000000000000000 so each store's landing is unambiguous.
    li   t2, 32                     # next test slot offset (still inside region)
    add  t3, t0, t2                 # t3 = 0x80100020
    sd   x0, 0(t3)                  # clear 8 bytes to 0

    # sb 0xAA at byte offset 1 -> dword becomes 0x000000000000AA00
    li   t4, 0xAA
    sb   t4, 1(t3)
    ld   a0, 0(t3)
    li   a1, 0x000000000000AA00
    bne  a1, a0, done

    # sh 0xBBCC at byte offset 2 -> bytes[3:2]=CC,BB -> dword = 0x00000000BBCCAA00
    li   t4, 0xBBCC
    sh   t4, 2(t3)
    ld   a0, 0(t3)
    li   a1, 0x00000000BBCCAA00
    bne  a1, a0, done

    # sb 0xDD at byte offset 3 (overwrite high byte of the half just written)
    #   bytes[3]=DD -> dword = 0x00000000DDCCAA00
    li   t4, 0xDD
    sb   t4, 3(t3)
    ld   a0, 0(t3)
    li   a1, 0x00000000DDCCAA00
    bne  a1, a0, done

    # sw 0x11223344 at byte offset 5 -> bytes[8:5] land, but byte 8 is the next
    #   dword. Keep it inside one dword instead: clear and use a controlled layout.
    # Clear again and place sw at offset 0, sb at offset 5 (unaligned within dword).
    sd   x0, 0(t3)                  # clear
    li   t4, 0x44332211
    sw   t4, 0(t3)                  # bytes[3:0] = 11,22,33,44 -> 0x0000000044332211
    ld   a0, 0(t3)
    li   a1, 0x0000000044332211
    bne  a1, a0, done

    # sb 0x99 at byte offset 5 (unaligned, upper half of dword)
    #   bytes[5]=99 -> dword = 0x0000990044332211
    li   t4, 0x99
    sb   t4, 5(t3)
    ld   a0, 0(t3)
    li   a1, 0x0000990044332211
    bne  a1, a0, done


    li   gp, 1
done:
    ecall

.align 2
mtvec_handler:
    j    mtvec_handler
