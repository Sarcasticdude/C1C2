#!/bin/bash
# build.sh [lmbench-src-dir] -- cross-build lmbench's memory benchmarks (lat_mem_rd, bw_mem) for
# the Concordia-2 Linux rootfs: static (rootfs glibc 2.39 < toolchain 2.42), rv64imac/lp64
# (no FPU). glibc >= 2.32 has no Sun RPC, which only the network benchmarks use, so bench.h
# gets a stub <rpc/rpc.h>. Output: ./out/{lat_mem_rd,bw_mem}, stripped.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
SRC=${1:-/home/ali/yocto_ACT/lmbench}/src
CROSS=${CROSS:-/opt/riscv/bin/riscv64-unknown-linux-gnu-}
O=$HERE/out; rm -rf "$O"; mkdir -p "$O/stub/rpc"
cat > "$O/stub/rpc/rpc.h" <<'H'
/* stub: lmbench memory benchmarks do not use Sun RPC (absent from glibc >= 2.32) */
#include <stdint.h>
#include <sys/types.h>
typedef struct __rpc_svcxprt SVCXPRT;
typedef struct __rpc_client CLIENT;
H
cp "$O/stub/rpc/rpc.h" "$O/stub/rpc/types.h"
CF="-march=rv64imac_zicsr_zifencei -mabi=lp64 -O2 -I$O/stub -DHAVE_uint=1 -DHAVE_uint64_t=1
    -DHAVE_int64_t=1 -DHAVE_socklen_t -DHAVE_DRAND48 -DHAVE_SCHED_SETAFFINITY=1 -D_REENTRANT -w"
for f in lib_timing lib_mem lib_stats lib_debug getopt lib_sched; do
    ${CROSS}gcc $CF -c "$SRC/$f.c" -o "$O/$f.o"
done
${CROSS}ar rcs "$O/lmbench.a" "$O"/*.o
for b in lat_mem_rd bw_mem; do
    ${CROSS}gcc $CF -static -o "$O/$b" "$SRC/$b.c" "$O/lmbench.a" -lm
    ${CROSS}strip "$O/$b"
done
ls -la "$O/lat_mem_rd" "$O/bw_mem"
