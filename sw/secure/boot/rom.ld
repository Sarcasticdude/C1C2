/* C1C2 secure core boot ROM: code and constants in the ROM (0x0), variables and
 * stack in the DTCM. The ITCM is not used: the ROM fills it with the FSBL. */
ENTRY(_boot)
MEMORY
{
    ROM  (rx)  : ORIGIN = 0x00000000, LENGTH = ROM_SIZE
    DMEM (rw)  : ORIGIN = 0x10010000, LENGTH = 0x8000
}
SECTIONS
{
    .boot : { KEEP(*(.boot)) } > ROM
    .text : { KEEP(*(.cx_entry)) *(.text*) *(.imem_rodata*) *(.rodata*) *(.srodata*) . = ALIGN(4); } > ROM
    .data : { __data_vma = .; *(.data*) *(.sdata*) . = ALIGN(4); __data_vend = .; } > DMEM AT > ROM
    __data_lma = LOADADDR(.data);
    .bss  : { __bss_start = .; *(.sbss*) *(.bss*) *(COMMON) . = ALIGN(4); __bss_end = .; } > DMEM
    __result_block = ORIGIN(DMEM) + LENGTH(DMEM) - 256;
    _stack_top     = __result_block - 16;
    __stack_floor  = __bss_end;
    ASSERT(__bss_end <= _stack_top - 8192, "DTCM: less than 8 KB left for the ROM's stack")
}
