# A4 — PLIC IRQ inject + claim/complete
#
# TB-side stimulus drives `gateway_pending[N]` for one cycle (via plusargs
#   +plic_inject_source=N +plic_inject_at=cycles
# in tb_mig_top.sv). This test:
#   1. Sets up M-mode PLIC context 0: priority[N]=1, threshold[M]=0,
#      enable[M] bit N = 1.
#   2. Enables mie.MEIE + mstatus.MIE.
#   3. Spins waiting for trap.
#   4. In mtvec_handler:
#        - verifies mcause = 0x8000..000B (M-external)
#        - reads claim register (PLIC M-claim @ 0x21200004) → expect N
#        - writes claim register with N (complete) → clears ip_reg
#        - verifies mip.MEIP drops within bound
#        - sets gp=1, ecalls
#
# Pass: gp=1.
# fail ids:
#   gp=2  trap fired but mcause wrong
#   gp=3  claim returned wrong source ID
#   gp=4  mip.MEIP didn't clear after complete
#   gp=5  no trap fired (delivery path broken or TB plusarg not set)
#
# Run with: ./simv +plic_inject_source=3 +plic_inject_at=2000
# (source 3 = gpio_irq per soc_top.sv:1648, delay 2000 cycles after reset
# to let the test reach the spin loop before the IRQ arrives).

.section .text
.globl _start

# Hard-coded source ID we expect — match the +plic_inject_source plusarg.
# Use source 1 (PTC) since it's idle in unit-test setups; sources 3 (GPIO)
# and 6 (UART1) can self-fire from TB pin state, contaminating the result.
.equ EXPECTED_SOURCE, 1

_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    # mstatus = 0x1888: MPP=11, MPIE=1, MIE=1. MPIE bit must be set so
    # after `mret` MIE <- MPIE = 1 (else M-IRQs stay masked in main).
    li      t0, 0x1888
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    # PLIC base = 0x21000000.
    # priority[i]    @ base + i*4         (sources 1..7)
    # enable[ctx,N]  @ base + 0x2000 + ctx*0x80 + (N>>5)*4   (bit N&31)
    # threshold[ctx] @ base + 0x200000 + ctx*0x1000
    # claim/complete @ base + 0x200004 + ctx*0x1000

    # 1) Set priority[3] = 1 (priority must be > threshold to fire).
    li      t0, 0x21000000 + (EXPECTED_SOURCE * 4)
    li      t1, 1
    sw      t1, 0(t0)

    # 2) Enable source 3 in M-mode context (ctx 0). Bit 3 of enable[0].
    li      t0, 0x21002000          # enable base for ctx 0
    li      t1, (1 << EXPECTED_SOURCE)
    sw      t1, 0(t0)

    # 3) M-mode threshold = 0 (any priority > 0 fires).
    li      t0, 0x21200000          # threshold[ctx=0]
    sw      x0, 0(t0)

    # 4) Enable M-external in mie (bit 11).
    li      t0, (1 << 11)
    csrw    mie, t0

    # 5) Spin waiting for trap. TB will inject after `plic_inject_at` cycles.
    li      a0, 200000
spin:
    addi    a0, a0, -1
    bnez    a0, spin
    li      gp, 5                   # FAIL: no IRQ in bound
    ecall

# ====================================================================
# M-mode trap handler — expected on M-external IRQ
# ====================================================================
.align 2
mtvec_handler:
    csrr    t0, mcause
    li      t1, 0x800000000000000B  # interrupt | code 11 (MEI)
    bne     t0, t1, fail_mcause

    # Read claim register: PLIC ctx-0 claim/complete @ 0x21200004
    li      t0, 0x21200004
    lw      t1, 0(t0)
    li      t2, EXPECTED_SOURCE
    bne     t1, t2, fail_wrong_id

    # Complete by writing the same source ID back to the claim register.
    sw      t1, 0(t0)

    # Give a few cycles for ip_reg → mip.MEIP propagation.
    nop; nop; nop; nop; nop; nop; nop; nop

    # Verify MEIP cleared (mip bit 11).
    csrr    t3, mip
    li      t4, (1 << 11)
    and     t3, t3, t4
    bnez    t3, fail_meip_stuck

    li      gp, 1
    ecall

fail_mcause:       li gp, 2; ecall
fail_wrong_id:     li gp, 3; ecall
fail_meip_stuck:   li gp, 4; ecall
fail_meip_at_boot: li gp, 6; ecall    # MEIP already set before we enabled MEIE
