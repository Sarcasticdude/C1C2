#!/bin/bash
# read_trace.sh -- dump stage 1's DRAM trace log over JTAG and decode it.
#
# Stage 1 writes to 0x87E00000 because DRAM is the only channel proven to work
# on silicon: the UART takes writes with ZERO DATA (measured: LCR goes 03 -> 00
# when 0x83 is written) and GPIO sits behind the same Wishbone bridge.
#
# 0x87E00000, not 0x80400000: the kernel slot is 40 MB from 0x80200000, so the
# old address sat INSIDE it and the copy overwrote its own log. stage1.c now has
# _Static_asserts that make an overlap a build failure.
#
# The core is RESUMED before detaching. `detach` alone leaves it halted, which
# silently froze a 40 MB copy and made every later read observe a stopped
# machine (two reads 100 s apart returned byte-identical traces).
#
# Formats: magic C0DE0001 = (tag,val) pairs, C0DE0002 = (tag,val,mcycle>>8)
# triples. Both are decoded, so a card carrying an older build still reads.
set -u
ROOT=/home/ali/yocto-riscv/concordia-boot
BASE=0x87E00000
WORDS=760                      # covers 250 triples (752) and 250 pairs (502)
OUT=${1:-/tmp/trace_$$}; mkdir -p "$OUT"

pkill -9 -x openocd 2>/dev/null; sleep 1
nohup /usr/local/bin/openocd -f $ROOT/cfg/onboard_ftdi_board2.cfg \
      -f $ROOT/cfg/debug_bscan.cfg > "$OUT/ocd.log" 2>&1 &
for i in $(seq 1 25); do grep -qa "Listening on port 3334" "$OUT/ocd.log" && break; sleep 1; done
grep -qa "Listening on port 3334" "$OUT/ocd.log" || { echo "openocd failed"; tail -3 "$OUT/ocd.log"; exit 1; }

# One bulk x/ dump instead of 750 printfs: far fewer JTAG round trips, so the
# core is halted for a fraction of the time.
{ echo "set pagination off"; echo "set confirm off"
  echo "target extended-remote :3334"; echo "monitor halt"
  echo 'printf "PC=%016lx MCAUSE=%lx\n", $pc, $mcause'
  echo 'printf "S0_PROGRESS=%lx\n", $s7'
  echo "x/${WORDS}xw $BASE"
  # Resume, then shut openocd down CLEANLY. `pkill -9` leaves haltreq asserted
  # in the debug module, so the core is re-halted the instant the reader exits:
  # openocd reported "halted due to debug-request" on a FRESH attach, before any
  # halt was issued. That made every reading after the first a snapshot of a
  # STOPPED machine -- the trace looked frozen, the PC looked pinned, and I
  # misread all of it as the SD copy stalling. monitor shutdown deasserts it.
  echo "monitor resume"; echo "monitor shutdown"; echo "detach"; echo "quit"; } > "$OUT/cmds"

/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb -batch -x "$OUT/cmds" 2>&1 > "$OUT/raw"
# Graceful first; only force-kill if it is somehow still alive.
for i in 1 2 3 4 5; do pgrep -x openocd >/dev/null || break; sleep 1; done
pgrep -x openocd >/dev/null && pkill -x openocd 2>/dev/null

python3 - "$OUT/raw" <<'PY'
import sys, re

words, head = [], {}
for ln in open(sys.argv[1], errors='replace'):
    m = re.match(r'(PC|MCAUSE|S0_PROGRESS)=([0-9a-fA-F]+)', ln.strip())
    if m:
        head[m.group(1)] = int(m.group(2), 16)
    m = re.match(r'^(PC)=([0-9a-fA-F]+)\s+MCAUSE=([0-9a-fA-F]+)', ln.strip())
    if m:
        head['PC'] = int(m.group(2), 16); head['MCAUSE'] = int(m.group(3), 16)
    if re.match(r'^0x[0-9a-f]+\s*(<[^>]*>)?:', ln):
        words += [int(x, 16) for x in re.findall(r'0x([0-9a-f]{8})\b', ln.split(':', 1)[1])]

