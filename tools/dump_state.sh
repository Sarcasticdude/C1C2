#!/bin/bash
# dump_state.sh [label] -- dump the full machine state over JTAG.
#
# Purpose: compare the handoff state of the SD path against the JTAG path. Both
# load byte-identical data to identical addresses (verified: 16x512 KB Image
# windows OK, fw_jump intact to 96.8% with the rest being OpenSBI's own .data,
# dtb patched only by OpenSBI's fixups) and both set pc=0x80000000, a0=0,
# a1=0x87F00000. Yet JTAG reaches S-mode Linux making SBI ecalls while SD wedges
# at 57 kernel lines -- so if anything differs it is the REST of the state.
#
# Does NOT resume and does NOT kill openocd if one is already up: SIGKILLing
# openocd leaves haltreq asserted and stops the core, which has invalidated
# several experiments. Only `pkill -x`, never `pkill -f` (that matches this
# shell's own command line).
set -u
B=/home/ali/yocto-riscv/concordia-boot
LABEL=${1:-state}
OUT=/tmp/dump_$LABEL; mkdir -p "$OUT"

if ! pgrep -x openocd >/dev/null; then
    nohup /usr/local/bin/openocd -f $B/cfg/onboard_ftdi_board2.cfg \
          -f $B/cfg/debug_bscan.cfg > "$OUT/ocd.log" 2>&1 &
    for i in $(seq 1 25); do grep -qa "Listening on port 3334" "$OUT/ocd.log" && break; sleep 1; done
    grep -qa "Listening on port 3334" "$OUT/ocd.log" || { echo "openocd attach failed"; exit 1; }
fi

{
  echo "set pagination off"; echo "set confirm off"
  echo "target extended-remote :3334"; echo "monitor halt"
  echo "printf \"=== $LABEL ===\\n\""
  echo 'printf "pc   %016lx\n", $pc'
  for r in ra sp gp tp t0 t1 t2 fp s1 a0 a1 a2 a3 a4 a5 a6 a7 \
           s2 s3 s4 s5 s6 s7 s8 s9 s10 s11 t3 t4 t5 t6; do
     echo "printf \"$r   %016lx\\n\", \$$r"
  done
  for c in mstatus mtvec mepc mcause mtval mie mip medeleg mideleg \
           satp mscratch mhartid misa menvcfg mcounteren \
           pmpcfg0 pmpcfg2 pmpaddr0 pmpaddr1; do
     echo "printf \"$c   %016lx\\n\", \$$c"
  done
  echo "quit"
} > "$OUT/cmds"

/opt/riscv/bin/riscv64-unknown-linux-gnu-gdb -batch -x "$OUT/cmds" 2>&1 \
  | grep -aE "^===|^[a-z0-9]+ +[0-9a-f]{16}$" | tee "$OUT/state.txt"
echo "(saved to $OUT/state.txt; openocd left as found)"
