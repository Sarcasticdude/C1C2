#!/usr/bin/env bash
# A/B equivalence bench for peripheral front ends (docs/apb4_native/PHASE0_PREP_PLAN.md P0-10).
#   tests/unit/apb/run_ab.sh [nseeds=10] [ntxn=5000]
# GPIO: Wishbone path (A) vs native gpio_apb (B) on random transactions, then the AB_MUTANT build
# (both sides Wishbone, B with a lane bug), which MUST fail.
set -euo pipefail
cd "$(dirname "$0")"
ROOT=../../..
NSEEDS=${1:-10}; NTXN=${2:-5000}
SRCS="$ROOT/src/soc/apb/apb2wb_classic.sv $ROOT/src/soc/core/lib.sv $ROOT/src/soc/uncore/gpio/gpio_core.sv $ROOT/src/soc/uncore/gpio/gpio_top.sv $ROOT/src/soc/apb/periph/gpio_apb.sv $ROOT/src/tb/apb/tb_periph_ab.sv"
for v in ab mutant; do
    def=""; [ $v = mutant ] && def="+define+AB_B_WB +define+AB_MUTANT"
    verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 $def --top-module tb_periph_ab \
        -Mdir obj_$v -o Vtb $SRCS > build_$v.log 2>&1 || { tail -20 build_$v.log; exit 1; }
done
fail=0
for s in $(seq 1 "$NSEEDS"); do
    line=$(./obj_ab/Vtb +seed=$s +ntxn=$NTXN | grep TB_PERIPH_AB)
    echo "$line"; [[ "$line" == *PASS* ]] || fail=1
done
line=$(./obj_mutant/Vtb +seed=1 +ntxn=$NTXN | grep TB_PERIPH_AB)
echo "mutant: $line"
[[ "$line" == *FAIL* ]] || { echo "mutant NOT detected"; fail=1; }
# ---- I2C: i2c_master_top via apb2wb_classic (A) vs i2c_master_apb (B), pin-change traces
I2C="$ROOT/src/soc/uncore/i2c/rtl"
SRCS_I2C="$ROOT/src/soc/apb/apb2wb_classic.sv $I2C/i2c_master_top.v $ROOT/src/soc/apb/periph/i2c_master_apb.v $I2C/i2c_master_byte_ctrl.v $I2C/i2c_master_bit_ctrl.v $ROOT/src/tb/apb/tb_periph_ab_i2c.sv"
for v in ab mutant; do
    def=""; [ $v = mutant ] && def="+define+AB_MUTANT"
    verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 $def -I$I2C --top-module tb_periph_ab_i2c \
        -Mdir obj_i2c_$v -o Vtb $SRCS_I2C > build_i2c_$v.log 2>&1 || { tail -20 build_i2c_$v.log; exit 1; }
done
for s in $(seq 1 "$NSEEDS"); do
    line=$(./obj_i2c_ab/Vtb +seed=$s +ntxn=$NTXN | grep TB_PERIPH_AB)
    echo "$line"; [[ "$line" == *PASS* ]] || fail=1
done
line=$(./obj_i2c_mutant/Vtb +seed=1 +ntxn=$NTXN | grep TB_PERIPH_AB)
echo "i2c mutant: $line"
[[ "$line" == *FAIL* ]] || { echo "i2c mutant NOT detected"; fail=1; }
# ---- PLIC: plic_top via apb2wb_classic (A) vs plic_apb (B)
PL="$ROOT/src/soc/uncore/plic"
SRCS_PLIC="$ROOT/src/soc/apb/apb2wb_classic.sv $PL/plic_pkg.sv $PL/plic_gateway.sv $PL/plic_core.sv $PL/plic_top.sv $ROOT/src/soc/apb/periph/plic_apb.sv $ROOT/src/tb/apb/tb_periph_ab_plic.sv"
for v in ab mutant; do
    def=""; [ $v = mutant ] && def="+define+AB_B_WB +define+AB_MUTANT"
    verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 $def --top-module tb_periph_ab_plic \
        -Mdir obj_plic_$v -o Vtb $SRCS_PLIC > build_plic_$v.log 2>&1 || { tail -20 build_plic_$v.log; exit 1; }
done
for s in $(seq 1 "$NSEEDS"); do
    line=$(./obj_plic_ab/Vtb +seed=$s +ntxn=$NTXN | grep TB_PERIPH_AB)
    echo "$line"; [[ "$line" == *PASS* ]] || fail=1
