#!/usr/bin/env python3
# decode_witness.py <witness_csr.txt> — decode the C2_IAF_WITNESS v2 CSRs.
import re, sys
t = open(sys.argv[1]).read()
def g(k):
    m = re.search(k + r'=([0-9a-f]+)', t)
    return int(m.group(1), 16) if m else None
fc0, fc1, fc2, fc3, fc4 = g('FC0'), g('FC1'), g('FC2'), g('FC3'), g('FC4')
if fc0 is not None:
    print("FC0 = 0x%x  -> [1] I bus error ever (POST-gate) = %d" % (fc0, (fc0 >> 1) & 1))
if fc2 is not None:
    blocked = (fc2 >> 32) & 0xffffffff
    deliv   = fc2 & 0xffffffff
    print("FC2 -> blocked_cnt=%d   delivered_cnt=%d" % (blocked, deliv))
    if blocked > 0:
        print("   *** blocked_cnt>0 = DIRECT PROOF of the misattribution, and that the new")
        print("       pc-match gate stopped it. This is the decisive datum. ***")
    elif deliv == 0:
        print("   (no I$ bus error occurred at all this run -- nothing to attribute)")
    else:
        print("   (every bus error matched its PC -> genuine faults, NOT misattribution)")
if fc3 is not None:
    low = (fc3 >> 32) & 0xffffffff
    dram = fc3 & 0xffffffff
    print("FC3 -> low/undecoded-address errors=%d   VALID-DRAM-address errors=%d" % (low, dram))
    if dram == 0 and low > 0:
        print("   -> ALL bus errors were outside DRAM: wrong-path/pre-boot noise, and")
        print("      C2_BUSERR_DRAMONLY should have removed the entire class.")
    elif dram > 0:
        print("   *** %d errors on VALID DRAM lines -> the fabric/DDR errors on good addresses." % dram)
        print("       That is a real memory-system fault; next step is an AXI protocol checker. ***")
if fc1 is not None:
    err = fc1 & 0xffffffff
    pc  = (fc1 >> 32) & 0xffffffff
    if pc == 0 and err == 0:
        print("FC1 -> no fault was ever charged to a DRAM PC (nothing committed from this path)")
    where = ("IN DRAM (0x80000000-0x87FFFFFF)" if 0x80000000 <= err <= 0x87ffffff
             else ("MMIO/undecoded -> wrong-path fetch" if err else "zero/none"))
    print("FC1 -> FIRST fault charged to a DRAM PC: charged_pc=0x%08x  erroring_line=0x%08x  match=%s"
          % (pc, err, "YES" if (err >> 5) == (pc >> 5) else "NO"))
    print("   erroring addr: %s" % where)
if fc4 is not None:
    lt = fc4 & 0xf
    df = (fc4 >> 4) & 0xf
    seen = (fc4 >> 8) & 1
    print("FC4 -> FIRST-DRAM fault terms: seen=%d hptw=%d buserr=%d pma_pmp=%d"
          % (seen, (df >> 2) & 1, (df >> 1) & 1, df & 1))
    print("       last fault terms      : seen=%d hptw=%d buserr=%d pma_pmp=%d"
          % ((lt >> 3) & 1, (lt >> 2) & 1, (lt >> 1) & 1, lt & 1))
    if seen and (df >> 1) & 1:
        print("   -> the COMMITTING fault came from the BUS-ERROR term")
    elif seen and (df & 1):
        print("   -> the COMMITTING fault came from the PMA/PMP term (architectural, not a bus error)")
    elif seen and (df >> 2) & 1:
        print("   -> the COMMITTING fault came from the HPTW walker term")
