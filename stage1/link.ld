/* Stage 1 links at 0x80100000 -- where rom_stage0.S copies it and jumps.
 *
 * Stage 0 reads a FIXED 64 blocks (32 KB) from LBA 64, so the image must fit in
 * 32 KB. The ASSERT below fails the build rather than letting a silently
 * truncated stage 1 be written to the card.
 *
 * Layout around it (docs/SD_BOOT_PLAN.md):
 *   0x80000000  OpenSBI      (512 KB slot)
 *   0x80100000  stage 1      (32 KB, this image)
 *   0x80180000  stage 1 stack, grows down
 *   0x80200000  kernel
 *   0x87F00000  DTB
 */
OUTPUT_ARCH(riscv)
ENTRY(_start)

MEMORY {
    STAGE1 (rwx) : ORIGIN = 0x80100000, LENGTH = 32K
}

SECTIONS {
    .text : {
        KEEP(*(.text.init))     /* _start must be first: stage 0 jumps to the base */
        *(.text .text.*)
    } > STAGE1

    .rodata : {
        *(.rodata .rodata.* .srodata .srodata.*)
    } > STAGE1

    .data : {
        *(.data .data.* .sdata .sdata.*)
    } > STAGE1

    .bss (NOLOAD) : {
        _bss_start = .;
        *(.bss .bss.* .sbss .sbss.* COMMON)
        _bss_end = .;
    } > STAGE1

    _image_end = .;

    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}

ASSERT(_image_end - 0x80100000 <= 32K,
       "stage 1 exceeds the 32 KB that rom_stage0.S copies (64 blocks from LBA 64)")
