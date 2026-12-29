#!/usr/bin/env python3
"""c1video.py - the two PC programs of the C1C2 video demo.

    PC1 (camera)                                                     PC2 (screen)
    c1video.py send  --TCP-->  board 1  ==sealed records==>  board 2  --TCP-->  c1video.py recv
                               c1relay send                  c1relay recv

  on PC2, first:   c1video.py recv <board 2 address> [port, default 15011]
  on PC1, then:    c1video.py send <board 1 address> [port, default 15011]
                       [--source 0 | <video file> | http://<camera>/stream.mjpg | test] [--size 640x480] [--quality 70]
                       [--color] [--rate 400] [--fps 30]

The PCs see only plaintext frames on a TCP connection to their own board; the boards
(sw/linux/c1relay) do the handshake between their secure cores and the AES-256-GCM
records. Start the receiving side first: board 2 has nowhere to put the picture otherwise.

A frame on the connection: "CXVF", frame number (4), sender's clock in ms (8), length (4),
all big endian, then the JPEG. The picture is grayscale unless --color (a third of the size,
as in the Demo V5 programs this follows, CSP-lite pc/common/cx_video.py).

The sender always takes the newest picture and paces itself to --rate kB/s (below what the
boards carry, about 430 kB/s at 50 MHz), so the buffers on the way stay empty and the delay
stays short; pictures the link has no room for are dropped at the camera, not queued.

Needs numpy and Pillow; OpenCV (cv2) for a camera or a video file, and it is used for the
window when present (Tk otherwise). recv --nogui only counts and checks the frames.
"""
import argparse
import io
import math
import socket
import struct
import sys
import threading
import time

MAGIC = b"CXVF"
HDR = struct.Struct(">4sIQI")
PORT = 15011

try:
    import cv2
except ImportError:
    cv2 = None


def now_ms():
    return int(time.time() * 1000)


