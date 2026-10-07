# xv6 boot image

`xv6_uartpoll.bin`: xv6-riscv kernel + filesystem image for Concordia-2 (polled UART), loaded at
0x80000000. Pass: `init: starting sh` on the UART (~6.3M instructions, takes hours in Verilator).
