#!/bin/bash
# Linux on the application core of a C1C2 VC707 bitstream, loaded over JTAG (no SD card needed).
# The secure core's firmware must have been built with C2_DEBUG=1: otherwise the application
# core's debug module is blocked in hardware and OpenOCD cannot halt it.
#   board/vc707/jtag_linux.sh [seconds of console after the start, default 150]
#   KERN=<kernel image>  FW=<OpenSBI fw_jump>  DTB=<device tree>     defaults: linux/ of this tree,
#        the 50 MHz / 512 MB / 115200 baud set
#   LOG=<console log, default ./vc707_linux.log>   WORK=<dir for logs, default .>
#   EXTRA="<file> ..."   files for the running system: they arrive in /c1c2 (an initramfs archive
#        at 0x86000000 that the kernel unpacks over its built-in root; initrd= is patched into
#        the boot arguments). Throw-away SSH host keys go the same way, which saves the four
#        minutes the board otherwise spends generating its own at every boot.
#        The archive also switches the board's SSH server to key-only root login (the image
#        allows an empty password); the key is \$WORK/hostkeys/board_test_key.
# The application core is first reset and halted through the debug module: the debugger writes DDR
# directly, past that core's caches, so whatever they held from an earlier run has to go (a core
# only halted in a running kernel started OpenSBI on stale cache lines and hung). The secure core
# is not reset. Then the images are written in pieces with gdb, pc = 0x80000000, a0 = 0,
# a1 = 0x87F00000, and it runs.
#   MEM_MB=<n>    Linux's memory size. OpenSBI carries its own device tree and uses that one, not
#                 the one at 0x87F00000, so the size is patched into the tree inside the OpenSBI
#                 image (a copy in \$WORK). Bitstreams built before the 512 MB fix of the core's
#                 memory map (2026-12-28) need MEM_MB=128.
#   KEEP=1        the kernel is written high in DDR (0x9C100000) and copied to its run address by
#                 the core at each start (kcopy.S): a kernel that has run cannot be started again
#                 in place. Implies MEM_MB=448 and needs a bitstream with the 512 MB fix.
#   REUSE=1       with KEEP=1: use the kernel still there from the last load if its checksum
#                 (computed by the core, ksum.S) matches the file; a restart then takes seconds
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); ROOT=$(cd "$HERE/../.." && pwd)
SECS=${1:-150}
OPENOCD=${OPENOCD:-/usr/local/bin/openocd}
GDB=${GDB:-/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb}
FW=${FW:-$ROOT/linux/fw_jump-50m-512m-115k.bin}
KERN=${KERN:-$ROOT/linux/Image-rvc-console.bin}
DTB=${DTB:-$ROOT/linux/my-soc-50m-512m-115k.dtb}
UART=${UART:-/dev/serial/by-id/usb-Silicon_Labs_CP2103_USB_to_UART_Bridge_Controller_0001-if00-port0}
WORK=${WORK:-$PWD}; LOG=${LOG:-$WORK/vc707_linux.log}
OCD_LOG=$WORK/openocd.log
NCHUNK=${NCHUNK:-16}
KEEP_AT=0x9C100000; STUB_AT=0x9C000000; SUM_AT=0x9C000800
[ -n "${KEEP:-}" ] && MEM_MB=${MEM_MB:-448}
INITRD_AT=0x86000000; INITRD_K=0
if [ -n "${EXTRA:-}" ]; then    # an initramfs archive the kernel unpacks over its built-in root
  rm -rf "$WORK/extra_root"; mkdir -p "$WORK/extra_root/c1c2" "$WORK/extra_root/etc/ssh"
  cp $EXTRA "$WORK/extra_root/c1c2/" && chmod 755 "$WORK/extra_root/c1c2/"* || exit 2
  # throw-away SSH host keys: without them the board spends four minutes of each boot making its own
  mkdir -p "$WORK/hostkeys"
  for t in rsa ecdsa ed25519; do
    [ -f "$WORK/hostkeys/ssh_host_${t}_key" ] || ssh-keygen -q -t $t -N "" -C c1c2-test -f "$WORK/hostkeys/ssh_host_${t}_key"
    cp "$WORK/hostkeys/ssh_host_${t}_key" "$WORK/hostkeys/ssh_host_${t}_key.pub" "$WORK/extra_root/etc/ssh/"
  done
  # the image lets root log in over SSH with an empty password: on a network that must not stand.
  # Key-only login, with a test key made here ($WORK/hostkeys/board_test_key)
  [ -f "$WORK/hostkeys/board_test_key" ] || ssh-keygen -q -t ed25519 -N "" -C c1c2-board-test -f "$WORK/hostkeys/board_test_key"
  mkdir -p "$WORK/extra_root/home/root/.ssh"
  cp "$WORK/hostkeys/board_test_key.pub" "$WORK/extra_root/home/root/.ssh/authorized_keys"
  for f in sshd_config sshd_config_readonly; do
    printf '%s\n' 'PermitRootLogin prohibit-password' 'PasswordAuthentication no' 'PermitEmptyPasswords no' \
      'KbdInteractiveAuthentication no' 'AuthorizedKeysFile .ssh/authorized_keys' \
      'Subsystem sftp /usr/libexec/sftp-server' > "$WORK/extra_root/etc/ssh/$f"
  done
  chmod 755 "$WORK/extra_root" "$WORK/extra_root/c1c2" "$WORK/extra_root/etc" "$WORK/extra_root/etc/ssh" "$WORK/extra_root/home"
  chmod 700 "$WORK/extra_root/home/root" "$WORK/extra_root/home/root/.ssh"
  chmod 600 "$WORK/extra_root/etc/ssh/"*_key "$WORK/extra_root/home/root/.ssh/authorized_keys"
  chmod 644 "$WORK/extra_root/etc/ssh/sshd_config" "$WORK/extra_root/etc/ssh/sshd_config_readonly"
  (cd "$WORK/extra_root" && find . -mindepth 1 | LC_ALL=C sort | cpio -o -H newc -R 0:0 --quiet) > "$WORK/extra.cpio" || exit 2
  INITRD_K=$(( ($(stat -c%s "$WORK/extra.cpio") + 65535) / 65536 * 64 ))
  truncate -s $((INITRD_K * 1024)) "$WORK/extra.cpio"
