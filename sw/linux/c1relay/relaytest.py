#!/usr/bin/env python3
"""relaytest.py - PC side of `c1relay loop`: sends data to be sealed, checks and times what
comes back, sends the records back to be opened, compares with the original, and finally
checks that a damaged record is refused.
  relaytest.py <board> <port> [megabytes, default 4] [bytes a write, default 65536]"""
import os, socket, sys, threading, time

HDR = 32


def run(host, port, mode, payload, chunk):
    s = socket.create_connection((host, port), timeout=30)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    s.sendall(mode)
    err = []

    def writer():
        try:
            for i in range(0, len(payload), chunk):
                s.sendall(payload[i:i + chunk])
            s.shutdown(socket.SHUT_WR)
        except OSError as e:
            err.append(e)
    t0 = time.monotonic()
    th = threading.Thread(target=writer); th.start()
    got = bytearray()
    s.settimeout(60)
    try:
        while True:
            d = s.recv(1 << 16)
            if not d: break
            got += d
    except OSError as e:
        err.append(e)
    dt = time.monotonic() - t0
    th.join()
    s.close()
    return bytes(got), dt, err


def frames(buf):
    out, i = [], 0
    while i < len(buf):
        if len(buf) - i < HDR: raise ValueError("cut record header")
        n = int.from_bytes(buf[i:i + 4], "big")
        if not 1 <= n <= 4096 or len(buf) - i - HDR < n: raise ValueError(f"bad record at {i}, length {n}")
        out.append(buf[i:i + HDR + n]); i += HDR + n
    return out


def main():
    a = sys.argv
    if len(a) < 3: sys.exit(__doc__)
    host, port = a[1], int(a[2])
    mb = float(a[3]) if len(a) > 3 else 4
    chunk = int(a[4]) if len(a) > 4 else 65536
    plain = os.urandom(int(mb * 1e6))
    sealed, dt, err = run(host, port, b"E", plain, chunk)
    fr = frames(sealed)
    ct = b"".join(f[HDR:] for f in fr)
    ivs = {f[4:16] for f in fr}
    ok = len(ct) == len(plain) and ct != plain and len(ivs) == len(fr) and not err
    print(f"seal: {len(plain)} bytes in {dt:.2f} s = {len(plain) / dt / 1e3:.0f} kB/s, {len(fr)} records "
          f"(average {len(plain) // max(1, len(fr))} B), every IV different: {len(ivs) == len(fr)}: {'ok' if ok else 'WRONG'} {err or ''}")
    back, dt, err = run(host, port, b"D", sealed, chunk)
    ok2 = back == plain and not err
    print(f"open: {len(sealed)} bytes in {dt:.2f} s = {len(back) / dt / 1e3:.0f} kB/s of plaintext, "
          f"same as sent: {back == plain}: {'ok' if ok2 else 'WRONG'} {err or ''}")
    bad = bytearray(b"".join(fr[:3]))
    bad[len(fr[0]) + HDR + 5] ^= 0x40                  # one bit in the second record's ciphertext
    back, dt, err = run(host, port, b"D", bytes(bad), chunk)
    ok3 = back == plain[:len(fr[0]) - HDR]
    print(f"damaged second record: {len(back)} bytes came back (only the first record's {len(fr[0]) - HDR} may): "
          f"{'ok, refused' if ok3 else 'WRONG'}")
    sys.exit(0 if ok and ok2 and ok3 else 1)


if __name__ == "__main__":
    main()
