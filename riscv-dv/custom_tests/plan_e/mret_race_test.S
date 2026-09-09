# =============================================================================
# mret_race_test.S  — DIRECTED mret M->S privilege/translate-race discriminator
# =============================================================================
# GOAL: decide whether the "first instruction-fetch / data-access after an
# mret M->S is done BARE (untranslated) because priv_lvl still reads M for a
# cycle" race (csr_file.sv:397 commit-stage priv update vs MEM-stage PC
# redirect; tlbcontrol.sv:67 Translate gate) is a REAL RTL bug that silicon
# exhibits, or only a zero-delay Verilator artifact.
#
# Built TWICE from this ONE source (the test core is byte-identical; only the
# self-report epilogue differs):
#   * SILICON  (gcc -DSILICON, link 0x80000000, raw-UART self-report) — runs in
#     M-mode from reset (NO OpenSBI), so it can itself execute the mret M->S.
#   * SIM      (plan_e runner, no -DSILICON, link 0x80000000, reports via gp/x3)
#     — runs on Verilator with +define+MRET_PRIV_DBG so the CSR_RACE/IMMU_RACE
#     probes dump the priv-vs-Translate cycle relationship.
#
# WHY HIGH (kernel-style) VAs, not identity:  the existing
# mret_to_smode_walk_test.S maps VA==PA (identity gigapage), so even if the
# post-mret access is done BARE the truncated PA equals the real PA -> the race
# is MASKED (always passes).  This test puts the S-mode code page AND data page
# at a HIGH kernel-linear VA (0xffffffc8_8030_0000 window -> PA 0x8030_0000),
# exactly like the kernel's 0xffffffff80xxxxxx linear map.  If a post-mret
# access is BARE, the VA truncates to a PA OUTSIDE DDR (0x8000_0000..0x8800_0000)
# -> InstrAccessFault (fetch) / LoadAccessFault (data) — the SAME signature as
# the boot wedge at 0xffffffff80009158 -> PA 0xffffff80009158.
#
# THE LOOP (the boot's exact ecall-return motion, repeated):
#   M sets up Sv39 + PMP, copies a tiny PIC stub to PA 0x80300000, writes a
#   high-bit sentinel to PA 0x80301000, then:
#     M: mret M->S  (mepc = STUB_VA, MPP=S)   <-- the racy transition
#     S: [fetch stub @ STUB_VA]  (fetch-race target)
#        ld t0, 0(s1)  via DATA_VA            (data-race target)
#        csrr t4, mhartid   -> IllegalInstr (mcause=2) -> trap back to M
#           (reading an M-only CSR in S is illegal: csr_file.sv:1088. This is the
#            loop-back; it is NOT ecall, so the Verilator TB does not end the test
#            on it — the TB ends only on ecall_mem, tb_mig_top.sv:2840.)
#     M handler dispatches on mcause:
#        2  (IllegalInstr from csrr) = clean loop-back: verify t0==sentinel, then
#           either re-arm+mret again (next iter) or report PASS at N iters.
#        1/12 (Instr Access/Page Fault) = FETCH race fired   (report mepc/mtval)
#        5/13 (Load Access/Page Fault)  = DATA  race fired    (report mtval)
#        t0 != sentinel on loop-back    = DATA read returned WRONG value.
#   Each iteration alternates cold (sfence.vma+fence.i before mret, mimicking the
#   boot's cold post-trap fetch) vs warm, and rotates 0/2/4/6 nop padding to vary
#   the mret pipeline alignment and maximise hitting a marginal timing window on
#   silicon.
#
# RESULT CODES (gp/x3 for SIM; UART strings for SILICON):
#   gp=1 PASS (all iters: fetch+data translated correctly)
#   gp=2 FETCH fault (post-mret instruction fetch went BARE -> out-of-DDR)
#   gp=3 DATA value MISMATCH (load returned wrong data)
#   gp=4 DATA fault (post-mret load went BARE -> out-of-DDR)
#   gp=5 UNEXPECTED mcause
# =============================================================================

# ---- physical layout ----
.equ PA_ROOT,    0x80280000      # Sv39 root (level 2)
.equ PA_LIN_L1,  0x80281000      # level 1 for the high window
.equ PA_LIN_L0,  0x80282000      # level 0 (64 x 4KB leaves)
.equ PA_STUB,    0x80300000      # S-mode stub code page (page 0 of window)
.equ PA_DATA,    0x80301000      # sentinel data page    (page 1 of window)
.equ SATP_SV39,  0x8000000000080280   # MODE=8 | rootPPN(0x80280)