fi
# OpenSBI carries its own device tree: the memory size and the boot arguments are patched there
python3 - "$FW" "$DTB" "$WORK" "${MEM_MB:-0}" "$INITRD_AT" "$INITRD_K" <<'PY' || { echo "cannot patch the OpenSBI image"; exit 2; }
import sys, struct
fw, dtb, work, mb, at, k = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), sys.argv[5], int(sys.argv[6])
def patch(d):
    n = 0; i = d.find(b"memory@80000000\0")
    while mb and i >= 0:
        j = d.find(b"\x00\x00\x00\x03\x00\x00\x00\x10", i)       # the 16-byte reg property
        assert 0 < j - i < 64 and d[j + 12:j + 20] == struct.pack(">Q", 0x80000000), "unexpected memory node"
        d[j + 20:j + 28] = struct.pack(">Q", mb << 20); n += 1
        i = d.find(b"memory@80000000\0", j)
    assert not mb or n == 1, "memory node not found exactly once"
    if k:                                   # initrd=<address>,<size> in place of panic_on_warn=1
        i = d.find(b"earlycon=sbi"); assert i > 0 and d.find(b"earlycon=sbi", i + 1) < 0, "boot arguments not found once"
        ln = struct.unpack(">I", d[i - 8:i - 4])[0]
        old = bytes(d[i:i + ln]).rstrip(b"\0").decode()
        new = " ".join(w for w in old.split() if not w.startswith(("panic_on_warn", "initrd="))) + " initrd=%s,%dK" % (at, k)
        assert len(new) < ln, "boot arguments too long for the property (%d of %d)" % (len(new), ln - 1)
        d[i:i + ln] = new.encode().ljust(ln, b"\0")
        print("boot arguments:", new)
