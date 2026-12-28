#!/bin/bash
# c1mbx.ko for a kernel tree that was built but never prepared for external modules
# (scripts/module.lds missing) and that we may not write to: the tree is viewed through a
# directory of symbolic links with that one file added, and the module is built there.
#   KDIR=<built kernel tree>  OUT=<build dir>  sw/linux/c1mbx/build_ko.sh
# The tree must be the one the running Image came from (same version string), e.g. the tree
# of linux/Image-rvc-console.bin. Without Module.symvers modpost only warns about symbols.
# On the board:  insmod c1mbx.ko   (then /dev/c1mbx; see c1mbx_ioctl.h)
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
: "${KDIR:?KDIR=<built kernel tree>}" "${OUT:?OUT=<build dir>}"
CROSS=${CROSS:-/opt/riscv/bin/riscv64-unknown-linux-gnu-}
S=$OUT/kshadow; B=$OUT/c1mbx
rm -rf "$S" "$B"; mkdir -p "$S/scripts" "$B"
for f in "$KDIR"/* "$KDIR"/.config; do n=$(basename "$f"); [ "$n" = scripts ] || ln -s "$f" "$S/$n"; done
for f in "$KDIR"/scripts/* "$KDIR"/scripts/.[a-zA-Z]*; do [ -e "$f" ] && ln -s "$f" "$S/scripts/$(basename "$f")"; done
if [ ! -e "$S/scripts/module.lds" ]; then
  "${CROSS}gcc" -E -P -Uriscv -D__ASSEMBLY__ -DLINKER_SCRIPT -nostdinc -D__KERNEL__ \
    -I"$KDIR/arch/riscv/include" -I"$KDIR/arch/riscv/include/generated" -I"$KDIR/include" \
    -I"$KDIR/arch/riscv/include/uapi" -I"$KDIR/arch/riscv/include/generated/uapi" \
    -I"$KDIR/include/uapi" -I"$KDIR/include/generated/uapi" -include "$KDIR/include/linux/kconfig.h" \
    -x assembler-with-cpp "$KDIR/scripts/module.lds.S" -o "$S/scripts/module.lds"
fi
cp "$HERE/c1mbx.c" "$HERE/c1mbx_ioctl.h" "$B/"; printf 'obj-m := c1mbx.o\n' > "$B/Makefile"
make -s -C "$S" M="$B" ARCH=riscv CROSS_COMPILE="$CROSS" KBUILD_MODPOST_WARN=1 modules 2>&1 | grep -v 'WARNING: modpost: "' || true
strings "$B/c1mbx.ko" | grep -m1 vermagic
echo "$B/c1mbx.ko"
