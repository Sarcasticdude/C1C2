#!/usr/bin/env python3
"""
c2_blast.py -- Windows partner for `nictest duplex` (Concordia-2 Ethernet line-rate test).

Sends 1514-byte frames to the board as fast as the NIC can take them, using Npcap's send
queue (one call hands the driver thousands of pre-built frames, which is how Windows reaches
gigabit line rate from user space), and measures what the board sends back from Windows' own
adapter byte counters, so receiving costs the PC no CPU.

Needs: Python 3.8+, Npcap (installed with Wireshark), optionally `pip install psutil` for the
receive-side rate. Run in an Administrator terminal.

  python c2_blast.py --list                       # show capture devices
  python c2_blast.py --dev 2 --nic "Ethernet" --secs 20

Frames: dst 02:c2:00:00:00:01 (the board), src 02:00:00:00:00:10, ethertype 0x88B6,
payload = 4-byte big-endian sequence number, then byte i (i >= 18) = (seq + i) & 0xFF.
`nictest duplex` byte-checks a sample of these.
"""
import argparse, ctypes, os, struct, sys, time
from ctypes import POINTER, Structure, byref, c_char_p, c_int, c_long, c_uint, c_void_p, create_string_buffer

FLEN = 1514
BOARD_MAC = bytes.fromhex("02c200000001")
SRC_MAC = bytes.fromhex("020000000010")
CEILING = 984.4          # Mb/s of 1514-byte frames at 1 Gb/s (preamble + FCS + IFG = 24 B overhead)

# ---------------------------------------------------------------- Npcap via ctypes
if sys.platform != "win32":
    sys.exit("c2_blast.py is for Windows (Npcap). On Linux, use pktgen.")
npcap_dir = os.path.join(os.environ.get("SystemRoot", r"C:\Windows"), "System32", "Npcap")
if os.path.isdir(npcap_dir):
    os.add_dll_directory(npcap_dir)
try:
    wpcap = ctypes.CDLL("wpcap.dll")
except OSError:
    sys.exit("wpcap.dll not found: install Npcap (https://npcap.com, it also comes with Wireshark)")

class pcap_if(Structure):
    pass
pcap_if._fields_ = [("next", POINTER(pcap_if)), ("name", c_char_p), ("description", c_char_p),
                    ("addresses", c_void_p), ("flags", c_uint)]

class timeval(Structure):
    _fields_ = [("tv_sec", c_long), ("tv_usec", c_long)]      # long is 32-bit on Windows

class pcap_pkthdr(Structure):
    _fields_ = [("ts", timeval), ("caplen", c_uint), ("len", c_uint)]

wpcap.pcap_findalldevs.argtypes = [POINTER(POINTER(pcap_if)), c_char_p]
wpcap.pcap_findalldevs.restype = c_int
wpcap.pcap_freealldevs.argtypes = [POINTER(pcap_if)]
wpcap.pcap_open_live.argtypes = [c_char_p, c_int, c_int, c_int, c_char_p]
wpcap.pcap_open_live.restype = c_void_p
wpcap.pcap_close.argtypes = [c_void_p]
wpcap.pcap_geterr.argtypes = [c_void_p]
wpcap.pcap_geterr.restype = c_char_p
wpcap.pcap_sendqueue_alloc.argtypes = [c_uint]
wpcap.pcap_sendqueue_alloc.restype = c_void_p
wpcap.pcap_sendqueue_queue.argtypes = [c_void_p, POINTER(pcap_pkthdr), c_char_p]
wpcap.pcap_sendqueue_queue.restype = c_int
wpcap.pcap_sendqueue_transmit.argtypes = [c_void_p, c_void_p, c_int]
wpcap.pcap_sendqueue_transmit.restype = c_uint
wpcap.pcap_sendqueue_destroy.argtypes = [c_void_p]

def devices():
    errbuf = create_string_buffer(256)
    alldevs = POINTER(pcap_if)()
    if wpcap.pcap_findalldevs(byref(alldevs), errbuf) != 0:
        sys.exit("pcap_findalldevs: " + errbuf.value.decode(errors="replace"))
    out, d = [], alldevs
    while d:
        out.append((d.contents.name, (d.contents.description or b"").decode(errors="replace")))
        d = d.contents.next
    wpcap.pcap_freealldevs(alldevs)
    return out

