"""Diagrams of the C1C2 reports, as inline SVG. Run build.py, not this file."""
import sys

FONT = "Liberation Sans, Arial, sans-serif"
STYLE = """
text{font-family:%s;fill:#1c1c1c}
.app{fill:#e6eefa;stroke:#2f5d9b}
.sec{fill:#e3f2e7;stroke:#2e7d4f}
.shr{fill:#fff1cf;stroke:#a87400}
.ext{fill:#f1f1f1;stroke:#6b6b6b}
.pln{fill:#ffffff;stroke:#555}
.zapp{fill:#f7faff;stroke:#2f5d9b;stroke-dasharray:6 3}
.zsec{fill:#f5fbf6;stroke:#2e7d4f;stroke-dasharray:6 3}
.zext{fill:#fafafa;stroke:#888;stroke-dasharray:6 3}
.ln{stroke:#333;stroke-width:1.2;fill:none}
.lnd{stroke:#333;stroke-width:1.2;fill:none;stroke-dasharray:4 3}
.life{stroke:#888;stroke-width:1;stroke-dasharray:3 3}
""" % FONT


def esc(t):
    return t.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


class Svg:
    def __init__(self, w, h, name):
        self.w, self.h, self.name, self.e = w, h, name, []

    def _fit(self, t, w, fs, bold=False):
        est = len(t) * fs * (0.56 if bold else 0.52)
        if est > w:
            print("  [%s] text may overflow (%d > %d): %s" % (self.name, est, w, t), file=sys.stderr)

    def rect(self, x, y, w, h, cls="ext", rx=4):
        self.e.append('<rect x="%g" y="%g" width="%g" height="%g" rx="%g" class="%s"/>' % (x, y, w, h, rx, cls))

    def text(self, x, y, t, anchor="middle", fs=10.5, bold=False, italic=False, fill=None, halo=False):
        a = ' font-weight="bold"' if bold else ""
        a += ' paint-order="stroke" stroke="#fff" stroke-width="4" stroke-linejoin="round"' if halo else ""
        a += ' font-style="italic"' if italic else ""
        a += ' fill="%s"' % fill if fill else ""
        self.e.append('<text x="%g" y="%g" text-anchor="%s" font-size="%g"%s>%s</text>' % (x, y, anchor, fs, a, esc(t)))

    def box(self, x, y, w, h, lines, cls="ext", fs=10.5, lh=13, bold_first=True):
        self.rect(x, y, w, h, cls)
        n = len(lines)
        y0 = y + h / 2 - (n - 1) * lh / 2 + fs * 0.36
        for i, t in enumerate(lines):
            b = bold_first and i == 0
            self._fit(t, w - 6, fs, b)
            self.text(x + w / 2, y0 + i * lh, t, fs=fs, bold=b)

    def zone(self, x, y, w, h, title, cls):
        self.rect(x, y, w, h, cls, rx=6)
        self.text(x + 10, y + 16, title, anchor="start", fs=11.5, bold=True)

    def line(self, pts, arrow="end", dash=False):
        d = "M" + " L".join("%g %g" % p for p in pts)
        m = ""
        if arrow in ("end", "both"):
            m += ' marker-end="url(#ah)"'
        if arrow == "both":
            m += ' marker-start="url(#ahs)"'
        self.e.append('<path d="%s" class="%s"%s/>' % (d, "lnd" if dash else "ln", m))

    def label(self, x, y, t, anchor="middle", fs=9.5):
        self.text(x, y, t, anchor=anchor, fs=fs, italic=True, fill="#333")

    def out(self):
        return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %g %g" width="100%%" class="dia">'
                '<defs><marker id="ah" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto">'
                '<path d="M0 0 L10 5 L0 10 z" fill="#333"/></marker>'
                '<marker id="ahs" viewBox="0 0 10 10" refX="1" refY="5" markerWidth="7" markerHeight="7" orient="auto">'
                '<path d="M10 0 L0 5 L10 10 z" fill="#333"/></marker></defs>'
                '<style>%s</style>%s</svg>') % (self.w, self.h, STYLE, "".join(self.e))


