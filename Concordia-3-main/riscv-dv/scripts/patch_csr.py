#!/usr/bin/env python3
import sys

NOP_INSTRUCTION = 0x00000013  # integer form of 00000013
TARGET_CSRS      = {0x300, 0x305, 0x341}
MRET_IMM         = 0x302

def is_patch_candidate(instr_word):
    """
    Returns True if instr_word is either:
      - an mret (SYSTEM opcode, funct3=0, CSR imm=0x302)
      - any CSR-write (funct3!=0) to mstatus/mtvec/mepc
    """
    opcode = instr_word & 0x7F
    if opcode != 0x73:
        return False

    funct3 = (instr_word >> 12) & 0x7
    csr    = (instr_word >> 20) & 0xFFF

    # mret: funct3==0, imm==0x302
    if funct3 == 0 and csr == MRET_IMM:
        return True

    # CSR-write instructions: funct3 != 0
    if funct3 != 0 and csr in TARGET_CSRS:
        return True

    return False

def patch_specific_instructions(filename):
    with open(filename, 'r') as f:
        lines = [l.strip() for l in f if l.strip()]

    patched = []
    for line in lines:
        hex_str = line.lower()
        if hex_str.startswith('0x'):
            hex_str = hex_str[2:]

        try:
            instr = int(hex_str, 16)
        except ValueError:
            # not a hex instruction, preserve as-is
            patched.append(line)
            continue

        if is_patch_candidate(instr):
            print(f"Patching     : 0x{instr:08x}")
            patched.append(f"{NOP_INSTRUCTION:08x}")
        else:
            patched.append(f"{instr:08x}")

    with open(filename, 'w') as f:
        for w in patched:
            f.write(w + '\n')

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python3 patch_specific_csrs_to_nop.py <hex_file>")
        sys.exit(1)

    patch_specific_instructions(sys.argv[1])
