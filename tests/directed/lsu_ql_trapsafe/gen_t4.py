# usage: python3 gen_t4.py <out.S> <fault: ld|sd|ill> <kinds: hot,miss> <nops-max> <ngen>
import sys
out_path, fk, kinds, nmax, NG = sys.argv[1], sys.argv[2], sys.argv[3].split(","), int(sys.argv[4]), int(sys.argv[5])
prefix = sys.argv[6] if len(sys.argv) > 6 else ""
finsn = {"ld": "ld   t3, 1(s5)", "sd": "sd   t3, 1(s5)", "ill": ".word 0x00000000"}[fk]
out = [f'''# T4/T5 (prefix='{prefix}', {fk}, {",".join(kinds)}, nops 0..{nmax}, {NG} gens): single trap source in front of a sd burst.
#include "common.h"
#include "bursts.h"
    .section .text.init
    .globl _start
_start:
    la   t0, trap_vec
    csrw mtvec, t0
    li   s0, 0
    li   s2, 0
    li   s4, 0
    li   s6, 0
    li   tp, 0
    li   s5, HOTBUF
outer:
    addi s6, s6, 1
''']
blk = 0
for kind in kinds:
    for n in range(nmax + 1):
        out.append(f"    # ---- {kind} burst, {n} nops ----")
        out.append("    slli s7, s6, 12")
        out.append(f"    ori  s7, s7, {blk<<4}")
        if kind == "miss":
            out += ["    li   t0, 32", "    mul  t0, s6, t0", f"    addi t0, t0, {blk}", "    andi t0, t0, 63",
                    "    slli t0, t0, 11", "    li   s1, MISSBUF", "    add  s1, s1, t0", "    mv   sp, s1", "    li   ra, 128"]
        else:
            out += ["    mv   sp, s5", "    li   ra, 8"]
        out.append("    LOAD_DATA")
        if prefix: out.append(f"    {prefix}")
        out.append(f"    {finsn}")
        out += ["    nop"] * n
        out.append("    HOT_BURST20" if kind == "hot" else "    MISS_BURST")
        out.append("    VERIFY s5, 8, 20" if kind == "hot" else "    VERIFY s1, 128, 16")
        blk += 1
out.append(f'''    li   t0, {NG}
    bltu s6, t0, outer
    li   a0, PASS_MAGIC
    beqz s4, finish
    li   a0, 0xBAD00001
finish:
    ecall
1:  j 1b
    .align 6
trap_vec:
    csrr t3, mcause
    li   t4, 4
    beq  t3, t4, okexc
    li   t4, 6
    beq  t3, t4, okexc
    li   t4, 2
    bne  t3, t4, bad_trap
okexc:
    addi s2, s2, 1
    mv   t6, sp
    li   t4, 0
chk:
    ld   t5, 0(t6)
    or   t3, s7, t4
    beq  t5, t3, early
    add  t6, t6, ra
    addi t4, t4, 1
    li   t3, 4
    bltu t4, t3, chk
    j    hdone
early:
    addi tp, tp, 1
hdone:
    csrr t5, mepc
    addi t5, t5, 4
    csrw mepc, t5
    mret
bad_trap:
    li   a0, 0xBADE0000
    or   a0, a0, t3
    ecall
''')
open(out_path, "w").write("\n".join(out))
