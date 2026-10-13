#!/bin/bash
# Pinned external test sources and reference models -> verif/third_party/ (not committed).
set -euo pipefail
. "$(dirname "$0")/env.sh"
T=$VERIF/third_party; mkdir -p "$T"
RT_COMMIT=bcffa2b              # riscv-tests (2026), env submodule pinned by it
if [ ! -d "$T/riscv-tests/.git" ]; then
  git clone -q https://github.com/riscv-software-src/riscv-tests.git "$T/riscv-tests"
fi
git -C "$T/riscv-tests" checkout -q "$RT_COMMIT"
git -C "$T/riscv-tests" submodule update -q --init env
SAIL_TAG=2026-09-28-0c82ecf    # sail-riscv release 0.14.1 (prebuilt Linux x86-64)
if [ ! -x "$T/sail/bin/sail_riscv_sim" ]; then
  mkdir -p "$T/sail"
  curl -sL "https://github.com/riscv/sail-riscv/releases/download/$SAIL_TAG/sail-riscv-Linux-x86_64.tar.gz" \
    | tar xz -C "$T/sail" --strip-components=1
fi
echo "riscv-tests $(git -C "$T/riscv-tests" rev-parse --short HEAD), sail $("$T/sail/bin/sail_riscv_sim" --version 2>/dev/null | head -1)"
