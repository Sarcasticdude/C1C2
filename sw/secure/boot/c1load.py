#!/usr/bin/env python3
"""Send a signed image to the C1C2 boot ROM over the secure console (ROM_UART_BOOT).

  c1load.py <image.cxb> [--port /dev/ttyUSB0] [--baud 115200] [--wait 120] [--after 20]

Waits for the ROM's prompt (a line with "CXBU" in it), answers with the four bytes
CXBU and the image, then shows the console for --after seconds. Start it before the
board comes out of reset (before the bitstream is loaded): the ROM listens for about
a second and then goes on to the SD card. The ROM verifies the image exactly as one
read from the card; an image it refuses is reported on the console and it asks again.
Needs no Python packages. Exit status 0 when the ROM reports the image verified.
"""
import argparse, os, select, sys, termios, time

ap = argparse.ArgumentParser()
ap.add_argument("image")
ap.add_argument("--port", default="/dev/serial/by-id/usb-Silicon_Labs_CP2103_USB_to_UART_Bridge_Controller_0001-if00-port0")
ap.add_argument("--baud", type=int, default=115200)
ap.add_argument("--wait", type=float, default=120, help="seconds to wait for the prompt")
ap.add_argument("--after", type=float, default=20, help="seconds of console to show after the transfer")
ap.add_argument("--log", help="also write the console to this file")
a = ap.parse_args()

img = open(a.image, "rb").read()
fd = os.open(a.port, os.O_RDWR | os.O_NOCTTY)
t = termios.tcgetattr(fd)
speed = getattr(termios, "B%d" % a.baud)
t[0] = 0; t[1] = 0; t[3] = 0                              # raw
t[2] = termios.CS8 | termios.CREAD | termios.CLOCAL
t[4] = t[5] = speed
t[6][termios.VMIN] = 0; t[6][termios.VTIME] = 0
termios.tcsetattr(fd, termios.TCSANOW, t)
termios.tcflush(fd, termios.TCIOFLUSH)
logf = open(a.log, "wb") if a.log else None

seen = b""
def pump(timeout):
    """read what is there; returns the bytes"""
    global seen
    r, _, _ = select.select([fd], [], [], timeout)
    if not r:
        return b""
    d = os.read(fd, 4096)
    if d:
        sys.stdout.write(d.decode("latin-1").replace("\r", "")); sys.stdout.flush()
        if logf: logf.write(d); logf.flush()
        seen = (seen + d)[-4096:]
    return d

end = time.time() + a.wait
while b"CXBU" not in seen:
    if time.time() > end:
        sys.exit("\nc1load: no prompt from the boot ROM within %.0f s" % a.wait)
    pump(0.05)
while pump(0.02):                                          # the rest of the prompt line
    pass
seen = b""
data = b"CXBU" + img
t0 = time.time()
for i in range(0, len(data), 256):
    os.write(fd, data[i:i + 256])
    termios.tcdrain(fd)
    pump(0)
print("\nc1load: sent %d bytes in %.1f s" % (len(img), time.time() - t0))
end = time.time() + a.after
ok = False
while time.time() < end:
    pump(0.1)
    ok = ok or b"verified" in seen
sys.exit(0 if ok else 1)