# --------------------------------------------------------------------------- SoC
def soc():
    s = Svg(700, 640, "soc")
    # application zone
    s.zone(10, 10, 680, 300, "Application zone (Concordia-2, runs Linux)", "zapp")
    s.box(25, 38, 255, 72, ["Concordia-2 core", "RV64IMAC, Sv39, M/S/U modes",
                            "I and D cache 16 KB each, boot ROM 1 KB", "JTAG debug module (gated)"], "app")
    s.box(295, 38, 120, 72, ["SD DMA engine", "card blocks", "to DDR"], "app")
    s.box(430, 38, 130, 72, ["NIC (c2_eth_nic)", "1G MAC, ring DMA", "RGMII or SGMII"], "app")
    s.box(575, 38, 100, 72, ["Board I/O", "UART, SD card,", "Ethernet PHY,", "DDR3, JTAG"], "ext")
    s.box(25, 135, 650, 28, ["AXI4 crossbar (PULP axi_xbar): 64-bit data, 6 masters, 8 slaves"], "app")
    for x in (120, 200, 355, 495):
        s.line([(x, 110), (x, 135)], "both" if x != 120 else "end")
    s.label(124, 126, "fetch", "start")
    s.label(204, 126, "data, debug", "start")
    # slaves
    sl = [(25, 100, ["DDR3 512 MB", "(MIG)", "0x8000_0000"]),
          (130, 125, ["APB bus", "UART x2, GPIO, SPI x2,", "I2C, timer (PTC), PLIC"]),
          (260, 70, ["CLINT,", "boot ROM"]),
          (335, 70, ["SD card", "controller,", "DMA regs"]),
          (410, 65, ["NIC", "registers"])]
    for x, w, t in sl:
        s.box(x, 190, w, 70, t, "app", bold_first=(t[0] != "CLINT,"))
        s.line([(x + w / 2, 163), (x + w / 2, 190)])
    s.text(25, 280, "The 16 MB shared window (0x8500_0000) inside the DDR3 is the only memory", "start", 9.5, italic=True)
    s.text(25, 293, "both zones use after boot. Linux leaves it out of its own memory.", "start", 9.5, italic=True)
    # between the zones
    s.box(440, 335, 125, 52, ["Mailbox", "two AXI4-Lite ports,", "pointer check"], "shr")
    s.box(580, 335, 100, 52, ["Guard +", "AXI-Lite to", "AXI4 bridge"], "shr")
    s.line([(502, 163), (502, 335)])
    s.label(506, 240, "slave:", "start")
    s.label(506, 252, "mailbox", "start")
    s.label(506, 264, "0x2000_6000", "start")
    s.line([(630, 335), (630, 163)])
    s.label(634, 240, "master:", "start")
    s.label(634, 252, "secure", "start")
    s.label(634, 264, "core", "start")
    s.line([(130, 425), (130, 310)])
    s.label(136, 352, "C2_RELEASE: core out of reset", "start")
    s.label(136, 365, "C2_DEBUG_EN: debug module allowed", "start")
    s.line([(440, 361), (402, 361)])
    s.label(398, 352, "interrupt to PLIC", "end")
    s.label(398, 377, "(source 9)", "end")
    # secure zone
    s.zone(10, 425, 680, 205, "Secure zone (Concordia-1 v2, runs the token)", "zsec")
    s.box(25, 452, 210, 62, ["Concordia-1 v2 core", "RV32IMAC + scalar crypto (Zk)", "+ PQC instructions, PMP, M/U modes"], "sec")
    s.box(25, 522, 210, 40, ["Boot ROM 32 KB, ITCM 64 KB,", "DTCM 32 KB (block RAM)"], "sec", bold_first=False)
    s.box(25, 570, 210, 48, ["TRNG", "16 ring oscillators, health tests,", "SHA-256 conditioner, read as seed CSR"], "sec")
    s.box(255, 452, 420, 24, ["Private AXI4-Lite bus (no Wishbone)"], "sec")
    s.line([(235, 464), (255, 464)], "both")
    s.box(255, 505, 95, 58, ["Console", "UART", "0x2000_0000"], "sec")
    s.box(360, 505, 95, 58, ["Machine", "timer", "0x2000_0C00"], "sec")
    s.box(465, 505, 210, 58, ["System control 0x2000_0600", "C2_RELEASE, APP_LOCK,", "C2_DEBUG_EN, guard counters"], "sec")
    for x in (302, 407, 570):
        s.line([(x, 476), (x, 505)])
    s.line([(502, 452), (502, 387)], "both")
    s.line([(630, 452), (630, 387)])
    s.text(255, 590, "After APP_LOCK the guard lets the secure core reach the shared", "start", 9.5, italic=True)
    s.text(255, 603, "window only. Before it: all of DDR and the device registers (boot).", "start", 9.5, italic=True)
    return s.out()


# --------------------------------------------------------------------------- secure core pipeline
def c1pipe():
    s = Svg(700, 330, "c1pipe")
    st = [("IF1", ["address to", "ROM / ITCM"]),
          ("IF2", ["3-word queue,", "aligner, RV32C", "expansion"]),
          ("ID", ["decode,", "register read,", "bypass select,", "hazard check"]),
          ("EX", ["ALU, branch", "compare,", "address,", "load request"]),
          ("MEM", ["load/store,", "CSR, traps,", "multi-cycle", "units"]),
          ("WB", ["register", "write,", "retire trace"])]
    x, w, g = 15, 100, 14
    for i, (n, t) in enumerate(st):
        s.box(x, 20, w, 82, [n] + t, "sec")
        if i < 5:
            s.line([(x + w, 61), (x + w + g, 61)])
        x += w + g
    s.box(15, 135, 214, 50, ["Instruction port", "boot ROM 32 KB, ITCM 64 KB", "request now, data next cycle"], "pln")
    s.line([(65, 102), (65, 135)], "both")
    s.box(357, 135, 214, 50, ["Data port (tightly coupled)", "DTCM 32 KB, ITCM also readable", "loads from EX, stores from MEM"], "pln")
    s.line([(407, 102), (407, 135)], "both")
    s.line([(521, 102), (521, 135)], "both")
    s.box(15, 215, 150, 100, ["MEM-stage units", "MUL 2 cycles", "DIV 34 cycles, constant", "PQC 4 cycles", "AES, SHA-2, CLMUL 1 cycle", "atomic (A) operations"], "sec", lh=13.5)
    s.box(180, 215, 150, 100, ["CSRs", "machine + user mode", "PMP, 16 regions", "seed CSR (TRNG)", "cycle and instruction", "counters"], "sec", lh=13.5)
    s.box(345, 215, 170, 100, ["Peripheral port", "registered request / ack", "to AXI4-Lite master", "0x2000_0000 secure devices", "0x8000_0000 application", "zone (through the guard)"], "pln", lh=13.5)
    s.box(530, 215, 155, 100, ["Fault countermeasures", "shadowed security CSRs", "hardened program counter", "register-file SECDED check", "dummy instructions", "fatal / recoverable alerts"], "sec", lh=13.5)
    s.line([(540, 102), (540, 122), (590, 122), (590, 200), (90, 200), (90, 215)], "end", dash=True)
    s.line([(255, 200), (255, 215)], "end", dash=True)
    s.line([(430, 200), (430, 215)], "end", dash=True)
    s.label(596, 150, "used from", "start")
    s.label(596, 162, "the MEM stage", "start")
    return s.out()