# ------------------------------------------------------------------ pictures
class TestPattern:
    """a moving picture without a camera"""

    def __init__(self, w, h):
        import numpy as np
        self.np, self.w, self.h = np, w, h
        self.yy, self.xx = np.mgrid[0:h, 0:w]
        self.t0 = time.monotonic()

    def read(self):
        np, t = self.np, time.monotonic() - self.t0
        img = (((self.xx + self.yy + t * 60) % 256) // 2).astype(np.uint8)
        cx, cy = self.w / 2 + math.cos(t * 2) * self.w / 4, self.h / 2 + math.sin(t * 2) * self.h / 4
        img[(self.xx - cx) ** 2 + (self.yy - cy) ** 2 < (self.h / 7) ** 2] = 255
        return img


class MjpegHttp:
    """an IP camera's MJPEG stream (http://host:port/path, multipart/x-mixed-replace); no OpenCV needed"""

    def __init__(self, url):
        import urllib.request
        self.r = urllib.request.urlopen(url, timeout=10)
        if "multipart" not in self.r.headers.get("Content-Type", ""):
            raise SystemExit("%s is not an MJPEG stream (give the address of the stream itself, "
                             "for example .../stream.mjpg)" % url)
        self.buf = b""

    def read(self):
        import numpy as np
        from PIL import Image
        while True:
            a = self.buf.find(b"\xff\xd8")
            b = self.buf.find(b"\xff\xd9", a + 2) if a >= 0 else -1
            if b >= 0:
                jpg, self.buf = self.buf[a:b + 2], self.buf[b + 2:]
                try:
                    return True, np.asarray(Image.open(io.BytesIO(jpg)).convert("RGB"))[:, :, ::-1]
                except OSError:
                    continue
            d = self.r.read1(65536)
            if not d:
                return False, None
            self.buf += d


class Grabber:
    """camera number, video file, MJPEG address or 'test', read in its own thread; latest() is the
    newest picture"""

    def __init__(self, source, size):
        self.lock, self.frame, self.count, self.stop = threading.Lock(), None, 0, False
        self.pattern = self.cap = None
        self.file_fps = 0.0
        if source == "test":
            self.pattern = TestPattern(*size)
        elif source.startswith(("http://", "https://")):
            self.cap = MjpegHttp(source)
        else:
            if cv2 is None:
                raise SystemExit("a camera or a video file needs OpenCV (pip install opencv-python); "
                                 "--source test works without")
            src = int(source) if source.isdigit() else source
            self.cap = cv2.VideoCapture(src)
            if not self.cap.isOpened():
                raise SystemExit("cannot open video source %r (a camera number, a file, or test)" % source)
            if isinstance(src, int):
                self.cap.set(cv2.CAP_PROP_FRAME_WIDTH, size[0])
                self.cap.set(cv2.CAP_PROP_FRAME_HEIGHT, size[1])
            else:
                self.file_fps = self.cap.get(cv2.CAP_PROP_FPS) or 25.0
        threading.Thread(target=self.run, daemon=True).start()

    def run(self):
        while not self.stop:
            if self.pattern:
                f = self.pattern.read()
                time.sleep(1 / 60)
            else:
                ok, f = self.cap.read()
                if not ok:
                    if self.file_fps:
                        self.cap.set(cv2.CAP_PROP_POS_FRAMES, 0)      # a file plays again from the start
                        continue
                    time.sleep(0.05)
                    continue
                if self.file_fps:
                    time.sleep(1 / self.file_fps)
            with self.lock:
                self.frame, self.count = f, self.count + 1

    def latest(self, after):
        """the newest picture and its number, waiting for one newer than `after`"""
        t0 = time.monotonic()
        while time.monotonic() - t0 < 5:
            with self.lock:
                if self.frame is not None and self.count > after:
                    return self.frame, self.count
            time.sleep(0.002)
        raise SystemExit("no picture from the video source")


def encode(frame, size, quality, color):
    """camera picture (BGR or gray array) -> JPEG bytes"""
    if cv2 is not None:
        if frame.ndim == 3 and not color:
            frame = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
        if (frame.shape[1], frame.shape[0]) != tuple(size):
            frame = cv2.resize(frame, tuple(size), interpolation=cv2.INTER_AREA)
        ok, buf = cv2.imencode(".jpg", frame, [int(cv2.IMWRITE_JPEG_QUALITY), int(quality)])
        if not ok:
            raise RuntimeError("JPEG encode failed")
        return buf.tobytes()
    from PIL import Image
    im = Image.fromarray(frame if frame.ndim == 2 else frame[:, :, ::-1])
    if im.mode != "L" and not color:
        im = im.convert("L")
    if im.size != tuple(size):
        im = im.resize(tuple(size))
    out = io.BytesIO()
    im.save(out, "JPEG", quality=int(quality))
    return out.getvalue()


class Meter:
    """frames and bytes a second over the last few seconds"""

    def __init__(self, window=3.0):
        self.window, self.ev = window, []

    def add(self, n):
        t = time.monotonic()
        self.ev.append((t, n))
        while self.ev and t - self.ev[0][0] > self.window:
            self.ev.pop(0)

    def rates(self):
        if len(self.ev) < 2:
            return 0.0, 0.0
        dt = self.ev[-1][0] - self.ev[0][0]
        return ((len(self.ev) - 1) / dt, sum(n for _, n in self.ev[1:]) / dt / 1000) if dt > 0 else (0.0, 0.0)


# ------------------------------------------------------------------ PC1
def send(a):
    size = tuple(int(x) for x in a.size.lower().split("x"))
    g = Grabber(a.source, size)
    s = socket.create_connection((a.board, a.port))
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 32768)          # a full link is felt here, not queued
    print("connected to board 1 at %s:%d, source %s, %dx%d %s, quality %d, at most %d kB/s and %d frames/s"
          % (a.board, a.port, a.source, size[0], size[1], "colour" if a.color else "gray", a.quality, a.rate, a.fps))
    m, n, last, due, t_print, total = Meter(), 0, 0, time.monotonic(), 0.0, 0
    t_end = time.monotonic() + a.seconds if a.seconds else None
    try:
        while t_end is None or time.monotonic() < t_end:
            wait = due - time.monotonic()
            if wait > 0:
                time.sleep(wait)
            frame, last = g.latest(last)
            jpg = encode(frame, size, a.quality, a.color)
            s.sendall(HDR.pack(MAGIC, n, now_ms(), len(jpg)) + jpg)
            n += 1
            total += len(jpg)
            m.add(HDR.size + len(jpg))
            # the next picture when this one's bytes have had their time on the link, and not
            # sooner than the frame rate asks
            due = max(due, time.monotonic() - 0.25) + max((HDR.size + len(jpg)) / (a.rate * 1000.0), 1.0 / a.fps)
            if time.monotonic() - t_print > 1:
                t_print = time.monotonic()
                fps, kb = m.rates()
                print("\rsent %6d frames  %5.1f frames/s  %5.0f kB/s  %5.1f kB a frame " % (n, fps, kb, total / n / 1000),
                      end="", flush=True)
    except (KeyboardInterrupt, BrokenPipeError, ConnectionResetError) as e:
        print("\nstopped: %s" % (type(e).__name__))
    finally:
        g.stop = True
        try:
            s.shutdown(socket.SHUT_WR)
        except OSError:
            pass
        s.close()
    print("\nsent %d frames, %.1f MB" % (n, total / 1e6))


