/* The token as the first-stage boot loader image (FSBL): one segment that the
 * boot ROM (sw/secure/boot) copies into the ITCM, verifies there and enters at
 * its first word. Code in the ITCM; constants and initialised data run from the
 * DTCM as in link_c1c2.ld, but are carried behind the code and copied by the
 * start code (start_c1c2.S, __data_lma != __data_vma). */
ENTRY(_start)
MEMORY
{
    IMEM (rx)  : ORIGIN = 0x10000000, LENGTH = 0x10000
    DMEM (rw)  : ORIGIN = 0x10010000, LENGTH = 0x8000
}
SECTIONS
{
    /DISCARD/ : { *(.boot) }            /* reset and NMI vectors are the boot ROM's */
    .text : { KEEP(*(.cx_entry)) *(.text*) . = ALIGN(4); } > IMEM
    /* the pinned boot key and the message strings stay in the ITCM, which the data port reads as
     * well: the DTCM keeps 8 KB of stack with the token's buffers in it */
    .imem_rodata : { *(.imem_rodata*) *(.rodata.cx_boot_pk) *(.rodata*.str1.*) . = ALIGN(4); } > IMEM
    .rodata : { __data_vma = .; *(.rodata*) *(.srodata*) . = ALIGN(4); } > DMEM AT > IMEM
    .data : { *(.data*) *(.sdata*) . = ALIGN(4); __data_vend = .; } > DMEM AT > IMEM
    __data_lma = LOADADDR(.rodata);
    .bss  : { __bss_start = .; *(.sbss*) *(.bss*) *(COMMON) . = ALIGN(4); __bss_end = .; } > DMEM
    ASSERT(_start == ORIGIN(IMEM), "_start must be the first word of the image")
    __result_block = ORIGIN(DMEM) + LENGTH(DMEM) - 256;
    _stack_top     = __result_block - 16;
    __stack_floor  = __bss_end;
    ASSERT(__bss_end <= _stack_top - 8192, "DTCM: less than 8 KB left for the stack")
}
