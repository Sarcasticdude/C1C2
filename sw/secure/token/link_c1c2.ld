/* PKCS#11 token on the C1C2 secure core (c1c2_secure.sv): 8 KB boot ROM at 0x0,
 * 64 KB ITCM, 32 KB DTCM. As upstream's link_s.ld, on the C1C2 addresses:
 * .rodata sits in the DTCM (tables read through the data port from the ITCM
 * stall instruction fetch) and both TCMs are block RAMs initialised from the
 * image, so nothing is copied at start-up. */
ENTRY(_start)
MEMORY
{
    ROM  (rx)  : ORIGIN = 0x00000000, LENGTH = 0x2000
    IMEM (rx)  : ORIGIN = 0x10000000, LENGTH = 0x10000
    DMEM (rw)  : ORIGIN = 0x10010000, LENGTH = 0x8000
}
SECTIONS
{
    .boot : { KEEP(*(.boot)) } > ROM
    .text : { KEEP(*(.cx_entry)) *(.text*) . = ALIGN(4); } > IMEM
    .imem_rodata : { *(.imem_rodata*) . = ALIGN(4); } > IMEM
    .rodata : { __data_vma = .; *(.rodata*) *(.srodata*) . = ALIGN(4); } > DMEM
    .data : { *(.data*) *(.sdata*) . = ALIGN(4); __data_vend = .; } > DMEM
    __data_lma = __data_vma;
    .bss  : { __bss_start = .; *(.sbss*) *(.bss*) *(COMMON) . = ALIGN(4); __bss_end = .; } > DMEM
    ASSERT(_start == ORIGIN(IMEM), "_start must be the first word of the ITCM (the boot ROM jumps there)")
    __result_block = ORIGIN(DMEM) + LENGTH(DMEM) - 256;     /* read by the test benches */
    _stack_top     = __result_block - 16;
    __stack_floor  = __bss_end;
    ASSERT(__bss_end <= _stack_top - 8192, "DTCM: less than 8 KB left for the stack")
}
