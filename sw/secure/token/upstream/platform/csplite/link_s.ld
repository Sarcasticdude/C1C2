/* CSP-lite secure (S) core: 8 KB boot ROM at 0x0 (jump stub), 64 KB IMEM,
 * 32 KB DMEM (Concordia-1 csp-lite-mbx @188bec5, rv32i_soc.sv).
 * .rodata goes to DMEM: IMEM is readable through the data port, but every
 * such load stalls instruction fetch (one port), which made table-driven code
 * several times slower. Large read-only data that is not hot (KAT vectors) can
 * be put in IMEM with __attribute__((section(".imem_rodata"))). */
ENTRY(_start)
MEMORY
{
    ROM  (rx)  : ORIGIN = 0x00000000, LENGTH = 0x2000
    IMEM (rx)  : ORIGIN = 0x90000000, LENGTH = 0x10000
    DMEM (rw)  : ORIGIN = 0x90010000, LENGTH = 0x8000
}
SECTIONS
{
    .boot : { KEEP(*(.boot)) } > ROM
    .text : { KEEP(*(.cx_entry)) *(.text*) . = ALIGN(4); } > IMEM
    .imem_rodata : { *(.imem_rodata*) . = ALIGN(4); } > IMEM
    .rodata : { __data_vma = .; *(.rodata*) *(.srodata*) . = ALIGN(4); } > DMEM
    .data : { *(.data*) *(.sdata*) . = ALIGN(4); __data_vend = .; } > DMEM
    __data_lma = __data_vma;            /* BRAM-initialised in place: no copy */
    .bss  : { __bss_start = .; *(.sbss*) *(.bss*) *(COMMON) . = ALIGN(4); __bss_end = .; } > DMEM
    /* Top 256 B of DMEM: result block (read by the VCS bench, harmless on a board). */
    ASSERT(_start == ORIGIN(IMEM), "_start must be the first word of IMEM (the boot ROM stubs jump there)")
    __result_block = ORIGIN(DMEM) + LENGTH(DMEM) - 256;
    _stack_top     = __result_block - 16;
    __stack_floor  = __bss_end;
    ASSERT(__bss_end <= _stack_top - 8192, "S DMEM: less than 8 KB left for the stack")
}