# --------------------------------------------------------------------------- application core
def c2core():
    s = Svg(700, 345, "c2core")
    s.box(15, 20, 165, 96, ["Fetch (ifu_v2b)", "4-word queue, RVC expansion", "BHT 128 rows x 2, 2-bit", "BTB 32 rows x 2 (indirect)", "return stack 8 entries", "direct jumps taken in fetch"], "app", lh=13.5)
    names = [("ID", ["decode,", "register read"]), ("EXE", ["ALU, branch,", "forwarding"]),
             ("MEM", ["load / store,", "traps"]), ("WB", ["register", "write"])]
    x = 200
    s.line([(180, 68), (200, 68)])
    for i, (n, t) in enumerate(names):
        s.box(x, 36, 108, 64, [n] + t, "app")
        if i < 3:
            s.line([(x + 108, 68), (x + 122, 68)])
        x += 122
    s.box(15, 150, 165, 62, ["I-cache", "16 KB, 4 ways, 128 sets,", "32-byte lines"], "app")
    s.box(15, 225, 165, 46, ["I-TLB", "32 entries"], "app")
    s.line([(97, 116), (97, 150)], "both")
    s.box(200, 150, 150, 62, ["Multiply / divide", "multi-cycle units with a", "reorder buffer (32 entries)"], "app")
    s.line([(376, 100), (376, 125), (275, 125), (275, 150)], "both")
    s.box(365, 150, 150, 62, ["Load/store unit", "load and store", "queues"], "app")
    s.line([(498, 100), (498, 125), (440, 125), (440, 150)], "both")
    s.box(530, 150, 155, 62, ["D-cache", "16 KB, 4 ways, 128 sets,", "32-byte lines"], "app")
    s.line([(515, 181), (530, 181)], "both")
    s.box(365, 225, 150, 46, ["D-TLB", "32 entries"], "app")
    s.line([(440, 212), (440, 225)], "both")
    s.box(200, 225, 150, 46, ["Page-table walker", "Sv39, hardware"], "app")
    s.line([(180, 248), (200, 248)], "both")
    s.line([(350, 248), (365, 248)], "both")
    s.box(530, 225, 155, 46, ["CSRs: M / S / U modes,", "PMP 8 regions"], "app", bold_first=False)
    s.box(15, 295, 670, 34, ["AXI4 master ports to the crossbar: instruction fetch, load/store data. The debug module has its own (system bus)."], "pln", bold_first=False)
    for xx in (97, 275, 607):
        s.line([(xx, 271), (xx, 295)], "both")
    return s.out()


# --------------------------------------------------------------------------- mailbox FSM
def mbxfsm():
    s = Svg(700, 215, "mbxfsm")
    s.box(15, 30, 110, 50, ["IDLE", "READY = 1"], "shr")
    s.box(175, 30, 110, 50, ["SANITIZE", "one cycle"], "shr")
    s.box(345, 30, 140, 50, ["REQ_PENDING", "interrupt to secure core"], "shr")
    s.box(555, 30, 130, 50, ["RESP_READY", "interrupt to Linux"], "shr")
    s.box(345, 135, 140, 50, ["AUTO_ERROR", "RV = bad arguments"], "shr")
    s.line([(125, 55), (175, 55)])
    s.label(150, 46, "VALID")
    s.line([(285, 55), (345, 55)])
    s.label(315, 46, "pointers ok")
    s.line([(485, 55), (555, 55)])
    s.label(520, 46, "DONE or")
    s.label(520, 72, "ERROR")
    s.line([(230, 80), (230, 160), (345, 160)])
    s.label(236, 130, "a pointer outside", "start")
    s.label(236, 142, "the shared window", "start")
    s.line([(485, 160), (620, 160), (620, 80)])
    s.line([(620, 30), (620, 10), (70, 10), (70, 30)])
    s.label(345, 22, "RESP_ACK written by the application side")
    s.text(15, 205, "VALID, RESP_ACK: written by the application side.  DONE, ERROR: written by the secure side.", "start", 9.5, italic=True)
    return s.out()


# --------------------------------------------------------------------------- request sequence
def reqseq():
    s = Svg(700, 380, "reqseq")
    cols = [(90, "Linux program", ["libc1p11"], "app"), (260, "Driver c1mbx", ["/dev/c1mbx"], "app"),
            (430, "Mailbox", ["hardware"], "shr"), (600, "Token", ["secure core"], "sec")]
    for x, n, t, c in cols:
        s.box(x - 70, 10, 140, 38, [n] + t, c)
        s.e.append('<line x1="%g" y1="48" x2="%g" y2="370" class="life"/>' % (x, x))
    steps = [(0, 1, "ioctl C1MBX_CALL (command, parameters, data)"),
             (1, 2, "copy into the shared window; write CMD, pointers, VALID"),
             (2, 3, "pointer check passed: interrupt, request pending"),
             (3, 3, "read parameters and data from the window; do the work"),
             (3, 2, "write the answer into the window; RV, OUTPUT_LEN, DONE"),
             (2, 1, "interrupt (PLIC source 9): response ready"),
             (1, 2, "read RV and lengths; write RESP_ACK"),
             (1, 0, "copy the answer out; ioctl returns")]
    y = 78
    for a, b, t in steps:
        xa, xb = cols[a][0], cols[b][0]
        if a == b:
            s.line([(xa, y), (xa + 30, y), (xa + 30, y + 14), (xa + 2, y + 14)])
            s.text(xa - 8, y + 9, t, "end", 9.5, halo=True)
            y += 42
            continue
        s.line([(xa, y), (xb, y)])
        s.text((xa + xb) / 2, y - 6, t, "middle", 9.5, halo=True)
        y += 38
    return s.out()


