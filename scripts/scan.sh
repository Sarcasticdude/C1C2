#!/usr/bin/env bash
# =============================================================================
# scan.sh -- fast "scan" verification for the APB4 native conversion
# (docs/apb4_native/APB4_NATIVE_PLAN.md §0.1). About 10 minutes; the simulator build is reused
# while no RTL changed. Bugs found are LOGGED in docs/apb4_native/BUG_LOG.md, not fixed here.
#   scripts/scan.sh [-s STEPS] [-o OUTDIR]     STEPS: any of 1-6 (default 123456)
#   S1 lint  S2 build (default config: native APB4 where ready, PTC Wishbone)  S3 A/B bench
#   S4 APB unit (Verilator)  S5 directed  S6 all-Wishbone config elaborates
# Exit 1 if any step fails; summary in OUTDIR/scan_summary.txt.
# =============================================================================
set -uo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
STEPS=123456; OUT=$ROOT/regress_runs/scan
while getopts "s:o:" o; do case $o in s) STEPS=$OPTARG;; o) OUT=$OPTARG;; esac; done
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd); SUM=$OUT/scan_summary.txt; : > "$SUM"
note() { echo "$*" | tee -a "$SUM"; }
fail=0
SIM=$OUT/obj_perif/Vtb_mig_top
# RTL checked by S1 (add new native front ends here as they land)
APB_RTL="src/soc/apb/apb_err_pkg.sv src/soc/apb/apb_slot_port.sv src/soc/apb/apb_err_cap.sv src/soc/apb/apb2wb_classic.sv \
         src/soc/apb/apb_decoder.sv src/soc/apb/axi_apb_bridge.sv src/soc/apb/apb_spi_burst.sv"
LINT_TOPS="apb_slot_port apb_err_cap apb2wb_classic apb_decoder axi_apb_bridge apb_spi_burst"
# Unchanged cores the native front ends instantiate (their own warnings are not scanned)
DEP_RTL="src/soc/uncore/plic/plic_pkg.sv src/soc/uncore/plic/plic_gateway.sv src/soc/uncore/plic/plic_core.sv \
         src/soc/uncore/spi/spi_core.sv src/soc/uncore/spi/fifo4.v \
         $(for f in uart_defines raminfr uart_sync_flops uart_tfifo uart_rfifo uart_transmitter uart_receiver uart_regs; do echo src/soc/uncore/uart/$f.v; done | tr '\n' ' ')"
