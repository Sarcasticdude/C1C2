// mw.S -- RECOVERED 2026-09-25 by disassembling the orphan mw.bin.
//
// mw.bin had no source anywhere in the tree or in git history, and it aborts the
// directed suite (SVA a_exc_entry_unsafe with --assert; an endless instruction-access-
// fault loop without it), so it looked like a failure while being undebuggable.
// This file is a byte-exact reconstruction -- `make` it and diff against mw.bin.
//
// What the test does: 200 iterations of  M-mode -> MRET into S-mode -> illegal
// instruction (0x0000) -> trap back to M-mode -> repeat.  Sv39 is enabled with a
// hand-built root table at PA 0x80100000 holding two 1 GiB megapage leaves:
//   index   2 (VA 0x0000_0000_8000_0000) -> PA 0x8000_0000   (identity)
//   index 510 (VA 0xFFFF_FFFF_8000_0000) -> PA 0x8000_0000   (high half / kernel alias)
// PMP entry 1 is TOR over [0x8000_0000, 0x8800_0000) with X+W+R; entry 0 is OFF.
//
// NOTE the dead arithmetic at `s_entry` setup: t0 -= 0x80000000 then a1 = t0 + 0x80000000,
// which cancels, so mepc ends up at the LOW alias 0x80000108 and the index-510 high-half
// mapping is never actually exercised by the MRET. That is almost certainly not what the
// original author intended -- see MW_RECOVERED.md.
//
// x18 stage (3=satp on, 4=loop armed, 7=done)   x19 S-mode entries taken
// x20 first UNEXPECTED mcause   x21 its mtval   x22 unexpected-trap count   x23 reached S
        .section .text
        .globl _start
        .option norvc
_start:
        li      s2, 0                   // x18 stage
        li      s3, 0                   // x19 S-mode entry count
        li      s4, 0                   // x20 first unexpected mcause
        li      s5, 0                   // x21 its mtval
        li      s6, 0                   // x22 unexpected-trap count
        li      s7, 0                   // x23 reached S-mode
        auipc   t0, 0x0
        addi    t0, t0, 252             // = m_handler
        csrw    mtvec, t0

        // ---- PMP: entry 0 OFF, entry 1 TOR over [0x80000000, 0x88000000) X+W+R ----
        lui     t0, 0x20000             // 0x80000000 >> 2
        csrw    pmpaddr0, t0
        lui     t0, 0x22000             // 0x88000000 >> 2
        csrw    pmpaddr1, t0
        lui     t0, 0x1
        addiw   t0, t0, -256            // 0x00000f00 -> cfg0=OFF, cfg1=TOR|X|W|R
        csrw    pmpcfg0, t0

        // ---- build the Sv39 root page table at PA 0x80100000 ----
        lui     t0, 0x1
        addiw   t0, t0, -2047           // 0x801
        slli    t0, t0, 0x14            // 0x80100000 = root table PA
        mv      t1, t0
        li      t2, 512                 // 512 entries x 8 B = one 4 KiB page
pt_clear:
        sd      zero, 0(t1)
        addi    t1, t1, 8
        addi    t2, t2, -1
        bnez    t2, pt_clear

        lui     t2, 0x20000
        addiw   t2, t2, 239             // PTE 0x200000ef: PPN=0x80000, V R W X G A D
        addi    t1, t0, 16              // root[2]   -> VA 0x0000000080000000 (identity)
        sd      t2, 0(t1)
        lui     t1, 0x1
        addiw   t1, t1, -16             // 0xff0
        add     t1, t0, t1              // root[510] -> VA 0xffffffff80000000 (high half)
        sd      t2, 0(t1)

        // ---- satp = Sv39 | PPN 0x80100 ----
        addiw   t1, zero, -1
        slli    t1, t1, 0x2c
        addi    t1, t1, 1
        slli    t1, t1, 0x13
        addi    t1, t1, 256             // 0x8000000000080100
        csrw    satp, t1
        sfence.vma
        li      s2, 3

        // ---- compute the MRET target ----
        auipc   t0, 0x0
        addi    t0, t0, 100             // = s_entry
        addiw   t1, zero, 1
        slli    t1, t1, 0x1f            // 0x80000000
        sub     t0, t0, t1              // ... subtract it ...
        lui     t1, 0x80000
        add     a1, t0, t1              // ... and add it straight back (see NOTE above)
        li      a2, 200                 // iteration budget
        li      s2, 4

loop_top:
        csrw    mepc, a1
        lui     t1, 0x2
        addiw   t1, t1, -2048           // 0x1800 = MPP mask
        csrc    mstatus, t1             // MPP = 00
        lui     t1, 0x1
        addiw   t1, t1, -2048           // 0x800
        csrs    mstatus, t1             // MPP = 01 (S)
        lui     t1, 0x20
        csrc    mstatus, t1             // clear SPIE
        addiw   t0, zero, -1
        slli    t0, t0, 0x3f
        addi    t0, t0, -1              // 0x7fffffffffffffff
        li      t2, 3
        div     t0, t0, t2              // two long-latency ops in flight across the MRET
        div     t0, t0, t2
        mret

s_entry:                                // runs in S-mode under Sv39
        li      s7, 1
        addi    s3, s3, 1
        .2byte  0x0000                  // illegal instruction -> trap back to M
        .2byte  0x0000

m_handler:
        csrr    t0, mcause
        li      t1, 2                   // 2 = illegal instruction, the expected cause
        beq     t0, t1, h_cont
        addi    s6, s6, 1               // anything else is unexpected
        bnez    s4, h_cont
        mv      s4, t0
        csrr    s5, mtval
h_cont:
        addi    a2, a2, -1
        beqz    a2, done
        auipc   t0, 0x0
        addi    t0, t0, -112            // = loop_top
        csrw    mepc, t0
        lui     t1, 0x2
        addiw   t1, t1, -2048
        csrc    mstatus, t1             // MPP = 00
        lui     t1, 0x2
        addiw   t1, t1, -2048
        csrs    mstatus, t1             // MPP = 11 (M) -- re-arm for the next round
        mret
done:
        li      s2, 7
spin:   j       spin                    // the orphan's last word is 0x0000006f: jal x0,+0