f = bytearray(open(fw, "rb").read()); t = bytearray(open(dtb, "rb").read())
patch(f); patch(t)
open(work + "/fw_run.bin", "wb").write(f); open(work + "/dtb_run.dtb", "wb").write(t)
PY
FW=$WORK/fw_run.bin; DTB=$WORK/dtb_run.dtb
PC=0x80000000
if [ -n "${KEEP:-}" ]; then
  [ "${MEM_MB}" -le 448 ] || { echo "KEEP=1 needs MEM_MB <= 448"; exit 2; }
  KLEN=$(( ($(stat -c%s "$KERN") + 7) / 8 * 8 ))
  /opt/riscv/bin/riscv64-unknown-linux-gnu-gcc -nostdlib -nostartfiles -march=rv64i -mabi=lp64 -Wl,-Ttext=$STUB_AT -Wl,--build-id=none \
      -DSRC=$KEEP_AT -DDST=0x80200000 -DLEN=$KLEN -DDTB=0x87F00000 -DENTRY=0x80000000 -o "$WORK/kcopy.elf" "$HERE/kcopy.S" \
    && /opt/riscv/bin/riscv64-unknown-linux-gnu-objcopy -O binary "$WORK/kcopy.elf" "$WORK/kcopy.bin" || { echo "kcopy build failed"; exit 2; }
  /opt/riscv/bin/riscv64-unknown-linux-gnu-gcc -nostdlib -nostartfiles -march=rv64i -mabi=lp64 -Wl,-Ttext=$SUM_AT -Wl,--build-id=none \
      -DSRC=$KEEP_AT -DLEN=$KLEN -o "$WORK/ksum.elf" "$HERE/ksum.S" \
    && /opt/riscv/bin/riscv64-unknown-linux-gnu-objcopy -O binary "$WORK/ksum.elf" "$WORK/ksum.bin" || { echo "ksum build failed"; exit 2; }
  KSUM=$(python3 -c "
import sys,struct
d=open(sys.argv[1],'rb').read(); d+=bytes(-len(d)%8); s=0; M=(1<<64)-1
for (w,) in struct.iter_unpack('<Q',d):
    s=(s+w)&M; s=((s<<1)|(s>>63))&M
print('0x%x'%s)" "$KERN")
  PC=$STUB_AT
fi
kept_ok() {    # the kept kernel image still matches the file: checksum computed by the core
  load "$WORK/ksum.bin" $SUM_AT || return 1
  printf 'monitor halt\nmonitor riscv set_ebreakm off\nset $pc = '$SUM_AT'\nmonitor resume\n' | gdb_do || return 1
  sleep 6
  printf 'monitor halt\np/x $a1\np/x $a0\n' | gdb_do || return 1
  local got; got=$(grep -ao '\$[0-9]* = 0x[0-9a-f]*' "$WORK/gdb.log" | sed 's/.*= //' | tr '\n' ' ')
  log "kept kernel: checksum by the core ${got#* } (done flag ${got%% *}), file $KSUM"
  [ "${got%% *}" = 0x600d ] && [ "$(echo ${got#* })" = "$KSUM" ]
}
log() { echo "[$(date +%T)] $*"; }
pkill -u "$(id -u)" -x hw_server 2>/dev/null
kill_ocd() { pkill -u "$(id -u)" -f ftdi_vc707.cfg 2>/dev/null; sleep 1; }
start_ocd() {
  kill_ocd; : > "$OCD_LOG"
  (cd "$HERE/cfg" && nohup "$OPENOCD" -f ftdi_vc707.cfg -f debug_bscan_vc707.cfg >> "$OCD_LOG" 2>&1 &)
  for _ in $(seq 1 25); do grep -qa "Listening on port 3344" "$OCD_LOG" && return 0; sleep 1; done
  return 1
}
gdb_do() {     # commands on stdin
  { echo "set pagination off"; echo "set confirm off"; echo "set arch riscv:rv64"
    echo "target extended-remote :3344"; cat; echo "echo \\nGDB_OK\\n"; echo "quit"; } > "$WORK/cmd.gdb"
  timeout 900 "$GDB" -batch -x "$WORK/cmd.gdb" > "$WORK/gdb.log" 2>&1
  grep -qa GDB_OK "$WORK/gdb.log" && ! grep -qaiE 'Error|reset by peer|disconnected|Truncated|timed out|Cannot' "$WORK/gdb.log"
}
load() {       # file address
  local f=$1 a=$2 sz step c0=0 c1 try
  sz=$(stat -c%s "$f"); step=$(( (sz + NCHUNK - 1) / NCHUNK )); [ "$step" -lt 65536 ] && step=$sz
  log "$(basename "$f") ($sz bytes) -> $a"
  while [ $c0 -lt "$sz" ]; do
    c1=$((c0 + step)); [ $c1 -gt "$sz" ] && c1=$sz
    for try in 1 2 3 4; do
      printf 'monitor halt\nrestore %s binary %s %d %d\n' "$f" "$a" $c0 $c1 | gdb_do && break
      log "  piece at $c0 failed (try $try): $(grep -aiE 'Error|timed out|Cannot' "$WORK/gdb.log" | head -1)"
      [ $try = 4 ] && return 1
      start_ocd || return 1
    done
    c0=$c1
  done
}
start_ocd || { log "OpenOCD did not start, see $OCD_LOG"; tail -5 "$OCD_LOG"; exit 2; }
grep -a "Examined RISC-V core\|hart 0: XLEN" "$OCD_LOG" | head -2
printf 'monitor reset halt\n' | gdb_do || { log "reset of the application core FAILED"; tail -3 "$WORK/gdb.log"; kill_ocd; exit 2; }
T0=$(date +%s)
if [ "$INITRD_K" -gt 0 ]; then
  load "$WORK/extra.cpio" $INITRD_AT || { log "load FAILED"; kill_ocd; exit 3; }
  log "extra files will be in /c1c2 on the board"
fi
load "$FW" 0x80000000 && load "$DTB" 0x87F00000 || { log "load FAILED"; kill_ocd; exit 3; }
if [ -n "${KEEP:-}" ]; then
  load "$WORK/kcopy.bin" $STUB_AT || { log "load FAILED"; kill_ocd; exit 3; }
  if [ -n "${REUSE:-}" ] && kept_ok; then
    log "kept kernel image is intact: not loaded again"
    printf 'monitor reset halt\n' | gdb_do || { log "reset of the application core FAILED"; kill_ocd; exit 2; }
  else
    [ -n "${REUSE:-}" ] && log "kept kernel image is NOT intact: loading it again"
    load "$KERN" $KEEP_AT || { log "load FAILED"; kill_ocd; exit 3; }
  fi
else
  load "$KERN" 0x80200000 || { log "load FAILED"; kill_ocd; exit 3; }
fi
log "loaded in $(( $(date +%s) - T0 )) s; starting"
stty -F "$UART" 115200 raw -echo -crtscts
( timeout $((SECS + 5)) cat "$UART" > "$LOG" ) &
# the core may have been halted anywhere (in a running kernel, say): enter OpenSBI as after reset,
# machine mode, no translation, interrupts off
# ebreak stays with the core: OpenSBI probes for semihosting with one and would stop in the debugger
printf 'monitor halt\nmonitor riscv set_ebreakm off\nmonitor riscv set_ebreaks off\nmonitor riscv set_ebreaku off\nset $priv = 3\nset $satp = 0\nset $mie = 0\nset $mstatus = 0\nset $a0 = 0\nset $a1 = 0x87F00000\nset $pc = '$PC'\nmonitor resume\n' | gdb_do \
  || { log "start FAILED"; cat "$WORK/gdb.log" | tail -5; }
kill_ocd
sleep "$SECS"
echo "--- console ($LOG) ---"
tr -d '\r' < "$LOG" | cat -v | tail -n 40
