#!/usr/bin/env python3
"""drive.py - PC side of nettest's echo modes: how many bytes a second the board's Linux can
take in and send back.
  drive.py udp <board> <port> <bytes a datagram> <seconds> [window, default 4]
  drive.py tcp <board> <port> <bytes a write> <seconds>
UDP keeps at most <window> datagrams on their way, so the board is never overrun; a datagram
not back within half a second counts as lost."""
import socket, sys, threading, time


def udp(host, port, size, secs, window):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.connect((host, port))
    s.settimeout(0.5)
    pad = bytes(range(256)) * (size // 256 + 1)
    seq = out = got = lost = wrong = 0
    t0 = time.monotonic()
    while time.monotonic() - t0 < secs:
        while out < window:
            s.send(seq.to_bytes(8, "big") + pad[:size - 8])
            seq += 1; out += 1
        try:
            d = s.recv(65536)
            out -= 1
            if len(d) == size and d[8:] == pad[:size - 8]: got += 1
            else: wrong += 1
        except socket.timeout:
            lost += out; out = 0
    dt = time.monotonic() - t0
    print(f"udp echo, {size} B datagrams, window {window}: {got} back in {dt:.1f} s = "
          f"{got * size / dt / 1e3:.0f} kB/s each way ({got / dt:.0f} datagrams/s), {lost} lost, {wrong} wrong")


def tcp(host, port, size, secs):
    s = socket.create_connection((host, port), timeout=20)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    chunk = bytes(range(256)) * (size // 256 + 1)
    sent = [0]

    def writer():
        t0 = time.monotonic()
        while time.monotonic() - t0 < secs:
            s.sendall(chunk[:size]); sent[0] += size
        s.shutdown(socket.SHUT_WR)
    t0 = time.monotonic()
    th = threading.Thread(target=writer); th.start()
    got = 0
    while True:
        d = s.recv(65536)
        if not d: break
        got += len(d)
    dt = time.monotonic() - t0
    th.join()
    print(f"tcp echo, {size} B writes: {got} of {sent[0]} bytes back in {dt:.1f} s = {got / dt / 1e3:.0f} kB/s each way")


if __name__ == "__main__":
    a = sys.argv
    if len(a) < 6 or a[1] not in ("udp", "tcp"):
        sys.exit(__doc__)
    if a[1] == "udp": udp(a[2], int(a[3]), int(a[4]), float(a[5]), int(a[6]) if len(a) > 6 else 4)
    else: tcp(a[2], int(a[3]), int(a[4]), float(a[5]))
