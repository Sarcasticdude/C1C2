#!/usr/bin/env python3
"""Independent golden reference for UART frames (docs/PERIPHERAL_VERIFICATION.md §8a, check 2).

Written from the specification text ONLY, separately from the SystemVerilog models it checks:
  * OpenCores UART16550 core spec rev 0.6 (src/soc/uncore/uart/docs/UART_spec.pdf):
      §4.5 LCR  bits 1:0 word length 5..8; bit 2 stop bits (1, or 1.5 for 5-bit words, else 2);
                bit 3 parity enable; bit 4 even parity (0 = odd: "if the data has an even
                number of 1 in it, then the parity bit is 1"); bit 5 stick parity (bit3=1,bit4=1
                -> parity transmitted as 0; bit3=1,bit4=0 -> as 1); bit 6 break (line forced 0).
      §4.9      baud = clk / (16 * DL)  -> one bit = 16*DL clocks, a half bit = 8*DL clocks.
      §4.7 LSR  FE = first stop bit not 1 ("the receiver always checks the first stop bit only",
                §4.5); BI = line held 0 for one whole character (start+data+parity+stop), in
                which case one zero character enters the FIFO.
  * Bit order (the core spec defers to NS16550A compatibility): start bit (0), data LSB first,
    optional parity, stop bit(s) (1); the idle line is 1.

Output: one line per vector, consumed by tests/unit/periph_vip/tb_uart_vip.sv:
  <lcr> <dl> <byte> <inject> <halfbits> <exp_data> <exp_pe> <exp_fe> <exp_bi>
  halfbits : '0'/'1' per HALF bit time, start bit first, stop bits last (idle 1 not included)
  inject   : 0 none, 1 flip parity, 2 stop bit 0 (framing), 3 break (line 0 for the frame + 1 bit)
  exp_*    : what a spec-conformant receiver must report for that waveform
"""
import random
import sys


def frame(byte, lcr, inject=0):
    nbits = 5 + (lcr & 3)
    stb, pen, eps, sp = (lcr >> 2) & 1, (lcr >> 3) & 1, (lcr >> 4) & 1, (lcr >> 5) & 1
    data = byte & ((1 << nbits) - 1)
    bits = [0]                                          # start bit
    bits += [(data >> i) & 1 for i in range(nbits)]     # LSB first
    if pen:
        if sp:
            par = 0 if eps else 1                       # stick parity
        else:
            ones = bin(data).count("1")
            par = ones % 2 if eps else 1 - ones % 2     # even: total ones even; odd: total odd
        if inject == 1:
            par ^= 1
        bits.append(par)
    half = []
    for b in bits:
        half += [b, b]
    nstop_half = 2 if not stb else (3 if nbits == 5 else 4)
    stop = 0 if inject == 2 else 1
    if inject == 2:
        half += [0, 0] + [1] * (nstop_half - 2)         # first stop bit 0, rest 1
    else:
        half += [1] * nstop_half
    exp = dict(data=data, pe=int(pen == 1 and inject == 1), fe=int(inject == 2), bi=0)
    # A character whose every bit through the first stop bit is 0 IS a break by the spec's
    # definition (line low for start+data+parity+stop), whatever produced it -- e.g. data 0x00
    # with a framing error. (Found reviewing this generator's own output, 2026-10-09.)
    if inject != 3 and not any(half[: len(bits) * 2 + 2]):
        exp = dict(data=0, pe=exp["pe"], fe=1, bi=1)
    if inject == 3:
        # break: line 0 for the whole character time plus one more bit, then idle again.
        n = len(bits) * 2 + 2 + 2
        half = [0] * n + [1, 1]
        exp = dict(data=0, pe=0, fe=1, bi=1)   # spec: BI, one zero char; first stop bit is 0 -> FE too
    return "".join(str(h) for h in half), exp


# Hand-derived from the spec tables (NOT from frame()); listed in docs/PERIPHERAL_VERIFICATION.md
# §9 "UART hand vectors". Whole bits, start .. stop; 'h' = a half bit (1.5 stop bits).
HAND = [
    (0x41, 0x03, "0" "10000010" "1"),          # 'A' 8N1                LCR §4.5 bits1:0=11
    (0x41, 0x1A, "0" "1000001" "0" "1"),       # 'A' 7E1, two 1s -> even parity bit 0
    (0x41, 0x0A, "0" "1000001" "1" "1"),       # 'A' 7O1 -> parity 1
    (0x55, 0x07, "0" "10101010" "11"),         # 8N2: bit 2 = 1, not 5-bit -> 2 stop bits
    (0x13, 0x04, "0" "11001" "1h"),            # 5N1.5: bit 2 = 1 and 5-bit -> 1.5 stop bits
    (0x80, 0x3B, "0" "00000001" "0" "1"),      # stick, bit4=1 -> parity forced 0
    (0x80, 0x2B, "0" "00000001" "1" "1"),      # stick, bit4=0 -> parity forced 1
    (0x07, 0x0B, "0" "11100000" "0" "1"),      # 8O1: three 1s already odd -> parity 0
    (0x07, 0x1B, "0" "11100000" "1" "1"),      # 8E1 -> parity 1
]


def selftest():
    bad = 0
    for b, lcr, bits in HAND:
        want = "".join(("1" if c == "h" else c * 2) for c in bits)
        got, _ = frame(b, lcr)
        if got != want:
            bad += 1
            print("HAND MISMATCH byte %02x lcr %02x: frame()=%s hand=%s" % (b, lcr, got, want))
    print("uart_golden selftest: %d/%d hand vectors agree" % (len(HAND) - bad, len(HAND)))
    return bad


def main():
    if len(sys.argv) > 1 and sys.argv[1] == "--selftest":
        sys.exit(1 if selftest() else 0)
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    rnd = random.Random(seed)
    lcrs = [0x00, 0x01, 0x02, 0x03, 0x04, 0x07, 0x0B, 0x1B, 0x0F, 0x1F,   # word length / stop / parity
            0x2B, 0x3B, 0x1A, 0x0A, 0x08, 0x3C]                            # stick parity, 7E1, 7O1, 5-bit
    out = []
    for lcr in lcrs:
        for dl in (1, 2, 3):
            for b in [0x00, 0xFF, 0x55, 0xAA, 0x41, 0x13] + [rnd.randrange(256) for _ in range(6)]:
                for inj in (0, 1, 2, 3):
                    if inj == 1 and not (lcr & 0x08):
                        continue
                    half, e = frame(b, lcr, inj)
                    out.append("%02x %d %02x %d %s %02x %d %d %d" %
                               (lcr, dl, b, inj, half, e["data"], e["pe"], e["fe"], e["bi"]))
    sys.stdout.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
