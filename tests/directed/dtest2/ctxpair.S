// ctxpair.S - derived from the RTL SIGNALS, not from an architectural scenario.
//
// lsu_ql.sv:441  load_aligner u_load_align (
//                  .addr (ctx_q.addr[2:0]),   <- LATCHED context register
//                  .fun3 (ctx_q.fun3),        <- LATCHED
//                  .rdata(mem_rdata_mem_i),   <- LIVE from the cache
//                  .aligned_data(ld_aligned));
//
// The aligner pairs a LATCHED context with LIVE data. If ctx_q and mem_rdata_mem_i ever
// belong to DIFFERENT accesses, the aligner extracts the wrong byte lane at the wrong
// width -> a silently wrong value with no fault. Same class as the three defects already
// found today (a signal read outside the window where it is coherent).
//
// The design's own flags say ack/data timing here is hazardous: DCACHE_B2B_STALL,
// ICACHE_B2B_STALL, LDRET_ACKLATCH, L2RD_SETTLE_STALL, STFWD_LD_SETTLE.
//
// FORCING CONDITION: maximise variance in ack latency relative to ctx_q updates, and make
// any mispairing visible. Consecutive loads therefore differ in BOTH
//   - width   (ld / lw / lh / lb  -> different fun3)
//   - offset  (addr[2:0] = 0..7   -> different byte lane)
// and alternate CACHE HIT (just-touched line) with CACHE MISS (a far, cold line), so the
// ack arrives at a different phase each time. Each 8-byte slot holds a value whose every
// byte encodes its own slot index, so a wrong lane OR a wrong width is detectable, and the
// value names where it came from.
//
// x18 stage  x19 loads checked  x20 expected  x21 got  x22 mismatches  x23 case id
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

        // Fill 256 KiB: each dword = 0xNN repeated in all 8 bytes, NN = slot index & 0xFF.
        // Any byte lane therefore yields the SAME value -> a wrong LANE is invisible, but a
        // wrong SLOT is obvious. Second region uses lane-encoded bytes to catch wrong lanes.
        li      a0, 0x81000000          // region 1: slot-encoded
        li      a1, 0x81040000
        li      t2, 0
f1:     andi    t0, t2, 0xFF
        li      t1, 0x0101010101010101
        mul     t0, t0, t1              // broadcast the slot byte to all 8 lanes
        sd      t0, 0(a0)
        addi    a0, a0, 8
        addi    t2, t2, 1
        blt     a0, a1, f1

        li      a0, 0x81100000          // region 2: lane-encoded (byte k = k)
        li      a1, 0x81140000
        li      t1, 0x0706050403020100
f2:     sd      t1, 0(a0)
        addi    a0, a0, 8
        blt     a0, a1, f2
        fence
        li      x18, 1

        li      a2, 0x81100000          // lane-encoded base (hit target)
        li      a3, 0x81120000          // far cold line (miss target), same region
        li      t3, 6000
loop:
        // ---- lb at each of the 8 lanes: value must equal the lane index ----
        li      t4, 0
lanes:
        add     t5, a2, t4
        lb      t0, 0(t5)               // expect t4 (byte k == k)
        bne     t0, t4, bad_lane
        // force a COLD MISS immediately after, so the next ack lands at a new phase
        ld      t6, 0(a3)
        addi    a3, a3, 64              // next cache line each time
        li      t1, 0x81140000
        blt     a3, t1, no_wrap
        li      a3, 0x81120000
no_wrap:
        addi    t4, t4, 1
        li      t1, 8
        blt     t4, t1, lanes
        j       widths
bad_lane:
        addi    x22, x22, 1
        bnez    x20, widths
        mv      x20, t4
        mv      x21, t0
        li      x23, 1
widths:
        // ---- alternate WIDTHS back-to-back so consecutive ctx_q.fun3 differ ----
        lb      t0, 0(a2)
        li      t1, 0
        bne     t0, t1, bad_w
        lh      t0, 0(a2)               // bytes 01 00 -> 0x0100
        li      t1, 0x0100
        bne     t0, t1, bad_w
        lw      t0, 0(a2)               // bytes 03 02 01 00 -> 0x03020100
        li      t1, 0x03020100
        bne     t0, t1, bad_w
        ld      t0, 0(a2)               // full dword
        li      t1, 0x0706050403020100
        bne     t0, t1, bad_w
        j       iter_done
bad_w:
        addi    x22, x22, 1
        bnez    x20, iter_done
        mv      x20, t1
        mv      x21, t0
        li      x23, 2
iter_done:
        addi    x19, x19, 1
        addi    t3, t3, -1
        bnez    t3, loop
        li      x18, 7
spin:   j       spin
