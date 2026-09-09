# store_then_evict — write a unique 64b AND 32b value to a line, then IMMEDIATELY
# evict that exact line (KEV same-set stores forcing writeback), then read it back
# from DRAM. Tests the dirty-line-writeback-reads-stale / store-just-before-evict
# Read-First race (l2 store-hit data_r collision noted at l2:2120). Repeats with
# rotating values to widen the timing window.
.section .text
.globl _start
.equ ITERS, 64
.equ TGT,   0x80100000        # target line (set S)
.equ EV0,   0x80108000        # evictor base, SAME set S as TGT (bits[11:5] match), diff tag
.equ ESTR,  0x1000
.equ KEV,   6
_start:
    la t0, mtvec_handler
    csrw mtvec, t0
    li t0, 0x1800
    csrw mstatus, t0
    la t0, main
    csrw mepc, t0
    mret
main:
    li s2, TGT
    li s4, ITERS
    li s5, 0
loop:
    # unique 64-bit value with hi word set: 0xCAFE0000_00000000 + i
    li t0, 0xCAFE000000000000
    add t0, t0, s5
    sd t0, 0(s2)               # 64-bit store (whole line gets this dw)
    # unique 32-bit value at offset 8 (different dw): 0xBEEF0000 + i
    li t1, 0xBEEF0000
    add t1, t1, s5
    sw t1, 8(s2)               # 32-bit store, different doubleword same line
    # --- evict TGT's line right away ---
    li t4, EV0
    li t3, ESTR
    li t2, KEV
ev:
    sd s5, 0(t4)
    add t4, t4, t3
    addi t2, t2, -1
    bnez t2, ev
    # --- read back (TGT was evicted to DRAM, this refills it) ---
    ld a0, 0(s2)
    li t0, 0xCAFE000000000000
    add t0, t0, s5
    bne a0, t0, fail64
    lwu a1, 8(s2)
    li t1, 0xBEEF0000
    add t1, t1, s5
    bne a1, t1, fail32
    addi s5, s5, 1
    bne s5, s4, loop
    li gp, 1
    j done
fail64:
    li gp, 2
    j done
fail32:
    li gp, 3
    j done
done:
    ecall
.align 2
mtvec_handler:
    j mtvec_handler