# --------------------------------------------------------------------------- secure boot
def boot():
    s = Svg(700, 470, "boot")
    s.zone(10, 10, 430, 450, "Secure core", "zsec")
    s.zone(455, 10, 235, 450, "Application core", "zapp")
    b = [(40, ["1  Boot ROM starts (block RAM in the bitstream)"], 30),
         (88, ["2  Reads the FSBL image: SD card block 128, or the console",
               "through the application zone's SD controller and DMA engine"], 42),
         (148, ["3  Checks the copy in the ITCM: format, key id, version floor,",
                "ML-DSA-44 signature of the header, SHA-256 of the payload"], 42),
         (208, ["4  FSBL = token + loader starts: TRNG check, DRBG, identity"], 30),
         (256, ["5  Reads the signed manifest (block 384) into DDR and checks it",
                "the same way"], 42),
         (316, ["6  Loads each image into DDR (OpenSBI, kernel, device tree, ...)",
                "and compares the SHA-256 of the DDR copy with the manifest"], 42),
         (376, ["7  Writes APP_LOCK and C2_RELEASE; the token then serves",
                "the mailbox"], 42)]
    for i, (y, t, h) in enumerate(b):
        s.box(25, y, 400, h, t, "sec", bold_first=False)
        if i < len(b) - 1:
            s.line([(225, y + h), (225, b[i + 1][0])])
    s.box(470, 40, 205, 320, ["Held in reset", "", "Cannot run, cannot be debugged", "(unless a development image", "sets C2_DEBUG_EN before the lock)"], "ext")
    s.box(470, 376, 205, 72, ["Jump ROM: a0 = 0, a1 = 0x87F0_0000,", "jump to 0x8000_0000", "OpenSBI, then Linux"], "app", bold_first=False)
    s.line([(425, 397), (470, 397)])
    s.text(25, 440, "Any check that fails: the reason is printed on the secure console and", "start", 9.5, italic=True)
    s.text(25, 453, "the application core stays in reset.", "start", 9.5, italic=True)
    return s.out()


# --------------------------------------------------------------------------- demo
def demo():
    s = Svg(700, 300, "demo")
    s.box(5, 60, 95, 90, ["PC 1", "camera", "c1video.py send", "plain frames"], "ext")
    s.box(600, 60, 95, 90, ["PC 2", "screen", "c1video.py recv", "plain frames"], "ext")
    for x, n, brd, role in ((135, "Board 1 (sender)", "c1relay_b1 send", "seals"), (405, "Board 2 (receiver)", "c1relay_b2 recv", "opens")):
        s.zone(x, 20, 160, 265, n, "zext")
        s.box(x + 10, 46, 140, 86, ["Linux on Concordia-2", brd, "TCP in, TCP out", "libc1p11 + c1mbx driver"], "app")
        s.box(x + 10, 152, 140, 34, ["Mailbox + shared window"], "shr", bold_first=False)
        s.box(x + 10, 206, 140, 66, ["Token on Concordia-1", role + " each 4 KB record", "AES-256-GCM", "keys stay here"], "sec")
        s.line([(x + 80, 132), (x + 80, 152)], "both")
        s.line([(x + 80, 186), (x + 80, 206)], "both")
    s.line([(100, 90), (145, 90)])
    s.label(118, 82, "TCP")
    s.label(118, 104, "15011")
    s.line([(285, 90), (415, 90)])
    s.label(350, 70, "sealed records")
    s.label(350, 82, "TCP 15010")
    s.line([(555, 90), (600, 90)])
    s.label(582, 82, "TCP")
    s.label(582, 104, "15011")
    s.line([(285, 239), (415, 239)], "both", dash=True)
    s.label(350, 218, "handshake once:")
    s.label(350, 230, "ML-KEM-1024,")
    s.label(350, 256, "ML-DSA-44 both ways")
    s.text(350, 296, "All links are Ethernet through one switch. The handshake messages travel on the same TCP connection as the records.", "middle", 9.5, italic=True)
    return s.out()


# --------------------------------------------------------------------------- software stack
def swstack():
    s = Svg(700, 330, "swstack")
    s.zone(10, 10, 420, 310, "Application zone: Linux 6.6 on Concordia-2", "zapp")
    s.box(25, 36, 125, 44, ["c1relay", "demo relay"], "app")
    s.box(160, 36, 125, 44, ["p11test, p11bench,", "p11rand, p11dl"], "app", bold_first=False)
    s.box(295, 36, 120, 44, ["any PKCS #11", "program (dlopen)"], "app", bold_first=False)
    s.box(25, 100, 390, 44, ["libc1p11.a / libc1p11.so", "PKCS #11 v3.2 calls turned into mailbox requests"], "app")
    s.box(25, 164, 250, 44, ["Kernel driver c1mbx (/dev/c1mbx)", "one ioctl per request, sleeps on the interrupt"], "app")
    s.box(290, 164, 125, 44, ["/dev/mem", "fallback, polled"], "ext")
    s.box(25, 228, 190, 44, ["Kernel driver c2eth", "NIC, interrupt mode"], "app")
    s.box(230, 228, 185, 44, ["OpenSBI v1.4", "machine mode, timer, console"], "app")
    for x in (87, 222, 355):
        s.line([(x, 80), (x, 100)])
    s.line([(150, 144), (150, 164)])
    s.line([(352, 144), (352, 164)], dash=True)
    s.box(445, 120, 85, 88, ["Mailbox", "registers", "+ 16 MB", "shared", "window"], "shr")
    s.line([(415, 186), (445, 186)], "both")
    s.zone(545, 10, 145, 310, "Secure zone", "zsec")
    s.box(557, 36, 121, 60, ["Boot ROM", "ML-DSA-44 verify", "SHA-256"], "sec")
    s.box(557, 110, 121, 108, ["Token (FSBL)", "PKCS #11 service", "ML-KEM-1024", "ML-DSA-44", "HKDF, HMAC", "AES-256-GCM, DRBG"], "sec", lh=14)
    s.box(557, 232, 121, 44, ["Second boot stage", "manifest, images"], "sec")
    s.line([(530, 164), (557, 164)], "both")
    s.text(25, 298, "Everything in the secure zone is bare-metal C on the secure core; no operating system.", "start", 9.5, italic=True)
    return s.out()


