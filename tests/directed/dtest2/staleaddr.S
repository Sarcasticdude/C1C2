// staleaddr.S - can a load be translated with the PREVIOUS access's address?
//
// RTL condition (data_path.sv:2689 + :2654 + :3754):
//   .IEUAdrExtM(sel_hptw ? hptw_vaddr_stable
//                        : (dmmu_serve_mem ? mem_addr : hptw_idle_addr))
//   hptw_idle_addr = mem_addr_mem_virt_q          <-- the PREVIOUS access's VA
//   dmmu_serve_mem = memop_in_mem & ~precheck_done_q & ~precheck_fault_q
//                  & ~uncached_stall & ~dsettle & ~lsu_txn_busy
// dmmu_serve_mem DROPS as soon as the 2-cycle precheck completes. If a load's PA is
// sampled after that, the MMU is translating the PREVIOUS address -> the load returns
// the PREVIOUS location's data, with NO fault (that address is perfectly valid).
// That is the ld.so signature: a valid-looking word from the wrong place.
//
// Self-describing data: every dword holds its own address, so a wrong value NAMES the
// address it came from. If a load returns the address of the access just before it,
// that is the stale-substitution fingerprint.
//
// Each iteration walks a DIFFERENT page to keep the DTLB missing and the precheck /
// walk machinery churning, which is when dmmu_serve_mem toggles most.
//
// x18 stage  x19 loads checked  x20 addr loaded  x21 value got  x22 mismatches
// x23 1 if the bad value == the PREVIOUS access address (stale-substitution proof)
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
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0

        // Sv39 identity 1GiB so every VA==PA but translation is still ACTIVE
        li      t0, 0x80100000
        mv      t1, t0
        li      t2, 512
zl:     sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, zl
        li      t2, 0x200000EF
        addi    t1, t0, 16
        sd      t2, 0(t1)
        li      t1, 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      x18, 2

        // fill 2 MiB with self-describing data (each dword = its own address)
        li      a0, 0x81000000
        li      a1, 0x81040000          // 256 KiB fill (2 MiB timed out in the budget)
        mv      t0, a0
fill:   sd      t0, 0(t0)
        addi    t0, t0, 8
        blt     t0, a1, fill
        fence
        li      x18, 3

        // drop to S-mode (translation on, U=0 kernel-style pages)
        la      t0, s_body
        csrw    mepc, t0
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048
        csrs    mstatus, t1
        mret

        .align 12
s_body:
        li      a0, 0x81000000          // region base
        li      a2, 4096                // page stride
        li      a3, 2000                // iterations
        li      a4, 0                   // previous access address (for the fingerprint)
        mv      t3, a0
loop:
        // --- access 1: a STORE to page P (this becomes mem_addr_mem_virt_q)
        sd      t3, 0(t3)
        mv      a4, t3                  // remember the previous access address

        // --- access 2: a LOAD from a DIFFERENT page, one stride away.
        //     Different page => DTLB miss => walk => dmmu_serve_mem churns.
        add     t4, t3, a2
        li      t5, 0x81040000
        blt     t4, t5, ok_range
        li      t4, 0x81000000
ok_range:
        ld      t0, 0(t4)               // must return t4 (self-describing)
        beq     t0, t4, good
        addi    x22, x22, 1
        bnez    x20, good
        mv      x20, t4                 // the address we asked for
        mv      x21, t0                 // the value we actually got
        beq     t0, a4, stale_hit       // did we get the PREVIOUS access's address?
        j       good
stale_hit:
        li      x23, 1                  // STALE-ADDRESS SUBSTITUTION CONFIRMED
good:
        addi    x19, x19, 1
        add     t3, t3, a2              // next page
        li      t5, 0x81040000
        blt     t3, t5, no_wrap
        li      t3, 0x81000000
        addi    t3, t3, 8               // shift so we sweep offsets too
no_wrap:
        addi    a3, a3, -1
        bnez    a3, loop
        li      x18, 7
        j       endspin
m_handler:
        csrr    x20, mcause
        csrr    x21, mtval
        li      x18, 9
endspin:
        j       endspin
