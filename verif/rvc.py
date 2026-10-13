"""Independent RV64C -> 32-bit expander (RISC-V unprivileged spec, chapter "C" tables), used by
cosim.py to check the core's decompressor. Returns None for reserved/illegal encodings."""


def _b(x, hi, lo):
    return (x >> lo) & ((1 << (hi - lo + 1)) - 1)


def _sx(v, bits):
    return v - (1 << bits) if v >> (bits - 1) else v


def _r(rd, rs1, rs2, f3, f7, op):
    return (f7 << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op


def _i(rd, rs1, imm, f3, op):
    return ((imm & 0xFFF) << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op


def _s(rs1, rs2, imm, f3, op):
    imm &= 0xFFF
    return (_b(imm, 11, 5) << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (_b(imm, 4, 0) << 7) | op


def _bt(rs1, rs2, imm, f3):
    imm &= 0x1FFF
    return (_b(imm, 12, 12) << 31) | (_b(imm, 10, 5) << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | \
           (_b(imm, 4, 1) << 8) | (_b(imm, 11, 11) << 7) | 0x63


def _j(rd, imm):
    imm &= 0x1FFFFF
    return (_b(imm, 20, 20) << 31) | (_b(imm, 10, 1) << 21) | (_b(imm, 11, 11) << 20) | (_b(imm, 19, 12) << 12) | (rd << 7) | 0x6F


def expand(c):
    op, f3 = c & 3, _b(c, 15, 13)
    rdp, rs2p, rs1p = 8 + _b(c, 4, 2), 8 + _b(c, 4, 2), 8 + _b(c, 9, 7)
    rd = _b(c, 11, 7); rs2 = _b(c, 6, 2)
    if op == 0:
        if f3 == 0:   # c.addi4spn
            nz = (_b(c, 10, 7) << 6) | (_b(c, 12, 11) << 4) | (_b(c, 5, 5) << 3) | (_b(c, 6, 6) << 2)
            return _i(rdp, 2, nz, 0, 0x13) if nz else None
        if f3 == 2:   # c.lw
            off = (_b(c, 5, 5) << 6) | (_b(c, 12, 10) << 3) | (_b(c, 6, 6) << 2)
            return _i(rdp, rs1p, off, 2, 0x03)
        if f3 == 3:   # c.ld
            off = (_b(c, 6, 5) << 6) | (_b(c, 12, 10) << 3)
            return _i(rdp, rs1p, off, 3, 0x03)
        if f3 == 6:   # c.sw
            off = (_b(c, 5, 5) << 6) | (_b(c, 12, 10) << 3) | (_b(c, 6, 6) << 2)
            return _s(rs1p, rs2p, off, 2, 0x23)
        if f3 == 7:   # c.sd
            off = (_b(c, 6, 5) << 6) | (_b(c, 12, 10) << 3)
            return _s(rs1p, rs2p, off, 3, 0x23)
        return None
    if op == 1:
        imm6 = _sx((_b(c, 12, 12) << 5) | _b(c, 6, 2), 6)
        if f3 == 0:   # c.addi / c.nop
            return _i(rd, rd, imm6, 0, 0x13)
        if f3 == 1:   # c.addiw (RV64)
            return _i(rd, rd, imm6, 0, 0x1B) if rd else None
        if f3 == 2:   # c.li
            return _i(rd, 0, imm6, 0, 0x13)
        if f3 == 3:
            if rd == 2:   # c.addi16sp
                nz = _sx((_b(c, 12, 12) << 9) | (_b(c, 4, 3) << 7) | (_b(c, 5, 5) << 6) | (_b(c, 2, 2) << 5) | (_b(c, 6, 6) << 4), 10)
                return _i(2, 2, nz, 0, 0x13) if nz else None
            if imm6 == 0:
                return None
            return ((imm6 & 0xFFFFF) << 12) | (rd << 7) | 0x37   # c.lui
        if f3 == 4:
            f2 = _b(c, 11, 10)
            sh = (_b(c, 12, 12) << 5) | _b(c, 6, 2)
            if f2 == 0: return _i(rs1p, rs1p, sh, 5, 0x13)               # c.srli
            if f2 == 1: return _i(rs1p, rs1p, 0x400 | sh, 5, 0x13)       # c.srai
            if f2 == 2: return _i(rs1p, rs1p, imm6, 7, 0x13)             # c.andi
            sub = (_b(c, 12, 12) << 2) | _b(c, 6, 5)
            ops = {0: (0x20, 0, 0x33), 1: (0, 4, 0x33), 2: (0, 6, 0x33), 3: (0, 7, 0x33),
                   4: (0x20, 0, 0x3B), 5: (0, 0, 0x3B)}                  # sub xor or and subw addw
            if sub not in ops: return None
            f7, ff3, o = ops[sub]
            return _r(rs1p, rs1p, rs2p, ff3, f7, o)
        if f3 == 5:   # c.j
            off = _sx((_b(c, 12, 12) << 11) | (_b(c, 8, 8) << 10) | (_b(c, 10, 9) << 8) | (_b(c, 6, 6) << 7) |
                      (_b(c, 7, 7) << 6) | (_b(c, 2, 2) << 5) | (_b(c, 11, 11) << 4) | (_b(c, 5, 3) << 1), 12)
            return _j(0, off)
        off = _sx((_b(c, 12, 12) << 8) | (_b(c, 6, 5) << 6) | (_b(c, 2, 2) << 5) | (_b(c, 11, 10) << 3) | (_b(c, 4, 3) << 1), 9)
        return _bt(rs1p, 0, off, 0 if f3 == 6 else 1)                     # c.beqz / c.bnez
    if op == 2:
        if f3 == 0:   # c.slli
            sh = (_b(c, 12, 12) << 5) | _b(c, 6, 2)
            return _i(rd, rd, sh, 1, 0x13)
        if f3 == 2:   # c.lwsp
            off = (_b(c, 3, 2) << 6) | (_b(c, 12, 12) << 5) | (_b(c, 6, 4) << 2)
            return _i(rd, 2, off, 2, 0x03) if rd else None
        if f3 == 3:   # c.ldsp
            off = (_b(c, 4, 2) << 6) | (_b(c, 12, 12) << 5) | (_b(c, 6, 5) << 3)
            return _i(rd, 2, off, 3, 0x03) if rd else None
        if f3 == 4:
            if not _b(c, 12, 12):
                if rs2 == 0: return _i(0, rd, 0, 0, 0x67) if rd else None   # c.jr
                return _r(rd, 0, rs2, 0, 0, 0x33)                         # c.mv
            if rd == 0 and rs2 == 0: return 0x00100073                   # c.ebreak
            if rs2 == 0: return _i(1, rd, 0, 0, 0x67)                    # c.jalr
            return _r(rd, rd, rs2, 0, 0, 0x33)                           # c.add
        if f3 == 6:   # c.swsp
            off = (_b(c, 8, 7) << 6) | (_b(c, 12, 9) << 2)
            return _s(2, rs2, off, 2, 0x23)
        if f3 == 7:   # c.sdsp
            off = (_b(c, 9, 7) << 6) | (_b(c, 12, 10) << 3)
            return _s(2, rs2, off, 3, 0x23)
    return None
