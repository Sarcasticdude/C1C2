OUTPUT_ARCH( "riscv" )
ENTRY(_start)
SECTIONS
{
  . = 0x80000000;
  .text.init : { *(.text.init) }
  . = ALIGN(0x40);
  .text : { *(.text) *(.text.*) }
  . = ALIGN(0x1000);
  .tohost : { *(.tohost) }
  . = ALIGN(0x40);
  .rodata : { *(.rodata) *(.rodata.*) *(.srodata*) }
  . = ALIGN(8);
  /* TLS: crt.S and syscalls.c zero this range, so the bounds must exist. */
  .tdata : { _tdata_begin = .; *(.tdata .tdata.*) _tdata_end = .; }
  .tbss  : { *(.tbss .tbss.*) *(.tbss.buf*) _tbss_end = .; }
  . = ALIGN(8);
  _sdata = .;
  .data : { *(.data) *(.data.*) *(.sdata*) }
  PROVIDE( __global_pointer$ = _sdata + 0x800 );
  .bss (NOLOAD) : { *(.bss) *(.bss.*) *(.sbss*) *(COMMON) }
  . = ALIGN(0x1000);
  _end = .;
  __heap_start = .;
  . = . + 0x100000;
  __heap_end = .;
  _sp = 0x80800000;
}
