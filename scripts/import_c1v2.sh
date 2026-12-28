#!/bin/bash
# Import the Concordia-1 v2 core, its crypto leaf cells, the TRNG and the
# directed tests from a Concordia_1 checkout (branch c1-v2) into this tree.
#   scripts/import_c1v2.sh <Concordia_1 repo> [commit]     default commit: c1-v2
# The crypto leaf modules share names with C2's own (aes_unit, clmul, ...), so
# they get a c1_ prefix here. Local edits to the imported files are ordinary
# commits in this repository; re-running this script overwrites them.
set -eu
SRC=${1:?usage: import_c1v2.sh <Concordia_1 repo> [commit]}
REV=${2:-c1-v2}
HERE=$(cd "$(dirname "$0")/.." && pwd)
DST=$HERE/src/soc/secure
TMP=$(mktemp -d /mnt/storage/aqdas/C2C1/build/import.XXXXXX)
trap 'rm -rf "$TMP"' EXIT
git -C "$SRC" archive "$REV" src/soc/core_v2 src/soc/core/crypto/aes_unit.sv \
    src/soc/core/crypto/crypto_bitmanip_lib.sv src/soc/trng/rtl src/soc/trng/README.md \
    src/soc/trng/constraints src/tb/c1_tb/fw | tar -x -C "$TMP"
SHA=$(git -C "$SRC" rev-parse "$REV")

cp "$TMP"/src/soc/core_v2/*.sv "$DST/c1v2/"
cp "$TMP"/src/soc/core/crypto/aes_unit.sv "$TMP"/src/soc/core/crypto/crypto_bitmanip_lib.sv "$DST/crypto/"
rm -rf "$DST/trng/rtl" "$DST/trng/constraints"
cp -r "$TMP"/src/soc/trng/rtl "$TMP"/src/soc/trng/constraints "$TMP"/src/soc/trng/README.md "$DST/trng/"
rm -rf "$HERE/verif/secure/fw"
cp -r "$TMP"/src/tb/c1_tb/fw "$HERE/verif/secure/fw"

# c1_ prefix for every module defined in the two crypto leaf files
MODS=$(grep -h -o -E '^\s*module +[A-Za-z0-9_]+' "$DST"/crypto/*.sv | awk '{print $2}' | sort -u)
for m in $MODS; do
  sed -i -E "s/\b$m\b/c1_$m/g" "$DST"/crypto/*.sv
  sed -i -E "s/^(\s*)$m(\s+(#\s*\(|[A-Za-z_][A-Za-z0-9_]*\s*\())/\1c1_$m\2/" "$DST"/c1v2/*.sv
done
echo "$SHA" > "$DST/C1V2_UPSTREAM_COMMIT"
echo "imported Concordia_1 $SHA; renamed: $(echo $MODS | tr '\n' ' ')"
