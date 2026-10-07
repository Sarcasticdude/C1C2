#!/usr/bin/env python3
"""Timestamped console capture for the AXKU5 (CP2102N, resolved by by-id path).

    tscap.py <out.log> [baud=57600]

Writes every console line prefixed with host wall-clock time and seconds since
start, so "slow" and "hung" can be told apart. Partial lines are flushed after
2 s of silence. A line "== idle Ns ==" is written every 60 s of silence.
"""
import glob
import sys
import time

import serial

out = sys.argv[1]
baud = int(sys.argv[2]) if len(sys.argv) > 2 else 57600
tty = glob.glob("/dev/serial/by-id/usb-Silicon_Labs_CP2102N_USB_to_UART_Bridge_Controller_*")[0]
port = serial.Serial(tty, baud, timeout=0.5)
t0 = time.time()
buf = b""
last_rx = t0
last_idle_note = t0


def emit(f, text):
    now = time.time()
    f.write("%s +%7.1fs | %s\n" % (time.strftime("%H:%M:%S"), now - t0, text))
    f.flush()


with open(out, "a", buffering=1) as f:
    emit(f, "== capture start %s @ %d ==" % (tty, baud))
    while True:
        data = port.read(4096)
        now = time.time()
        if data:
            buf += data
            last_rx = now
            while b"\n" in buf:
                line, buf = buf.split(b"\n", 1)
                emit(f, line.rstrip(b"\r").decode("latin-1"))
        elif buf and now - last_rx > 2:
            emit(f, buf.decode("latin-1") + "  <partial>")
            buf = b""
        if not data and now - last_rx > 60 and now - last_idle_note > 60:
            emit(f, "== idle %ds ==" % int(now - last_rx))
            last_idle_note = now
