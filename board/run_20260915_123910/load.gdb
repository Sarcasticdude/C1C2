set pagination off
set confirm off
set arch riscv:rv64
target extended-remote :3334
monitor halt
monitor reg pc
restore /home/ali/yocto_ACT/Concordia-2/board/xv6_uartpoll.bin binary 0x80000000
echo \nLOAD_DONE\n
dump binary memory /home/ali/yocto_ACT/Concordia-2/board/run_20260915_123910/readback.bin 0x80000000 0x80203000
echo \nREADBACK_DONE\n
monitor riscv set_ebreakm off
monitor riscv set_ebreaks off
monitor riscv set_ebreaku off
monitor reg pc 0x80000000
monitor reg pc
monitor resume
detach
quit