done
line=$(./obj_plic_mutant/Vtb +seed=1 +ntxn=$NTXN | grep TB_PERIPH_AB)
echo "plic mutant: $line"
[[ "$line" == *FAIL* ]] || { echo "plic mutant NOT detected"; fail=1; }
# ---- SPI: SPI-flash (apb2wb_classic) and SPI2 (apb_spi_burst) + simple_spi (A) vs simple_spi_apb (B)
SP="$ROOT/src/soc/uncore/spi"
SRCS_SPI="$ROOT/src/soc/apb/apb2wb_classic.sv $ROOT/src/soc/apb/apb_spi_burst.sv $SP/fifo4.v $SP/spi_core.sv $SP/simple_spi.sv $ROOT/src/soc/apb/periph/simple_spi_apb.sv $ROOT/src/tb/apb/tb_periph_ab_spi.sv"
for v in f 2 fm 2m; do
    def=""; [[ $v == 2* ]] && def="+define+AB_BURST"; [[ $v == *m ]] && def="$def +define+AB_MUTANT"
    verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 $def --top-module tb_periph_ab_spi \
        -Mdir obj_spi_$v -o Vtb $SRCS_SPI > build_spi_$v.log 2>&1 || { tail -20 build_spi_$v.log; exit 1; }
done
for v in f 2; do
    for s in $(seq 1 "$NSEEDS"); do
        line=$(./obj_spi_$v/Vtb +seed=$s +ntxn=$NTXN | grep TB_PERIPH_AB)
        echo "$line"; [[ "$line" == *PASS* ]] || fail=1
    done
    line=$(./obj_spi_${v}m/Vtb +seed=1 +ntxn=$NTXN | grep TB_PERIPH_AB)
    echo "spi$v mutant: $line"
    [[ "$line" == *FAIL* ]] || { echo "spi$v mutant NOT detected"; fail=1; }
done
# ---- UART: apb2wb_classic + uart_top (A) vs uart_apb (B), cycle-aligned
U="$ROOT/src/soc/uncore/uart"
SRCS_UART="$ROOT/src/soc/apb/apb2wb_classic.sv $U/uart_defines.v $U/raminfr.v $U/uart_sync_flops.v $U/uart_tfifo.v $U/uart_rfifo.v $U/uart_transmitter.v $U/uart_receiver.v $U/uart_regs.v $U/uart_wb.v $U/uart_top.v $ROOT/src/soc/apb/periph/uart_apb.sv $ROOT/src/tb/apb/tb_periph_ab_uart.sv"
for v in ab mutant; do
    def=""; [ $v = mutant ] && def="+define+AB_MUTANT"
    verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 -I$U $def --top-module tb_periph_ab_uart \
        -Mdir obj_uart_$v -o Vtb $SRCS_UART > build_uart_$v.log 2>&1 || { tail -20 build_uart_$v.log; exit 1; }
done
for s in $(seq 1 "$NSEEDS"); do
    line=$(./obj_uart_ab/Vtb +seed=$s +ntxn=$((NTXN * 2)) | grep TB_PERIPH_AB)
    echo "$line"; [[ "$line" == *PASS* ]] || fail=1
done
line=$(./obj_uart_mutant/Vtb +seed=1 +ntxn=$((NTXN * 2)) | grep TB_PERIPH_AB)
echo "uart mutant: $line"
[[ "$line" == *FAIL* ]] || { echo "uart mutant NOT detected"; fail=1; }
# ---- UART directed: THR writes with the bus changing right after ACCESS (finding F1)
SRCS_UTHR="$U/uart_defines.v $U/raminfr.v $U/uart_sync_flops.v $U/uart_tfifo.v $U/uart_rfifo.v $U/uart_transmitter.v $U/uart_receiver.v $U/uart_regs.v $ROOT/src/soc/apb/periph/uart_apb.sv $ROOT/src/tb/apb/tb_uart_apb_thr.sv"
verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 -I$U --top-module tb_uart_apb_thr \
    -Mdir obj_uart_thr -o Vtb $SRCS_UTHR > build_uart_thr.log 2>&1 || { tail -20 build_uart_thr.log; exit 1; }
line=$(./obj_uart_thr/Vtb | grep TB_UART_APB_THR)
echo "$line"; [[ "$line" == *PASS* ]] || fail=1

# UART 16550 behaviour bench (verification reports 2026-12-14 and 2026-12-21: F2, F4, F5, F7, F9-a,
# N3, DB-1, DB-2, DB-3, DB-4 (= F9-b) fixed; no open finding)
verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style -j 8 -I$U --top-module tb_uart_apb_rx16550 \
    -Mdir obj_uart_rx16550 -o Vtb ${SRCS_UTHR/tb_uart_apb_thr.sv/tb_uart_apb_rx16550.sv} > build_uart_rx16550.log 2>&1 || { tail -20 build_uart_rx16550.log; exit 1; }
./obj_uart_rx16550/Vtb | grep "FINDING\|TB_UART_APB_RX16550" > uart_rx16550.log
grep "OPEN" uart_rx16550.log || true   # open findings, if any (none since 2026-12-22)
line=$(grep TB_UART_APB_RX16550 uart_rx16550.log)
echo "$line"; [[ "$line" == *PASS* ]] || fail=1

[ $fail = 0 ] && echo "RUN_AB PASS" || { echo "RUN_AB FAIL"; exit 1; }