NATIVE_RTL=$(ls $ROOT/src/soc/apb/periph/*.sv $ROOT/src/soc/uncore/gpio/gpio_core.sv 2>/dev/null | sed "s|$ROOT/||" | tr '\n' ' ')

step() { [[ "$STEPS" == *"$1"* ]]; }

if step 1; then
    cd "$ROOT"; l=0
    for t in $LINT_TOPS $(for f in $NATIVE_RTL; do basename $f .sv; done); do
        out=$(verilator --lint-only -Wall -Wno-DECLFILENAME -Isrc/soc/uncore/i2c/rtl -Isrc/soc/uncore/uart --top-module $t $DEP_RTL $APB_RTL $NATIVE_RTL \
              src/soc/core/lib.sv 2>&1 | grep -E "%Error|%Warning[^:]*: src/soc/apb/" | grep -v "Exiting due to")
        [ -n "$out" ] && { echo "$out" | head -5 >> "$OUT/lint.log"; l=1; }
    done
    [ $l = 0 ] && note "S1 lint: PASS" || { note "S1 lint: FAIL (see $OUT/lint.log)"; fail=1; }
fi

if step 2; then
    cd "$ROOT/src"
    if [ -x "$SIM" ] && [ -z "$(find . -name '*.sv' -newer "$SIM" -o -name '*.v' -newer "$SIM" -o -name '*.svh' -newer "$SIM" -o -name '*.f' -newer "$SIM" | head -1)" ]; then
        note "S2 build: reused ($SIM)"
    else
        if verilator --binary --timing --assert -j 32 -Wno-fatal --top-module tb_mig_top -f filelist_ver.f \
               -o Vtb_mig_top --Mdir "$OUT/obj_perif" +define+LSU_QL_TRAPSAFE=1 +define+PERIF_TEST \
               > "$OUT/build_perif.log" 2>&1; then note "S2 build: PASS"
        else note "S2 build: FAIL (see $OUT/build_perif.log)"; fail=1; fi
    fi
fi

if step 3; then
    cd "$ROOT"
    if bash tests/unit/apb/run_ab.sh 3 2000 > "$OUT/ab.log" 2>&1; then note "S3 A/B: PASS ($(grep -c PASS "$OUT/ab.log") lines)"
    else note "S3 A/B: FAIL (see $OUT/ab.log)"; fail=1; fi
fi

if step 4; then
    cd "$ROOT"
    if SKIP_VCS=1 bash tests/unit/apb/run.sh 5 5000 > "$OUT/unit_apb.log" 2>&1; then note "S4 APB unit: PASS"
    else note "S4 APB unit: FAIL (see $OUT/unit_apb.log)"; fail=1; fi
fi

if step 5; then
    cd "$ROOT"; make -s -C tests/directed/perif > /dev/null
    TESTS="apb_reg_sweep apb_lane_sweep apb_b2b apb_decode_map apb_hole_fault apb_load_after_store apb_irq
           apb_err_rules apb_err_read_fault apb_gpio_is_parked apb_gpio_is_parked_plic apb_uart1_loopback
           apb_uart2_loopback apb_uart1_txovr apb_uart_b2b apb_spif_fifo apb_spi2_fifo apb_spi2_burst
           q8_uart_csr_replay q8_plic_csr_replay q8_exc_replay q8_exc_plic_replay apb_plic_bits apb_spi_irq_glitch apb_i2c_ndmreset apb_err_cap mmio_bus_test sb_gpio_out sb_i2c sb_spif_tx_m0 sb_u1_tx_8n1"
    mkdir -p "$OUT/directed"
    for t in $TESTS; do
        ( w=$OUT/directed/$t; mkdir -p $w; elf=tests/directed/perif/$t.elf
          /opt/riscv/bin/riscv64-unknown-linux-gnu-objcopy -O binary $elf $w/t.bin
          args=$(python3 -c "import sys; sys.path.insert(0,'scripts'); import regress; print(' '.join(regress.PERIF_ARGS.get('$t', [])))")
          sbi=tests/directed/perif/$t.sbi; [ -f $sbi ] && args="$args +sb_intent=$ROOT/$sbi"
          cd $w && timeout 1200 "$SIM" +verilator+error+limit+100000 +act_bin=$w/t.bin +sim_timeout=40000000 $args > sim.log 2>&1
          gp=$(grep 'reg_file\[03\]' sim.log | awk '{print $3}')
          sbf=$(grep -cE '^\[SB\] .*FAIL' sim.log); asr=$(grep -cE '%Error.*[Aa]ssert' sim.log)
          if [ "$gp" = 0x0000000000000001 ] && [ "$sbf" = 0 ] && [ "$asr" = 0 ]; then echo "PASS $t"; else echo "FAIL $t gp=$gp sbfail=$sbf asserts=$asr"; fi
        ) > "$OUT/directed/$t.res" 2>&1 &
    done
    wait
    cat "$OUT"/directed/*.res > "$OUT/directed.log"
    np=$(grep -c ^PASS "$OUT/directed.log"); nf=$(grep -c ^FAIL "$OUT/directed.log")
    [ "$nf" = 0 ] && note "S5 directed: PASS ($np)" || { note "S5 directed: FAIL $nf/$((np+nf))"; grep ^FAIL "$OUT/directed.log" | tee -a "$SUM"; fail=1; }
fi

if step 6; then
    cd "$ROOT/src"
    if verilator --lint-only --timing -Wno-fatal --top-module tb_mig_top -f filelist_ver.f +define+LSU_QL_TRAPSAFE=1 \
           +define+PERIF_TEST +define+CX_PERIPH_BUS_WB > "$OUT/alt_config.log" 2>&1; then
        note "S6 alt config (CX_PERIPH_BUS_WB, all Wishbone) elaborates: PASS"
    else note "S6 alt config: FAIL (see $OUT/alt_config.log)"; fail=1; fi
fi

[ $fail = 0 ] && note "SCAN: PASS" || { note "SCAN: FAIL"; exit 1; }
