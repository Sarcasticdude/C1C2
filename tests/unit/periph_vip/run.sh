#!/usr/bin/env bash
# Unit verification of the peripheral pin models against the specs
# (docs/PERIPHERAL_VERIFICATION.md §8a). Run before trusting the models in the SoC.
set -euo pipefail
cd "$(dirname "$0")"
ROOT=../../..
VIP=$ROOT/src/tb/periph_vip
fail=0
echo "== uart: golden generator self-test (hand vectors)"
python3 $ROOT/scripts/vip_golden/uart_golden.py --selftest || fail=1
python3 $ROOT/scripts/vip_golden/uart_golden.py 1 > uart_golden.txt
echo "== uart: models vs golden"
verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_uart_vip \
    -Mdir obj_uart -o Vtb $VIP/uart_pin_drv.sv $VIP/uart_pin_mon.sv tb_uart_vip.sv > build_uart.log 2>&1 \
    || { tail -20 build_uart.log; exit 1; }
out=$(./obj_uart/Vtb +golden=uart_golden.txt 2>&1 || true)
echo "$out" | grep -E "UART_VIP" | head -30
echo "$out" | grep -q "UART_VIP: PASS" || fail=1
echo "== spi: golden generator self-test (hand vectors)"
python3 $ROOT/scripts/vip_golden/spi_golden.py --selftest || fail=1
python3 $ROOT/scripts/vip_golden/spi_golden.py > spi_golden.txt
echo "== spi: models vs golden"
verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_spi_vip \
    -Mdir obj_spi -o Vtb $VIP/spi_pin_mon.sv $VIP/spi_miso_model.sv tb_spi_vip.sv > build_spi.log 2>&1 \
    || { tail -20 build_spi.log; exit 1; }
out=$(./obj_spi/Vtb +golden=spi_golden.txt 2>&1 || true)
echo "$out" | grep -E "SPI_VIP" | head -30
echo "$out" | grep -q "SPI_VIP: PASS" || fail=1
echo "== i2c: golden generator self-test (hand vectors)"
python3 $ROOT/scripts/vip_golden/i2c_golden.py --selftest || fail=1
python3 $ROOT/scripts/vip_golden/i2c_golden.py > i2c_golden.txt
echo "== i2c: models vs golden, vs a bit-banged master, vs the OpenCores model"
verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_i2c_vip \
    -Mdir obj_i2c -o Vtb $VIP/i2c_bus_mon.sv $VIP/i2c_slave_vip.sv $VIP/oc_i2c_slave_model.v tb_i2c_vip.sv > build_i2c.log 2>&1 \
    || { tail -20 build_i2c.log; exit 1; }
out=$(./obj_i2c/Vtb +golden=i2c_golden.txt 2>&1 || true)
echo "$out" | grep -E "I2C_VIP" | head -30
echo "$out" | grep -q "I2C_VIP: PASS" || fail=1
echo "== scoreboard: verdicts per scenario (hand-written sb_unit.sbi)"
verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_periph_sb \
    -Mdir obj_sb -o Vtb $VIP/uart_pin_drv.sv $VIP/uart_pin_mon.sv $VIP/spi_pin_mon.sv $VIP/spi_miso_model.sv $VIP/i2c_bus_mon.sv $VIP/i2c_slave_vip.sv $VIP/oc_i2c_slave_model.v $VIP/periph_sb.sv tb_periph_sb.sv > build_sb.log 2>&1 \
    || { tail -20 build_sb.log; exit 1; }
# scenario : expected TX verdict, expected RX verdict
for e in "1 PASS PASS" "2 FAIL PASS" "3 FAIL PASS" "4 FAIL PASS" "5 FAIL PASS" "6 PASS FAIL" "7 PASS PASS" "8 PASS FAIL"; do
    set -- $e
    out=$(cd obj_sb && ./Vtb +sb_intent=../sb_unit.sbi +scenario=$1 2>&1 || true)
    tx=$(echo "$out" | grep -o "\[SB\] UART2 TX.*" | awk '{print $NF}')
    rx=$(echo "$out" | grep -o "\[SB\] UART2 RX.*" | awk '{print $NF}')
    if [ "$tx" = "$2" ] && [ "$rx" = "$3" ]; then echo "  scenario $1: TX $tx RX $rx (as expected)"
    else echo "  scenario $1: TX '$tx' RX '$rx', expected $2 $3"; echo "$out" | grep "\[SB\]"; fail=1; fi
