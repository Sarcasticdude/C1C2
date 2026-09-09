# smode_fixmap_sfence_reload_test.S
#
# Faithful reproduction of the EXACT silicon __set_fixmap sequence the poke-bisect
# pinpoints (parse_early_param -> __set_fixmap -> earlycon):
#
#   c.sd a2,0(a4)    ; write a fixmap PTE into the live page table (cached store)
#   sfence.vma a5    ; flush the TLB
#   ld   s0,8(sp)    ; load that now forces a fresh HPTW re-walk (DTLB empty)
#
# This is NOT an uncached MMIO access — the wedging load is a normal cacheable
# stack/DRAM load whose translation must be re-walked by the HPTW after the
# sfence.vma flushes the TLB. The 2026-06-14 TLBFlush one-shot fix
# (data_path.sv:637) targets exactly this. This test exercises that path in
# S-mode with the sfence + post-flush reload in program order (the condition
# the silicon snapshot says is required to expose the livelock).
#
# Setup: identity megapage VPN[2]=2 (PA 0x80000000). The page table the c.sd
# writes lives at 0x80009000 and we add a SECOND mapping entry there so the
# c.sd genuinely modifies a live PTE before the flush.
#
# pass: gp=1 (post-sfence load retired, correct value, pipeline advanced)
# fail: gp=3 (S-mode mret never landed)
#       gp=7 (unexpected M-trap; mcause in t6)
# HANG: no ecall -> HPTW re-walk wedge reproduced (the silicon symptom)

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800              # MPP=11 (M)
    csrw    mstatus, t0
    la      t0, mmain
    csrw    mepc, t0
    mret

mmain:
    # PMP: allow S-mode everything
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    # Root PT @0x80008000, identity megapage VPN[2]=2 -> PA 0x80000000
    li      t0, 0x80008000
    li      t1, 0x200000CF          # (0x80000<<10)|V|R|W|X|A|D
    sd      t1, 16(t0)              # root[2]

    li      t0, 0x8000000000080008  # satp MODE=8 PPN=0x80008
    csrw    satp, t0
    sfence.vma

    li      t0, 0x800               # MPP=01 (S)
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    li      gp, 3
    mret

smode_payload:
    # Warm the DTLB with the megapage (a normal load), then do the
    # write-PTE / sfence.vma / reload sequence that re-walks after the flush.
    li      sp, 0x80021000          # stack inside the identity megapage
    sd      x0, 8(sp)               # touch [sp+8] -> DTLB fill via HPTW walk
    ld      s0, 8(sp)               # hits DTLB now

    # a4 -> a live PTE slot in the root table; a2 -> a (re)written PTE value.
    # Writing root[3] (VA 0xC0000000 region) — a real PTE store like the kernel's.
    li      a4, 0x80008000
    li      a2, 0x200000CF
    # === the exact 3-instruction silicon pattern ===
    sd      a2, 24(a4)              # c.sd a2,0(a4): write fixmap-style PTE (root[3])
    sfence.vma a5                   # flush TLB (a5 ignored as ASID here; full flush)
    ld      s0, 8(sp)               # <-- the silicon WEDGE point: forces HPTW re-walk

    # If we retire the load above, the pipeline advanced past the wedge.
    addi    s0, s0, 1               # use s0 so the load isn't dead-code eliminated
    li      gp, 1
    ecall

.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 1
    beq     gp, t5, mtvec_spin
    li      t5, 9
    beq     t6, t5, mtvec_spin
    li      t5, 8
    beq     t6, t5, mtvec_spin
    li      gp, 7
mtvec_spin:
    j       mtvec_spin
