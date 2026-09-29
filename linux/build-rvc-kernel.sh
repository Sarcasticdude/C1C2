#!/bin/bash
# build.sh — rebuild Linux 6.6.123 for Concordia-2 with the C extension ENABLED.
# Config is the RUNNING kernel's own embedded .config (extracted from vmlinux via
# IKCFG_ST/IKCFG_ED), with exactly three deltas: CONFIG_RISCV_ISA_C=y, the initramfs
# source pointed at the extracted rootfs, and a -rvc localversion so the booted
# kernel is identifiable from `uname -r`.
set -uo pipefail
cd /home/ali/yocto_ACT/rvc-kernel
K=linux-6.6.123
export ARCH=riscv
export CROSS_COMPILE=/opt/riscv/bin/riscv64-unknown-linux-gnu-
J=$(( $(nproc) / 2 ))

# wait for EXTRACTION TO COMPLETE, not merely for the directory to appear -- the first
# attempt started make mid-extraction and died on a missing scripts/Makefile.extrawarn.
until grep -qa "\[fetch\] DONE" fetch.log 2>/dev/null && [ -f $K/scripts/Makefile.extrawarn ]; do
  echo "[build] waiting for extraction to COMPLETE..."; sleep 20
done
cd $K
cp ../config.rvc .config
echo "[build] olddefconfig (resolve any 6.6.123 options the config lacks)"
make ARCH=riscv olddefconfig >/dev/null 2>&1
echo "[build] verifying the C option survived olddefconfig:"
grep -E "^CONFIG_RISCV_ISA_C|^# CONFIG_RISCV_ISA_C" .config | sed 's/^/    /'
grep -q '^CONFIG_RISCV_ISA_C=y' .config || { echo "[build] FATAL: C extension not enabled"; exit 1; }
echo "[build] toolchain: $($CROSS_COMPILE'gcc' --version | head -1)"
echo "[build] make -j$J Image  (this is the long part)"
make -j$J Image 2>&1 | tail -25
IMG=arch/riscv/boot/Image
if [ -s $IMG ]; then
  cp $IMG ../Image-rvc.bin
  echo "[build] BUILT: $(stat -c%s $IMG) B -> ../Image-rvc.bin"
  # prove the C extension is actually in the output
  /opt/riscv/bin/riscv64-unknown-linux-gnu-objdump -d vmlinux > /tmp/rvc_d.txt 2>/dev/null
  python3 - <<'PY'
import re
c16=c32=0
pat=re.compile(r'^[0-9a-f]{8,16}:\t([0-9a-f]+)\s')
for l in open('/tmp/rvc_d.txt'):
    m=pat.match(l)
    if m:
        n=len(m.group(1))
        if n==4: c16+=1
        elif n==8: c32+=1
t=c16+c32
print("[build] instruction mix: 16-bit=%d  32-bit=%d  -> %.1f%% COMPRESSED" % (c16,c32,100*c16/t if t else 0))
print("[build] (the shipped kernel was 0.00%; a healthy RVC build is typically 40-55%)")
PY
  rm -f /tmp/rvc_d.txt
  echo "[build] DONE"
else
  echo "[build] FAILED — no Image produced"
fi
