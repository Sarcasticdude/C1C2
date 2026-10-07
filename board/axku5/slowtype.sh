#!/bin/bash
# slowtype.sh "<text>" -- type into the AXKU5 console one byte per ${SLOW:-0.25} s, then CR.
# The console is hvc0 (polled SBI getchar), which drops bytes from a fast burst.
TTY=$(ls /dev/serial/by-id/usb-Silicon_Labs_CP2102N_USB_to_UART_Bridge_Controller_* | head -1)
s="$1"
exec 3>"$TTY"
for ((i=0; i<${#s}; i++)); do printf '%s' "${s:$i:1}" >&3; sleep ${SLOW:-0.25}; done
printf '\r' >&3; exec 3>&-
