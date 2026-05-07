# A3 — HADE=0: PTE.A=0 must page-fault on first access
#
# Companion to A2. Same PT setup but with menvcfg.ADUE explicitly cleared.
# Per Privileged spec the HPTW may either (a) HW-update A or (b) raise a
# page fault when A=0 and HADE=0. This implementation has chosen (b)
# (the path checked here); kernels that build PTEs without A=1 and
# without setting HADE first will get faults instead of silent updates.
#
# Pass: gp=1 set by mtvec_handler after observing scause=12 (instruction
# page fault) on the very first S-mode fetch.
#
# fail ids:
#   gp=2  S-mode payload ran (no fault) — HADE-off still updated silently.
#   gp=3  trap fired but mcause wasn't 12 (instruction page fault).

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
    # ---------------- PMP allow-all ---------------------------------
    li      t0, -1
    csrw    pmpaddr0, t0
    li      t0, 0x1F
    csrw    pmpcfg0, t0

    # ---------------- Sv39 root PT, A=0, D=0 -----------------------
    li      t0, 0x80008000
    li      t1, 0x2000000F          # V|R|W|X, A=0, D=0
    sd      t1, 16(t0)

    # ---------------- Explicitly clear menvcfg.ADUE ----------------
    li      t1, 1
    slli    t1, t1, 61
    csrc    menvcfg, t1

    # ---------------- satp + sfence.vma ----------------------------
    li      t0, 0x8000000000080008
    csrw    satp, t0
    sfence.vma

    # ---------------- mret to S-mode (expect fault) ----------------
    li      t0, 0x800
    csrw    mstatus, t0
    la      t0, smode_payload
    csrw    mepc, t0
    mret

# ====================================================================
# S-mode payload — should NOT execute. First fetch hits PTE.A=0, HADE=0,
# walker raises instruction-page-fault, traps to mtvec_handler.
# ====================================================================
smode_payload:
    li      gp, 2                   # FAIL: payload ran (no fault)
    ecall

# ====================================================================
# M-mode trap handler — expected target with mcause=12.
# ====================================================================
.align 2
mtvec_handler:
    csrr    t0, mcause
    li      t1, 12                  # INSTRUCTION_PAGE_FAULT
    beq     t0, t1, pass_path
    li      gp, 3                   # wrong cause
    ecall
pass_path:
    li      gp, 1                   # PASS
    ecall                           # M-mode ecall — TB exits on first ecall_mem