# --------------------------------------------------------------------------- DDR map
def ddrmap():
    s = Svg(700, 150, "ddrmap")
    segs = [(15, 70, "OpenSBI", "0x8000_0000", "app"), (85, 150, "Linux kernel and memory", "0x8020_0000", "app"),
            (235, 80, "NIC buffers", "0x8400_0000", "ext"), (315, 95, "Shared window", "0x8500_0000", "shr"),
            (410, 80, "extra files", "0x8600_0000", "app"), (490, 70, "device tree", "0x87F0_0000", "app"),
            (560, 125, "rest of Linux memory", "", "app")]
    for x, w, n, a, c in segs:
        s.box(x, 40, w, 46, [n], c, bold_first=False)
        s.text(x + 2, 100, a, "start", 9)
    s.text(685, 100, "0x9FFF_FFFF", "end", 9)
    s.text(15, 26, "DDR3, 512 MB, as both cores address it (not to scale)", "start", 10.5, bold=True)
    s.e.append('<path d="M235 112 L235 120 L410 120 L410 112" class="ln"/>')
    s.text(322, 135, "32 MB that the device tree keeps out of Linux's memory (no-map), accessed uncached", "middle", 9.5, italic=True)
    return s.out()


# --------------------------------------------------------------------------- TRNG
def trng():
    s = Svg(700, 92, "trng")
    b = [(10, 120, ["16 ring oscillators", "7 to 47 stages,", "all different"]),
         (145, 105, ["Sampler", "2 flip-flops per", "ring, then XOR"]),
         (265, 115, ["Health tests", "repetition count,", "proportion, Markov"]),
         (395, 95, ["1024-bit", "window, fully", "passed"]),
         (505, 95, ["SHA-256", "conditioner"]),
         (615, 75, ["seed CSR", "16 bits a", "read"])]
    for i, (x, w, t) in enumerate(b):
        s.box(x, 15, w, 62, t, "sec", bold_first=(i not in (3,)))
        if i < len(b) - 1:
            s.line([(x + w, 46), (b[i + 1][0], 46)])
    return s.out()


# =========================================================================== secure boot report
def _flow(s, x, w, items, gap=16, fs=10, lh=13):
    """vertical flow: items = (lines, class[, height]); returns the y range of each box"""
    y, pos = items[0][3] if len(items[0]) > 3 else 20, []
    for i, it in enumerate(items):
        lines, cls = it[0], it[1]
        h = it[2] if len(it) > 2 and it[2] else 12 + lh * len(lines)
        s.box(x, y, w, h, lines, cls, fs=fs, lh=lh, bold_first=False)
        pos.append((y, y + h))
        if i < len(items) - 1:
            s.line([(x + w / 2, y + h), (x + w / 2, y + h + gap)])
        y += h + gap
    return pos


def sb_chain():
    s = Svg(700, 250, "sb_chain")
    b = [(12, "sec", ["Boot ROM (ZSBL)", "holds the boot public", "key, ML-DSA-44,", "1312 bytes"]),
         (186, "sec", ["FSBL image", "token + loader,", "holds the same key", "37,652 bytes"]),
         (360, "shr", ["Manifest", "list of images:", "place, length, load", "address, SHA-256"]),
         (534, "app", ["Application images", "OpenSBI, kernel,", "device tree,", "extra files"])]
    for x, c, t in b:
        s.box(x, 52, 154, 78, t, c)
    for x, t1, t2 in ((166, "signature", "+ SHA-256"), (340, "signature", "+ SHA-256"), (514, "SHA-256", "of each")):
        s.line([(x, 91), (x + 20, 91)])
        s.label(x + 10, 30, t1)
        s.label(x + 10, 42, t2)
    s.text(12, 16, "Each link is checked by the stage to its left, on the secure core, before anything of it is used.", "start", 10, italic=True)
    rows = [("Stored in", ["bitstream (block RAM,", "no write port)"], ["SD card, block 128", "(or sent over the console)"],
             ["SD card, block 384"], ["SD card, blocks named", "in the manifest"]),
            ("Runs or lies in", ["secure core, address 0"], ["secure core, ITCM", "0x1000_0000"],
             ["DDR3 0x85F0_0000", "(read only by the FSBL)"], ["DDR3, then run by the", "application core"])]
    y = 150
    for name, *cells in rows:
        for (x, c, t), cell in zip(b, cells):
            for i, ln in enumerate(cell):
                s.text(x + 77, y + 12 + i * 12, ln, fs=9.3)
        s.text(12, y - 2, name + ":", "start", 9.3, bold=True)
        y += 48
    return s.out()


def sb_hw():
    s = Svg(700, 330, "sb_hw")
    s.zone(10, 10, 300, 310, "Secure zone", "zsec")
    s.zone(390, 10, 300, 310, "Application zone", "zapp")
    s.box(25, 36, 130, 56, ["Boot ROM 32 KB", "block RAM without", "a write port"], "sec")
    s.box(165, 36, 130, 56, ["ITCM 64 KB", "the FSBL runs here", "(DTCM 32 KB: data)"], "sec")
    s.box(25, 112, 270, 46, ["Concordia-1 core", "fetches only from the ROM and the ITCM"], "sec")
    s.line([(90, 92), (90, 112)], "both")
    s.line([(230, 92), (230, 112)], "both")
    s.box(25, 236, 270, 70, ["System control, CTRL at 0x2000_0600", "bits: 0 C2_RELEASE, 1 APP_LOCK, 2 C2_DEBUG_EN",
                             "bits can be set, never cleared (reset only);", "RELEASE needs LOCK; DEBUG_EN only before LOCK"], "sec", fs=9.6, lh=13)
    s.line([(60, 158), (60, 236)])
    s.label(66, 200, "writes", "start")
    s.box(322, 100, 56, 70, ["Guard", "address", "filter"], "shr")
    s.line([(295, 135), (322, 135)])
    s.line([(378, 135), (405, 135)])
    s.box(405, 36, 130, 56, ["Concordia-2 core", "reset = board reset", "AND C2_RELEASE"], "app")
    s.box(545, 36, 130, 56, ["Debug module", "halt and reset requests", "AND C2_DEBUG_EN"], "app", fs=9.6)
    s.box(405, 112, 270, 46, ["DDR3 512 MB, and before the lock also", "the SD controller and its DMA engine"], "app", bold_first=False)
    s.box(405, 172, 270, 30, ["After APP_LOCK: the shared window only (16 MB)"], "shr", fs=9.6, bold_first=False)
    # control wires
    s.line([(295, 250), (350, 250), (350, 170)])
    s.text(346, 214, "APP_LOCK", "end", 9.5, italic=True, halo=True)
    s.line([(295, 272), (397, 272), (397, 64), (405, 64)])
    s.text(318, 268, "C2_RELEASE", "start", 9.5, italic=True, halo=True)
    s.line([(295, 294), (683, 294), (683, 64), (675, 64)])
    s.text(318, 290, "C2_DEBUG_EN", "start", 9.5, italic=True, halo=True)
    return s.out()


