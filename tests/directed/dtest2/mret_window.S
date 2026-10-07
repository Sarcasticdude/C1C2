// mret_window.S - target the mret privilege-vs-fetch window DERIVED FROM THE RTL,
// not from the symptom.
//
// Condition (data_path.sv:1084-1098 + tlbcontrol.sv:67):
//   Translate = (SATP_MODE != NO_TRANSLATE) & (EffectivePrivilegeModeW != M_MODE) & ...
//   The mret PC redirect fires at MEM (trap_mret_mem); current_priv_mode updates at
//   COMMIT (csr_file.sv:349), >=1 cycle later. While commit lags, the fetch of mepc is
//   translated with priv still == M -> Translate=0 -> the RAW 56-bit VA goes to the PMA
//   checker -> no PMA region -> instruction access fault.
//   Masked when mepc is identity-mapped (VA==PA still hits a valid region); only bites a
//   TRANSLATED HIGH kernel VA.  MRET_PRIV_FETCH_FIX (OFF in every wrap) is the fix.
//
// Why my earlier mret_pmp.S could not fail: a clean instruction stream commits the mret
// immediately, so the fetch already saw S. THIS test puts a long-latency DIV in flight
// just before the mret, so in-order commit holds the mret back while its MEM-stage
// redirect has already fired -- opening the window.
//
// x18 stage  x19 iterations  x20 mcause  x21 mtval  x22 fault count  x23 reached-target
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 0
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        la      t0, m_handler
        csrw    mtvec, t0
        li      t0, 0x20000000          // PMP TOR over DRAM only (PMP_G=3 -> no NAPOT)
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0

        // Sv39: L2[2] identity 1GiB, L2[510] high-VA alias of the same 1GiB
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF
        addi    t1, t0, 16              // L2[2]  -> VA 0x80000000
        sd      t2, 0(t1)
        li      t1, 4080                // L2[510] -> VA 0xFFFFFFFF80000000
        add     t1, t0, t1
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 3

        // high VA of s_target (translated, NOT identity -> the unmasked case)
        la      t0, s_target
        li      t1, 0x80000000
        sub     t0, t0, t1
        li      t1, 0xFFFFFFFF80000000
        add     a1, t0, t1              // a1 = high VA target, kept across iterations
        li      a2, 200                 // iterations
        li      x18, 4
iter:
        csrw    mepc, a1
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 131072
        csrc    mstatus, t1

        // ---- open the window: a long-latency divide still in flight, so in-order
        // ---- commit holds the mret back after its MEM-stage redirect has fired
        li      t0, 0x7FFFFFFFFFFFFFFF
        li      t2, 3
        div     t0, t0, t2
        div     t0, t0, t2
        mret                            // redirect at MEM; commit waits behind the divs

s_target:                               // reached only if translation was correct
        li      x23, 1
        addi    x19, x19, 1
        // back to M. NO ecall -- the TB terminates the sim on the first ecall_mem
        // (this bit me three times); an illegal instruction traps to M with cause=2
        // because medeleg is left at 0 in this test.
        .word   0x00000000              // illegal -> cause 2 -> m_handler
m_handler:
        csrr    t0, mcause
        li      t1, 2                   // illegal instr from S = expected round-trip
        beq     t0, t1, m_next
        addi    x22, x22, 1
        bnez    x20, m_next
        mv      x20, t0                 // FAULT: record cause (1 = instr access fault)
        csrr    x21, mtval
m_next:
        addi    a2, a2, -1
        beqz    a2, m_done
        la      t0, iter
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 6144                // MPP = M so we resume in M-mode at iter
        csrs    mstatus, t1
        mret
m_done:
        li      x18, 7
spin:   j       spin
