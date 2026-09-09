# vm_int_mode_pingpong.S
# ============================================================================
# INTEGRATION sv39 test — live paging + rapid M<->S privilege ping-pong.
#
# Holds a live Sv39 map (code gigapage, MMIO gigapage, high-half gigapage for a
# kernel-style pointer, and a 2 MiB data megapage) and, in a loop, bounces
# privilege back and forth using BOTH return paths that Linux uses on every
# trap:
#   * sret  — an S-mode software interrupt (SSIP, delegated via mideleg[1])
#             traps to stvec and returns with sret.
#   * mret  — an M-mode software interrupt (MSIP via CLINT MMIO, NOT delegable)
#             traps to mtvec and returns with mret.
# After EACH round trip the loop re-reads a 64-bit kernel pointer (high word
# 0xffffffff), DEREFERENCES it, and re-reads nonzero-upper-word data — proving
# translation + satp + the loaded pointer all survive the privilege changes
# (the mret-priv-settle / silicon pointer-corruption class).
#
# gp (x3):
#   gp=1     PASS — every pointer/deref/data check held across all switches.
#   gp=0x5D  LOUD REPRO — the reloaded pointer's high word came back ZERO after
#            a privilege switch (silicon NULL-deref signature).
#   gp=3     payload/data mismatch.       gp=6  satp changed unexpectedly.
#   gp=7     S-soft (sret path) not taken / wrong scause.
#   gp=2     S never entered.             gp=4  unexpected M trap.
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    la      t0, stvec_handler
    csrw    stvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    li      gp, 0
    mret

main:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    li      s0, 0x80100000          # ROOT
    li      s1, 0x80101000          # L1

    li      t0, 0x000000CF          # root[0] = giga identity PA 0 (MMIO)
    sd      t0, 0(s0)
    li      t0, 0x20040401          # root[1] = ptr -> L1
    sd      t0, 8(s0)
    li      t0, 0x200000CF          # root[2] = giga identity PA 0x80000000
    sd      t0, 16(s0)
    li      t0, 0x200000CF          # root[511] = high-half giga -> PA 0x80000000
    li      t1, 0xFF8
    add     t1, s0, t1
    sd      t0, 0(t1)
    li      t0, 0x210000CF          # L1[0] = 2 MiB megapage -> PA 0x84000000
    sd      t0, 0(s1)

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satp MODE=8 PPN=0x80100
    csrw    satp, t0
    sfence.vma

    # Delegate breakpoint (ebreak, cause 3) to S-mode for the sret path;
    # enable M-soft (MSIP) for the mret path.
    li      t0, 8                   # medeleg[3] = breakpoint
    csrw    medeleg, t0
    li      t0, 8                   # mie = (1<<3) : MSIE
    csrw    mie, t0

    li      t0, 0x802               # mstatus.MPP=01(S), SIE=1
    csrw    mstatus, t0
    la      t0, smode_entry
    csrw    mepc, t0
    li      gp, 2
    mret

# ============================================================================
# S-mode payload
# ============================================================================
smode_entry:
    csrsi   sstatus, 2              # sstatus.SIE = 1 (enable S interrupts)

    # Set up mapped data: pointer + payload + data word.
    li      s2, 0x40000000          # data megapage VA base (PA 0x84000000)
    li      s3, 0xffffffffC4001000  # kernel-style pointer (-> PA 0x84001000)
    li      s4, 0xF00DFACE12345678  # payload (nonzero hi)
    li      s10, 0x40001000         # payload VA (=PA 0x84001000)
    sd      s4, 0(s10)              # payload at VA 0x40001000
    sd      s3, 0(s2)               # store the pointer at VA 0x40000000
    li      s5, 0xDEADBEEFCAFEF00D  # data word (nonzero hi)
    sd      s5, 8(s2)               # data at VA 0x40000008
    li      s6, 0xffffffff          # golden pointer high word
    li      s7, 0x8000000000080100  # golden satp
    li      s8, 0x40010000          # M<->S handshake word VA (PA 0x84010000)

    li      s9, 8                   # ping-pong iterations
pingpong:
    # ---- verify translation state before the round trips ----
    call_check:
    ld      t0, 0(s2)               # reload pointer
    srli    t1, t0, 32
    beqz    t1, repro               # dropped high word -> REPRO
    bne     t1, s6, fail3
    bne     t0, s3, fail3
    ld      t2, 0(t0)               # deref pointer
    bne     t2, s4, fail3
    ld      t3, 8(s2)               # reload data word
    bne     t3, s5, fail3
    csrr    t4, satp
    bne     t4, s7, fail6

    # ---- sret round trip: a delegated breakpoint traps to S, returns sret ----
    .option push
    .option norvc                   # force 4-byte ebreak so sepc+4 is exact
    ebreak                          # -> stvec (cause 3) -> sret
    .option pop

    # ---- mret round trip: raise M-soft via CLINT MSIP (MMIO) ----
    sd      x0, 0(s8)               # clear handshake word (VA 0x40010000)
    li      t5, 0x20010000          # CLINT MSIP
    li      t6, 1
    sw      t6, 0(t5)               # MSIP=1 -> M-soft trap -> mtvec -> mret
wait_msoft:
    ld      t0, 0(s8)               # poll handshake (handler sets it to 1)
    beqz    t0, wait_msoft

    # ---- re-verify AFTER both privilege round trips ----
    ld      t0, 0(s2)
    srli    t1, t0, 32
    beqz    t1, repro
    bne     t1, s6, fail3
    ld      t2, 0(t0)               # deref again
    bne     t2, s4, fail3
    ld      t3, 8(s2)
    bne     t3, s5, fail3

    addi    s9, s9, -1
    bnez    s9, pingpong

    li      gp, 1
    ecall

repro:  li gp, 0x5D; ecall
fail3:  li gp, 3   ; ecall
fail6:  li gp, 6   ; ecall

# ============================================================================
# S-mode trap handler — S-soft (SSIP). Clears SSIP, returns with sret.
# ============================================================================
.align 2
stvec_handler:
    csrr    t6, scause
    li      t5, 3                   # breakpoint exception
    bne     t6, t5, s_bad
    csrr    t5, sepc
    addi    t5, t5, 4               # step past the 4-byte ebreak
    csrw    sepc, t5
    sret
s_bad:
    li      gp, 7
    ecall

# ============================================================================
# M-mode trap handler — M-soft (MSIP) returns with mret; ecall = test end.
# ============================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 0x8000000000000003  # M-soft interrupt
    beq     t6, t5, m_soft
    li      t5, 11                  # ecall from M -> test end
    beq     t6, t5, m_spin
    li      t5, 9                   # ecall from S -> test end
    beq     t6, t5, m_spin
    li      gp, 4                   # unexpected
    j       m_spin
m_soft:
    li      t5, 0x20010000
    sw      x0, 0(t5)               # clear MSIP
    li      t5, 0x84010000          # handshake PA (M-mode: physical, satp off)
    li      t6, 1
    sd      t6, 0(t5)
    mret
m_spin:
    j       m_spin