# ---- high (kernel-linear-style) VAs (canonical Sv39, idx2=290/idx1=1/idx0=256..) ----
.equ STUB_VA,    0xffffffc880300000   # -> PA 0x80300000  (post-mret fetch target)
.equ DATA_VA,    0xffffffc880301000   # -> PA 0x80301000  (post-mret load target)
.equ SENTINEL,   0xffffffff8badf00d   # high-bit-set 64-bit sentinel

# ---- Sv39 PTE bits ----
.equ PTE_V, 0x01
.equ PK,    0xEF                  # V R W X A D G  (leaf, kernel, global)

.equ LIN_IDX2, 290
.equ LIN_IDX1, 1
.equ LIN_IDX0, 256
.equ ID_IDX2,  2                  # identity gigapage VA 0x80000000 -> root[2]

#ifdef SILICON
.equ N_ITERS, 100000
#else
.equ N_ITERS, 64
#endif

# ---- UART (ns16550a @0x20000000, reg-shift 2 — see hello_uart.S) ----
.equ UART,  0x20000000
.equ U_THR, 0x00
.equ U_DLL, 0x00
.equ U_DLM, 0x04
.equ U_FCR, 0x08
.equ U_LCR, 0x0C
.equ U_LSR, 0x14

.section .text
.globl _start
_start:
    li   sp, 0x80400000
    la   t0, mtrap
    csrw mtvec, t0

#ifdef SILICON
    # ---- raw UART init (divisor 11 -> 57600 @ /8 core clk) ----
    li   t0, UART
    li   t1, 0x83
    sw   t1, U_LCR(t0)
    li   t1, 11
    sw   t1, U_DLL(t0)
    sw   zero, U_DLM(t0)
    li   t1, 0x03
    sw   t1, U_LCR(t0)
    li   t1, 0x07
    sw   t1, U_FCR(t0)
    la   a1, str_hdr
    jal  ra, uart_puts
#endif

    # ---- PMP: allow S-mode full access (NAPOT, RWX, whole space) ----
    li   t0, -1
    csrw pmpaddr0, t0
    li   t0, 0x1F
    csrw pmpcfg0, t0

    call build_pagetables

    # ---- copy the PIC stub to PA_STUB ----
    la   a0, stub_start
    li   a1, PA_STUB
    la   a2, stub_end
1:  lbu  a3, 0(a0)
    sb   a3, 0(a1)
    addi a0, a0, 1
    addi a1, a1, 1
    blt  a0, a2, 1b
    fence
    fence.i

    # ---- write sentinel to PA_DATA ----
    li   t0, PA_DATA
    li   t1, SENTINEL
    sd   t1, 0(t0)
    fence

    # ---- enable Sv39 ----
    li   t0, SATP_SV39
    csrw satp, t0
    sfence.vma
    fence.i

    # ---- preload race registers (survive mret M->S; GPRs are not cleared) ----
    li   s1, DATA_VA
    li   s2, SENTINEL
    li   s3, 0                    # iteration counter
    li   s5, N_ITERS
    li   s6, STUB_VA

    # fall into the arm+mret path (first mret is the COLD M->S into a high VA)

arm_and_mret:
    # alternate cold (flush I$ + TLB) vs warm to span both fetch-latency regimes
    andi t3, s3, 1
    beqz t3, 1f
    sfence.vma
    fence.i
1:
    # rotate 0/2/4/6 nop padding to vary the mret pipeline alignment
    andi t3, s3, 6
2:  beqz t3, 3f
    addi t3, t3, -1
    nop
    j    2b
3:
    li   t2, 0x800               # MPP=S (return to S-mode), MPIE/etc cleared
    csrw mstatus, t2
    csrw mepc, s6                # mepc = STUB_VA (high VA)
    mret                         # <<< M->S : the race window is the next fetch

# =============================================================================
# M-mode trap handler.  Reached via: csrr-mhartid loop-back (mcause=2), or a
# race fault (1/12 fetch, 5/13 data).  Never via ecall during the loop.
# =============================================================================
.align 2
mtrap:
    csrr a4, mcause
    li   a5, 2
    beq  a4, a5, m_loopback      # IllegalInstr (csrr mhartid in S) = loop-back
    li   a5, 1
    beq  a4, a5, m_fetch_fault   # InstrAccessFault
    li   a5, 12
    beq  a4, a5, m_fetch_fault   # InstrPageFault
    li   a5, 5
    beq  a4, a5, m_data_fault    # LoadAccessFault
    li   a5, 13
    beq  a4, a5, m_data_fault    # LoadPageFault
    j    m_unexpected

