#!/usr/bin/env python3
"""Fetch-focused random program generator (bare M-mode, no MMIO), checked by lock-step against Spike.

  fetchgen.py --seed N --profile P -o prog.S

Stresses what an instruction-fetch front end can get wrong: 16/32-bit mixes at a controlled density,
control transfers to every halfword alignment, 32-bit instructions straddling a word, a 32-byte cache
line and a 4 KiB page, bounded loops, calls/returns, indirect jumps, and self-modifying code (store +
fence.i + execute). Every program terminates (forward branches, counted loops) with an ecall; the
trap handler writes tohost so Spike stops. No exceptions are expected before the final ecall.

Register use: x8 (s0) = data buffer base, x9 (s1) = loop counter, x30/x31 = scratch for indirect
jumps and self-modifying code, x1 = link, x2-x4 unused. Random destinations: x5-x7, x10-x29.
"""
import argparse
import random

PROFILES = {
    #            rvc   branch jump  call  loop  straddle smc   mem   muldiv
    "rvc0":     (0.00, 0.08, 0.03, 0.01, 0.01, 0.00,  0.00, 0.15, 0.05),
    "rvc50":    (0.50, 0.08, 0.03, 0.01, 0.01, 0.00,  0.00, 0.15, 0.05),
    "rvc90":    (0.90, 0.08, 0.03, 0.01, 0.01, 0.00,  0.00, 0.15, 0.03),
    "rvc100":   (1.00, 0.08, 0.03, 0.00, 0.00, 0.00,  0.00, 0.20, 0.00),
    "branchy":  (0.50, 0.25, 0.10, 0.03, 0.02, 0.00,  0.00, 0.10, 0.02),
    "straddle": (0.50, 0.06, 0.03, 0.01, 0.01, 0.03,  0.00, 0.10, 0.02),
    "smc":      (0.50, 0.06, 0.03, 0.01, 0.01, 0.00,  0.03, 0.10, 0.02),
    "mixed":    (0.50, 0.12, 0.05, 0.02, 0.02, 0.01,  0.01, 0.15, 0.04),
}
DST = [5, 6, 7] + list(range(10, 30))     # general destinations
CDST = list(range(10, 16))                 # x10-x15: compressed 3-bit register field (x8/x9 reserved)
R = lambda r: "x%d" % r


