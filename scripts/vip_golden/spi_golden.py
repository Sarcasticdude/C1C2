#!/usr/bin/env python3
"""Independent golden reference for SPI byte transfers (docs/PERIPHERAL_VERIFICATION.md §8a).

Written from the specification text ONLY, separately from the SystemVerilog models:
  * Simple SPI core datasheet rev 0.1 (src/soc/uncore/spi/docs/simple_spi.pdf) §4.1: "the master
    places the information onto the MOSI line a half-cycle before the clock edge that the slave
    device uses to latch the data"; four modes from CPOL/CPHA; MSB first (figure: MSB .. LSB).
  * Motorola SPI convention the core follows (M68HC11): SCK idles at CPOL. CPHA=0: a bit is valid
    before the LEADING edge, latched on the leading edge, changed on the trailing edge. CPHA=1: a
    bit is changed on the leading edge and latched on the trailing edge.

A transfer is 17 half-periods: half 0 is the set-up phase before the first edge, edge j
(j = 1..16) starts half j. Output, one vector per line:
  <mode> <mosi_byte> <miso_byte> <halves> <sample_edges>
  halves       : 17 groups "SMO" (SCK, MOSI, MISO) as 0/1 characters, joined by '.'
  sample_edges : comma list of the 8 edge numbers at which a receiver latches (bit 7 first)
"""
import sys


def transfer(mode, mosi, miso):
    cpol, cpha = (mode >> 1) & 1, mode & 1
    halves = []
    for h in range(17):
        sck = cpol ^ (h & 1)                              # toggles at every edge, starts at idle
        if h == 0:
            sck = cpol
        if cpha == 0:
            i = h // 2                                    # bit valid in halves 2i, 2i+1
        else:
            i = (h - 1) // 2 if h >= 1 else 0             # bit valid in halves 2i+1, 2i+2
        i = min(i, 7)
        b_mo = (mosi >> (7 - i)) & 1
        b_mi = (miso >> (7 - i)) & 1
        halves.append("%d%d%d" % (sck, b_mo, b_mi))
    samples = [2 * i + 1 for i in range(8)] if cpha == 0 else [2 * i + 2 for i in range(8)]
    return ".".join(halves), samples


# Hand-derived, NOT from transfer(): mode 0, MOSI 0xA5 = 1010_0101, MISO 0x3C = 0011_1100.
# CPHA=0: bit i occupies halves 2i and 2i+1 (SCK 0 then 1), so MOSI per half = each bit twice,
# and the latch edges are the odd edges 1,3,...,15.
HAND = [(0, 0xA5, 0x3C,
         "010.110.000.100.011.111.001.101.001.101.011.111.000.100.010.110.010",
         [1, 3, 5, 7, 9, 11, 13, 15]),
        # mode 3 (CPOL=1, CPHA=1), MOSI 0x80: SCK idles 1; bit i occupies halves 2i+1, 2i+2;
        # the setup half carries bit 0 already (nothing latches it); latch edges are even.
        (3, 0x80, 0x01,
         "110.010.110.000.100.000.100.000.100.000.100.000.100.000.100.001.101",
         [2, 4, 6, 8, 10, 12, 14, 16])]


def selftest():
    bad = 0
    for mode, mo, mi, want, wsamp in HAND:
        got, s = transfer(mode, mo, mi)
        if got != want or s != wsamp:
            bad += 1
            print("HAND MISMATCH mode %d %02x/%02x:\n got  %s %s\n hand %s %s" % (mode, mo, mi, got, s, want, wsamp))
    print("spi_golden selftest: %d/%d hand vectors agree" % (len(HAND) - bad, len(HAND)))
    return bad


def main():
    if len(sys.argv) > 1 and sys.argv[1] == "--selftest":
        sys.exit(1 if selftest() else 0)
    out = []
    vals = [0x00, 0xFF, 0xA5, 0x5A, 0x80, 0x01, 0x3C, 0xC3, 0x96, 0x69]
    for mode in range(4):
        for mo in vals:
            for mi in vals[::-1]:
                h, s = transfer(mode, mo, mi)
                out.append("%d %02x %02x %s %s" % (mode, mo, mi, h, ",".join(map(str, s))))
    sys.stdout.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