m_loopback:
    # S-mode ran fetch(stub)+ld cleanly. Validate the loaded value (t0).
    bne  t0, s2, m_data_mismatch
    addi s3, s3, 1
    blt  s3, s5, arm_and_mret
    j    m_pass

# ---------------------------------------------------------------------------
# Report epilogues
# ---------------------------------------------------------------------------
m_pass:
#ifdef SILICON
    la   a1, str_pass
    jal  ra, uart_puts
    mv   a0, s3
    jal  ra, uart_puthex
    la   a1, str_nl
    jal  ra, uart_puts
    la   a1, str_done
    jal  ra, uart_puts
9:  j    9b
#else
    li   gp, 1
    j    term_sim
#endif

m_fetch_fault:
#ifdef SILICON
    la   a1, str_fetch
    jal  ra, uart_puts
    la   a1, str_mepc ; jal ra, uart_puts ; csrr a0, mepc  ; jal ra, uart_puthex
    la   a1, str_mtv  ; jal ra, uart_puts ; csrr a0, mtval ; jal ra, uart_puthex
    la   a1, str_cau  ; jal ra, uart_puts ; csrr a0, mcause; jal ra, uart_puthex
    la   a1, str_it   ; jal ra, uart_puts ; mv  a0, s3     ; jal ra, uart_puthex
    la   a1, str_nl   ; jal ra, uart_puts
    la   a1, str_done ; jal ra, uart_puts
9:  j    9b
#else
    li   gp, 2
    j    term_sim
#endif

m_data_fault:
#ifdef SILICON
    la   a1, str_dfault
    jal  ra, uart_puts
    la   a1, str_mtv  ; jal ra, uart_puts ; csrr a0, mtval ; jal ra, uart_puthex
    la   a1, str_cau  ; jal ra, uart_puts ; csrr a0, mcause; jal ra, uart_puthex
    la   a1, str_it   ; jal ra, uart_puts ; mv  a0, s3     ; jal ra, uart_puthex
    la   a1, str_nl   ; jal ra, uart_puts
    la   a1, str_done ; jal ra, uart_puts
9:  j    9b
#else
    li   gp, 4
    j    term_sim
#endif

m_data_mismatch:
    mv   s4, t0                  # capture wrong value
#ifdef SILICON
    la   a1, str_mism
    jal  ra, uart_puts
    la   a1, str_exp  ; jal ra, uart_puts ; mv  a0, s2 ; jal ra, uart_puthex
    la   a1, str_got  ; jal ra, uart_puts ; mv  a0, s4 ; jal ra, uart_puthex
    la   a1, str_it   ; jal ra, uart_puts ; mv  a0, s3 ; jal ra, uart_puthex
    la   a1, str_nl   ; jal ra, uart_puts
    la   a1, str_done ; jal ra, uart_puts
9:  j    9b
#else
    li   gp, 3
    j    term_sim
#endif

m_unexpected:
#ifdef SILICON
    la   a1, str_unexp
    jal  ra, uart_puts
    la   a1, str_cau  ; jal ra, uart_puts ; csrr a0, mcause; jal ra, uart_puthex
    la   a1, str_mepc ; jal ra, uart_puts ; csrr a0, mepc  ; jal ra, uart_puthex
    la   a1, str_nl   ; jal ra, uart_puts
    la   a1, str_done ; jal ra, uart_puts
9:  j    9b
#else
    li   gp, 5
    j    term_sim
#endif

#ifndef SILICON
# SIM terminate: point mtvec at a spin so the terminating ECallM does not
# re-enter mtrap and clobber gp; the TB latches ecall_mem and finishes,
# dumping the reg file (gp/x3) with the correct verdict.
term_sim:
    la   t0, just_spin
    csrw mtvec, t0
    ecall
just_spin:
    j    just_spin
#endif

# =============================================================================
# build_pagetables — Sv39 tables by PHYSICAL address (M-mode, bare).
#   ROOT[2]   = identity 1GiB gigapage  -> PA 0x80000000 (defensive)
#   ROOT[290] -> LIN_L1 ; LIN_L1[1] -> LIN_L0 ; LIN_L0[256..319] = 64x4KB leaves
#               page p -> PA 0x80300000 + p*0x1000  (STUB=p0, DATA=p1)
# =============================================================================
build_pagetables:
    mv   s11, ra
    # zero ROOT, LIN_L1, LIN_L0
    li   a0, PA_ROOT
    li   a1, 3*4096
    li   a2, 0