def frame(seq):
    hdr = BOARD_MAC + SRC_MAC + b"\x88\xb6" + struct.pack(">I", seq & 0xFFFFFFFF)
    body = bytes(((seq + i) & 0xFF) for i in range(18, FLEN))
    return hdr + body

# ---------------------------------------------------------------- main
ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
ap.add_argument("--list", action="store_true", help="list Npcap devices and exit")
ap.add_argument("--dev", help="device number from --list, or part of its description (e.g. Realtek)")
ap.add_argument("--nic", help='Windows adapter name for the RX counter, e.g. "Ethernet" (needs psutil)')
ap.add_argument("--secs", type=int, default=20)
ap.add_argument("--batch", type=int, default=4096, help="frames per send-queue call")
a = ap.parse_args()

devs = devices()
if a.list or a.dev is None:
    for i, (name, desc) in enumerate(devs):
        print(f"{i:2d}  {desc}\n    {name.decode()}")
    if a.dev is None:
        print("\npick one with --dev <number> (the adapter cabled to the board)")
    sys.exit(0)
if a.dev.isdigit():
    name, desc = devs[int(a.dev)]
else:
    hits = [d for d in devs if a.dev.lower() in d[1].lower()]
    if len(hits) != 1:
        sys.exit(f"--dev {a.dev!r} matches {len(hits)} devices; use the number from --list")
    name, desc = hits[0]

psutil = None
if a.nic:
    try:
        import psutil
        if a.nic not in psutil.net_io_counters(pernic=True):
            sys.exit(f"--nic {a.nic!r} not found; Windows names: {list(psutil.net_io_counters(pernic=True))}")
    except ImportError:
        print("(psutil not installed: no RX rate. pip install psutil)")

errbuf = create_string_buffer(256)
p = wpcap.pcap_open_live(name, 65536, 0, 1, errbuf)
if not p:
    sys.exit("pcap_open_live: " + errbuf.value.decode(errors="replace"))

print(f"device : {desc}")
print(f"frames : {FLEN} B to {BOARD_MAC.hex(':')}, ethertype 0x88b6, {a.batch} per send-queue call")
print("building send queue ...", flush=True)
q = wpcap.pcap_sendqueue_alloc(a.batch * (ctypes.sizeof(pcap_pkthdr) + FLEN))
h = pcap_pkthdr(timeval(0, 0), FLEN, FLEN)
for s in range(a.batch):
    if wpcap.pcap_sendqueue_queue(q, byref(h), frame(s)) != 0:
        sys.exit("pcap_sendqueue_queue failed")

def rx_bytes():
    return psutil.net_io_counters(pernic=True)[a.nic].bytes_recv if psutil else 0

print(f"\n sec   PC TX Mb/s   PC RX Mb/s (= board TX)    ceiling {CEILING}")
t0 = tl = time.perf_counter()
sent_l = sent = 0
rx0 = rxl = rx_bytes()
sec = 0
while True:
    n = wpcap.pcap_sendqueue_transmit(p, q, 0)            # 0 = as fast as possible
    if n == 0:
        sys.exit("pcap_sendqueue_transmit: " + (wpcap.pcap_geterr(p) or b"?").decode(errors="replace"))
    sent += n
    t = time.perf_counter()
    if t - tl >= 1.0:
        rx = rx_bytes()
        sec += 1
        tx_mbps = (sent - sent_l) * 8 / (t - tl) / 1e6 * FLEN / (FLEN + ctypes.sizeof(pcap_pkthdr))
        rx_mbps = (rx - rxl) * 8 / (t - tl) / 1e6
        print(f"{sec:4d}   {tx_mbps:10.1f}   {rx_mbps:10.1f}" if psutil else f"{sec:4d}   {tx_mbps:10.1f}        -")
        sent_l, rxl, tl = sent, rx, t
        if t - t0 >= a.secs:
            break

dt = time.perf_counter() - t0
frames = sent // (ctypes.sizeof(pcap_pkthdr) + FLEN)
print(f"\ntotal: sent {frames} frames, {frames * FLEN * 8 / dt / 1e6:.1f} Mb/s average over {dt:.1f} s")
if psutil:
    print(f"       received {(rx_bytes() - rx0) * 8 / dt / 1e6:.1f} Mb/s average on {a.nic!r} (board -> PC)")
wpcap.pcap_sendqueue_destroy(q)
wpcap.pcap_close(p)