TAGS = {
 0x20:"SPCR readback (53=/32 52=/8 50=/2; bit4=forced MSTR)",
 0x21:"CMD0 attempts (0=FAILED)", 0x22:"CMD8 r1 (01=ok 05=v1.x card)",
 0x23:"CMD8 voltage|pattern (want 01aa)", 0x24:"ACMD41 attempts (0=FAILED)",
 0x25:"CMD58 r1 (00=ok)", 0x26:"OCR (bit30 set => SDHC)", 0x27:"sd_init rc (0=ok)",
 0x30:"CRC16 computed", 0x31:"CRC16 from card",
 0x32:"retry (lba<<4|attempt; F=exhausted)", 0x33:"GPT revision (want 00010000)",
 0x34:"GPT header_size (want 5c)", 0x35:"GPT nr entries", 0x36:"GPT entry size (want 80)",
 0x37:"OR of blk[92..511] -- MUST be 0 (nonzero = stream shifted)",
 0x38:"fold of LBA1 read #1", 0x39:"fold of LBA1 read #2 (== #1 => deterministic)",
 0x3A:"accepted GPT on structure despite CRC",
 0x3B:"card sends 0000 CRC -- checking disabled (EXPECTED on this card)",
 0x3C:"copy progress: blocks done in this artifact (1 MB steps)",
 0x50:"cycles for N uncached MMIO READS", 0x51:"cycles for N uncached MMIO WRITES",
 0x52:"cycles for N cached DRAM reads (control)", 0x53:"N",
 0x54:"cycles waiting for 0xFE token, 64 blocks (CARD latency)",
 0x55:"cycles clocking 64x512 bytes (wire+host)",
 0x56:"cycles computing CRC16, 64 blocks (host)", 0x57:"blocks profiled",
 0x58:"PLIC prio[1] after writing 7  (7=WB writes land, 0=zero-data defect)",
 0x59:"GPIO out after writing 5A     (5a=WB writes land, 0=zero-data defect)",
 0x40:"UART regs 0..3 packed (want xx03xx01: IIR=01 LCR=03)",
 0x41:"UART regs 4..7 packed (want xxxx60xx: LSR=60)",
 0x42:"SCR after writing A5  (addr[2]=1)  A5=write OK, 00=data lost",
 0x43:"MCR after writing 0A  (addr[2]=0)  0A=write OK, 00=data lost",
 0x01:"stage1 entered", 0x02:"LSR before init (0x20=THRE set)",
 0x03:"LCR readback after writing 0x83", 0x04:"uart_live",
 0x0C:"LCR after a 32-BIT write (83 => wants 32-bit)",
 0x05:"CCS (1=block/SDHC)", 0x06:"sd_read(LBA1) rc (0=ok)",
 0x07:"LBA1 first 4 bytes (want 20494645 = 'EFI ')",
 0x08:"GPT entries LBA", 0x09:"part0 first_lba", 0x0A:"part0 last_lba",
 0x0B:"chosen base (0=FAILED)", 0x10:"copy rc OpenSBI",
 0x11:"copy rc kernel", 0x12:"copy rc dtb", 0xFF:"ALL COPIED",
}

print("PC            = 0x%016x" % head.get('PC', 0))
print("MCAUSE        = 0x%x" % head.get('MCAUSE', 0))
print("stage0 s7     = 0x%x   (0x803f = stage 0 fully OK)" % head.get('S0_PROGRESS', 0))

if len(words) < 2:
    print("\nno trace words read back (gdb output unparsed)"); sys.exit(0)

magic, n = words[0], words[1]
if magic == 0xC0DE0002:
    stride, ts = 3, True
elif magic == 0xC0DE0001:
    stride, ts = 2, False
else:
    print("\nTRACE EMPTY (magic=0x%08x)" % magic)
    print("  Expected C0DE0002 (triples) or C0DE0001 (pairs). A build older than")
    print("  2026-10-01 13:4x logs to 0x80400000 -- inside the kernel slot -- and")
    print("  one older still never flushes the D-cache, where JTAG cannot see it")
    print("  (progbufsize=0, so the DM cannot read through the core).")
    print("  Check the stage1.bin md5 on the card.")
    sys.exit(0)

# mcycle>>8 at core_clk 10.15625 MHz: one tick = 256/10156250 s = 25.2 us
TICK_US = 256e6 / 10156250.0
print("\ntrace: %d entries  (format v%d%s)" % (n, 2 if ts else 1, ", timestamped" if ts else ""))
shown = min(n, (len(words) - 2) // stride, 250)
if n > shown:
    print("  (showing the first %d of %d)" % (shown, n))

t0 = words[4] if ts and shown else 0
for i in range(shown):
    tag, val = words[2 + i*stride], words[3 + i*stride]
    if ts:
        dt = (words[4 + i*stride] - t0) & 0xffffffff
        stamp = "%8.3fs " % (dt * TICK_US / 1e6)
    else:
        stamp = ""
    print("  %-3d %stag 0x%04x  val 0x%08x   %s" % (i, stamp, tag, val, TAGS.get(tag, "?")))

if ts and shown > 1:
    total = ((words[4 + (shown-1)*stride] - t0) & 0xffffffff) * TICK_US / 1e6
    print("\nelapsed across the log: %.3f s" % total)
PY