# ------------------------------------------------------------------ PC2
class Receiver:
    def __init__(self, board, port):
        self.s = socket.create_connection((board, port))
        self.buf = bytearray()
        self.m = Meter()
        self.frames = self.bad = self.lost = self.bytes = 0
        self.next_no = None
        self.age_ms = 0
        self.ages = []
        self.jpg = None
        self.closed = False
        self.lock = threading.Lock()

    def need(self, n):
        while len(self.buf) < n:
            d = self.s.recv(65536)
            if not d:
                return False
            self.buf.extend(d)
        return True

    def run(self, on_frame=None):
        from PIL import Image
        while self.need(HDR.size):
            magic, no, t_ms, ln = HDR.unpack_from(self.buf)
            if magic != MAGIC or ln > 8 << 20:
                print("\nnot a frame header: the stream is out of step")
                break
            if not self.need(HDR.size + ln):
                break
            jpg = bytes(self.buf[HDR.size:HDR.size + ln])
            del self.buf[:HDR.size + ln]
            try:
                Image.open(io.BytesIO(jpg)).verify()                  # a whole, well-formed JPEG
                good = True
            except Exception:
                good = False
            with self.lock:
                if self.next_no is not None and no > self.next_no:
                    self.lost += no - self.next_no
                self.next_no = no + 1
                self.frames += good
                self.bad += not good
                self.bytes += ln
                self.age_ms = now_ms() - t_ms
                self.ages.append(self.age_ms)
                if good:
                    self.jpg = jpg
            self.m.add(HDR.size + ln)
            if on_frame:
                on_frame(self)
        self.closed = True

    def status(self):
        fps, kb = self.m.rates()
        return "frames %6d  bad %d  missing %d  %5.1f frames/s  %5.0f kB/s  delay %4d ms" % (
            self.frames, self.bad, self.lost, fps, kb, self.age_ms)


def recv(a):
    r = Receiver(a.board, a.port)
    print("connected to board 2 at %s:%d, waiting for pictures" % (a.board, a.port))
    if a.nogui:
        last = [0.0]

        def tick(rr):
            if time.monotonic() - last[0] > 1:
                last[0] = time.monotonic()
                print("\r" + rr.status() + " ", end="", flush=True)
        try:
            r.run(tick)
        except KeyboardInterrupt:
            pass
        ages = sorted(r.ages)
        print("\nreceived %d good frames, %d bad, %d missing, %.1f MB; delay median %d ms, largest %d ms "
              "(delay is only meaningful when both PCs have the same clock)"
              % (r.frames, r.bad, r.lost, r.bytes / 1e6, ages[len(ages) // 2] if ages else 0, ages[-1] if ages else 0))
        return 0 if r.frames and not r.bad else 1
    threading.Thread(target=r.run, daemon=True).start()
    if cv2 is not None:
        import numpy as np
        title = "C1C2: decrypted by board 2 (q to close)"
        while not r.closed:
            with r.lock:
                jpg, r.jpg = r.jpg, None
            if jpg is not None:
                img = cv2.imdecode(np.frombuffer(jpg, np.uint8), cv2.IMREAD_UNCHANGED)
                cv2.putText(img, r.status(), (6, 16), cv2.FONT_HERSHEY_SIMPLEX, 0.4, 255, 1)
                cv2.imshow(title, img)
            if cv2.waitKey(5) & 0xFF == ord("q"):
                break
        cv2.destroyAllWindows()
    else:
        import tkinter as tk
        from PIL import Image, ImageTk
        root = tk.Tk()
        root.title("C1C2: decrypted by board 2")
        pic = tk.Label(root)
        pic.pack()
        txt = tk.Label(root, font=("TkFixedFont", 10))
        txt.pack()

        def tick():
            with r.lock:
                jpg, r.jpg = r.jpg, None
            if jpg is not None:
                pic.img = ImageTk.PhotoImage(Image.open(io.BytesIO(jpg)))
                pic.configure(image=pic.img)
            txt.configure(text=r.status() + ("   (connection closed)" if r.closed else ""))
            root.after(10, tick)
        tick()
        root.mainloop()
    print(r.status())
    return 0


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    ps = sub.add_parser("send", help="PC1: camera to board 1")
    ps.add_argument("board")
    ps.add_argument("port", nargs="?", type=int, default=PORT)
    ps.add_argument("--source", default="0", help="camera number, video file, MJPEG address (http://...), or test (default 0)")
    ps.add_argument("--size", default="640x480")
    ps.add_argument("--quality", type=int, default=70)
    ps.add_argument("--color", action="store_true")
    ps.add_argument("--rate", type=int, default=400, help="most kB/s to send (default 400)")
    ps.add_argument("--fps", type=int, default=30, help="most frames a second (default 30)")
    ps.add_argument("--seconds", type=float, default=0, help="stop after this long (default: run until Ctrl-C)")
    pr = sub.add_parser("recv", help="PC2: board 2 to the screen")
    pr.add_argument("board")
    pr.add_argument("port", nargs="?", type=int, default=PORT)
    pr.add_argument("--nogui", action="store_true", help="no window: count and check the frames")
    a = p.parse_args()
    return send(a) if a.cmd == "send" else recv(a)


if __name__ == "__main__":
    sys.exit(main() or 0)
