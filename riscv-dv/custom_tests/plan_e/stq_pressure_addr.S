# stq_pressure_addr — directed audit of the store-QUEUE / store-ADDRESS / store->load
# forwarding paths under OOO pipeline pressure. Covers the gap in getpage_hiword.S
# (which only does ISOLATED sd/ld pairs with no queue contention / no flush).
#
# Hypotheses under test (datapath audit 2026-06-19):
#  H1 STORE-ADDRESS-WRONG: with the 4-deep store queue FULL of in-flight stores to
#     DISTINCT 8-byte-aligned addresses, does every store land at its OWN address?
#     (first-free-slot enqueue + commit CAM + comm_q FIFO; a slot/addr mix-up would
#      leave one slot stale and corrupt another.)
#  H2 STORE->LOAD FORWARDING value/age: load to an address with an OLDER store still
#     in the queue must forward the store's data, not stale memory; and must NOT
#     forward a YOUNGER store's data.
#  H3 GHOST/DUPLICATE DROP: a store followed immediately by a taken branch (flush of
#     the shadow) must still be performed if it is OLDER than the flush point;
#     the store must reach memory (not be dropped as ghost/duplicate).
#  H4 high-word integrity of the SMALL (slli<<3) value the silicon bug expected
#     (0/8/16/24) AND of a 0xffffffff-high negative value, both through the queue.
#
# All loads use full-doubleword `ld` (fun3=011, no sign-ext) so any miscompare is a
# genuine value/address fault, not an aligner sign-ext effect.
#
# gp=1 PASS. gp=0x6N : failed check N (see fail_* labels).

.section .text
.globl _start
_start:
    la      t0, mtvec_handler
    csrw    mtvec, t0
    li      t0, 0x1800
    csrw    mstatus, t0
    la      t0, main
    csrw    mepc, t0
    mret

main:
    li      s0, 0x80110000          # frame base (like kernel fp)
    li      gp, 0
    li      s9, 512                 # iterations

loop:
    # ---------------------------------------------------------------
    # H1: fill the 4-deep store queue with 4 stores to DISTINCT dwords,
    # all issued back-to-back so they coexist in comp_q/comm_q, THEN read
    # each back. Values are distinguishable per-slot. A wrong store address
    # or slot mix-up shows as a cross-read.
    # ---------------------------------------------------------------
    li      t0, 0x1111111100000008  # slot A value (low word = small 8, like slli<<3)
    li      t1, 0x22222222ffff0010  # slot B
    li      t2, 0x33333333aaaa0018  # slot C
    li      t3, 0xffffffff44440000  # slot D (high word all-ones)
    sd      t0, -192(s0)            # A @ s0-192 (exact silicon offset)
    sd      t1, -184(s0)            # B
    sd      t2, -176(s0)            # C
    sd      t3, -168(s0)            # D  (queue now has 4 in flight)
    # read them back (forwarding or memory, must equal what we stored)
    ld      t4, -192(s0)
    bne     t4, t0, fail_1A
    ld      t4, -184(s0)
    bne     t4, t1, fail_1B
    ld      t4, -176(s0)
    bne     t4, t2, fail_1C
    ld      t4, -168(s0)
    bne     t4, t3, fail_1D

    # ---------------------------------------------------------------
    # H2: two stores to the SAME dword, older then younger; a load between/
    # after must see the YOUNGEST older-than-it store. Then overwrite with a
    # small value (the silicon-expected 0/8/16/24) and confirm it sticks.
    # ---------------------------------------------------------------
    li      t0, 0xdeadbeefcafef023  # older
    sd      t0, -160(s0)
    li      t1, 0xfeedface00000018  # younger, same addr (small low word 0x18=24)
    sd      t1, -160(s0)
    ld      t4, -160(s0)            # must be the younger store t1
    bne     t4, t1, fail_2A
    # now the small value alone (mimics slli a4,t5,3 ; sd a4)
    li      t5, 3
    slli    t6, t5, 3              # t6 = 24
    sd      t6, -160(s0)
    ld      t4, -160(s0)
    bne     t4, t6, fail_2B        # must read small 24, high word zero
    li      t4, 24
    bne     t6, t4, fail_2C        # sanity: slli produced 24, high word clean

    # ---------------------------------------------------------------
    # H3: store, then a TAKEN branch right after (flushes the shadow path).
    # The store is OLDER than the branch so it MUST be performed.
    # Reload after the branch target; value must be present (not dropped).
    # ---------------------------------------------------------------
    li      t0, 0x55555555fffff023  # value with 0xffffffff-ish high word
    sd      t0, -152(s0)
    li      t1, 1
    bnez    t1, h3_target          # always taken -> flush of fall-through
    li      gp, 0x6E               # should never execute
    j       done
h3_target:
    ld      t4, -152(s0)
    bne     t4, t0, fail_3A

    # ---------------------------------------------------------------
    # H4: interleave stores to two distinct addresses with a load to the
    # FIRST in between (load must forward older store-A, not see store-B's
    # data which is to a different address but maybe same queue slot index).
    # ---------------------------------------------------------------
    li      t0, 0xAAAAAAAA00000008
    li      t1, 0xBBBBBBBB00000010
    sd      t0, -144(s0)           # A
    ld      t4, -144(s0)           # forward A (B not yet stored)
    bne     t4, t0, fail_4A
    sd      t1, -136(s0)           # B (different addr)
    ld      t4, -144(s0)           # A again — must STILL be A, not B
    bne     t4, t0, fail_4B
    ld      t4, -136(s0)           # B
    bne     t4, t1, fail_4C

    addi    s9, s9, -1
    bnez    s9, loop

    li      gp, 1
    j       done

fail_1A: li gp, 0x61 ; j done
fail_1B: li gp, 0x62 ; j done
fail_1C: li gp, 0x63 ; j done
fail_1D: li gp, 0x64 ; j done
fail_2A: li gp, 0x65 ; j done
fail_2B: li gp, 0x66 ; j done
fail_2C: li gp, 0x67 ; j done
fail_3A: li gp, 0x68 ; j done
fail_4A: li gp, 0x69 ; j done
fail_4B: li gp, 0x6A ; j done
fail_4C: li gp, 0x6B ; j done

done:
    ecall

.align 2
mtvec_handler:
    csrr    t5, mcause
    li      t6, 11
    beq     t5, t6, hang
    li      gp, 0xDEAD
hang:
    j       hang
