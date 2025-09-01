#!/bin/bash

set -x
echo "[DEBUG] Script is starting..."


# Usage:
#   ./launch_openocd.sh fpga     # Use FPGA JTAG via hw_server
#   ./launch_openocd.sh custom   # Use FT232RL on PMOD as external JTAG

TARGET=$1

# Clean up old processes
pkill -9 openocd
sudo modprobe -r ftdi_sio usbserial 2>/dev/null

echo "[INFO] Selected target: $TARGET"

if [ "$TARGET" = "fpga" ]; then
  pkill hw_server
  echo "[INFO] Launching OpenOCD using Vivado JTAG (hw_server)..."
  openocd \
    -s ~/.platformio/packages/tool-openocd-riscv-chipsalliance \
    -s ~/.platformio/packages/framework-wd-riscv-sdk/board/nexys_a7_eh1 \
    -s /usr/share/openocd/scripts \
    -f /home/it/RivRtos/src/tb/config_files/debug.cfg \
    -c "ftdi tdo_sample_edge rising" \
    -c "adapter speed 1000" \
    -c "riscv set_mem_access abstract" \
    -c "riscv set_command_timeout_sec 20" \
    -c "init" \
    -c "reset halt" \
    -c "wait_halt 500"

elif [ "$TARGET" = "custom" ]; then
  echo "[INFO] Launching OpenOCD using FT232RL (bitbang mode)..."
  openocd \
    -f /home/it/RivRtos/src/tb/config_files/ft232r_jtag.cfg \
    -f /home/it/RivRtos/src/tb/config_files/fpga_dtm.cfg \
    -c "adapter speed 1000" \
    -c "init; scan_chain"

else
  echo "[ERROR] Invalid target. Use 'fpga' or 'custom'"
  exit 1
fi