def sb_cxb():
    s = Svg(700, 215, "sb_cxb")
    s.text(12, 16, "Signed image (CXB), as it lies on the card or comes over the console", "start", 10.5, bold=True)
    s.box(12, 26, 150, 40, ["Header", "128 bytes"], "shr")
    s.box(162, 26, 200, 40, ["Signature", "2420 bytes, ML-DSA-44"], "sec")
    s.box(362, 26, 326, 40, ["Payload", "payload_len bytes (code, or the manifest)"], "app")
    s.line([(262, 78), (262, 90), (87, 90), (87, 68)])
    s.label(175, 86, "signs the 128 header bytes")
    s.text(12, 112, "Header fields (little endian)", "start", 10.5, bold=True)
    f = [("magic", "0", "\"CXB1\"", 62), ("format", "4", "1", 48), ("type", "6", "2 FSBL, 3 manifest", 102),
         ("security_version", "8", "rollback counter", 100), ("load_addr", "12", "", 64), ("entry", "16", "", 46),
         ("payload_len", "20", "", 70), ("payload_sha256", "24", "32 bytes", 86), ("key_id", "56", "8 bytes", 50),
         ("reserved", "64", "64 zero bytes", 48)]
    x = 12
    xs = {}
    for name, off, note, w in f:
        s.rect(x, 122, w, 38, "shr" if name != "payload_sha256" else "app", rx=0)
        s.text(x + w / 2, 137, name if w > 60 or len(name) < 9 else name[:8], fs=8.6, bold=True)
        s.text(x + w / 2, 152, "@" + off, fs=8.6)
        xs[name] = x + w / 2
        x += w
    s.line([(xs["payload_sha256"], 122), (xs["payload_sha256"], 100), (525, 100), (525, 68)])
    s.label(530, 96, "digest of the payload", "start")
    s.text(12, 180, "key_id = first 8 bytes of SHA-256(boot public key). The signature context string is \"CSP-lite/boot/v1\".", "start", 9.5)
    s.text(12, 194, "One signature covers everything: it signs the header, and the header carries the payload's SHA-256.", "start", 9.5)
    s.text(12, 208, "Nothing is encrypted: the images are public, only their origin is checked.", "start", 9.5)
    return s.out()


def sb_verify():
    s = Svg(700, 380, "sb_verify")
    chk = [("1  Format", "magic \"CXB1\", format 1, type as expected, reserved bytes zero", "format"),
           ("2  Length", "payload_len not 0 and not larger than the destination", "format"),
           ("3  Key", "key_id equals SHA-256 of the pinned key (first 8 bytes)", "signed with another key"),
           ("4  Version", "security_version not below the floor compiled into this stage", "security version too old"),
           ("5  Signature", "ML-DSA-44 verify of the header with the pinned key", "signature"),
           ("6  Digest", "SHA-256 of the loaded payload equals the header's, constant-time compare", "payload digest")]
    y = 14
    for i, (t, d, r) in enumerate(chk):
        s.box(12, y, 440, 40, [t, d], "sec", fs=9.8)
        s.line([(452, y + 20), (500, y + 20)])
        s.label(476, y + 14, "fails")
        s.box(500, y + 4, 188, 32, ["REFUSED: " + r], "ext", fs=9.6, bold_first=False)
        if i < 5:
            s.line([(232, y + 40), (232, y + 56)])
        y += 56
    s.line([(232, y - 16), (232, y)])
    s.box(12, y, 440, 28, ["Image accepted"], "app")
    s.text(470, y + 12, "A refusal wipes the ITCM (FSBL) or", "start", 9.3, italic=True)
    s.text(470, y + 24, "stops the boot (manifest).", "start", 9.3, italic=True)
    return s.out()


def sb_zsbl():
    s = Svg(700, 600, "sb_zsbl")
    L = [(["Reset: the secure core starts at address 0 in the boot ROM.", "The application core is held in reset."], "sec"),
         (["Start code: stack, trap vector, data and zero memory set up"], "sec"),
         (["Console on, prints \"C1C2 boot ROM\""], "sec"),
         (["Console build only: wait about 1 s for the word \"CXBU\"", "on the console"], "shr")]
    p = _flow(s, 150, 400, L)
    yq = p[-1][1]
    # two branches
    s.line([(250, yq), (250, yq + 22), (170, yq + 22), (170, yq + 40)])
    s.line([(450, yq), (450, yq + 22), (530, yq + 22), (530, yq + 40)])
    s.label(165, yq + 16, "word received", "end")
    s.label(535, yq + 16, "nothing came (or no console build)", "start", fs=9)
    yb = yq + 40
    s.box(12, yb, 316, 112, ["From the console", "header and signature (2548 bytes) into a buffer",
                             "in the DTCM; header must name the ITCM;", "payload bytes written straight into the ITCM",
                             "", "a transfer that stops: \"transfer broken off\""], "sec", fs=9.6)
    s.box(372, yb, 316, 112, ["From the SD card", "card start-up through the application zone's controller;",
                              "DMA engine copies 5 blocks from block 128 to DDR3",
                              "0x85F0_0000; header must name the ITCM; the remaining",
                              "blocks follow; the secure core copies header and",
                              "signature to its buffer and the payload to the ITCM"], "sec", fs=9.2, lh=13)
    yv = yb + 112 + 34
    s.line([(170, yb + 112), (170, yv - 14), (350, yv - 14), (350, yv)])
    s.line([(530, yb + 112), (530, yv - 14), (350, yv - 14)], arrow="none")
    s.box(150, yv, 400, 44, ["Check the copy in the ITCM: the six checks of Figure 5,", "version floor ROM_MIN_SECVER"], "shr", bold_first=False)
    ya = yv + 44 + 34
    s.line([(250, yv + 44), (250, ya)])
    s.line([(450, yv + 44), (450, ya)])
    s.label(244, yv + 62, "all pass", "end")
    s.label(456, yv + 62, "one fails", "start")
    s.box(12, ya, 316, 58, ["Accepted", "prints \"FSBL verified: version, bytes\", waits for the",
                            "console to empty, jumps to the ITCM (0x1000_0000)"], "app", fs=9.6)
    s.box(372, ya, 316, 58, ["Refused", "prints \"FSBL REFUSED: reason\", overwrites the whole", "ITCM with zeros"], "ext", fs=9.6)
    s.line([(530, ya + 58), (530, ya + 80)])
    s.box(372, ya + 80, 316, 44, ["Console build: back to the wait. Otherwise: \"halted\",", "stops. The application core stays in reset."], "ext", fs=9.6, bold_first=False)
    s.line([(170, ya + 58), (170, ya + 80)])
    s.box(12, ya + 80, 316, 44, ["The FSBL runs (Figure 7)"], "sec")
    return s.out()


