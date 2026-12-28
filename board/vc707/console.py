#!/usr/bin/env python3
"""Type commands on the board's Linux console from the server and print what comes back.

  console.py [--port DEV] [--baud 115200] [--log FILE] [--timeout 60] [--boot-wait 0] "cmd" ["cmd" ...]

The console of the shipped kernels is the SBI console (hvc0): input is polled, so characters
are typed in small pieces, each after the echo of the one before, and nothing large can be sent this way; files
reach the board through JTAG (jtag_linux.sh EXTRA=...). Logs in as root (no password) when a
login prompt shows. Each command is followed by a marker echo; the command's exit status is
printed and the tool's exit status is the last command's.
  --boot-wait N   first wait up to N seconds for a login prompt or a shell prompt
Needs no Python packages.
"""
import argparse, os, re, select, sys, termios, time

ap = argparse.ArgumentParser()
ap.add_argument("cmds", nargs="*")
ap.add_argument("--port", default="/dev/serial/by-id/usb-Silicon_Labs_CP2103_USB_to_UART_Bridge_Controller_0001-if00-port0")
ap.add_argument("--baud", type=int, default=115200)
ap.add_argument("--log")
ap.add_argument("--timeout", type=float, default=60)
ap.add_argument("--boot-wait", type=float, default=0)
ap.add_argument("--cps", type=float, default=150)
a = ap.parse_args()

fd = os.open(a.port, os.O_RDWR | os.O_NOCTTY)
t = termios.tcgetattr(fd)
t[0] = 0; t[1] = 0; t[3] = 0
t[2] = termios.CS8 | termios.CREAD | termios.CLOCAL
t[4] = t[5] = getattr(termios, "B%d" % a.baud)
t[6][termios.VMIN] = 0; t[6][termios.VTIME] = 0
termios.tcsetattr(fd, termios.TCSANOW, t)
logf = open(a.log, "ab") if a.log else None
buf = b""

def pump(timeout):
    global buf, rxn
    r, _, _ = select.select([fd], [], [], timeout)
    if not r:
        return b""
    d = os.read(fd, 4096)
    if d:
        sys.stdout.write(d.decode("latin-1").replace("\r", "")); sys.stdout.flush()
        if logf: logf.write(d); logf.flush()
        buf = (buf + d)[-65536:]
        rxn += len(d)
    return d

rxn = 0

def typ(s):
    """Typed in pieces of 8 characters, each sent only when the previous one has been echoed: the
    console polls its input (at most every 2 s when idle) from a 16-byte FIFO, and whatever
    arrives beyond that is lost."""
    data = s.encode()
    for i in range(0, len(data), 8):
        piece = data[i:i + 8]
        want = rxn + len(piece.rstrip(b"\n"))
        os.write(fd, piece)
        end = time.time() + 4
        while rxn < want and time.time() < end:
            pump(0.05)
        pump(1.0 / a.cps)

def wait_for(pat, timeout):
    end = time.time() + timeout
    while time.time() < end:
        m = re.search(pat, buf)
        if m:
            return m
        pump(0.1)
    return None

def login():
    global buf
    typ("\n")
    m = wait_for(rb"login: *$|[#$] *$", 5)
    if m and m.group(0).strip().startswith(b"login"):
        buf = b""
        typ("root\n")
        m = wait_for(rb"[Pp]assword: *$|[#$] *$", 10)
        if m and b"assword" in m.group(0):
            buf = b""; typ("\n"); wait_for(rb"[#$] *$", 10)

if a.boot_wait:
    if not wait_for(rb"login: *$|[#$] *$", a.boot_wait):
        sys.exit("\nconsole: no login or shell prompt within %.0f s" % a.boot_wait)
login()
rc = 0
for n, c in enumerate(a.cmds):
    buf = b""
    mark = "__C1C2_%d_" % n
    typ("%s; echo %s$?__\n" % (c, mark))
    m = wait_for(mark.encode() + rb"(\d+)__", a.timeout)
    if not m:
        print("\nconsole: no answer to '%s' within %.0f s" % (c, a.timeout)); rc = 124; break
    rc = int(m.group(1))
    while pump(0.2):
        pass
    print("\n[console] exit status %d" % rc)
sys.exit(rc)
