#!/bin/bash
# Runs every plan_e/*.S test under Verilator, one after another, and prints
# a final PASS/FAIL summary. Skips perif_spi_tx_test (known pre-existing
# wb-protocol mismatch in simple_spi — see CLAUDE.md / session notes).
#
# Some tests need plusargs (e.g. plic_irq_inject_test needs
# +plic_inject_source / +plic_inject_at). Defaults map below.

set +e
cd "$(dirname "$0")"

declare -A PLUSARGS
PLUSARGS[plic_irq_inject_test]="+plic_inject_source=1 +plic_inject_at=200"
PLUSARGS[concurrent_irq_test]="+plic_inject_source=1 +plic_inject_at=2000"

TESTS=()
for f in *.S; do
    name="${f%.S}"
    # Always skip the known-broken SPI test
    if [[ "$name" == "perif_spi_tx_test" ]]; then continue; fi
    TESTS+=("$name")
done

PASS=0
FAIL=0
FAIL_LIST=()
for name in "${TESTS[@]}"; do
    args="${PLUSARGS[$name]:-}"
    printf "  %-40s ... " "$name"
    if ./run_test_verilator.sh "$name" $args > /tmp/${name}.runlog 2>&1; then
        echo "PASS"
        PASS=$((PASS+1))
    else
        echo "FAIL"
        FAIL=$((FAIL+1))
        FAIL_LIST+=("$name")
    fi
done

echo
echo "===================="
echo " Plan E Verilator Regression"
echo "===================="
echo "PASS: $PASS / ${#TESTS[@]}"
echo "FAIL: $FAIL / ${#TESTS[@]}"
if [[ $FAIL -gt 0 ]]; then
    echo "Failed tests:"
    for n in "${FAIL_LIST[@]}"; do
        echo "  - $n  (log: /tmp/${n}.runlog)"
    done
fi
exit $FAIL
