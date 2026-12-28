#!/usr/bin/env python3
"""pairtest.py - test of two c1relay programs as a pair (send on one board, recv on the other).

  pairtest.py <sender host> <its pc port> <receiver host> <its pc port> [megabytes] [runs]
      sends random bytes into the sender and compares what comes out of the receiver.
  pairtest.py proxy <listen port> <host> <port> <flip after bytes>
      passes one TCP connection on to host:port and flips one bit in the direction from the
      connecting side after that many bytes; put between the two relays to show that a record
      changed on the way is refused. Use  pairtest.py ... 1 1  through it and expect less
      output than input.

The receiving PC connects before the sending one, as the receiver's relay has nowhere to put
the plaintext otherwise."""
import os, socket, sys, threading, time


def transfer(sh, sp, rh, rp, n):
    data = os.urandom(n)
    got = bytearray()
    r = socket.create_connection((rh, rp))

    def rx():
        while True:
            try:
                b = r.recv(65536)
            except OSError:
                break
            if not b:
                break
            got.extend(b)
    t = threading.Thread(target=rx)
    t.start()
    s = socket.create_connection((sh, sp))
    t0 = time.time()
    try:
        s.sendall(data)
        s.shutdown(socket.SHUT_WR)
    except OSError as e:
        print("  sending stopped: %s" % e)
    t.join()
    dt = time.time() - t0
    same = bytes(got) == data
    prefix = data.startswith(bytes(got))
    print("  sent %d, received %d: %s, %.0f kB/s" % (n, len(got), "IDENTICAL" if same else
          "CUT SHORT, what arrived is right" if prefix else "DIFFERENT", n / dt / 1000))
    return same


def proxy(lport, host, port, flip_at):
    l = socket.socket()
    l.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    l.bind(("", lport))
    l.listen(1)
    while True:
        a, _ = l.accept()
        b = socket.create_connection((host, port))

        def pipe(x, y, flip):
            seen = 0
            while True:
                try:
                    d = x.recv(65536)
                except OSError:
                    d = b""
                if not d:
                    break
                if flip is not None and seen <= flip < seen + len(d):
                    d = bytearray(d)
                    d[flip - seen] ^= 0x10
                    d = bytes(d)
                    print("proxy: flipped one bit at byte %d" % flip, flush=True)
                seen += len(d)
                try:
                    y.sendall(d)
                except OSError:
                    break
            for z in (x, y):
                try:
                    z.shutdown(socket.SHUT_RDWR)
                except OSError:
                    pass
        t1 = threading.Thread(target=pipe, args=(a, b, flip_at))
        t2 = threading.Thread(target=pipe, args=(b, a, None))
        t1.start(); t2.start(); t1.join(); t2.join()
        a.close(); b.close()
        flip_at = None                       # only the first session is damaged


if __name__ == "__main__":
    if len(sys.argv) >= 6 and sys.argv[1] == "proxy":
        proxy(int(sys.argv[2]), sys.argv[3], int(sys.argv[4]), int(sys.argv[5]))
    elif len(sys.argv) >= 5:
        n = int(float(sys.argv[5]) * 1e6) if len(sys.argv) > 5 else 1000000
        runs = int(sys.argv[6]) if len(sys.argv) > 6 else 1
        ok = True
        for i in range(runs):
            ok &= transfer(sys.argv[1], int(sys.argv[2]), sys.argv[3], int(sys.argv[4]), n)
        sys.exit(0 if ok else 1)
    else:
        print(__doc__)
        sys.exit(2)
