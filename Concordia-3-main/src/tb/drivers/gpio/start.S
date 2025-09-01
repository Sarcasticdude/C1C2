.section .init
.globl _start
_start:
    la sp, _stack_top      # Initialize stack pointer
    call main             # Call the main function
__end:
    j __end


trap_handler:
    j trap_handler