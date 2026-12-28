OUTPUT_ARCH(riscv)
ENTRY(_start)
SECTIONS
{
  . = 0x80000000;
  .text : { *(.text.init) *(.text*) }
  . = ALIGN(4096);
  .data : { *(.data*) *(.sdata*) *(.rodata*) *(.srodata*) }
  . = ALIGN(8);
  __bss_start = .;
  .bss  : { *(.bss*) *(.sbss*) *(COMMON) }
  . = ALIGN(8);
  __bss_end = .;
  . = . + 0x4000;
  __stack_top = .;
}
