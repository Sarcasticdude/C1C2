// iaf_buserr.S -- reproduce the SPURIOUS instruction access fault that kills Linux at
// handle_exception+0x0, using a realistic injected DDR condition.
//
// MECHANISM UNDER TEST (data_path.sv:1597, the live path since IFAULT_DELIVER_FIX is set):
//   af_if1_raw = ((instr_access_fault_if & ~sel_hptw)
//               | icache_fetch_err_i                     <-- NO address qualification
//               | (hptw_instr_access_fault & iwalk_pc_match)) & ~ifault_settle;
// icache_fetch_err_i is the CVW I$ inport_error_o (rv64imac_top.sv:1168) = read_error_q from
// l2_cache_outport.sv:1129, i.e. the L2 read watchdog GIVING UP (L2_OUTPORT_WDOG_TIMEOUT 4096).
// The I$ errors on the line IT was fetching -- possibly a run-ahead / wrong-path fetch -- and
// the fault is pinned on whatever PC IF1 holds when it arrives. The other two terms are
// qualified (~sel_hptw, iwalk_pc_match); this one is not.
//
// WHY A STALL IS THE REALISTIC INJECTION: 4096 cycles is far beyond any real DDR2 refresh
// (~12 cyc every ~635 cyc @81MHz), so a merely slow read never trips the watchdog. What the
// watchdog exists for is a LOST/wedged read response (axi_mig_id_adapter.sv:377 "AR_WAIT_R
// recovery timeout"). +ddr_rstall_cyc beyond the timeout models exactly that: a response that
// does not come back in time, so the L2 gives up and synthesises a bus error.
//
// WHY THIS TEST IS DECISIVE: every instruction executed here is legal, mapped with X
// permission, and inside the PMP-permitted window. A correct machine can NEVER raise
// mcause=1 (instruction access fault) on it. So any cause-1 fault counted below is spurious
// by construction -- no golden model or address bookkeeping needed.
//
// The handler RETRIES (leaves mepc alone) rather than skipping: if the fault is spurious the
// retry succeeds and the program makes progress, which is itself proof the address was fine.
//
// x18 stage x19 iters x20 SPURIOUS-IAF-COUNT x21 first bad mepc x22 other-fault count
// x23 first other mcause x24 iter limit x25 mtval of first IAF
// x13 sweep base  x14 sweep offset  x15-x17,x26,x27 scratch (NOT t0-t3: t3==x28)
        .option norvc
        .section .text
        .globl _start
_start:
        li      x18, 1
        li      x19, 0
        li      x20, 0
        li      x21, 0
        li      x22, 0
        li      x23, 0
        li      x25, 0
        la      t0, m_handler
        csrw    mtvec, t0
        // PMP: TOR 0x80000000..0x88000000 XWR -- ALL of this test's code and data is inside
        li      t0, 0x20000000
        csrw    pmpaddr0, t0
        li      t0, 0x22000000
        csrw    pmpaddr1, t0
        li      t0, 0x0F00
        csrw    pmpcfg0, t0
        // page tables: identity 1 GiB at L2[2], V R W X G A D, U=0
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
        li      x24, 400
        li      x13, 0x80200000         // data sweep base (x13: not a t-reg alias)
        li      x14, 0                  // data sweep offset
        li      t1, 6144
        csrc    mstatus, t1
        li      t1, 2048                // MPP = S
        csrs    mstatus, t1
        li      t1, 0x120000
        csrc    mstatus, t1
        la      t0, sloop
        csrw    mepc, t0
        li      x18, 3
        mret

sloop:
        li      x18, 4
loop:
        // --- data traffic: sweep far enough to miss the D$ every time, so the AXI read
        // --- queue stays busy and the injected stall lands on real refills.
        add     x15, x13, x14
        ld      x16, 0(x15)
        ld      x17, 64(x15)
        ld      x26, 128(x15)
        addi    x14, x14, 256
        li      x27, 0x40000
        blt     x14, x27, no_wrap
        li      x14, 0
no_wrap:
        // --- instruction traffic: jump across a multi-KiB footprint so the I$ refills
        // --- constantly and run-ahead fetches are in flight at each redirect.
        jal     x0, far1
back1:
        jal     x0, far2
back2:
        jal     x0, far3
back3:
        addi    x19, x19, 1
        blt     x19, x24, loop
        li      x18, 99
        ecall

        .space 2048
far1:   nop
        nop
        jal     x0, back1
        .space 2048
far2:   nop
        nop
        jal     x0, back2
        .space 2048
far3:   nop
        nop
        jal     x0, back3

// M-mode handler. Every PC in this program is legal/mapped/PMP-permitted, so mcause==1 is
// ALWAYS spurious. RETRY (do not advance mepc) -- a spurious fault clears on retry.
m_handler:
        csrr    t0, mcause
        li      t1, 1                   // instruction access fault
        bne     t0, t1, mh_other
        addi    x20, x20, 1
        bnez    x21, mh_cap
        csrr    t2, mepc
        mv      x21, t2                 // first spurious IAF PC
        csrr    t2, mtval
        mv      x25, t2
mh_cap:
        li      t1, 200                 // don't spin forever if it is persistent
        blt     x20, t1, mh_retry
        li      x18, 98
        ecall
mh_retry:
        mret                            // mepc unchanged: retry the same fetch
mh_other:
        addi    x22, x22, 1
        bnez    x23, mh_o2
        mv      x23, t0
mh_o2:  csrr    t2, mepc
        addi    t2, t2, 4
        csrw    mepc, t2
        mret