def sb_fsbl():
    s = Svg(700, 690, "sb_fsbl")
    L = [(["Entry at 0x1000_0000: stack, trap vector; initialised data copied from the", "image to the DTCM; zero memory cleared"], "sec"),
         (["Token start-up: TRNG health tests, DRBG seeded through the seed CSR,", "device identity. A dead TRNG stops here."], "sec"),
         (["SD card start-up; DMA engine copies 8 blocks from block 384 to 0x85F0_0000"], "sec"),
         (["Check the manifest image where it lies in DDR3: the six checks of Figure 5,", "type 3, version floor C2_MIN_SECVER, same pinned key"], "shr"),
         (["Manifest content: magic \"C2MF\", 1 to 6 entries, length fits the count,", "entry point 0x8000_0000 and device tree 0x87F0_0000"], "shr"),
         (["For each image, in the manifest's order:"], "pln", 26),
         (["Address range: inside the DDR3, start a multiple of 512, no overlap with", "the shared window 0x8500_0000 to 0x85FF_FFFF, no wrap-around"], "shr"),
         (["DMA engine copies the blocks from the card to the load address;", "the rest of the last block is set to zero"], "sec"),
         (["The secure core reads the DDR3 copy back, 512 bytes at a time, and", "compares its SHA-256 with the manifest entry"], "shr"),
         (["All images match. Development image only: set C2_DEBUG_EN"], "sec", 28),
         (["Write APP_LOCK and C2_RELEASE in one write: the secure core's reach", "shrinks to the shared window and the application core leaves reset"], "app"),
         (["Token main loop: serve mailbox requests for ever"], "sec", 28)]
    p = _flow(s, 12, 440, L, gap=14, fs=9.8)
    # loop arrow for images
    y6, y8 = p[6][0], p[8][1]
    s.line([(12, (p[8][0] + p[8][1]) / 2), (4, (p[8][0] + p[8][1]) / 2), (4, p[5][0] + 13), (12, p[5][0] + 13)])
    # failure column
    fx = 500
    s.box(fx, p[3][0], 188, p[9][0] - p[3][0] - 14, ["Any check fails", "", "\"application image REFUSED:",
                                                      "reason\"", "", "\"secure boot FAILED: application",
                                                      "core stays in reset\"", "", "The secure core stops.", "CTRL stays 0: no release,",
                                                      "no lock, no debug."], "ext", fs=9.4, lh=13)
    for i in (3, 4, 6, 8):
        ym = (p[i][0] + p[i][1]) / 2
        s.line([(452, ym), (fx, ym)])
    s.label(476, p[3][0] + 14, "fails")
    s.box(fx, p[1][0], 188, p[1][1] - p[1][0], ["No entropy: stop", "(nothing is released)"], "ext", fs=9.4)
    s.line([(452, (p[1][0] + p[1][1]) / 2), (fx, (p[1][0] + p[1][1]) / 2)])
    s.box(fx, p[10][0], 188, p[11][1] - p[10][0], ["Application core", "jump ROM, OpenSBI, Linux", "(Figure 9)"], "app", fs=9.6)
    s.line([(452, (p[10][0] + p[10][1]) / 2), (fx, (p[10][0] + p[10][1]) / 2)])
    return s.out()


def sb_card():
    s = Svg(700, 150, "sb_card")
    seg = [("0 - 33", ["Partition", "table"], "ext", 62), ("64 - 127", ["Concordia-2", "stage 1", "(not used)"], "ext", 74),
           ("128 - 383", ["FSBL image", "up to 128 KB"], "sec", 84), ("384 - 391", ["Manifest", "image"], "shr", 66),
           ("2048", ["OpenSBI", "271 KB"], "app", 62), ("4096", ["Linux kernel", "28.2 MB"], "app", 96),
           ("61440", ["Device", "tree"], "app", 52), ("63488", ["Extra files", "3.3 MB"], "app", 70),
           ("264192 ...", ["Other partitions", "(untouched)"], "ext", 110)]
    x = 12
    for blk, t, c, w in seg:
        s.box(x, 34, w, 58, t, c, fs=9.4, lh=12.5, bold_first=False)
        s.text(x + 2, 26, blk, "start", 8.8, bold=True)
        x += w
    s.text(12, 12, "First block (512 bytes each)", "start", 9.3, italic=True)
    s.line([(12, 104), (298, 104)], arrow="none")
    s.label(155, 118, "in front of the first partition (it starts at block 2048)")
    s.line([(298, 104), (578, 104)], arrow="none", dash=True)
    s.label(438, 118, "inside the first partition; places come from the manifest")
    s.text(12, 142, "Green and yellow: read and checked by the boot ROM and the FSBL. Blue: loaded by the FSBL and checked by SHA-256.", "start", 9.3)
    return s.out()


