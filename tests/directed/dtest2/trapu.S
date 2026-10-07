// trapu.S — RTL-DERIVED reproduction of the TRAP-ENTRY privilege window.
//
// data_path.sv:1303-1334 (TRAP_PRIV_FETCH, no synthesis hook, set in ZERO wraps):
//   "A trap redirects the PC to xtvec at MEM, but current_priv_mode only rises to the
//    target privilege when the trap COMMITS. Without a term here the handler's FIRST
//    fetch is access-checked with the stale (lower) privilege."
// Built without the flag:  assign immu_priv_eff = immu_priv_pretrap;   // stale priv
// and that feeds  immu(... .PrivilegeModeW(immu_priv_eff) ...)
//
// Silicon signature (out_dfafix, 5/5): cause=1, epc==badaddr==handle_exception+0x0,
// SPP=1, ra in userspace. The sibling windows are FIXED: SRET_PRIV_FETCH (44 wraps),
// MRET_PRIV_FETCH_FIX (1 wrap). Trap entry is the untreated third case.
//
// CONSTRUCTION: the handler sits on a SUPERVISOR-ONLY page (PTE U=0, like kernel text)
// reached through the HIGH alias L2[510]; U-mode code runs on the identity megapage
// L2[2] with U=1. A trap from U redirects to stvec on the U=0 page:
//   checked as S (correct) -> allowed;  checked as U (stale) -> DENIED -> spurious fault.
// ACT never covers this: it enters U via mret, never TRAPS FROM U.
//
// x18 stage  x19 iters  x20 S-handler entries  x21 M-capture count  x22 first mcause
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        // M-mode catch-all: any fault that escapes to M lands here
        la      t0, m_catch
        csrw    mtvec, t0
        // PMP: permissive TOR over DRAM so PMP is NOT the discriminator (isolate the PTE U bit)
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        // delegate ecall-from-U (cause 8) to S so the trap targets S-mode
        li      t0, 0x100
        csrw    medeleg, t0
        // Sv39 root @0x80100000
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        // L2[2]   : identity 1GiB, U=1  (0xFF = V R W X U G A D)  -> U-mode code runs here
        li      t2, 0x200000FF
        addi    t1, t0, 16
        sd      t2, 0(t1)
        // L2[510] : SAME 1GiB, U=0  (0xEF = V R W X G A D)  -> SUPERVISOR-ONLY alias
        li      t2, 0x200000EF
        li      t1, 4080
        add     t1, t0, t1
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 2
        // stvec = HIGH (supervisor-only) alias of s_handler
        la      t0, s_handler
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0xFFFFFFFF80000000
        add     t0, t0, t1
        csrw    stvec, t0
        li      x24, 200                // iterations
        // enter U-mode at u_code (identity, U=1)
        la      t0, u_code
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1             // MPP = U
        li      t1, 131072
        csrc    mstatus, t1
        li      x18, 3
        mret

// ---- U-mode: trap to S-mode repeatedly ----
        .align  6
u_code:
        li      x18, 4
u_loop:
        ecall                           // cause 8, delegated -> S-mode at stvec (U=0 page)
        addi    x19, x19, 1
        blt     x19, x24, u_loop
        li      x18, 99
        // done: drop to M via an undelegated ecall-ish path -> use a plain ecall with
        // medeleg cleared is not possible from U; just spin and let the TB time out is bad,
        // so signal completion by trapping to M with an illegal instruction.
        .word   0

// ---- S-mode handler on the SUPERVISOR-ONLY high page ----
        .align  6
s_handler:
        addi    x20, x20, 1             // count successful handler entries
        csrr    t0, sepc
        addi    t0, t0, 4               // skip the ecall
        csrw    sepc, t0
        sret

// ---- M-mode catch-all: records anything that escaped to M ----
        .align  6
m_catch:
        addi    x21, x21, 1
        bnez    x22, mc_skip
        csrr    x22, mcause             // first escaped cause
mc_skip:
        li      x18, 98
        ecall                           // terminate the TB

        .section .data
        .align  6
pool:   .dword 0
