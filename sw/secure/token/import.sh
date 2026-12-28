#!/bin/bash
# Copies the PKCS#11 token of CSP-lite Demo V5 ("Phase B") into upstream/, unchanged.
#   ./import.sh <Secure_Boot checkout>/firmware
# Origin of the copy in this repository: Secure_Boot, branch demo-v5, commit 26031ae.
# The C1C2 port is the files next to upstream/ and a few changes inside it, all marked
# CX_C1C2; `git log -- sw/secure/token/upstream` shows them after the import commit.
# Running this script again overwrites those changes: re-apply them from git.
set -euo pipefail
FW=${1:?path of the firmware directory}
D=$(cd "$(dirname "$0")" && pwd)/upstream
rm -rf "$D"; mkdir -p "$D"
cd "$FW"
cp --parents \
   csplite_b/token/*.[ch] csplite_b/app/p11_client.[ch] csplite_b/app/rng_app.c csplite_b/app/cx3_keys_p11.c \
   src/cx3_proto.c test/host_sim/aes_soft.c \
   boot/*.[ch] \
   src/rng_drbg.c src/drbg.c src/trng_zkr.c src/sha256.c src/aes_gcm.c src/aes_rvk32.c src/hal_uart.c src/*.h \
   kyber/keccak_zbkb.c kyber/cbd.c kyber/fips202.c kyber/indcpa.c kyber/kem.c kyber/ntt.c kyber/poly.c \
   kyber/polyvec.c kyber/reduce.c kyber/symmetric-shake.c kyber/verify.c kyber/*.h \
   platform/csplite/start_s.S platform/csplite/platform.[ch] platform/csplite/link_s.ld platform/csplite/elf2hex.py \
   provision/dev/identity_b1.c provision/dev/identity_b2.c provision/dev/pin_b1.c provision/dev/pin_b2.c \
   test/p11/p11_test.c tools/cx_bootsign.c tools/randombytes_host.c tools/Makefile provision/dev/boot_seed.bin \
   "$D"/
cp -r --parents third_party/mldsa44_m4fstack csplite_b/include "$D"/
find "$D" -name '*.o' -delete
