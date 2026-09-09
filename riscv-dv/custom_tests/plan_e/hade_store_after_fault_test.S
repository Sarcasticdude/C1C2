# hade_store_after_fault_test — silicon _save_context wedge repro
#
# Mirrors the silicon Linux bug: ADUE=1, in S-mode a LOAD page-faults
# (copy_from_kernel_nofault style), traps into a handler, and the handler
# does a STORE to a page whose PTE has D=0 -> HPTW must do the hardware
# Dirty-bit update (LEAF -> UPDATE_PTE write-back). On the buggy RTL the
# UPDATE_PTE write never gets hptw_own_ack -> walker loops forever ->
# the store never retires (silicon: ~1 store / 200 s).
#
# Sv39 root PT @ 0x80008000:
#   VPN[2]=2 megapage, PPN=0x80000, flags V|R|W|X, A=0 D=0  (PTE=0x2000000F)
#     -> identity-maps 0x80000000-0xBFFFFFFF (code + stack + data live here)
#   VPN[2]=1 left INVALID -> a load to 0x40000000 page-faults (scause=13)
#
# Pass (gp=1): the faulting load traps to S-mode handler, the handler's
#   store to a D=0 megapage completes (HPTW D-update), control returns, and
#   a re-read of the PTE shows D=1.
# fail: gp=2 store didn't set D; gp=4 unexpected M-mode trap.

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=11 (M)
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # PMP allow-all
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    # Sv39 root PT @ 0x80008000: megapage at VPN[2]=2, A=0 D=0
    li      t0, 0x80008000
    li      t1, 0x2000000F          # PPN=0x80000 << 10 | V|R|W|X
    sd      t1, 16(t0)              # entry index 2 (VA 0x80000000)
    # leave VPN[2]=1 (VA 0x40000000) invalid -> page fault on access

    # Enable HW A/D update (menvcfg.ADUE bit 61)
    li      t1, 1
    slli    t1, t1, 61
    csrs    menvcfg, t1

    # Delegate load/store page faults (causes 13/15) and the 12/13/15 group
    # to S-mode so the faulting load reaches strap, not mtvec_handler.
    li      t1, (1<<12)|(1<<13)|(1<<15)
    csrw    medeleg, t1

    # S-mode trap vector
    la      t0, strap
    csrw    stvec, t0

    # satp = Sv39 + PT @ 0x80008
    li      t0, 0x8000000000080008
    csrw    satp, t0
    sfence.vma

    # mret to S-mode payload (SPP cleared in sstatus -> S, but mret uses MPP)
    li      t0, 0x800               # MPP=00 -> mret goes to U? use MPP=01 for S
    li      t0, 0x800
    csrw    mstatus, t0             # MPP=01 (S-mode) actually 0x800 = MPP[12:11]=01
    la      t0, smode_payload
    csrw    mepc, t0
    mret

# S-mode payload: do a load that page-faults
smode_payload:
    li      s0, 0                   # cleared; handler sets s0=1 after store
    li      t0, 0x40000000          # mapped by invalid VPN[2]=1 -> page fault
    ld      t2, 0(t0)               # <-- triggers load page fault -> strap
    # return point after handler sret:
after_fault:
    # verify the handler's store set D in the megapage PTE
    # (PTE is identity-mapped via the megapage itself)
    li      t0, 0x80008010          # PT_BASE + 16
    ld      t3, 0(t0)
    andi    t4, t3, 0x80            # bit 7 = D
    beqz    t4, fail_no_d
    li      gp, 1
    ecall

fail_no_d:  li gp, 2; ecall

# S-mode trap handler: emulate _save_context -- store to a D=0 page (the
# megapage) which forces the HPTW dirty-bit write-back, then skip the
# faulting instruction and sret.
.align 2
strap:
    # store to a mapped, D=0 address -> HPTW UPDATE_PTE (the wedge trigger)
    li      t5, 0x80020000
    li      t6, 0xC0FFEE
    sd      t6, 0(t5)               # <-- VIRTUAL STORE with D-update (wedge)
    # advance sepc past the faulting ld (4 bytes) and return
    csrr    t5, sepc
    addi    t5, t5, 4
    csrw    sepc, t5
    sret

.align 2
mtvec_handler:
    li      t5, 1
    beq     gp, t5, mtvec_spin
    li      gp, 4
mtvec_spin:
    j       mtvec_spin