done
for e in "9 PASS PASS" "10 PASS FAIL"; do                 # chunked RX: two gos / only one go
    set -- $e
    out=$(cd obj_sb && ./Vtb +sb_intent=../sb_unit_chunk.sbi +scenario=$1 2>&1 || true)
    tx=$(echo "$out" | grep -o "\[SB\] UART2 TX.*" | awk '{print $NF}')
    rx=$(echo "$out" | grep -o "\[SB\] UART2 RX.*" | awk '{print $NF}')
    early=$(echo "$out" | grep -c "SB-UNIT" || true)
    if [ "$tx" = "$2" ] && [ "$rx" = "$3" ] && [ "$early" = 0 ]; then echo "  scenario $1: TX $tx RX $rx, chunk held until go (as expected)"
    else echo "  scenario $1: TX '$tx' RX '$rx' early=$early, expected $2 $3"; echo "$out" | grep "SB"; fail=1; fi
done
for e in "11 PASS PASS" "12 FAIL FAIL" "13 FAIL FAIL"; do       # SPI-flash: clean / MOSI bit / period
    set -- $e
    out=$(cd obj_sb && ./Vtb +sb_intent=../sb_unit_spi.sbi +scenario=$1 2>&1 || true)
    tx=$(echo "$out" | grep -o "\[SB\] SPIF TX.*" | awk '{print $NF}')
    rx=$(echo "$out" | grep -o "\[SB\] SPIF RX.*" | awk '{print $NF}')
    if [ "$tx" = "$2" ] && [ "$rx" = "$3" ]; then echo "  scenario $1: SPIF TX $tx RX $rx (as expected)"
    else echo "  scenario $1: SPIF TX '$tx' RX '$rx', expected $2 $3"; echo "$out" | grep "SB"; fail=1; fi
done
for e in "14 PASS PASS" "15 FAIL FAIL"; do      # I2C: clean / a TX byte differs on the wire (so the read-back differs too)
    set -- $e
    out=$(cd obj_sb && ./Vtb +sb_intent=../sb_unit_i2c.sbi +scenario=$1 2>&1 || true)
    tx=$(echo "$out" | grep -o "\[SB\] I2C TX.*" | awk '{print $NF}')
    rx=$(echo "$out" | grep -o "\[SB\] I2C RX.*" | awk '{print $NF}')
    if [ "$tx" = "$2" ] && [ "$rx" = "$3" ]; then echo "  scenario $1: I2C TX $tx RX $rx (as expected)"
    else echo "  scenario $1: I2C TX '$tx' RX '$rx', expected $2 $3"; echo "$out" | grep "SB"; fail=1; fi
done
echo "== gpio_pin_chk / pwm_mon"
verilator --binary --timing --timescale 1ns/1ps -Wno-fatal -Wno-lint -Wno-style -j 8 --top-module tb_gpio_pwm_chk \
    -Mdir obj_gp -o Vtb $VIP/gpio_pin_chk.sv $VIP/pwm_mon.sv tb_gpio_pwm_chk.sv > build_gp.log 2>&1 \
    || { tail -20 build_gp.log; exit 1; }
for e in "1 PASS" "2 FAIL" "3 FAIL" "4 PASS" "5 FAIL" "6 PASS"; do
    set -- $e
    out=$(./obj_gp/Vtb +gpio_check +scenario=$1 2>&1 || true)
    g=$(echo "$out" | grep -o "\[SB\] GPIO writes.*" | awk '{print $NF}')
    p=$(echo "$out" | grep -o "PWM_MON: PASS\|PWM_MON: FAIL" | awk '{print $2}')
    if [ "$g" = "$2" ] && [ "$p" = "PASS" ]; then echo "  gpio scenario $1: GPIO $g (as expected), PWM $p"
    else echo "  gpio scenario $1: GPIO '$g' expected $2, PWM '$p'"; echo "$out" | grep -E "SB|PWM"; fail=1; fi
done
echo "== irq_pulse_mon"
verilator --binary --timing -Wno-fatal -Wno-lint -Wno-style --top-module tb_irq_pulse_mon \
    -Mdir obj_irq -o Vtb $VIP/irq_pulse_mon.sv tb_irq_pulse_mon.sv > build_irq.log 2>&1 \
    || { tail -20 build_irq.log; exit 1; }
out=$(./obj_irq/Vtb 2>&1 || true)
if echo "$out" | grep -q "IRQMON_UNIT: PASS"; then echo "  irq_pulse_mon: PASS"
else echo "$out" | grep IRQMON; fail=1; fi
[ $fail = 0 ] && echo "PERIPH_VIP UNIT: ALL PASS" || { echo "PERIPH_VIP UNIT: FAIL"; exit 1; }
