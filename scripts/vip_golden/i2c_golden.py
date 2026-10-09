#!/usr/bin/env python3
"""Independent golden reference for I2C bus waveforms (docs/PERIPHERAL_VERIFICATION.md §8a).

Written from the bus rules ONLY (NXP UM10204 "I2C-bus specification and user manual", the
standard the OpenCores I2C-master core spec rev 0.8 implements), separately from the SV models:
  §3.1.3  data on SDA must be stable while SCL is HIGH; SDA changes only while SCL is LOW
  §3.1.4  START = SDA high->low while SCL is high; STOP = SDA low->high while SCL is high;
          a repeated START (Sr) is identical to START
  §3.1.5  every byte is 8 bits, MSB first, followed by an acknowledge bit
  §3.1.6  ACK = the receiver pulls SDA LOW during the 9th clock pulse; NACK = SDA stays HIGH
  §3.1.10 the first byte after START is the 7-bit address + R/W bit (1 = read)

A transaction is a list of tokens: "S", "Sr", "P", and "B<hex>/<A|N>" (byte + ack bit).
Output, one vector per line:
  <tokens joined by ','> <phases>
  phases : '.'-joined (SCL,SDA) pairs, one per step of the waveform, e.g. 11.10.00.10.11
The decode a correct bus monitor must produce is the token list itself.
"""
import random
import sys


def waveform(tokens):
    ph = ["11"]                                   # idle: both lines released (high)
    scl, sda = 1, 1

    def put(c, d):
        nonlocal scl, sda
        scl, sda = c, d
        ph.append("%d%d" % (c, d))

    for t in tokens:
        if t in ("S", "Sr"):
            if scl == 0:                          # Sr: release SDA while SCL low, then SCL high
                put(0, 1)
                put(1, 1)
            put(1, 0)                             # SDA falls while SCL high = (repeated) START
            put(0, 0)                             # SCL low
        elif t == "P":
            put(0, 0)                             # SDA low while SCL low
            put(1, 0)                             # SCL high
            put(1, 1)                             # SDA rises while SCL high = STOP
        else:
            byte, ack = int(t[1:3], 16), (0 if t[4] == "A" else 1)
            for b in [(byte >> (7 - i)) & 1 for i in range(8)] + [ack]:
                put(0, b)                         # change SDA only while SCL is low
                put(1, b)                         # SCL high: SDA stable
                put(0, b)                         # SCL low again
    return ".".join(ph)


# Hand-derived, NOT from waveform(): START, address 0x50 write (0xA0) ACKed, STOP.
# 0xA0 = 1010_0000, then ACK (0). Each bit = (0,b),(1,b),(0,b).
HAND = [(["S", "BA0/A", "P"],
         "11.10.00." + ".".join("0%d.1%d.0%d" % (b, b, b) for b in (1, 0, 1, 0, 0, 0, 0, 0, 0))
         + ".00.10.11")]
# Fully literal: START, 0x80 (1000_0000) NACKed (SDA stays 1 on the 9th clock), STOP.
HAND.append((["S", "B80/N", "P"],
             "11.10.00.01.11.01.00.10.00.00.10.00.00.10.00.00.10.00.00.10.00.00.10.00.00.10.00"
             ".01.11.01.00.10.11"))


def selftest():
    bad = 0
    for toks, want in HAND:
        got = waveform(toks)
        if got != want:
            bad += 1
            print("HAND MISMATCH %s\n got  %s\n hand %s" % (toks, got, want))
    print("i2c_golden selftest: %d/%d hand vectors agree" % (len(HAND) - bad, len(HAND)))
    return bad


def main():
    if len(sys.argv) > 1 and sys.argv[1] == "--selftest":
        sys.exit(1 if selftest() else 0)
    rnd = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 7)
    vecs = [["S", "BA0/A", "B05/A", "B3C/A", "P"],                 # write pointer + data
            ["S", "BA0/A", "B05/A", "Sr", "BA1/A", "B3C/A", "BC3/N", "P"],   # random read
            ["S", "B20/N", "P"],                                   # nobody home
            ["S", "BFF/A", "B00/N", "P"]]
    for _ in range(200):
        toks = ["S", "B%02X/%s" % (rnd.randrange(256), rnd.choice("AN"))]
        for _ in range(rnd.randrange(0, 6)):
            toks.append("B%02X/%s" % (rnd.randrange(256), rnd.choice("AN")))
        if rnd.random() < 0.3:
            toks += ["Sr", "B%02X/A" % rnd.randrange(256)]
        toks.append("P")
        vecs.append(toks)
    sys.stdout.write("\n".join("%s %s" % (",".join(v), waveform(v)) for v in vecs) + "\n")


if __name__ == "__main__":
    main()
