#!/bin/bash
# BOARD 2 (serial 210292BFA3E3) resilient CHUNKED loader over onboard BSCAN JTAG (port 3334).
# The shared-USB env (board 1 cycles its FT2232H on the same xHCI controller) causes the
# openocd DM to desync mid-transfer on a single long 45MB restore. So load in chunks, each a
# separate gdb invocation; on any openocd death, restart openocd and retry ONLY that chunk.
# After all chunks: sampled read-back verify. Leaves core HALTED (resume is a separate step).
set -uo pipefail
cd /home/ali/yocto-riscv/concordia-boot
OPENOCD=/usr/local/bin/openocd
GDB=/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb
# FAST bulk load (15000 kHz, 81 MHz hub). chunked_load has retries + read-back verify;
# if the load fails verify at 15000, ramp the fast cfg down to 10000/8000 and re-run.
OCFG="-f cfg/onboard_ftdi_board2_fast.cfg -f cfg/debug_bscan.cfg"
OCD_LOG=/home/ali/yocto-riscv/concordia-boot/DUALRD_BOARD2_20260728.ocd.log
PROG=/home/ali/yocto-riscv/concordia-boot/DUALRD_BOARD2_load.log
IMG=/home/ali/yocto-riscv/concordia-boot/img
FW=$IMG/fw_jump.bin;   FW_ADDR=0x80000000
KERN=$IMG/${KERN_IMG:-Image-initramfs-my-soc.bin}; KERN_ADDR=0x80200000
DTB=$IMG/my-soc-custom.dtb; DTB_ADDR=0x87F00000
NCHUNK=${NCHUNK:-16}
MAXRETRY=${MAXRETRY:-6}
: > "$PROG"
log(){ echo "[$(date +%H:%M:%S)] $*" | tee -a "$PROG"; }

kill_ocd(){ pkill -9 -f onboard_ftdi_board2 2>/dev/null; sleep 2; }
start_ocd(){
  kill_ocd
  : > "$OCD_LOG"
  nohup $OPENOCD $OCFG >> "$OCD_LOG" 2>&1 &
  for w in $(seq 1 25); do grep -qa "Listening on port 3334" "$OCD_LOG" && return 0; sleep 1; done
  return 1
}
ocd_alive(){ pgrep -f onboard_ftdi_board2 >/dev/null 2>&1 && grep -qa "Listening on port 3334" "$OCD_LOG"; }

# restore one chunk: $1 file  $2 loadbase(hex)  $3 c0  $4 c1  $5 tag
load_chunk(){
  local file=$1 base=$2 c0=$3 c1=$4 tag=$5 try rc
  for try in $(seq 1 $MAXRETRY); do
    ocd_alive || { log "  ($tag) openocd down -> (re)start"; start_ocd || { log "  ($tag) openocd start FAILED, retry"; sleep 3; continue; }; }
    cat > /tmp/b2_chunk.gdb <<EOF
set pagination off
set confirm off
set arch riscv:rv64
target extended-remote :3334
monitor halt
restore $file binary $base $c0 $c1
echo \\nCHUNK_OK\\n
quit
EOF
    timeout 400 $GDB -batch -x /tmp/b2_chunk.gdb > /tmp/b2_chunk.log 2>&1
    rc=$?
    if [ $rc -eq 0 ] && grep -qa CHUNK_OK /tmp/b2_chunk.log && ! grep -qaiE 'Error|reset by peer|disconnected|Truncated|timed out|Cannot' /tmp/b2_chunk.log; then
      return 0
    fi
    log "  ($tag) try $try/$MAXRETRY FAILED rc=$rc: $(grep -aiE 'Error|reset by peer|disconnected|Truncated|timed out' /tmp/b2_chunk.log | head -1)"
    kill_ocd; sleep 3
  done
  return 1
}

log "=== BOARD2 chunked load START (NCHUNK=$NCHUNK, speed per cfg) ==="
start_ocd || { log "FATAL: initial openocd start failed"; exit 2; }

# fw_jump (whole)
FW_SZ=$(stat -c%s "$FW")
log "fw_jump.bin ($FW_SZ B) -> $FW_ADDR"
load_chunk "$FW" "$FW_ADDR" 0 "$FW_SZ" "fw" || { log "FATAL: fw_jump load failed"; exit 3; }
log "  fw_jump DONE"

# dtb (whole)
DTB_SZ=$(stat -c%s "$DTB")
log "dtb ($DTB_SZ B) -> $DTB_ADDR"
load_chunk "$DTB" "$DTB_ADDR" 0 "$DTB_SZ" "dtb" || { log "FATAL: dtb load failed"; exit 4; }
log "  dtb DONE"

# Image in NCHUNK pieces
KSZ=$(stat -c%s "$KERN")
STEP=$(( (KSZ + NCHUNK - 1) / NCHUNK ))
log "Image ($KSZ B) -> $KERN_ADDR in $NCHUNK chunks of ~$STEP B"
i=0; c0=0
while [ $c0 -lt $KSZ ]; do
  c1=$(( c0 + STEP )); [ $c1 -gt $KSZ ] && c1=$KSZ
  load_chunk "$KERN" "$KERN_ADDR" "$c0" "$c1" "img$i" || { log "FATAL: Image chunk $i ($c0..$c1) failed after retries"; exit 5; }
  log "  Image chunk $i ($c0..$c1) DONE"
  c0=$c1; i=$((i+1))
done
log "=== ALL CHUNKS LOADED -> sampled read-back verify ==="

# sampled verify (reuse the helper): dump regions then compare
ocd_alive || start_ocd
DUMPLINES=$(python3 verify_load_board2.py gen)
rm -rf /tmp/b2_verify && mkdir -p /tmp/b2_verify
{
  echo "set pagination off"; echo "set confirm off"; echo "set arch riscv:rv64"
  echo "target extended-remote :3334"; echo "monitor halt"
  echo "$DUMPLINES"; echo "echo \\nVERIFY_DUMPS_DONE\\n"; echo "quit"
} > /tmp/b2_verify.gdb
for try in 1 2 3; do
  ocd_alive || start_ocd
  timeout 400 $GDB -batch -x /tmp/b2_verify.gdb > /tmp/b2_verify_gdb.log 2>&1
  grep -qa VERIFY_DUMPS_DONE /tmp/b2_verify_gdb.log && break
  log "  verify-dump try $try failed: $(grep -aiE 'Error|reset by peer' /tmp/b2_verify_gdb.log|head -1)"; kill_ocd; sleep 3
done
if python3 verify_load_board2.py verify | tee -a "$PROG"; then
  log "=== LOAD_VERIFY_PASS ==="
else
  log "=== LOAD_VERIFY_FAIL ==="
  exit 6
fi
log "=== BOARD2 CHUNKED LOAD COMPLETE (core halted, ready to resume) ==="