def sb_ddr():
    s = Svg(700, 300, "sb_ddr")
    rows = [("0x8000_0000", "OpenSBI, 270,752 bytes (entry point of the application core)", "app", 30),
            ("0x8020_0000", "Linux kernel image, 28,187,688 bytes, with its built-in file system", "app", 44),
            ("0x81CE_...", "free (Linux memory after boot)", "pln", 26),
            ("0x8400_0000", "reserved in the device tree (no-map), 32 MB", "ext", 26),
            ("0x8500_0000", "shared window, 16 MB: mailbox buffers; boot staging at 0x85F0_0000", "shr", 34),
            ("0x8600_0000", "extra files archive (initramfs), 3,407,872 bytes", "app", 30),
            ("0x87F0_0000", "device tree, 2999 bytes (address handed to OpenSBI in a1)", "app", 26),
            ("0x87F0_1000", "free (Linux memory after boot), up to 0x9FFF_FFFF", "pln", 26)]
    y = 14
    for a, t, c, h in rows:
        s.rect(130, y, 440, h, c, rx=0)
        s.text(350, y + h / 2 + 4, t, fs=9.6)
        s.text(122, y + 11, a, "end", 9.3, bold=True)
        y += h
    s.text(580, 30, "loaded and hashed", "start", 9.3, italic=True)
    s.text(580, 42, "by the FSBL", "start", 9.3, italic=True)
    s.text(580, 152, "only memory the", "start", 9.3, italic=True)
    s.text(580, 164, "secure core reaches", "start", 9.3, italic=True)
    s.text(580, 176, "after APP_LOCK", "start", 9.3, italic=True)
    s.text(12, y + 22, "A manifest entry that would load into the shared window is refused, so a verified image can never lie where", "start", 9.3)
    s.text(12, y + 35, "the secure core's own staging copy or later mailbox data are written.", "start", 9.3)
    return s.out()


def sb_linux():
    s = Svg(700, 250, "sb_linux")
    b = [(12, ["Jump ROM", "0xFFFF_F000", "a0 = 0", "a1 = 0x87F0_0000", "jump 0x8000_0000"], "app"),
         (150, ["OpenSBI v1.4", "machine mode", "console, timer,", "interrupt set-up,", "jump 0x8020_0000"], "app"),
         (288, ["Linux 6.6.123", "supervisor mode", "Sv39 memory,", "PLIC, SBI console", ""], "app"),
         (426, ["File systems", "built-in root in", "memory, then the", "extra archive", "unpacked over it"], "app"),
         (564, ["init, login", "sshd; drivers", "c2eth.ko and", "c1mbx.ko are", "loaded by hand"], "app")]
    for i, (x, t, c) in enumerate(b):
        s.box(x, 40, 124, 92, t, c, fs=9.5, lh=13.5)
        if i < 4:
            s.line([(x + 124, 86), (x + 138, 86)])
    s.text(12, 22, "Application core, from the moment C2_RELEASE is written. Every byte it runs was loaded and hashed by the FSBL.", "start", 9.8, italic=True)
    s.zone(12, 160, 676, 78, "Secure core, in parallel", "zsec")
    s.box(30, 184, 300, 42, ["Token main loop", "polls the mailbox, answers PKCS #11 commands"], "sec", fs=9.6)
    s.box(370, 184, 300, 42, ["First request", "arrives when c1mbx.ko is loaded and a program opens a session"], "sec", fs=9.2)
    s.line([(626, 132), (626, 184)], "both")
    s.label(620, 152, "mailbox", "end")
    return s.out()


def sb_life():
    s = Svg(700, 250, "sb_life")
    s.text(12, 16, "A product (CSP description): states held in OTP, read by a lifecycle controller", "start", 10.5, bold=True)
    st = [("TEST", "scan and memory test open"), ("DEV", "debug open, test keys"), ("PROD", "debug closed, device keys"), ("END / RMA", "keys erased")]
    x = 12
    for i, (n, d) in enumerate(st):
        s.rect(x, 26, 150, 44, "zext")
        s.text(x + 75, 44, n, fs=10.5, bold=True)
        s.text(x + 75, 59, d, fs=9.2)
        if i < 3:
            s.line([(x + 150, 48), (x + 176, 48)])
        x += 176
    s.text(12, 88, "not implemented in C1C2 (dashed)", "start", 9.3, italic=True)
    s.text(12, 114, "C1C2: the state is fixed when the bitstream and the images are built", "start", 10.5, bold=True)
    s.box(12, 124, 330, 114, ["Development build (what is on the boards today)", "boot ROM also takes an image from the console",
                              "application core debug enabled by the image", "application core may boot the card by itself",
                              "(ordinary ROM) or jump only (jump ROM)", "development boot key and identities"], "shr", fs=9.5, lh=14)
    s.box(358, 124, 330, 114, ["Locked build (same sources, other switches)", "ROM_UART_BOOT=0: card only, a refusal halts",
                               "C2_DEBUG=0: debug blocked until the next reset", "JUMP_ROM=1: runs only what the FSBL verified",
                               "own boot key (CX_BOOT_PK_FILE) and identities", "version floors raised by a new bitstream"], "sec", fs=9.5, lh=14)
    return s.out()


ALL = {"soc": soc, "c1pipe": c1pipe, "c2core": c2core, "mbxfsm": mbxfsm, "reqseq": reqseq,
       "boot": boot, "demo": demo, "swstack": swstack, "ddrmap": ddrmap, "trng": trng,
       "sb_chain": sb_chain, "sb_hw": sb_hw, "sb_cxb": sb_cxb, "sb_verify": sb_verify, "sb_zsbl": sb_zsbl,
       "sb_fsbl": sb_fsbl, "sb_card": sb_card, "sb_ddr": sb_ddr, "sb_linux": sb_linux, "sb_life": sb_life}
