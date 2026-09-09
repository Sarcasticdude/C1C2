# fdt_magic_chunk.S
# ============================================================================
# Reproduces (or refutes) the SILICON fetch-corruption observed on 2026-06-15:
# in early Linux boot, fetching fdt_check_header's instruction at VA 0x809bea82
# returned 0x715d171b instead of the correct 0x0107171b (slliw a4,a4,0x10) ->
# illegal-instruction trap storm. Memory was verified correct; the FETCH was wrong.
#
# This test executes the EXACT fdt_check_header magic-check instruction sequence
# (copied byte-for-byte from vmlinux), fetched through the I-MMU + icache from
# DRAM under Sv39 (same as the kernel), and checks the assembled magic.
#
#   gp=1  chunk fetched+executed correctly, a4 == 0xffffffffd00dfeed  -> NO repro
#         (=> the instruction sequence is functionally correct; the silicon
#            corruption is NOT a functional RTL bug — it is real-MIG/CDC/timing)
#   gp=5  ILLEGAL INSTRUCTION (mcause=2) -> REPRODUCED the fetch corruption in sim
#   gp=3  wrong magic computed -> data/execution corruption reproduced
#   gp=4  other unexpected trap (cause in t6)
#
# Sv39: ROOT @0x80021000 (satp PPN=0x80021), L1[0]=2MB megapage RWX -> PA 0x80000000
# (maps code @0x80000000 and the fake-FDT scratch @0x80020000 to high-half VAs).
# ============================================================================
.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    li      gp, 0
    la      t0, mbuild
    csrw    mepc, t0
    mret
mbuild:
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0
    li      a1, 0x80022000
    li      t1, 0x20008801          # root[510] -> L1
    li      a3, 0x80021ff0
    sd      t1, 0(a3)
    li      t1, 0x200000ef          # L1[0] = 2MB megapage RWX -> PA 0x80000000
    sd      t1, 0x000(a1)
    # write the fake FDT magic bytes (big-endian 0xd0 0x0d 0xfe 0xed) at PA 0x80020000
    li      t0, 0x80020000
    li      t1, 0xedfe0dd0          # LE word -> bytes d0,0d,fe,ed at [0..3]
    sw      t1, 0(t0)
    fence
    sfence.vma
    li      t0, 0x8000000000080021
    csrw    satp, t0
    sfence.vma
    li      t0, 0x800               # MPP=S
    csrw    mstatus, t0
    la      t0, smode_entry
    li      t1, 0xffffffff80000000
    or      t0, t0, t1
    csrw    mepc, t0
    li      gp, 2
    mret
smode_entry:
    li      a0, 0xffffffff80020000  # fake FDT (high-half VA of 0x80020000)
    # ====== EXACT fdt_check_header magic chunk (vmlinux 0x809bea72..0x809bea98) ======
    lbu     a4,1(a0)
    lbu     a2,0(a0)
    lbu     a1,3(a0)
    lbu     a3,2(a0)
    slliw   a4,a4,0x10              # <-- 0x0107171b : the instruction that corrupted on silicon
    slliw   a2,a2,0x18
    or      a4,a4,a2
    slliw   a3,a3,0x8
    or      a4,a4,a1
    or      a4,a4,a3
    sext.w  a4,a4
    # ====== end chunk ; a4 should now be the FDT magic ======
    li      t0, 0xffffffffd00dfeed  # expected sext.w(0xd00dfeed)
    bne     a4, t0, fail_magic
    li      gp, 1
    ecall
fail_magic:
    li      gp, 3
    ecall
.align 2
mtvec_handler:
    csrr    t6, mcause
    li      t5, 2
    bne     t6, t5, other_trap
    li      gp, 5                   # ILLEGAL INSTRUCTION -> reproduced the fetch corruption
    ecall
other_trap:
    li      gp, 4
    ecall
