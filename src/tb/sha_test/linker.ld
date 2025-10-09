ENTRY(_start)

MEMORY
{
    DMEM (rwx) : ORIGIN = 0x80040000, LENGTH = 0x2000    /* 4 KB Data Memory */
    IMEM (rx)  : ORIGIN = 0x80000000, LENGTH = 0x8000    /* 16 KB Instruction Memory */
}

SECTIONS
{
    /* Place .text (code only) in IMEM */
    .text : 
    {
        KEEP(*(.init))
        *(.text*)
        . = ALIGN(4);
    } > IMEM

    /* All data goes in DMEM */
    .rodata : { *(.rodata*) } > DMEM
    .data   : { *(.data*)   } > DMEM
    .bss    : { *(.bss*) *(.sbss*) *(COMMON) } > DMEM

    /* Stack grows down from top of DMEM */
    .stack (NOLOAD) :
    {
        . = ORIGIN(DMEM) + LENGTH(DMEM);  /* Top of DMEM */
        . = ALIGN(4);
        _stack_top = .;                   /* Expose stack top symbol */
    } > DMEM
}
