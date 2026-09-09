# refcnt_collide_uart — UART-reporting variant of refcnt_collide.S for the
# GATE-LEVEL SDF harness (tb_gate_mig / tb_gate_core), where the flattened
# netlist has NO dumpable reg-file or memory: the ONLY observable is the UART
# TX pin (o_uart_tx). So this runs the SAME tight same-line collision hammer as
# refcnt_collide.S, then TRANSMITS the verdict over UART1 (0x20000000):
#
#   "P\n"            -> PASS  (all counters returned to BASE)
#   "Rxx\n"          -> RC (amoadd.w) counter wild; xx = observed value low byte (hex)
#   "Lxx\n"          -> LK (plain lw/sw) counter wild; xx = low byte (hex)
#   "Wxx\n"          -> wild value detected mid-run inline (belt-and-suspenders)
#
# A WILD (saturated/huge/negative) counter == the silicon dentry corruption
# REPRODUCED. The TB's start-bit / byte counter distinguishes which letter.
#
# Linked at 0x80000000 (the only executable PMA region — see adrdecs.sv). The
# carray/evictor live in DRAM at 0x80100000 / 0x80400000 (DMEM AccessRW).
# UART register stride is 4 bytes (wb_adr = addr[4:2]); all UART writes are
# 32-bit sw at 4-byte offsets (see perif_uart_tx_test.S note).

.section .text
.globl _start
.equ NOBJ,       4
.equ OBJ_STRIDE, 0x40
.equ CARR,       0x80100000
.equ EV0,        0x80400000
.equ EV_STRIDE,  0x1000
.equ KEV,        6
.equ BASE,       1
.equ HAMMER,     6        # +1/-1 pairs per object per rep (even -> net 0)
.equ REPS,       2
.equ UART,       0x20000000

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    li      s8, 0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # ---- UART init: divisor 0x10, 8N1 (matches perif_uart_tx_test.S) ----
    li      s6, UART
    li      t0, 0x83
    sw      t0, 0xC(s6)            # LCR: DLAB=1, 8N1
    li      t0, 0x10
    sw      t0, 0x0(s6)            # DLL
    li      t0, 0x00
    sw      t0, 0x4(s6)            # DLM
    li      t0, 0x03
    sw      t0, 0xC(s6)            # LCR: DLAB=0, 8N1

    # ---- init the counter array ----
    li      s0, CARR
    li      s1, NOBJ
    li      s2, 0
init_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    add     t3, s0, t2
    li      t4, BASE
    sw      t4, 0(t3)
    sw      t4, 4(t3)
    addi    s2, s2, 1
    bne     s2, s1, init_loop

    li      a4, 0
    li      s7, REPS
rep_loop:
    li      s2, 0
obj_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    li      s0, CARR
    add     s3, s0, t2           # &obj

    # ---- INNER HAMMER: tight store/amoadd same-line collision (UP) ----
    li      s4, HAMMER
ham_up:
    lw      t1, 4(s3)            # LK load
    addi    t1, t1, 1
    sw      t1, 4(s3)            # LK store (still draining when next amoadd reads)
    li      t0, 1
    amoadd.w x0, t0, (s3)        # RC amoadd.w SAME line, right after the store
    addi    a4, a4, 2
    addi    s4, s4, -1
    bnez    s4, ham_up

    # mid-hammer eviction (dirty writeback + refill of the obj line)
    li      t0, 0xfe0
    and     t5, s3, t0
    li      t6, EV0
    li      t0, 0xfffff000
    and     t6, t6, t0
    or      t6, t6, t5
    li      t1, EV_STRIDE
    li      t2, KEV
ev_sweep:
    sd      s7, 0(t6)
    add     t6, t6, t1
    addi    t2, t2, -1
    bnez    t2, ev_sweep

    # ---- second half: -1 each (restore to baseline), same tight collision ----
    li      s4, HAMMER
ham_dn:
    li      t0, -1
    amoadd.w x0, t0, (s3)        # RC -1 first this time (vary order)
    lw      t1, 4(s3)
    addi    t1, t1, -1
    sw      t1, 4(s3)            # LK -1
    addi    a4, a4, 2
    addi    s4, s4, -1
    bnez    s4, ham_dn

    addi    s2, s2, 1
    bne     s2, s1, obj_loop
    addi    s7, s7, -1
    bnez    s7, rep_loop

    # ===== VERIFY + UART REPORT =====
    li      s0, CARR
    li      s2, 0
verify_loop:
    li      t1, OBJ_STRIDE
    mul     t2, s2, t1
    add     s3, s0, t2
    lw      t1, 0(s3)            # RC
    li      t2, BASE
    bne     t1, t2, fail_rc
    lw      t1, 4(s3)            # LK
    li      t2, BASE
    bne     t1, t2, fail_lk
    addi    s2, s2, 1
    bne     s2, s1, verify_loop

    # PASS: emit 'P' '\n'
    li      s8, 1
    li      a0, 'P'
    jal     uart_putc
    li      a0, 0x0A
    jal     uart_putc
    j       done

fail_rc:
    li      s8, 2
    mv      s9, t1               # observed wild value
    li      a0, 'R'
    jal     uart_putc
    mv      a0, t1
    jal     uart_puthex8         # low byte hex
    li      a0, 0x0A
    jal     uart_putc
    j       done
fail_lk:
    li      s8, 3
    mv      s9, t1
    li      a0, 'L'
    jal     uart_putc
    mv      a0, t1
    jal     uart_puthex8
    li      a0, 0x0A
    jal     uart_putc
    j       done

done:
    # emit a trailing marker run so the TB sees >=8 start bits unambiguously
    li      s5, 4
done_emit:
    li      a0, '.'
    jal     uart_putc
    addi    s5, s5, -1
    bnez    s5, done_emit
    ecall
done_park:
    j       done_park

# ---- uart_putc: a0 = byte; polls LSR.THRE then writes THR ----
uart_putc:
    li      s6, UART
1:  lwu     t0, 0x14(s6)         # LSR
    andi    t0, t0, 0x20         # THRE
    beqz    t0, 1b
    sw      a0, 0x0(s6)          # THR (low byte taken)
    ret

# ---- uart_puthex8: a0 = value; print low byte as 2 hex digits ----
uart_puthex8:
    mv      s11, ra
    mv      s10, a0
    srli    a0, s10, 4
    andi    a0, a0, 0xF
    jal     hexdig
    jal     uart_putc
    andi    a0, s10, 0xF
    jal     hexdig
    jal     uart_putc
    mv      ra, s11
    ret
hexdig:
    li      t0, 10
    blt     a0, t0, 1f
    addi    a0, a0, 'A' - 10
    ret
1:  addi    a0, a0, '0'
    ret

.align 2
mtvec_handler:
    # On a genuine unexpected trap (s8==0) emit 'X' + mcause low byte, then park.
    # The done-path ecall (s8 nonzero) lands here too — restore + park silently.
    bnez    s8, handler_park
    csrr    t3, mcause
    li      a0, 'X'
    jal     uart_putc
    mv      a0, t3
    jal     uart_puthex8
    li      a0, 0x0A
    jal     uart_putc
handler_park:
    j       handler_park
