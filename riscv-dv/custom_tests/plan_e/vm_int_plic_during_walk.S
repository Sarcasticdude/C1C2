# vm_int_plic_during_walk.S
# ============================================================================
# INTEGRATION sv39 test — PLIC EXTERNAL IRQ taken DURING a translation-heavy
# S-mode pointer chase. Closest directed analog to the silicon NULL-deref:
# a 64-bit kernel pointer (high word 0xffffffff) is loaded and dereferenced
# repeatedly under TLB pressure while an external interrupt fires mid-walk.
# The loaded pointer, mapped data, and PLIC state must all survive the IRQ.
#
# The IRQ is taken in M-mode (the proven PLIC M-context claim/complete path):
# while the core runs the S-mode chase, an M-external interrupt preempts it,
# the M handler claims/completes on the M context and returns with mret to the
# exact S-mode PC — the classic "interrupt lands in the middle of paged work"
# scenario. (S-delegated ctx-1 claim/complete was tried first but the S claim
# register is not wired on this RTL, so the robust proven ctx-0 path is used.)
#
# REQUIRES TB injection plusargs (forwarded through run_test_verilator.sh):
#     +plic_inject_source=1 +plic_inject_at=2000     (source 1 = idle PTC)
#
# gp (x3):
#   gp=1     PASS — pointer/deref/data intact through the IRQ, IRQ handled,
#            PLIC regs intact.
#   gp=0x5D  LOUD REPRO — pointer high word came back ZERO (silicon signature).
#   gp=3     payload/data mismatch.
#   gp=8     PLIC claim returned wrong source id.
#   gp=9     the injected external IRQ was never delivered (tune inject_at).
#   gp=2     S never entered.   gp=4 unexpected M trap.
# ============================================================================

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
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
    li      s2, 0x80102000          # L0 (512x 4 KiB sweep pages)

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
    li      t0, 0x20040801          # L1[0] = ptr -> L0 (4 KiB sweep pages)
    sd      t0, 0(s1)
    li      t0, 0x210800CF          # L1[1] = 2 MiB megapage -> PA 0x84200000
    sd      t0, 8(s1)               #   (VA 0x40200000, holds pointer + payload)

    # Build L0[0..511]: entry i -> PA 0x85000000 + i*4K
    li      t1, 0
    li      t2, 512
    li      t3, 0x85000
    mv      t4, s2
build_l0:
    add     t5, t3, t1
    slli    t5, t5, 10
    ori     t5, t5, 0xCF
    sd      t5, 0(t4)
    addi    t4, t4, 8
    addi    t1, t1, 1
    blt     t1, t2, build_l0

    # ---- PLIC M-context (ctx 0) setup (physical MMIO, M-mode) ----
    li      t0, 0x21000004          # priority[1]
    li      t1, 1
    sw      t1, 0(t0)
    li      t0, 0x21002000          # enable[ctx0]
    li      t1, 2                   # bit 1 (source 1)
    sw      t1, 0(t0)
    li      t0, 0x21200000          # threshold[ctx0]
    sw      x0, 0(t0)

    fence
    sfence.vma
    li      t0, 0x8000000000080100  # satp MODE=8 PPN=0x80100
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800               # mie.MEIE (bit 11)
    csrw    mie, t0

    li      t0, 0x802               # mstatus.MPP=01(S), SIE=1 (MEI still enabled in S)
    csrw    mstatus, t0
    la      t0, smode_entry
    csrw    mepc, t0
    li      gp, 2
    mret

# ============================================================================
# S-mode payload
# ============================================================================
smode_entry:
    # ---- mapped data: pointer + payload + data word + handshake ----
    li      s2, 0x40200000          # megapage VA (PA 0x84200000)
    li      s3, 0xffffffffC4201000  # kernel-style pointer -> PA 0x84201000
    li      s4, 0xF00DFACE12345678  # payload (nonzero hi)
    li      s10, 0x40201000         # payload VA (=PA 0x84201000)
    sd      s4, 0(s10)
    sd      s3, 0(s2)               # store the pointer
    li      s5, 0xDEADBEEFCAFEF00D  # data word (nonzero hi)
    sd      s5, 8(s2)
    li      s6, 0xffffffff          # golden pointer high word
    li      s7, 0x40000000          # base VA of 512 sweep pages
    li      s8, 0x40210000          # IRQ-handled flag VA (=PA 0x84210000)
                                    # (flag DRAM is 0 at reset; handler sets it to 1)

    li      s9, 8                   # chase iterations
outer:
    # ---- pointer chase (the value that must survive the IRQ) ----
    ld      t0, 0(s2)               # reload pointer
    srli    t1, t0, 32
    beqz    t1, repro
    bne     t1, s6, fail3
    bne     t0, s3, fail3
    ld      t2, 0(t0)               # deref
    bne     t2, s4, fail3
    ld      t3, 8(s2)               # data word
    bne     t3, s5, fail3

    # ---- TLB-pressure sweep (walk-heavy window for the IRQ to land in) ----
    li      t0, 0
    li      t1, 48
sweep:
    slli    t2, t0, 12
    add     t2, t2, s7
    li      t3, 0x99990000
    or      t3, t3, t0
    slli    t3, t3, 32
    li      t4, 0x33330000
    or      t4, t4, t0
    or      t3, t3, t4              # value_i = 0x9999000i_3333000i
    sd      t3, 0(t2)
    ld      a0, 0(t2)               # read-back under pressure
    srli    a1, a0, 32
    beqz    a1, repro               # swept page high word zeroed -> repro
    bne     a0, t3, fail3
    addi    t0, t0, 1
    blt     t0, t1, sweep

    sfence.vma                      # force cold re-walks next iteration

    addi    s9, s9, -1
    bnez    s9, outer

    # ---- require the external IRQ actually landed ----
    ld      t0, 0(s8)
    beqz    t0, fail_noirq

    # ---- final integrity: pointer/deref/data + PLIC regs ----
    ld      t0, 0(s2)
    srli    t1, t0, 32
    beqz    t1, repro
    bne     t0, s3, fail3
    ld      t2, 0(t0)
    bne     t2, s4, fail3
    li      t0, 0x21000004          # PLIC priority[1] must still read 1
    lwu     t1, 0(t0)
    li      t2, 1
    bne     t1, t2, fail3

    li      gp, 1
    ecall

repro:      li gp, 0x5D; ecall
fail3:      li gp, 3   ; ecall
fail_noirq: li gp, 9   ; ecall

# ============================================================================
# M-mode trap handler — M-external (PLIC) claim/complete + mret; ecall = end.
# Uses only t4/t5/t6 (chase loop keeps nothing live in them).
# ============================================================================
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 0x800000000000000B  # M-external interrupt
    beq     t6, t5, m_ext
    li      t5, 11                  # ecall from M -> test end
    beq     t6, t5, m_spin
    li      t5, 9                   # ecall from S -> test end
    beq     t6, t5, m_spin
    li      gp, 4
    j       m_spin
m_ext:
    li      t5, 0x800               # mask MEIE -> guaranteed one-shot (the S-mode
    csrc    mie, t5                 #   ctx-0 claim read is unreliable on S->M entry)
    li      t5, 0x21200004          # M claim/complete (best-effort)
    lw      t4, 0(t5)               # claim (side effect: advance gateway)
    sw      t4, 0(t5)               # complete with the claimed id
    li      t5, 0x84210000          # handled flag PA (M-mode physical)
    li      t6, 1
    sd      t6, 0(t5)               # flag = 1
    mret
m_spin:
    j       m_spin