class Gen:
    def __init__(self, seed, prof, n):
        self.rnd = random.Random(seed)
        self.p = dict(zip(["rvc", "branch", "jump", "call", "loop", "straddle", "smc", "mem", "muldiv"], PROFILES[prof]))
        self.n, self.out, self.lab, self.pending, self.subs = n, [], 0, [], []

    def label(self):
        self.lab += 1
        return "L%d" % self.lab

    def emit(self, s):
        self.out.append("  " + s)

    def i32(self, s):                       # force a 32-bit encoding
        self.emit(".option push; .option norvc; %s; .option pop" % s)

    # ---- one random straight-line instruction ----
    def c16(self):
        r = self.rnd
        k = r.randrange(12)
        rd, rs = r.choice(DST), r.choice(DST)
        cd, cs = r.choice(CDST), r.choice(CDST)
        imm = r.randint(-32, 31) or 1
        if k == 0: self.emit("c.addi %s, %d" % (R(rd), imm))
        elif k == 1: self.emit("c.li %s, %d" % (R(rd), imm))
        elif k == 2: self.emit("c.mv %s, %s" % (R(rd), R(rs)))
        elif k == 3: self.emit("c.add %s, %s" % (R(rd), R(rs)))
        elif k == 4: self.emit("c.slli %s, %d" % (R(rd), r.randint(1, 63)))
        elif k == 5: self.emit("c.%s %s, %d" % (r.choice(["srli", "srai"]), R(cd), r.randint(1, 63)))
        elif k == 6: self.emit("c.andi %s, %d" % (R(cd), imm))
        elif k == 7: self.emit("c.%s %s, %s" % (r.choice(["sub", "xor", "or", "and", "addw", "subw"]), R(cd), R(cs)))
        elif k == 8: self.emit("c.addiw %s, %d" % (R(rd), imm))
        elif k == 9: self.emit("c.nop")
        elif k == 10: self.emit("c.%s %s, %d(x8)" % (r.choice(["ld", "sd"]), R(cd), 8 * r.randrange(32)))
        else: self.emit("c.%s %s, %d(x8)" % (r.choice(["lw", "sw"]), R(cd), 4 * r.randrange(32)))

    def c32(self):
        r = self.rnd
        rd, a, b = r.choice(DST), r.choice(DST), r.choice(DST)
        if r.random() < self.p["mem"]:
            op, sz = r.choice([("ld", 8), ("lw", 4), ("lwu", 4), ("lh", 2), ("lhu", 2), ("lb", 1), ("lbu", 1),
                               ("sd", 8), ("sw", 4), ("sh", 2), ("sb", 1)])
            off = sz * r.randrange(2048 // sz)
            self.i32("%s %s, %d(x8)" % (op, R(rd if op[0] == "l" else a), off))
        elif r.random() < self.p["muldiv"]:
            self.i32("%s %s, %s, %s" % (r.choice(["mul", "mulh", "mulhu", "mulw", "div", "divu", "rem", "remu", "divw", "remw"]), R(rd), R(a), R(b)))
        elif r.random() < 0.5:
            self.i32("%s %s, %s, %s" % (r.choice(["add", "sub", "xor", "or", "and", "sll", "srl", "sra", "slt", "sltu",
                                                  "addw", "subw", "sllw", "srlw", "sraw"]), R(rd), R(a), R(b)))
        elif r.random() < 0.8:
            op = r.choice(["addi", "xori", "ori", "andi", "slti", "sltiu", "addiw"])
            self.i32("%s %s, %s, %d" % (op, R(rd), R(a), r.randint(-2048, 2047)))
        else:
            self.i32("%s %s, %d" % (r.choice(["lui", "auipc"]), R(rd), r.randrange(1 << 20)))

    def straight(self):
        if self.rnd.random() < self.p["rvc"]:
            self.c16()
        else:
            self.c32()

    # ---- control-flow and special patterns ----
    def fwd_branch(self):
        r, t = self.rnd, self.label()
        if r.random() < self.p["rvc"]:
            self.emit("c.%s %s, %s" % (r.choice(["beqz", "bnez"]), R(r.choice(CDST)), t))
        else:
            self.i32("%s %s, %s, %s" % (r.choice(["beq", "bne", "blt", "bge", "bltu", "bgeu"]), R(r.choice(DST)), R(r.choice(DST)), t))
        for _ in range(r.randint(0, 6)):    # skipped or executed body: targets land on any halfword
            self.straight()
        self.out.append("%s:" % t)

    def fwd_jump(self):
        r, t = self.rnd, self.label()
        k = r.randrange(3)
        if k == 0:
            self.emit("c.j %s" % t) if r.random() < self.p["rvc"] else self.i32("jal x0, %s" % t)
        elif k == 1:
            self.i32("la x31, %s" % t)
            self.emit("c.jr x31") if r.random() < self.p["rvc"] else self.i32("jalr x0, 0(x31)")
        else:
            self.i32("jal x0, %s" % t)
        for _ in range(r.randint(0, 4)):    # never executed
            self.straight()
        self.out.append("%s:" % t)

    def call(self):
        s = self.label()
        self.subs.append(s)
        if self.rnd.random() < 0.5:
            self.i32("jal x1, %s" % s)
        else:
            self.i32("la x31, %s" % s)
            self.emit("c.jalr x31") if self.rnd.random() < self.p["rvc"] else self.i32("jalr x1, 0(x31)")

    def loop(self):
        t = self.label()
        self.i32("li x9, %d" % self.rnd.randint(2, 6))
        self.out.append("%s:" % t)
        for _ in range(self.rnd.randint(1, 8)):
            self.straight()
        self.i32("addi x9, x9, -1")
        self.i32("bnez x9, %s" % t) if self.rnd.random() < 0.5 else self.emit("c.bnez x9, %s" % t)

    def straddle(self):
        # jump over padding to a 32-bit instruction at offset (line or page) - 2: it straddles the
        # boundary and its address is 2 mod 4 (a halfword-aligned target)
        t, gran = self.label(), self.rnd.choice([32, 32, 4096])
        self.i32("jal x0, %s" % t)
        self.out.append("  .balign %d, 0" % gran)
        self.out.append("  .skip %d, 0" % (gran - 2))
        self.out.append("%s:" % t)
        self.c32()

    def smc(self):
        # overwrite the next instruction slot, fence.i, execute it (4-byte slot: one 32-bit or two 16-bit)
        r, slot = self.rnd, self.label()
        if r.random() < 0.5:
            rd, imm = r.choice(DST), r.randint(-2048, 2047)
            word = ((imm & 0xFFF) << 20) | (rd << 15) | (rd << 7) | 0x13          # addi rd, rd, imm
        else:
            a, b = r.choice(CDST) - 8, r.choice(CDST) - 8                       # c.addi x10+a,1 ; c.mv
            h0 = 0x0001 | (1 << 2) | ((a + 8) << 7)                               # c.addi rd, 1
            h1 = 0x8002 | ((b + 8) << 2) | ((a + 8) << 7)                         # c.mv rd(a), rs(b)
            word = h0 | (h1 << 16)
        self.i32("la x31, %s" % slot)
        self.i32("li x30, %d" % (word - (1 << 32) if word >> 31 else word))
        self.i32("sw x30, 0(x31)")
        self.i32("fence.i")
        self.out.append("  .balign 4")
        self.out.append("%s:" % slot)
        self.i32("addi x0, x0, 0")          # replaced at run time

    def body(self):
        r, p = self.rnd, self.p
        for _ in range(self.n):
            x = r.random()
            for name, fn in (("branch", self.fwd_branch), ("jump", self.fwd_jump), ("call", self.call),
                             ("loop", self.loop), ("straddle", self.straddle), ("smc", self.smc)):
                if x < p[name]:
                    fn(); break
                x -= p[name]
            else:
                self.straight()

    def program(self, seed, prof):
        head = ["# fetchgen seed=%d profile=%s" % (seed, prof),
                "  .section .text.init, \"ax\"", "  .globl _start", "_start:",
                "  .option norvc", "  la x31, trap", "  csrw mtvec, x31", "  la x8, data"]
        head += ["  li x%d, %d" % (i, self.rnd.randint(-(1 << 31), (1 << 31) - 1)) for i in DST]
        head += ["  .option rvc"]
        self.body()
        tail = ["  .option norvc", "  ecall", "1: j 1b", "  .option rvc"]
        for s in self.subs:                 # subroutines: a few instructions, then return
            tail.append("%s:" % s)
            sub, self.out = self.out, []
            for _ in range(self.rnd.randint(0, 5)):
                self.straight()
            tail += self.out
            self.out = sub
            tail.append("  .option push; .option norvc; jalr x0, 0(x1); .option pop")
        tail += ["  .option norvc", "  .balign 4", "trap:", "  li x30, 1", "  la x31, tohost", "  sd x30, 0(x31)", "2: j 2b",
                 "  .data", "  .balign 64", "data: .skip 4096",
                 "  .section .tohost, \"aw\", @progbits", "  .balign 64", "  .globl tohost", "tohost: .dword 0",
                 "  .globl fromhost", "fromhost: .dword 0"]
        return "\n".join(head + self.out + tail) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--seed", type=int, required=True)
    ap.add_argument("--profile", default="mixed", choices=sorted(PROFILES))
    ap.add_argument("-n", type=int, default=1500, help="number of top-level items")
    ap.add_argument("-o", required=True)
    a = ap.parse_args()
    open(a.o, "w").write(Gen(a.seed, a.profile, a.n).program(a.seed, a.profile))


if __name__ == "__main__":
    main()
