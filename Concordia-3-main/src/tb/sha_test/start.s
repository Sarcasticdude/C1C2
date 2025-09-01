# 0 "start.S"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "start.S"
.section .init
.globl _start
_start:
    la sp, _stack_top # Initialize stack pointer
    call main # Call the main function
__end:
    j __end
