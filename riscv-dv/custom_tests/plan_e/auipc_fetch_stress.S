# auipc fetch-skew DISCRIMINATOR (M-mode, no paging).
# Loops fetching a fixed auipc; a5 = pc+imm is DETERMINISTIC every iteration.
# With I$ read-out skew injected (+SIL_ICACHE / +SIL_IONLY), observe the outcome:
#   gp=1  : a5 always correct + no trap  (I$ skew did NOT corrupt the auipc)
#   gp=5  : a5 came out WRONG with NO trap (SILENT value drop == the silicon
#           "auipc a5 writeback dropped" signature -> fetch-skew IS the mechanism)
#   gp=4  : a trap fired (illegal-instr / other from a torn opcode) -> fetch-skew
#           manifests as a TRAP, NOT a silent drop -> auipc-drop is NOT this
#           mechanism (core-internal writeback, a different fix)
.section .text
.globl _start
_start:
    la   t0, mtvec_handler
    csrw mtvec, t0
    li   gp, 0xBAD
    li   s0, 0            # golden-captured flag
    li   s2, 0            # mismatch count
    li   s1, 4000         # iterations
loop:
    j    fetchblk         # jump forces an I$ read-address transition on the auipc fetch
back:
    addi s1, s1, -1
    bnez s1, loop
    bnez s2, fail_silent  # some a5 mismatch with no trap
    li   gp, 1            # all auipc results correct
    ecall
fail_silent:
    li   gp, 5
    ecall

    .align 6              # place the auipc on a cache-line boundary
fetchblk:
    auipc a5, 0x12345     # instruction under test (result deterministic per-pc)
    beqz  s0, capture
    bne   a5, s3, mismatch
    j     back
capture:
    mv    s3, a5          # capture golden a5 on the first pass
    li    s0, 1
    j     back
mismatch:
    addi  s2, s2, 1
    mv    s3, a5          # resync golden so we count distinct events
    j     back

    .align 2
mtvec_handler:
    li    gp, 4           # a trap fired (torn opcode -> illegal-instr, etc.)
    ecall