bz0:
    sd   a2, 0(a0)
    addi a0, a0, 8
    addi a1, a1, -8
    bnez a1, bz0
    fence
    # ROOT[2] identity gigapage leaf -> PA 0x80000000
    li   a0, PA_ROOT
    li   a1, ID_IDX2
    slli a1, a1, 3
    add  a0, a0, a1
    li   a2, 0x80000000
    srli a2, a2, 12
    slli a2, a2, 10
    ori  a2, a2, PK
    sd   a2, 0(a0)
    # ROOT[290] -> LIN_L1 (table PTE)
    li   a0, PA_ROOT
    li   a1, LIN_IDX2
    slli a1, a1, 3
    add  a0, a0, a1
    li   a2, PA_LIN_L1
    srli a2, a2, 12
    slli a2, a2, 10
    ori  a2, a2, PTE_V
    sd   a2, 0(a0)
    # LIN_L1[1] -> LIN_L0 (table PTE)
    li   a0, PA_LIN_L1
    li   a1, LIN_IDX1
    slli a1, a1, 3
    add  a0, a0, a1
    li   a2, PA_LIN_L0
    srli a2, a2, 12
    slli a2, a2, 10
    ori  a2, a2, PTE_V
    sd   a2, 0(a0)
    # LIN_L0[256..319] = 64 x 4KB leaves -> PA 0x80300000 + p*0x1000
    li   a0, PA_LIN_L0
    li   a1, LIN_IDX0
    slli a1, a1, 3
    add  a0, a0, a1
    li   a4, PA_STUB
    li   a5, 64
bl0:
    srli a2, a4, 12
    slli a2, a2, 10
    ori  a2, a2, PK
    sd   a2, 0(a0)
    addi a0, a0, 8
    li   t0, 0x1000
    add  a4, a4, t0
    addi a5, a5, -1
    bnez a5, bl0
    fence
    mv   ra, s11
    ret

# =============================================================================
# PIC S-mode stub — copied to PA_STUB, executed at STUB_VA (high, translated).
# .option norvc so the copied byte range is fixed-width and self-contained.
# On entry (inherited from M): s1=DATA_VA, s2=SENTINEL.
#   nop           <- first fetch after mret M->S = the FETCH-race target
#   ld  t0,0(s1)  <- first data access after mret = the DATA-race target
#   csrr t4,mhartid <- illegal in S -> mcause=2 -> back to M (loop-back)
# =============================================================================
    .option push
    .option norvc
    .align 2
stub_start:
    nop
    ld    t0, 0(s1)
    csrr  t4, mhartid
    j     stub_start             # safety (should never fall through)
stub_end:
    .option pop

#ifdef SILICON
# ---- raw-UART helpers (clobber only a0-a3,t0-t4; never s1/s2/s3/s4/s5/s6) ----
uart_puts:                       # a1 = ptr
    mv   t3, a1
1:  lbu  a0, 0(t3)
    beqz a0, 2f
    li   t0, UART
3:  lwu  t1, U_LSR(t0)
    andi t1, t1, 0x20
    beqz t1, 3b
    sb   a0, U_THR(t0)
    addi t3, t3, 1
    j    1b
2:  ret
uart_puthex:                     # a0 = 64-bit value -> 16 hex digits
    mv   a1, a0
    li   t4, 60
1:  srl  a2, a1, t4
    andi a2, a2, 0xf
    li   t0, 9
    ble  a2, t0, 2f
    addi a2, a2, 0x57
    j    3f
2:  addi a2, a2, 0x30
3:  li   t0, UART
4:  lwu  t1, U_LSR(t0)
    andi t1, t1, 0x20
    beqz t1, 4b
    sb   a2, U_THR(t0)
    addi t4, t4, -4
    bgez t4, 1b
    ret

.section .rodata
str_hdr:    .asciz "\r\n==MRET-RACE==\r\n"
str_pass:   .asciz "RESULT: PASS iters=0x"
str_fetch:  .asciz "RESULT: FETCH-FAULT (post-mret fetch BARE)"
str_dfault: .asciz "RESULT: DATA-FAULT (post-mret load BARE)"
str_mism:   .asciz "RESULT: DATA-MISMATCH"
str_unexp:  .asciz "RESULT: UNEXPECTED"
str_mepc:   .asciz " mepc=0x"
str_mtv:    .asciz " mtval=0x"
str_cau:    .asciz " mcause=0x"
str_it:     .asciz " iter=0x"
str_exp:    .asciz " exp=0x"
str_got:    .asciz " got=0x"
str_nl:     .asciz "\r\n"
str_done:   .asciz "==DONE==\r\n"
#endif
