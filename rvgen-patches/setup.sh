#!/bin/bash
# Clone + venv + patch rvgen for the Concordia-2 Verilator regression flow.
# Re-runnable. Run from repo root (where this script's parent rvgen-patches/ lives).

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")"/.. && pwd)"
RVGEN_DIR="$REPO_ROOT/rvgen"
PATCH_DIR="$REPO_ROOT/rvgen-patches"

# 1) Clone (or skip if already there).
if [ ! -d "$RVGEN_DIR/.git" ]; then
    echo "Cloning rvgen into $RVGEN_DIR ..."
    git clone https://github.com/LogicX-Tatsu/rvgen.git "$RVGEN_DIR"
fi

# 2) Apply our patches. Idempotent: --check first so re-runs don't double-apply.
cd "$RVGEN_DIR"
for p in "$PATCH_DIR"/*.patch; do
    [ -f "$p" ] || continue
    if git apply --check "$p" 2>/dev/null; then
        echo "Applying $(basename "$p")"
        git apply "$p"
    else
        echo "Skipping $(basename "$p") (already applied or conflicts)"
    fi
done

# 3) Copy our user target (rv64imac is not a built-in rvgen target).
mkdir -p "$RVGEN_DIR/user/targets"
cp "$PATCH_DIR/rv64imac.yaml" "$RVGEN_DIR/user/targets/rv64imac.yaml"

# 4) Set up the venv. rvgen needs Python 3.11+; bootstrap via uv if needed.
if [ ! -x "$RVGEN_DIR/.venv/bin/python" ]; then
    if ! command -v uv >/dev/null 2>&1 && [ ! -x "$HOME/.local/bin/uv" ]; then
        echo "Installing uv (one-time; for python 3.11 bootstrap) ..."
        pip3 install --user uv
    fi
    UV="$(command -v uv || echo "$HOME/.local/bin/uv")"
    "$UV" python install 3.11
    "$UV" venv --python 3.11 "$RVGEN_DIR/.venv"
fi

# 5) Install rvgen in editable mode.
"$RVGEN_DIR/.venv/bin/python" -m ensurepip --upgrade >/dev/null 2>&1 || true
"$RVGEN_DIR/.venv/bin/python" -m pip install -q -e "$RVGEN_DIR"

echo
echo "rvgen ready at $RVGEN_DIR"
echo "Smoke test:"
echo "  RISCV_GCC=/opt/riscv/bin/riscv64-unknown-linux-gnu-gcc \\"
echo "  $RVGEN_DIR/.venv/bin/python -m rvgen --help_targets | grep rv64imac"
